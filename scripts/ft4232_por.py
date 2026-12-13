#!/usr/bin/env python3
"""Pulse the carrier-board FPGA POR input from FT4232 channel A ADBUS6."""

import argparse
import sys
import time

try:
    import ftdi1
except ImportError as exc:
    raise SystemExit(
        "libftdi1 Python bindings are required (import module: ftdi1)"
    ) from exc


FTDI_VID = 0x0403
FTDI_PID = 0x6011
# Carriers are programmed with per-board strings, so match on VID/PID by
# default (--description/--serial narrow it down when several are attached).
FTDI_DESCRIPTION = None
FTDI_SERIAL = None

ADBUS6 = 1 << 6
MPSSE_SET_BITS_LOW = 0x80
POR_PULSE_MS = 100


def check_result(ftdi, result, operation):
    if result < 0:
        detail = ftdi1.get_error_string(ftdi)
        raise RuntimeError(f"{operation} failed: {detail}")


def set_por(ftdi, asserted):
    value = 0 if asserted else ADBUS6
    command = bytes((MPSSE_SET_BITS_LOW, value, ADBUS6))
    written = ftdi1.write_data(ftdi, command)
    if written != len(command):
        detail = ftdi1.get_error_string(ftdi)
        raise RuntimeError(
            f"Writing FT4232 ADBUS6 state failed ({written}/{len(command)}): "
            f"{detail}"
        )


def pulse_por(description=FTDI_DESCRIPTION, serial=FTDI_SERIAL):
    ftdi = ftdi1.new()
    opened = False
    mpsse_enabled = False
    try:
        check_result(
            ftdi,
            ftdi1.set_interface(ftdi, ftdi1.INTERFACE_A),
            "Selecting FT4232 channel A",
        )
        result = ftdi1.usb_open_desc(
            ftdi, FTDI_VID, FTDI_PID, FTDI_DESCRIPTION, FTDI_SERIAL
        )
        check_result(ftdi, result, "Opening FT4232")
        opened = True

        check_result(
            ftdi,
            ftdi1.set_bitmode(ftdi, 0, ftdi1.BITMODE_RESET),
            "Resetting FT4232 bit mode",
        )
        check_result(
            ftdi,
            ftdi1.set_bitmode(ftdi, ADBUS6, ftdi1.BITMODE_MPSSE),
            "Enabling FT4232 MPSSE",
        )
        mpsse_enabled = True
        time.sleep(0.05)
        check_result(ftdi, ftdi1.usb_purge_buffers(ftdi), "Purging FT4232 buffers")

        set_por(ftdi, asserted=False)
        time.sleep(0.02)
        set_por(ftdi, asserted=True)
        time.sleep(POR_PULSE_MS / 1000)
        set_por(ftdi, asserted=False)
        time.sleep(0.05)
        print(f"FPGA POR pulsed low for {POR_PULSE_MS} ms; ADBUS6 released high.")
    finally:
        if mpsse_enabled:
            set_por(ftdi, asserted=False)
            check_result(
                ftdi,
                ftdi1.set_bitmode(ftdi, 0, ftdi1.BITMODE_RESET),
                "Restoring FT4232 bit mode",
            )
        if opened:
            check_result(ftdi, ftdi1.usb_close(ftdi), "Closing FT4232")
        ftdi1.deinit(ftdi)


def main():
    parser = argparse.ArgumentParser(
        description=(
            "Assert the carrier FPGA POR via FT4232 channel A ADBUS6. "
            "This temporarily takes the FTDI JTAG/MPSSE interface."
        )
    )
    parser.add_argument(
        "--description",
        default=FTDI_DESCRIPTION,
        help="FTDI USB product string to match (default: any)",
    )
    parser.add_argument(
        "--serial",
        default=FTDI_SERIAL,
        help="FTDI USB serial number to match (default: any)",
    )
    parser.add_argument(
        "--pulse",
        action="store_true",
        help="perform the 100 ms active-low POR pulse (required to change hardware)",
    )
    args = parser.parse_args()
    if not args.pulse:
        parser.error("no hardware action taken; pass --pulse to assert FPGA POR")

    try:
        pulse_por(args.description, args.serial)
    except RuntimeError as exc:
        print(f"ERROR: {exc}", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
