/*
 * test_qspi.c - TC-05 QSPI flash verification, read-only subset.
 *
 * The QSPI is wired for dual-parallel x4 (XPAR_QSPI_CONNECTION_MODE == 2,
 * XPAR_XQSPIPSU_0_BUS_WIDTH == 2).  This test initialises the PS QSPI
 * controller, validates the JEDEC ID against a table of known vendors, and
 * reads the flash to locate the Versal PDI boot header ("XNLX").  It never
 * erases or programs: the destructive scratch test of TC-05.2 (save/erase/
 * write/restore on first/last sector) stays behind this read-only stage until
 * the read path is trusted on silicon.
 *
 * ---------------------------------------------------------------------
 * Why the header scan is die-aware (the old check could never pass)
 * ---------------------------------------------------------------------
 * In dual-parallel ("dual stack") wiring the two flashes are programmed as
 * ONE striped image: the boot image generator interleaves the image across
 * the two dies, so die L carries the image's EVEN bytes and die U the ODD
 * bytes.  A byte at image offset n therefore lives at
 *
 *     die = L + (n & 1),  die offset = n >> 1
 *
 * Consequence for the old test, which read CS_LOWER at image address 0 and
 * searched only those 256 bytes for "XNLX":
 *
 *   - The Versal header's magic "XNLX" sits at image offset 0x14, an ODD
 *     offset, so it is split across the dies ('X' on L, 'N' on U, 'L' on L,
 *     'X' on U).  No single die ever contains the four bytes together, so
 *     the search was guaranteed to fail even with a perfectly good flash.
 *   - The old read also used XQSPIPSU_SELECT_MODE_SPI for the data phase on
 *     a controller configured as dual-parallel, which is why word 0 came
 *     back as 0x224400dd instead of the image's 0x000000dd: die L really
 *     does hold dd 00 44 22..., i.e. the correct even bytes, but the data
 *     phase did not decode them the way the image was striped.
 *
 * The fix is to reassemble the image from both dies and search the
 * reassembled buffer, which is the only view in which "XNLX" is contiguous.
 */

#include "xil_printf.h"
#include "xil_types.h"
#include "xstatus.h"

#include "xqspipsu.h"

#include "thermal_guard.h"
#include "tests.h"

#include "i2c_util.h"	/* I2c_PrintHex8 only */

#define QSPI_CMD_READ_ID	0x9FU	/* JEDEC 0x9F single-I/O */
#define QSPI_CMD_READ		0x03U	/* SPI 03h, 24-bit address */

/*
 * Scan window per die, in die bytes.  Each die holds half the image, so
 * 1 KiB per die reassembles a 2 KiB view of the image - enough to cover the
 * Versal header (0x40 bytes of boot-header information) with margin, while
 * staying far inside the polled-IO comfort zone (the 256 B the old test used
 * was already too small to contain a whole die-stride of the header).
 */
#define QSPI_SCAN_BYTES_DIE	1024U

static XQspiPsu QspiInstance;
static u8 QspiReady;

static void QspiPrintHex32(u32 val)
{
	unsigned int i;
	unsigned int nibble;

	xil_printf("0x");
	for (i = 0U; i < 8U; i++) {
		nibble = (val >> ((7U - i) * 4U)) & 0xFU;
		if (nibble < 10U) {
			xil_printf("%d", (int)nibble);
		} else {
			xil_printf("%c", (char)('a' + (nibble - 10U)));
		}
	}
}

struct Vendor {
	u8 mfgr;
	const char *name;
};

static const struct Vendor vendors[] = {
	{ 0xC8U, "Gigadevice" },
	{ 0x20U, "Micron/Numonyx" },
	{ 0xD9U, "Macronix" },
	{ 0x01U, "Spansion/Cypress" },
	{ 0xEFU, "Winbond" },
	{ 0x9DU, "ISSI" },
};

static const char *VendorName(u8 mfgr)
{
	unsigned int i;

	for (i = 0U; i < sizeof(vendors) / sizeof(vendors[0]); i++) {
		if (vendors[i].mfgr == mfgr) {
			return vendors[i].name;
		}
	}
	return "unknown vendor";
}

static int QspiInit(void)
{
	XQspiPsu_Config *cfg;
	int status;

	if (QspiReady != 0U) {
		return XST_SUCCESS;
	}

	cfg = XQspiPsu_LookupConfig(XPAR_XQSPIPSU_0_BASEADDR);
	if (cfg == NULL) {
		xil_printf("      QSPI config lookup: FAIL\r\n");
		return XST_FAILURE;
	}

	status = XQspiPsu_CfgInitialize(&QspiInstance, cfg, cfg->BaseAddress);
	if (status != XST_SUCCESS) {
		xil_printf("      QSPI init: FAIL (");
		xil_printf("%d", status);
		xil_printf(")\r\n");
		return status;
	}

	(void)XQspiPsu_SetOptions(&QspiInstance,
				  XQSPIPSU_MANUAL_START_OPTION);
	(void)XQspiPsu_SetClkPrescaler(&QspiInstance,
				       XQSPIPSU_CLK_PRESCALE_32);
	/*
	 * Read each die individually with polled IO mode: the QSPI DMA path
	 * wedges in parallel mode (even with a 64-byte aligned destination),
	 * and the striped CS_BOTH/BUS_BOTH IO read returns both buses'
	 * streams interleaved into a garbled buffer.
	 */
	(void)XQspiPsu_SetReadMode(&QspiInstance, XQSPIPSU_READMODE_IO);

	QspiReady = 1U;
	return XST_SUCCESS;
}

/*
 * Select which flash die (CS) and which data bus the next transfer addresses.
 * The board is wired dual-parallel x4: XQSPIPSU_SELECT_FLASH_CS_LOWER probes
 * the lower die, CS_UPPER the upper die, and CS_BOTH makes the controller
 * interleave the two dies (the normal operating mode for a dual-parallel
 * image).  XQspiPsu_SelectFlash() takes CS and Bus as separate arguments;
 * XQSPIPSU_SELECT_MODE_SPI is a transfer-mode constant whose value (0x1)
 * happens to equal the LOWER bus selector, so passing it as the bus argument
 * silently addressed the upper die on the lower data lines.
 */
static void QspiSelectFlash(u8 flash_cs)
{
	u8 flash_bus;

	switch (flash_cs) {
	case XQSPIPSU_SELECT_FLASH_CS_UPPER:
		flash_bus = XQSPIPSU_SELECT_FLASH_BUS_UPPER;
		break;
	case XQSPIPSU_SELECT_FLASH_CS_BOTH:
		flash_bus = XQSPIPSU_SELECT_FLASH_BUS_BOTH;
		break;
	case XQSPIPSU_SELECT_FLASH_CS_LOWER:
	default:
		flash_bus = XQSPIPSU_SELECT_FLASH_BUS_LOWER;
		break;
	}

	XQspiPsu_SelectFlash(&QspiInstance, flash_cs, flash_bus);
}

/*
 * Run one command + data phase at single-bus width on the selected die(s).
 * 0 on success.
 */
static int QspiCmdData(u8 flash_cs, u8 cmd, u8 *rx, u32 rx_len)
{
	XQspiPsu_Msg msgs[2];
	u8 cmd_byte = cmd;
	int status;

	QspiSelectFlash(flash_cs);

	msgs[0].TxBfrPtr = &cmd_byte;
	msgs[0].RxBfrPtr = NULL;
	msgs[0].ByteCount = 1U;
	msgs[0].BusWidth = XQSPIPSU_SELECT_MODE_SPI;
	msgs[0].Flags = XQSPIPSU_MSG_FLAG_TX;
	msgs[0].PollData = 0U;

	msgs[1].TxBfrPtr = NULL;
	msgs[1].RxBfrPtr = rx;
	msgs[1].ByteCount = rx_len;
	msgs[1].BusWidth = XQSPIPSU_SELECT_MODE_SPI;
	msgs[1].Flags = XQSPIPSU_MSG_FLAG_RX;
	msgs[1].PollData = 0U;

	status = XQspiPsu_PolledTransfer(&QspiInstance, msgs, 2U);
	return status;
}

/*
 * SPI 03h read with 24-bit address, on the selected die(s).
 *
 * The 4-byte command/address phase is always single-I/O: 03h is a single-line
 * opcode and the flash would not understand a dual/quad address on a plain
 * 03h read.  The data phase width follows the die selection instead:
 *
 *   - CS_LOWER / CS_UPPER alone address one die on its own bus pair, so the
 *     data phase must stay single-I/O (XQSPIPSU_SELECT_MODE_SPI).
 *   - CS_BOTH drives both dies and both bus pairs; that is the controller's
 *     configured dual-parallel wiring, so the data phase must use the same
 *     bus width as the wiring or the two streams are not separated.  The
 *     STRIPE flag marks the data phase for the interleaved read.
 *
 * Passing MODE_SPI for the data phase of a CS_BOTH transfer was the old
 * bug: it returned die L's bytes in the wrong order (see the file header).
 */
static int QspiRead(u8 flash_cs, u32 addr, u8 *buf, u32 len)
{
	XQspiPsu_Msg msgs[2];
	u8 hdr[4];
	u8 data_width;
	int status;

	QspiSelectFlash(flash_cs);

	hdr[0] = QSPI_CMD_READ;
	hdr[1] = (u8)((addr >> 16) & 0xFFU);
	hdr[2] = (u8)((addr >> 8) & 0xFFU);
	hdr[3] = (u8)(addr & 0xFFU);

	msgs[0].TxBfrPtr = hdr;
	msgs[0].RxBfrPtr = NULL;
	msgs[0].ByteCount = 4U;
	msgs[0].BusWidth = XQSPIPSU_SELECT_MODE_SPI;
	msgs[0].Flags = XQSPIPSU_MSG_FLAG_TX;
	msgs[0].PollData = 0U;

	data_width = (flash_cs == XQSPIPSU_SELECT_FLASH_CS_BOTH)
		     ? XQSPIPSU_SELECT_MODE_QUADSPI
		     : XQSPIPSU_SELECT_MODE_SPI;

	msgs[1].TxBfrPtr = NULL;
	msgs[1].RxBfrPtr = buf;
	msgs[1].ByteCount = len;
	msgs[1].BusWidth = data_width;
	msgs[1].Flags = XQSPIPSU_MSG_FLAG_RX;
	/*
	 * Parallel (dual-die) mode: data from the two flashes is striped
	 * across the two buses.  The driver's GENFIFO entry needs the STRIPE
	 * flag on the data phase; without it the controller/DMA does not
	 * complete the transfer in parallel mode.
	 */
	if (flash_cs == XQSPIPSU_SELECT_FLASH_CS_BOTH) {
		msgs[1].Flags |= XQSPIPSU_MSG_FLAG_STRIPE;
	}
	msgs[1].PollData = 0U;

	status = XQspiPsu_PolledTransfer(&QspiInstance, msgs, 2U);
	return status;
}

static u32 GetLe32(const u8 *p)
{
	return (u32)p[0] | ((u32)p[1] << 8) | ((u32)p[2] << 16) |
	       ((u32)p[3] << 24);
}

/*
 * Reassemble the striped dual-parallel image from the two per-die reads.
 *
 * Die L holds image bytes 0,2,4,... and die U holds 1,3,5,..., so image byte
 * n comes from die (L + (n&1)) at die offset (n>>1).  Writing the result
 * into img[] restores the image's own byte order, which is what makes the
 * "XNLX" magic contiguous again.
 *
 * Returns 0 if both reads succeeded; -1 otherwise (a partial image must not
 * be searched, or a missing die would look like a corrupt header).
 */
static int QspiReassembleImage(const u8 *die_lo, const u8 *die_hi,
			       u32 len_each, u8 *img)
{
	u32 n;

	for (n = 0U; n < 2U * len_each; n += 2U) {
		img[n] = die_lo[n >> 1];
		img[n + 1U] = die_hi[n >> 1];
	}
	return 0;
}

/*
 * Read the boot image header and locate "XNLX".
 *
 * Strategy: read the same address range from each die separately (each read
 * is a plain single-die transfer, the only path already proven to return
 * correctly ordered bytes), then reassemble.  Attempting one CS_BOTH striped
 * read is deliberately avoided here: the striped path is the one that
 * returned the byte-scrambled word 0 in the first place, and keeping the two
 * dies on separately verified paths makes the result interpretable - if the
 * magic is missing we can say which die disagrees.
 */
static int QspiCheckHeader(void)
{
	u8 lo[QSPI_SCAN_BYTES_DIE] __attribute__((aligned(64)));
	u8 hi[QSPI_SCAN_BYTES_DIE] __attribute__((aligned(64)));
	u8 img[2U * QSPI_SCAN_BYTES_DIE];
	u32 n;
	int found = -1;
	int fail = 0;

	xil_printf("      header scan: %u B/die -> %u B reassembled image\r\n",
		  (unsigned int)QSPI_SCAN_BYTES_DIE,
		  (unsigned int)(2U * QSPI_SCAN_BYTES_DIE));

	if (QspiRead(XQSPIPSU_SELECT_FLASH_CS_LOWER, 0U, lo,
		     sizeof(lo)) != XST_SUCCESS) {
		xil_printf("      header read: FAIL (lower die)\r\n");
		return TEST_FAIL;
	}
	if (QspiRead(XQSPIPSU_SELECT_FLASH_CS_UPPER, 0U, hi,
		     sizeof(hi)) != XST_SUCCESS) {
		xil_printf("      header read: FAIL (upper die)\r\n");
		return TEST_FAIL;
	}
	if (QspiReassembleImage(lo, hi, sizeof(lo), img) != 0) {
		xil_printf("      header read: FAIL (reassemble)\r\n");
		return TEST_FAIL;
	}

	/* Per-die word 0: shows what each die really returned. */
	xil_printf("      die L word 0: ");
	QspiPrintHex32(GetLe32(&lo[0]));
	xil_printf("   die U word 0: ");
	QspiPrintHex32(GetLe32(&hi[0]));
	xil_printf("\r\n");

	/* Search the reassembled image, not either die on its own. */
	for (n = 0U; n + 4U <= (u32)sizeof(img); n++) {
		if ((img[n] == 'X') && (img[n + 1U] == 'N') &&
		    (img[n + 2U] == 'L') && (img[n + 3U] == 'X')) {
			found = (int)n;
			break;
		}
	}

	if (found >= 0) {
		xil_printf("      boot header: PASS (XNLX at image offset 0x%x)\r\n",
			   (unsigned int)found);
	} else {
		xil_printf("      boot header: FAIL (XNLX not in %u B image;"
			   " flash empty or not a Versal PDI)\r\n",
			   (unsigned int)sizeof(img));
		fail = 1;
	}

	xil_printf("      image word 0: ");
	QspiPrintHex32(GetLe32(&img[0]));
	xil_printf("   image word 0x14: ");
	QspiPrintHex32(GetLe32(&img[0x14]));
	xil_printf("\r\n");

	return (fail != 0) ? TEST_FAIL : TEST_PASS;
}

int Test_Qspi(void)
{
	u8 id[4];
	u8 id_upper[4];
	int fail = 0;
	int status;
	int i;
	int header;

	xil_printf("--- QSPI test (TC-05, read-only subset) ---\r\n");

	if (Thermal_Checkpoint("qspi init") != 0) {
		xil_printf("      ABORT (thermal)\r\n");
		return TEST_FAIL;
	}

	status = QspiInit();
	if (status != XST_SUCCESS) {
		return TEST_FAIL;
	}

	/* JEDEC ID: 0x9F then 3 bytes (mfgr, type, capacity), on the LOWER die.
	 * The board is dual-parallel, so the same ID must also be returned by
	 * the UPPER die; a missing or mismatched upper die is a fault. */
	for (i = 0; i < 3; i++) {
		id[i] = 0U;
	}
	status = QspiCmdData(XQSPIPSU_SELECT_FLASH_CS_LOWER, QSPI_CMD_READ_ID,
			     id, 3U);
	if (status != XST_SUCCESS) {
		xil_printf("      JEDEC ID read (lower die): FAIL (");
		xil_printf("%d", status);
		xil_printf(")\r\n");
		return TEST_FAIL;
	}

	xil_printf("      JEDEC ID (lower): ");
	I2c_PrintHex8(id[0]);
	xil_printf(" ");
	I2c_PrintHex8(id[1]);
	xil_printf(" ");
	I2c_PrintHex8(id[2]);
	xil_printf("  ");
	xil_printf("%s", VendorName(id[0]));
	xil_printf("\r\n");

	if (id[0] == 0x00U || id[0] == 0xFFU) {
		xil_printf("      device detect: FAIL (no response)\r\n");
		fail = 1;
	}

	/* Probe the upper die and require it to match the lower die. */
	for (i = 0; i < 3; i++) {
		id_upper[i] = 0U;
	}
	status = QspiCmdData(XQSPIPSU_SELECT_FLASH_CS_UPPER, QSPI_CMD_READ_ID,
			     id_upper, 3U);
	if (status != XST_SUCCESS) {
		xil_printf("      JEDEC ID read (upper die): FAIL (");
		xil_printf("%d", status);
		xil_printf(")\r\n");
		fail = 1;
	} else {
		xil_printf("      JEDEC ID (upper): ");
		I2c_PrintHex8(id_upper[0]);
		xil_printf(" ");
		I2c_PrintHex8(id_upper[1]);
		xil_printf(" ");
		I2c_PrintHex8(id_upper[2]);
		xil_printf("\r\n");

		if (id_upper[0] == 0x00U || id_upper[0] == 0xFFU) {
			xil_printf("      upper die: FAIL (no response)\r\n");
			fail = 1;
		} else if (id_upper[0] != id[0] || id_upper[1] != id[1] ||
			   id_upper[2] != id[2]) {
			xil_printf("      upper die: FAIL (ID mismatch vs lower)\r\n");
			fail = 1;
		} else {
			xil_printf("      upper die: PASS (matches lower)\r\n");
		}
	}

	/*
	 * Boot header.  Handled by QspiCheckHeader(), which reads each die
	 * separately and reassembles the striped image before searching for
	 * the magic (see the file header for why a single-die search cannot
	 * ever find it).
	 */
	Thermal_Checkpoint("qspi header");
	header = QspiCheckHeader();
	if (header != TEST_PASS) {
		fail = 1;
	}

	xil_printf("      erase/program scratch (TC-05.2): INFO (not run, read-only stage)\r\n");

	return (fail != 0) ? TEST_FAIL : TEST_PASS;
}
