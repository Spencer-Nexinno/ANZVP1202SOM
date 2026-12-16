/*
 * test_gt.c - GT transceiver PRBS self-test (QSFP1 / QSFP3), FABRIC PRBS.
 *
 * The three transceiver quads in the block design are reached differently:
 *
 *   QSFP3 (GTY Bank106) -> Serdes1 -> gt_quad_base @ 0xA4040000 (AXI-Lite)
 *   QSFP1 (GTY Bank200) -> Serdes2 -> gt_quad_base @ 0xA4080000 (AXI-Lite)
 *   QSFP2 (GTM Bank206) -> Serdes3 -> gtwiz_versal   (no AXI-Lite)
 *
 * This test uses the *fabric* PRBS path (mode "FAB"), not the GT's built-in
 * txprbssel/rxprbssel generator/checker.  A fabric PRBS-31 generator +
 * self-synchronising checker is wired into each gt_quad_base datapath (80-bit
 * @ 322.266 MHz, 25.78 Gb/s) through a per-quad gt_prbs_quad module.  Software
 * drives it through an AXI-Lite register window:
 *
 *   Serdes1/QSFP3 fabric PRBS  -> 0xA4120000 (PRBS_AXI)
 *   Serdes2/QSFP1 fabric PRBS  -> 0xA4130000 (PRBS_AXI)
 *
 * gt_prbs_quad AXI-Lite register map (byte addresses):
 *   +0x000  CTRL     bit0 = tx_en, bit1 = rx_en, bit2 = clr_cnt (self-clear),
 *                    bits[7:4] = per-lane one-shot inject
 *   +0x004  STATUS   bits[3:0] = per-lane rx_synced (locked)
 *   +0x010  LANE0_BIT_LO / +0x014 BIT_HI / +0x018 ERR_LO / +0x01C ERR_HI
 *   +0x020  LANE1_*  (stride +0x10)
 *   +0x030  LANE2_*
 *   +0x040  LANE3_*
 *
 * Counters advance in the checker clock domain.  Software reads HI then LO; a
 * read straddling an increment yields at most a 1-LSB discrepancy, which is
 * immaterial to the pass/fail decision.
 *
 * Loopback: the test runs in EXTERNAL loopback (the QSFP cage is expected to
 * carry a physical loopback module).  No near-end PMA/PCS loopback is used, so
 * a lane that reports no received bits indicates the external loopback (or
 * refclk) is missing rather than a fabric fault.
 *
 * Pass criteria per lane: the checker locks (STATUS bit set), the bit counter
 * advances, the error counter stays at zero over the measurement window, and a
 * software-injected single-bit error increments the error counter by exactly
 * one (proving the checker is really counting, not stuck at zero).
 */

#include "xil_io.h"
#include "xil_printf.h"
#include "xil_types.h"
#include "xstatus.h"

#include "sleep.h"

#include "board_reset.h"
#include "thermal_guard.h"
#include "tests.h"

/*
 * Hardware base addresses.  Kept as macros so the module stays independent of
 * the BSP xparameters.h instance table.
 */
#define GT_BASE_GTY106	0xA4040000U	/* Serdes1 / QSFP3 gt_quad_base */
#define GT_BASE_GTY200	0xA4080000U	/* Serdes2 / QSFP1 gt_quad_base */
#define PRBS_BASE_GTY106 0xA4120000U	/* Serdes1 fabric PRBS (PRBS_AXI) */
#define PRBS_BASE_GTY200 0xA4130000U	/* Serdes2 fabric PRBS (PRBS_AXI) */

/* gt_prbs_quad AXI-Lite register offsets (bytes). */
#define PRBS_REG_CTRL		0x000U
#define PRBS_REG_STATUS		0x004U
#define PRBS_REG_LANE_BASE	0x010U
#define PRBS_REG_LANE_STRIDE	0x010U
#define PRBS_LANE_BIT_LO	0x00U
#define PRBS_LANE_BIT_HI	0x04U
#define PRBS_LANE_ERR_LO	0x08U
#define PRBS_LANE_ERR_HI	0x0CU

/* CTRL bit fields. */
#define CTRL_TX_EN		0x1U
#define CTRL_RX_EN		0x2U
#define CTRL_CLR_CNT		0x4U
#define CTRL_INJECT_LANE_SHIFT	4U	/* bits[7:4] = per-lane inject */

/* GTYP DRP register word addresses for the gt_quad_base live check (the
 * fabric PRBS window is separate; the gt_quad_base window still answers when
 * the fabric is up). */
#define DRP_TX_PCS_CFG0		0x0c77U
#define DRP_CH_STRIDE		0x100U
#define DRP_OFF(reg)		(((u32)(reg)) << 2)

#define GT_QUAD_LANES		4U
#define PRBS_RUN_WINDOW_MS	1000U
#define PRBS_INJECT_SETTLE_MS	50U

/* ------------------------------------------------------------------------ */
/* Quad descriptors                                                         */
/* ------------------------------------------------------------------------ */

typedef struct {
	u32 gt_base;		/* gt_quad_base AXI-Lite base (live check) */
	u32 prbs_base;		/* fabric PRBS AXI-Lite base */
	const char *name;	/* printed in result lines */
} GtQuad;

static const GtQuad QuadGty106 = { GT_BASE_GTY106, PRBS_BASE_GTY106, "GTY106 (QSFP3)" };
static const GtQuad QuadGty200 = { GT_BASE_GTY200, PRBS_BASE_GTY200, "GTY200 (QSFP1)" };

/* ------------------------------------------------------------------------ */
/* Fabric PRBS register access                                              */
/* ------------------------------------------------------------------------ */

static u32 Prbs_Reg(const GtQuad *quad, unsigned int ch, u32 lane_off)
{
	return quad->prbs_base + PRBS_REG_LANE_BASE +
	       (ch * PRBS_REG_LANE_STRIDE) + lane_off;
}

static u32 Prbs_Read(const GtQuad *quad, u32 reg)
{
	return Xil_In32(quad->prbs_base + reg);
}

static void Prbs_Write(const GtQuad *quad, u32 reg, u32 val)
{
	Xil_Out32(quad->prbs_base + reg, val);
}

static u64 Prbs_LaneCounter(const GtQuad *quad, unsigned int ch,
			    u32 lo_off, u32 hi_off)
{
	u32 lo = Xil_In32(Prbs_Reg(quad, ch, lo_off));
	u32 hi = Xil_In32(Prbs_Reg(quad, ch, hi_off));

	return ((u64)hi << 32) | (u64)lo;
}

static u64 Prbs_BitCnt(const GtQuad *quad, unsigned int ch)
{
	return Prbs_LaneCounter(quad, ch, PRBS_LANE_BIT_LO, PRBS_LANE_BIT_HI);
}

static u64 Prbs_ErrCnt(const GtQuad *quad, unsigned int ch)
{
	return Prbs_LaneCounter(quad, ch, PRBS_LANE_ERR_LO, PRBS_LANE_ERR_HI);
}

/*
 * The gt_quad_base AXI-Lite window answers only if the fabric is up: an
 * all-ones read is a dead/unrouted target.  The fabric PRBS window is also
 * probed the same way.
 */
static int Gt_AxiLive(const GtQuad *quad)
{
	unsigned int ch;
	u32 v;

	for (ch = 0; ch < GT_QUAD_LANES; ch++) {
		v = Xil_In32(quad->gt_base + DRP_OFF((ch * DRP_CH_STRIDE) +
						       DRP_TX_PCS_CFG0));
		if (v == 0xFFFFFFFFU) {
			return 0;
		}
	}

	/* Probe the fabric PRBS window too. */
	if (Prbs_Read(quad, PRBS_REG_STATUS) == 0xFFFFFFFFU) {
		return 0;
	}

	return 1;
}

/* ------------------------------------------------------------------------ */
/* PRBS run                                                                 */
/* ------------------------------------------------------------------------ */

static int Gt_PrbsRun(const GtQuad *quad)
{
	unsigned int ch;
	u32 status;
	u64 err_before[GT_QUAD_LANES];
	u64 err_after[GT_QUAD_LANES];
	u64 bit_after[GT_QUAD_LANES];
	u64 err_inj[GT_QUAD_LANES];
	int pass = TEST_PASS;
	u32 waited;

	if (!Gt_AxiLive(quad)) {
		xil_printf("  %s: AXI-Lite window not answering (fabric down?)\r\n",
			   quad->name);
		return TEST_FAIL;
	}

	/*
	 * Bring the quad out of reset first.  The fabric PRBS core needs a full
	 * reset before it will seed/lock; the per-lane resets are the only reset
	 * control software has (axi_gpio_1 bit0 -> proc_sys_reset_1 ->
	 * ch*_gtrxreset/gttxreset).
	 */
	Board_Reset_Assert();
	usleep(10000U);
	Board_Reset_Release();
	usleep(100000U);

	/* Idle the core and clear any stale counters/lock. */
	Prbs_Write(quad, PRBS_REG_CTRL, CTRL_CLR_CNT);
	usleep(1000U);
	Prbs_Write(quad, PRBS_REG_CTRL, 0U);

	/* Enable TX generator and RX checker. */
	Prbs_Write(quad, PRBS_REG_CTRL, CTRL_TX_EN | CTRL_RX_EN);

	xil_printf("  %s: running fabric PRBS-31 in external loopback\r\n",
		   quad->name);

	/* Measurement window, sampled in 100 ms slices for thermal abort. */
	waited = 0U;
	while (waited < PRBS_RUN_WINDOW_MS) {
		usleep(100000U);
		waited += 100U;
		if (Thermal_Checkpoint("gt prbs") != 0) {
			Prbs_Write(quad, PRBS_REG_CTRL, 0U);
			xil_printf("      ABORT (thermal)\r\n");
			return TEST_FAIL;
		}
	}

	/* Snapshot per-lane counters before error injection. */
	for (ch = 0; ch < GT_QUAD_LANES; ch++) {
		err_before[ch] = Prbs_ErrCnt(quad, ch);
	}

	/*
	 * Inject exactly one bit error per lane and verify the checker counts it.
	 * The inject field is a one-shot toggle per lane: writing a '1' in the
	 * lane's bit flips the toggle once, producing a single-cycle inject pulse
	 * in the TX clock domain (a single flipped output bit).
	 */
	for (ch = 0; ch < GT_QUAD_LANES; ch++) {
		Prbs_Write(quad, PRBS_REG_CTRL,
			   CTRL_TX_EN | CTRL_RX_EN |
			   (1U << (CTRL_INJECT_LANE_SHIFT + ch)));
	}
	usleep(PRBS_INJECT_SETTLE_MS * 1000U);

	/* Re-read: drop the inject bits (toggle already consumed). */
	Prbs_Write(quad, PRBS_REG_CTRL, CTRL_TX_EN | CTRL_RX_EN);

	status = Prbs_Read(quad, PRBS_REG_STATUS);

	for (ch = 0; ch < GT_QUAD_LANES; ch++) {
		err_after[ch] = Prbs_ErrCnt(quad, ch);
		bit_after[ch] = Prbs_BitCnt(quad, ch);
		err_inj[ch]  = err_after[ch] - err_before[ch];

		xil_printf("      lane%d: lock=%u bit=0x%08x%08x err=0x%08x%08x"
			   " (+%u)\r\n",
			   ch, (status >> ch) & 1U,
			   (u32)(bit_after[ch] >> 32), (u32)bit_after[ch],
			   (u32)(err_after[ch] >> 32), (u32)err_after[ch],
			   (u32)err_inj[ch]);
	}

	/* Stop the core (keep loopback/counters so the final read is stable). */
	Prbs_Write(quad, PRBS_REG_CTRL, 0U);

	/*
	 * Pass criteria per lane:
	 *   - checker locked (STATUS bit set),
	 *   - bit counter advanced (something was received),
	 *   - zero errors before injection,
	 *   - exactly one error counted after the injected bit error.
	 */
	for (ch = 0; ch < GT_QUAD_LANES; ch++) {
		int locked = (status >> ch) & 1U;

		if (!locked) {
			xil_printf("  %s: lane%d FAIL (checker not locked;"
				   " external loopback/refclk?)\r\n",
				   quad->name, ch);
			pass = TEST_FAIL;
		} else if (bit_after[ch] == 0U) {
			xil_printf("  %s: lane%d FAIL (no received bits)\r\n",
				   quad->name, ch);
			pass = TEST_FAIL;
		} else if (err_before[ch] != 0U) {
			xil_printf("  %s: lane%d FAIL (%u errors before"
				   " injection)\r\n", quad->name, ch,
				   (u32)err_before[ch]);
			pass = TEST_FAIL;
		} else if (err_inj[ch] != 1U) {
			xil_printf("  %s: lane%d FAIL (expected 1 injected"
				   " error, got %u)\r\n", quad->name, ch,
				   (u32)err_inj[ch]);
			pass = TEST_FAIL;
		}
	}

	if (pass == TEST_PASS) {
		xil_printf("  %s: PASS (zero errors over %u ms, inject +1"
			   " verified)\r\n", quad->name, PRBS_RUN_WINDOW_MS);
	}

	return pass;
}

/* ------------------------------------------------------------------------ */
/* Test entry points                                                        */
/* ------------------------------------------------------------------------ */

int Test_GtQspl1(void)
{
	xil_printf("--- GT PRBS test (fabric): GTY200 (QSFP1) ---\r\n");

	if (Thermal_Checkpoint("gt qsfp1") != 0) {
		xil_printf("      ABORT (thermal)\r\n");
		return TEST_FAIL;
	}

	return Gt_PrbsRun(&QuadGty200);
}

int Test_GtQspl3(void)
{
	xil_printf("--- GT PRBS test (fabric): GTY106 (QSFP3) ---\r\n");

	if (Thermal_Checkpoint("gt qsfp3") != 0) {
		xil_printf("      ABORT (thermal)\r\n");
		return TEST_FAIL;
	}

	return Gt_PrbsRun(&QuadGty106);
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
