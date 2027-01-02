# ANZVP1202SOM programming flow — reference

## Artifacts

| Path | Role |
|------|------|
| `release/hardware/ANZVP1202SOM_01_app.pdi` | JTAG-programmable app PDI: PL + PMC/PSM + A72 `Board_Test.elf` (`apu_subsystem` partition with `core = a72-0`) |
| `release/hardware/ANZVP1202SOM_01.pdi` | Hardware-only PDI (no A72 ELF) |
| `workspace/Board_Test/build/Board_Test.elf` | Board-test application ELF |
| `build/ANZVP1202SOM_01/ANZVP1202SOM_01.runs/impl_1/app.bif` | bootgen BIF for the app PDI |
| `scripts/program_fpga.sh` | Host-side programming wrapper: POR pulse, runs xsdb, watches log, terminates xsdb process tree |
| `scripts/program_app_pdi.tcl` | xsdb Tcl wrapper: checks BOOT MODE, forces JTAG boot recovery, `device program` with one retry, explicit `finish` exit |
| `scripts/ft4232_por.py` | 100 ms active-low POR pulse on FT4232 channel A ADBUS6 |
| `scripts/run_program_pdi.sh` | Thin xsdb wrapper around `program_app_pdi.tcl` (no POR) |

## Why POR before programming

Always pulse POR before `device program`. A second `device program` without POR can leave the PLM busy (error `0x03024001`) and wedge JTAG (README issue #10). The POR pulse also clears a wedged boot ROM / PS POR isolation so the console comes back.

## Boot-mode recovery

`program_app_pdi.tcl` reads `device status jtag_status` and extracts `BOOT MODE (Bits [15:12])`. When boot mode is not `0000` (JTAG) or `device program` reports `ROM in error state`, it applies the AMD Versal recovery sequence:

```
mwr -force 0xf1120000 0xffbff   ; enable ISO
mwr 0xf1260200 0x0100           ; override boot mode to JTAG
mwr -force 0xf1110004 0x0       ; clear MULTIBOOT
targets -set -filter {name =~ "PMC"}; rst; after 1000
```

If the override cannot force `0000`, set physical BOOTMODE switches to JTAG (`0x0`) and power-cycle.

## Known pitfalls

- **xsdb teardown hang**: after `device program`, the Versal target briefly re-enumerates and xsdb can stay alive in teardown (ttys stdin makes it worse: `rlwrap`/`loader` can block or get stopped by `SIGTTIN` when wrapped in `timeout`). `program_app_pdi.tcl` flushes and calls `finish` (`exit`), and `scripts/program_fpga.sh` launches xsdb in its own session with stdin from `/dev/null`, watches the log for `== programmed successfully ==` / `== programming flow complete ==`, then kills the whole xsdb process tree (`kill -- -$pgid`). `PROG_TIMEOUT` (default 180 s) bounds the wait. The wrapper always returns to the shell with `PROGRAM OK` or an error instead of hanging.
- **Volatile programming**: a JTAG-loaded PDI is replaced by the QSPI image on the next POR. For persistent boot, program QSPI with the dual-parallel x4 pair (`-flash_type qspi-x8-dual_parallel`), but note README: programming the flash leaves the PS held in POR on this carrier while the QSPI boot chain is still under debug — recover with JTAG boot mode + `device program`.
- **Console**: `/dev/ttyUSB1`, 115200 8N1 (`stty -F /dev/ttyUSB1 115200 raw -echo -crtscts -ixon`). The board-test menu reads ONE character at a time (`Console_GetChar`), never append CR to keys; `scripts/run_board_tests.py` has the corrected CR-free runner.
- **Python bindings (critical inside the Vivado MCP `exec` environment)**: `ft4232_por.py` needs system `/usr/bin/python3` with `ftdi1` (`/usr/lib/python3/dist-packages/ftdi1.py`). Vivado's environment sets `PYTHONHOME` to its bundled Python 3.13 (breaking `/usr/bin/python3` with `Failed to import encodings module`) and prepends `/opt/Xilinx/2026.1/Vivado/lib/lnx64.o` to `LD_LIBRARY_PATH`, whose `libusb-1.0.so.0` lacks `libusb_set_auto_detach_kernel_driver` required by `libftdi1.so.2`. Invoke POR as `env -u PYTHONHOME -u PYTHONPATH LD_LIBRARY_PATH=/usr/lib/x86_64-linux-gnu /usr/bin/python3 scripts/ft4232_por.py --pulse`. `run_por.sh` uses an alternate pyusb path for `board_por.py`, which is a different script.
- **Sandbox device visibility**: the WorkBuddy Bash sandbox masks `/dev/ttyUSB*` (though `/sys/class/tty/ttyUSB1` exists) and denies `mknod` even with `dangerouslyDisableSandbox` due to seccomp + no-new-privs. The host-side Vivado MCP `exec` bridge sees `/dev/ttyUSB1` and `hw_server` and is the supported way to run board hardware commands from the agent.
- **Physical BOOTMODE in QSPI32 (`0010`)**: the `BOOT_MODE_OVERRIDE` register (`0xF1260200=0x0100`) + PMC `rst` forces `jtag_status` BOOT MODE to `0000`, but when the board has already booted from QSPI, `device program` can still fail with `PLM stalled during programming` (verified 2027-01-02 on both app and hardware-only PDIs, via xsdb, `pdi_dbg_util program`, and Vivado `program_hw_devices`; no ROM/PLM error logged, JTAG clock 100 kHz–1 MHz made no difference). POR clears the override back to `0x00000002`, so the override cannot simply be latched across POR. **Resolution: set physical BOOTMODE switches to JTAG (`0x0`) and power-cycle the board**, then run this skill. With switches at JTAG, `BOOT MODE = 0000` is sampled at POR and `device program` succeeds.
- **FT4232 claim conflict with minicom**: an open `minicom -D /dev/ttyUSB1` can transiently make `ft4232_por.py --pulse` fail with `unable to claim usb device`; `scripts/program_fpga.sh` retries the pulse up to 3 times. If it persists, close minicom briefly, or run `POR=0` when the device is already known to be in a clean state.

## End-to-end scripts

- `scripts/verify_fabric_prbs_on_board.sh` — POR -> JTAG program -> run GT PRBS keys 9,a (host-side full verification).
- `scripts/build_and_package.sh` — top-level synth/impl + bootgen to regenerate the app PDI (20-60 min, run in a normal terminal).
