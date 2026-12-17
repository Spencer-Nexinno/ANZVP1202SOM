/*
 * console.h - polled PS UART0 console service used by the board test menu.
 *
 * The menu needs a timed, non blocking "wait for a key" that xil_printf and
 * the BSP stdin do not provide. The PS UART (PL011 @ 0xFF000000) is read
 * through its status/data registers only, so it never re-initialises the
 * console owned by the standalone BSP.
 *
 * While the console waits it calls an idle hook, which keeps the thermal
 * guard sampling the die (a 20 s interactive prompt must not stall it).
 */

#ifndef CONSOLE_H
#define CONSOLE_H

#include "xil_types.h"

/* Install the hook run while blocked in Console_GetChar(): pass Thermal_Task. */
void Console_SetIdleHook(void (*hook)(void));

/* One character, or -1 when nothing arrives within timeout_ms. */
int Console_GetChar(u32 timeout_ms);

/* Drain anything already pending (call before a prompt). */
void Console_Flush(void);

/*
 * Reference style yes/no prompt.  Prints "<prompt> (y/n): ", echoes the
 * answer, and on timeout echoes the default followed by " (timeout)".
 * Returns 1 for 'y', 0 for 'n'.
 */
int Console_YesNo(const char *prompt, u32 timeout_ms, int default_yes);

/*
 * "Press any key to return to the menu" style wait.  Returns the number of
 * characters seen before the timeout expired.
 */
int Console_WaitForKey(const char *prompt, u32 timeout_ms);

/* Milliseconds since reset, from the A72 global timestamp counter. */
u64 Console_MsNow(void);

#endif /* CONSOLE_H */
