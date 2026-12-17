#include <stddef.h>
#include <stdint.h>

#include "xparameters.h"
#include "xiicps.h"
#include "xil_printf.h"
#include "xstatus.h"
#include "sleep.h"
#include "thermal_guard.h"
#include "si5344_registers.h"

#define SI5344_I2C_ADDRESS 0x68U
#define I2C_MUX_ADDRESS 0x70U
#define I2C_MUX_CHANNEL_3 0x08U
#define SI5344_PAGE_REGISTER 0x01U
#define I2C_SCLK_RATE 100000U

static int send_i2c(XIicPs *i2c, u16 address, u8 *data, s32 length)
{
	int status = XIicPs_MasterSendPolled(i2c, data, length, address);
	u32 timeout = 0;

	if (status != XST_SUCCESS) {
		return status;
	}

	while (XIicPs_BusIsBusy(i2c) && timeout < 1000000U) {
		timeout++;
	}

	return XIicPs_BusIsBusy(i2c) ? XST_FAILURE : XST_SUCCESS;
}

static int select_register_page(XIicPs *i2c, u8 page)
{
	u8 data[] = {SI5344_PAGE_REGISTER, page};

	return send_i2c(i2c, SI5344_I2C_ADDRESS, data, sizeof(data));
}

static int write_register(XIicPs *i2c, const Si5344Operation *operation,
			  uint16_t *selected_page)
{
	u8 page = (u8)(operation->address >> 8);
	u8 data[] = {(u8)operation->address, operation->value};
	int status;

	if (*selected_page != page) {
		status = select_register_page(i2c, page);
		if (status != XST_SUCCESS) {
			return status;
		}
		*selected_page = page;
	}

	return send_i2c(i2c, SI5344_I2C_ADDRESS, data, sizeof(data));
}

int ProgramSi5344(void)
{
	XIicPs i2c;
	XIicPs_Config *config;
	u8 mux_channel = I2C_MUX_CHANNEL_3;
	uint16_t selected_page = UINT16_MAX;
	size_t register_write_count = 0;
	size_t i;
	int status;

#if defined(SDT) && defined(XPAR_XIICPS_0_BASEADDR)
	config = XIicPs_LookupConfig(XPAR_XIICPS_0_BASEADDR);
#else
	config = XIicPs_LookupConfig(XPAR_XIICPS_0_DEVICE_ID);
#endif
	if (config == NULL) {
		xil_printf("Si5344: PMC I2C0 configuration not found\r\n");
		return XST_FAILURE;
	}

	status = XIicPs_CfgInitialize(&i2c, config, config->BaseAddress);
	if (status != XST_SUCCESS) {
		xil_printf("Si5344: PMC I2C0 initialization failed (%d)\r\n", status);
		return XST_FAILURE;
	}
	XIicPs_SetSClk(&i2c, I2C_SCLK_RATE);

	status = send_i2c(&i2c, I2C_MUX_ADDRESS, &mux_channel, 1);
	if (status != XST_SUCCESS) {
		xil_printf("Si5344: failed to select I2C mux channel 3 (%d)\r\n", status);
		return XST_FAILURE;
	}

	for (i = 0; i < SI5344_REGISTER_IMAGE_COUNT; i++) {
		const Si5344Operation *operation = &SI5344_REGISTER_IMAGE[i];

		/* The 462 register download runs for seconds: it must yield
		 * to the thermal guard so a hot die is not kept loaded. */
		if (Thermal_Checkpoint("si5344 download") != 0) {
			xil_printf("Si5344: download aborted at register 0x%x by thermal guard\r\n",
				   operation->address);
			return XST_FAILURE;
		}

		if (operation->delay_ms != 0u) {
			usleep((u32)operation->delay_ms * 1000U);
			continue;
		}

		status = write_register(&i2c, operation, &selected_page);
		if (status != XST_SUCCESS) {
			xil_printf("Si5344: write failed at 0x%x (%d)\r\n",
				   operation->address, status);
			return XST_FAILURE;
		}
		register_write_count++;
	}

	xil_printf("Si5344: applied %u register writes from Rev-D image\r\n",
		   (unsigned int)register_write_count);
	return XST_SUCCESS;
}
