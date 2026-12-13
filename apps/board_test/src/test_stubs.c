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
#include "lwip/netif.h"

#include "tests.h"

/*
 * The lwIP server used by the TCP performance example keeps its control
 * block here until test_ethernet.c is written; that module owns the GEM bring
 * up, the DHCP/static address choice and this netif.
 */
struct netif server_netif;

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

int Test_GtQspl3(void)
{
	return NotImplemented("GTY106 PRBS test (test_gt.c)");
}

int Test_GtQspl1(void)
{
	return NotImplemented("GTY200 PRBS test (test_gt.c)");
}

int Test_GtQspl2(void)
{
	return NotImplemented("GTM206 PRBS test (test_gt.c)");
}
