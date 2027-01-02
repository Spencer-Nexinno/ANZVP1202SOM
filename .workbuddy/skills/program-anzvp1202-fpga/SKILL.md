---
name: program-anzvp1202-fpga
description: Program (reprogram / recover) the ANZVP1202SOM AMD Versal Premium XCVP1202 FPGA over JTAG with the app PDI, including the FT4232 POR pulse and Versal JTAG-boot recovery. Use when asked to "program the FPGA", "load/program the PDI", "reprogram the board", "recover a silent board over JTAG", or "flash the ANZVP1202SOM" (JTAG-loaded PDI is volatile; see references for QSPI flash). Triggers on ANZVP1202SOM / XCVP1202 / ANZVP1202SOM_01_app.pdi / program_app_pdi.tcl.
agent_created: true
---

# Program the ANZVP1202SOM FPGA

## Overview

Loads `release/hardware/ANZVP1202SOM_01_app.pdi` (PL bitstream + PMC/PSM firmware + A72 `Board_Test.elf`) onto the AMD Versal Premium XCVP1202 FPGA via JTAG, after pulsing the board POR line. The project script `scripts/program_fpga.sh` performs the entire host-side flow, verifies the explicit success marker, then terminates the xsdb process tree so the command exits cleanly. Leave board-test execution to the user unless asked to verify as well.

## Prerequisites

- Host USB attachments present: FT4232 (console `/dev/ttyUSB1`, POR via ADBUS6) and the JTAG cable.
- `hw_server` listening on `tcp:localhost:3121`. If not listening, start `/opt/Xilinx/2026.1/Vivado/bin/hw_server` on the host before running.
- System `python3` has the `ftdi1` bindings (used by `scripts/ft4232_por.py`).
- Physical BOOTMODE switches in JTAG mode (`0000`); `scripts/program_app_pdi.tcl` applies the Versal boot-mode recovery override automatically if needed.
- PDI exists: `release/hardware/ANZVP1202SOM_01_app.pdi`. To rebuild it from current HDL/ELF sources, see `scripts/build_and_package.sh` and `README.md` first; this skill only programs an existing PDI.

## Workflow

### Step 1: Choose the execution path

- **Direct host access** (normal terminal where `/dev/ttyUSB*` is visible): run the bundled script directly:
  ```bash
  bash /home/eelab02-cto/FPGA_Proj/ANZVP1202SOM/scripts/program_fpga.sh
  ```
- **Restricted WorkBuddy agent sandbox** (typical: `/dev` is a masked tmpfs with no `ttyUSB*` node and `mknod` is denied): route the script through the host-side Vivado MCP `exec` bridge — the MCP server runs outside the sandbox and can see `/dev/ttyUSB1` and `hw_server`.

### Step 2: Run via the Vivado MCP bridge (when sandbox masks /dev)

1. Call `mcp__vivado-mcp__vivado_list_sessions`. Reuse an existing active session; otherwise call `mcp__vivado-mcp__vivado_start` with `working_dir = "/home/eelab02-cto/FPGA_Proj/ANZVP1202SOM"` and `session_type = "general"` (TCL mode). Remember whether this session was newly started.
2. Call `mcp__vivado-mcp__vivado_execute` once with:
   - `session_id`: the session from step 1
   - `mode`: `"proxy"`
   - `verbosity`: `"full"`
   - `command`: `exec bash /home/eelab02-cto/FPGA_Proj/ANZVP1202SOM/scripts/program_fpga.sh 2>@1`
   Tcl `exec` captures stdout/stderr of the shell script; `2>@1` merges stderr into stdout.
3. Confirm the output contains `== programmed successfully ==` and `PROGRAM OK`. The script sets `stdin` of xsdb from `/dev/null`, monitors the log for the success marker, then kills the whole xsdb process tree; it should always return promptly instead of hanging at an xsdb prompt or teardown. If something fails, inspect the captured log under `results/program_fpga_*.log`.
4. If this skill started the Vivado session in step 1, close it with `mcp__vivado-mcp__vivado_stop`; otherwise leave the pre-existing session untouched.

### Step 3: Report the result

Report the PDI path and md5, POR pulse outcome, JTAG `BOOT MODE`, the `== programmed successfully ==` verdict, and the capture log path. Do not run console self-tests unless the user also asks for board verification.

## Overrides

The project script accepts environment variables: `PDI` (alternate PDI), `POR=0` (skip POR pulse), `POR_PY` (Python with `ftdi1`, default `/usr/bin/python3`), `LOG` (capture path), `XSDB` (xsdb path), `PROG_TIMEOUT` (seconds, default 180). Example: `PDI=... POR=0 bash /home/eelab02-cto/FPGA_Proj/ANZVP1202SOM/scripts/program_fpga.sh`.

The POR invocation clears `PYTHONHOME`/`PYTHONPATH` and sets `LD_LIBRARY_PATH=/usr/lib/x86_64-linux-gnu` so `libftdi1` loads the system `libusb-1.0` (Vivado's bundled `PYTHONHOME` and older `libusb-1.0` otherwise break `import ftdi1`).

## Resources

- `scripts/program_fpga.sh` (in the project `scripts/` dir) — deterministic POR + JTAG program flow with success-marker check and explicit xsdb process-tree termination.
- `references/programming_flow.md` — boot-mode recovery details, artifact provenance, known pitfalls, and QSPI flash notes.
