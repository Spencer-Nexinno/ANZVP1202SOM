/*
 * test_pluart.c - PL UART (AXI UARTLite) verification.
 *
 * Drives axi_uartlite_0 (XPAR_AXI_UARTLITE_0_BASEADDR) in polled mode:
 *   1. the control/status registers must respond over AXI (an all-ones
 *      read means the fabric is not answering: FAIL, not a hang);
 *   2. a short ASCII line is pushed through the transmit FIFO with every
 *      FIFO-full wait bounded, and PASS additionally requires the FIFO to
 *      drain (the shifter really clocks);
 *   3. the receive side is sampled for a bounded window and any bytes are
 *      echoed and counted; external loopback is an operator option, so an
 *      idle RX is reported as INFO rather than a failure.
 */

#include "xil_printf.h"
#include "xil_types.h"
#include "xstatus.h"

#include "xuartlite.h"
#include "xuartlite_l.h"

#include "sleep.h"

#include "i2c_util.h"
#include "thermal_guard.h"
#include "tests.h"

#define PLUART_BASE	((UINTPTR)XPAR_AXI_UARTLITE_0_BASEADDR)

/* Bounded waits so a wedged fabric can never hang the menu. */
#define PLUART_POLL_BUDGET	2000000U
#define PLUART_RX_WINDOW_MS	1000U
#define PLUART_RX_MAX_BYTES	64U

static XUartLite PlUart;
static u8 PlUartReady;

static int PlUartInit(void)
{
	XUartLite_Config *cfg;

	if (PlUartReady != 0U) {
		return XST_SUCCESS;
	}

	cfg = XUartLite_LookupConfig(PLUART_BASE);
	if (cfg == NULL) {
		xil_printf("      UARTLite config lookup: FAIL\r\n");
		return XST_FAILURE;
	}

	if (XUartLite_CfgInitialize(&PlUart, cfg, cfg->RegBaseAddr)
		    != XST_SUCCESS) {
		xil_printf("      UARTLite init: FAIL\r\n");
		return XST_FAILURE;
	}

	PlUartReady = 1U;
	return XST_SUCCESS;
}

static const char TestLine[] = "ANZVP1202SOM PL_UART0 test\r\n";

int Test_PlUart(void)
{
	u32 status;
	u32 i;
	u32 budget;
	unsigned int txed;
	unsigned int rxed = 0U;
	u8 rxbuf[PLUART_RX_MAX_BYTES];
	int fail = 0;

	xil_printf("--- PL_UART test (AXI UARTLite polled, TX verified) ---\r\n");

	if (Thermal_Checkpoint("pluart") != 0) {
		xil_printf("      ABORT (thermal)\r\n");
		return TEST_FAIL;
	}

	if (PlUartInit() != XST_SUCCESS) {
		return TEST_FAIL;
	}

	/* 1) AXI register access must be live. */
	status = XUartLite_GetStatusReg(PLUART_BASE);
	if (status == 0xFFFFFFFFU) {
		xil_printf("      status register: FAIL (AXI access error,"
			   " fabric not answering)\r\n");
		return TEST_FAIL;
	}
	xil_printf("      status register: ");
	I2c_PrintHex16((u16)status);
	xil_printf("\r\n");

	if ((status & XUL_SR_PARITY_ERROR) != 0U ||
	    (status & XUL_SR_FRAMING_ERROR) != 0U) {
		xil_printf("      framing/parity error flagged: INFO"
			   " (RX pins floating?)\r\n");
	}

	/* 2) Push the line with every FIFO wait bounded, then demand drain. */
	for (i = 0U; TestLine[i] != '\0'; i++) {
		budget = PLUART_POLL_BUDGET;
		while (XUartLite_IsTransmitFull(PLUART_BASE) != 0U) {
			if (budget == 0U) {
				xil_printf("      TX: FAIL (FIFO never"
					   "\r\n");
				return TEST_FAIL;
			}
			budget--;
		}
		XUartLite_SendByte(PLUART_BASE, (u8)TestLine[i]);
	}
	txed = i;

	budget = PLUART_POLL_BUDGET;
	while ((XUartLite_GetStatusReg(PLUART_BASE)
			& XUL_SR_TX_FIFO_EMPTY) == 0U) {
		if (budget == 0U) {
			xil_printf("      TX: FAIL (FIFO did not drain,"
				   " shifter stuck)\r\n");
			return TEST_FAIL;
		}
		budget--;
	}
	xil_printf("      TX: PASS (%u bytes shifted out)\r\n", txed);

	/* 3) Sample RX for a fixed window; loopback is optional hardware. */
	for (i = 0U; i < PLUART_RX_WINDOW_MS; i++) {
		if (!XUartLite_IsReceiveEmpty(PLUART_BASE)) {
			if (rxed < PLUART_RX_MAX_BYTES) {
				rxbuf[rxed] = (u8)XUartLite_ReadReg(
					PLUART_BASE, XUL_RX_FIFO_OFFSET);
				rxed++;
				continue;	/* drain fast */
			}
		}
		usleep(1000U);
		if ((i & 0xFFU) == 0xFFU &&
		    Thermal_Checkpoint("pluart rx") != 0) {
			xil_printf("      ABORT (thermal)\r\n");
			return TEST_FAIL;
		}
	}

	if (rxed > 0U) {
		xil_printf("      RX: PASS (%u bytes received", rxed);
		xil_printf(")\r\n");
		xil_printf("      RX first bytes: ");
		for (i = 0U; i < rxed && i < 8U; i++) {
			I2c_PrintHex8(rxbuf[i]);
			xil_printf(" ");
		}
		xil_printf("\r\n");
	} else {
		xil_printf("      RX: INFO (no bytes;"
			   " loopback not fitted)\r\n");
	}

	if (fail != 0) {
		return TEST_FAIL;
	}
	return TEST_PASS;
}
