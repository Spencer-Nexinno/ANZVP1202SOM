/*
 * test_stubs.c - TEMPORARY placeholders for the test modules that are not
 * written yet.
 *
 * Each stub touches no hardware, prints an explicit NOT IMPLEMENTED line and
 * returns TEST_NA (printed as "INFO" by the reporter).  Nothing here may ever
 * report PASS: an unimplemented test must be visibly unimplemented.
 *
 * Delete one stub at a time as the real module lands and is added to
 * USER_COMPILE_SOURCES in UserConfig.cmake.
 */

#include "xil_printf.h"

#include "tests.h"

/*
 * The lwIP netif (server_netif) and the TCP performance server are owned by
 * network.c, which brings the stack up at boot and pumps it from the menu
 * idle hook.  Nothing here may own the netif.
 */

static int NotImplemented(const char *what)
{
	xil_printf("  NOT IMPLEMENTED: %s\r\n", what);

	return TEST_NA;
}

int Test_Usb(void)
{
	return NotImplemented("USB ULPI/host test (test_usb.c)");
}

int Test_Emmc(void)
{
	return NotImplemented("eMMC SD1 scratch test (test_emmc.c)");
}

/*
 * The three GT PRBS tests (Test_GtQspl1/2/3) now live in test_gt.c; only USB
 * and eMMC remain as stubs here.
 */

