# ANZVP1202SOM on-board verification — 2026-12-16

## What was run

- Reached the host serial/JTAG through the Vivado daemon namespace (the agent
  shell itself has no `/dev/ttyUSB*`). JTAG-programmed
  `release/hardware/ANZVP1202SOM_01_app.pdi` (hardware PDI 13:21, app PDI
  13:31, `Board_Test.elf` 07:35). DONE high, menu came up on `/dev/ttyUSB1`.
- Golden test order reproduced: `c` (Si5344 load) → `9` (GTY106/QSFP3) →
  `a` (GTY200/QSFP1), followed by the non-GT suite.
- Console reached with system Python + pyserial; per-key transcripts are in
  this directory (`key_*_20261216_*.log`).

## Results

| Test | Key | Result |
|---|---|---|
| IIC device map (incl. QSFP EEPROMs 0x11) | 1 | PASS |
| Si5344 load/status (462 registers, VP1202) | c | PASS |
| DDR LPDDR4, 3 regions x 4 MiB, 60.9 s | 3 | PASS |
| SPI JEDEC CS0/1/2 (Winbond 0xEF8018) | 7 | PASS |
| Power telemetry | p | PASS |
| PMBus dump | d | PASS |
| Die temperature (~73 C) | t | PASS |
| **GTY106 fabric PRBS-31 (QSFP3)** | **9** | **FAIL** |
| **GTY200 fabric PRBS-31 (QSFP1)** | **a** | **FAIL** |

GT failure detail (identical on both quads, all four lanes):

```
lane0: lock=0 bit=0x0000000000000000 err=0x0000000000000000 (+0)
lane1: lock=0 bit=0x0000000000000000 err=0x0000000000000000 (+0)
lane2: lock=0 bit=0x0000000000000000 err=0x0000000000000000 (+0)
lane3: lock=0 bit=0x0000000000000000 err=0x0000000000000000 (+0)
==== GT : FAIL (1.215 s) ====
```

Reproduced twice: before and after a POR + reprogram, with Si5344 configured
in both runs. Die temperature 71–74 C, below the 85 C thermal gate.

## Diagnostics performed

- I²C map matches the golden capture: QSFP1/2/3 EEPROMs all report identifier
  0x11, so the physical loopback modules are present and Si5344 responds.
- The new firmware is definitely running: console prints
  `running fabric PRBS-31 in external loopback` (the new `test_gt.c` string).
- GT built-in PRBS was probed directly over JTAG/AXI-Lite as an independent
  check: after setting `RX_PCS_CFG3[17]=1` (EN_CYCLECNT) and
  `TX_PCS_CFG0[31:29]=101` (TX_PMA_DATA_SEL) on both quads, and driving
  `axi_gpio_2` for PRBS31 in both external (`lpbk=0`) and near-end PMA
  (`lpbk=2`) loopback, `PRBSCYCLECNT` stayed 0 on both quads. This points to
  GT user clocks / serial data path not running in this build, not only to a
  fabric-checker algorithm fault.
- GT DRP space responds (e.g. `RX_PCS_CFG3=0x1C1D0F0F`,
  `TX_PCS_CFG0=0x42700100` before the enable writes); the AXI-Lite PRBS window
  also responds, so the fabric is mapped, not dead.
- Block-design refclk wiring checked: Serdes1 (Bank106) uses Bank106 refclk,
  Serdes2 (Bank200) uses Bank200 refclk, both 156.25 MHz from Si5344 OUT2/OUT0.
- Golden reference on the same board (`minicom.cap`) reports
  `powergood 1 LCPLL lock 1 tx_done 1 rx_done 1 TXUSRCLK 402838 kHz (64-bit)`
  and `AUTO TEST PASS`; this build uses an 80-bit @ 322.266 MHz datapath.

## Transient console wedge (recovered)

One batch run became silent after key `3`. Halting the A72 put the PC in
`Xil_SErrorHandler` (`xil_exception.c:334`). A POR pulse + reprogram restored
the menu, and the DDR test then passed cleanly in 60.9 s. This was a transient
fault state, not a reproducible DDR regression.

## Conclusion / next steps

The design boots and all non-GT tests pass on the current programmed image.
The reconstructed fabric-PRBS GT self-test still does not work: no lane locks
and no bits are received on either GTY quad, and the GT's own PRBS counters
also stay at zero. Next debug steps, in order:

1. Report GT link state from firmware (powergood / LCPLL lock / tx_done /
   rx_done / TXUSRCLK frequency) before running the PRBS test; compare against
   the golden values above.
2. Probe `ch0_txusrclk` / `ch0_rxusrclk` and `ch*_rxdata` with an ILA, or add a
   writable loopback (`ch*_loopback=2`) test to separate refclk/PLL/reset from
   the external QSFP path.
3. Review the GT quad master-reset sequence and the 64-bit(golden) vs
   80-bit(this build) datapath difference; the reset is shared between the
   transceivers and the fabric PRBS cores.
4. Only after GT lock is demonstrated should the PRBS seed/checker logic be
   revisited again.

Artifacts: per-key logs in this directory; `key_9_*`/`key_a_*` are the GT
failures, `key_3_20261216_142210.log` is the clean DDR PASS.
