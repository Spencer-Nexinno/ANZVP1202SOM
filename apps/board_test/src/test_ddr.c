/*
 * test_ddr.c - TC-04 LPDDR4 verification (board test application).
 *
 * The image, heap and stacks of this application live in the axi_noc_DDR_CH_1
 * region at 0x50000000000 (see lscript.ld).  The test runs walking-ones,
 * walking-zeros, checkerboard and pseudo-random patterns over a bounded
 * 4 MiB window at the base of EACH of the three DDR controller regions
 * (DDR_CH_1, DDR_CH_2, DDR_LOW_1), with a full compare after every pass.
 * All three regions are marked normal cacheable memory in the MMU
 * translation table, so they are directly addressable from the A72.
 *
 * The controller-side ECC / TRIP error nodes are owned by the PSM and are
 * not exposed to this domain, so that part of TC-04 is reported as INFO.
 */

#include "xil_printf.h"
#include "xil_types.h"
#include "xstatus.h"
#include "xil_cache.h"
#include "xparameters.h"

#include "thermal_guard.h"
#include "tests.h"

/* The test sweeps a bounded 4 MiB window per region, NOT the full region.
 * A whole-region sweep would run for tens of minutes.
 *
 * IMPORTANT: the application image is itself loaded into DDR_CH_1.  The
 * linker script (lscript.ld) places .text at the very base of that region
 * (0x50000000000, also the ELF entry point) and .bss/.heap/.stack at +2 MiB.
 * Testing at the region base therefore overwrites the running code and
 * wedges the CPU.  Offset each region's window by 64 MiB, which is far past
 * the end of the image (~6.6 MiB) and still well inside the 4 GiB region. */
#define DDR_TEST_WINDOW_BYTES	(4U * 1024U * 1024U)
#define DDR_TEST_WINDOW_WORDS	(DDR_TEST_WINDOW_BYTES / 4U)
#define DDR_TEST_WINDOW_OFFSET	(64U * 1024U * 1024U)

#define DDR_THERMAL_ABORT	(-1)

static void PrintHexDigits(u32 val)
{
	unsigned int i;
	unsigned int nibble;

	for (i = 0U; i < 8U; i++) {
		nibble = (val >> ((7U - i) * 4U)) & 0xFU;
		if (nibble < 10U) {
			xil_printf("%d", (int)nibble);
		} else {
			xil_printf("%c", (char)('a' + (nibble - 10U)));
		}
	}
}

static void PrintHex64(u64 val)
{
	xil_printf("0x");
	PrintHexDigits((u32)(val >> 32));
	PrintHexDigits((u32)(val & 0xFFFFFFFFU));
}

static void DdrReportMismatch(u64 addr, u32 expected, u32 got)
{
	xil_printf("      MISMATCH at ");
	PrintHex64(addr);
	xil_printf(" expected 0x");
	PrintHexDigits(expected);
	xil_printf(" read 0x");
	PrintHexDigits(got);
	xil_printf("\r\n");
}

/*
 * One write + verify pass of a caller-supplied word pattern generator.
 * Returns 0 on match, 1 on mismatch, DDR_THERMAL_ABORT on thermal abort.
 */
static int RunPatternPass(volatile u32 *win, u64 base,
			  u32 (*next_word)(void *ctx, u32 idx), void *ctx,
			  int report)
{
	u32 i;
	int mismatches = 0;

	if (Thermal_Checkpoint("ddr") != 0) {
		return DDR_THERMAL_ABORT;
	}

	for (i = 0U; i < DDR_TEST_WINDOW_WORDS; i++) {
		win[i] = next_word(ctx, i);
	}

	/* Push every written line out of the D-cache so the verify sweep below
	 * reads the DRAM cells, not a stale cache line.  Without this, a
	 * read-back-after-write on an A72 with the D-cache on would compare
	 * the cache against itself and never catch a real DRAM fault. */
	Xil_DCacheFlushRange((INTPTR)win, DDR_TEST_WINDOW_BYTES);

	if (Thermal_Checkpoint("ddr") != 0) {
		return DDR_THERMAL_ABORT;
	}

	/* Invalidate so the compare reads fresh DRAM content (the flush above
	 * already pushed dirty lines out; the invalidate drops clean copies). */
	Xil_DCacheInvalidateRange((INTPTR)win, DDR_TEST_WINDOW_BYTES);

	for (i = 0U; i < DDR_TEST_WINDOW_WORDS; i++) {
		u32 expect = next_word(ctx, i);
		u32 got = win[i];

		if (got != expect) {
			if ((report != 0) && (mismatches < 8)) {
				DdrReportMismatch(base + ((u64)i * 4U),
						  expect, got);
			}
			mismatches++;
		}
	}

	return (mismatches != 0) ? 1 : 0;
}

/* ---- pattern generators (pure functions of index + context) ---- */

static u32 pat_fixed(void *ctx, u32 idx)
{
	(void)idx;
	return *(const u32 *)ctx;
}

static u32 pat_checker_55(void *ctx, u32 idx)
{
	(void)ctx;
	return (idx & 1U) ? 0xAAAAAAAAU : 0x55555555U;
}

static u32 pat_checker_aa(void *ctx, u32 idx)
{
	(void)ctx;
	return (idx & 1U) ? 0x55555555U : 0xAAAAAAAAU;
}

static u32 pat_walking_ones(void *ctx, u32 idx)
{
	(void)ctx;
	return (u32)1U << (idx % 32U);
}

static u32 pat_walking_zeros(void *ctx, u32 idx)
{
	(void)ctx;
	return ~(u32)((u32)1U << (idx % 32U));
}

/* Pseudo-random pattern that must produce exactly the same word during the
 * write sweep and the verify sweep. It is an O(1) hash of the index (a
 * splitmix32-style mixer) rather than an iterated LCG: an iterated generator
 * would be O(idx) per call, i.e. O(n^2) over the window, which made this
 * test run for hours without ever printing a result. */
static u32 pat_lcg(void *ctx, u32 idx)
{
	u32 x = *(const u32 *)ctx + (idx + 1U) * 2654435761U;

	x ^= x >> 16U;
	x *= 2246822507U;
	x ^= x >> 13U;
	x *= 3266489909U;
	x ^= x >> 16U;
	return x;
}

/* Not const: pat_fixed receives a writable pointer into fixed_value. */
static struct {
	const char *label;
	u32 (*fn)(void *, u32);
	u32 fixed_value;	/* used by pat_fixed only */
	int is_fixed;
} Patterns[] = {
	{ "fixed 0x00000000", pat_fixed, 0x00000000U, 1 },
	{ "fixed 0xFFFFFFFF", pat_fixed, 0xFFFFFFFFU, 1 },
	{ "checkerboard 0x55/0xAA", pat_checker_55, 0U, 0 },
	{ "checkerboard 0xAA/0x55", pat_checker_aa, 0U, 0 },
	{ "walking ones", pat_walking_ones, 0U, 0 },
	{ "walking zeros", pat_walking_zeros, 0U, 0 },
};

#define PATTERN_COUNT (sizeof(Patterns) / sizeof(Patterns[0]))

/*
 * The three DDR controller regions exposed to this domain (base addresses
 * from xparameters.h).  Each is a distinct memory controller channel, so a
 * fault on one must not be hidden by only sweeping the boot channel.  The
 * MMU translation table marks each of these as normal cacheable memory, so
 * they are all directly addressable from the A72.
 */
static const struct {
	const char *name;
	u64 base;
} DdrRegions[] = {
	{ "DDR_CH_1",  XPAR_AXI_NOC_DDR_CH_1_BASEADDR },
	{ "DDR_CH_2",  XPAR_AXI_NOC_DDR_CH_2_BASEADDR },
	{ "DDR_LOW_1", XPAR_AXI_NOC_DDR_LOW_1_BASEADDR },
};

#define DDR_REGION_COUNT (sizeof(DdrRegions) / sizeof(DdrRegions[0]))

/* Run every pattern (plus the pseudo-random pass) over one region's window. */
static int RunRegionPasses(volatile u32 *win, u64 base)
{
	unsigned int p;
	u32 seed = 0x12345678U;
	int rc;

	for (p = 0U; p < PATTERN_COUNT; p++) {
		void *ctx = (Patterns[p].is_fixed != 0)
				    ? (void *)&Patterns[p].fixed_value
				    : (void *)0;

		rc = RunPatternPass(win, base, Patterns[p].fn, ctx, 1);
		if (rc == DDR_THERMAL_ABORT) {
			return DDR_THERMAL_ABORT;
		}
		if (rc != 0) {
			xil_printf("      ");
			xil_printf("%s", Patterns[p].label);
			xil_printf(": FAIL\r\n");
			return 1;
		}
	}

	rc = RunPatternPass(win, base, pat_lcg, &seed, 1);
	if (rc == DDR_THERMAL_ABORT) {
		return DDR_THERMAL_ABORT;
	}
	if (rc != 0) {
		xil_printf("      pseudo-random: FAIL\r\n");
		return 1;
	}

	return 0;
}

int Test_Ddr(void)
{
	int fail = 0;
	unsigned int r;
	int rc;

	xil_printf("--- LPDDR4 test (TC-04, window per DDR controller region) ---\r\n");
	xil_printf("      ECC/controller error nodes: INFO (owned by PSM)\r\n");

	for (r = 0U; r < DDR_REGION_COUNT; r++) {
		volatile u32 *win;
		u64 base = DdrRegions[r].base;

		u64 win_base = base + DDR_TEST_WINDOW_OFFSET;

		xil_printf("      region %s: window base ", DdrRegions[r].name);
		PrintHex64(win_base);
		xil_printf(" size ");
		xil_printf("%d", (int)(DDR_TEST_WINDOW_BYTES / (1024U * 1024U)));
		xil_printf(" MiB\r\n");

		win = (volatile u32 *)(UINTPTR)win_base;
		rc = RunRegionPasses(win, base);
		if (rc == DDR_THERMAL_ABORT) {
			xil_printf("      ABORT (thermal)\r\n");
			return TEST_FAIL;
		}
		if (rc != 0) {
			fail = 1;
			xil_printf("      region %s: FAIL\r\n", DdrRegions[r].name);
		} else {
			xil_printf("      region %s: PASS\r\n", DdrRegions[r].name);
		}
	}

	return (fail != 0) ? TEST_FAIL : TEST_PASS;
}
