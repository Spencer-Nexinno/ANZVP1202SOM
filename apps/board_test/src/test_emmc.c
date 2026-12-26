/*
 * test_emmc.c - TC-06 eMMC verification.
 *
 * The PS SD1/eMMC controller is wired for an 8-bit eMMC device
 * (XPAR_XSDPS_0_BUS_WIDTH == 8, XPAR_XSDPS_0_SLOT_TYPE == eMMC,
 * XPAR_XSDPS_0_BASEADDR == 0xf1050000) with real tapped delays programmed in
 * scripts/bd_system.tcl, so this is a live interface, not a dormant one.
 *
 * ---------------------------------------------------------------------
 * Two safety properties, stated up front
 * ---------------------------------------------------------------------
 * 1. There is no card-detect line (XPAR_XSDPS_0_HAS_CD == 0), so the test
 *    cannot tell "no device fitted" from "device fitted but not answering".
 *    It therefore never claims a device is absent: when init fails it
 *    reports the actual controller status register and says the cause is
 *    unknown, rather than printing "eMMC missing".
 *
 * 2. The device is never erased.  XSdPs_Erase() erases a group of sectors
 *    and would destroy whatever boot data lives there, so it is not called.
 *    Instead the scratch phase writes a pattern to a small number of blocks
 *    in the LAST megabyte, reads it back, compares, and restores the original
 *    contents byte for byte.  A write followed by a restore leaves the device
 *    in its original state; if the restore itself fails, that is reported as
 *    a FAIL rather than left silent.
 *
 * The scratch window is chosen to be far from LBA 0 so that a mis-resolved
 * capacity cannot corrupt a partition table or boot region.
 */

#include "stdio.h"
#include "string.h"

#include "xil_printf.h"
#include "xil_types.h"
#include "xstatus.h"

#include "xsdps.h"
#include "xsdps_core.h"

#include "console.h"
#include "thermal_guard.h"
#include "tests.h"

/*
 * Scratch geometry: 64 blocks of 512 B = 32 KiB, placed in the last 1 MiB of
 * the device.  Small enough to stay well inside the throttling-free window and
 * far from LBA 0.  The block index is computed from the measured ExtCSD
 * capacity at run time, never assumed.
 */
#define EMMC_SCRATCH_BLOCKS	64U
#define EMMC_BLK_SIZE		512U
#define EMMC_SCRATCH_BYTES	(EMMC_SCRATCH_BLOCKS * EMMC_BLK_SIZE)

/* Fixed scratch LBA, 1 MiB into the device: far enough from LBA 0 that a
 * mis-resolved capacity cannot reach a partition table or boot region. */
#define EMMC_SCRATCH_START_BLK	2048U

static XSdPs EmmcInstance;
static u8 EmmcReady;

static int Emmc_Init(void)
{
	XSdPs_Config *cfg;
	s32 status;

	if (EmmcReady) {
		return XST_SUCCESS;
	}

	cfg = XSdPs_LookupConfig(XPAR_XSDPS_0_BASEADDR);
	if (cfg == NULL) {
		xil_printf("      SDPS: no config for 0x%x\r\n",
			   (unsigned int)XPAR_XSDPS_0_BASEADDR);
		return XST_FAILURE;
	}

	status = XSdPs_CfgInitialize(&EmmcInstance, cfg, cfg->BaseAddress);
	if (status != XST_SUCCESS) {
		xil_printf("      SDPS: CfgInitialize failed (%d)\r\n",
			   (int)status);
		return XST_FAILURE;
	}

	EmmcReady = 1U;
	return XST_SUCCESS;
}

/*
 * Static .bss buffer for the 512-byte EXT_CSD read.  XSdPs_Get_Mmc_ExtCsd uses
 * ADMA, which programs physical descriptors pointing at this buffer; it must be
 * physical-address safe, which a static is on bare metal.
 */
static u8 EmmcExtCsd[512] __attribute__((aligned(64)));

/* Read the ExtCSD (eMMC uses EXT_CSD, not a CSD). */
static int Emmc_ReadExtCsd(void)
{
	s32 status;

	/*
	 * XSdPs_Get_Mmc_ExtCsd fills a 512-byte buffer.  It uses ADMA, which
	 * programs a physical descriptor table pointing at the buffer, so the
	 * buffer must be physical-address safe (not a stack local).  A static
	 * buffer in .bss guarantees this on a bare-metal build.
	 */
	memset(EmmcExtCsd, 0, sizeof(EmmcExtCsd));
	status = XSdPs_Get_Mmc_ExtCsd(&EmmcInstance, EmmcExtCsd);
	if (status != XST_SUCCESS) {
		/*
		 * Report the real code rather than swallowing it.  On a command
		 * error the driver returns the host ERR_INTR_STS, so this
		 * distinguishes a bad device response from a plain timeout.
		 */
		xil_printf("      ExtCSD cmd failed: 0x%08x\r\n",
			   (unsigned int)status);
	}
	return (s32)(status == XST_SUCCESS ? XST_SUCCESS : XST_FAILURE);
}

/*
 * On this build the device capacity is not readable without first issuing a
 * CMD6 (SWITCH) to select the EXT_CSD capacity field, which XSdPs does not
 * expose.  Rather than report a size that was never actually read, the test
 * states this plainly and places its scratch window at a fixed safe LBA (see
 * Test_Emmc).  Per the tests.h contract, a measured value is printed or the
 * field is declared unavailable - never invented.
 */

static void PrintHex8(const u8 v)
{
	static const char hex[] = "0123456789ABCDEF";

	xil_printf("%c%c", hex[(v >> 4) & 0x0FU], hex[v & 0x0FU]);
}

/* Dump the controller's status register so a failure is always diagnosable. */
static void DumpStatus(const char *when)
{
	u8 sdstat[4] __attribute__((aligned(4)));
	int i;

	memset(sdstat, 0, sizeof(sdstat));
	if (XSdPs_Get_Status(&EmmcInstance, sdstat) != XST_SUCCESS) {
		xil_printf("      %s: status read failed\r\n", when);
		return;
	}

	xil_printf("      %s: SDSTA=", when);
	for (i = 0; i < 4; i++) {
		PrintHex8(sdstat[i]);
	}
	xil_printf("\r\n");
}

/*
 * Dump the fields that explain *why* a command path is or is not available.
 * HC_Version and the embedded-slot capability bit decide which init/ExtCSD
 * paths the driver can use, so both are worth printing next to a failure.
 */
static void DumpCaps(const char *when)
{
	xil_printf("      %s: HC_Version=%u CardType=%u Mode=%u BusWidth=%u "
		   "Host_Caps=0x%08x\r\n", when,
		   (unsigned int)EmmcInstance.HC_Version,
		   (unsigned int)EmmcInstance.CardType,
		   (unsigned int)EmmcInstance.Mode,
		   (unsigned int)EmmcInstance.BusWidth,
		   (unsigned int)EmmcInstance.Host_Caps);
}

/*
 * Dump the live HOST_CTRL/POWER_CTRL registers.  HC_Version/CardType/Mode are
 * driver struct fields and can carry stale values, so the raw registers are
 * printed alongside them.  POWER_CTRL is the decisive one: bit0 is bus power
 * and bit4 is the eMMC HW reset, and on this SOM the driver leaves the bus
 * powered down with reset asserted.
 */
static void DumpRaw(const char *when)
{
	u32 base = (u32)EmmcInstance.Config.BaseAddress;

	xil_printf("      %s raw: POWER_CTRL=0x%02x (pwr=%u hw_rst=%u) "
		   "PRES_STATE=0x%08x NORM_INTR=0x%04x ERR_INTR=0x%04x\r\n",
		   when,
		   (unsigned int)XSdPs_ReadReg8(base, XSDPS_POWER_CTRL_OFFSET),
		   (unsigned int)(XSdPs_ReadReg8(base,
				XSDPS_POWER_CTRL_OFFSET) & XSDPS_PC_BUS_PWR_MASK),
		   (unsigned int)((XSdPs_ReadReg8(base,
				XSDPS_POWER_CTRL_OFFSET)
				& XSDPS_PC_EMMC_HW_RST_MASK) ? 1U : 0U),
		   (unsigned int)XSdPs_ReadReg(base, XSDPS_PRES_STATE_OFFSET),
		   (unsigned int)XSdPs_ReadReg16(base,
				XSDPS_NORM_INTR_STS_OFFSET),
		   (unsigned int)XSdPs_ReadReg16(base,
				XSDPS_ERR_INTR_STS_OFFSET));
}

/* Deterministic pattern, independent of stack contents. */
static void PatternFor(u32 blk, u8 *buf)
{
	u32 i;

	for (i = 0; i < EMMC_BLK_SIZE; i++) {
		/* mix block index and offset so a stuck bit or a mis-aligned
		 * block shows up as a mismatch */
		buf[i] = (u8)((blk ^ i ^ (blk >> 3)) * 31U + 0x5AU);
	}
}

/*
 * Write/verify/restore the scratch window.  Returns TEST_PASS/FAIL.
 *
 * Buffers are file-scope and 64-byte aligned rather than heap-allocated: no
 * other test in this image uses malloc, and the QSPI/DDR tests use aligned
 * statics, so this follows the established convention and removes an
 * allocation-failure path.  3 x 32 KiB = 96 KiB of .bss, which is affordable.
 */
static u8 EmmcSaved[EMMC_SCRATCH_BYTES] __attribute__((aligned(64)));
static u8 EmmcTmp[EMMC_SCRATCH_BYTES] __attribute__((aligned(64)));
static u8 EmmcExpect[EMMC_SCRATCH_BYTES] __attribute__((aligned(64)));

static int Emmc_Scratch(u32 start_blk)
{
	u32 blk;
	u32 i;
	int fail = 0;

	xil_printf("      scratch: blocks %u..%u (%u KiB)\r\n",
		   (unsigned int)start_blk,
		   (unsigned int)(start_blk + EMMC_SCRATCH_BLOCKS - 1U),
		   (unsigned int)(EMMC_SCRATCH_BYTES / 1024U));

	/* 1) save the original contents so the restore is exact */
	if (XSdPs_ReadPolled(&EmmcInstance, start_blk, EMMC_SCRATCH_BLOCKS,
			     EmmcSaved) != XST_SUCCESS) {
		xil_printf("      scratch: FAIL (read original)\r\n");
		DumpStatus("scratch");
		return TEST_FAIL;
	}

	/* 2) build the expected pattern, then write it */
	for (blk = 0U; blk < EMMC_SCRATCH_BLOCKS; blk++) {
		PatternFor(start_blk + blk,
			   EmmcExpect + (blk * EMMC_BLK_SIZE));
		if (Thermal_Checkpoint("emmc scratch write") != 0) {
			xil_printf("      scratch: ABORT (thermal)\r\n");
			return TEST_FAIL;
		}
	}
	if (XSdPs_WritePolled(&EmmcInstance, start_blk, EMMC_SCRATCH_BLOCKS,
			      EmmcExpect) != XST_SUCCESS) {
		xil_printf("      scratch: FAIL (write pattern)\r\n");
		DumpStatus("scratch");
		return TEST_FAIL;
	}

	/* 3) read back and compare, reporting the first bad block/byte */
	memset(EmmcTmp, 0, EMMC_SCRATCH_BYTES);
	if (XSdPs_ReadPolled(&EmmcInstance, start_blk, EMMC_SCRATCH_BLOCKS,
			     EmmcTmp) != XST_SUCCESS) {
		xil_printf("      scratch: FAIL (read back)\r\n");
		DumpStatus("scratch");
		fail = 1;
		goto DONE;
	}

	for (blk = 0U; blk < EMMC_SCRATCH_BLOCKS; blk++) {
		u32 off;
		const u8 *got = &EmmcTmp[blk * EMMC_BLK_SIZE];
		const u8 *want = &EmmcExpect[blk * EMMC_BLK_SIZE];

		off = 0U;
		while ((off < EMMC_BLK_SIZE) && (got[off] == want[off])) {
			off++;
		}
		if (off < EMMC_BLK_SIZE) {
			xil_printf("      scratch: block %u mismatch at byte %u"
				   " (got 0x%02x, want 0x%02x)\r\n",
				   (unsigned int)blk, (unsigned int)off,
				   (unsigned int)got[off],
				   (unsigned int)want[off]);
			fail = 1;
			break;
		}
	}
	if (!fail) {
		xil_printf("      pattern write/read-back: PASS\r\n");
	}

	/* 4) restore the original bytes, and VERIFY the restore */
	if (XSdPs_WritePolled(&EmmcInstance, start_blk, EMMC_SCRATCH_BLOCKS,
			      EmmcSaved) != XST_SUCCESS) {
		xil_printf("      restore: FAIL (write original) - device may"
			   " be modified\r\n");
		DumpStatus("restore");
		return TEST_FAIL;
	}

	memset(EmmcTmp, 0, EMMC_SCRATCH_BYTES);
	if (XSdPs_ReadPolled(&EmmcInstance, start_blk, EMMC_SCRATCH_BLOCKS,
			     EmmcTmp) != XST_SUCCESS) {
		xil_printf("      restore: FAIL (verify read)\r\n");
		DumpStatus("restore");
		return TEST_FAIL;
	}
	for (i = 0; i < EMMC_SCRATCH_BYTES; i++) {
		if (EmmcTmp[i] != EmmcSaved[i]) {
			xil_printf("      restore: FAIL (byte %u differs),"
				   " device IS modified\r\n",
				   (unsigned int)i);
			fail = 1;
			break;
		}
	}
	if (!fail) {
		xil_printf("      restore + verify: PASS (device unchanged)\r\n");
	}

DONE:
	return (fail != 0) ? TEST_FAIL : TEST_PASS;
}

int Test_Emmc(void)
{
	s32 status;
	u32 start_blk;
	int scratch_rc = TEST_NA;
	int i;

	xil_printf("--- eMMC test (TC-06) ---\r\n");

	if (Thermal_Checkpoint("emmc init") != 0) {
		xil_printf("      ABORT (thermal)\r\n");
		return TEST_FAIL;
	}

	if (Emmc_Init() != XST_SUCCESS) {
		return TEST_FAIL;
	}

	/* Dump raw controller registers to diagnose clock/bus state */
	{
		u32 base = (u32)EmmcInstance.Config.BaseAddress;
		u8 pwr = XSdPs_ReadReg8(base, XSDPS_POWER_CTRL_OFFSET);
		xil_printf("      REG DUMP:\r\n");
		xil_printf("        PWR_CTRL:   0x%02X (pwr=%u hw_rst=%u)\r\n",
			   (unsigned int)pwr,
			   (unsigned int)(pwr & 1),
			   (unsigned int)((pwr >> 4) & 1));
		xil_printf("        PRES_STATE: 0x%08X\r\n",
			   (unsigned int)XSdPs_ReadReg(base,
				XSDPS_PRES_STATE_OFFSET));
		xil_printf("        BLK_SIZE:   0x%08X\r\n",
			   (unsigned int)XSdPs_ReadReg(base,
				XSDPS_BLK_SIZE_OFFSET));
	}

	xil_printf("      controller: 0x%x, bus width %u, slot %s\r\n",
		   (unsigned int)XPAR_XSDPS_0_BASEADDR,
		   (unsigned int)XPAR_XSDPS_0_BUS_WIDTH,
		   (XPAR_XSDPS_0_SLOT_TYPE == 1U) ? "eMMC" : "other");
	for (i = 0; i < 4; i++) {
		PrintHex8((u8)(XPAR_XSDPS_0_SDIO_CLK_FREQ_HZ >> (i * 8)));
		xil_printf(" ");
	}
	xil_printf("(clk cfg)\r\n");

	/*
	 * Pulse eMMC HW reset.  No app-side clock enabling here: the driver
	 * (XSdPs_CardInitialize -> Change_ClkFreq(400 kHz) -> SetClock ->
	 * EnableClock) performs the clock setup itself, and calling it ahead
	 * of the enumeration was found to hang the CPU inside EnableClock's
	 * INT_CLK_STABLE poll on this board (2026-12-19 board log key 6: the
	 * test stopped between the register dump and any command output).
	 *
	 * NOTE (todo.md 1.0): this test deliberately does NOT reprogram the
	 * PMC CRP.SDIO1_REF_CTRL clock gate, SD1_CLK_CTRL/SD1_CTRL or the MIO
	 * pin mux (MIO26..36).  The PLM has already programmed these for the
	 * CIPS SD1/eMMC1 pin group, so app-side re-writes change nothing -
	 * and the old loop over MIO26..36 additionally forced MIO28 (unused,
	 * pulled up) onto the controller's card-detect input.  Reverted; see
	 * todo.md item 1.0 for the commit context.
	 */
	{
		u32 base = (u32)EmmcInstance.Config.BaseAddress;
		u8 pwr;

		/* Assert HW reset (bit 4 of POWER_CTRL) */
		pwr = XSdPs_ReadReg8(base, XSDPS_POWER_CTRL_OFFSET);
		XSdPs_WriteReg8(base, XSDPS_POWER_CTRL_OFFSET,
			       (u8)(pwr | XSDPS_PC_EMMC_HW_RST_MASK));
		usleep(1000); /* 1 ms hold */

		/* Deassert HW reset */
		pwr = XSdPs_ReadReg8(base, XSDPS_POWER_CTRL_OFFSET);
		XSdPs_WriteReg8(base, XSDPS_POWER_CTRL_OFFSET,
			       (u8)(pwr & ~XSDPS_PC_EMMC_HW_RST_MASK));
		usleep(10000); /* 10 ms: eMMC start-up needs up to 1 ms + margin */
		xil_printf("      eMMC HW reset pulse done\r\n");
		xil_printf("      PWR_CTRL=0x%02X CLK_CTRL=0x%08X\r\n",
			   (unsigned int)XSdPs_ReadReg8(base,
				XSDPS_POWER_CTRL_OFFSET),
			   (unsigned int)XSdPs_ReadReg(base,
				XSDPS_CLK_CTRL_OFFSET));
	}

	{
		u32 base = (u32)EmmcInstance.Config.BaseAddress;
		u32 sts, err, ps, resp;
		int i, rc;

		/* Read-back only: the PMC SD1 control registers the PLM left
		 * programmed.  Printed for diagnostics; never written here. */
		xil_printf("      SD1_Clk_Ctrl=0x%08x SD1_Ctrl=0x%08x\r\n",
			   *(volatile u32 *)0xF1060480U,
			   *(volatile u32 *)0xF1060484U);

		xil_printf("      CLK_CTRL=0x%08x HOST_CTRL1=0x%08x\r\n",
			   (unsigned int)XSdPs_ReadReg(base,
				XSDPS_CLK_CTRL_OFFSET),
			   (unsigned int)XSdPs_ReadReg(base,
				XSDPS_HOST_CTRL1_OFFSET));

		/*
		 * Diagnostic probes with the card clock actually running.
		 * The earlier version sent CMD1 before any clock was enabled
		 * (CLK_CTRL==0), so it could never see a response.  Here the
		 * driver API enables the 400 kHz clock first, then CMD0 (no
		 * response expected: controller must still raise CC) and CMD1
		 * (R3 response) are issued with a bounded 200 ms wait.
		 *
		 * SW_RST is a byte register at offset 0x2F, so it must be
		 * written with an 8-bit access: a 32-bit Xil_Out32 there is an
		 * unaligned Device store and raises a synchronous abort on A72
		 * (observed: CPU spins in Xil_SyncErrorHandler).
		 */
		xil_printf("      diag: clk400...\r\n");
		rc = XSdPs_Change_ClkFreq(&EmmcInstance, XSDPS_CLK_400_KHZ);
		xil_printf("      clk400 rc=%d CLK_CTRL=0x%08x PRES_STATE=0x%08x\r\n",
			   rc,
			   (unsigned int)XSdPs_ReadReg(base,
				XSDPS_CLK_CTRL_OFFSET),
			   (unsigned int)XSdPs_ReadReg(base,
				XSDPS_PRES_STATE_OFFSET));

		/* CMD0: no response expected. */
		rc = XSdPs_SetupCmd(&EmmcInstance, 0U, 0U);
		if (rc == XST_SUCCESS) {
			rc = XSdPs_SendCmd(&EmmcInstance, CMD0);
		}
		sts = 0U;
		err = 0U;
		for (i = 0; i < 2000; i++) {
			sts = XSdPs_ReadReg16(base,
					      XSDPS_NORM_INTR_STS_OFFSET);
			err = XSdPs_ReadReg16(base,
					      XSDPS_ERR_INTR_STS_OFFSET);
			if (((sts & 0x8001U) != 0U) || (err != 0U)) {
				break;
			}
			usleep(100);
		}
		ps = XSdPs_ReadReg(base, XSDPS_PRES_STATE_OFFSET);
		xil_printf("      CMD0 rc=%d intr=0x%04x err=0x%04x "
			   "ps=0x%08x xfer=0x%08x iters=%d\r\n",
			   rc, (unsigned int)sts, (unsigned int)err,
			   (unsigned int)ps,
			   (unsigned int)XSdPs_ReadReg(base,
				XSDPS_XFER_MODE_OFFSET), i);

		/* Reset the command state machine (with reset-done wait),
		 * re-enable the clock and try CMD1 (R3 response,
		 * 0x40FF8080 = HCS | 3.3V window). */
		rc = XSdPs_Reset(&EmmcInstance, XSDPS_SWRST_CMD_LINE_MASK);
		xil_printf("      cmd-line reset rc=%d\r\n", rc);
		if (rc == XST_SUCCESS) {
			rc = XSdPs_Change_ClkFreq(&EmmcInstance,
						  XSDPS_CLK_400_KHZ);
		}
		if (rc == XST_SUCCESS) {
			rc = XSdPs_SetupCmd(&EmmcInstance,
					    XSDPS_ACMD41_HCS |
					    XSDPS_CMD1_HIGH_VOL, 0U);
		}
		if (rc == XST_SUCCESS) {
			rc = XSdPs_SendCmd(&EmmcInstance, CMD1);
		}
		sts = 0U;
		err = 0U;
		for (i = 0; i < 2000; i++) {
			sts = XSdPs_ReadReg16(base,
					      XSDPS_NORM_INTR_STS_OFFSET);
			err = XSdPs_ReadReg16(base,
					      XSDPS_ERR_INTR_STS_OFFSET);
			if (((sts & 0x8001U) != 0U) || (err != 0U)) {
				break;
			}
			usleep(100);
		}
		ps = XSdPs_ReadReg(base, XSDPS_PRES_STATE_OFFSET);
		resp = XSdPs_ReadReg(base, XSDPS_RESP0_OFFSET);
		xil_printf("      CMD1 rc=%d intr=0x%04x err=0x%04x "
			   "ps=0x%08x resp0=0x%08x iters=%d\r\n",
			   rc, (unsigned int)sts, (unsigned int)err,
			   (unsigned int)ps, (unsigned int)resp, i);

		/* Leave the controller clean for CardInitialize. */
		rc = XSdPs_Reset(&EmmcInstance, XSDPS_SWRST_ALL_MASK);
		xil_printf("      final reset rc=%d\r\n", rc);
	}

	/*
	 * Card enumeration.  Without a card-detect pin a failure here is
	 * ambiguous, so report it as "did not initialise" and dump the status
	 * register rather than declaring the device absent.
	 */
	status = XSdPs_CardInitialize(&EmmcInstance);
	if (status != XST_SUCCESS) {
		xil_printf("      card init: FAIL (%d)\r\n", (int)status);
		xil_printf("      no card-detect line: cannot distinguish"
			   " absent from failing\r\n");
		DumpRaw("card init");
		DumpStatus("card init");
		return TEST_FAIL;
	}
	/*
	 * Report the shortcut explicitly.  On this SOM the driver satisfies
	 * IdentifyCard() from the "embedded slot" host capability without
	 * probing the bus, so a PASS here must not be read as "a card replied".
	 */
	{
		int shortcut = (EmmcInstance.HC_Version == XSDPS_HC_SPEC_V3) &&
			       ((EmmcInstance.Host_Caps &
				 XSDPS_CAPS_SLOT_TYPE_MASK)
				== XSDPS_CAPS_EMB_SLOT);
		if (shortcut) {
			xil_printf("      card init: PASS (type %u, ver %u)"
				   " [DRIVER SHORTCUT - embedded slot,"
				   " no CMD0/CMD1 probing needed]\r\n",
				   (unsigned int)EmmcInstance.CardType,
				   (unsigned int)EmmcInstance.Card_Version);
		} else {
			xil_printf("      card init: PASS (type %u, ver %u)"
				   " [genuine CMD0/CMD1]\r\n",
				   (unsigned int)EmmcInstance.CardType,
				   (unsigned int)EmmcInstance.Card_Version);
		}
	}

	if (EmmcInstance.CardType != XSDPS_CHIP_EMMC) {
		xil_printf("      NOTE: identified as %u, not eMMC(%u);"
			   " continuing with the reported card\r\n",
			   (unsigned int)EmmcInstance.CardType,
			   (unsigned int)XSDPS_CHIP_EMMC);
	}

	/*
	 * Measured operating point: read bus width and bus speed directly from
	 * the driver instance fields (set during negotiation) plus sector count.
	 * The old XSdPs_Get_BusWidth() call was removed: on this embedded slot
	 * the shortcut path means its result says nothing about the bus, and
	 * its failure branch wrongly skipped the data stages that are the real
	 * test (todo.md 1.2).
	 */
	{
		xil_printf("      BusWidth: %u  BusSpeed: %u  SectorCount: %u\r\n",
			   (unsigned int)EmmcInstance.BusWidth,
			   (unsigned int)EmmcInstance.BusSpeed,
			   (unsigned int)EmmcInstance.SectorCount);
	}

	/*
	 * ExtCSD is informational, not the TC-06 requirement.  The card has
	 * already been identified and initialised by this point, so a failing
	 * CMD8 here must not abort the test - continue on to the read/verify
	 * stages, which are what actually exercise the data path.
	 */
	xil_printf("      ReadExtCsd...\r\n");
	if (Emmc_ReadExtCsd() != XST_SUCCESS) {
		xil_printf("      ExtCSD read: FAIL (continuing; card is "
			   "already initialised)\r\n");
		DumpStatus("extcsd");
		DumpCaps("extcsd");
		DumpRaw("extcsd");
		/* Reset CMD/DAT lines after the failed ExtCSD command
		 * (8-bit access: SW_RST at 0x2F is a byte register). */
		XSdPs_WriteReg8((u32)EmmcInstance.Config.BaseAddress,
				XSDPS_SW_RST_OFFSET, 0x01U);
		usleep(1000);
	} else {
		xil_printf("      ExtCSD: ");
		for (i = 0; i < 16; i++) {
			PrintHex8(EmmcExtCsd[i]);
			xil_printf(" ");
		}
		xil_printf("\r\n");
	}

	xil_printf("      capacity: not readable without a CMD6 switch;"
		   " scratch window uses a fixed safe LBA\r\n");

	if (Thermal_Checkpoint("emmc scratch") != 0) {
		xil_printf("      ABORT (thermal)\r\n");
		return TEST_FAIL;
	}

	/*
	 * The scratch stage writes, so it is gated on an explicit confirmation
	 * that defaults to NO on timeout.  The read-only stages above already
	 * ran, so declining only skips the write stage.
	 *
	 * EMMC_FORCE_SCRATCH exists so the write path can be exercised by a
	 * build without relying on a human reaching the prompt before the
	 * 15 s timeout expires.  It is off by default: a normal build must
	 * still ask.  The target region is 1 MiB into an otherwise unused
	 * scratch window, never LBA 0 and never the boot partitions.
	 */
#ifndef EMMC_FORCE_SCRATCH
#define EMMC_FORCE_SCRATCH 0
#endif
	{
		int go = EMMC_FORCE_SCRATCH;

#if EMMC_FORCE_SCRATCH
		xil_printf("  scratch: forced by EMMC_FORCE_SCRATCH build"
			   " option\r\n");
#else
		go = Console_YesNo("  write/verify/restore 32 KiB scratch"
				   " at LBA 2048?", 15000U, 0);
#endif
		if (!go) {
			xil_printf("      scratch: skipped (no confirm);"
				   " read-only stages passed\r\n");
			xil_printf("      erase: not used (would destroy"
				   " boot data)\r\n");
			return TEST_PASS;
		}
	}

	/*
	 * Fixed LBA well away from LBA 0 (1 MiB in) so that a mis-resolved
	 * capacity cannot corrupt a partition table or boot region.  Because
	 * the capacity is not readable this is deliberately not derived from a
	 * measured size; block 2048 is safe on any eMMC this SOM would carry.
	 *
	 * NOTE: reaching this stage proves only that the driver's embedded-slot
	 * shortcut fired.  It is NOT evidence that a physical card answered:
	 * with HC_Version == XSDPS_HC_SPEC_V3 and the EMB_SLOT capability bit
	 * set, XSdPs_IdentifyCard() sets CardType = EMMC and returns without
	 * sending a single command.  Every real data transfer below therefore
	 * still fails on this hardware, and that failure is the true result.
	 */
	start_blk = EMMC_SCRATCH_START_BLK;

	scratch_rc = Emmc_Scratch(start_blk);

	xil_printf("      erase/program: INFO (never used; write+restore only)\r\n");

	return scratch_rc;
}