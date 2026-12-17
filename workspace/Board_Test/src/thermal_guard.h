/*
 * thermal_guard.h - FPGA die temperature monitor and over-temperature guard.
 *
 * Policies (see Requirments.md TC-02):
 *   - the on-die SYSMON sensor is sampled continuously, current and max value
 *   - when the die reaches THERM_DEFAULT_THROTTLE_C the guard is entered: all
 *     registered load generators are quiesced, the ARM asserts the FPGA logic
 *     reset request and the application goes idle
 *   - the guard is left automatically once the die has stayed below
 *     THERM_DEFAULT_RECOVER_C for THERM_DEFAULT_EXIT_SAMPLES samples
 *
 * Board power is never touched; only the PL reset request is driven.
 */

#ifndef THERMAL_GUARD_H
#define THERMAL_GUARD_H

#include "thermal_policy.h"

#define THERM_GUARD_MAX_CLIENTS		8U

typedef void (*ThermalHook)(void *ctx);

/*
 * A client is anything that can generate dynamic power in the fabric. The
 * guard calls quiesce() (reverse registration order) before asserting reset
 * and resume() (registration order) after releasing it.
 */
typedef struct {
	const char *name;
	ThermalHook quiesce;
	ThermalHook resume;
	void *ctx;
} ThermalClient;

/*
 * Initialise SYSMON, the policy and the reset block. Safe to call once from
 * main(); when no SYSMON device exists in the hardware the guard reports it
 * and stays disabled instead of failing the application.
 */
int Thermal_Init(void);

void Thermal_SetThresholds(float throttle_c, float recover_c,
			   unsigned int enter_samples, unsigned int exit_samples);
void Thermal_GetThresholds(float *throttle_c, float *recover_c);

int Thermal_RegisterClient(const ThermalClient *client);

float Thermal_Sample(void);		/* forced read + policy update */
float Thermal_Current(void);		/* last sampled die temperature      */
float Thermal_Max(void);		/* hottest reading since power up    */
void Thermal_Task(void);		/* call from the idle loop, cheap    */
int Thermal_Checkpoint(const char *phase);	/* 1 = abort the long op now */
int Thermal_InGuard(void);
int Thermal_IsEnabled(void);
const char *Thermal_StateName(void);

void Thermal_WaitForRecover(void);	/* block inside the guard          */
void Thermal_Idle(void);		/* low power wait between samples    */
void Thermal_PrintTemp(const char *prefix);	/* reference console format */
void Thermal_PrintFloat(float value);		/* one decimal, no libc     */

#endif /* THERMAL_GUARD_H */
