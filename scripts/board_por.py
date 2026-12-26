#!/usr/bin/env python3
"""Pulse carrier-board FPGA POR through FT4232 channel A (ADBUS6) using pyusb.

Run with a python that has pyusb and a reachable libusb-1.0.so.
"""
import sys
import time

import usb.core
import usb.util

VID, PID = 0x0403, 0x6011
IFACE = 0            # channel A
ADBUS6 = 0x40
BITMODE_MPSSE = 0x02

# FTDI vendor requests
SIO_SET_BITMODE = 0x0B
SIO_RESET = 0x00


def ctrl(dev, request, value, index=IFACE):
    dev.ctrl_transfer(0x40, request, value, index, None, 1000)


def main():
    pulse_ms = float(sys.argv[1]) if len(sys.argv) > 1 else 100.0
    dev = usb.core.find(idVendor=VID, idProduct=PID)
    if dev is None:
        raise SystemExit("FT4232 not found")
    try:
        dev.set_configuration()
    except usb.core.USBError:
        pass  # already configured (Resource busy is harmless here)
    try:
        dev.detach_kernel_driver(IFACE)
    except Exception:
        pass
    usb.util.claim_interface(dev, IFACE)

    # Reset port, enable MPSSE, drive ADBUS6 as output.
    ctrl(dev, SIO_RESET, 0)
    time.sleep(0.05)
    ctrl(dev, SIO_SET_BITMODE, (BITMODE_MPSSE << 8) | ADBUS6)
    time.sleep(0.05)

    def send(value):
        # MPSSE_SET_BITS_LOW = 0x80, value, direction mask
        dev.write(0x02, bytes([0x80, value, ADBUS6]), 1000)

    send(ADBUS6)       # deassert POR (high)
    time.sleep(0.02)
    send(0x00)         # assert POR (low)
    time.sleep(pulse_ms / 1000.0)
    send(ADBUS6)       # release POR
    time.sleep(0.05)

    usb.util.release_interface(dev, IFACE)
    print(f"POR pulse complete ({pulse_ms:.0f} ms)")


if __name__ == "__main__":
    main()
