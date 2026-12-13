/*
 * thermal_policy_test.c — host regression test for the over-temperature policy.
 *
 * The policy state machine is pure C (no hardware, no Xilinx headers) so it is
 * exercised here on the design PC. Build and run:
 *
 *   make -C apps/board_test/test run
 *
 * or directly:
 *   /opt/Xilinx/2026.1/tps/lnx64/gcc-9.3.0/bin/gcc -ffreestanding -nostdlib \
 *     -O0 -g -Wall -Wextra -Werror -std=c99 -I../src -o /tmp/thermal_policy_test \
 *     thermal_policy_test.c test_host.c ../src/thermal_policy.c && /tmp/thermal_policy_test
 */

#include "test_host.h"
#include "thermal_policy.h"

#define THROTTLE_C	85.0f
#define RECOVER_C	60.0f
#define ENTER_SAMPLES	2U
#define EXIT_SAMPLES	6U

static int tenths(float c)
{
	return (int)((c >= 0.0f) ? (c * 10.0f + 0.5f) : (c * 10.0f - 0.5f));
}

static void feed(ThermalPolicy *p, unsigned int n, float c)
{
	unsigned int i;

	for (i = 0; i < n; i++) {
		ThermalPolicy_Update(p, c);
	}
}

static void test_hysteresis(void)
{
	ThermalPolicy p;
	int ev;

	t_section("hysteresis / debounce");

	ThermalPolicy_Init(&p, THROTTLE_C, RECOVER_C, ENTER_SAMPLES, EXIT_SAMPLES);

	/* A single hot sample must not trip the guard (sensor glitches). */
	ThermalPolicy_Update(&p, 90.0f);
	t_check(p.in_guard == 0, "one hot sample must not trip the guard");
	t_check(p.enter_count == 1U, "first hot sample counted for entry");

	/* ENTER_SAMPLES consecutive hot readings trip it. */
	ev = ThermalPolicy_Update(&p, 90.0f);
	t_check(ev == THERM_EVENT_ENTER_GUARD, "second hot sample enters guard");
	t_check(p.in_guard == 1, "guard is active after debounce");
	t_check(ThermalPolicy_Max(&p) == 90.0f, "peak tracked while tripping");
	t_check(p.over_count == 2U, "over-throttle samples counted");

	/* Everything at/above recover_c holds the FPGA in reset, including the
	 * boundary itself (strictly-below is required to release). */
	feed(&p, EXIT_SAMPLES + 4U, RECOVER_C);
	t_check(p.in_guard == 1, "exactly 60.0C must keep the guard active");
	feed(&p, EXIT_SAMPLES + 4U, 60.5f);
	t_check(p.in_guard == 1, "60.5C must keep the guard active");

	/* A warm sample in the middle of a cool run restarts the exit debounce. */
	feed(&p, EXIT_SAMPLES - 1U, 59.0f);
	ThermalPolicy_Update(&p, 70.0f);
	feed(&p, EXIT_SAMPLES - 1U, 59.0f);
	t_check(p.in_guard == 1, "interrupted cool run must not release the guard");

	/* exit_samples consecutive strictly-cool samples release it. */
	ev = THERM_EVENT_NONE;
	while (ev == THERM_EVENT_NONE) {
		ev = ThermalPolicy_Update(&p, 59.0f);
	}
	t_check(ev == THERM_EVENT_EXIT_GUARD, "sustained <60C releases the guard");
	t_check(p.in_guard == 0, "guard cleared after exit debounce");
	t_check((p.enter_count == 0U) && (p.exit_count == 0U),
		"debounce counters re-armed on release");

	t_printf("  trip @%F, recover @%F\n", tenths(THROTTLE_C), tenths(RECOVER_C));
}

static void test_repeated_cycles(void)
{
	ThermalPolicy p;
	int cycle;
	int ok = 1;

	t_section("repeated over-temperature cycles");

	ThermalPolicy_Init(&p, THROTTLE_C, RECOVER_C, ENTER_SAMPLES, EXIT_SAMPLES);
	for (cycle = 0; cycle < 4; cycle++) {
		int tripped = 0;
		int i;

		for (i = 0; i < 20; i++) {
			if (ThermalPolicy_Update(&p, 95.0f) == THERM_EVENT_ENTER_GUARD) {
				tripped = 1;
				break;
			}
		}
		for (i = 0; i < 40 && p.in_guard == 1; i++) {
			ThermalPolicy_Update(&p, 45.0f);
		}
		if ((tripped == 0) || (p.in_guard != 0)) {
			ok = 0;
		}
		if ((p.enter_count != 0U) || (p.exit_count != 0U)) {
			ok = 0;	/* must be re-armed for the next cycle */
		}
	}
	t_check(ok, "each cycle must trip and then release automatically");
	t_printf("  cycles=4 hot=95C cold=45C\n");
}

static void test_invalid_samples(void)
{
	ThermalPolicy p;
	unsigned int samples;

	t_section("invalid sensor samples");

	ThermalPolicy_Init(&p, THROTTLE_C, RECOVER_C, ENTER_SAMPLES, EXIT_SAMPLES);

	/* Absurd readings must be dropped without disturbing the machine. */
	samples = p.samples;
	feed(&p, 20U, 1.0e6f);
	t_check(p.samples == samples, "absurd hot samples must be ignored");
	feed(&p, 20U, -1.0e6f);
	t_check(p.samples == samples, "absurd cold samples must be ignored");
	t_check(p.in_guard == 0, "garbage must not open the guard");
	t_check(ThermalPolicy_Max(&p) == THERM_TEMP_INVALID,
		"garbage must not poison the peak");

	/* Trip, then verify garbage cannot release the board. */
	feed(&p, ENTER_SAMPLES, 100.0f);
	t_check(p.in_guard == 1, "guard active before garbage test");
	feed(&p, EXIT_SAMPLES * 3U, -1.0e6f);
	t_check(p.in_guard == 1, "garbage while in guard must not release");
	feed(&p, EXIT_SAMPLES * 3U, THERM_TEMP_INVALID);
	t_check(p.in_guard == 1, "explicit invalid value must not release");

	feed(&p, EXIT_SAMPLES, 25.0f);
	t_check(p.in_guard == 0, "valid cool samples release again");
}

static void test_configuration_sanity(void)
{
	ThermalPolicy p;

	t_section("configuration sanity");

	/* recover >= throttle would oscillate: it must be corrected. */
	ThermalPolicy_Init(&p, 60.0f, 85.0f, ENTER_SAMPLES, EXIT_SAMPLES);
	t_check(p.recover_c < p.throttle_c, "recover >= throttle must be corrected");
	feed(&p, ENTER_SAMPLES, 90.0f);
	feed(&p, EXIT_SAMPLES, p.recover_c - 1.0f);
	t_check(p.in_guard == 0, "corrected thresholds still release");

	/* Zero debounce counts would make the guard instantaneous. */
	ThermalPolicy_Init(&p, THROTTLE_C, RECOVER_C, 0U, 0U);
	t_check((p.enter_samples >= 1U) && (p.exit_samples >= 1U),
		"zero debounce counts must be raised");

	/* Defaults used by the firmware must satisfy the policy contract. */
	ThermalPolicy_Init(&p, THROTTLE_C, RECOVER_C, ENTER_SAMPLES, EXIT_SAMPLES);
	t_check((p.throttle_c == THROTTLE_C) && (p.recover_c == RECOVER_C),
		"default thresholds preserved");
}

static void test_merge_max(void)
{
	ThermalPolicy p;

	t_section("latched-max merging (SYSMON max-since-reset)");

	ThermalPolicy_Init(&p, THROTTLE_C, RECOVER_C, ENTER_SAMPLES, EXIT_SAMPLES);

	ThermalPolicy_MergeMax(&p, 120.0f);
	t_check(ThermalPolicy_Max(&p) == 120.0f, "latched peak adopted");
	ThermalPolicy_MergeMax(&p, 30.0f);
	t_check(ThermalPolicy_Max(&p) == 120.0f, "lower peak must not overwrite");
	ThermalPolicy_MergeMax(&p, -1.0e6f);
	t_check(ThermalPolicy_Max(&p) == 120.0f, "invalid peak ignored");
	t_check(p.samples == 0U, "merging is not a sample");
	t_check(p.in_guard == 0, "merging alone never opens the guard");

	ThermalPolicy_Update(&p, 50.0f);
	t_check(ThermalPolicy_Max(&p) == 120.0f, "samples below peak keep the peak");
	ThermalPolicy_Update(&p, 130.0f);
	t_check(ThermalPolicy_Max(&p) == 130.0f, "hotter sample raises the peak");
}

int test_main(void)
{
	t_printf("thermal_policy regression\n");

	test_hysteresis();
	test_repeated_cycles();
	test_invalid_samples();
	test_configuration_sanity();
	test_merge_max();

	return t_result();
}
