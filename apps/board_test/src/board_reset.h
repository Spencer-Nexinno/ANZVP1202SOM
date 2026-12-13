/*
 * board_reset.h - ARM driven reset request for the programmable logic.
 *
 * The block design contains a switchable reset domain:
 *
 *   axi_gpio_1 bit0 -> inverter -> proc_sys_reset_1/aux_reset_in
 *                                  proc_sys_reset_1/peripheral_reset ->
 *                                  Serdes1/Serdes2 gt_quad_base lane resets
 *
 * bit0 = 1 requests the reset (active high aux_reset_in is internally
 * inverted by util_vector_logic so that the GPIO power-on value of 0 leaves
 * the logic running). axi_gpio_1 is instantiated one bit wide in the block
 * design, so bit0 is the only implemented request line; the driver masks all
 * other bits away.
 *
 * When the hardware was built without axi_gpio_1 the driver degrades to
 * "load shedding only": the state machine keeps working, the calls are
 * reported and no reset is attempted.
 */

#ifndef BOARD_RESET_H
#define BOARD_RESET_H

#include "xil_types.h"

#define BOARD_RESET_BIT_FPGA_RESET	0x1U

void Board_Reset_Init(void);
void Board_Reset_Assert(void);
void Board_Reset_Release(void);
int Board_Reset_IsAsserted(void);
int Board_Reset_IsSupported(void);
const char *Board_Reset_Source(void);
void Board_Reset_Drive(u32 bits);
u32 Board_Reset_GetBits(void);

#endif /* BOARD_RESET_H */
