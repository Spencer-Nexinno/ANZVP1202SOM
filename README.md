# ANZVP1202SOM

ANZVP1202SOM is a System-on-Module (SOM) platform based on the AMD Versal Premium XCVP1202 device.

## Overview

- AMD Versal Premium XCVP1202-1MSEVSVA2785
- 3 × LPDDR4 memory subsystems
- 2 × QSPI Flash devices
- eMMC storage
- USB interface
- RGMII Ethernet
- TPM security device
- Multiple I2C peripherals
- PL GPIO interfaces
- GTY transceivers (QSFP interfaces)

## Repository Structure

```text
ANZVP1202SOM
│
├── apps
│   └── Board_test
│
├── constrains
│   ├── top.xdc
│   └── timing.xdc
│
├── hdl
│
├── scripts
│   ├── build_it.tcl
│   ├── create_bd.tcl
│   ├── create_vitis.py
│   └── program_flash.tcl
│
├── release
│   ├── hardware
│   ├── software
│   ├── boot
│   └── logs
│
├── workspace
│
└── README.md
```

## Tool Versions

| Tool | Version |
|--------|--------|
| Vivado | 2026.1 |
| Vitis | 2026.1 |
| XSCT | 2026.1 |

## Build FPGA Design

```bash
vivado -mode batch -source ./scripts/build_it.tcl
```

## Create Vitis Platform
The platform is generated automatically from:

release/hardware/ANZVP1202SOM_01.xsa

Run it from the repository root with the Vitis bundled Python (the system
Python has no gRPC modules for the Vitis CLI client):

```bash
source /opt/Xilinx/2026.1/Vitis/settings64.sh
export LD_LIBRARY_PATH=/opt/Xilinx/2026.1/tps/lnx64/python-3.13.0/lib:$LD_LIBRARY_PATH
export PYTHONPATH=/opt/Xilinx/2026.1/Vitis/cli:/opt/Xilinx/2026.1/Vitis/cli/proto:/opt/Xilinx/2026.1/Vitis/cli/python-packages/lnx64

/opt/Xilinx/2026.1/tps/lnx64/python-3.13.0/bin/python3 scripts/create_vitis_platform.py
```

The script creates `workspace/anzvp1202_platform` if missing, otherwise reuses
it; either way it re-imports `release/hardware/*.xsa` when that copy is older
than the built XSA, so it must be run again after every `build_it.tcl` run, or
peripherals added to the block design stay missing from `xparameters.h` (for
example the `axi_gpio_1` thermal reset register at `0xA4100000`).  It then adds
the `lwip220` library, applies `lwip220_dhcp:true` and builds the BSP.  The BSP
configuration step calls `cmake`/`ninja`, which only exist inside Vitis, so the
script prepends them to the `PATH` it passes to the subprocess.

## Build Self-Test Application

Use the same environment as above and run the application script, which creates
`workspace/Board_Test` from the exported platform, copies `apps/board_test/src`
into it and builds:

```bash
/opt/Xilinx/2026.1/tps/lnx64/python-3.13.0/bin/python3 scripts/create_vitis_app.py
```

`apps/board_test/src` is the source of truth - the script copies over
`workspace/Board_Test/src`, so edit there, not in the workspace copy.  New
`.c` files must also be listed in `USER_COMPILE_SOURCES` inside
`apps/board_test/src/UserConfig.cmake`, otherwise they are compiled but not
linked.  The ELF ends up at `workspace/Board_Test/build/Board_Test.elf`.

## Program FPGA

### Recovering a silent board over JTAG (verified 2026-12-18)

When the Versal PS stops running — the board-test console on `/dev/ttyUSB1`
goes silent and a POR pulse alone does not bring it back — the device is not
bricked. Over JTAG the full chain is still visible, but every PS target
reports `PS POR is active` / `FPD domain isolation`; that simply means the
PS was never booted. Re-programming the app PDI over JTAG bypasses the boot
ROM entirely, and one successful program restores the PS and the console:

```bash
# 1. Pulse POR so the boot ROM/PLM is not wedged (issue log item 10).
python3 scripts/ft4232_por.py --pulse
sleep 2

# 2. Program the app PDI over JTAG.  With BOOTMODE switches in JTAG (0x0)
#    the script reads BOOT MODE = 0000 and programs directly; it also forces
#    the JTAG-boot recovery override automatically if the ROM is in another
#    mode or reports "ROM in error state".
cd <repo root>
PDI="$PWD/release/hardware/ANZVP1202SOM_01_app.pdi" \
    timeout 180 /opt/Xilinx/2026.1/Vitis/bin/xsdb scripts/program_app_pdi.tcl
#    -> "== programmed successfully =="
```

The console prints the Board Test Menu again within seconds of the program
completing. No power cycle is required. The same sequence is wrapped
end-to-end in `scripts/verify_fabric_prbs_on_board.sh` (POR -> program ->
run GT keys). A JTAG-loaded PDI is volatile: it is replaced by the QSPI image
on the next POR (see "Pulse FPGA power-on reset from FT4232" below).

### JTAG boot (verified with boot-mode switches in JTAG mode, BOOTMODE 0x0)

`write_device_image` produces a hardware-only PDI.  To also boot the
self-test application, add an `apu_subsystem` image whose A72 partition is
rebuilt with `bootgen` (see
`build/ANZVP1202SOM_01/ANZVP1202SOM_01.runs/impl_1/app.bif`); the partition
**must** carry `core = a72-0`, otherwise the PLM only loads the ELF and keeps
the FPD in reset:

```bash
cd build/ANZVP1202SOM_01/ANZVP1202SOM_01.runs/impl_1
/opt/Xilinx/2026.1/Vivado/bin/bootgen -arch versal -image app.bif -w -o ANZVP1202SOM_01_app.pdi
```

Then, with `hw_server` running:

```bash
xsdb -e 'connect; device program .../ANZVP1202SOM_01_app.pdi'
```

If `device program` reports `ROM in error state`, the Versal boot ROM is not in
JTAG boot mode. Use the recovery wrapper instead; it checks
`device status jtag_status`, forces boot mode `0000` when needed, and retries
programming once if the ROM still reports an error:

```bash
PDI=release/hardware/ANZVP1202SOM_01_app.pdi \
    xsdb scripts/program_app_pdi.tcl
```

If the wrapper cannot force boot mode `0000`, set the physical BOOTMODE
switches to JTAG (`0x0`) and power-cycle the board.

The application banner and menu appear on `/dev/ttyUSB1` (115200 8N1).  Send
menu keys with `printf 't\r' > /dev/ttyUSB1` after
`stty -F /dev/ttyUSB1 115200 raw -echo -crtscts -ixon`.

### QSPI boot

The board's boot flash is a **Dual Parallel x4** QSPI pair (block design
`PMC_QSPI_PERIPHERAL_MODE {Dual Parallel}` + `DATA_MODE {x4}`), so the
`program_flash` type is `qspi-x8-dual_parallel`, NOT `qspi-x4-single`.

The hardware-only `release/hardware/ANZVP1202SOM_01.pdi` carries the PLM/PSM
and PL, but **no A72 application** (its `.bif` has only `pmc_subsys`, `lpd`,
`fpd`, and `pl_cfi` images).  To boot the board-test ELF from QSPI you must
first build an `apu_subsystem` image whose A72 partition carries the ELF, then
program that PDI:

```bash
# 1. Build the app PDI: add an apu_subsystem partition with the board-test ELF
#    (see JTAG boot above; the partition must carry core = a72-0).
/opt/Xilinx/2026.1/Vivado/bin/bootgen -arch versal \
    -image build/ANZVP1202SOM_01/ANZVP1202SOM_01.runs/impl_1/app.bif \
    -w -o release/hardware/ANZVP1202SOM_01_app.pdi

# 2. Program the boot flash (dual-parallel x4 -> x8)
/opt/Xilinx/2026.1/Vitis/bin/program_flash \
    -f release/hardware/ANZVP1202SOM_01_app.pdi \
    -pdi release/hardware/ANZVP1202SOM_01_app.pdi \
    -flash_type qspi-x8-dual_parallel -blank_check -verify \
    -url tcp:localhost:3121
```

Programming the flash leaves the PS held in POR on this carrier; until the
QSPI boot chain is debugged, recover with JTAG boot mode + `device program`.

## Run Self-Test

Tests include:

- Power
- Clocks
- LPDDR4
- QSPI
- eMMC
- TPM
- Ethernet
- USB
- PL IO
- GTY

Expected result:

```text
RESULT: PASS
```

### Direct Ethernet test (no switch/DHCP server)

The board-test application uses `192.168.1.10/24` in direct-cable mode. Set
the laptop's wired adapter to `192.168.1.100/24` with no gateway, then run:

```bash
ping 192.168.1.10
iperf -c 192.168.1.10 -t 10
```

The application listens for the TCP performance test on port 5001. Use a
DHCP-enabled build when testing through a network with a DHCP server.

### Monitor FPGA temperature

While the board is powered and the thermal solution is not qualified, run
Vivado Hardware Manager in batch mode:

```bash
vivado -mode batch -source scripts/monitor_fpga_temperature.tcl
```

The script reads the XCVP1202 SysMon once per minute and appends current and
maximum-sampled temperatures to `fpga_temperature.csv`. Stop it with Ctrl+C.
The default 75°C warning and 85°C critical thresholds are early operator
alerts, not device maximum ratings; override them with `TEMP_WARN_C` and
`TEMP_CRIT_C`. Set `TEMP_MONITOR_LOG` to change the log path, or
`TEMP_MONITOR_SAMPLES=1` to take one sample and exit.

### Thermal protection inside the self-test application

Independently of the Hardware Manager script above, the board-test
application monitors the XCVP1202 junction temperature itself through the
PS-accessible SYSMON (`XSysMonPsv`, `0xF127_0000`). It tracks the instantaneous
and the maximum-since-reset temperature and enforces the limit in software:

- Menu input, IP startup and the idle background task sample every 500 ms,
  1 s and 1 s respectively (`Thermal_Task()`).
- At or above the throttle threshold (default **85 °C**, confirmed by two
  consecutive samples) the ARM drives `axi_gpio_1` bit 0 high. That is the
  request input of the block-design reset block: `util_vector_logic_0`
  inverts it into `proc_sys_reset_1/aux_reset_in`, and
  `proc_sys_reset_1/peripheral_reset` holds the GTY lane resets asserted, so
  the transceiver logic is reset and its dynamic load is shed while the PS,
  the PL console UART and the AXI control registers keep running. An active
  iperf session is closed first, and menu selection `r` (run all) is refused
  while the guard is active. Board power is never touched.
- The request is dropped automatically once the temperature has stayed
  strictly below the recovery threshold (default **60 °C**) for six
  consecutive samples; the long SI5344 download loop aborts early and is
  re-runnable, so a test can be started again after recovery.

Thresholds, debounce counts and reporting are compiled-in defaults. Override
them by adding `-D` defines to `USER_COMPILE_DEFINITIONS` in
`apps/board_test/src/UserConfig.cmake`:

```cmake
set(USER_COMPILE_DEFINITIONS
  "BOARD_TEST_DIRECT_ETHERNET"
  "BOARD_TEST_SI5344"
  "THERM_DEFAULT_THROTTLE_C=85.0f"
  "THERM_DEFAULT_RECOVER_C=60.0f"
)
```

The state machine (`apps/board_test/src/thermal_policy.c`) is hardware-free
and has a freestanding host regression test. With no `make` installed, build
and run it directly:

```bash
cd apps/board_test/test
/opt/Xilinx/2026.1/tps/lnx64/gcc-9.3.0/bin/gcc -ffreestanding -nostdlib \
  -O0 -g -Wall -Wextra -Werror -std=c99 -I../src -I. \
  test_host.c thermal_policy_test.c ../src/thermal_policy.c \
  -o /tmp/thermal_policy_test && /tmp/thermal_policy_test
```

(`make -C apps/board_test/test run` does the same when `make` is available.)

Note that only the GTY serdes (`Serdes1`/`Serdes2`) are in the switchable
reset domain. `Serdes3` (GTM) keeps its existing `rst_in` connection and is
not reset by the guard.

### Pulse FPGA power-on reset from FT4232

The carrier schematic connects FT4232 channel A ADBUS6 to `FTDI_POR_B`.
Use the opt-in helper to assert the active-low POR for 100 ms:

```bash
python3 scripts/ft4232_por.py --pulse
```

The helper requires the system `libftdi1` Python bindings (`ftdi1`) and access
to the FT4232 USB device. It temporarily takes channel A, which is also the
JTAG/MPSSE channel; disconnect Vivado Hardware Manager/hw_server first. The
other FT4232 UART channels are not opened or changed. Reconnect JTAG after the
pulse if needed.

POR and UART were verified on hardware on 2026-11-20:

- The helper returned success after a 100 ms active-low ADBUS6 pulse and
  released the line high.
- FT4232 console channel B (`/dev/ttyUSB1`) at 115200 baud captured the Versal
  PLM boot log, including `Boot PDI Load: Done`, followed by the ANZVP1202SOM
  Board Test Menu.
- POR booted the image from QSPI. A PDI loaded over JTAG is volatile and is
  replaced by the QSPI boot image after POR.
- From the QSPI booted board-test menu, the DDR test passed over its bounded
  window (4 MiB above the image, with explicit D-cache flush/invalidate so the
  verify sweep reads DRAM, not the cache).  It does NOT sweep all 12 GiB: the
  whole-region run documented in an earlier revision was an O(n^2) pattern bug
  that never completed, and this domain's MMU only maps `DDR_CH1`.  This
  confirms the board/QSPI DDR configuration, not the separate JTAG-built
  PDI, whose DDRMC calibration remains under investigation.

## Bring-Up Issue Log

Problems found while running the self-test on real hardware (JTAG-booted
`ANZVP1202SOM_01_app.pdi`), with the root cause and the fix that was applied.
All of them were software or setup issues; none required a PL change.

### I2C

1. **Every repeated-start read NACKed / hung** (`apps/board_test/src/i2c_util.c`)
   - Symptom: PMBus, TPM and Si5344 register reads failed with bus errors while
     plain 1-byte probes worked.
   - Root cause: the driver was driven as two separate messages, and the
     `XIicPs` `CR.HOLD`-style path used for a repeated start was never cleared
     before the receive phase, so the controller no longer emitted the STOP and
     the bus stayed busy for the next transfer.
   - Fix: `I2c_WriteReadPolled()` now issues one message (pointer write +
     repeated-start read) and clears `IsRepeatedStart` before the receive so a
     STOP is emitted; `I2c_Read()` forces a fresh START..STOP; `I2c_ReadPtr16()`
     is self-contained and *keeps* `IsRepeatedStart` through the receive, which
     is what the Si5344 16-bit-pointer protocol requires.

2. **PMBus words read byte-swapped** (`apps/board_test/src/test_power.c`)
   - Symptom: `STATUS_WORD` read as `0x0200`/`0x4208` instead of `0x0002`/`0x0842`.
   - Root cause: PMBus/SMBus block-and-word transfers are little-endian
     (low byte first), and non-standard command codes had been guessed.
   - Fix: 16-bit reads assemble `low | high << 8`; codes restored to the PMBus
     standard (`READ_VOUT 0x8B`, `READ_IOUT 0x8C`, `TEMP1 0x8D`, `STATUS_WORD 0xFC`).
     Verified against wire captures: `0x5C reg 0xE7 = 0x0236`.

3. **`V=` showed garbage (`V=-862978048.000`)**
   - Root cause: `VOUT_MODE` exponent was sign-extended from 7 bits; the PMBus
     Linear16 exponent is the signed low **5** bits.
   - Fix: `vout_mode_exponent()` masks to 5 bits and sign-extends from bit 4
     (`0x14 -> -12`, `0x13 -> -13`), giving `V=0.799` for mantissa `0x0CCA`.

4. **All four LTM4681 pages reported identical values**
   - Root cause: the `PAGE` (0x00) write sent only the data byte, no command
     byte, so the page was never changed.
   - Fix: `ReadRailPage()` writes `{0x00, page}`, so per-PAGE telemetry is now
     distinct for the two rails with 2 pages and the LTM4673 with 4.

5. **Devices on the muxed rails/probes answered only by luck** (`test_i2c.c`)
   - Root cause: the TCA9546 channels were not selected before the access, so
     the probe depended on whatever channel the previous test left enabled.
   - Fix: the accessors always select the channel first - mux 0x70 ch0 before
     the TPM, ch1 before the LTM4681s, ch2 before the LTM4673, mux 0x76 ch3
     before the carrier EEPROM (the sweep prints `(mux 0x76 ch3)`), and
     `Test_Power()` disables the mux on exit.

6. **Si5344 register reads all returned `0xFF`/`0x00`** (`test_si5344.c`)
   - Root cause: the Si5344 uses a 16-bit **big-endian** pointer plus paged
     registers; the page register lives at address `0x0001` and must be written
     as a 3-byte burst, and the data read after the pointer needs a repeated
     start.
   - Fix: `Si5344_PageSelect()` writes `{0x00, 0x01, page}` and reads use
     `I2c_ReadPtr16()`.  Register names/PN definitions were replaced with the
     golden ones (`0x0002`/`0x0003` -> `part number: 0x4453`).
   - Note: the postamble readback check (`0x0B24 = 0xC3`, `0x0B25 = 0x02`) still
     reads `0x02` for `0x0B24` - open item, see *Open issues* below.

### Self-test output / framework

7. **DDR test printed wrong hex and appeared to hang** (`test_ddr.c`)
   - Root cause: the hex printer did not handle values wider than 32 bits, and
     the pattern generator `pat_lcg()` was O(n^2) (it iterated `i` times for
     address `i`), so the multi-gigabyte regions never finished.
   - Fix: `PrintHexDigits()` for the digit conversion, and an O(1) splitmix32
     pattern function.

8. **Menu elapsed time printed as `0087 s`** (`board_menu.c`)
   - Root cause: the fractional seconds were printed without a decimal point.
   - Fix: `BoardMenu_PrintElapsed()` prints `0.087 s`.

9. **PMBus dump reported PASS while returning all `0xFFFF`** (`Test_PmbusDump()`)
   - Root cause: only the return code of the transfer was checked, not the data.
   - Fix: an all-`0xFFFF`/all-`0x0000` read is now a FAIL.

### Programming the board

10. **Second `device program` failed with PLM error `0x03024001` and JTAG wedge**
    - Root cause: any PLM error during programming leaves the SBI busy
      (`SBI JTAG BUSY=1`); the device must be brought back to a power-on-reset
      state before it can be programmed again.
    - Fix: always pulse POR first -
      `python3 scripts/ft4232_por.py --pulse` (with the **system** `python3`,
      which has the `ftdi1` bindings; the Vitis Python does not) - then
      `timeout 600 /opt/Xilinx/2026.1/Vitis/bin/xsdb /tmp/prog.tcl`.
      Decode unknown PLM codes with
      `/opt/Xilinx/2026.1/Vivado/bin/pdi_dbg_util decode -a versal -c plm 0xMMmmNNNN`.

11. **Rebuilding the platform silently lost the I2C driver fixes**
    - Root cause: the BSP carries local bring-up patches under
      `workspace/anzvp1202_platform/.../bsp/libsrc/iicps/src/`
      (`xiicps_xfer.c`, `xiicps_hw.c`, `xiicps_master.c`) that are not in the
      AMD sources; re-running `scripts/create_vitis_platform.py` overwrites them.
    - Fix/workaround: build the app only
      (`scripts/create_vitis_app.py`) and do not re-run the platform script
      until the BSP patches are upstreamed into the platform generator.

### Open issues

- **TPM 0x2E NACKs.** U26 (ST33KTPM2I3WBZB1) hangs off TCA9546 0x70 channel 0
  on `BOARD_I2C0`; its `*RST` is driven from PS **LPD_MIO19** through the
  TXS0108 U24 and `GPIO_PP` from **PMC_MIO44**
  [`Docs/ANZVP1202SOM-20260811.pdf`](Docs/ANZVP1202SOM-20260811.pdf),
  annotation `I2C Addr = 0x2E`).  Fixed in
  [`scripts/bd_system.tcl`](scripts/bd_system.tcl): both pins are now
  `DIRECTION out` / `USAGE GPIO` with `OUTPUT_DATA high` (PS_MIO19 releases
  the active-low `*RST`, PMC_MIO44 drives `GPIO_PP` high), so the TPM comes
  out of reset at POR.  Still outstanding: the BSP has no `gpiops` driver, so
  firmware cannot *re-assert* reset in software - only the fixed POR level is
  applied.
- **Si5344 postamble readback** `0x0B24` returns `0x02` instead of `0xC3`
  after 462 register writes; the `readback` check is the PASS criterion, so
  `c` currently FAILs and skips the rest of the report table.
- **JTAG-booted PDI DDRMC calibration** remains under investigation (the QSPI
  image passes all DDR regions).
