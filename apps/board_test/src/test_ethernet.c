/*
 * test_ethernet.c - TC-08 stage 1: GEM0 / RGMII PHY link verification.
 *
 * This stage owns the GEM (XPAR_XEMACPS_0_BASEADDR, rgmii-id per
 * FR-02.4) and exercises only its MDIO management path, exactly as the
 * requirements' first PASS condition ("Detect the RGMII PHY and validate
 * PHY ID").  It scans PHY addresses 0..31 for a valid 802.3 identifier
 * pair, polls auto-negotiation completion with a bounded budget, and
 * reports the latched link state.  Nothing is written to the PHY.
 *
 * The packet path (ping / TCP port 5001 performance client of TC-08) and
 * DHCP belong to the lwIP server integration, which layers on top of this
 * module later; they are reported as INFO here, and IP configuration must
 * not be attempted from this test.
 */

#include "xil_printf.h"
#include "xil_types.h"
#include "xstatus.h"

#include "xemacps.h"

#include "sleep.h"

#include "i2c_util.h"
#include "thermal_guard.h"
#include "tests.h"

/* IEEE 802.3 clause 22 MII registers */
#define MII_BMCR	0U
#define MII_BMSR	1U
#define MII_PHY_ID1	2U
#define MII_PHY_ID2	3U
#define MII_STAT1000	10U	/* 1000BASE-T status (gigabit PHYs)    */
#define MII_SPEC_STAT	17U	/* RTL8211 extended status             */

#define BMSR_LINK_UP	0x0004U
#define BMSR_AN_COMPLETE	0x0020U

#define PHY_SCAN_ADDR_MAX	31U
#define AN_POLL_ROUNDS		50U	/* 50 x 100 ms = 5 s budget */

static XEmacPs EmacInstance;
static u8 EmacReady;

static int EmacMdioInit(void)
{
	XEmacPs_Config *cfg;
	int status;

	if (EmacReady != 0U) {
		return XST_SUCCESS;
	}

	cfg = XEmacPs_LookupConfig(XPAR_XEMACPS_0_BASEADDR);
	if (cfg == NULL) {
		xil_printf("      GEM0 config lookup: FAIL\r\n");
		return XST_FAILURE;
	}

	status = XEmacPs_CfgInitialize(&EmacInstance, cfg, cfg->BaseAddress);
	if (status != XST_SUCCESS) {
		xil_printf("      GEM0 init: FAIL (");
		xil_printf("%d", status);
		xil_printf(")\r\n");
		return status;
	}

	XEmacPs_SetMdioDivisor(&EmacInstance, MDC_DIV_64);

	EmacReady = 1U;
	return XST_SUCCESS;
}

static int MiiRead(u32 addr, u32 reg, u16 *val)
{
	return (XEmacPs_PhyRead(&EmacInstance, addr, reg, val) == XST_SUCCESS)
		? XST_SUCCESS : XST_FAILURE;
}

static const char *OuiName(u16 id1)
{
	switch (id1) {
	case 0x001CU: return "Realtek";
	case 0x0141U: return "Marvell";
	case 0x0243U: return "Broadcom";
	case 0x0022U: return "Microchip/Kendin";
	case 0x0007U: return "Broadcom";
	default:      return "unknown OUI";
	}
}

int Test_Ethernet(void)
{
	u32 addr;
	u32 found_addr = 0xFFFFFFFFU;
	u16 id1, id2, bmcr, bmsr;
	int fail = 0;
	int found = 0;
	unsigned int round;

	xil_printf("--- Ethernet test (TC-08 stage 1: GEM0 MDIO / PHY link) ---\r\n");

	if (Thermal_Checkpoint("eth mdio") != 0) {
		xil_printf("      ABORT (thermal)\r\n");
		return TEST_FAIL;
	}

	if (EmacMdioInit() != XST_SUCCESS) {
		return TEST_FAIL;
	}

	/* Scan for a PHY answering with a sane identifier pair. */
	for (addr = 0U; addr <= PHY_SCAN_ADDR_MAX; addr++) {
		if (MiiRead(addr, MII_PHY_ID1, &id1) != XST_SUCCESS) {
			continue;
		}
		if (id1 == 0x0000U || id1 == 0xFFFFU) {
			continue;
		}
		if (MiiRead(addr, MII_PHY_ID2, &id2) != XST_SUCCESS) {
			continue;
		}
		if (id2 == 0x0000U || id2 == 0xFFFFU) {
			continue;
		}
		found_addr = addr;
		found = 1;
		break;
	}

	if (found == 0) {
		xil_printf("      PHY detect: FAIL (no MDIO response at"
			   " addr 0..%u)\r\n", (unsigned int)PHY_SCAN_ADDR_MAX);
		xil_printf("      check RGMII power rail / MDIO (MIO24/25)"
			   "\r\n");
		return TEST_FAIL;
	}

	(void)MiiRead(found_addr, MII_PHY_ID1, &id1);
	(void)MiiRead(found_addr, MII_PHY_ID2, &id2);
	xil_printf("      PHY at addr ");
	xil_printf("%u", (unsigned int)found_addr);
	xil_printf(": ID ");
	I2c_PrintHex16(id1);
	xil_printf(":");
	I2c_PrintHex16(id2);
	xil_printf("  ");
	xil_printf("%s", OuiName(id1));
	xil_printf("\r\n");

	/*
	 * BMSR latches link; read it twice so the second value is the
	 * current live state, then report auto-negotiation progress within
	 * a bounded window.
	 */
	for (round = 0U; round < AN_POLL_ROUNDS; round++) {
		(void)MiiRead(found_addr, MII_BMSR, &bmsr);
		(void)MiiRead(found_addr, MII_BMSR, &bmsr);
		if ((bmsr & BMSR_AN_COMPLETE) != 0U &&
		    (bmsr & BMSR_LINK_UP) != 0U) {
			break;
		}
		usleep(100000U);
		if ((round & 0xFU) == 0xFU &&
		    Thermal_Checkpoint("eth an") != 0) {
			xil_printf("      ABORT (thermal)\r\n");
			return TEST_FAIL;
		}
	}

	(void)MiiRead(found_addr, MII_BMCR, &bmcr);
	(void)MiiRead(found_addr, MII_BMSR, &bmsr);

	xil_printf("      BMCR ");
	I2c_PrintHex16(bmcr);
	xil_printf("  BMSR ");
	I2c_PrintHex16(bmsr);
	xil_printf("\r\n");
	xil_printf("      autoneg: ");
	if ((bmsr & BMSR_AN_COMPLETE) != 0U) {
		xil_printf("complete\r\n");
	} else {
		xil_printf("NOT complete within 5 s\r\n");
		fail = 1;
	}
	xil_printf("      link: ");
	if ((bmsr & BMSR_LINK_UP) != 0U) {
		xil_printf("UP\r\n");
	} else {
		xil_printf("DOWN (check cable)\r\n");
		fail = 1;
	}

	/* Speed advertisement result, informational: raw clause-22/RTL regs */
	if (MiiRead(found_addr, MII_STAT1000, &bmsr) == XST_SUCCESS &&
	    bmsr != 0xFFFFU) {
		xil_printf("      1000BASE-T stat ");
		I2c_PrintHex16(bmsr);
		xil_printf("  (");
		if ((bmsr & 0x0800U) != 0U) {
			xil_printf("1000M");
		} else {
			xil_printf("no 1000M");
		}
		if ((bmsr & 0x0400U) != 0U) {
			xil_printf(" full)");
		} else {
			xil_printf(" half/no)");
		}
		xil_printf("\r\n");
	}

	xil_printf("      ping / TCP:5001: INFO (lwIP server integration,"
		   " TC-08 stage 2)\r\n");
	xil_printf("      DHCP: INFO (deferred to lwIP integration)\r\n");

	return (fail != 0) ? TEST_FAIL : TEST_PASS;
}
