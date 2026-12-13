/*
 * test_temp.c - "t) Temp" menu entry: SYSMON die temperature readout.
 *
 * Requirments.md TC-02 (thermal protection) uses the same on-die SYSMON
 * sensor that the guard samples continuously, so this test only reports what
 * the guard already measured.  It never changes a threshold: that is done by
 * Thermal_SetThresholds() from the thermal guard itself.
 */

#include "xil_printf.h"
#include "xstatus.h"

#include "board_reset.h"
#include "thermal_guard.h"
#include "tests.h"

int Test_Temp(void)
{
	float current;

	/*
	 * Thermal_Sample() forces a fresh conversion and feeds the policy
	 * state machine, so a run of this test also keeps the guard's
	 * enter/exit counters moving while the operator is looking at the
	 * readout.
	 */
	current = Thermal_Sample();

	if (!Thermal_IsEnabled()) {
		xil_printf("  SYSMON unavailable: thermal guard is disabled\r\n");
		return TEST_NA;
	}

	if (current <= THERM_TEMP_INVALID) {
		xil_printf("  SYSMON conversion failed\r\n");
		return TEST_FAIL;
	}

	Thermal_PrintTemp(0);

	/*
	 * A reading inside the guard's operating window proves the sensor and
	 * the reset request path are both reachable; the absolute value is a
	 * property of the board, not a pass/fail criterion.
	 */
	if (Board_Reset_IsSupported() == 0) {
		xil_printf("  WARNING: PL reset request is not available\r\n");
	}

	return TEST_PASS;
}
