/*
 * console.h - polled PS UART0 console service used by the board test menu.
 * (see console.h for the policy notes)
 */

#include "console.h"

#include "xil_io.h"
#include "xil_types.h"
#include "xil_printf.h"
#include "xparameters.h"
#include "xuartpsv_hw.h"
#include "xiltimer.h"
#include "xtimer_config.h"

#if defined(XPAR_XUARTPSV_0_BASEADDR)
#define CONSOLE_BASE	XPAR_XUARTPSV_0_BASEADDR
#define CONSOLE_READY	1
#else
#define CONSOLE_READY	0
#endif

#if defined(COUNTS_PER_SECOND) && (COUNTS_PER_SECOND > 0)
#define TICKS_PER_MS	(COUNTS_PER_SECOND / 1000U)
#else
#define TICKS_PER_MS	0U
#endif

static void (*IdleHook)(void);

void Console_SetIdleHook(void (*hook)(void))
{
	IdleHook = hook;
}

static void Console_PollIdle(void)
{
	if (IdleHook != 0) {
		IdleHook();
	}
}

static int Console_ReadChar(void)
{
#if CONSOLE_READY
	if ((Xil_In32(CONSOLE_BASE + XUARTPSV_UARTFR_OFFSET) &
	     XUARTPSV_UARTFR_RXFE) == 0U) {
		return (int)(Xil_In32(CONSOLE_BASE + XUARTPSV_UARTDR_OFFSET) & 0xFFU);
	}
#endif
	return -1;
}

static u64 Console_Ticks(void)
{
	XTime now = 0;

	XTime_GetTime(&now);
	return (u64)now;
}

u64 Console_MsNow(void)
{
	if (TICKS_PER_MS == 0U) {
		return 0U;
	}

	return Console_Ticks() / TICKS_PER_MS;
}

int Console_GetChar(u32 timeout_ms)
{
	u64 start;
	int ch;

	start = Console_Ticks();
	for (;;) {
		ch = Console_ReadChar();
		if (ch >= 0) {
			/*
			 * CR from the terminal arrives alone; echo LF so the
			 * prompt line does not wander.
			 */
			if (ch == '\r') {
				xil_printf("\n\r");
				return '\n';
			}
			if ((ch >= ' ') && (ch < 0x7F)) {
				xil_printf("%c", (char)ch);
			}

			return ch;
		}

		Console_PollIdle();

		if ((TICKS_PER_MS != 0U) &&
		    ((Console_Ticks() - start) >=
		     ((u64)timeout_ms * TICKS_PER_MS))) {
			break;
		}
	}

	return -1;
}

void Console_Flush(void)
{
	int guard = 0;

	while ((guard++ < 256) && (Console_ReadChar() >= 0)) {
		/* discard */
	}
}

/* Accept the answer for a "(y/n)" prompt; -1 when nothing usable arrived. */
static int Console_ReadYesNo(u32 timeout_ms)
{
	int ch = Console_GetChar(timeout_ms);

	if (ch == 'y' || ch == 'Y') {
		return 1;
	}
	if (ch == 'n' || ch == 'N') {
		return 0;
	}

	return -1;
}

int Console_YesNo(const char *prompt, u32 timeout_ms, int default_yes)
{
	int answer;

	xil_printf("%s (y/n): ", prompt);
	answer = Console_ReadYesNo(timeout_ms);
	if (answer < 0) {
		xil_printf("%c (timeout)\r\n", default_yes ? 'y' : 'n');
		return default_yes;
	}

	xil_printf("\r\n");
	return answer;
}

int Console_WaitForKey(const char *prompt, u32 timeout_ms)
{
	int seen = 0;
	int ch;

	xil_printf("%s", prompt);
	for (;;) {
		ch = Console_GetChar(timeout_ms);
		if (ch < 0) {
			break;
		}
		seen++;
		if (ch == 0x1B) {	/* ESC ends the interactive phase */
			break;
		}
	}

	return seen;
}
