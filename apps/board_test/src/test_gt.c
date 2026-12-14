/*
 * test_gt.c - GT transceiver PRBS self-test (QSFP1 / QSFP3).
 *
 * The three transceiver quads in the block design are reached differently:
 *
 *   QSFP3 (GTY Bank106) -> Serdes1 -> gt_quad_base @ 0xA4040000 (AXI-Lite)
 *   QSFP1 (GTY Bank200) -> Serdes2 -> gt_quad_base @ 0xA4080000 (AXI-Lite)
 *   QSFP2 (GTM Bank206) -> Serdes3 -> gtwiz_versal   (no AXI-Lite)
 *
 * Serdes1 and Serdes2 use the Versal GT Quad Base IP.  Its AXI-Lite interface
 * is a *byte addressed window directly onto the GTYP DRP register space*:
 * the IP bridge latches s_axi_*addr[17:2] into the APB3/DRP word address, so
 *
 *      AXI-Lite byte offset = GTYP DRP word address << 2
 *
 * The GTYP DRP register map (Versal ACAP GTY/GTYP Architecture Manual AM002)
 * uses a 0x100-word stride between lanes; the CH0 (lane 0) absolute addresses
 * for the registers this test reads are:
 *
 *      CH*_PRBSERR_LSB        0x085c  (also the "latch all counters" read)
 *      CH*_PRBSERR_MSB        0x085d
 *      CH*_PRBSCYCLECNT_LSB   0x085e
 *      CH*_PRBSCYCLECNT_MSB   0x085f
 *      CH*_RX_PCS_CFG3        0x0c68  (RXPRBS_LINKACQ_CNT, etc.)
 *      CH*_TX_PCS_CFG0        0x0c77  ([31:29] TX_PMA_DATA_SEL -> 3'b101)
 *
 * The TX/RX PRBS pattern selectors and the loopback mode are NOT DRP
 * registers on Versal - they are pins of the GT quad primitive
 * (ch*_txprbssel, ch*_rxprbssel, ch*_loopback, ch*_rxprbscntreset).  They are
 * driven from an AXI GPIO (axi_gpio_2 @ 0xA4110000), one shared setting per
 * quad, so software can run the generator/checker in near-end PMA loopback
 * without reconfiguring the fabric.
 *
 * A pass requires: the AXI-Lite register window answers (not 0xffffffff),
 * the RX PRBS checker locks and reports zero errors while the TX generator
 * is fed back through near-end PMA loopback, and the error counter stays at
 * zero over the measurement window.  The counter read must read PRBSERR_LSB
 * first, which latches every counter in the checker.
 */

#include "xil_io.h"
#include "xil_printf.h"
#include "xil_types.h"
#include "xstatus.h"

#include "sleep.h"

#include "i2c_util.h"
#include "thermal_guard.h"
#include "tests.h"

/*
 * Hardware base addresses.  Kept as macros so the module stays independent of
 * the BSP xparameters.h instance table (these IPs have no driver in the
 * current BSP, mirroring board_reset.c).
 */
#define GT_BASE_GTY106	0xA4040000U	/* Serdes1 / QSFP3 */
#define GT_BASE_GTY200	0xA4080000U	/* Serdes2 / QSFP1 */
#define PRBS_GPIO_BASE	0xA4110000U	/* axi_gpio_2 */

/* AXI GPIO channel-1 data register (see xgpio_l.h). */
#define GPIO_DATA_OFFSET	0x00U

/* AXI-Lite byte offset of a GTYP DRP word register. */
#define DRP_OFF(reg)	(((u32)(reg)) << 2)

/*
 * GTYP DRP register word addresses, expressed as the CH0 (lane 0) absolute
 * address.  The channel stride is 0x100 words, so lane N is at (reg + N*0x100)
 * (Versal ACAP GTY/GTYP Architecture Manual AM002).
 */
#define DRP_PRBSERR_LSB		0x085cU
#define DRP_PRBSERR_MSB		0x085dU
#define DRP_PRBSCYCLECNT_LSB	0x085eU
#define DRP_PRBSCYCLECNT_MSB	0x085fU
#define DRP_RX_PCS_CFG3		0x0c68U
#define DRP_TX_PCS_CFG0		0x0c77U

/* Channel stride within the quad DRP space (0x100 words per lane). */
#define DRP_CH_STRIDE		0x100U

/*
 * TX_PMA_DATA_SEL in CH*_TX_PCS_CFG0[31:29] must be 3'b101 to bring the PRBS
 * pattern out of the PMA (see AMD AR 76168 / AM002).
 */
#define TX_PMA_DATA_SEL_SHIFT	29U
#define TX_PMA_DATA_SEL_MASK	(0x7U << TX_PMA_DATA_SEL_SHIFT)

/* PRBS pattern selectors (ch*_txprbssel / ch*_rxprbssel pin encodings). */
#define PRBS_SEL_OFF	0x0U	/* standard operation, generator/checker off */
#define PRBS_SEL_PRBS7	0x1U
#define PRBS_SEL_PRBS9	0x2U
#define PRBS_SEL_PRBS15	0x3U
#define PRBS_SEL_PRBS23	0x4U
#define PRBS_SEL_PRBS31	0x5U

/* Loopback encodings (ch*_loopback pin). */
#define LOOPBACK_NORMAL	0x0U	/* normal operation */
#define LOOPBACK_NE_PCS	0x1U	/* near-end PCS */
#define LOOPBACK_NE_PMA	0x2U	/* near-end PMA (self-test uses this) */

/* GPIO bit-field layout (one 12-bit group per quad, LSB-first). */
#define GPIO_GRP_BITS		12U
#define GPIO_TXSEL		0x0U	/* [3:0] */
#define GPIO_RXSEL		0x4U	/* [7:4] */
#define GPIO_LOOPBACK		0x8U	/* [10:8] */
#define GPIO_RXCNTRESET		0xBU	/* [11] */

#define PRBS_RUN_WINDOW_MS	1000U
#define GT_QUAD_LANES		4U

/* Per-quad PRBS control shadow, so each test restores the idle state. */
typedef struct {
	u32 base;		/* gt_quad_base AXI-Lite base */
	const char *name;	/* printed in result lines */
} GtQuad;

static const GtQuad QuadGty106 = { GT_BASE_GTY106, "GTY106 (QSFP3)" };
static const GtQuad QuadGty200 = { GT_BASE_GTY200, "GTY200 (QSFP1)" };

/* ------------------------------------------------------------------------ */
/* GPIO control                                                             */
/* ------------------------------------------------------------------------ */

/*
 * Drive one 12-bit PRBS control group of axi_gpio_2.  The group is placed at
 * bit <quad * 12>; the register is 24 bits wide so the other group's bits are
 * preserved with a read-modify-write.
 */
static void Gt_GpioWriteGroup(unsigned int quad, u32 group)
{
	u32 word;
	u32 shift = quad * GPIO_GRP_BITS;
	u32 mask = ((1U << GPIO_GRP_BITS) - 1U) << shift;

	word = Xil_In32(PRBS_GPIO_BASE + GPIO_DATA_OFFSET);
	word = (word & ~mask) | ((group << shift) & mask);
	Xil_Out32(PRBS_GPIO_BASE + GPIO_DATA_OFFSET, word);
}

/*
 * Compose the 12-bit control group.  txsel/rxsel are 4-bit PRBS selectors,
 * loopback is the 3-bit mode and rxreset is a 1-bit counter reset pulse.
 */
static u32 Gt_MakeGroup(u32 txsel, u32 rxsel, u32 loopback, u32 rxreset)
{
	return ((txsel & 0xFU) << GPIO_TXSEL) |
	       ((rxsel & 0xFU) << GPIO_RXSEL) |
	       ((loopback & 0x7U) << GPIO_LOOPBACK) |
	       ((rxreset & 0x1U) << GPIO_RXCNTRESET);
}

/* ------------------------------------------------------------------------ */
/* gt_quad_base AXI-Lite / DRP access                                       */
/* ------------------------------------------------------------------------ */

static u32 Gt_DrpReg(const GtQuad *quad, unsigned int ch, u32 reg)
{
	return quad->base + DRP_OFF((ch * DRP_CH_STRIDE) + reg);
}

static u32 Gt_DrpRead(const GtQuad *quad, unsigned int ch, u32 reg)
{
	return Xil_In32(Gt_DrpReg(quad, ch, reg));
}

static void Gt_DrpWrite(const GtQuad *quad, unsigned int ch, u32 reg, u32 val)
{
	Xil_Out32(Gt_DrpReg(quad, ch, reg), val);
}

/*
 * Read-modify-write a 32-bit DRP register, preserving unrelated bits.  Mask
 * is the set of bits the caller owns.
 */
static void Gt_DrpRmw(const GtQuad *quad, unsigned int ch, u32 reg,
		      u32 value, u32 mask)
{
	u32 cur = Gt_DrpRead(quad, ch, reg);
	u32 next = (cur & ~mask) | (value & mask);

	if (next != cur) {
		Gt_DrpWrite(quad, ch, reg, next);
	}
}

/* The AXI window answers only if the fabric is up: an all-ones read is a
 * dead/unrouted target, not a valid register value. */
static int Gt_AxiLive(const GtQuad *quad)
{
	unsigned int ch;
	u32 v;

	for (ch = 0; ch < GT_QUAD_LANES; ch++) {
		v = Gt_DrpRead(quad, ch, DRP_TX_PCS_CFG0);
		if (v == 0xFFFFFFFFU) {
			return 0;
		}
	}

	return 1;
}

/*
 * Read the 64-bit PRBS error counter for one lane.  PRBSERR_LSB must be read
 * first - that read latches every counter in the checker (AM002).
 */
static u64 Gt_PrbsErr(const GtQuad *quad, unsigned int ch)
{
	u32 lo = Gt_DrpRead(quad, ch, DRP_PRBSERR_LSB);
	u32 hi = Gt_DrpRead(quad, ch, DRP_PRBSERR_MSB);

	return ((u64)hi << 32) | (u64)lo;
}

static u64 Gt_PrbsCycle(const GtQuad *quad, unsigned int ch)
{
	u32 lo = Gt_DrpRead(quad, ch, DRP_PRBSCYCLECNT_LSB);
	u32 hi = Gt_DrpRead(quad, ch, DRP_PRBSCYCLECNT_MSB);

	return ((u64)hi << 32) | (u64)lo;
}

/* ------------------------------------------------------------------------ */
/* PRBS run                                                                 */
/* ------------------------------------------------------------------------ */

/*
 * Program one lane for near-end PMA loopback PRBS:
 *   - route the TX generator output to the PMA serializer (TX_PMA_DATA_SEL)
 *   - place the lane in near-end PMA loopback
 *   - arm the RX checker with the same pattern
 * The pattern selectors and loopback are driven through axi_gpio_2 (they are
 * quad-level pins), so they are applied once per quad by Gt_PrbsApply().
 */
static void Gt_LaneEnableTxPmaSel(const GtQuad *quad, unsigned int ch)
{
	/* CH*_TX_PCS_CFG0[31:29] = 3'b101 (TX_PMA_DATA_SEL). */
	Gt_DrpRmw(quad, ch, DRP_TX_PCS_CFG0,
		  0x5U << TX_PMA_DATA_SEL_SHIFT, TX_PMA_DATA_SEL_MASK);
}

static int Gt_PrbsRun(const GtQuad *quad, unsigned int quad_index)
{
	u32 idle;
	u32 run;
	u64 err_before[GT_QUAD_LANES];
	u64 err_after[GT_QUAD_LANES];
	u64 cyc_after[GT_QUAD_LANES];
	unsigned int ch;
	int locked;
	int fail = 0;

	if (!Gt_AxiLive(quad)) {
		xil_printf("  %s: AXI-Lite window not answering (fabric down?)\r\n",
			   quad->name);
		return TEST_FAIL;
	}

	/* Idle group: everything off, normal (non-loopback) operation. */
	idle = Gt_MakeGroup(PRBS_SEL_OFF, PRBS_SEL_OFF, LOOPBACK_NORMAL, 0U);
	/* Run group: PRBS-31 on TX and RX, near-end PMA loopback. */
	run = Gt_MakeGroup(PRBS_SEL_PRBS31, PRBS_SEL_PRBS31, LOOPBACK_NE_PMA, 0U);

	/* Per-lane DRP prep before the quad-level pins are changed. */
	for (ch = 0; ch < GT_QUAD_LANES; ch++) {
		Gt_LaneEnableTxPmaSel(quad, ch);
	}

	/* Start the generator + loopback, then pulse the counter reset so the
	 * RX checker re-acquires and the error counter starts from zero. */
	Gt_GpioWriteGroup(quad_index, idle);
	usleep(1000U);
	Gt_GpioWriteGroup(quad_index, run);
	usleep(1000U);
	Gt_GpioWriteGroup(quad_index,
			  Gt_MakeGroup(PRBS_SEL_PRBS31, PRBS_SEL_PRBS31,
				       LOOPBACK_NE_PMA, 1U));
	usleep(1000U);
	Gt_GpioWriteGroup(quad_index, run);	/* drop the reset pulse */

	/* Latch + discard the reset-era counters. */
	for (ch = 0; ch < GT_QUAD_LANES; ch++) {
		err_before[ch] = Gt_PrbsErr(quad, ch);
	}

	xil_printf("  %s: running PRBS-31 in near-end PMA loopback\r\n",
		   quad->name);

	/* Measurement window, sampled in 100 ms slices for thermal abort. */
	{
		u32 waited = 0U;

		while (waited < PRBS_RUN_WINDOW_MS) {
			usleep(100000U);
			waited += 100U;
			if (Thermal_Checkpoint("gt prbs") != 0) {
				Gt_GpioWriteGroup(quad_index, idle);
				xil_printf("      ABORT (thermal)\r\n");
				return TEST_FAIL;
			}
		}
	}

	locked = 1;
	for (ch = 0; ch < GT_QUAD_LANES; ch++) {
		err_after[ch] = Gt_PrbsErr(quad, ch);
		cyc_after[ch] = Gt_PrbsCycle(quad, ch);

		/* A lane with no cycle count is not receiving anything, so it
		 * cannot be considered locked. */
		if (cyc_after[ch] == 0U) {
			locked = 0;
		}
		if (err_after[ch] != err_before[ch]) {
			fail = 1;
		}
	}

	/* Restore idle (generator/checker off, no loopback). */
	Gt_GpioWriteGroup(quad_index, idle);

	for (ch = 0; ch < GT_QUAD_LANES; ch++) {
		xil_printf("      lane%u: err=0x", ch);
		I2c_PrintHex16((u16)(err_after[ch] >> 48));
		I2c_PrintHex16((u16)(err_after[ch] >> 32));
		I2c_PrintHex16((u16)(err_after[ch] >> 16));
		I2c_PrintHex16((u16)(err_after[ch]));
		xil_printf(" cyc=0x");
		I2c_PrintHex16((u16)(cyc_after[ch] >> 48));
		I2c_PrintHex16((u16)(cyc_after[ch] >> 32));
		I2c_PrintHex16((u16)(cyc_after[ch] >> 16));
		I2c_PrintHex16((u16)(cyc_after[ch]));
		xil_printf("\r\n");
	}

	if (!locked) {
		xil_printf("  %s: FAIL (a lane saw no PRBS cycles;"
			   " loopback/refclk?\r\n", quad->name);
		return TEST_FAIL;
	}
	if (fail) {
		xil_printf("  %s: FAIL (PRBS errors detected)\r\n", quad->name);
		return TEST_FAIL;
	}

	xil_printf("  %s: PASS (zero errors over %u ms)\r\n", quad->name,
		   PRBS_RUN_WINDOW_MS);
	return TEST_PASS;
}

/* ------------------------------------------------------------------------ */
/* Test entry points                                                        */
/* ------------------------------------------------------------------------ */

int Test_GtQspl1(void)
{
	xil_printf("--- GT PRBS test: GTY200 (QSFP1) ---\r\n");

	if (Thermal_Checkpoint("gt qsfp1") != 0) {
		xil_printf("      ABORT (thermal)\r\n");
		return TEST_FAIL;
	}

	return Gt_PrbsRun(&QuadGty200, 1U);
}

int Test_GtQspl3(void)
{
	xil_printf("--- GT PRBS test: GTY106 (QSFP3) ---\r\n");

	if (Thermal_Checkpoint("gt qsfp3") != 0) {
		xil_printf("      ABORT (thermal)\r\n");
		return TEST_FAIL;
	}

	return Gt_PrbsRun(&QuadGty106, 0U);
}

/*
 * QSFP2 (GTM Bank206) is instantiated as gtwiz_versal, which exposes no
 * AXI-Lite/DRP control path to the PS.  There is no software hook to run a
 * PRBS self-test on it, so this reports INFO rather than failing.
 */
int Test_GtQspl2(void)
{
	xil_printf("--- GT PRBS test: GTM206 (QSFP2) ---\r\n");
	xil_printf("  INFO: GTM206 uses gtwiz_versal (no AXI-Lite control path);"
		   "\r\n");
	xil_printf("        PRBS self-test is not software-controllable on this"
		   " quad\r\n");

	return TEST_NA;
}
