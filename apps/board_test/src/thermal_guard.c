/*
 * thermal_guard.c - FPGA die temperature monitor and over-temperature guard.
 *
 * The temperature source is the on-die SYSMON (XSysMonPsv, base 0xF1270000).
 * Both the instantaneous value and the hardware max-since-reset value are
 * read; the reported maximum is the peak of the two so no transient is lost
 * between polls.
 */

#include "xparameters.h"
#include "xil_printf.h"
#include "xil_types.h"
#include "xstatus.h"
#include "sleep.h"
#include "xiltimer.h"
#include "xtimer_config.h"
#include "xsysmonpsv.h"

#include "thermal_guard.h"
#include "board_reset.h"

/* Policy defaults; override from UserConfig.cmake with -DTHERM_... */
#ifndef THERM_DEFAULT_THROTTLE_C
#define THERM_DEFAULT_THROTTLE_C	85.0f
#endif
#ifndef THERM_DEFAULT_RECOVER_C
#define THERM_DEFAULT_RECOVER_C		60.0f
#endif
#ifndef THERM_DEFAULT_ENTER_SAMPLES
#define THERM_DEFAULT_ENTER_SAMPLES	2U
#endif
#ifndef THERM_DEFAULT_EXIT_SAMPLES
#define THERM_DEFAULT_EXIT_SAMPLES	6U
#endif

/* Sampling periods */
#define THERM_PERIOD_NORMAL_MS		500U
#define THERM_PERIOD_GUARD_MS		1000U
#define THERM_PERIOD_CHECKPOINT_MS	100U

/* Idle step used while parked in the guard; keeps lwIP timers alive */
#define THERM_IDLE_STEP_MS		20U

static XSysMonPsv SysMonInst;
static ThermalPolicy Policy;
static ThermalClient Clients[THERM_GUARD_MAX_CLIENTS];
static u32 ClientCount;
static u64 LastSampleMs;
static u8 SysMonReady;
static u32 SensorErrors;
static const char *AbortPhase;

static u64 Therm_NowMs(void)
{
	XTime now = 0U;

	XTime_GetTime(&now);

	return (u64)now / (u64)(COUNTS_PER_SECOND / 1000U);
}

static int Therm_Due(u32 period_ms)
{
	return ((Therm_NowMs() - LastSampleMs) >= (u64)period_ms) ? 1 : 0;
}

void Thermal_PrintFloat(float value)
{
	int scaled;
	int whole;
	int frac;

	if (!ThermalPolicy_TempIsSane(value)) {
		xil_printf("--");
		return;
	}

	scaled = (int)((value >= 0.0f) ? (value * 10.0f + 0.5f) :
				       (value * 10.0f - 0.5f));
	whole = scaled / 10;
	frac = scaled % 10;
	if (frac < 0) {
		frac = -frac;
	}

	xil_printf("%d.%d", whole, frac);
}

static void Therm_Log(const char *msg)
{
	xil_printf("[thermal] %s", msg);
}

static void Therm_QuiesceClients(void)
{
	int i;

	for (i = (int)ClientCount - 1; i >= 0; i--) {
		if (Clients[i].quiesce != 0) {
			xil_printf("[thermal] quiescing %s\r\n", Clients[i].name);
			Clients[i].quiesce(Clients[i].ctx);
		}
	}
}

static void Therm_ResumeClients(void)
{
	u32 i;

	for (i = 0U; i < ClientCount; i++) {
		if (Clients[i].resume != 0) {
			xil_printf("[thermal] resuming %s\r\n", Clients[i].name);
			Clients[i].resume(Clients[i].ctx);
		}
	}
}

static void Therm_EnterGuard(float temp)
{
	Therm_Log("WARNING: die ");
	Thermal_PrintFloat(temp);
	xil_printf(" C >= throttle ");
	Thermal_PrintFloat(Policy.throttle_c);
	xil_printf(" C; entering thermal guard\r\n");

	Therm_QuiesceClients();
	Board_Reset_Assert();

	Therm_Log("PL load shed, waiting for die < ");
	Thermal_PrintFloat(Policy.recover_c);
	xil_printf(" C before resume\r\n");
}

static void Therm_ExitGuard(float temp)
{
	Therm_Log("die ");
	Thermal_PrintFloat(temp);
	xil_printf(" C below ");
	Thermal_PrintFloat(Policy.recover_c);
	xil_printf(" C for %d samples; leaving thermal guard\r\n",
		   (int)Policy.exit_samples);

	Board_Reset_Release();
	Therm_ResumeClients();
	AbortPhase = 0;
}

float Thermal_Sample(void)
{
	float temp = THERM_TEMP_INVALID;
	float hw_max = THERM_TEMP_INVALID;
	int event;

	if (!SysMonReady) {
		return THERM_TEMP_INVALID;
	}

	if (XSysMonPsv_ReadTempProcessed(&SysMonInst, XSYSMONPSV_TEMP,
					 &temp) != (int)XST_SUCCESS) {
		SensorErrors++;
		if (SensorErrors <= 3U) {
			Therm_Log("temperature read failed; keeping current state\r\n");
		}
		return THERM_TEMP_INVALID;
	}

	if (XSysMonPsv_ReadTempProcessed(&SysMonInst, XSYSMONPSV_TEMP_MAX,
					 &hw_max) == (int)XST_SUCCESS) {
		ThermalPolicy_MergeMax(&Policy, hw_max);
	}

	LastSampleMs = Therm_NowMs();

	event = ThermalPolicy_Update(&Policy, temp);
	if (event == THERM_EVENT_ENTER_GUARD) {
		Therm_EnterGuard(temp);
	} else if (event == THERM_EVENT_EXIT_GUARD) {
		Therm_ExitGuard(temp);
	}

	return temp;
}

float Thermal_Current(void)
{
	return ThermalPolicy_Current(&Policy);
}

float Thermal_Max(void)
{
	return ThermalPolicy_Max(&Policy);
}

int Thermal_InGuard(void)
{
	return ThermalPolicy_InGuard(&Policy);
}

int Thermal_IsEnabled(void)
{
	return SysMonReady ? 1 : 0;
}

const char *Thermal_StateName(void)
{
	if (!SysMonReady) {
		return "disabled";
	}

	return ThermalPolicy_InGuard(&Policy) ? "guard" : "normal";
}

void Thermal_PrintTemp(const char *prefix)
{
	if (prefix != 0) {
		xil_printf("%s ", prefix);
	}

	xil_printf("Die temp: ");
	Thermal_PrintFloat(Thermal_Current());
	xil_printf(" C (max ");
	Thermal_PrintFloat(Thermal_Max());
	xil_printf(" C)\r\n");
}

void Thermal_Idle(void)
{
	/* Standalone usleep parks the core on the sleep timer (WFI) */
	usleep(THERM_IDLE_STEP_MS * 1000U);
}

void Thermal_Task(void)
{
	u32 period;

	if (!SysMonReady) {
		return;
	}

	period = ThermalPolicy_InGuard(&Policy) ? THERM_PERIOD_GUARD_MS :
						  THERM_PERIOD_NORMAL_MS;
	if (Therm_Due(period)) {
		(void) Thermal_Sample();
		if (ThermalPolicy_InGuard(&Policy)) {
			Thermal_PrintTemp("[guard]");
		}
	}

	/* Keep the core parked on the sleep timer while the die cools */
	if (ThermalPolicy_InGuard(&Policy)) {
		Thermal_Idle();
	}
}

int Thermal_Checkpoint(const char *phase)
{
	if (!SysMonReady) {
		return 0;
	}

	if (Therm_Due(THERM_PERIOD_CHECKPOINT_MS)) {
		(void) Thermal_Sample();
	}

	if (!ThermalPolicy_InGuard(&Policy)) {
		return 0;
	}

	if ((AbortPhase == 0) || ((phase != 0) && (AbortPhase != phase))) {
		AbortPhase = phase;
		xil_printf("[thermal] long operation aborted during %s\r\n",
			   (phase != 0) ? phase : "operation");
	}

	return 1;
}

void Thermal_WaitForRecover(void)
{
	if (!SysMonReady) {
		return;
	}

	while (ThermalPolicy_InGuard(&Policy)) {
		Thermal_PrintTemp("[guard]");
		Thermal_Idle();
		if (Therm_Due(THERM_PERIOD_GUARD_MS)) {
			(void) Thermal_Sample();
		}
	}

	Thermal_PrintTemp("Recovered:");
}

void Thermal_SetThresholds(float throttle_c, float recover_c,
			   unsigned int enter_samples, unsigned int exit_samples)
{
	int was_in_guard = ThermalPolicy_InGuard(&Policy);
	float max_temp = Policy.max_temp;

	ThermalPolicy_Init(&Policy, throttle_c, recover_c, enter_samples,
			   exit_samples);

	/* Re-tuning must neither lose the peak history nor drop an active guard */
	ThermalPolicy_MergeMax(&Policy, max_temp);
	if (was_in_guard) {
		Policy.in_guard = 1;
	}
}

void Thermal_GetThresholds(float *throttle_c, float *recover_c)
{
	if (throttle_c != 0) {
		*throttle_c = Policy.throttle_c;
	}
	if (recover_c != 0) {
		*recover_c = Policy.recover_c;
	}
}

int Thermal_RegisterClient(const ThermalClient *client)
{
	if (client == 0) {
		return XST_INVALID_PARAM;
	}

	if (ClientCount >= THERM_GUARD_MAX_CLIENTS) {
		Therm_Log("no client slot left\r\n");
		return XST_FAILURE;
	}

	Clients[ClientCount++] = *client;
	return XST_SUCCESS;
}

int Thermal_Init(void)
{
	XSysMonPsv_Config *config;
	s64 status;

	ClientCount = 0U;
	SensorErrors = 0U;
	SysMonReady = 0U;
	AbortPhase = 0;
	LastSampleMs = Therm_NowMs();
	ThermalPolicy_Init(&Policy, THERM_DEFAULT_THROTTLE_C,
			   THERM_DEFAULT_RECOVER_C,
			   THERM_DEFAULT_ENTER_SAMPLES,
			   THERM_DEFAULT_EXIT_SAMPLES);

	Board_Reset_Init();

	config = XSysMonPsv_LookupConfig();
	if (config == 0) {
		Therm_Log("no SYSMON in this hardware; temperature protection disabled\r\n");
		return XST_FAILURE;
	}

	status = XSysMonPsv_CfgInitialize(&SysMonInst, config);
	if (status != (s64)XST_SUCCESS) {
		xil_printf("[thermal] SYSMON init failed (%d); protection disabled\r\n",
			   (int)status);
		return XST_FAILURE;
	}

	SysMonReady = 1U;

	Therm_Log("monitor ready, threshold ");
	Thermal_PrintFloat(Policy.throttle_c);
	xil_printf(" C, recover < ");
	Thermal_PrintFloat(Policy.recover_c);
	xil_printf(" C, state %s, reset control %s\r\n",
		   Thermal_StateName(), Board_Reset_Source());

	(void) Thermal_Sample();
	Thermal_PrintTemp((const char *)0);

	return XST_SUCCESS;
}
