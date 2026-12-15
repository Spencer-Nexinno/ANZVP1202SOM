/*
 * test_qspi.c - TC-05 QSPI flash verification, read-only subset.
 *
 * The QSPI is wired for dual-parallel x4 (XPAR_QSPI_CONNECTION_MODE == 2,
 * bus width 2 in xparameters.h).  This test initialises the PS QSPI
 * controller, validates the JEDEC ID against a table of known vendors, and
 * reads the first bytes of the flash to locate the Versal PDI boot header
 * ("XNLX").  It never erases or programs: the destructive scratch test of
 * TC-05.2 (save/erase/write/restore on first/last sector) stays behind this
 * read-only stage until the read path is trusted on silicon.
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

	QspiReady = 1U;
	return XST_SUCCESS;
}

/*
 * Select which flash die (CS) the next transfer addresses.  The board is
 * wired dual-parallel x4: XQSPIPSU_SELECT_FLASH_CS_LOWER probes the lower
 * die, CS_UPPER the upper die, and CS_BOTH makes the controller interleave
 * the two dies (the normal operating mode for a dual-parallel image).
 */
static void QspiSelectFlash(u8 flash_cs)
{
	XQspiPsu_SelectFlash(&QspiInstance, flash_cs,
			     XQSPIPSU_SELECT_MODE_SPI);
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

/* SPI 03h read with 24-bit address, single-bus, on the selected die(s). */
static int QspiRead(u8 flash_cs, u32 addr, u8 *buf, u32 len)
{
	XQspiPsu_Msg msgs[2];
	u8 hdr[4];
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

	msgs[1].TxBfrPtr = NULL;
	msgs[1].RxBfrPtr = buf;
	msgs[1].ByteCount = len;
	msgs[1].BusWidth = XQSPIPSU_SELECT_MODE_SPI;
	msgs[1].Flags = XQSPIPSU_MSG_FLAG_RX;
	msgs[1].PollData = 0U;

	status = XQspiPsu_PolledTransfer(&QspiInstance, msgs, 2U);
	return status;
}

static u32 GetLe32(const u8 *p)
{
	return (u32)p[0] | ((u32)p[1] << 8) | ((u32)p[2] << 16) |
	       ((u32)p[3] << 24);
}

int Test_Qspi(void)
{
	u8 id[4];
	u8 id_upper[4];
	u8 head[256];
	int fail = 0;
	int status;
	int i;
	int found = -1;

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

	/* Boot header: the Versal PDI in this release carries the ASCII ID
	 * "XNLX" (little-endian 0x584C4E58) at offset 0x14 of the header.
	 * The old "XNLZ" search could never match real silicon and made the
	 * test fail unconditionally.  Select both dies so the controller
	 * interleaves across the dual-parallel pair (the normal boot mode). */
	Thermal_Checkpoint("qspi header");
	if (QspiRead(XQSPIPSU_SELECT_FLASH_CS_BOTH, 0U, head,
		     sizeof(head)) != XST_SUCCESS) {
		xil_printf("      header read: FAIL\r\n");
		fail = 1;
	} else {
		for (i = 0; i <= (int)sizeof(head) - 4; i++) {
			if (head[i] == 'X' && head[i + 1] == 'N' &&
			    head[i + 2] == 'L' && head[i + 3] == 'X') {
				found = i;
				break;
			}
		}
		if (found >= 0) {
			xil_printf("      boot header: PASS (XNLX at ");
			QspiPrintHex32((u32)found);
			xil_printf(")\r\n");
		} else {
			xil_printf("      boot header: FAIL (XNLX not in first 256 B)\r\n");
			fail = 1;
		}
		/* first word is the width-detection / header field,
		 * informative only */
		xil_printf("      flash word 0: ");
		QspiPrintHex32(GetLe32(&head[0]));
		xil_printf("\r\n");
	}

	xil_printf("      erase/program scratch (TC-05.2): INFO (not run, read-only stage)\r\n");

	return (fail != 0) ? TEST_FAIL : TEST_PASS;
}
