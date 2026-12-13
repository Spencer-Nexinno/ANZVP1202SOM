/*
 * board_menu.h - ANZVP1202SOM board test menu framework.
 *
 * Owns the console contract of the reference image: the banner, the "Select: "
 * prompt, the "Die temp: .. C (max .. C)" line printed after every selection,
 * the "==== NAME : PASS (x.xxx s) ====" result line and the "Run all"
 * sequence with its summary.  Test modules (tests.h) only print their own
 * detail lines and return TEST_PASS/TEST_FAIL/TEST_NA.
 */

#ifndef BOARD_MENU_H
#define BOARD_MENU_H

#include "xil_types.h"

/* Banner/report helpers also used by interactive tests. */
void BoardMenu_PrintMenu(void);
void BoardMenu_PrintResult(const char *name, int status, u64 elapsed_ms);

/* "nnn nnn" style helpers, xil_printf has no %03u/byte support. */
void BoardMenu_PrintElapsed(u64 elapsed_ms);
void BoardMenu_PrintHexBytes(const unsigned char *data, unsigned int len);

/*
 * The "d) PMBus dump" line only exists on the reference image once the
 * LTM4681 U19 rail has been seen on I2C; the power module reports it here.
 */
void BoardMenu_ShowPmbusDump(int show);

/* Runs one test with the reference reporting wrapper. Returns its status. */
int BoardMenu_RunNamed(const char *name, int (*fn)(void));

/* The menu loop itself; called once from main(), never returns. */
void BoardMenu_Run(void);

#endif /* BOARD_MENU_H */
