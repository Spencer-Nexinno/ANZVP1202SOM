/*
 * test_spi.c - TC-05.2 sibling: PS SPI0 CS0..CS2 JEDEC/status read.
 *
 * Read-only member of the SPI family: brings up PS SPI0 (LPD MIO12-17,
 * FR-02.5) at a safe prescaler and performs single-I/O 0x9F JEDEC ID and
 * 0x05 status reads on CS0..CS2.  Nothing is ever programmed or erased;
 * the destructive erase/write stage stays explicitly deferred.
 *
 * A Chip Select with no strapped device reads back 0x00 or 0xFF and is
 * reported "no device", which is not by itself a failure: PASS requires at
 * least one CS to answer with a plausible JEDEC ID.
 */

#include "xil_printf.h"
#include "xil_types.h"
#include "xstatus.h"

#include "xspips.h"

#include "i2c_util.h"
#include "thermal_guard.h"
#include "tests.h"

#define SPI_CMD_READ_ID		0x9FU	/* JEDEC ID, single I/O        */
#define SPI_CMD_READ_STATUS	0x05U	/* WIP/WEL status byte         */
#define SPI_CS_COUNT		3U
#define SPI_FRAME_MAX		8U	/* opcode + up to 7 reply bytes */

static XSpiPs SpiInstance;
static u8 SpiReady;

static int SpiInit(void)
{
	XSpiPs_Config *cfg;
	int status;

	if (SpiReady != 0U) {
		return XST_SUCCESS;
	}

	cfg = XSpiPs_LookupConfig(XPAR_XSPIPS_0_BASEADDR);
	if (cfg == NULL) {
		xil_printf("      SPI0 config lookup: FAIL\r\n");
		return XST_FAILURE;
	}

	status = XSpiPs_CfgInitialize(&SpiInstance, cfg, cfg->BaseAddress);
	if (status != XST_SUCCESS) {
		xil_printf("      SPI0 init: FAIL (");
		xil_printf("%d", status);
		xil_printf(")\r\n");
		return status;
	}

	status = XSpiPs_SetOptions(&SpiInstance,
				   XSPIPS_MASTER_OPTION |
				   XSPIPS_FORCE_SSELECT_OPTION);
	if (status != XST_SUCCESS) {
		xil_printf("      SPI0 options: FAIL (");
		xil_printf("%d", status);
		xil_printf(")\r\n");
		return status;
	}

	(void)XSpiPs_SetClkPrescaler(&SpiInstance, XSPIPS_CLK_PRESCALE_256);

	SpiReady = 1U;
	return XST_SUCCESS;
}

/*
 * One command byte immediately followed by a receive phase, kept as a SINGLE
 * transfer so the slave select stays asserted for the whole frame.  The
 * driver (XSpiPs_PolledTransfer) de-asserts every slave select (writes
 * XSPIPS_CR_SSCTRL_MASK) at the end of each call in manual-SS mode, so
 * splitting the opcode and the read across two calls drops CS mid-frame and
 * the flash aborts the command.
 *
 * The opcode and the rx_len read bytes are carried in one contiguous buffer:
 * the opcode occupies byte 0 and the reply lands in bytes 1..rx_len.  A
 * single PolledTransfer with SendBufPtr == RecvBufPtr == the buffer clocks
 * the opcode out while capturing the reply bytes into the tail.
 */
static int SpiCmdRead(u8 cs, u8 cmd, u8 *rx, u32 rx_len)
{
	u8 frame[SPI_FRAME_MAX];
	u32 i;
	int status;

	if (rx_len == 0U || rx_len > (SPI_FRAME_MAX - 1U)) {
		return XST_FAILURE;
	}

	/* XSpiPs_SetSlaveSelect() takes a SLAVE NUMBER, not an active-low bit
	 * mask: in FORCE_SSELECT mode the driver itself computes ~(1 << number).
	 * Passing (1 << cs) probed SS1/SS2/SS4 instead of SS0/SS1/SS2. */
	status = XSpiPs_SetSlaveSelect(&SpiInstance, cs);
	if (status != XST_SUCCESS) {
		return status;
	}

	frame[0] = cmd;
	for (i = 0U; i < rx_len; i++) {
		frame[1U + i] = 0U;
	}

	/* Single transfer: clock the opcode out of frame[0] while the reply
	 * bytes are captured into frame[1..rx_len].  CS stays low throughout. */
	status = XSpiPs_PolledTransfer(&SpiInstance, frame, frame, 1U + rx_len);
	if (status != XST_SUCCESS) {
		return status;
	}

	for (i = 0U; i < rx_len; i++) {
		rx[i] = frame[1U + i];
	}
	return XST_SUCCESS;
}

static int AllSame(const u8 *p, u32 len, u8 val)
{
	u32 i;

	for (i = 0U; i < len; i++) {
		if (p[i] != val) {
			return 0;
		}
	}
	return 1;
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

int Test_Spi(void)
{
	u8 id[3];
	u8 st[2];
	unsigned int cs;
	int devices = 0;
	int fail = 0;

	xil_printf("--- SPI test (TC-05 family: PS SPI0 JEDEC/status, read-only) ---\r\n");

	if (Thermal_Checkpoint("spi") != 0) {
		xil_printf("      ABORT (thermal)\r\n");
		return TEST_FAIL;
	}

	if (SpiInit() != XST_SUCCESS) {
		return TEST_FAIL;
	}

	for (cs = 0U; cs < SPI_CS_COUNT; cs++) {
		xil_printf("      CS%u: ", (int)cs);

		id[0] = 0U; id[1] = 0U; id[2] = 0U;
		if (SpiCmdRead((u8)cs, SPI_CMD_READ_ID, id, 3U)
			    != XST_SUCCESS) {
			xil_printf("transfer FAIL\r\n");
			fail = 1;
			continue;
		}

		if (AllSame(id, 3U, 0x00U) || AllSame(id, 3U, 0xFFU)) {
			xil_printf("no device\r\n");
			continue;
		}

		devices++;
		I2c_PrintHex8(id[0]);
		xil_printf(" ");
		I2c_PrintHex8(id[1]);
		xil_printf(" ");
		I2c_PrintHex8(id[2]);
		xil_printf("  ");
		xil_printf("%s", VendorName(id[0]));

		st[0] = 0U; st[1] = 0U;
		if (SpiCmdRead((u8)cs, SPI_CMD_READ_STATUS, st, 2U)
			    == XST_SUCCESS) {
			xil_printf("  status ");
			I2c_PrintHex8(st[1]);
			if ((st[1] & 0x01U) != 0U) {
				xil_printf(" (WIP)");
			}
		} else {
			xil_printf("  status: no read");
			fail = 1;
		}
		xil_printf("\r\n");

		if (Thermal_Checkpoint("spi") != 0) {
			xil_printf("      ABORT (thermal)\r\n");
			return TEST_FAIL;
		}
	}

	if (devices == 0) {
		xil_printf("      device detect: FAIL (no CS answered)\r\n");
		fail = 1;
	}

	xil_printf("      erase/program: INFO (not run, read-only stage)\r\n");

	return (fail != 0) ? TEST_FAIL : TEST_PASS;
}
