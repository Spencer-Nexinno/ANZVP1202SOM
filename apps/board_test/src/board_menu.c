/*
 * board_menu.c - ANZVP1202SOM board test menu framework.
 *
 * Reproduces the console behaviour of the image currently running on the
 * board: banner, "Select: " prompt, "Die temp: .. C (max .. C)" after every
 * selection, "==== NAME : PASS (x.xxx s) ====" per test and the "Run all"
 * sequence ending with "Summary: N passed, M failed" / "RESULT: PASS|FAIL".
 *
 * The thermal guard has priority over everything: while the die is above the
 * throttle threshold the PL is held in reset, so run-all and every load
 * generating test are refused until the die has cooled below the recover
 * threshold.
 */

#include "board_menu.h"

#include "console.h"
#include "tests.h"
#include "thermal_guard.h"
#include "network.h"
#include "xil_printf.h"
#include "xil_types.h"

#define MENU_WAIT_FOREVER	0xFFFFFFFFU

typedef struct {
	char key;
	const char *name;	/* printed in the ==== result line */
	const char *title;	/* menu line after "x) " */
	int (*fn)(void);
	unsigned char skip_all;	/* 1 = excluded from "Run all" */
} TestEntry;

/* Order and wording as captured on the live board. */
static const TestEntry Tests[] = {
	{ '1', "IIC",
	  "IIC       Requirements.md read-only device map", Test_I2cMap, 0U },
	{ '2', "QSPI",
	  "QSPI      scratch test at last 1 MB (confirm)", Test_Qspi, 1U },
	{ '3', "DDR",
	  "DDR       LPDDR4 memory test", Test_Ddr, 0U },
	{ '4', "Ethernet link",
	  "Ethernet  GEM0 link/DHCP check or interactive", Test_Ethernet, 0U },
	{ '5', "USB",
	  "USB       ULPI ID + host VBUS / device attach", Test_Usb, 0U },
	{ '6', "eMMC",
	  "eMMC      SD1 scratch test at last 1 MB (confirm)", Test_Emmc, 1U },
	{ '7', "SPI",
	  "SPI       PS SPI0 CS0..CS2 JEDEC/status, optional erase",
	  Test_Spi, 1U },
	{ '8', "PL_UART",
	  "PL_UART   AXI UARTLite prompt/echo", Test_PlUart, 1U },
	{ '9', "GT",
	  "GTY106   PRBS test/control (QSFP3)", Test_GtQspl3, 1U },
	{ 'a', "GT",
	  "GTY200   PRBS test/control (QSFP1)", Test_GtQspl1, 1U },
	{ 'A', "GT",
	  "GTY106   PRBS near-end PMA loopback (no loopback module)",
	  Test_GtQspl3_NearEndLpbk, 1U },
	{ 'B', "GT",
	  "GTY200   PRBS near-end PMA loopback (no loopback module)",
	  Test_GtQspl1_NearEndLpbk, 1U },
	{ 'b', "GT",
	  "GTM206   PRBS test/control (QSFP2)", Test_GtQspl2, 1U },
	{ 'c', "Si5344",
	  "Si5344   load/status", Test_Si5344, 0U },
	{ 'p', "Power telemetry",
	  "Power    PMBus telemetry (read-only)", Test_Power, 0U },
	{ 'd', "PMBus dump",
	  "PMBus dump LTM4681 U19 config registers (read-only)",
	  Test_PmbusDump, 1U },
	{ 't', "Temperature",
	  "Temp     SYSMON die temperature", Test_Temp, 0U },
};

#define TEST_COUNT	(sizeof(Tests) / sizeof(Tests[0]))

/* "Run all" order of the reference image. */
static const char RunAllOrder[] = { 't', 'p', '1', '3', '4', '5', '7', 'c' };

/* Name used by "Run all" when it differs from the single run name. */
static const char *RunAllName(char key)
{
	if (key == '7') {
		return "SPI JEDEC/status";
	}

	return 0;
}

static int ShowPmbusDump = 1;

void BoardMenu_ShowPmbusDump(int show)
{
	ShowPmbusDump = show ? 1 : 0;
}

static const TestEntry *FindEntry(char key)
{
	unsigned int i;

	for (i = 0; i < TEST_COUNT; i++) {
		if ((Tests[i].key == key) &&
		    ((Tests[i].key != 'd') || (ShowPmbusDump != 0))) {
			return &Tests[i];
		}
	}

	return 0;
}

void BoardMenu_PrintElapsed(u64 elapsed_ms)
{
	u32 whole = (u32)(elapsed_ms / 1000U);
	u32 frac = (u32)(elapsed_ms % 1000U);

	xil_printf("%u.", whole);
	if (frac < 100U) {
		xil_printf("0");
	}
	if (frac < 10U) {
		xil_printf("0");
	}
	xil_printf("%u s", frac);
}

void BoardMenu_PrintHexBytes(const unsigned char *data, unsigned int len)
{
	unsigned int i;

	for (i = 0; i < len; i++) {
		unsigned int hi = (data[i] >> 4) & 0xFU;
		unsigned int lo = data[i] & 0xFU;
		static const char hex[] = "0123456789ABCDEF";

		xil_printf("%c%c ", (char)hex[hi], (char)hex[lo]);
	}
}

void BoardMenu_PrintResult(const char *name, int status, u64 elapsed_ms)
{
	const char *text;

	switch (status) {
	case TEST_PASS:
		text = "PASS";
		break;
	case TEST_NA:
		text = "INFO";
		break;
	default:
		text = "FAIL";
		break;
	}

	xil_printf("\r\n==== %s : %s (", name, text);
	BoardMenu_PrintElapsed(elapsed_ms);
	xil_printf(") ====\r\n\r\n");
}

void BoardMenu_PrintMenu(void)
{
	unsigned int i;

	xil_printf("\r\n");
	for (i = 0; i < 53U; i++) {
		xil_printf("=");
	}
	xil_printf("\r\n          ANZVP1202SOM Board Test Menu\r\n");
	for (i = 0; i < 53U; i++) {
		xil_printf("=");
	}
	xil_printf("\r\n");

	for (i = 0; i < TEST_COUNT; i++) {
		if ((Tests[i].key == 'd') && (ShowPmbusDump == 0)) {
			continue;
		}
		xil_printf(" %c) %s\r\n", Tests[i].key, Tests[i].title);
	}

	xil_printf(" r) Run all  non-destructive tests\r\n");
	for (i = 0; i < 53U; i++) {
		xil_printf("=");
	}
	xil_printf("\r\nSelect: ");
}

int BoardMenu_RunNamed(const char *name, int (*fn)(void))
{
	u64 start;
	u64 end;
	int status;

	start = Console_MsNow();
	status = fn();
	end = Console_MsNow();
	BoardMenu_PrintResult(name, status, end - start);

	return status;
}

/*
 * Guard gate.  Reading the die temperature is always allowed: it is the only
 * thing the operator needs while the fabric is held in reset.
 */
static int GuardRefused(char key)
{
	if (Thermal_InGuard() == 0) {
		return 0;
	}
	if ((key == 't') || (key == 'p')) {
		return 0;
	}

	xil_printf("\r\n[guard] PL held in reset, test refused\r\n");
	Thermal_PrintTemp(0);

	return 1;
}

static void RunAll(void)
{
	unsigned int i;
	unsigned int passed = 0U;
	unsigned int failed = 0U;
	const char *result;

	for (i = 0; i < (sizeof(RunAllOrder) / sizeof(RunAllOrder[0])); i++) {
		const TestEntry *entry = FindEntry(RunAllOrder[i]);
		const char *name;
		int status;

		if (entry == 0) {
			continue;
		}
		if (Thermal_Checkpoint("run all") != 0) {
			xil_printf("\r\n[guard] run all stopped, die over temperature\r\n");
			break;
		}

		name = RunAllName(entry->key);
		if (name == 0) {
			name = entry->name;
		}

		status = BoardMenu_RunNamed(name, entry->fn);
		if (status == TEST_PASS) {
			passed++;
		} else if (status == TEST_FAIL) {
			failed++;
		}
	}

	xil_printf("\r\nSummary: %u passed, %u failed\r\n", passed, failed);
	result = (failed == 0U) ? "PASS" : "FAIL";
	xil_printf("RESULT: %s\r\n", result);
}

/*
 * Combined idle hook: keep the thermal guard sampling on its schedule and
 * pump the lwIP stack so the TCP performance server stays responsive while
 * the menu blocks on console input.
 */
static void BoardMenu_Idle(void)
{
	Thermal_Task();
	Network_Poll();
}

void BoardMenu_Run(void)
{
	Console_SetIdleHook(BoardMenu_Idle);

	for (;;) {
		int ch;
		const TestEntry *entry;

		Thermal_Task();
		BoardMenu_PrintMenu();

		ch = Console_GetChar(MENU_WAIT_FOREVER);
		if (ch < 0) {
			continue;
		}

		Thermal_PrintTemp(0);

		if ((ch == 'r') || (ch == 'R')) {
			if (Thermal_InGuard() != 0) {
				xil_printf("Run all refused: thermal guard active\r\n");
			} else {
				RunAll();
			}
			continue;
		}

		entry = FindEntry((char)ch);
		if (entry == 0) {
			xil_printf("\r\n");
			continue;
		}

		if (GuardRefused(entry->key) != 0) {
			continue;
		}

		BoardMenu_RunNamed(entry->name, entry->fn);
	}
}
