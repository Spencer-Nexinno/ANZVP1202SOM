# TODO

Board bring-up status, last updated 2026-12-17 after the QSPI read-path fix
and a verified re-program + full suite run.

## Open — results from full board run 2026-12-17 12:42 (fixed QSPI build)

- [x] **QSPI read path (key 2) — FIXED, now PASS.** Root cause was NOT
      bootgen and NOT the flash: the QSPI is dual-parallel, so the boot image
      is STRIPED across the two dies (die L holds the image's even bytes, die
      U the odd bytes). The old test read CS_LOWER at address 0 and searched
      only those 256 bytes for "XNLX", but the header magic sits at image
      offset 0x14 — an ODD offset — so it is split across both dies and no
      single die can ever contain it. The old read also used
      `XQSPIPSU_SELECT_MODE_SPI` for the data phase on a dual-parallel
      controller, which is why word 0 came back as `0x224400dd` instead of the
      image's `0x000000dd`. Fix in `test_qspi.c`: read each die separately,
      reassemble the striped image (`img[n] = die[n&1][n>>1]`), scan 1 KiB per
      die (2 KiB reassembled) for the magic. Result on hardware, and every
      value matched the prediction made before the run:
      `die L word 0 = 0x224400dd`, `die U word 0 = 0x11330000`,
      `image word 0 = 0x000000dd`, `XNLX at image offset 0x14` -> **PASS**.
- [x] **Program the new app PDI and re-run the menu tests** — full suite run.
      PASS: 1 IIC, 2 QSPI, 4 Ethernet link, 5 USB, 7 SPI, 8 PL_UART,
      c Si5344, d PMBus dump, p Power, t Temp.
      FAIL: 9/a GT PRBS. TIMEOUT: 3 DDR (175 s, runner timeout was 150 s —
      all six 16 MiB windows PASSed before the run was cut short, so this is a
      runner budget, not a data error). INFO: b GTM206, 6 eMMC (not
      implemented).
- [x] **TXUSRCLK measurement labelled 1000x low** — fixed in `test_gt.c`
      (100 ms -> 500 ms window, correct kHz scaling). Now reports
      `159523351 cycles/500ms (~319046 kHz, expect ~322266)`.
- [ ] **GT PRBS lock / status (keys 9, a) — FAIL, deterministic datapath error**
      — `pgood=1 lcpll=1/1 rpll=0/0`, resetdone all 0xF, but TXUSRCLK
      319.046 MHz vs 322.266 MHz expected (1.0% low) and RPLL never locks.
      With the corrected 500 ms window the per-lane error rate is
      ~26.43-26.44 errors/txusrclk-cycle and is CONSTANT to four significant
      figures across lanes and across separate runs — that rules out random
      link noise and points at a systematic datapath width/alignment error,
      not at the Si5344 or the loopback modules. Earlier notes in this file
      blamed the Si5344 GT reference outputs; that is disproven —
      `0x000E status = 0x2F` shows the Si5344 is free-running on its 48 MHz
      XTAL with inputs disabled and all outputs disabled
      (`0x0102 OUTALL_DISABLE_LOW = 0x01`), so it is not the GT refclock
      source; the GT refclocks come from the `Bank*_GT_REFCLK` diff ports at
      156.25 MHz. Next step is to check the 80-bit fabric interface
      (`hdl/gt_prbs_quad.sv` `DATA_WIDTH=80`) against the `gt_quad_base`
      connection in `scripts/bd_system.tcl` before touching any RTL.
- [ ] **DDR TC-04 full test (key 3) — needs a longer runner budget** —
      all six 16 MiB walking-ones/zeros/checkerboard windows on DDR_CH_1/2 and
      DDR_LOW_1 PASS; the run was cut off by the 150 s runner timeout during
      the 64 MiB aggregate random phase (the test needs ~175 s for the full
      sweep). Re-run with `--timeout 300` to get a verdict. No mismatch and no
      A72 SError observed.
- [ ] **eMMC TC-06 (key 6) — NO VERDICT YET; TC-06 write coverage is still 0%.**
      The test was wired up, builds, links, and runs on hardware, but it cannot
      prove anything about the physical device. Two conclusions made earlier in
      bring-up were WRONG and are corrected here:
      1. *"The eMMC is physically present and initialises: card init PASS
         (type 5, ver 4)"* — **false positive.** `XCVP1202` reports
         `HC_Version = 2`, which **is** `XSDPS_HC_SPEC_V3 (0x0002)`, and
         `Host_Caps = 0x75ECC881` has `(Host_Caps & XSDPS_CAPS_SLOT_TYPE_MASK)
         == XSDPS_CAPS_EMB_SLOT (0x40000000)`. Both conditions of the
         embedded-slot shortcut in `XSdPs_IdentifyCard()` are therefore true,
         so the driver sets `CardType = XSDPS_CHIP_EMMC` and returns having
         sent **no CMD0 and no CMD1 at all**. The PASS only says the hard-wired
         MIO strap says "an embedded slot exists". `test_emmc.c` now prints
         this explicitly so it can never be misread again.
      2. *"ExtCSD fails with a contradictory 0x01 that the driver's remap
         logic cannot produce"* — **resolved.** `0x01` is plain `XST_FAILURE`,
         and `XSdPs_Get_Mmc_ExtCsd()` collapses every failure to it. `0x01` can
         only come from the `Xil_WaitForEvents()` timeout branch in
         `XSdPs_CmdTransfer()`; the command-completion branch returns the raw
         error register and remaps a CT-only value to `XSDPS_CT_ERROR (2)`, so
         it can never yield 1. Meaning: the host saw **no interrupt whatsoever**
         within the 10,000,000-count timeout. The CMD8 exchange never completed
         on the bus.
      Every real transfer fails the same way. ExtCSD (CMD8) fails, and the
      scratch read (`read original`) fails identically — `card init` PASS is
      the only green line and it is not evidence. The eMMC block is **NOT
      PROVEN** in either direction: the driver never issues a single command
      that reaches the silicon, so there is no data on whether a device is
      populated. `--keys 6` takes ~124 s for the test alone because each
      failing transfer burns the full timeout; this is not a hang.
- [ ] **eMMC root cause — MEASURED, and it is not what was first assumed.**
      `DumpRaw()` now prints the live registers and the result contradicts the
      source-level hypothesis. On hardware:
      `POWER_CTRL=0x0F (pwr=1, hw_rst=0) PRES_STATE=0x1FFF0001
      NORM_INTR=0x0000 ERR_INTR=0x0000`.
      * So the earlier "bus is left unpowered / card held in reset" theory is
        **disproven** — `XSdPs_ResetConfig()` does call
        `XSdPs_EnableBusPower()`, bus power is on and the HW reset is deasserted.
      * `PRES_STATE` reads `CARD_INSRT` **and** `CARD_STABLE` set, with
        `DAT3:0 = 0xF`, `DAT7:4 = 0xF` and `CMD` all idle high. That is what a
        **populated and powered** device looks like; an empty socket would not
        show stable, pulled-up lines. This is real (if indirect) evidence an
        eMMC **is** fitted — the first hardware evidence in either direction.
      * `ERR_INTR = 0x0000` with `NORM_INTR = 0x0000` is the decisive pair: the
        host latched **no error at all** and **no command completion**. The
        command was issued, the bus was powered, and nothing ever came back.
      * Remaining suspect, now **verified at binary level** rather than
        assumed: `VERSAL_NET` is **not defined** in the BSP that produced
        `libxil.a`. Proof: `nm libxil.a(xsdps_options.c.obj)` shows an
        *undefined reference to* `XSdPs_SetTapDelay` and **no** reference to
        `XSDPS_PHYCTRLREG1_OFFSET (0x270)` in `XSdPs_Change_ClkFreq()` — i.e.
        the `#ifndef VERSAL_NET` branch was the one compiled. That branch calls
        the generic `XSdPs_SetTapDelay()` (SD-card-oriented tap helpers) instead
        of the Versal PHY path that programs `PHYCTRLREG1` ITAP/OTAP + strobe
        select for the non-SD case. A Versal Premium `xcvp1202` eMMC PHY driven
        with SD-card tap values is exactly the "issued command, bus powered, no
        response, no error bit" signature measured above.
        **Caveat, and it matters:** `VERSAL_NET` gates the driver *inside*
        `libxil.a`, which is prebuilt — adding `-DVERSAL_NET` to the app's
        `UserConfig.cmake` will **not** change `XSdPs_Change_ClkFreq()`. The
        BSP must be rebuilt with the define (Vitis platform/BSP setting), which
        is why the earlier throwaway BSP regeneration did not fix it either.
        Until the BSP is rebuilt, this cannot be tested from the app side.
      Next step: add `VERSAL_NET` to `USER_COMPILE_DEFINITIONS` (and confirm the
      driver's `VERSAL_NET`-gated eMMC paths, e.g. `IDENTIFY`/HS400 tap tables,
      compile in), rebuild and re-run `--keys 6`. Do **not** conclude "no eMMC
      fitted" — the evidence now points to a device present with a mis-configured
      PHY.
- [ ] **Board runs hot under sustained DDR load — thermal guard engaged** —
      idle ~61 C; DDR test crossed 85 C throttle, guard quiesced TCP perf and
      asserted FPGA logic reset; die remained ~99 C after the test. Needs
      heatsink/airflow check before long DDR/PRBS runs.
- [ ] **GTM206 (key b)** — reports INFO only: uses `gtwiz_versal`, no AXI-Lite
      control path, PRBS self-test not software-controllable on that quad.
      No further action unless a software path is added.
- [x] **USB xHCI port report (key 5)** — PASS with new CAPLENGTH/HCSPARAMS1
      derived port scan.

## Resolved in source (2026-12-16)

- **GT master/PLL resets and status unconnected** — `scripts/bd_system.tcl`
  drives `ch*_txmstreset`, `ch*_rxmstreset`, `ch*_txmstdatapathreset`,
  `ch*_rxmstdatapathreset`, `hsclk{0,1}_{l,r}pllreset` from `per_reset`,
  asserts `ch*_{tx,rx}userrdy` from `~per_reset`, and wires `gtpowergood`,
  LCPLL/RPLL lock, `tx/rxresetdone` and `tx/rxmstresetdone` into
  `gt_prbs_quad` status registers.
- **PRBS logic clocked from recovered clocks** — `gt_prbs31` and
  `gt_prbs_quad` control/snapshot logic use asynchronous resets so reset is
  not lost while `txusrclk`/`rxusrclk` are stopped; reset release is sequenced
  before TX/RX enable in firmware.
- **PRBS checker seeds from second word** — `gt_prbs31` now seeds the checker
  from the first word after `rx_en`; simulation passes (lock, zero errors,
  single-bit inject -> exactly +1, bit counter advances).
- **`gt_prbs_quad` AXI-Lite handshake violations** — independent AW/W capture
  with pending flags, BVALID held until BREADY, ARREADY only when idle and
  RVALID held until RREADY.
- **PRBS counters read across clock domains** — toggle request/acknowledge
  snapshot CDC freezes all four lane counters (rx domain) and TXCLK_CNT (tx
  domain); AXI reads return coherent frozen copies and SNAPSHOT reports busy
  until both domains acknowledge.
- **GT link status not reported in firmware** — `test_gt.c` waits for and
  prints pgood/lcpll/rpll/resetdone, measures TXUSRCLK via the snapshot, and
  enables TX before RX.
- **QSPI dual-die wrong bus argument** — `QspiSelectFlash()` now maps
  LOWER/UPPER/BOTH CS to `XQSPIPSU_SELECT_FLASH_BUS_LOWER/UPPER/BOTH`.
  NOTE: this fixed the CS/bus selector only; the header scan still failed
  because it searched a single die for an odd-offset magic. Superseded by the
  2026-12-17 reassembly fix described under "Open".
- **USB PORTSC wrong offset/bit layout** — `test_usb.c` reads xHCI
  CAPLENGTH/HCSPARAMS1, scans `PORTSC(n) = caplen + 0x400 + (n-1)*0x10`, and
  decodes CCS/PED/PP/speed/CSC/PRC with the standard xHCI layout.
- **DDR full-memory test / wrong failure addresses** — `test_ddr.c` runs
  TC-04 coverage over each 2 GiB controller (first/last 16 MiB with walking
  ones, walking zeros, checkerboard; 64 MiB aggregate pseudo-random across all
  three subsystems) with thermal checkpoints/progress, reports the true
  failing window address, skips the running image in DDR_CH_1, and stays
  inside the 2 GiB physical capacity (the NoC segments are mapped 4 GiB but
  only 16Gb x32 = 2 GiB is populated, so touching +2 GiB..+4 GiB causes the
  bus error / A72 SError).
- **Timing closure** — the first rebuild failed setup on `ch0_rxoutclk` in the
  PRBS RX checker (WNS -0.397 ns, TNS -101.318 ns, 455 failing endpoints; worst
  path RX data -> 80-bit popcount -> 64-bit error accumulator). The error
  counter is now a 3-stage pipeline (capture XOR, popcount, accumulate). The
  2026-12-16 rebuild then met timing: WNS +0.377 ns / TNS 0.000 / 0 failing
  setup endpoints, WHS +0.027 ns / THS 0.000 / 0 failing hold endpoints
  (`build/timing_summary.rpt`).
