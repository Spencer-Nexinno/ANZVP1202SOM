/*
 * Copyright (C) 2018 - 2022 Xilinx, Inc.
 * Copyright (C) 2022 - 2026 Advanced Micro Devices, Inc.
 * All rights reserved.
 *
 * Redistribution and use in source and binary forms, with or without modification,
 * are permitted provided that the following conditions are met:
 *
 * 1. Redistributions of source code must retain the above copyright notice,
 *    this list of conditions and the following disclaimer.
 * 2. Redistributions in binary form must reproduce the above copyright notice,
 *    this list of conditions and the following disclaimer in the documentation
 *    and/or other materials provided with the distribution.
 * 3. The name of the author may not be used to endorse or promote products
 *    derived from this software without specific prior written permission.
 *
 * THIS SOFTWARE IS PROVIDED BY THE AUTHOR ``AS IS'' AND ANY EXPRESS OR IMPLIED
 * WARRANTIES, INCLUDING, BUT NOT LIMITED TO, THE IMPLIED WARRANTIES OF
 * MERCHANTABILITY AND FITNESS FOR A PARTICULAR PURPOSE ARE DISCLAIMED. IN NO EVENT
 * SHALL THE AUTHOR BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL,
 * EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT
 * OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS
 * INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN
 * CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING
 * IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY
 * OF SUCH DAMAGE.
 *
 */

/*
 * ANZVP1202SOM board self-test.
 *
 * Boot does as little as possible: drivers up, thermal guard armed, menu
 * printed.  Every peripheral is only touched by the menu item that tests it,
 * which matches the image shipped on this board and keeps idle PL power low.
 */

#include <stdio.h>
#include "xparameters.h"
#include "xil_printf.h"
#include "xil_types.h"
#include "xstatus.h"
#include "platform.h"
#include "board_menu.h"
#include "thermal_guard.h"
#include "network.h"

void tcp_perf_pause_session(void);

/*
 * ThelwIP performance session is the only fabric load the application starts
 * on its own, so it is closed before the PL is reset; a new connection is
 * accepted once the die has cooled down and the PL reset has been released.
 */
static void thermal_pause_ethernet(void *ctx)
{
	(void)ctx;
	tcp_perf_pause_session();
}

int main(void)
{
	init_platform();

	/*
	 * Temperature protection is armed before anything loads the fabric so
	 * that a hot die holds the PL in reset from the first moment on.
	 */
	if (Thermal_Init() != XST_SUCCESS) {
		xil_printf("WARNING: thermal guard unavailable, continuing unprotected\r\n");
	} else {
		static const ThermalClient eth_client = {
			"tcp perf session", thermal_pause_ethernet,
			(ThermalHook)0, (void *)0
		};

		(void) Thermal_RegisterClient(&eth_client);
	}

	/*
	 * Start the lwIP stack and the TCP performance server now that the timer
	 * interrupt is running.  The Ethernet menu item still covers the
	 * MDIO/PHY link check; this bring-up makes the ping/iperf path live.
	 */
	if (Network_Init() != 0) {
		xil_printf("WARNING: network stack failed to start\r\n");
	}

	xil_printf("\r\nANZVP1202SOM Board Test Menu\r\n (built %s %s)\r\n",
		   __DATE__, __TIME__);

	BoardMenu_Run();	/* never returns */

	cleanup_platform();

	return 0;
}
