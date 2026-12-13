/*
 * thermal_policy.h - Over-temperature policy state machine.
 *
 * Pure C, no hardware and no Xilinx headers: this file is compiled both by
 * the A72 application and by the host side regression test
 * (apps/board_test/test/thermal_policy_test.c).
 *
 * Policy: enter thermal guard after ENTER_SAMPLES consecutive readings at or
 * above THROTTLE, stay in guard until EXIT_SAMPLES consecutive readings are
 * strictly below RECOVER (hysteresis), then resume automatically.
 */

#ifndef THERMAL_POLICY_H
#define THERMAL_POLICY_H

#define THERM_TEMP_INVALID	(-300.0f)
#define THERM_TEMP_UNREACHABLE	(300.0f)

typedef enum {
	THERM_EVENT_NONE = 0,
	THERM_EVENT_ENTER_GUARD = 1,
	THERM_EVENT_EXIT_GUARD = -1
} ThermalEvent;

typedef struct {
	float throttle_c;	/* guard is entered at/above this temperature  */
	float recover_c;	/* guard is left below this temperature        */
	unsigned int enter_samples;	/* consecutive hot samples to enter  */
	unsigned int exit_samples;	/* consecutive cool samples to exit  */
	unsigned int enter_count;	/* hot samples seen so far             */
	unsigned int exit_count;	/* cool samples seen while in guard    */
	unsigned int samples;	/* valid samples processed                   */
	unsigned int over_count;	/* lifetime samples >= throttle        */
	int in_guard;		/* 1 while the guard is active               */
	float last_temp;	/* last valid sample                         */
	float max_temp;		/* max valid sample since init/reset         */
} ThermalPolicy;

void ThermalPolicy_Init(ThermalPolicy *policy, float throttle_c,
			float recover_c, unsigned int enter_samples,
			unsigned int exit_samples);

/*
 * Feed one temperature sample. Returns the transition caused by this sample
 * (THERM_EVENT_NONE when the guard state did not change). Invalid samples are
 * ignored and leave the state untouched, so a bad sensor read never drops the
 * board out of the guard.
 */
int ThermalPolicy_Update(ThermalPolicy *policy, float temp_c);

/* Fold an externally tracked peak (e.g. the SYSMON max-since-reset register)
 * into the policy maximum without treating it as a new sample.
 */
void ThermalPolicy_MergeMax(ThermalPolicy *policy, float temp_c);

int ThermalPolicy_InGuard(const ThermalPolicy *policy);
float ThermalPolicy_Current(const ThermalPolicy *policy);
float ThermalPolicy_Max(const ThermalPolicy *policy);
int ThermalPolicy_TempIsSane(float temp_c);

#endif /* THERMAL_POLICY_H */
