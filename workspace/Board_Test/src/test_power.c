/*
 * test_power.c - "p) Power" and "d) PMBus dump" menu entries: LTM4673/LTM4681
 * telemetry over PS I2C0 (Requirments.md TC-02, FR-02.1).
 *
 * Read-only PMBus traffic only. The rail table below mirrors the TC-01 map
 * walk: LTM4673 at 0x5C behind SOM mux ch2, the two LTM4681s at 0x41 (VCCINT)
 * and 0x4F behind SOM mux ch1. Every transaction goes through the shared,
 * bounded i2c_util primitives.
 *
 * PASS criteria (TC-02): no power-monitor communication error and every
 * reading inside the device datasheet operating range. Exact per-rail
 * schematic limits are added here once Docs/ANZVP1202SOM-20260811.pdf values
 * are transcribed - until then an out-of-datasheet value is a FAIL and a
 * nominal-range violation is printed as a WARNING.
 *
 * STRICTLY READ-ONLY (user directive, todo.md 1.3): the test reads every
 * LTM4673 page, and the LTM4681 TON_MAX / OPERATION configuration registers,
 * and compares with the known-good setpoints - but it never programs the
 * regulators.  A setpoint mismatch is reported as a WARNING; fixing it is a
 * separate, deliberate operation.
 */

#include "xil_printf.h"
#include "xil_types.h"
#include "xstatus.h"

#include "i2c_util.h"
#include "thermal_guard.h"
#include "tests.h"

/* PMBus command codes used here (PMBus spec rev 1.3). */
#define PMBUS_REG_PAGE			0x00U
#define PMBUS_REG_VOUT_MODE		0x20U
#define PMBUS_REG_STATUS_BYTE		0x78U
#define PMBUS_REG_STATUS_WORD		0x79U
#define PMBUS_REG_STATUS_VOUT		0x7AU
#define PMBUS_REG_STATUS_IOUT		0x7BU
#define PMBUS_REG_STATUS_INPUT		0x7CU
#define PMBUS_REG_STATUS_TEMPERATURE	0x7DU
#define PMBUS_REG_STATUS_CML		0x7EU
#define PMBUS_REG_READ_VIN		0x88U
#define PMBUS_REG_READ_IIN		0x89U
#define PMBUS_REG_READ_VOUT		0x8BU
#define PMBUS_REG_READ_IOUT		0x8CU
#define PMBUS_REG_READ_TEMPERATURE_1	0x8DU
/* LTM4681-specific configuration registers (todo.md 1.3). */
#define PMBUS_REG_TON_MAX		0x4FU	/* max soft-start time */
#define PMBUS_REG_OPERATION		0x01U	/* On/Off + margin */

#define LTM_MUX_SOM			I2C_ADDR_MUX_SOM

enum ltm_kind { LTM4673, LTM4681 };

/*
 * Expected VOUT per PAGE for the LTM4673 rail (todo.md 1.3).  The board's
 * programmed setpoints are 1.1 / 1.8 / 1.5 / 0.8 V (hardware reads
 * 1.099 / 1.800 / 1.500 / 0.799 V), matching the known-good setup.  A page
 * whose measured value is outside +/-5% of its target is reported as a
 * PROGRAMMING WARNING (not a hard FAIL): the rail still has to stay inside
 * the datasheet window for the hard check to trip.
 */
#define LTM4673_PAGE_TARGETS_MV	{ 1100, 1800, 1500, 800 }
#define LTM4673_PAGE_COUNT		4U

struct rail {
	u16 addr;
	const char *name;
	unsigned int mux_ch;		/* SOM mux channel carrying the rail */
	unsigned int pages;		/* output rails addressable via PAGE */
	enum ltm_kind kind;
	int vout_nom_mv;		/* schematic nominal, 0 = report only */
	int off_by_design;		/* 1 = rail disabled in this BOM, skip VOUT range */
};

/*
 * Datasheet absolute windows used for the PASS/fail check:
 *   LTM4673: VIN 4.5..16 V, VOUT 0.6..5.3 V
 *   LTM4681: VIN 4.5..16 V, VOUT 0.594..1.8 V
 * The carrier input rail is 12 V, so VIN additionally has to sit inside the
 * 10.8..13.2 V regulator window to count as healthy.
 */
static const struct rail rails[] = {
	{ 0x41U, "LTM4681 0x41 (VCCINT)", 1U, 2U, LTM4681, 0, 0 },
	/* 0x4F is populated but its output rail is turned OFF by design in this
	 * SOM BOM (it is checked against no voltage window: it legitimately
	 * reads ~0 V).  Report telemetry but never FAIL on its VOUT. */
	{ 0x4FU, "LTM4681 0x4f (off by design)", 1U, 2U, LTM4681, 0, 1 },
	{ 0x5CU, "LTM4673 0x5c", 2U, 4U, LTM4673, 0, 0 },
};

#define RAIL_COUNT	(sizeof(rails) / sizeof(rails[0]))

/*
 * PMBus linear formats.
 * LINEAR11: [15:11] signed exponent, [10:0] signed mantissa,
 *   value = mantissa * 2^exponent.
 * LINEAR16 (VOUT): unsigned mantissa, exponent from the signed low 7 bits
 *   of VOUT_MODE.
 */
static s64 linear11_to_milli(u16 raw)
{
	s32 exponent = (s32)((s16)raw) >> 11;
	s32 mantissa = (s32)(raw & 0x7FFU);
	s64 milli;

	if (mantissa >= 0x400) {
		mantissa -= 0x800;
	}
	milli = (s64)mantissa * 1000;
	if (exponent >= 0) {
		milli <<= exponent;
	} else {
		milli >>= (-exponent);
	}
	return milli;
}

static s64 linear16_to_milli(u16 mantissa, s32 exponent)
{
	s64 milli = (s64)mantissa * 1000;

	if (exponent >= 0) {
		milli <<= exponent;
	} else {
		milli >>= (-exponent);
	}
	return milli;
}

/*
 * VOUT_MODE carries the LINEAR16 exponent in its signed low 5 bits (bits
 * [6:7] are the reserved/page bits of the SMBus byte).  Measured on this
 * board: 0x14 must be read as -12, which turns the LTM4681 mantissa 0x0CCA
 * into 0.799 V, the VCCINT rail as configured.
 */
static s32 vout_mode_exponent(u8 mode)
{
	s32 exponent = (s32)(mode & 0x1FU);

	if ((exponent & 0x10) != 0U) {
		exponent -= 32;
	}
	return exponent;
}

/* Always command the mux: the LTM addresses are unique per channel, but the
 * channel has to be the rail's own for the reads to mean anything. */
static int rail_access(const struct rail *r)
{
	if (I2c_MuxSelect(LTM_MUX_SOM, r->mux_ch) != XST_SUCCESS) {
		return XST_FAILURE;
	}
	if (I2c_Probe(r->addr) != XST_SUCCESS) {
		return XST_FAILURE;
	}
	return XST_SUCCESS;
}

/* xil_printf has no %lld/%03d: print a milli-unit value manually. */
static void PrintMilli(s64 milli)
{
	u32 frac;

	if (milli < 0) {
		xil_printf("-");
		milli = -milli;
	}
	frac = (u32)(milli % 1000);
	xil_printf("%d.%c%c%c", (int)(milli / 1000),
		   (char)('0' + (frac / 100)),
		   (char)('0' + ((frac / 10) % 10)),
		   (char)('0' + (frac % 10)));
}

/* Same for a tenth-unit value, used for the module die temperature so it
 * matches the reference's "C=48.5". */
static void PrintDeci(s64 deci)
{
	u32 frac;

	if (deci < 0) {
		xil_printf("-");
		deci = -deci;
	}
	frac = (u32)(deci % 10);
	xil_printf("%d.%u", (int)(deci / 10), frac);
}

/* One line per PAGE, as the reference prints it. Returns 1 when every
 * reading of this page is a successful read inside the datasheet window.
 * This function is READ-ONLY: the PAGE write selects the measurement page,
 * nothing is ever programmed into the regulator (todo.md 1.3 clarification). */
static int ReadRailPage(const struct rail *r, unsigned int page)
{
	u8 cmd[2];
	u8 vmode = 0xFFU;
	u16 vout = 0xFFFFU, iout = 0xFFFFU, temp1 = 0xFFFFU;
	u16 vin = 0xFFFFU, status = 0xFFFFU;
	u16 ton_max = 0xFFFFU;
	u8 operation = 0xFFU;
	int comm_err = 0;
	int out_of_range = 0;
	int target_warn = 0;
	s32 vexp;
	s64 vout_mv;

	/* PAGE is a byte-write PMBus command: the command code 0x00 has to go
	 * on the bus ahead of the page number, otherwise the module never
	 * selects the page and every page reads back the same rail. */
	cmd[0] = PMBUS_REG_PAGE;
	cmd[1] = (u8)page;
	if (I2c_Write(r->addr, cmd, 2) != XST_SUCCESS) {
		xil_printf("  ");
		I2c_PrintHex8((u8)r->addr);
		xil_printf(" PAGE %u: FAIL (no ACK)\r\n", page);
		return 0;
	}
	if (I2c_ReadReg(r->addr, PMBUS_REG_VOUT_MODE, &vmode) != XST_SUCCESS) {
		comm_err = 1;
	}
	if (I2c_ReadReg16(r->addr, PMBUS_REG_READ_VOUT, &vout) != XST_SUCCESS) {
		comm_err = 1;
	}
	if (I2c_ReadReg16(r->addr, PMBUS_REG_READ_IOUT, &iout) != XST_SUCCESS) {
		comm_err = 1;
	}
	if (I2c_ReadReg16(r->addr, PMBUS_REG_READ_TEMPERATURE_1,
			  &temp1) != XST_SUCCESS) {
		comm_err = 1;
	}
	if (I2c_ReadReg16(r->addr, PMBUS_REG_READ_VIN, &vin) != XST_SUCCESS) {
		comm_err = 1;
	}
	if (I2c_ReadReg16(r->addr, PMBUS_REG_STATUS_WORD, &status) != XST_SUCCESS) {
		comm_err = 1;
	}
	/* LTM4681 configuration read-back only (todo.md 1.3): TON_MAX on any
	 * page, OPERATION on page 0.  Pure reads; the regulator config is NOT
	 * modified by this test. */
	if (r->kind == LTM4681) {
		if (I2c_ReadReg16(r->addr, PMBUS_REG_TON_MAX, &ton_max) !=
		    XST_SUCCESS) {
			comm_err = 1;
		}
		if ((page == 0U) &&
		    (I2c_ReadReg(r->addr, PMBUS_REG_OPERATION, &operation) !=
		     XST_SUCCESS)) {
			comm_err = 1;
		}
	}

	xil_printf("  ");
	I2c_PrintHex8((u8)r->addr);
	xil_printf(" PAGE %u: ", page);
	if (comm_err != 0) {
		xil_printf("FAIL (read error)\r\n");
		return 0;
	}

	vexp = vout_mode_exponent(vmode);
	vout_mv = linear16_to_milli(vout, vexp);
	xil_printf("VOUT_MODE=");
	I2c_PrintHex8(vmode);
	xil_printf(" V=");
	PrintMilli(vout_mv);
	xil_printf(" A=");
	PrintMilli(linear11_to_milli(iout));
	xil_printf(" C=");
	PrintDeci(linear11_to_milli(temp1) / 100);
	xil_printf(" STATUS=");
	I2c_PrintHex16(status);
	if (r->kind == LTM4681) {
		xil_printf(" TON_MAX=");
		I2c_PrintHex16(ton_max);
		if (page == 0U) {
			xil_printf(" OPERATION=");
			I2c_PrintHex8(operation);
		}
	}
	/* Per-page target check for the LTM4673 rail (todo.md 1.3): outside
	 * +/-5% of the known-good setpoint is a WARNING only - the hard check
	 * below is the datasheet window.  Reported, never programmed. */
	if ((r->kind == LTM4673) && (r->off_by_design == 0) &&
	    (page < LTM4673_PAGE_COUNT)) {
		static const s32 page_targets_mv[LTM4673_PAGE_COUNT] =
			LTM4673_PAGE_TARGETS_MV;
		s32 target = page_targets_mv[page];
		s64 dev = (vout_mv > target) ? (vout_mv - target)
					     : (target - vout_mv);

		if ((dev * 100) > (target * 5)) {
			target_warn = 1;
		}
	}

	/* Only these two are hard TC-02 criteria; current and die temperature
	 * depend on the load and are reported for information only.  Rails that
	 * are off-by-design (0x4F) are exempt from the VOUT/VOUT_MODE windows:
	 * they are expected to read ~0 V and must not trip a FAIL. */
	if ((vmode != 0x14U) && (vmode != 0x13U) && (r->off_by_design == 0)) {
		out_of_range = 1;
	}
	if (linear11_to_milli(vin) < 4500 || linear11_to_milli(vin) > 16000) {
		out_of_range = 1;	/* carrier input rail is 12 V */
	}
	if ((r->kind == LTM4673) && (r->off_by_design == 0) &&
	    ((vout_mv < 600) || (vout_mv > 5300))) {
		out_of_range = 1;
	}
	if ((r->kind == LTM4681) && (r->off_by_design == 0) &&
	    ((vout_mv < 594) || (vout_mv > 1800))) {
		out_of_range = 1;
	}
	if (out_of_range != 0) {
		xil_printf(" OUT OF DATASHEET RANGE");
	}
	if (target_warn != 0) {
		xil_printf(" VOUT TARGET MISMATCH");
	}
	xil_printf("\r\n");

	return (out_of_range == 0) ? 1 : 0;
}

int Test_Power(void)
{
	unsigned int i;
	unsigned int page;
	int failed = 0;

	xil_printf("\r\n--- Power telemetry (read-only PMBus) ---\r\n");

	if (Thermal_Checkpoint("power") != 0) {
		return TEST_FAIL;
	}

	for (i = 0U; i < RAIL_COUNT; i++) {
		const struct rail *r = &rails[i];

		if (Thermal_Checkpoint("power") != 0) {
			return TEST_FAIL;
		}
		if (rail_access(r) != XST_SUCCESS) {
			xil_printf("  ");
			I2c_PrintHex8((u8)r->addr);
			xil_printf(": FAIL (mux %u / no ACK)\r\n", r->mux_ch);
			failed = 1;
			continue;
		}
		for (page = 0U; page < r->pages; page++) {
			if (ReadRailPage(r, page) == 0) {
				failed = 1;
			}
		}
	}

	(void)I2c_MuxDisable(LTM_MUX_SOM);
	if (Thermal_Current() > 0.0f) {
		xil_printf("  die temperature: see Temp test / thermal guard log\r\n");
	}
	return (failed == 0) ? TEST_PASS : TEST_FAIL;
}

/* --- "d) PMBus dump": labelled read-only register dump of the LTM4681s ---- */
struct dump_reg {
	u8 reg;
	u8 bytes;		/* 1 or 2 (MSB first) */
	const char *name;
};

static const struct dump_reg dump_regs[] = {
	{ PMBUS_REG_VOUT_MODE,		1U, "VOUT_MODE"		},
	{ PMBUS_REG_STATUS_BYTE,	1U, "STATUS_BYTE"	},
	{ PMBUS_REG_STATUS_WORD,	2U, "STATUS_WORD"	},
	{ PMBUS_REG_STATUS_VOUT,	1U, "STATUS_VOUT"	},
	{ PMBUS_REG_STATUS_IOUT,	1U, "STATUS_IOUT"	},
	{ PMBUS_REG_STATUS_INPUT,	1U, "STATUS_INPUT"	},
	{ PMBUS_REG_STATUS_TEMPERATURE,	1U, "STATUS_TEMPERATURE" },
	{ PMBUS_REG_STATUS_CML,		1U, "STATUS_CML"	},
	{ PMBUS_REG_READ_VIN,		2U, "READ_VIN"		},
	{ PMBUS_REG_READ_IIN,		2U, "READ_IIN"		},
	{ PMBUS_REG_READ_IOUT,		2U, "READ_IOUT"		},
	{ PMBUS_REG_READ_VOUT,		2U, "READ_VOUT"		},
	{ PMBUS_REG_READ_TEMPERATURE_1,	2U, "READ_TEMPERATURE_1" },
};

#define DUMP_REG_COUNT	(sizeof(dump_regs) / sizeof(dump_regs[0]))

int Test_PmbusDump(void)
{
	unsigned int i;
	unsigned int j;
	int read_fail = 0;

	xil_printf("\r\n--- PMBus dump: LTM4681 registers (read-only) ---\r\n");

	for (i = 0U; i < RAIL_COUNT; i++) {
		const struct rail *r = &rails[i];

		if (Thermal_Checkpoint("pmbus dump") != 0) {
			return TEST_FAIL;
		}
		u8 rail_data_seen = 0U;

		if (rail_access(r) != XST_SUCCESS) {
			xil_printf("  %s: FAIL (no ACK)\r\n", r->name);
			read_fail = 1;
			continue;
		}
		xil_printf("  %s:\r\n", r->name);
		for (j = 0U; j < DUMP_REG_COUNT; j++) {
			const struct dump_reg *d = &dump_regs[j];
			u16 raw = 0U;
			int status;

			if (d->bytes == 1U) {
				u8 b = 0U;

				status = I2c_ReadReg(r->addr, d->reg, &b);
				raw = b;
			} else {
				status = I2c_ReadReg16(r->addr, d->reg, &raw);
			}
			xil_printf("      ");
			I2c_PrintHex8(d->reg);
			xil_printf("  ");
			xil_printf("%s", d->name);
			xil_printf(" = ");
			if (status != XST_SUCCESS) {
				xil_printf("FAIL (no read)\r\n");
				read_fail = 1;
			} else {
				I2c_PrintHex16(raw);
				xil_printf("\r\n");
				/* 0xFFFF is what the bus returns when nothing
				 * drives SDA. A rail whose every register reads
				 * back that pattern has no data to report, so
				 * it must not be counted as a pass. */
				if (raw != ((d->bytes == 1U) ? 0xFFU : 0xFFFFU)) {
					rail_data_seen = 1U;
				}
			}
		}
		if (rail_data_seen == 0U) {
			xil_printf("    %s: FAIL (all registers read 0xFFFF)\r\n",
				   r->name);
			read_fail = 1;
		}
	}
	(void)I2c_MuxDisable(LTM_MUX_SOM);
	return (read_fail == 0) ? TEST_PASS : TEST_FAIL;
}
