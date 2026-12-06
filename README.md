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

```python
vitis -s scripts\create_vitis_platform.py > build.log

platform generate
```

```check log
Get-Content build.log -Tail -Wait

## Build Self-Test Application

```tcl
setws ./vitis/workspace

app create \
   -name selftest_app \
   -platform ANZVP1202SOM_platform \
   -domain standalone_domain \
   -template {Empty Application}

app build -name selftest_app

vitis -s scripts\create_vitis_app.py > vitis_app.log
Get-Content vitis_app.log -Tail 10 -Wait

```

## Program FPGA

Program the generated bitstream using Vivado Hardware Manager.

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
- From the QSPI booted board-test menu, the full DDR test passed all regions:
  `DDR_LOW1` 4096 MB, `DDR_CH1` 4084 MB, and `DDR_CH2` 4096 MB, in 82.852 s.
  This confirms the board/QSPI DDR configuration, not the separate JTAG-built
  PDI, whose DDRMC calibration remains under investigation.
