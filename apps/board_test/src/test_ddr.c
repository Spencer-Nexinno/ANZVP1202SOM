/*
 * test_ddr.c - TC-04 LPDDR4 verification (board test application).
 *
 * The image, heap and stacks of this application live in the axi_noc_DDR_CH_1
 * region at 0x50000000000 (see lscript.ld).  Each of the three DDR controller
 * subsystems is a 16Gb x32 LPDDR4 device = 2 GiB (MC_MEMORY_DENSITY=2GB in the
 * axi_noc configuration), although the NoC address segment is mapped as 4 GiB.
 * Addresses above +2 GiB in a segment are not backed by DRAM and must not be
 * touched (that produces a bus error / A72 SError).
 *
 * TC-04 coverage implemented here:
 *   - first 16 MiB and last 16 MiB of each controller, with walking-ones,
 *     walking-zeros and checkerboard patterns;
 *   - a 64 MiB aggregate pseudo-random pattern spread over all three
 *     subsystems (22 + 21 + 21 MiB).
 *
 * The application image, .bss, heap and stacks of this application live in
 * the axi_noc_DDR_CH_1 region at 0x50000000000 (see lscript.ld) and extend
 * slightly past the 8 MiB boundary: __bss_end__ is at
 * 0x50000800400 and _end at 0x50000815400.  The first 12 MiB of DDR_CH_1 are
 * therefore reserved; the test covers the remaining 4 MiB of the first
 * 16 MiB block (0x50000C00000..0x50001000000).
 *
 * Every pass flushes the D-cache after the write sweep and invalidates it
 * before the verify sweep, so the comparison reads real DRAM cells.  Thermal
 * checkpoints run between passes and every 4 MiB inside a pass.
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

#define DDR_CONTROLLER_BYTES	(2ULL * 1024ULL * 1024ULL * 1024ULL)
#define DDR_BLOCK_BYTES		(16U * 1024U * 1024U)
#define DDR_APP_RESERVED_BYTES	(12U * 1024U * 1024U)
#define DDR_AGGREGATE_OFFSET	(64U * 1024U * 1024U)
#define DDR_AGGREGATE_BYTES	(64U * 1024U * 1024U)
#define DDR_THERMAL_STRIDE_WORDS (1024U * 1024U)	/* 4 MiB */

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
	xil_printf("\r\n      MISMATCH at ");
	PrintHex64(addr);
	xil_printf(" expected 0x");
	PrintHexDigits(expected);
	xil_printf(" read 0x");
	PrintHexDigits(got);
	xil_printf("\r\n");
}

/*
 * One write + verify pass of a caller-supplied word pattern generator over
 * `bytes` starting at `win`.  `report_base` is the CPU address of win[0], so
 * mismatch messages print the true failing address.
 * Returns 0 on match, 1 on mismatch, DDR_THERMAL_ABORT on thermal abort.
 */
static int RunPatternPass(volatile u32 *win, u64 report_base, u32 bytes,
			  u32 (*next_word)(void *ctx, u32 idx), void *ctx,
			  int report)
{
	u32 words = bytes / 4U;
	u32 i;
	int mismatches = 0;

	if (Thermal_Checkpoint("ddr") != 0) {
		return DDR_THERMAL_ABORT;
	}

	for (i = 0U; i < words; i++) {
		win[i] = next_word(ctx, i);
		if ((i != 0U) &&
		    ((i & (DDR_THERMAL_STRIDE_WORDS - 1U)) == 0U)) {
			if (Thermal_Checkpoint("ddr") != 0) {
				return DDR_THERMAL_ABORT;
			}
		}
	}

	/* Push every written line out of the D-cache so the verify sweep below
	 * reads the DRAM cells, not a stale cache line.  Without this, a
	 * read-back-after-write on an A72 with the D-cache on would compare
	 * the cache against itself and never catch a real DRAM fault. */
	Xil_DCacheFlushRange((INTPTR)win, bytes);

	if (Thermal_Checkpoint("ddr") != 0) {
		return DDR_THERMAL_ABORT;
	}

	/* Invalidate so the compare reads fresh DRAM content (the flush above
	 * already pushed dirty lines out; the invalidate drops clean copies). */
	Xil_DCacheInvalidateRange((INTPTR)win, bytes);

	for (i = 0U; i < words; i++) {
		u32 expect = next_word(ctx, i);
		u32 got = win[i];

		if (got != expect) {
			if ((report != 0) && (mismatches < 8)) {
				DdrReportMismatch(report_base + ((u64)i * 4U),
						  expect, got);
			}
			mismatches++;
		}
		if ((i != 0U) &&
		    ((i & (DDR_THERMAL_STRIDE_WORDS - 1U)) == 0U)) {
			if (Thermal_Checkpoint("ddr") != 0) {
				return DDR_THERMAL_ABORT;
			}
		}
	}

	return (mismatches != 0) ? 1 : 0;
}

/* ---- pattern generators (pure functions of index) ---- */

static u32 pat_checker_55(void *ctx, u32 idx)
{
	(void)ctx;
	return (idx & 1U) ? 0xAAAAAAAAU : 0x55555555U;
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

static const struct {
	const char *label;
	u32 (*fn)(void *ctx, u32 idx);
} Patterns[] = {
	{ "walking ones", pat_walking_ones },
	{ "walking zeros", pat_walking_zeros },
	{ "checkerboard 0x55/0xAA", pat_checker_55 },
};

#define PATTERN_COUNT (sizeof(Patterns) / sizeof(Patterns[0]))

/*
 * The three DDR controller subsystems exposed to this domain (base addresses
 * from xparameters.h).  Each is a distinct 2 GiB memory controller channel.
 * `first_bytes` is the testable part of the first 16 MiB block (DDR_CH_1
 * reserves the first 8 MiB for the running image); `agg_bytes` is this
 * subsystem's share of the 64 MiB aggregate random test.
 */
static const struct {
	const char *name;
	u64 base;
	u32 first_bytes;
	u32 agg_bytes;
} DdrRegions[] = {
	{ "DDR_CH_1",  XPAR_AXI_NOC_DDR_CH_1_BASEADDR,
	  DDR_BLOCK_BYTES - DDR_APP_RESERVED_BYTES, 22U * 1024U * 1024U },
	{ "DDR_CH_2",  XPAR_AXI_NOC_DDR_CH_2_BASEADDR,
	  DDR_BLOCK_BYTES, 21U * 1024U * 1024U },
	{ "DDR_LOW_1", XPAR_AXI_NOC_DDR_LOW_1_BASEADDR,
	  DDR_BLOCK_BYTES, 21U * 1024U * 1024U },
};

#define DDR_REGION_COUNT (sizeof(DdrRegions) / sizeof(DdrRegions[0]))

/* Run walking-ones / walking-zeros / checkerboard over one block. */
static int RunBlockPatterns(const char *region, const char *block,
			    u64 win_base, u32 bytes)
{
	volatile u32 *win = (volatile u32 *)(UINTPTR)win_base;
	unsigned int p;
	int rc;

	xil_printf("      %s %s: 0x%08x%08x, %u MiB\r\n", region, block,
		   (u32)(win_base >> 32), (u32)win_base,
		   (unsigned int)(bytes / (1024U * 1024U)));

	for (p = 0U; p < PATTERN_COUNT; p++) {
		xil_printf("        %s ... ", Patterns[p].label);
		rc = RunPatternPass(win, win_base, bytes, Patterns[p].fn,
				    (void *)0, 1);
		if (rc == DDR_THERMAL_ABORT) {
			return DDR_THERMAL_ABORT;
		}
		if (rc != 0) {
			xil_printf("FAIL\r\n");
			return 1;
		}
		xil_printf("PASS\r\n");
	}

	return 0;
}

int Test_Ddr(void)
{
	int fail = 0;
	unsigned int r;
	u32 agg_total = 0U;
	int rc;

	xil_printf("--- LPDDR4 test (TC-04: first/last 16 MiB per controller"
		   " + 64 MiB aggregate random) ---\r\n");
	xil_printf("      controller capacity 2048 MiB; DDR_CH_1 reserves"
		   " first %u MiB for app image\r\n",
		   (unsigned int)(DDR_APP_RESERVED_BYTES / (1024U * 1024U)));
	xil_printf("      ECC/controller error nodes: INFO (owned by PSM)\r\n");

	for (r = 0U; r < DDR_REGION_COUNT; r++) {
		u64 base = DdrRegions[r].base;
		u64 first_base = base + (DDR_BLOCK_BYTES - DdrRegions[r].first_bytes);
		u64 last_base = base + DDR_CONTROLLER_BYTES - DDR_BLOCK_BYTES;
		int region_fail = 0;

		rc = RunBlockPatterns(DdrRegions[r].name, "first 16 MiB",
				      first_base, DdrRegions[r].first_bytes);
		if (rc == DDR_THERMAL_ABORT) {
			xil_printf("      ABORT (thermal)\r\n");
			return TEST_FAIL;
		}
		if (rc != 0) {
			region_fail = 1;
		}

		rc = RunBlockPatterns(DdrRegions[r].name, "last 16 MiB",
				      last_base, DDR_BLOCK_BYTES);
		if (rc == DDR_THERMAL_ABORT) {
			xil_printf("      ABORT (thermal)\r\n");
			return TEST_FAIL;
		}
		if (rc != 0) {
			region_fail = 1;
		}

		if (region_fail != 0) {
			fail = 1;
			xil_printf("      region %s: FAIL\r\n", DdrRegions[r].name);
		} else {
			xil_printf("      region %s: PASS\r\n", DdrRegions[r].name);
		}
	}

	/* 64 MiB aggregate pseudo-random pattern distributed across the three
	 * subsystems (22 + 21 + 21 MiB). */
	agg_total = 0U;
	for (r = 0U; r < DDR_REGION_COUNT; r++) {
		u64 win_base = DdrRegions[r].base + DDR_AGGREGATE_OFFSET;
		u32 bytes = DdrRegions[r].agg_bytes;
		u32 seed = 0x12345678U + r;

		agg_total += bytes;
		xil_printf("      aggregate random %s: 0x%08x%08x, %u MiB ... ",
			   DdrRegions[r].name, (u32)(win_base >> 32),
			   (u32)win_base,
			   (unsigned int)(bytes / (1024U * 1024U)));

		rc = RunPatternPass((volatile u32 *)(UINTPTR)win_base, win_base,
				    bytes, pat_lcg, &seed, 1);
		if (rc == DDR_THERMAL_ABORT) {
			xil_printf("\r\n      ABORT (thermal)\r\n");
			return TEST_FAIL;
		}
		if (rc != 0) {
			fail = 1;
			xil_printf("FAIL\r\n");
		} else {
			xil_printf("PASS\r\n");
		}
	}

	xil_printf("      aggregate random total: %u MiB (%s)\r\n",
		   (unsigned int)(agg_total / (1024U * 1024U)),
		   (agg_total == DDR_AGGREGATE_BYTES) ? "PASS" : "SIZE ERROR");
	if (agg_total != DDR_AGGREGATE_BYTES) {
		fail = 1;
	}

	return (fail != 0) ? TEST_FAIL : TEST_PASS;
}
