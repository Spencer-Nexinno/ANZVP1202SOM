/*
 * test_usb.c - USB 2.0 ULPI PHY (USB3320) + host-port verification.
 *
 * Mirrors the reference board-test image ("--- USB3320 ULPI PHY test ---"):
 *
 *   1. Read the DWC3 Global USB2 PHY Configuration register (GUSB2PHYCFG0)
 *      to prove the controller is out of reset and answering.
 *   2. Walk the USB3320 ULPI registers 0x00..0x03 through the DWC3 ULPI
 *      viewport (GUSB2PHYACC0) and check the vendor/product IDs are
 *      0x0424 / 0x0007 (SMSC/Microchip USB3320).
 *   3. Report the host port state from the DWC3 xHCI PORTSC registers
 *      (VBUS present / device attached / port enabled / speed), which is
 *      the "host VBUS + device attach" part of the menu item.
 *
 * The Versal integrated USB controller (DWC3) lives at
 * XPAR_XUSBPSU_0_BASEADDR (0xFE200000).  Its register map is split into
 * the global block at 0xC100.. (GSNPSID/GUSB2PHYCFG/GUSB2PHYACC) and the
 * xHCI host space at 0x0000..0x7FFF.  The xHCI operational registers start
 * at offset CAPLENGTH (read from the capability register at 0x00, 0x20 on
 * DWC3), PORTSC(n) is at CAPLENGTH + 0x400 + (n-1)*0x10 and the port count
 * comes from HCSPARAMS1[31:24].  PORTSC is decoded with the standard xHCI
 * bit layout (CCS/PED/PP/speed/CSC), NOT the legacy DWC2 GUSBCFG layout.
 *
 * ULPI viewport protocol (DWC3 GUSB2PHYACC, per the Linux dwc3 core.h and
 * the Versal DWC3 register map):
 *   [   25] NEWREGREQ   1 = issue the access
 *   [   23] BUSY        1 = access in progress, 0 = complete
 *   [   22] WRITE       1 = write, 0 = read
 *   [21:16] ADDR        ULPI register address (6 bits)
 *   [15: 8] EXTEND_ADDR vendor-control (extended) register address
 *   [ 7: 0] DATA        8-bit read/write data
 *
 * A ULPI register read therefore writes NEWREGREQ|(addr << 16), polls until
 * BUSY clears, then reads the 8-bit DATA field.  This is the USB3 controller
 * layout - it differs from the legacy DWC2/USB2 core's GUSBCFG/GUSBPHYACC
 * (which used a 16-bit data field at [31:16]).
 */

#include "xil_io.h"
#include "xil_printf.h"
#include "xil_types.h"
#include "xstatus.h"

#include "sleep.h"

#include "i2c_util.h"
#include "thermal_guard.h"
#include "tests.h"

#define USB_BASE	((UINTPTR)XPAR_XUSBPSU_0_BASEADDR)

/* DWC3 global register offsets (from xusbpsu_hw.h). */
#define USB_GUSB2PHYCFG	0xC200U	/* GUSB2PHYCFG(0) */
#define USB_GUSB2PHYACC	0xC280U	/* GUSB2PHYACC(0) */
#define USB_GSNPSID	0xC120U	/* Global SNPS ID */

/* xHCI capability/operational register layout (DWC3 host space at +0x0). */
#define USB_XHCI_CAPLENGTH	0x000U
#define USB_XHCI_HCSPARAMS1	0x004U
#define XHCI_PORTSC_BASE	0x400U
#define XHCI_PORTSC_STRIDE	0x10U
#define XHCI_MIN_CAPLENGTH	0x10U
#define XHCI_DEFAULT_CAPLENGTH	0x20U

/* GUSB2PHYACC bit fields (DWC3 / Versal USB3 controller layout). */
#define PHYACC_NEWREGREQ	(1U << 25)
#define PHYACC_BUSY		(1U << 23)
#define PHYACC_WRITE		(1U << 22)
#define PHYACC_ADDR_SHIFT	16U
#define PHYACC_ADDR_MASK	(0x3FU << PHYACC_ADDR_SHIFT)
#define PHYACC_DATA_MASK	0xFFU

/* xHCI PORTSC bit fields (standard xHCI layout, non-overlapping). */
#define PORTSC_CCS		(1U << 0U)	/* current connect status */
#define PORTSC_PED		(1U << 1U)	/* port enabled/disabled */
#define PORTSC_PR		(1U << 4U)	/* port reset */
#define PORTSC_PLS_SHIFT	5U
#define PORTSC_PLS_MASK		(0xFU << PORTSC_PLS_SHIFT)
#define PORTSC_PP		(1U << 9U)	/* port power (VBUS) */
#define PORTSC_SPEED_SHIFT	10U
#define PORTSC_SPEED_MASK	(0xFU << PORTSC_SPEED_SHIFT)
#define PORTSC_CSC		(1U << 17U)	/* connect status change */
#define PORTSC_PRC		(1U << 21U)	/* port reset change */

/* xHCI protocol speed IDs (PORTSC[13:10]). */
#define XHCI_SPEED_FULL		1U
#define XHCI_SPEED_LOW		2U
#define XHCI_SPEED_HIGH		3U
#define XHCI_SPEED_SUPER	4U
#define XHCI_SPEED_SUPER_PLUS	5U

/* USB3320 ULPI register addresses (read-only IDs). */
#define ULPI_VID_LOW		0x00U
#define ULPI_VID_HIGH		0x01U
#define ULPI_PID_LOW		0x02U
#define ULPI_PID_HIGH		0x03U

/* Expected USB3320 IDs (SMSC/Microchip USB3320). */
#define USB3320_VENDOR		0x0424U
#define USB3320_PRODUCT		0x0007U

/* Bounded ULPI viewport poll so a stuck PHY can never hang the menu. */
#define ULPI_POLL_BUDGET	2000000U

static u32 UsbReg(u32 off)
{
	return Xil_In32(USB_BASE + off);
}

static void UsbRegWrite(u32 off, u32 val)
{
	Xil_Out32(USB_BASE + off, val);
}

/* 32-bit hex with an explicit leading "0x" and no dropped zeroes. */
static void PrintHex32(u32 val)
{
	static const char hex[] = "0123456789ABCDEF";

	xil_printf("0x%c%c%c%c%c%c%c%c",
		   hex[(val >> 28) & 0xFU], hex[(val >> 24) & 0xFU],
		   hex[(val >> 20) & 0xFU], hex[(val >> 16) & 0xFU],
		   hex[(val >> 12) & 0xFU], hex[(val >> 8) & 0xFU],
		   hex[(val >> 4) & 0xFU], hex[val & 0xFU]);
}

/*
 * Read one ULPI register through the DWC3 viewport.  Returns 0 and fills
 * *value on success, non-zero on timeout or a dead controller window.
 */
static int UlpiRegRead(u8 reg, u16 *value)
{
	u32 budget;
	u32 acc;

	/* Issue the read: ADDR = reg, NEWREGREQ = 1, WRITE = 0. */
	acc = ((u32)(reg & 0x3FU) << PHYACC_ADDR_SHIFT) | PHYACC_NEWREGREQ;
	UsbRegWrite(USB_GUSB2PHYACC, acc);

	budget = ULPI_POLL_BUDGET;
	for (;;) {
		acc = UsbReg(USB_GUSB2PHYACC);
		if ((acc & PHYACC_BUSY) == 0U) {
			break;
		}
		if (budget == 0U) {
			return 1;	/* PHY never answered */
		}
		budget--;
	}

	*value = (u16)(acc & PHYACC_DATA_MASK);
	return 0;
}

/* Map an xHCI PORTSC speed ID (bits 13:10) to a readable name. */
static const char *Usb_SpeedName(u32 id)
{
	switch (id) {
	case XHCI_SPEED_FULL:
		return "full-speed (12 Mb/s)";
	case XHCI_SPEED_LOW:
		return "low-speed (1.5 Mb/s)";
	case XHCI_SPEED_HIGH:
		return "high-speed (480 Mb/s)";
	case XHCI_SPEED_SUPER:
		return "SuperSpeed (5 Gb/s)";
	case XHCI_SPEED_SUPER_PLUS:
		return "SuperSpeed+ (10 Gb/s)";
	default:
		return "unknown/not-debounced";
	}
}

/*
 * Decode the xHCI host ports.  The operational base is base + CAPLENGTH; port
 * registers start at operational offset 0x400 with a 0x10 stride.  Returns
 * 0 if the host register space answers, -1 on an all-ones (dead) read.
 */
static int Usb_ReportPorts(void)
{
	u32 cap = UsbReg(USB_XHCI_CAPLENGTH);
	u32 caplen = cap & 0xFFU;
	u32 hcs1;
	u32 max_ports;
	u32 port;
	int fail = 0;

	if (caplen < XHCI_MIN_CAPLENGTH || caplen > 0x100U) {
		caplen = XHCI_DEFAULT_CAPLENGTH;
	}

	hcs1 = UsbReg(USB_XHCI_HCSPARAMS1);
	max_ports = (hcs1 >> 24U) & 0xFFU;
	if (max_ports == 0U || max_ports > 16U) {
		max_ports = 1U;
	}

	xil_printf("  xHCI CAPLENGTH 0x");
	I2c_PrintHex8((u8)caplen);
	xil_printf(" MaxPorts %u\r\n", (unsigned int)max_ports);

	for (port = 1U; port <= max_ports; port++) {
		u32 off = caplen + XHCI_PORTSC_BASE +
			  (port - 1U) * XHCI_PORTSC_STRIDE;
		u32 portsc = UsbReg(off);
		u32 speed = (portsc & PORTSC_SPEED_MASK) >> PORTSC_SPEED_SHIFT;

		if (portsc == 0xFFFFFFFFU) {
			xil_printf("  port%u: FAIL (PORTSC window not answering)\r\n",
				   (unsigned int)port);
			fail = 1;
			continue;
		}

		xil_printf("  port%u PORTSC ", (unsigned int)port);
		PrintHex32(portsc);
		xil_printf(": VBUS=%s attach=%s enabled=%s",
			   ((portsc & PORTSC_PP) != 0U) ? "present" : "off",
			   ((portsc & PORTSC_CCS) != 0U) ? "yes" : "no",
			   ((portsc & PORTSC_PED) != 0U) ? "yes" : "no");
		if ((portsc & (PORTSC_CCS | PORTSC_PED)) != 0U) {
			xil_printf(" speed=%s", Usb_SpeedName(speed));
		}
		if ((portsc & PORTSC_CSC) != 0U) {
			xil_printf(" CSC");
		}
		if ((portsc & PORTSC_PRC) != 0U) {
			xil_printf(" PRC");
		}
		xil_printf("\r\n");
	}

	return (fail != 0) ? -1 : 0;
}

int Test_Usb(void)
{
	u32 phycfg;
	u32 snpsid;
	u16 regs[4];
	u16 vendor;
	u16 product;
	u32 i;
	int fail = 0;

	xil_printf("--- USB3320 ULPI PHY test ---\r\n");

	if (Thermal_Checkpoint("usb") != 0) {
		xil_printf("      ABORT (thermal)\r\n");
		return TEST_FAIL;
	}

	/* 1) The DWC3 window must answer (a dead window reads all-ones). */
	snpsid = UsbReg(USB_GSNPSID);
	if (snpsid == 0xFFFFFFFFU || snpsid == 0U) {
		xil_printf("  GSNPSID: FAIL (USB controller window not"
			   " answering)\r\n");
		return TEST_FAIL;
	}

	phycfg = UsbReg(USB_GUSB2PHYCFG);
	if (phycfg == 0xFFFFFFFFU) {
		xil_printf("  GUSB2PHYCFG: FAIL (controller not answering)\r\n");
		return TEST_FAIL;
	}
	xil_printf("  GUSB2PHYCFG ");
	PrintHex32(phycfg);
	xil_printf("\r\n");

	/* 2) Read the USB3320 ULPI ID registers 0x00..0x03. */
	xil_printf("  ULPI 00..03:");
	for (i = 0U; i < 4U; i++) {
		if (UlpiRegRead((u8)i, &regs[i]) != 0) {
			xil_printf(" FAIL (ULPI viewport timeout on reg %u)\r\n",
				   (unsigned int)i);
			return TEST_FAIL;
		}
		xil_printf(" ");
		I2c_PrintHex8((u8)regs[i]);
	}
	xil_printf("\r\n");

	vendor = ((u16)regs[ULPI_VID_HIGH] << 8) | (u16)regs[ULPI_VID_LOW];
	product = ((u16)regs[ULPI_PID_HIGH] << 8) | (u16)regs[ULPI_PID_LOW];

	xil_printf("  USB3320 vendor ");
	I2c_PrintHex16(vendor);
	xil_printf(" product ");
	I2c_PrintHex16(product);
	xil_printf(": ");

	if (vendor == USB3320_VENDOR && product == USB3320_PRODUCT) {
		xil_printf("PASS\r\n");
	} else {
		xil_printf("FAIL (expected vendor 0x0424 product 0x0007)\r\n");
		fail = 1;
	}

	/* 3) Host port state from the xHCI PORTSC registers. */
	xil_printf("\r\n--- USB host port: VBUS + device attach ---\r\n");

	if (Usb_ReportPorts() != 0) {
		return TEST_FAIL;
	}

	if (fail != 0) {
		return TEST_FAIL;
	}
	return TEST_PASS;
}
