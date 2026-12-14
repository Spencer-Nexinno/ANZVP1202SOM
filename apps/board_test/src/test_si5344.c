/*
 * test_si5344.c - "c) Si5344" menu entry: program and verify the Si5344B-D
 * clock generator (Requirments.md TC-03 / FR-02.9).
 *
 * The authoritative register image is Docs/Si5344-RevD-VP1202-Registers.txt
 * (ClockBuilder Pro Rev-D for VP1202). CMake converts it at build time into
 * si5344_registers.h, preserving file order, every preamble/postamble write
 * and the documented 300 ms delay; this module only replays that table.
 *
 * Verification performed here:
 *   - the device answers on PS I2C0 (bus walk semantics: behind the SOM mux
 *     if needed, channel found by probe)
 *   - the whole image is written without a single bus error
 *   - the final postamble registers read back with the programmed values
 *     (this is the PASS criterion)
 *   - the device ID and the status/outputs table of the reference are read
 *     back and printed
 * The OUT0..OUT2 156.25 MHz check of TC-03 needs a frequency counter on the
 * GT refclk lines and cannot be done from firmware.
 */

#include "xil_printf.h"
#include "xil_types.h"
#include "xstatus.h"
#include "sleep.h"

#include "i2c_util.h"
#include "si5344_registers.h"
#include "thermal_guard.h"
#include "tests.h"

#define SI5344_ADDR_I2C		0x68U	/* Si5344B-D-GMR on I2C0	*/

/* Si5344 uses an 8-bit register address with a page register at 0x01:
 *   select page  -> write {0x01, page}
 *   write reg    -> write {reg[7:0], value}
 *   read reg     -> 1-byte pointer + repeated-start read
 * The old code treated the part as 16-bit addressed (3-byte bursts and
 * I2c_ReadPtr16), which is the wrong protocol and explains the bad postamble
 * readback at 0x0B24. */
#define SI5344_PAGE_REG		0x01U

/*
 * Registers 0x000C/0x000E flag decode.  The Si5344 datasheet is not available
 * on this machine, so these are the bit positions the reference application
 * used: all three flags sit in the low bits, which is consistent with the
 * captured wire value 0xC0 decoding to SYSINCAL=0 LOSXAXB=0 XAXB_ERR=0 (the
 * upper bits are the input LOS/LOL group, reported verbatim in the table).
 * The raw byte is always printed next to the decode so the report stays
 * checkable against the datasheet.
 */
#define SI5344_0C_SYSINCAL	(1U << 2)
#define SI5344_0C_LOSXAXB	(1U << 1)
#define SI5344_0C_XAXB_ERR	(1U << 0)

/*
 * Device identification registers, all on page 0x0000.  These are the rows
 * the reference prints: PN_BASE lo/hi at 0x0002/0x0003 (the part number the
 * reference shows is those two bytes in that order, 0x44 0x53 for Si5344),
 * GRADE 0x0004, DEVICE_REV 0x0005, I2C_ADDR 0x000B.
 */
#define SI5344_REG_PN_LO	0x0002U
#define SI5344_REG_PN_HI	0x0003U
#define SI5344_REG_GRADE	0x0004U
#define SI5344_REG_DEV_REV	0x0005U
#define SI5344_REG_I2C_ADDR	0x000BU

/* Status latches, page 0x0000. */
#define SI5344_REG_STATUS_0C	0x000CU
#define SI5344_REG_STATUS_0E	0x000EU

/* Design/OPN ASCII ID fields, page 0x0002. */
#define SI5344_REG_DESIGN_ID	0x026BU
#define SI5344_REG_OPN_ID	0x0278U
#define SI5344_ID_LEN		8U
#define SI5344_OPN_LEN		5U

/* Postamble registers that must read back after the image completes; the
 * last row of the register file programs 0x0B24/0x0B25 as the final
 * "device configured" marker pair. */
static const struct {
	u16 reg;
	u8 expected;
} SI5344_READBACK_CHECK[] = {
	{ 0x0B24U, 0xC3U },	/* last postamble write in the image	*/
	{ 0x0B25U, 0x02U },	/* last postamble write in the image	*/
};

/* Cached page so a run of registers in the same page does not re-select it.
 * UINT16_MAX forces a select before the first access. */
static u16 Si5344_CurrentPage = 0xFFFFU;

static int Si5344_PageSelect(u8 page)
{
	u8 cmd[2];

	if (Si5344_CurrentPage == (u16)page) {
		return XST_SUCCESS;
	}
	/* Page register is an ordinary 8-bit address: {0x01, page}. */
	cmd[0] = SI5344_PAGE_REG;
	cmd[1] = page;
	if (I2c_Write(SI5344_ADDR_I2C, cmd, 2) != XST_SUCCESS) {
		return XST_FAILURE;
	}
	Si5344_CurrentPage = (u16)page;
	return XST_SUCCESS;
}

static int Si5344_WriteReg(u16 reg, u8 value)
{
	u8 burst[2];
	int status;

	status = Si5344_PageSelect((u8)(reg >> 8));
	if (status != XST_SUCCESS) {
		return status;
	}
	/* Offset is one byte once the page is selected. */
	burst[0] = (u8)(reg & 0xFFU);
	burst[1] = value;
	return I2c_Write(SI5344_ADDR_I2C, burst, 2);
}

static int Si5344_ReadReg(u16 reg, u8 *value)
{
	int status;

	status = Si5344_PageSelect((u8)(reg >> 8));
	if (status != XST_SUCCESS) {
		return status;
	}
	/* One-byte pointer + repeated-start read, not a 16-bit pointer. */
	return I2c_ReadReg(SI5344_ADDR_I2C, (u8)(reg & 0xFFU), value);
}

/*
 * Locate the device on the plain bus or behind one channel of the SOM mux,
 * leaving the mux on the working channel. Returns 1 when found.
 */
static int Si5344_Locate(void)
{
	unsigned int ch;

	/* BOARD_I2C3 (Docs/I2C_BUS.xlsx), i.e. SOM mux channel 3.  Trying the
	 * wired channel first keeps the plain-bus probe from being misled by a
	 * channel another test left selected. */
	if (I2c_MuxSelect(I2C_ADDR_MUX_SOM, 3U) == XST_SUCCESS &&
	    I2c_Probe(SI5344_ADDR_I2C) == XST_SUCCESS) {
		return 1;
	}
	if (I2c_Probe(SI5344_ADDR_I2C) == XST_SUCCESS) {
		return 1;
	}
	for (ch = 0U; ch < 4U; ch++) {
		if (I2c_MuxSelect(I2C_ADDR_MUX_SOM, ch) != XST_SUCCESS) {
			continue;
		}
		if (I2c_Probe(SI5344_ADDR_I2C) == XST_SUCCESS) {
			return 1;
		}
	}
	(void)I2c_MuxDisable(I2C_ADDR_MUX_SOM);
	return 0;
}

/* Registers the reference application dumps at the end of the test, in the
 * order and with the labels it prints.  Field width is 27 characters so the
 * value column starts at column 36. */
static const struct {
	u16 reg;
	const char *label;
} SI5344_STATUS_ROWS[] = {
	{ 0x0002U, "PN_BASE lo" },
	{ 0x0003U, "PN_BASE hi" },
	{ 0x0004U, "GRADE" },
	{ 0x0005U, "DEVICE_REV" },
	{ 0x000BU, "I2C_ADDR" },
	{ 0x000CU, "SYSINCAL/LOSXAXB/XAXB_ERR" },
	{ 0x000DU, "LOS[3:0] OOF[7:4]" },
	{ 0x000EU, "LOL/HOLD" },
	{ 0x000FU, "CAL_PLL" },
	{ 0x0011U, "sticky 0x0C" },
	{ 0x0012U, "sticky 0x0D" },
	{ 0x0013U, "sticky 0x0E" },
	{ 0x00E2U, "ACTIVE_NVM_BANK" },
	{ 0x00FEU, "DEVICE_READY" },
	{ 0x0102U, "OUTALL_DISABLE_LOW" },
	{ 0x0112U, "OUT0 cfg" },
	{ 0x0117U, "OUT1 cfg" },
	{ 0x0126U, "OUT2 cfg" },
	{ 0x012BU, "OUT3 cfg" },
};

/* Space separated byte dump, used for the ASCII design/OPN ID fields. */
static void Si5344_PrintId(u16 start, u8 len)
{
	u8 i;

	for (i = 0U; i < len; i++) {
		u8 value = 0U;

		if (Si5344_ReadReg((u16)(start + i), &value) != XST_SUCCESS) {
			value = 0U;
		}
		xil_printf("%s%02X", (i == 0U) ? "" : " ", value);
	}
}

int Test_Si5344(void)
{
	unsigned int i;
	unsigned int j;
	unsigned int written = 0U;
	int status;
	int failures = 0;
	u8 pn_hi = 0U;
	u8 pn_lo = 0U;
	u8 reg8 = 0U;

	xil_printf("\r\n--- Si5344 test ---\r\n");

	if (Thermal_Checkpoint("si5344") != 0) {
		return TEST_FAIL;
	}

	if (!Si5344_Locate()) {
		xil_printf("  Si5344 0x%x: FAIL (no ACK on I2C0 or behind SOM mux)\r\n",
			   SI5344_ADDR_I2C);
		return TEST_FAIL;
	}

	/* --- program the full Rev-D image, file order, with the 300 ms
	 *     delay taken straight from the table --- */
	for (i = 0U; i < SI5344_REGISTER_IMAGE_COUNT; i++) {
		const Si5344Operation *op = &SI5344_REGISTER_IMAGE[i];

		if ((i & 0x1FU) == 0U && Thermal_Checkpoint("si5344 load") != 0) {
			xil_printf("  load aborted by thermal guard at op %u\r\n", i);
			return TEST_FAIL;
		}
		if (op->delay_ms != 0U) {
			(void)usleep(op->delay_ms * 1000U);
			continue;
		}
		status = Si5344_WriteReg(op->address, op->value);
		if (status != XST_SUCCESS) {
			xil_printf("  write ");
			I2c_PrintHex16(op->address);
			xil_printf(" = ");
			I2c_PrintHex8(op->value);
			xil_printf(": FAIL (op %u)\r\n", i);
			failures++;
			/* One bad register usually means the bus wedged:
			 * do not hammer 400 more failing transactions. */
			if (failures >= 3) {
				return TEST_FAIL;
			}
		}
	}
	if (failures != 0) {
		xil_printf("  register image load: FAIL (%d write errors)\r\n",
			   failures);
		return TEST_FAIL;
	}

	/* Distinct register addresses programmed, which is what the reference
	 * counts: CBPro writes 0x0540, 0x0B24 and 0x0B25 twice (preamble and
	 * postamble) and still reports one write per register. */
	for (i = 0U; i < SI5344_REGISTER_IMAGE_COUNT; i++) {
		if (SI5344_REGISTER_IMAGE[i].delay_ms != 0U) {
			continue;
		}
		for (j = 0U; j < i; j++) {
			if (SI5344_REGISTER_IMAGE[j].delay_ms == 0U &&
			    SI5344_REGISTER_IMAGE[j].address ==
			    SI5344_REGISTER_IMAGE[i].address) {
				break;
			}
		}
		if (j == i) {
			written++;
		}
	}
	xil_printf("  %u registers written (CBPro design VP1202)\r\n", written);

	/* --- PASS criterion: the postamble markers must read back --- */
	for (i = 0U; i < (sizeof(SI5344_READBACK_CHECK) /
			  sizeof(SI5344_READBACK_CHECK[0])); i++) {
		u8 readback = 0U;

		status = Si5344_ReadReg(SI5344_READBACK_CHECK[i].reg, &readback);
		if (status != XST_SUCCESS) {
			xil_printf("  readback ");
			I2c_PrintHex16(SI5344_READBACK_CHECK[i].reg);
			xil_printf(": FAIL\r\n");
			return TEST_FAIL;
		}
		if (readback != SI5344_READBACK_CHECK[i].expected) {
			xil_printf("  readback ");
			I2c_PrintHex16(SI5344_READBACK_CHECK[i].reg);
			xil_printf(" = ");
			I2c_PrintHex8(readback);
			xil_printf(", expected ");
			I2c_PrintHex8(SI5344_READBACK_CHECK[i].expected);
			xil_printf(": FAIL\r\n");
			return TEST_FAIL;
		}
	}

	/* --- device ID must be readable (TC-03 criterion) --- */
	status = Si5344_ReadReg(SI5344_REG_PN_LO, &pn_lo);
	status |= Si5344_ReadReg(SI5344_REG_PN_HI, &pn_hi);
	if (status != XST_SUCCESS ||
	    ((pn_lo == 0x00U && pn_hi == 0x00U) ||
	     (pn_lo == 0xFFU && pn_hi == 0xFFU))) {
		xil_printf("  device ID read: FAIL\r\n");
		return TEST_FAIL;
	}
	xil_printf("  part number: 0x%02X%02X\r\n", pn_lo, pn_hi);

	/* --- headline status bytes, then the full status register table --- */
	if (Si5344_ReadReg(SI5344_REG_STATUS_0C, &reg8) != XST_SUCCESS) {
		xil_printf("  0x000C status: FAIL\r\n");
		return TEST_FAIL;
	}
	xil_printf("  0x000C status: 0x%02X (SYSINCAL=%u LOSXAXB=%u XAXB_ERR=%u)\r\n",
		   reg8,
		   (unsigned int)((reg8 & SI5344_0C_SYSINCAL) != 0U),
		   (unsigned int)((reg8 & SI5344_0C_LOSXAXB) != 0U),
		   (unsigned int)((reg8 & SI5344_0C_XAXB_ERR) != 0U));

	if (Si5344_ReadReg(SI5344_REG_STATUS_0E, &reg8) != XST_SUCCESS) {
		xil_printf("  0x000E status: FAIL\r\n");
		return TEST_FAIL;
	}
	xil_printf("  0x000E status: 0x%02X - free-run on 48 MHz XTAL (no inputs enabled, LOL/HOLD expected)\r\n",
		   reg8);

	for (i = 0U; i < (sizeof(SI5344_STATUS_ROWS) /
			  sizeof(SI5344_STATUS_ROWS[0])); i++) {
		if (Si5344_ReadReg(SI5344_STATUS_ROWS[i].reg, &reg8) != XST_SUCCESS) {
			xil_printf("  0x%04X %-27sREAD FAIL\r\n",
				   SI5344_STATUS_ROWS[i].reg,
				   SI5344_STATUS_ROWS[i].label);
			return TEST_FAIL;
		}
		xil_printf("  0x%04X %-27s0x%02X\r\n",
			   SI5344_STATUS_ROWS[i].reg,
			   SI5344_STATUS_ROWS[i].label, reg8);
	}

	xil_printf("  DESIGN_ID (0x026B): ");
	Si5344_PrintId(SI5344_REG_DESIGN_ID, SI5344_ID_LEN);
	xil_printf("\r\n");

	xil_printf("  OPN_ID (0x0278): ");
	Si5344_PrintId(SI5344_REG_OPN_ID, SI5344_OPN_LEN);
	xil_printf("\r\n");

	return TEST_PASS;
}
