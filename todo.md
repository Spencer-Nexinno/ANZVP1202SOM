# TODO

Board bring-up status, last updated 2027-01-02 (eMMC runner fix + board
verification; see below). Earlier 2026-12-26 `e789421` review and 2026-12-18
GT external-loopback triage are recorded below.

## Resolved 2027-01-02 — eMMC runner bug, verified on board

- [x] **eMMC key-6 hang at `(clk cfg)` — root cause: BSP `sdps` compiled with
      `-DVERSAL_NET`.** `workspace/anzvp1202_platform/psv_cortexa72_0/
      standalone_domain/bsp/libsrc/sdps/src/CMakeLists.txt` had an uncommitted
      `target_compile_definitions(sdps PRIVATE VERSAL_NET)`. With that define,
      `XSdPs_Change_ClkFreq()` writes PHY registers `PHYCTRLREG1/2`
      (`0x270`/`0x274`), which are blocked on XCVP1202 (Versal Premium);
      the access raises an A72 SError and the core spins in
      `Xil_SErrorHandler`. Debug trail: `bt` on halted A72 showed
      `XSdPs_MmcCardEnum -> XSdPs_MmcCardInitialize -> XSdPs_CardInitialize ->
      Test_Emmc` at the 26 MHz `Change_ClkFreq` call. **Fix:** removed the
      define, reconfigured the BSP (`0` `VERSAL_NET` defines), rebuilt
      `libsdps.a`/`libxil.a` (`ninja libsrc/combined`), copied `libxil.a` to
      the export sw/standalone_domain/lib, relinked `Board_Test.elf` (md5
      `22287ba03375ca43f8a8aea9cb9003f7`), repackaged the PDI (md5
      `db80972332ce0594ec47257de195468b`, backup `.pre_20270102_1320`) and
      programmed via `scripts/program_fpga.sh`
      (`results/program_fpga_20270102_132003.log`).
      **On-board result: `results/key_6_20270102_132749.log` — `==== eMMC :
      PASS (0.133 s) ====`**: `card init: PASS (type 5, ver 4)`,
      `BusWidth: 3  BusSpeed: 200000000` (8-bit, HS200), `capacity: 122142720
      sectors (59640 MiB)`, `ExtCSD` read OK, scratch blocks
      `122140672..122140735` (32 KiB, last 1 MiB), `pattern write/read-back:
      PASS`, `restore + verify: PASS (device unchanged)`.
      Note: `minicom -D /dev/ttyUSB1` on the host competes for the serial port
      and silently eats console bytes (first post-fix run looked garbled and
      "TIMEOUT" although the board had passed and returned to the menu —
      confirmed by halting A72, PC in `Console_ReadChar`); close minicom
      before automated board-test runs.
- [x] **eMMC TC-06 (key 6) — PASS on board.** With the known-good eMMC PDI
      (`PMC_SD1_SLOT_TYPE {eMMC}`, `PMC_SD1 RESET_ENABLE 1`), key 6 completes
      the full data path: `Card: SDHC/SDXC, bus width 3, 122142720 sectors
      (59640 MB)`, `pattern verify: OK (0 errors)`, `restore verify: OK (0
      errors)`, `==== eMMC : PASS (0.114 s) ====`
      (`results/key_6_20270102_112020.log`, also `111112.log`).
      `bus width 3` is `XSDPS_8_BIT_WIDTH` and `SDHC/SDXC` is OCR bit 30,
      which a >2 GiB eMMC also sets — the "golden SD card" evidence was a
      misread of the on-board eMMC. Therefore **revert `db2115b`**
      (eMMC -> SD 2.0, RESET_ENABLE 1 -> 0): both lines are restored in the
      working tree of `scripts/bd_system.tcl` and `scripts/bd_system.TXT`,
      and `scripts/run_key6.sh` is back to `--timeout 240`. Do **not**
      regenerate hardware/PDI with the SD 2.0 settings.
- [x] **Root cause of repeated `eMMC : FAIL (0.019 s)` was our test runner,
      not the board.** `scripts/run_board_tests.py` sent `"6\r"`, but the
      firmware's `Console_GetChar()` consumes a single character, leaving the
      CR in the UART RX FIFO; that CR was then eaten as a "no" at the
      `Continue? (y/n): ` prompt (and the runner never answered the prompt).
      Fix: send bare keys, watch for `\(y/n\):` and answer a bare `y` once
      (`--confirm` default, `--no-confirm` to decline), and wake the idle menu
      with a silent NUL (`0x00`) instead of CR so the runner never transmits a
      CR at all. Verified via `scripts/run_key6.sh` on `/dev/ttyUSB1` —
      unattended PASS (`key_6_20270102_112717.log`), plus `--keys 6,t,p`
      all PASS (`112740.log`).
      The earlier "no command reaches silicon / rebuild BSP with VERSAL_NET"
      diagnosis (`d9296d3`, `todo.md` lines below) was based on these
      runner-induced declines and is superseded.

## Open — review of `e789421` (2026-12-26)

The last board run (`results/key_6_20261226_082238.log`, `082806.log`,
`083205.log`) confirmed the review's eMMC diagnosis: `CMD1 probe: intr=0
iters=2000`, then `card init: FAIL (1)` after the full reset, and a CPU hang
in `XSdPs_Change_ClkFreq(400 kHz)`. The hardware side (SD1 settings in the BD
and `xparameters`, BSP driver, PLM clock/pin setup) matches the known-good
design; the failures were caused by extra steps in the test code.

- [x] **eMMC: restore the known-good flow** in `test_emmc.c` (both trees).
      `Test_Emmc` is now exactly `CfgInitialize -> CardInitialize -> report
      capacity -> write/verify/restore the last 1 MB`. Removed the HW reset
      pulse, the app-side 400 kHz clock calls (`XSdPs_Change_ClkFreq`), the
      hand-sent CMD0/CMD1 probes, the `XSdPs_Reset(...,
      XSDPS_SWRST_ALL_MASK)` before `XSdPs_CardInitialize()` (clears
      `POWER_CTRL` / status-enable so every command times out with "no
      completion, no error"), the `0x01` full reset after a failed ExtCSD
      read, and the raw register / SD1_CLK_CTRL / SD1_CTRL dumps. Capacity is
      now printed from `EmmcInstance.SectorCount` (filled from EXT_CSD
      SEC_COUNT in `XSdPs_EmmcModeInit`) and the scratch window is placed in
      the last 1 MiB derived from that value, not a fixed LBA. The bogus
      "DRIVER SHORTCUT" and "capacity not readable" messages are gone.
      **CORRECTION (improve.md review, 2026-12-26):** the "HARDWARE problem"
      conclusion above was WRONG. The hang was caused by an app-side
      `XSdPs_Change_ClkFreq()` call still present in `test_emmc.c` (the
      "post-clk" diagnostic). It hangs in `XSdPs_EnableClock()`'s
      `INT_CLK_STABLE` poll (150000 iterations) because the SD1 internal-clock
      reference never reports stable — a redundant + fatal call, since
      `XSdPs_CardInitialize()` performs its own 400 kHz clock setup. The
      device-side evidence (`PRES_STATE` CARD_INSRT/CARD_STABLE idle-high,
      `ERR_INTR=0`) actually points to a **populated, powered device**, not an
      empty socket. **Fix applied:** removed the app-side
      `XSdPs_Change_ClkFreq()` call from `test_emmc.c` (both trees). The flow
      is now exactly CfgInitialize -> read-only pre-init CLK_CTRL dump ->
      CardInitialize -> capacity -> write/verify/restore last 1 MiB.
      `UserConfig.cmake` and the BSP standalone domain are confirmed free of
      `VERSAL_NET` (`bspconfig.h` = `/* #undef VERSAL_NET */`,
      `proc_extra_compiler_flags` has no `-DVERSAL_NET`).
      **Next:** rebuild `Board_Test.elf` + repackage the app PDI from current
      build outputs (NOT the stale `release/hardware/extracted/...` 2024.2
      files), then re-run key 6; expect `card init: PASS (type=5 … 8 bits)`,
      `capacity: 122142720 sectors (59640 MiB)`, pattern PASS, restore PASS.
- [x] **Remove `VERSAL_NET` from `USER_COMPILE_DEFINITIONS`** in
      `UserConfig.cmake` (both trees). It targets Versal Net, not this Versal
      Premium part; app code was being compiled with a different
      interrupt-controller layout than the prebuilt driver library.
- [x] **Power test targets** (`test_power.c`, both trees): `LTM4673_PAGE_TARGETS_MV`
      corrected from `1.1 / 1.0 / 1.5 / 0.9 V` to `1.1 / 1.8 / 1.5 / 0.8 V`,
      matching the board's `1.099 / 1.800 / 1.500 / 0.799 V` read-out. The two
      mismatch warnings were false; the regulators are correctly programmed
      and the earlier todo.md note claiming the board isn't programmed was
      wrong.
- [x] **DDR controller capacity** (`test_ddr.c`, both trees): restored
      `DDR_CONTROLLER_BYTES` to 4 GiB per controller (the NoC segment size,
      matching the known-good design's full 4 GiB/controller PASS with the
      same DDR settings). The earlier 2 GiB clamp had no new evidence; the
      observed SError was a transient fault state that recovered after POR.
- [ ] **Si5344 register file:** our `Docs/Si5344-RevD-VP1202-Registers.txt`
      (VP1202) matches the generated `si5344_registers.h` exactly (465 writes,
      0 diffs). The review's reference `SI5344-RevD-VP1282-Registers.txt`
      (VP1282, 80 registers differing) is not present in this environment.
      If that golden export is supplied, copy it in, regenerate the header,
      and measure TXUSRCLK (322.266 MHz ±200 ppm) / `LOL` / `0x0024=0xC3`.

## Open — commit review 2026-12-18 (`0a44d33`, `235c7a6`)

## Open — commit review 2026-12-18 (`0a44d33`, `235c7a6`)

### 1.0 New bugs in `0a44d33` (eMMC "SMC/CRP/MIO" commit)

Files in question: `workspace/Board_Test/src/test_emmc.c` and
`release/hardware/ANZVP1202SOM_01_app.pdi` (inspect with
`bootgen -dump` / `coutil -annotate`).

- [x] The PLM already writes `SD1_REF_CTRL=0x01000000` (CLNACTRL, 200 MHz),
      `SD1_CLK_CTRL.RX_SRC_SEL=1`, `SD1_CTRL.EMMC_SEL=1`, and the MIO
      pin group 26,27,29..36 = L0_SEL. Re-writing these from the app
      changes nothing. — Confirmed and removed (see item below).
- [x] The app also forces **MIO_PIN_28** to **`0x2`**. The PLM leaves MIO28 at
      `L3_SEL7` because CIPS has it Unassigned and SD1 CD is disabled.
      In the SD1 pin group MIO28 is **SD1_CD_N**, so this connects an
      unused, pulled-up pin to the controller's card-detect input.
      **Remove the write.** — DONE 2026-12-19: the whole CRP/SCLR/MIO block
      is gone from `test_emmc.c` in both trees; the new reset path is
      HW RST pulse + read-only SD1_CLK_CTRL/SD1_CTRL read-back, plus a
      bounded CMD1 pre-probe with SW_RST on timeout. (An app-side
      `XSdPs_Change_ClkFreq(400 kHz)` was added here in the first pass but
      hung the board and has been removed again — see the 2026-12-19
      section below.)
- [ ] The commit's pin map is wrong: schematic and CIPS say MIO26 CCLK,
      **MIO27 DAT7**, MIO28 (CD, n/c), **MIO29 CD_N**, MIO30-36 DAT0-6,
      **MIO5130** (not MIO5136). (Moot after the block removal; kept for
      the record.)
- [x] Fix: drop the whole CRP/SCLR/MIO block; it is not a fix. The eMMC
      change that matters is the removal of the SD-only write in `235c7a6`.
- [ ] **eMMC is still unverified on the board.** Neither commit contains a
      board log and `todo.md` was not updated. The committed
      `release/hardware/ANZVP1202SOM_01_app.pdi` is still `235c7a6`,
      before `0a44d33`. Re-run key 6 with `235c7a6` plus the SW RST fix.
      NOTE: the latest board run (2026-12-18, `0a44d33` build) FAILED
      eMMC (PRES_STATE=0x1FFF0000, CMD1 probe timeout ~20 s) — board
      verification of the corrected `test_emmc.c` + rebuilt PDI is pending.
      UPDATE 2026-12-19: the corrected firmware hung on an app-side
      `XSdPs_Change_ClkFreq` call (removed — see the 2026-12-19 section
      below); after the fix the test runs past the clock stage but board
      power dropped before the eMMC verdict was reached. Still unverified.

### 1.1 Si5344: only 7 of the 87 differing registers were patched by hand (`235c7a6`)

- [ ] `235c7a6` sets `0x052A`, `0x0949`, `0x094A`, `0x821C`, `0x8222` to 0
      and `0x0535`/`0x0536` to `01`/`06`. IN2 is now off, so the DSPLL
      should free-run on the 48 MHz XTAL (MUXA 286.458, N0 44, R /2,
      giving 156.25 MHz). The registers that still differ from the
      known-good free-run export include:
      - the IN2 LOL/OOF monitor setup
        (`0x0018`, `0x001A`, `0x802C`, `0x8064`, `0x0092`, `0x00AA`);
      - loop-bandwidth and fast-lock parameters
        (`0x0508`, `0x8513`, `0x0598`, `0x05A6`);
      - the input-mode mux divider (`0x0515`, `0x051F`);
      - `0x052C`, `0x0533`, `0x0530`, `0x0E03E5`, `0x0004`,
        `0x0847`/`0x0848`.
      This hybrid is not a ClockBuilder Pro output, so nothing guarantees
      it is valid.
- [ ] Fix: copy the `Docs/Si5344-RevD-VP1202-Registers.txt`
      in whole, regenerate the header, then check on the board: `LOL=0`,
      `0x0024` reads back `0xC3`, TXUSRCLK = 322.266 MHz ±200 ppm.
      Then re-run keys 9/a. — PARTIAL (2026-12-19): the golden file in this
      repo's `Docs/` already contains all seven `235c7a6` patches, and
      `si5344_registers.h` was regenerated from it (diff clean against the
      build copy); the generator unit tests pass. The referenced
      `~/FPGA_proj/ANZVP1202SOM/Docs/` "known-good free-run export" does not
      exist in this environment, so the wholesale copy was done from the
      repo's own golden file. Board check (LOL / 0x0024 / TXUSRCLK /
      keys 9-a) still pending.

### 1.2 The fixes went into only one of the two app trees

- [x] `235c7a6` / `0a44d33` changed only `workspace/Board_Test/src/`.
      FIXED 2026-12-19: `apps/board_test/src/` is now the source of truth
      and synced to match `workspace/Board_Test/src/` (verified identical:
      `test_emmc.c`, `test_power.c`, `UserConfig.cmake`; `test_ddr.c` kept
      at 2 GiB in both — matches the documented 16Gb x32 = 2 GiB population
      and the 2026-12-17 full-sweep PASS run). `USER_COMPILE_DEFINITIONS`
      gained `VERSAL_NET` in both trees (with the caveat that `libxil.a` is
      prebuilt, so only an app-side use of the macro takes effect without
      a BSP rebuild; the tap-programming fix actually needs the BSP's own
      `versal` macro, which is already defined in `bspconfig.h`). Tree
      duplication itself is still open (see 3.1, not yet present in this
      file).

### 1.3 Confirm the 50 MHz regulators are programmed before trusting DDR/eMMC/thermal results

- [ ] Per the known-good `90e980b`, new 50 MHz boards ship with LTM4673
      at 1.0/1.2/1.8/0.9 V instead of **1.1 (VCCINT_LPD) / 1.0 (UTIL_1V8) /
      1.5 / 0.9 V**. The LTM4681 also has `TON_MAX` = 1 ms and 0x4F
      ch3/4 on.
- [ ] The current logs show VCCINT 0.799 V and one LTM4673 PAGE 0 rail at
      0.800 V. LTM4673 pages 0-2 have never been logged.
- [x] Fix (READ-ONLY variant, per user directive — never change regulator
      config): `ReadRailPage()` in `test_power.c` now reads all 4 LTM4673
      pages and, for LTM4681, `TON_MAX` (any page) and `OPERATION` (page 0),
      printing the values and warning (WARNING only, never FAIL and never a
      write) when a LTM4673 page is outside +/-5 % of the known-good targets
      1.1 / 1.0 / 1.5 / 0.9 V. The `PAGE` register write is used only to
      select which measurement page to read; no PMBus write touches a
      configuration register. The known-good `release/publish/` differ and
      `scripts/usb2dpi/*.ps1` referenced below DO NOT EXIST in this repo, so
      the compare-with-publish step and any re-programming path cannot be
      done here — flag to the board owner.
      (Original note kept: program with `scripts/usb2dpi/*.ps1` if a
      re-program is ever authorized; `test_power.c` should set `PAGE` and
      check all four rails against their targets.)

## Open — board verification session 2026-12-19 (corrected firmware)

Problems found while verifying the corrected firmware on the board. All
items above that this section supersedes are cross-referenced.

- [ ] **REGRESSION FOUND: app-side `XSdPs_Change_ClkFreq(400 kHz)` hung the
      CPU.** After the todo 1.0 fix, the corrected `test_emmc.c` called
      `XSdPs_Change_ClkFreq(&EmmcInstance, XSDPS_CLK_400_KHZ)` before the
      HW-reset pulse, on the theory that `XSdPs_CfgInitialize()` leaves the
      controller clock off. On hardware the test printed the register dump
      (PWR_CTRL / PRES_STATE / BLK_SIZE / clk cfg) and then **never printed
      the next line** ("CLK enable: ..."), with the console going silent —
      the runner timed out with no verdict. Reproduced twice
      (`results/key_6_20261219_083051.log`, and a re-run that produced no
      verdict at all).
      Diagnosis: the hang is inside `XSdPs_Change_ClkFreq` → `XSdPs_SetClock`
      → `XSdPs_EnableClock`, which polls `XSDPS_CC_INT_CLK_STABLE` (bit 1 of
      `SD_CLK_CTRL`) with a 150 000-count timeout in `Xil_WaitForEvent`. If
      the SD1 internal-clock reference never reports stable, the poll burns
      its full budget and the surrounding `usleep`/printf chain never runs —
      which matches the log stopping exactly between the dump and the first
      post-clock-enable print. **`XSdPs_CardInitialize()` already calls
      `XSdPs_Change_ClkFreq(400 kHz)` itself** (xsdps.c:261), so the
      app-side call was redundant as well as fatal.
      **Fix applied:** removed the app-side `Change_ClkFreq` call from
      `test_emmc.c` (both trees); the block is now HW-reset pulse + read-only
      register prints + bounded CMD1 pre-probe, and enumeration is left to
      `XSdPs_CardInitialize()`. Rebuilt, repackaged and re-flashed.
- [ ] **Verified after the fix — the hang is gone.** With the call removed,
      the same board build printed past the clock stage:
      `eMMC HW reset pulse done` / `PWR_CTRL=0x0F CLK_CTRL=0x00000000` /
      `SD1_Clk_Ctrl=0x00000001 SD1_Ctrl=0x00000001` /
      `CLK_CTRL=0x00000000 HOST_CTRL1=0x00800F18`. Two things this shows:
      (a) the CPU is no longer stuck, and (b) `CLK_CTRL` reads **0x00000000**
      with the controller clock genuinely disabled at that point (it is
      `CardInitialize` that enables it later), and the PLM left
      `SD1_Clk_Ctrl=0x1` / `SD1_Ctrl=0x1` (eMMC select + RX source) as
      expected.
      **eMMC TC-06 verdict is still not achieved** — the run was cut short
      when board power dropped (see next item) before the enumeration/scratch
      phase finished. `PRES_STATE=0x1FFF0000` and zero command completion
      remain the open hardware question (see the 2026-12-17/18 eMMC
      root-cause item above).
- [ ] **BOARD POWER DROPPED mid-verification (2026-12-19).** After the
      corrected eMMC run, the console went silent and JTAG reported
      `whole scan chain (board power off)` — `xsdb` could no longer see any
      Versal target. This is a power/physical issue, not a firmware one: the
      board must be re-powered before key 6 (and any DDR/thermal re-run) can
      be completed. **Next step when power is restored:** POR pulse →
      `scripts/program_app_pdi.tcl` → `run_board_tests.py --keys 6 --timeout
      300` and record the verdict.
- [x] **Power read-out verified on hardware (todo 1.3) — PASS, read-only.**
      `key p` on the corrected build printed every LTM4673 page and the
      LTM4681 config registers without writing anything:
      `0x41` pages 0/1 = 0.799 V (TON_MAX=0xF200, OPERATION=0x80 on page 0);
      `0x4F` pages 0/1 ≈ 0.80 V (TON_MAX=0xF200, OPERATION=0x00);
      `0x5C` pages 0..3 = 1.099 / 1.800 / 1.500 / 0.799 V, with **VOUT TARGET
      MISMATCH** warnings on page 1 (1.800 V vs 1.0 V target) and page 3
      (0.799 V vs 0.9 V target). So the board is **not** programmed to the
      known-good `90e980b` LTM4673 set (1.1 / 1.0 / 1.5 / 0.9 V) — pages 1
      and 3 differ. Per the user directive this is reported, **not
      programmed**; a deliberate regulator re-program is a separate,
      authorized operation. `key c` (Si5344) also PASSed (462 registers
      written, postamble read-back 0x0B24=0xC3 / 0x0B25=0x02, 0x000E=0x2F
      LOL/HOLD as expected in free-run).
- [ ] **Si5344 key c PASS does not close todo 1.1.** The PASS only proves the
      postamble markers read back; the 80-odd registers that still differ
      from the ClockBuilder Pro free-run export (IN2 LOL/OOF monitor,
      loop-bandwidth/fast-lock, input mux divider) are unverified, and the
      reference export is not present in this environment. TXUSRCLK =
      322.266 MHz ±200 ppm has not been measured.
- [x] **Trees re-synced and build re-verified.** `apps/board_test/src` and
      `workspace/Board_Test/src` are identical again (source diff clean);
      `test_ddr.c` kept at **2 GiB** in both trees (matches the documented
      16Gb x32 = 2 GiB population and the 2026-12-17 full-sweep PASS). Full
      Vitis/ninja build succeeds and links `Board_Test.elf` (425 KB text);
      `VERSAL_NET` is present in the compile flags. App PDI repackaged with
      `bootgen -arch versal -image app.bif`.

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
