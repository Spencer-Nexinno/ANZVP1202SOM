/*
 * i2c_util.c - shared PS I2C0 (XIicPs) primitives. See i2c_util.h.
 *
 * The bus-busy budgets and the abort/reset/re-init recovery sequence in
 * here are what keep the I2C tests from wedging the console when a slave
 * clock-stretches forever (observed on bring-up with the TPM lane). The BSP
 * polled-read loop is additionally bounded in xiicps_xfer.c (bring-up
 * patch), so every failure mode ends in an error return, never a hang.
 */

#include "xil_printf.h"
#include "xil_types.h"
#include "xparameters.h"
#include "xiicps.h"
#include "xstatus.h"

#include "i2c_util.h"

#define IIC_SCLK_RATE		100000U
#define IIC_BUS_FREE_SPINS	1000000U

static XIicPs IicInstance;
static int IicReady;

int I2c_Init(void)
{
	XIicPs_Config *config;
	int status;

	if (IicReady != 0) {
		return XST_SUCCESS;
	}

	/* Pass the raw value: the SDT prototype takes the base address as an
	 * UINTPTR, the legacy prototype takes a small device id. */
#if defined(SDT) && defined(XPAR_XIICPS_0_BASEADDR)
	config = XIicPs_LookupConfig(XPAR_XIICPS_0_BASEADDR);
#elif defined(XPAR_XIICPS_0_DEVICE_ID)
	config = XIicPs_LookupConfig(XPAR_XIICPS_0_DEVICE_ID);
#else
	/* No XIicPs device in this BSP snapshot: every line reports FAIL.
	 * Keep a distinct branch so the module still builds for BSPs that
	 * name the instance differently. */
	config = NULL;
#endif
	if (config == NULL) {
		return XST_FAILURE;
	}

	status = XIicPs_CfgInitialize(&IicInstance, config, config->BaseAddress);
	if (status != XST_SUCCESS) {
		return status;
	}

	status = XIicPs_SetSClk(&IicInstance, IIC_SCLK_RATE);
	if (status != XST_SUCCESS) {
		return status;
	}

	IicReady = 1;
	return XST_SUCCESS;
}

/*
 * Bounded "controller no longer busy" wait. Used before every transaction
 * (a slave holding SDA/SCL low must never be able to wedge a test) and
 * after it.
 */
static int I2c_WaitBusFree(void)
{
	u32 spins = 0U;

	while (XIicPs_BusIsBusy(&IicInstance) != 0) {
		if (++spins >= IIC_BUS_FREE_SPINS) {
			return XST_FAILURE;
		}
	}
	return XST_SUCCESS;
}

/*
 * Bring the controller back to a known-good state after a failed or timed-out
 * transaction (slave clock-stretching, half-finished transfer, RX timeout in
 * the BSP polled-read loop): abort, reset, and re-initialise from scratch so
 * the next transaction starts clean.
 */
static void I2c_BusRecover(void)
{
	XIicPs_Abort(&IicInstance);
	XIicPs_Reset(&IicInstance);
	IicReady = 0;
	(void)I2c_Init();
}

int I2c_Write(u16 addr, const u8 *data, s32 len)
{
	u8 buf[8];
	s32 i;
	int attempt;

	if (I2c_Init() != XST_SUCCESS) {
		return XST_FAILURE;
	}
	if (len < 1 || len > (s32)sizeof(buf)) {
		return XST_INVALID_PARAM;
	}
	for (i = 0; i < len; i++) {
		buf[i] = data[i];
	}

	for (attempt = 0; attempt < 2; attempt++) {
		if (I2c_WaitBusFree() != XST_SUCCESS) {
			I2c_BusRecover();
			continue;
		}
		if (XIicPs_MasterSendPolled(&IicInstance, buf, len, addr) == XST_SUCCESS &&
		    I2c_WaitBusFree() == XST_SUCCESS) {
			return XST_SUCCESS;
		}
		I2c_BusRecover();
	}
	return XST_FAILURE;
}

int I2c_Read(u16 addr, u8 *data, s32 len, int repeated_start)
{
	u8 buf[8];
	s32 i;
	int attempt;
	int status;

	if (I2c_Init() != XST_SUCCESS) {
		return XST_FAILURE;
	}
	if (len < 1 || len > (s32)sizeof(buf)) {
		return XST_INVALID_PARAM;
	}

	/* A repeated start must be opened by the transfer that *precedes* this
	 * one (see I2c_WriteReadPolled), so a standalone receive can only ever
	 * be a fresh START..STOP message here. */
	(void)repeated_start;

	for (attempt = 0; attempt < 2; attempt++) {
		if (I2c_WaitBusFree() != XST_SUCCESS) {
			I2c_BusRecover();
			continue;
		}
		IicInstance.IsRepeatedStart = 0;
		status = XIicPs_MasterRecvPolled(&IicInstance, buf, len, addr);
		if (status != XST_SUCCESS) {
			I2c_BusRecover();
			continue;
		}
		if (I2c_WaitBusFree() == XST_SUCCESS) {
			for (i = 0; i < len; i++) {
				data[i] = buf[i];
			}
			return XST_SUCCESS;
		}
		I2c_BusRecover();
	}
	return XST_FAILURE;
}

/*
 * One message: write the register pointer, then read back, with a real
 * repeated start. PMBus devices (LTM46xx), the TPM and the Si5344 all need
 * the pointer and the data in the same message.
 *
 * XIicPs latches CR.HOLD when a transfer starts with IsRepeatedStart set and
 * only clears it when a transfer *ends* while the flag is clear, so the flag
 * has to be dropped between the send and the receive. Leaving it set keeps the
 * controller holding the bus: no STOP ever goes out, BusIsBusy() never clears,
 * and every later transaction on PS I2C0 fails.
 */
static int I2c_WriteReadPolled(u16 addr, const u8 *wr, s32 wr_len,
			       u8 *rd, s32 rd_len)
{
	u8 wbuf[4];
	u8 rbuf[8];
	s32 i;
	int attempt;
	int status;

	if (I2c_Init() != XST_SUCCESS) {
		return XST_FAILURE;
	}
	if (wr_len < 1 || wr_len > (s32)sizeof(wbuf) ||
	    rd_len < 1 || rd_len > (s32)sizeof(rbuf)) {
		return XST_INVALID_PARAM;
	}
	for (i = 0; i < wr_len; i++) {
		wbuf[i] = wr[i];
	}

	for (attempt = 0; attempt < 2; attempt++) {
		if (I2c_WaitBusFree() != XST_SUCCESS) {
			I2c_BusRecover();
			continue;
		}
		IicInstance.IsRepeatedStart = 1;
		status = XIicPs_MasterSendPolled(&IicInstance, wbuf, wr_len, addr);
		if (status == XST_SUCCESS) {
			/* Before the receive: lets the driver send the STOP. */
			IicInstance.IsRepeatedStart = 0;
			status = XIicPs_MasterRecvPolled(&IicInstance, rbuf,
							 rd_len, addr);
		}
		IicInstance.IsRepeatedStart = 0;
		if (status != XST_SUCCESS) {
			I2c_BusRecover();
			continue;
		}
		if (I2c_WaitBusFree() == XST_SUCCESS) {
			for (i = 0; i < rd_len; i++) {
				rd[i] = rbuf[i];
			}
			return XST_SUCCESS;
		}
		/* "Success" with the bus still held: force a clean controller. */
		I2c_BusRecover();
	}
	return XST_FAILURE;
}

int I2c_Probe(u16 addr)
{
	u8 byte = 0U;

	return I2c_Read(addr, &byte, 1, 0);
}

int I2c_ReadReg(u16 addr, u8 reg, u8 *value)
{
	return I2c_WriteReadPolled(addr, &reg, 1, value, 1);
}

int I2c_ReadReg16(u16 addr, u8 reg, u16 *value)
{
	u8 raw[2];
	int status;

	status = I2c_WriteReadPolled(addr, &reg, 1, raw, 2);
	if (status != XST_SUCCESS) {
		return status;
	}
	/* PMBus block reads put the low byte on the wire first ( Linear11 /
	 * Linear16 words), verified on this board: STATUS_WORD of the LTM4673
	 * comes back 0x02,0x00 for the STATUS_BYTE value 0x02, and READ_VIN of
	 * both LTM4681s decodes to the real 12 V carrier rail only when the
	 * first byte is the mantissa's low half (0x0CD3 -> 12.19 V). */
	*value = (u16)(((u16)raw[1] << 8) | raw[0]);
	return XST_SUCCESS;
}

int I2c_ReadPtr16(u16 addr, u16 reg, u8 *value)
{
	u8 ptr[2];
	u8 buf;
	int attempt;
	int status;

	/* 16-bit devices only: register address big-endian on the wire.
	 * Do not use this for the Si5344 (8-bit offset + page register). */
	ptr[0] = (u8)((reg >> 8) & 0xFFU);
	ptr[1] = (u8)(reg & 0xFFU);

	if (I2c_Init() != XST_SUCCESS) {
		return XST_FAILURE;
	}

	/*
	 * Unlike a PMBus command read, the Si5344 keeps no "last command"
	 * latch: the 16-bit pointer and the data byte must be ONE message
	 * with a repeated start between them. Releasing CR.HOLD here (as
	 * I2c_WriteReadPolled does) emits a STOP, the pointer is lost and the
	 * part NACKs the read.
	 */
	for (attempt = 0; attempt < 2; attempt++) {
		if (I2c_WaitBusFree() != XST_SUCCESS) {
			I2c_BusRecover();
			continue;
		}
		IicInstance.IsRepeatedStart = 1;
		status = XIicPs_MasterSendPolled(&IicInstance, ptr, 2, addr);
		if (status == XST_SUCCESS) {
			status = XIicPs_MasterRecvPolled(&IicInstance, &buf, 1, addr);
		}
		IicInstance.IsRepeatedStart = 0;
		if (status != XST_SUCCESS) {
			I2c_BusRecover();
			continue;
		}
		if (I2c_WaitBusFree() == XST_SUCCESS) {
			*value = buf;
			return XST_SUCCESS;
		}
		I2c_BusRecover();
	}
	return XST_FAILURE;
}

int I2c_MuxSelect(u16 mux, unsigned int ch)
{
	u8 ctrl = (u8)(1U << ch);
	u8 readback = 0U;
	int status;

	status = I2c_Write(mux, &ctrl, 1);
	if (status != XST_SUCCESS) {
		return status;
	}
	status = I2c_Read(mux, &readback, 1, 0);
	if (status != XST_SUCCESS) {
		return status;
	}
	return (readback == ctrl) ? XST_SUCCESS : XST_FAILURE;
}

int I2c_MuxDisable(u16 mux)
{
	u8 ctrl = 0x00U;

	return I2c_Write(mux, &ctrl, 1);
}

void I2c_PrintHex8(u8 value)
{
	static const char hex[] = "0123456789ABCDEF";

	xil_printf("0x%c%c", hex[(value >> 4) & 0x0FU], hex[value & 0x0FU]);
}

void I2c_PrintHex16(u16 value)
{
	static const char hex[] = "0123456789ABCDEF";

	xil_printf("0x%c%c%c%c",
		   hex[(value >> 12) & 0x0FU], hex[(value >> 8) & 0x0FU],
		   hex[(value >> 4) & 0x0FU], hex[value & 0x0FU]);
}

#if defined(BUILD_APP_SYSTEM) && defined(BOARD_TEST_DIRECT_ETHERNET)
/* Defined here so the optional direct Ethernet test does not depend on the
 * reference interrupt-based helpers in i2c_access.c. It is a self-contained
 * peer of the reference routine, which is why the duplicate name is acceptable. */
int IicPs_MasterRecvPolled(XIicPs *InstancePtr, u8 *SlaveRcvPtr,
			   s32 NumBytes, u16 SlaveAddress)
{
	int Status;
	u32 Timeout;
	u8 RecvByte;

	Status = XIicPs_MasterRecvPolled(InstancePtr, SlaveRcvPtr, NumBytes,
					 SlaveAddress);
	if (Status != XST_SUCCESS) {
		return Status;
	}

	/* Wait for the transfer to finish. */
	for (Timeout = 0U; Timeout < I2C_POLL_TIMEOUT; Timeout++) {
		if (XIicPs_BusIsBusy(InstancePtr) == 0) {
			break;
		}
	}
	if (Timeout >= I2C_POLL_TIMEOUT) {
		return XST_TIMED_OUT;
	}
	(void)RecvByte;
	return XST_SUCCESS;
}
#endif

#if defined(BUILD_APP_SYSTEM) && defined(BOARD_TEST_THERMAL_GUARD)
/* Same helper shared with the SYSMON temperature test. */
int Thermal_IsHot(const char *stage)
{
	s32 temp;

	/* Read on every call so a hot die is caught mid-test, too. */
	temp = Thermal_ReadCelsius();
	if (temp >= BOARD_THERMAL_TRIP_MC) {
		Thermal_Shutdown(stage);
		return 1;
	}
	return 0;
}
#endif
