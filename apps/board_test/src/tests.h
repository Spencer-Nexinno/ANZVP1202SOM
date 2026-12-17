/*
 * tests.h - contract for the ANZVP1202SOM board self-test modules.
 *
 * Every module implements one entry point returning
 *   0  TEST_PASS  the hardware was read/programmed and verified
 *   1  TEST_FAIL  the hardware did not behave as required
 *   2  TEST_NA    the feature is not present/not verifiable on this build
 *
 * Rules that keep the console identical to the reference image:
 *   - print "--- <label> ---" as the first line of a test
 *   - print only measured values (read with Xil_In32 / a driver call). Never
 *     invent a value, and never return TEST_PASS without a verification read.
 *   - when a device does not answer, say so with the actual status and return
 *     TEST_FAIL
 *   - tests must not reset the board, must not touch QSPI outside the scratch
 *     area, and must return to the menu (no while(1))
 *   - long loops must call Thermal_Checkpoint("phase") and abort when it
 *     returns non zero, so an over-temperature event stops the load
 *   - interactive tests use the Console_* helpers with a timeout so the menu
 *     is never blocked forever
 */

#ifndef TESTS_H
#define TESTS_H

#define TEST_PASS	0
#define TEST_FAIL	1
#define TEST_NA		2

/* 1) IIC - Requirements.md read-only device map */
int Test_I2cMap(void);

/* 2) QSPI - scratch test at the last 1 MB (destructive, confirm) */
int Test_Qspi(void);

/* 3) DDR - LPDDR4 memory test */
int Test_Ddr(void);

/* 4) Ethernet - GEM0 link/DHCP check or interactive */
int Test_Ethernet(void);

/* 5) USB - ULPI ID + host VBUS / device attach */
int Test_Usb(void);

/* 6) eMMC - SD1 scratch test at the last 1 MB (destructive, confirm) */
int Test_Emmc(void);

/* 7) SPI - PS SPI0 CS0..CS2 JEDEC/status, optional erase */
int Test_Spi(void);

/* 8) PL_UART - AXI UARTLite prompt/echo */
int Test_PlUart(void);

/* 9) GTY106 - PRBS test/control (QSFP3) */
int Test_GtQspl3(void);
int Test_GtQspl3_NearEndLpbk(void);

/* a) GTY200 - PRBS test/control (QSFP1) */
int Test_GtQspl1(void);
int Test_GtQspl1_NearEndLpbk(void);

/* b) GTM206 - PRBS test/control (QSFP2) */
int Test_GtQspl2(void);

/* c) Si5344 - load/status */
int Test_Si5344(void);

/* p) Power - PMBus telemetry (read-only) */
int Test_Power(void);

/* d) PMBus dump - LTM4681 U19 config registers (read-only) */
int Test_PmbusDump(void);

/* t) Temp - SYSMON die temperature */
int Test_Temp(void);

#endif /* TESTS_H */
