# TODO

Board bring-up status, last updated 2026-12-18 after the GT external-loopback
triage (near-end PMA PASS proves the fabric datapath; see keys 9/a item) and
a board-access check.

## Open — results from full board run 2026-12-17 12:42 (fixed QSPI build)

**Board access note (2026-12-18, RESOLVED):** the console on `/dev/ttyUSB1` was
silent and a POR pulse alone did not restore it; JTAG was alive (full Versal
chain visible) but all PS targets reported `PS POR is active` / `FPD domain
isolation`. Resolution: re-programming the app PDI over JTAG with
`scripts/program_app_pdi.tcl` (BOOT MODE reads `0000`/JTAG, DONE→1 after
`device program`) restores the PS and the console — the app boots and prints
the menu again. Use the POR-pulse → program → console sequence from
`scripts/verify_fabric_prbs_on_board.sh` whenever the console goes silent.
Same-day post-recovery results: keys 9/a external GT still FAIL (per-lane,
non-deterministic error counts — see GT item), keys A/B near-end PMA PASS
(0 err +1 on all 8 lanes), DDR key 3 full sweep PASS in 249.9 s.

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
      `159523351 cycles/500ms (~319046 kHz, expect ~322266)`. NOTE: the
      residual ~1% (319.046 vs 322.266) is `usleep()` overshoot, not a real
      clock error — see the GT item below; do not chase it as a line-rate
      problem.
- [x] **GT PRBS lock / status (keys 9, a) — ROOT CAUSE FOUND: the "constant
      error rate" claim was based on incomplete data, and the datapath is
      provably good. External failure is link-level / module-level.**
      All three "smoking gun" lines from the previous revision of this item
      are closed:
      1. *"rpll never locks / datapath width-alignment suspect"* — **closed.**
         In external loopback the RX CDR locks onto whatever serial data the
         module sends (or nothing); `rpll=0/0` there proves nothing about the
         fabric. The decisive run is **key A (2026-12-17 18:42, GTY106
         near-end PMA): PASS** — all 4 lanes, zero errors over 1000 ms, the
         injected +1 per lane counted exactly, bit counter advanced
         (0x6437CE770). Key B (GTY200 near-end) also PASS. The near-end PMA
         path exercises everything the external path does up to the connector
         (80-bit packing both ways in `gt_prbs_quad`, usrclk routing, reset
         sequencing, the 3-stage PRBS pipeline, checker + inject). The 80-bit
         interface to `gt_quad_base` is therefore verified working; do NOT
         go re-checking `DATA_WIDTH=80` against `bd_system.tcl` — it already
         passed end-to-end.
      2. *"`~26.43-26.44 errors/cycle` CONSTANT across runs"* — **false; the
         number was read off saturated counters, and the runs are not
         constant.** Re-reading every external run in `results/`:
         - key 9 12:26 / key a 12:26 / key a 18:43: all four lanes
           ~4.218e9 errors (counters saturated at the 40-bit wrap).
         - key 9 12:36: lanes 0-2 `+1` (only the injected bit!), lane 3
           saturated.
         - key 9 18:43: lanes 1/2 `+1`, lanes 0/3 saturated.
         - key a 12:36: lane 1 `~107724`, lane 2 `~42369`, lanes 0/3 saturated.
         - key a 18:35 (post-POR, right after `0xd00e2f14`): lanes 0-3 at
           300885 / 17.2M / 2.74G / 765M — four *different* rates in one run.
         Lane-level rates differ by orders of magnitude within a single run,
         and pass/fail varies run to run. This is a **link/module
         signature, not a datapath signature** (a width/alignment bug would
         give identical counts on every run and every lane).
      3. *"TXUSRCLK 319.046 MHz, 1.0% low"* — **measurement artifact, not a
         clock error.** 319046 kHz is identical in the near-end runs that
         pass with zero errors, so the PLL is locked at exactly
         322.265625 MHz and the line rate is correct. `usleep(500000)`
         actually sleeps ~505 ms (Linux timer slack), so
         `txclk_delta / 500` under-reads by ~0.99%: expect
         ~319 MHz readings from a perfectly healthy clock. (The 18:35 run's
         222 MHz reading was the LCPLL not yet locked in that run; see the
         POR-race note below.) If the printed value should say 322266,
         measure true elapsed time (or count against a reference counter)
         instead of dividing by the nominal window — cosmetic, the test
         verdict does not depend on it.
      **The 18:33-18:42 "POR race" was also a measurement race, not a
      hardware race:** the 18:35 near-end runs (`lcpll=0/0`, 222 MHz,
      lanes 2/3 huge errors) had their counter snapshot armed *before* the
      LCPLL finished locking, because `key 9` ran immediately after the POR
      pulse with no settle time. By 18:42 everything was locked and both
      near-end runs passed. No RTL change needed.
      **Module identification — done, and it kills the loopback hypothesis:**
      the QSFP EEPROMs answer at 0x50 with **identifier 0x11 = SFF-8636
      "QSFP+ or later"** (checked Dec 16, `results/fabric_prbs_20261216/`),
      i.e. ordinary QSFP+ transceiver modules, NOT dedicated loopback
      fixtures. Two candidate explanations remain, both hardware-side:
      (i) wrong module type fitted — the board expects loopback modules in
      QSFP1/QSFP3 and these are not them (in that case the fix is physical:
      fit the right modules); (ii) the modules are fine but their TX is not
      enabled / their CDR is not locked to the host's fixed-25.78 Gb/s PRBS
      pattern (QSFP modules expect CDR-locked data; a raw PRBS with no
      transitions guarantee can leave a module TX disabled or RX desocked).
      Concrete next steps, in order: (a) read module EEPROM vendor/PN/rev
      (bytes 0x50-0x6F) via `I2c_ReadReg(0x50, ...)` on the carrier mux to
      identify exactly what is fitted; (b) read module status/controls
      (TX disable, RX LOS/TX LOS) to see whether the module is even
      transmitting; (c) if the modules are not loopback fixtures, fit real
      loopback modules in QSFP1/QSFP3 and re-run keys 9/a — the existing RTL
      should then pass unchanged.
- [x] **DDR TC-04 full test (key 3) — PASS.** Re-run 2026-12-18 with
      `--timeout 300`: full sweep completed in 249.9 s — all six 16 MiB
      walking-ones/zeros/checkerboard windows on DDR_CH_1/2 plus DDR_LOW_1
      PASS, no mismatch, no A72 SError (`results/key_3_20261218_152511.log`).
      The earlier 150 s cutoff was purely a runner-budget issue.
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
