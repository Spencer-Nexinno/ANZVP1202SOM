# GT Fabric PRBS Self-Test — Integration Design Notes

## Goal
Match the golden QSPI reference's GT test (`minicom.cap`): a **fabric PRBS-31**
generator/checker in the PL (NOT the GT's built-in txprbssel/rxprbssel), running
through the transceiver in external (or near-end PMA) loopback, with an
interactive menu (status / auto-test / pattern / loopback / driver / polarity /
LPM-DFE / fabric-mode / BER / clear / inject / resets / GTM-cal / quit).

## Golden reference facts (from minicom.cap)
- B106 (QSFP3) & B200 (QSFP1) are GTYP: `TXUSRCLK 402838 kHz (64-bit)` => 25.78 Gb/s.
- B206 (QSFP2) is GTM: `TXUSRCLK 161135 kHz (160-bit)` => 25.78 Gb/s (PAM4).
- Status line proves GT works on this board: `powergood 1  LCPLL lock 1  tx_done 1  rx_done 1`.
- Auto test `A`: PRBS31 external loopback 600 s, then per-lane inject
  (`inject lane N: delta ... OK`), `AUTO TEST PASS`.
- lpbk column = 0 (external loopback / normal), `mode FAB` (fabric PRBS).
- Pre-check: Si5344 responds, carrier mux 0x76 channel select, QSFP EEPROM 0x11.

## Current design state
- `gt_quad_base` (Serdes1=GTY106/QSFP3 @0xA4040000, Serdes2=GTY200/QSFP1 @0xA4080000).
- Preset `GTYP-Ethernet_25G_RAW`: TX/RX_USER_DATA_WIDTH=80, TX_INT_DATA_WIDTH=80,
  TX_LINE_RATE=25.78125 Gb/s, TX_OUTCLK_SOURCE=TXPROGDIVCLK, TXPROGDIV_FREQ=322.266 MHz.
  => fabric interface is 80-bit @ 322.266 MHz (NOT the golden 64-bit @ 402.8 MHz).
- Fabric data ports `ch*_txdata`/`ch*_rxdata` are currently UNCONNECTED in the BD.
- PRBS control pins (`ch*_txprbssel/rxprbssel/loopback/rxprbscntreset`) are exposed
  via `axi_gpio_2` @0xA4110000 (24-bit, two 12-bit groups). These drive the GT's
  BUILT-IN PRBS — the fabric approach does NOT use them (leave idle).
- GT reset: `axi_gpio_1` bit0 -> proc_sys_reset_1 -> `ch*_gtrxreset/gttxreset`.

## What exists now
- `hdl/gt_prbs31.sv` — parameterised (DATA_WIDTH) PRBS-31 generator + self-
  synchronising checker with per-lane bit/error counters and error injection.
  Verified logic: generator LFSR x^31+x^28+1 (Fibonacci, MSB serial out);
  checker seeds from first 31 bits then predicts + compares.

## Remaining integration steps (rough order)
1. **Quad wrapper** `hdl/gt_prbs_quad.sv`: instantiate 4x gt_prbs31 (lanes 0..3),
   clocked by the gt_quad_base `ch*_txusrclk` (gen) and `ch*_rxusrclk` (check).
   Note TX/RX usrclk are separate domains -> counters read across a CDC
   (or use a single-clk domain if txusrclk==rxusrclk, which they are here:
   both are the recovered 322.266 MHz, but still treat as async and add a
   simple 2-FF synchroniser / gray or handshake for counter reads).
2. **AXI-Lite control/status** — a small register map (or reuse a second
   `axi_gpio` for control + a 64-bit counter read port).  Recommended: a tiny
   AXI-Lite slave exposing per-quad:
     - CTRL   (tx_en, rx_en, clr_cnt, inject[3:0])
     - per-lane STATUS (locked) + 64-bit BIT_CNT + 64-bit ERR_CNT (4 lanes).
   Alternatively add the counters as `axi_gpio`-style GPIOs and read them in
   32-bit halves.
3. **BD integration** (`scripts/bd_system.tcl`): add the new RTL as a hier cell
   (or RTL module) inside each Serdes1/Serdes2 hierarchy, connect:
     - `ch*_txdata[79:0]` <- prbs tx_data (all 4 lanes)
     - `ch*_rxdata[79:0]` -> prbs rx_data
     - `ch*_txusrclk` / `ch*_rxusrclk` -> prbs clk
     - AXI-Lite control/status -> smartconnect (new address segment)
   For RAW 80-bit mode, `ch*_txctrl*`/`txheader` are unused (tie 0).
4. **Loopback**: keep the near-end PMA loopback via axi_gpio_2 (works without a
   physical QSFP loopback module), OR set loopback=0 for external loopback when
   a loopback module is fitted. The golden reference uses external; near-end
   PMA is a valid no-hardware substitute for bring-up.
5. **FPGA rebuild**: full synth + impl (bd_system + new RTL), regenerate PDI/XSA,
   regenerate the Vitis platform + BSP if the address map changes.
6. **Software** `apps/board_test/src/test_gt.c`: replace the built-in-PRBS
   single-shot test with the interactive menu + auto-test (BER run, inject
   per-lane delta check, status line with powergood/LCPLL-lock/txdone/rxdone/
   usrclk/CDR-lock/errors/bits/BER).  Reuse the DRP reads already working for
   status, and drive the new AXI-Lite control/status for the fabric PRBS.
7. **GTM (QSFP2)**: Serdes3 is `gtwiz_versal` (no AXI-Lite) with 160-bit @161 MHz
   fabric interface — a separate, larger effort (PAM4).  Keep reporting N/A
   until the GTYP quads pass.

## Open questions / risks
- Golden uses 64-bit @ 402.8 MHz; current preset is 80-bit @ 322.266 MHz. Both
  are 25.78 Gb/s, so fabric PRBS at DATA_WIDTH=80 works without reconfiguring
  the GTYP. (Do NOT change the preset unless matching the exact golden clock
  is required.)
- External loopback needs a physical QSFP loopback module; without one, use
  near-end PMA loopback (already wired via axi_gpio_2) for the same coverage.
- 600 s at 25.78 Gb/s = 1.55e13 bits/lane; 64-bit counters are sufficient
  (2^64 ~ 1.8e19 bits). BER floor reported by golden is <1.43e-13.
