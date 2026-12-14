/*
 * i2c_util.h - shared PS I2C0 (XIicPs) primitives for the board tests.
 *
 * Single owner of the PS I2C0 controller (XPAR_XIICPS_0, PMC_MIO46/47 per
 * Requirments.md FR-02.1). Every I2C test module (device map walk, Si5344,
 * PMBus power telemetry) goes through these calls so the bus-busy budgets,
 * the controller recovery and the retry policy exist exactly once.
 *
 * All transactions are polled, read/write only where the caller asks, and
 * bounded: no call here can hang, a stuck slave comes back as XST_FAILURE /
 * XST_TIMEOUT after a controlled abort + re-init of the controller.
 */

#ifndef I2C_UTIL_H
#define I2C_UTIL_H

#include "xil_types.h"

/* SOM TCA9546APWR (Requirments.md TC-01 map) and carrier/QSFP mux. */
#define I2C_ADDR_MUX_SOM	0x70U
#define I2C_ADDR_MUX_QSFP	0x76U

/* Bring the controller up (idempotent). Called by every transaction; safe
 * to ignore from callers that just use I2c_Write()/I2c_Read(). */
int I2c_Init(void);

/* Raw polled transfers with bounded bus waits and one recover-and-retry
 * attempt. len must be 1..8 bytes. */
int I2c_Write(u16 addr, const u8 *data, s32 len);
int I2c_Read(u16 addr, u8 *data, s32 len, int repeated_start);
/* Presence probe: the device must answer a 1-byte receive. */
int I2c_Probe(u16 addr);

/* Serial-EEPROM / PMBus style register access: the register pointer and the
 * data go out in ONE message with a repeated start, which is what the LTM46xx
 * PMBus controllers, the TPM, the EEPROMs and the Si5344 expect. */
int I2c_ReadReg(u16 addr, u8 reg, u8 *value);
int I2c_ReadReg16(u16 addr, u8 reg, u16 *value);
/* Wide register pointer (16-bit big-endian) for devices that really do use
 * it.  The Si5344 does NOT: it uses 8-bit offsets plus a page register at
 * 0x01, so its reads go through I2c_ReadReg(). */
int I2c_ReadPtr16(u16 addr, u16 reg, u8 *value);

/* Select mux channel ch (control byte 1 << ch) and verify the readback. */
int I2c_MuxSelect(u16 mux, unsigned int ch);
/* Disconnect all channels of a mux (control byte 0x00). */
int I2c_MuxDisable(u16 mux);

/* Console helpers: uppercase hex without xil_printf's dropped zeros. */
void I2c_PrintHex8(u8 value);
void I2c_PrintHex16(u16 value);

#endif /* I2C_UTIL_H */
