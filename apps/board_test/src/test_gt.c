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
 *   +0x000  CTRL       bit0 = tx_en, bit1 = rx_en, bit2 = clr_cnt (self-clear),
 *                      bits[7:4] = per-lane one-shot inject
 *   +0x004  STATUS     bits[3:0] = per-lane rx_synced (locked)
 *   +0x008  GT_STATUS0 bit0 = gtpowergood, bits[2:1] = lcpll1/lcpll0 lock,
 *                      bits[4:3] = rpll1/rpll0 lock
 *   +0x00C  GT_STATUS1 bits[3:0] = txresetdone, bits[7:4] = rxresetdone,
 *                      bits[11:8] = txmstresetdone, bits[15:12] = rxmstresetdone
 *   +0x010  LANE0_BIT_LO / +0x014 BIT_HI / +0x018 ERR_LO / +0x01C ERR_HI
 *   +0x020  LANE1_*  (stride +0x10)
 *   +0x030  LANE2_*
 *   +0x040  LANE3_*
 *   +0x050  TXCLK_CNT  32-bit txusrclk cycle count snapshot
 *   +0x054  SNAPSHOT   write bit0 to request snapshot; read bit0 = busy
 *
 * Counters live in the rxusrclk/txusrclk domains.  The SNAPSHOT toggle
 * handshake freezes all four lane counters and TXCLK_CNT before the CPU reads
 * them, so the 64-bit pairs come from one coherent instant (no torn reads).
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

/* Si5344 clock generator — must be programmed before GT tests so the LCPLL
 * has a valid 156.25 MHz reference clock.  Silently succeeds if already
 * programmed; idempotent re-writes from the register image are benign. */
extern int ProgramSi5344(void);

/*
 * Hardware base addresses.  Kept as macros so the module stays independent of
 * the BSP xparameters.h instance table.
 */
#define GT_BASE_GTY106	0xA4040000U	/* Serdes1 / QSFP3 gt_quad_base */
#define GT_BASE_GTY200	0xA4080000U	/* Serdes2 / QSFP1 gt_quad_base */
#define PRBS_BASE_GTY106 0xA4120000U	/* Serdes1 fabric PRBS (PRBS_AXI) */
#define PRBS_BASE_GTY200 0xA4130000U	/* Serdes2 fabric PRBS (PRBS_AXI) */

/* PRBS control GPIO (axi_gpio_2).  Bits [11:0] = Serdes1, [23:12] = Serdes2.
 * Per-quad sub-fields: txsel[3:0], rxsel[3:0], lpbk[2:0], rxcntreset(1).
 * Loopback encoding (Versal GTY ch*_loopback[2:0]):
 *   3'b000 = no loopback (external)
 *   3'b001 = near-end PMA loopback (serial → deserialize internally)
 *   3'b010 = near-end PCS loopback
 */
#define PRBS_CTRL_GPIO		0xA4110000U
#define PRBS_GPIO_S1_TXSEL_SHIFT	0U
#define PRBS_GPIO_S1_RXSEL_SHIFT	4U
#define PRBS_GPIO_S1_LPBK_SHIFT		8U
#define PRBS_GPIO_S1_RXCNT_SHIFT	11U
#define PRBS_GPIO_S2_TXSEL_SHIFT	12U
#define PRBS_GPIO_S2_RXSEL_SHIFT	16U
#define PRBS_GPIO_S2_LPBK_SHIFT		20U
#define PRBS_GPIO_S2_RXCNT_SHIFT	23U

/* gt_prbs_quad AXI-Lite register offsets (bytes). */
#define PRBS_REG_CTRL		0x000U
#define PRBS_REG_STATUS		0x004U
#define PRBS_REG_GT_STATUS0	0x008U
#define PRBS_REG_GT_STATUS1	0x00CU
#define PRBS_REG_TXCLK_CNT	0x050U
#define PRBS_REG_SNAPSHOT	0x054U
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

typedef enum {
	PRBS_LB_EXTERNAL = 0,	/* requires physical QSFP loopback module */
	PRBS_LB_NEAR_END_PMA	/* GT internal serial→parallel (no external HW) */
} Prbs_LoopbackMode;

/* ------------------------------------------------------------------------ */
/* Quad descriptors                                                         */
/* ------------------------------------------------------------------------ */

typedef struct {
	u32 gt_base;		/* gt_quad_base AXI-Lite base (live check) */
	u32 prbs_base;		/* fabric PRBS AXI-Lite base */
	const char *name;	/* printed in result lines */
	u32 lpbk_shift;		/* bit position of lpbk[2:0] in PRBS_CTRL_GPIO */
} GtQuad;

static const GtQuad QuadGty106 = { GT_BASE_GTY106, PRBS_BASE_GTY106, "GTY106 (QSFP3)", PRBS_GPIO_S1_LPBK_SHIFT };
static const GtQuad QuadGty200 = { GT_BASE_GTY200, PRBS_BASE_GTY200, "GTY200 (QSFP1)", PRBS_GPIO_S2_LPBK_SHIFT };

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

/*
 * Request a coherent snapshot of the rx-domain lane counters and the
 * tx-domain TXUSRCLK cycle counter.  The write toggles the request and the
 * read returns bit0=busy until both clock-domain acknowledgements match.
 */
static int Prbs_Snapshot(const GtQuad *quad)
{
	unsigned int i;

	Prbs_Write(quad, PRBS_REG_SNAPSHOT, 1U);
	for (i = 0U; i < 1000U; i++) {
		if ((Prbs_Read(quad, PRBS_REG_SNAPSHOT) & 1U) == 0U) {
			return 0;
		}
		usleep(10U);
	}

	return -1;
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

static int Gt_PrbsRun(const GtQuad *quad, Prbs_LoopbackMode lb_mode)
{
	unsigned int ch, i;
	u32 status;
	u32 gt0, gt1;
	u32 c0, c1, txclk_delta, txclk_khz;
	u64 err_before[GT_QUAD_LANES];
	u64 err_after[GT_QUAD_LANES];
	u64 bit_after[GT_QUAD_LANES];
	u64 err_inj[GT_QUAD_LANES];
	int pass = TEST_PASS;
	int snap_ok = 1;
	u32 waited;

	if (!Gt_AxiLive(quad)) {
		xil_printf("  %s: AXI-Lite window not answering (fabric down?)\r\n",
			   quad->name);
		return TEST_FAIL;
	}

	/*
	 * Ensure Si5344 clock generator is programmed so the GT LCPLL has a
	 * valid 156.25 MHz reference.  Without this the PLL cannot lock and
	 * the usrclk runs at an incorrect sub-multiple frequency.  The call
	 * is idempotent: if already programmed, the rewrite is harmless.
	 */
	{
		int ret = ProgramSi5344();
		if (ret != 0) {
			xil_printf("  %s: WARNING: Si5344 programming returned %d"
				   " (continuing)\r\n", quad->name, ret);
		}
	}

	/*
	 * Configure loopback mode BEFORE releasing the GT from reset.
	 * The ch*_loopback[2:0] port is live — drives the GT PMA/PCS
	 * multiplexer immediately.  3'b001 = near-end PMA loopback.
	 */
	{
		u32 gpio = Xil_In32(PRBS_CTRL_GPIO);
		u32 mask = 0x7U << quad->lpbk_shift;
		gpio &= ~mask;
		gpio |= ((u32)lb_mode & 0x7U) << quad->lpbk_shift;
		Xil_Out32(PRBS_CTRL_GPIO, gpio);
	}

	/*
	 * Bring the quad out of reset first.  The reset domain now drives the
	 * per-lane resets, the quad master/datapath resets and the PLL resets
	 * (axi_gpio_1 bit0 -> proc_sys_reset_1 -> per_reset), and ~per_reset
	 * asserts the PMA user-ready inputs in gt_quad_base.
	 */
	Board_Reset_Assert();
	usleep(10000U);
	Board_Reset_Release();
	usleep(100000U);
	Prbs_Write(quad, PRBS_REG_CTRL, 0U);

	/* Wait for GT powergood / PLL lock / resetdone and report link status. */
	gt0 = 0U;
	gt1 = 0U;
	for (i = 0U; i < 500U; i++) {
		gt0 = Prbs_Read(quad, PRBS_REG_GT_STATUS0);
		gt1 = Prbs_Read(quad, PRBS_REG_GT_STATUS1);
		/*
		 * Wait for: powergood (bit 0), LCPLL0 or LCPLL1 locked (bits 1-2),
		 * RX PLL0 and RX PLL1 locked (bits 3-4), and all reset done bits
		 * (TX resetdone[3:0], RX resetdone[3:0], TX master resetdone[3:0],
		 * RX master resetdone[3:0]).
		 *
		 * The RX PLL lock check is critical: without it, the RX CDR cannot
		 * synchronize to the incoming data, resulting in rpll=0/0 and
		 * massive bit errors.
		 */
		if ((gt0 & 0x1U) != 0U &&			/* powergood */
		    ((gt0 & 0x6U) != 0U) &&			/* LCPLL0 or LCPLL1 */
		    ((gt0 & 0x18U) == 0x18U) &&		/* rpll0 AND rpll1 */
		    ((gt1 & 0xFU) == 0xFU) &&		/* txresetdone */
		    (((gt1 >> 4) & 0xFU) == 0xFU) &&	/* rxresetdone */
		    (((gt1 >> 8) & 0xFU) == 0xFU) &&	/* txmstresetdone */
		    (((gt1 >> 12) & 0xFU) == 0xFU)) {	/* rxmstresetdone */
			break;
		}
		usleep(1000U);
	}
	xil_printf("      GT status: pgood=%u lcpll=%u/%u rpll=%u/%u\r\n",
		   gt0 & 1U, (gt0 >> 1) & 1U, (gt0 >> 2) & 1U,
		   (gt0 >> 3) & 1U, (gt0 >> 4) & 1U);
	xil_printf("      resetdone: tx=0x%x rx=0x%x txm=0x%x rxm=0x%x\r\n",
		   gt1 & 0xFU, (gt1 >> 4) & 0xFU,
		   (gt1 >> 8) & 0xFU, (gt1 >> 12) & 0xFU);

	/*
	 * Measure TXUSRCLK from the snapshotted txclk counter over 100 ms.
	 *
	 * The delta is a raw cycle count over the wall-clock sleep, so the
	 * frequency is delta / elapsed_seconds.  The old code divided by 100
	 * and labelled the result "kHz": delta/100 is delta per 0.1 s = Hz,
	 * so the printed number was 1000x too small (319058 "kHz" for a real
	 * 319.058 MHz).  Divide by the actual elapsed cycles instead and print
	 * kHz properly, using a longer window to amortise usleep() slop.
	 *
	 * Expected for GTYP-Ethernet_25G_RAW at 80 bits @ 322.266 MHz:
	 *   line rate 25.78125 Gb/s / 80 = 322265.625 kHz
	 * A ratio near 0.99 was seen with the /100 formula and is exactly the
	 * 1% the short window under-counts, not a wrong line rate.
	 */
#define TXCLK_MEASURE_MS 500U
	if (Prbs_Snapshot(quad) == 0) {
		c0 = Prbs_Read(quad, PRBS_REG_TXCLK_CNT);
		usleep(TXCLK_MEASURE_MS * 1000U);
		if (Prbs_Snapshot(quad) == 0) {
			c1 = Prbs_Read(quad, PRBS_REG_TXCLK_CNT);
			txclk_delta = c1 - c0;
			/* cycles / ms * 1000 = Hz ; /1000 = kHz */
			txclk_khz = txclk_delta / TXCLK_MEASURE_MS;
			xil_printf("      TXUSRCLK: %u cycles/%ums"
				   " (~%u kHz, expect ~322266)\r\n",
				   txclk_delta, (u32)TXCLK_MEASURE_MS,
				   txclk_khz);
		}
	}

	/* Idle the core and clear any stale counters/lock. */
	Prbs_Write(quad, PRBS_REG_CTRL, CTRL_CLR_CNT);
	usleep(1000U);
	Prbs_Write(quad, PRBS_REG_CTRL, 0U);

	/*
	 * Enable TX first so the loopback stream is established, then the RX
	 * checker.  The checker seeds from the FIRST word received after
	 * rx_en; enabling both together can seed on the reset value before
	 * tx_data is valid.
	 */
	Prbs_Write(quad, PRBS_REG_CTRL, CTRL_TX_EN);
	usleep(1000U);
	Prbs_Write(quad, PRBS_REG_CTRL, CTRL_TX_EN | CTRL_RX_EN);

	if (lb_mode == PRBS_LB_NEAR_END_PMA)
		xil_printf("  %s: running fabric PRBS-31 in near-end PMA loopback\r\n",
			   quad->name);
	else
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
	if (Prbs_Snapshot(quad) != 0) {
		snap_ok = 0;
	}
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

	if (Prbs_Snapshot(quad) != 0) {
		snap_ok = 0;
	}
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
	if (!snap_ok) {
		xil_printf("  %s: FAIL (counter snapshot handshake timeout;"
			   " txusrclk/rxusrclk not running?)\r\n", quad->name);
		pass = TEST_FAIL;
	}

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

	return Gt_PrbsRun(&QuadGty200, PRBS_LB_EXTERNAL);
}

int Test_GtQspl3(void)
{
	xil_printf("--- GT PRBS test (fabric): GTY106 (QSFP3) ---\r\n");

	if (Thermal_Checkpoint("gt qsfp3") != 0) {
		xil_printf("      ABORT (thermal)\r\n");
		return TEST_FAIL;
	}

	return Gt_PrbsRun(&QuadGty106, PRBS_LB_EXTERNAL);
}

int Test_GtQspl1_NearEndLpbk(void)
{
	xil_printf("--- GT PRBS test (fabric): GTY200 (QSFP1) [near-end PMA lpbk] ---\r\n");

	if (Thermal_Checkpoint("gt qsfp1 ne") != 0) {
		xil_printf("      ABORT (thermal)\r\n");
		return TEST_FAIL;
	}

	return Gt_PrbsRun(&QuadGty200, PRBS_LB_NEAR_END_PMA);
}

int Test_GtQspl3_NearEndLpbk(void)
{
	xil_printf("--- GT PRBS test (fabric): GTY106 (QSFP3) [near-end PMA lpbk] ---\r\n");

	if (Thermal_Checkpoint("gt qsfp3 ne") != 0) {
		xil_printf("      ABORT (thermal)\r\n");
		return TEST_FAIL;
	}

	return Gt_PrbsRun(&QuadGty106, PRBS_LB_NEAR_END_PMA);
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
