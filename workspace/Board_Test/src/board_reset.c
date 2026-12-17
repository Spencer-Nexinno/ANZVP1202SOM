/*
 * board_reset.c - ARM driven reset request for the programmable logic.
 *
 * Direct AXI GPIO register access is used on purpose: the control register
 * lives in the always-on reset domain (it must stay writable while the rest
 * of the fabric is held in reset) and only two registers are needed, so there
 * is no reason to depend on driver instance tables that change whenever the
 * hardware platform is refreshed.
 */

#include <stdio.h>

#include "xil_io.h"
#include "xil_printf.h"
#include "xparameters.h"
#include "sleep.h"
#include "board_reset.h"

/* AXI GPIO channel 1 registers (see xgpio_l.h) */
#define BOARD_RESET_DATA_OFFSET		0x00U
#define BOARD_RESET_TRI_OFFSET		0x04U

/* Time the fabric needs to settle after the reset request is dropped */
#define BOARD_RESET_SETTLE_US		2000U

#ifdef XPAR_AXI_GPIO_1_BASEADDR
#define BOARD_RESET_HAS_GPIO		1
#define BOARD_RESET_BASE		((u32)XPAR_AXI_GPIO_1_BASEADDR)
#else
#define BOARD_RESET_HAS_GPIO		0
#define BOARD_RESET_BASE		0U
#endif

static u32 ResetBits;
static int Asserted;
static const char *Source = "no reset block (load shedding only)";

void Board_Reset_Init(void)
{
	Asserted = 0;
	ResetBits = 0U;

#if BOARD_RESET_HAS_GPIO
	{
		static char source[40];

		/* All bits are outputs; request line low means "logic running" */
		Xil_Out32(BOARD_RESET_BASE + BOARD_RESET_TRI_OFFSET, 0U);
		Xil_Out32(BOARD_RESET_BASE + BOARD_RESET_DATA_OFFSET, 0U);

		snprintf(source, sizeof(source), "axi_gpio_1@0x%08x bit0",
			 BOARD_RESET_BASE);
		Source = source;
	}
#endif
}

void Board_Reset_Drive(u32 bits)
{
#if BOARD_RESET_HAS_GPIO
	Xil_Out32(BOARD_RESET_BASE + BOARD_RESET_DATA_OFFSET, bits);
#endif
	ResetBits = bits;
	Asserted = ((bits & BOARD_RESET_BIT_FPGA_RESET) != 0U) ? 1 : 0;
}

u32 Board_Reset_GetBits(void)
{
	return ResetBits;
}

void Board_Reset_Assert(void)
{
	if (Asserted) {
		return;
	}

	Board_Reset_Drive(ResetBits | BOARD_RESET_BIT_FPGA_RESET);
	xil_printf("[reset] FPGA logic reset asserted (%s)\r\n", Source);
}

void Board_Reset_Release(void)
{
	if (!Asserted) {
		return;
	}

	Board_Reset_Drive(ResetBits & ~BOARD_RESET_BIT_FPGA_RESET);
	usleep(BOARD_RESET_SETTLE_US);
	xil_printf("[reset] FPGA logic reset released (%s)\r\n", Source);
}

int Board_Reset_IsAsserted(void)
{
	return Asserted;
}

int Board_Reset_IsSupported(void)
{
#if BOARD_RESET_HAS_GPIO
	return 1;
#else
	return 0;
#endif
}

const char *Board_Reset_Source(void)
{
	return Source;
}
