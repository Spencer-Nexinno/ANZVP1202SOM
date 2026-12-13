/*
 * test_i2c.c - "1) IIC" menu entry: read-only walk of the PS/PMC I2C0 device
 * map (Requirments.md TC-01, "Requirements.md read-only device map").
 *
 * Walks the SOM TCA9546 mux at 0x70 (channels 0..2) and the carrier TCA9546
 * mux at 0x76 with polled XIicPs traffic only and probes every device behind
 * them: the LPDDR4 clock generators at 0x60, the TPM at 0x2E, the LTM4673 at
 * 0x5C and LTM4681s at 0x41/0x4F (incl. two 16-bit PMBus reads each), the
 * Si5344 at 0x68, the carrier EEPROM at 0x54 and the three QSFP EEPROMs at
 * 0x50. Nothing on the bus is programmed or reset.
 */

#include "xil_printf.h"
#include "xil_types.h"
#include "xstatus.h"

#include "i2c_util.h"
#include "thermal_guard.h"
#include "tests.h"

#define I2C_ADDR_CLKGEN		0x60U	/* LPDDR4 clock generator	*/
#define I2C_ADDR_TPM		0x2EU	/* ST33KTPM2I3WBZB1		*/
#define I2C_ADDR_LTM4673	0x5CU	/* LTM4673Y			*/
#define I2C_ADDR_LTM0X41	0x41U	/* LTM4681Y (VCCINT)		*/
#define I2C_ADDR_LTM0X4F	0x4FU	/* LTM4681Y			*/
#define I2C_ADDR_SI5344		0x68U	/* Si5344B-D-GMR		*/
#define I2C_ADDR_CARRIER_EEPROM	0x54U	/* carrier M24128		*/
#define I2C_ADDR_QSFP_EEPROM	0x50U	/* QSFP1/2/3 ID EEPROM	*/

#define PMBUS_REG_IC_LOGIC_REV	0xE7U
#define PMBUS_REG_STATUS_IOUT	0x79U

#define SOM_MUX_CHANNELS	3U	/* ch0..ch2 carry the map		*/
#define QSFP_COUNT		3U

/* Distinct from the XST_* codes so a thermal abort is never printed as a
 * device FAIL line. */
#define IIC_THERMAL_ABORT	(-1)

/* Silent presence probe + PASS/FAIL verdict line for one device. Returns
 * IIC_THERMAL_ABORT when the guard asked to stop (nothing was printed). */
static int Iic_ProbeDevice(const char *label, u16 addr)
{
	int status;

	if (Thermal_Checkpoint("i2c map") != 0) {
		return IIC_THERMAL_ABORT;
	}
	status = I2c_Probe(addr);
	xil_printf("  %s: %s\r\n", label,
		   (status == XST_SUCCESS) ? "PASS" : "FAIL");
	return status;
}

/* Presence line plus the two 16-bit PMBus verification reads of the map. */
static int Iic_CheckLtm(const char *label, u16 addr)
{
	static const u8 regs[] = { PMBUS_REG_IC_LOGIC_REV, PMBUS_REG_STATUS_IOUT };
	unsigned int i;
	int status;

	status = Iic_ProbeDevice(label, addr);
	if (status != XST_SUCCESS) {
		return status;
	}

	for (i = 0U; i < (sizeof(regs) / sizeof(regs[0])); i++) {
		u16 value = 0U;

		status = I2c_ReadReg16(addr, regs[i], &value);
		if (status != XST_SUCCESS) {
			return status;
		}
		/* "  0x5C reg 0xE7 = 0x0236": every digit is a real read. */
		xil_printf("  ");
		I2c_PrintHex8(addr);
		xil_printf(" reg ");
		I2c_PrintHex8(regs[i]);
		xil_printf(" = ");
		I2c_PrintHex16(value);
		xil_printf("\r\n");
	}
	return status;
}

int Test_I2cMap(void)
{
	unsigned int ch;
	int result = TEST_PASS;
	int status;

	xil_printf("\r\n--- IIC test: PS I2C0 map walk (read-only) ---\r\n");

	/* SOM mux: channels 0..2 each carry an LPDDR4 clock generator. */
	for (ch = 0U; ch < SOM_MUX_CHANNELS; ch++) {
		int mux_status;

		if (Thermal_Checkpoint("i2c map") != 0) {
			return TEST_FAIL;
		}
		status = I2c_MuxSelect(I2C_ADDR_MUX_SOM, ch);
		mux_status = status;
		if (status == XST_SUCCESS) {
			status = I2c_Probe(I2C_ADDR_CLKGEN);
		}
		xil_printf("  SOM mux 0x%x ch%u oscillator 0x%x: %s\r\n",
			   I2C_ADDR_MUX_SOM, ch, I2C_ADDR_CLKGEN,
			   (status == XST_SUCCESS) ? "PASS" : "FAIL");
		if (mux_status != XST_SUCCESS || status != XST_SUCCESS) {
			result = TEST_FAIL;
		}
	}

	/* TPM: BOARD_I2C0, i.e. mux channel 0 together with that lane's LPDDR4
	 * clock generator, so it is probed while ch0 is still selected. */
	if (Thermal_Checkpoint("i2c map") != 0) {
		return TEST_FAIL;
	}
	status = I2c_MuxSelect(I2C_ADDR_MUX_SOM, 0U);
	if (status != XST_SUCCESS) {
		xil_printf("  SOM mux 0x%x ch0 select: FAIL\r\n", I2C_ADDR_MUX_SOM);
		result = TEST_FAIL;
	}
	status = Iic_ProbeDevice("TPM 0x2e", I2C_ADDR_TPM);
	if (status != XST_SUCCESS) {
		result = TEST_FAIL;
	}

	if (Thermal_Checkpoint("i2c map") != 0) {
		return TEST_FAIL;
	}
	status = I2c_MuxSelect(I2C_ADDR_MUX_SOM, 2U);
	if (status != XST_SUCCESS) {
		xil_printf("  SOM mux 0x%x ch2 select: FAIL\r\n", I2C_ADDR_MUX_SOM);
		/* Do not hammer a lane the mux did not confirm: report and
		 * move on instead of probing a possibly wedged bus. */
		xil_printf("  LTM4673 0x5c: FAIL (mux ch2 not selected)\r\n");
		result = TEST_FAIL;
	} else {
		status = Iic_CheckLtm("LTM4673 0x5c", I2C_ADDR_LTM4673);
		if (status != XST_SUCCESS) {
			result = TEST_FAIL;
		}
	}

	if (Thermal_Checkpoint("i2c map") != 0) {
		return TEST_FAIL;
	}
	status = I2c_MuxSelect(I2C_ADDR_MUX_SOM, 1U);
	if (status != XST_SUCCESS) {
		xil_printf("  SOM mux 0x%x ch1 select: FAIL\r\n", I2C_ADDR_MUX_SOM);
		xil_printf("  LTM4681 0x41: FAIL (mux ch1 not selected)\r\n");
		xil_printf("  LTM4681 0x4f: FAIL (mux ch1 not selected)\r\n");
		result = TEST_FAIL;
	} else {
		status = Iic_CheckLtm("LTM4681 0x41", I2C_ADDR_LTM0X41);
		if (status != XST_SUCCESS) {
			result = TEST_FAIL;
		}
		status = Iic_CheckLtm("LTM4681 0x4f", I2C_ADDR_LTM0X4F);
		if (status != XST_SUCCESS) {
			result = TEST_FAIL;
		}
	}

	/* The reference prints a single combined line for the Si5344, so the
	 * verdict comes from a silent probe rather than Iic_ProbeDevice.
	 * SI5344B-D-GMR is on BOARD_I2C3, mux channel 3. */
	if (Thermal_Checkpoint("i2c map") != 0) {
		return TEST_FAIL;
	}
	status = I2c_MuxSelect(I2C_ADDR_MUX_SOM, 3U);
	if (status == XST_SUCCESS) {
		status = I2c_Probe(I2C_ADDR_SI5344);
	}
	if (status == XST_SUCCESS) {
		xil_printf("  Si5344 0x68: PASS/responds (read-only)\r\n");
	} else {
		xil_printf("  Si5344 0x68: FAIL\r\n");
		result = TEST_FAIL;
	}

	/*
	 * Carrier mux: the M24128 carrier EEPROM shares mux 0x76 with the
	 * three QSFP sockets, on the lane the schematic labels "Header".  The
	 * map does not number that lane, so every lane is tried and the one
	 * that answers is used.
	 */
	if (Thermal_Checkpoint("i2c map") != 0) {
		return TEST_FAIL;
	}
	status = XST_FAILURE;
	for (ch = 0U; ch < 4U; ch++) {
		u8 first = 0U;

		if (I2c_MuxSelect(I2C_ADDR_MUX_QSFP, ch) != XST_SUCCESS) {
			continue;
		}
		if (I2c_ReadReg(I2C_ADDR_CARRIER_EEPROM, 0U, &first) == XST_SUCCESS) {
			xil_printf("  carrier EEPROM 0x%x: PASS first=",
				   I2C_ADDR_CARRIER_EEPROM);
			I2c_PrintHex8(first);
			xil_printf("\r\n");
			status = XST_SUCCESS;
			break;
		}
	}
	if (status != XST_SUCCESS) {
		xil_printf("  carrier EEPROM 0x%x: FAIL\r\n",
			   I2C_ADDR_CARRIER_EEPROM);
		result = TEST_FAIL;
	}

	for (ch = 0U; ch < QSFP_COUNT; ch++) {
		static const char *const names[QSFP_COUNT] = {
			"QSFP1", "QSFP2", "QSFP3"
		};
		u8 id = 0U;

		if (Thermal_Checkpoint("i2c map") != 0) {
			return TEST_FAIL;
		}
		status = I2c_MuxSelect(I2C_ADDR_MUX_QSFP, ch);
		if (status == XST_SUCCESS) {
			status = I2c_ReadReg(I2C_ADDR_QSFP_EEPROM, 0U, &id);
		}
		if (status == XST_SUCCESS) {
			/* INFO: an absent module (identifier 0x00) is not a
			 * test failure, the bus transaction did answer. */
			xil_printf("  %s EEPROM 0x%x: INFO identifier ",
				   names[ch], I2C_ADDR_QSFP_EEPROM);
			I2c_PrintHex8(id);
			xil_printf("\r\n");
		} else {
			xil_printf("  %s EEPROM 0x%x: FAIL\r\n",
				   names[ch], I2C_ADDR_QSFP_EEPROM);
			result = TEST_FAIL;
		}
	}

	return result;
}
