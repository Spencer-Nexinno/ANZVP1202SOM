# TODO

Board bring-up issues.  Grouped by area; `[x]` = fixed in source, `[ ]` = open.

## Reset / GT transceivers

- [x] **QSFP2 (GTM Bank206) never leaves reset** — `Serdes3/rst_in` was fed
      from `proc_sys_reset_0/peripheral_aresetn` (active-low), but
      `INTF0_rst_all_in` is active-high, so the GTM was held in reset.  Fixed
      in `scripts/bd_system.tcl`: re-wired to `peripheral_reset` (active-high).
- [x] **Thermal-guard reset inverted** — verified NOT inverted: the
      `util_vector_logic_0` NOT gate correctly bridges the active-high GPIO
      request to the active-low `aux_reset_in` (`C_AUX_RESET_HIGH=0`).  Only
      the misleading comments in `bd_system.tcl` and `board_reset.h` were
      wrong; corrected.
- [x] **BNak200 (QSFP1) pins reversed lane order** — `constrains/ANZVP1202SOM_interfaces.xdc`
      reassigned GTYP lanes so lane0 = GTY_B200_RX3/TX3 (the transceiver
      cannot swap channels; the gtwiz channel ordering is empty).

## Constraints / build

- [x] **`build_it.tcl` placement workaround did nothing (illegal LOC)** —
      removed the `LOC GTYP_QUAD_X1Y0` override on the Serdes2 quad; the
      interface XDC already pins the quad to its real Bank200 site.

## Drivers / tests (C)

- [x] **SI5344 wrong I2C protocol** — was treated as 16-bit addressed; the
      part uses an 8-bit register address plus a page register at 0x01.
      Rewrote `Si5344_PageSelect`/`WriteReg`/`ReadReg` in `test_si5344.c` to
      8-bit offset + page select, with page caching.
- [x] **DDR regions 4 GB not 8 GB** — `lscript.ld` region lengths corrected
      from `0x200000000` to `0x100000000` (matches `bd_system.tcl`
      `-range 0x000100000000`).
- [x] **QSPI test searched "XNLZ"** — boot header ID is "XNLX"; corrected the
      magic search and messages in `test_qspi.c`.
- [x] **SPI test selected wrong chip-selects** — `XSpiPs_SetSlaveSelect()`
      takes a slave number, not a bit mask; was passing `1 << cs`.  Fixed.
- [x] **DDR test 4 MB window / no cache flush, README claimed 12 GB** —
      added `Xil_DCacheFlushRange`/`InvalidateRange` around the write/verify
      sweeps in `test_ddr.c`; README corrected to state the 4 MiB window.
- [x] **Power test: LTM4681 0x4F off-by-design still range-checked** —
      added `off_by_design` flag; 0x4F is exempt from the VOUT/VOUT_MODE
      windows in `test_power.c`.
- [x] **Ethernet: network stack never started** — new `network.c` brings up
      lwIP + GEM0 (static 192.168.1.10/24), starts the TCP perf server, and
      `Network_Poll()` pumps `xemacif_input()` + tcp timers from the menu idle
      hook.  Wired into `main.c`, `board_menu.c`, `UserConfig.cmake`.
- [x] **TPM cannot leave reset** — `PS_MIO19` (`*RST`) and `PMC_MIO44`
      (`GPIO_PP`) changed to `DIRECTION out` / `USAGE GPIO` / `OUTPUT_DATA high`
      in `bd_system.tcl`, releasing the TPM at POR.  (BSP `gpiops` driver
      still absent — software re-assert is not possible yet.)
- [x] **Transceiver test has no PRBS logic** — `test_gt.c` now implements
      PRBS-31 self-tests for QSFP1 (GTY200) and QSFP3 (GTY106) in near-end PMA
      loopback.  Two changes were required:
      1. RTL: the `ch*_txprbssel`/`ch*_rxprbssel`/`ch*_loopback`/
         `ch*_rxprbscntreset` pins of the two `gt_quad_base` cells were
         hard-tied to 0, so `bd_system.tcl` now brings them out to a new
         `axi_gpio_2` (24 bits, `0xA4110000`, split by `xlslice`).
      2. SW: `test_gt.c` drives that GPIO and reads the GTYP PRBS counters
         through the `gt_quad_base` AXI-Lite DRP window (byte offset = DRP word
         addr << 2; `CH*_PRBSERR_LSB/MSB` = 0x085c/0x085d, `CH*_PRBSCYCLECNT` =
         0x085e/0x085f, `CH*_TX_PCS_CFG0[31:29]` = TX_PMA_DATA_SEL = 3'b101).
      QSFP2 (GTM206) is `gtwiz_versal` (no AXI-Lite), so `Test_GtQspl2` reports
      `TEST_NA`.  Still needs on-board hardware validation.

## Boot / documentation

- [x] **QSPI boot README: wrong flash type + image with no application** —
      README corrected to `qspi-x8-dual_parallel` (Dual Parallel x4) and
      documents building an `apu_subsystem` PDI that carries the board-test ELF.
- [ ] **JTAG-programmed PDI fails DDR calibration on all three controllers**
      — root cause still under investigation (QSPI image passes all regions).
      Likely a PLM/CDO ordering or DDRMC init difference between the JTAG and
      QSPI flows.
