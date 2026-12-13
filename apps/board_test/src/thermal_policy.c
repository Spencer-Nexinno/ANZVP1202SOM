/*
 * thermal_policy.c - Over-temperature policy state machine.
 *
 * See thermal_policy.h for the policy definition. Deliberately free of
 * hardware access so that it can be unit tested on the host.
 */

#include "thermal_policy.h"

#define THERM_MIN_SAMPLES 1U

int ThermalPolicy_TempIsSane(float temp_c)
{
	return (temp_c > THERM_TEMP_INVALID) && (temp_c < THERM_TEMP_UNREACHABLE);
}

static void ThermalPolicy_ResetCounters(ThermalPolicy *policy)
{
	policy->enter_count = 0U;
	policy->exit_count = 0U;
}

void ThermalPolicy_Init(ThermalPolicy *policy, float throttle_c,
			float recover_c, unsigned int enter_samples,
			unsigned int exit_samples)
{
	if (policy == 0) {
		return;
	}

	policy->throttle_c = throttle_c;

	/*
	 * Recovery must sit below the throttle point, otherwise the guard can
	 * oscillate. A silent 5 C correction is preferable to an unstable
	 * protection loop.
	 */
	if (recover_c >= throttle_c) {
		recover_c = throttle_c - 5.0f;
	}

	policy->recover_c = recover_c;
	policy->enter_samples = (enter_samples < THERM_MIN_SAMPLES) ?
				THERM_MIN_SAMPLES : enter_samples;
	policy->exit_samples = (exit_samples < THERM_MIN_SAMPLES) ?
			       THERM_MIN_SAMPLES : exit_samples;
	policy->samples = 0U;
	policy->over_count = 0U;
	policy->in_guard = 0;
	policy->last_temp = THERM_TEMP_INVALID;
	policy->max_temp = THERM_TEMP_INVALID;
	ThermalPolicy_ResetCounters(policy);
}

int ThermalPolicy_Update(ThermalPolicy *policy, float temp_c)
{
	if (policy == 0 || !ThermalPolicy_TempIsSane(temp_c)) {
		return THERM_EVENT_NONE;
	}

	policy->samples++;
	policy->last_temp = temp_c;
	if ((policy->max_temp == THERM_TEMP_INVALID) || (temp_c > policy->max_temp)) {
		policy->max_temp = temp_c;
	}

	if (!policy->in_guard) {
		if (temp_c >= policy->throttle_c) {
			policy->over_count++;
			policy->enter_count++;
			if (policy->enter_count >= policy->enter_samples) {
				policy->in_guard = 1;
				ThermalPolicy_ResetCounters(policy);
				return THERM_EVENT_ENTER_GUARD;
			}
		} else {
			policy->enter_count = 0U;
		}

		return THERM_EVENT_NONE;
	}

	if (temp_c < policy->recover_c) {
		if (++policy->exit_count >= policy->exit_samples) {
			policy->in_guard = 0;
			ThermalPolicy_ResetCounters(policy);
			return THERM_EVENT_EXIT_GUARD;
		}
	} else {
		policy->exit_count = 0U;
	}

	return THERM_EVENT_NONE;
}

void ThermalPolicy_MergeMax(ThermalPolicy *policy, float temp_c)
{
	if (policy == 0 || !ThermalPolicy_TempIsSane(temp_c)) {
		return;
	}

	if ((policy->max_temp == THERM_TEMP_INVALID) || (temp_c > policy->max_temp)) {
		policy->max_temp = temp_c;
	}
}

int ThermalPolicy_InGuard(const ThermalPolicy *policy)
{
	return (policy != 0) ? policy->in_guard : 0;
}

float ThermalPolicy_Current(const ThermalPolicy *policy)
{
	return (policy != 0) ? policy->last_temp : THERM_TEMP_INVALID;
}

float ThermalPolicy_Max(const ThermalPolicy *policy)
{
	return (policy != 0) ? policy->max_temp : THERM_TEMP_INVALID;
}
