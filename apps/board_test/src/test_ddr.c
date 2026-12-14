/*
 * test_ddr.c - TC-04 LPDDR4 verification (board test application).
 *
 * The image, heap and stacks of this application live in the axi_noc_DDR_CH_1
 * region at 0x50000000000 (see lscript.ld), so every byte from _end upwards
 * in that region is free.  The test runs walking-ones, walking-zeros,
 * checkerboard and pseudo-random patterns over a bounded window placed a
 * safe distance above _end, with a full compare after every pass.
 *
 * Only CH_1 is exercised: it is the region this domain's MMU mapping is
 * guaranteed to cover and the one the A72 actually boots from.  The
 * controller-side ECC / TRIP error nodes are owned by the PSM and are not
 * exposed to this domain, so that part of TC-04 is reported as INFO.
 */

#include "xil_printf.h"
#include "xil_types.h"
#include "xstatus.h"
#include "xil_cache.h"

#include "thermal_guard.h"
#include "tests.h"

extern char _end;	/* last byte of .stack, lscript.ld */

/* The test sweeps a bounded window above the image, NOT the full 12 GiB that
 * an old README revision claimed.  A whole-region 12 GiB sweep would run for
 * tens of minutes and would also walk into the other controllers' address
 * space, which this domain's MMU may not map.  The size below is the actual
 * window; the README now states the same figure. */
#define DDR_TEST_WINDOW_BYTES	(4U * 1024U * 1024U)
#define DDR_TEST_WINDOW_WORDS	(DDR_TEST_WINDOW_BYTES / 4U)
#define DDR_TEST_GAP_BYTES	(16U * 1024U * 1024U)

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

int Test_Ddr(void)
{
	volatile u32 *win;
	u64 base;
	int fail = 0;
	unsigned int p;
	u32 seed = 0x12345678U;
	int rc;

	xil_printf("--- LPDDR4 test (TC-04, bounded window above image) ---\r\n");

	base = (u64)(UINTPTR)&_end;
	base += DDR_TEST_GAP_BYTES;
	base = (base + 0xFFFFU) & ~(u64)0xFFFFU;
	win = (volatile u32 *)(UINTPTR)base;

	xil_printf("      window base ");
	PrintHex64(base);
	xil_printf(" size ");
	xil_printf("%d", (int)(DDR_TEST_WINDOW_BYTES / (1024U * 1024U)));
	xil_printf(" MiB\r\n");
	xil_printf("      ECC/controller error nodes: INFO (owned by PSM)\r\n");

	for (p = 0U; p < PATTERN_COUNT; p++) {
		void *ctx = (Patterns[p].is_fixed != 0)
				    ? (void *)&Patterns[p].fixed_value
				    : (void *)0;

		rc = RunPatternPass(win, base, Patterns[p].fn, ctx, 1);
		if (rc == DDR_THERMAL_ABORT) {
			xil_printf("      ABORT (thermal)\r\n");
			return TEST_FAIL;
		}
		if (rc != 0) {
			fail = 1;
			xil_printf("      ");
			xil_printf("%s", Patterns[p].label);
			xil_printf(": FAIL\r\n");
		}
	}

	rc = RunPatternPass(win, base, pat_lcg, &seed, 1);
	if (rc == DDR_THERMAL_ABORT) {
		xil_printf("      ABORT (thermal)\r\n");
		return TEST_FAIL;
	}
	if (rc != 0) {
		fail = 1;
		xil_printf("      pseudo-random: FAIL\r\n");
	}

	return (fail != 0) ? TEST_FAIL : TEST_PASS;
}
