# ANZVP1202SOM Board Bring-Up and Vivado Design Requirements

## 1. Scope

This document defines the Vivado hardware design and board-level bring-up
acceptance tests for the ANZVP1202SOM system-on-module and carrier board.
The Vivado design shall provide the programmable-logic interfaces and Versal
Processing System configuration required by the board test application.

Reference schematics:

- `Docs/ANZVP1202SOM-20260811.pdf`
- `Docs/ANZVP1202CARRIER_0811.pdf`
- `Docs/I2C_BUS.xlsx`
- `constrains/ANZVP1202SOM_interfaces.xdc`

## 2. Target Platform

| Item | Requirement |
|---|---|
| SOM | ANZVP1202SOM |
| Carrier | ANZVP1202 carrier |
| FPGA | AMD Versal Premium XCVP1202 |
| Part | `xcvp1202-vsva2785-1MP-i-S` |
| Vivado | 2026.1 or later compatible 2026 release |
| Target language | Verilog |
| Top RTL module | `ANZVP1202SOM_top` |

The Vivado project shall target the three-LPDDR4, PS peripheral, PL GPIO, PL
UART, GTY, and available PS/PL clocking resources required for board test.

## 3. Vivado Design Requirements

### FR-01 Device and project

- FR-01.1: Recreate the project from `scripts/build_it.tcl` without manual
  IP Integrator configuration.
- FR-01.2: Recreate `bd_system` from `scripts/bd_system.tcl`.
- FR-01.3: Configure `ANZVP1202SOM_top` as the synthesis and implementation
  top.
- FR-01.4: The build shall not depend on untracked local project files.

### FR-02 Processing System

- FR-02.1: Configure PMC I2C0 on PMC_MIO46/47 for LTM4673Y, LTM4681Y,
  SI5344, LPDDR4 clock devices, and other PMC-I2C peripherals identified by
  `I2C_BUS.xlsx`.
- FR-02.2: Configure the PS interfaces needed by the board test application:
  GEM0 RGMII, USB 2.0, SD/eMMC, SPI0, UART0, QSPI, and TPM where supported
  by the SOM/Versal configuration.
- FR-02.3: MIO assignments shall match the carrier schematic. Unassigned MIO
  functions shall remain explicitly disabled or documented.
- FR-02.4: The GEM0 MDIO interface shall use PS MIO24/25. Ethernet RGMII shall
  use LPD MIO0-11.
- FR-02.5: SPI0 shall use LPD MIO12-17 with SS0 through SS2.
- FR-02.6: FT4232 channel B console UART0 shall use PMC MIO42/43 when the
  schematic mapping confirms the pins.
- FR-02.7: USB3320 ULPI connectivity shall use PMC MIO13-25.
- FR-02.8: SD1/eMMC shall use PMC MIO26-36 and MIO51 as `8-bit SD/eMMC`.
- FR-02.9: Configure the SI5344B-D-GMR using the Rev-D VP1202 register image
  in `Docs/Si5344-RevD-VP1202-Registers.txt`. Treat that file as the
  authoritative device configuration; do not substitute a partial or
  independently hard-coded register list.

### FR-03 LPDDR4

- FR-03.1: Configure three independent LPDDR4 controller/NOC groups.
- FR-03.2: Configure six LPDDR4 rank/channel interfaces:
  `TRIP1_CH0/CH1`, `TRIP2_CH0/CH1`, and `TRIP3_CH0/CH1`.
- FR-03.3: Add the three 200 MHz differential reference clocks
  `LPDDR4_CLK1`, `LPDDR4_CLK2`, and `LPDDR4_CLK3`.
- FR-03.4: Preserve all LPDDR4 pin constraints and NOC routing generated for
  this part/package.
- FR-03.5: Export device memory information in the generated XSA.

### FR-04 GTY/QSFP

- FR-04.1: Implement three GTY quad groups for QSFP1, QSFP2, and QSFP3:
  - QSFP1: Bank 200, SI5344 OUT0, 156.25 MHz, 4 lanes
  - QSFP2: Bank 206, SI5344 OUT1, 156.25 MHz, 4 lanes
  - QSFP3: Bank 106, SI5344 OUT2, 156.25 MHz, 4 lanes
- FR-04.2: Expose each 4-lane GT serial interface at the top level.
- FR-04.3: Expose the corresponding differential GT reference clocks.
- FR-04.4: Configure GT transceivers as Ethernet 25G RAW or their documented
  board-test equivalent.
- FR-04.5: No GT lane may be left accidentally unconnected.

### FR-05 PL interfaces

- FR-05.1: Four PL GPIO signals shall be routed as bidirectional GPIO and
  constrained to the 4-pin DIP switch header.
- FR-05.2: An AXI UARTLite shall provide the carrier PL UART with RX on U33
  and TX on T33.
- FR-05.3: Add AXI interrupt/control infrastructure only where needed by the
  board test or GT IP.
- FR-05.4: The default Vivado clock shall be 100 MHz where supplied to AXI
  UARTLite and GPIO IP.

## 4. Board Bring-Up Test Requirements

### TC-01 I2C device detection

- Read every device listed in `I2C_BUS.xlsx` using the configured PMC or PS
  I2C controller.
- Record bus number, address, device name, and read/write result.
- PASS: every expected device responds and no unexpected NACK remains.

### TC-02 Power and temperature

- Read Versal SysMon temperature and voltage sensors.
- Until the thermal solution is qualified, sample the SysMon junction
  temperature continuously at 60-second intervals and retain a CSV log with
  the current and maximum sampled temperature.
- The temperature monitor shall issue configurable warning and critical
  messages.
- Thermal protection (supersedes the earlier "monitor only" rule, see
  TC-02.1): when the junction temperature reaches the configurable throttle
  threshold (default 85 °C, confirmed by two consecutive samples) the ARM
  shall assert the block-design reset request so the programmable logic is
  held in reset and its dynamic load is shed. Board power shall not be
  modified - no PMBus rail shutdown and no `PM_PL_POWER_DOWN` - and the
  always-on domain (PS, PL console UART, AXI interconnect, GPIO control
  registers) shall stay alive so the ARM keeps the console and can always
  release the reset.
- Release shall be automatic: the request is dropped only after the junction
  temperature has stayed strictly below the configurable recovery threshold
  (default 60 °C) for six consecutive samples, and the application may then
  resume the paused work.
- Read LTM4673Y and LTM4681Y voltage and current telemetry through
  PMC I2C0 on PMC_MIO46/47.
- PASS: all rails are within the schematic/datasheet limits and junction
  temperature is below the device maximum for the operating mode.
- PASS: no power-monitor communication error is reported.

### TC-02.1 ARM-controlled PL reset block

- The block design provides the reset block the thermal protection relies on:
  `axi_gpio_1` bit 0 (AXI4-Lite, `0xA410_0000`, always-on reset domain) feeds
  `util_vector_logic_0` (NOT) into `proc_sys_reset_1/aux_reset_in`;
  `proc_sys_reset_1/peripheral_reset` drives the `per_reset` pin of the GTY
  serdes hierarchies, which fans out to every `ch*_gtrxreset` /
  `ch*_gttxreset` lane reset of `gt_quad_base_0`.
- The GPIO powers up as 0, so `aux_reset_in` is de-asserted and the fabric
  boots exactly as before; the reset is only ever applied by firmware.
- `proc_sys_reset_1` is clocked by `clk_wizard_0/clk_out1`, uses
  `CIPS_0/pl0_resetn` as `ext_reset_in` and `clk_wizard_0/locked` as
  `dcm_locked`, so a dropped MMCM lock also holds the switchable domain in
  reset.
- PASS: driving `axi_gpio_1` bit 0 high and low resets and re-releases the
  transceiver lanes while the PS UART console and AXI access to the control
  registers remain usable.

### TC-03 Clock verification

- Verify that each LPDDR4 reference clock returns 200 MHz where test equipment
  can observe the output.
- Program the SI5344B-D-GMR from
  `Docs/Si5344-RevD-VP1202-Registers.txt`, the ClockBuilder Pro Rev-D
  configuration for VP1202. Process its address/data records in file order,
  ignoring comments and the CSV header.
- Preserve the file's complete programming sequence, including all
  configuration preamble and postamble writes. Apply the documented 300 ms
  delay after the preamble and before the configuration-register writes.
- Verify that the programmed output mapping agrees with the board connections:
  - OUT0: 156.25 MHz
  - OUT1: 156.25 MHz
  - OUT2: 156.25 MHz
- PASS: the SI5344 device ID is readable, configuration completes using the
  supplied register image and required delay/sequence, and all enabled outputs
  are at the specified frequencies.

### TC-04 LPDDR4 verification

- Initialize and train all three LPDDR4 memory subsystems.
- Test the first and last 16 MB of each controller using walking ones, walking
  zeros, and checkerboard patterns.
- Test a 64 MB aggregate random pattern across all enabled subsystems.
- PASS: training completes, data has no mismatch, ECC reports no error, and no
  controller error flag is active.

### TC-05 QSPI flash verification

- Detect both dual-parallel QSPI devices and validate JEDEC manufacturer/device
  IDs.
- Save, erase, write, read back, compare, and restore a test pattern in the first
  sector, last sector, and selected random sectors.
- Verify that the boot-image header and available checksum/signature are valid.
- PASS: both devices are detected; read/write/restoration succeeds; and a valid
  FPGA boot image is readable. Optional boot-image download and reboot may be
  used as a separate pass/fail item.

### TC-06 eMMC verification

- Initialize the 8-bit SD1/eMMC interface.
- Read identity/capacity and create a temporary test area.
- Write and read back deterministic data and measure throughput.
- PASS: the device is detected, capacity is correct, data matches exactly, and
  throughput meets the project minimum agreed during bring-up.

### TC-07 TPM verification

- Detect TPM over I2C/SPI as implemented by the board.
- Read vendor and capability information.
- Execute a basic random-number-generation command.
- PASS: capability and random-number operations complete successfully.

### TC-08 Ethernet verification

- Detect the RGMII PHY and validate PHY ID.
- With a DHCP server available, obtain and report a dynamic IPv4 address.
- For a direct board-to-laptop cable without a switch or DHCP server, configure
  the board with `192.168.1.10/24` and the laptop with `192.168.1.100/24`;
  do not configure a gateway.
- Verify bidirectional traffic using host `ping` and a TCP performance client
  connecting to the board's port 5001.
- PASS: Ethernet link is established and the direct-link ping and TCP test
  complete without packet errors. DHCP is a separate optional pass condition.

### TC-09 USB verification

- Enumerate a USB 2.0 flash drive through the USB3320/ULPI interface.
- Mount a filesystem and create, write, read back, and delete a test file.
- PASS: enumeration and file operations succeed with no data mismatch.

### TC-10 PL GPIO verification

- Read all four DIP-switch inputs through AXI GPIO.
- Change switch states and readback after debounce.
- PASS: all 4-bit states match the measured physical switch position.

### TC-11 GTY transceiver verification

- Configure all 12 QSFP GT lanes.
- Enable internal serial loopback.
- Run PRBS31 traffic for a configurable validation interval.
- Record channel lock, BER, and available 2D-eye margin.
- PASS: channel lock is achieved and BER equals zero for the validation window.
- PASS: 2D-eye measurement provides margin above the system acceptance threshold.

### TC-12 UART verification

- Console UART0: use FT4232 channel B at 115200 baud, 8 data bits, no parity,
  and 1 stop bit.
- Carrier AXI UARTLite: use FT4232 channel C or the equivalent loopback
  interface.
- PASS: transmit and receive data without corruption.

### TC-13 SPI flash verification

- Detect and access the three W25Q128JW devices on LPD MIO12-17:
  `SS0`, `SS1`, and `SS2`.
- PASS: each device ID is valid and read/write test data passes.

## 5. Build and Acceptance Requirements

- The repository build script shall create or update:
  `build/ANZVP1202SOM_01/ANZVP1202SOM_01.xpr`.
- Synthesis shall complete with no source, block-design, or constraint errors.
- Implementation shall complete and generate a PDI.
- The fixed and included-bit XSA shall be exported to
  `release/hardware/ANZVP1202SOM_01.xsa`.
- Timing and board-validation failures shall be reported in the build logs.
- Board-dependent tests shall include a per-test PASS/FAIL record and evidence
  (register dump, log, or measurement).
