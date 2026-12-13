#!/usr/bin/env python3
"""
Drive the Board_Test menu over the USB serial console.

After the PDI has been programmed with xsdb (see /tmp/prog.tcl), this script
waits for the menu banner, then sends the requested menu keys one by one,
waiting for the "Select: " prompt after each test so output is captured per
test.  A full transcript plus one file per key are written under
release/../results/ (default: <repo>/results/).

Usage examples:
    python3 scripts/run_board_tests.py                 # default keys 1,c,p,d,t
    python3 scripts/run_board_tests.py --keys 2,3,4,7,8 --timeout 300
    python3 scripts/run_board_tests.py --keys 1 --timeout 120
    python3 scripts/run_board_tests.py --por           # pulse POR first

Implemented menu keys: 1 IIC map, 2 QSPI read-only, 3 DDR patterns,
4 Ethernet PHY link (needs cable), 7 SPI JEDEC, 8 PL UART, c Si5344,
p Power, d PMBus dump, t Temp.  Key 2 (QSPI) is the only one with a
theoretical hang path - run it last on first contact with silicon.
"""

import argparse
import os
import subprocess
import sys
import time

import serial

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
PORT_DEFAULT = "/dev/ttyUSB1"
BAUD = 115200
PROMPT = b"Select:"
BANNER = b"Select"  # menu prints the table then "Select: "


def read_until(ser, marker, timeout):
    """Read until *marker* appears or *timeout* seconds elapse.

    Returns all bytes read.  Prints them live as they arrive."""
    buf = b""
    deadline = time.time() + timeout
    while time.time() < deadline:
        chunk = ser.read(256)
        if chunk:
            sys.stdout.write(chunk.decode("utf-8", "replace"))
            sys.stdout.flush()
            buf += chunk
            if marker in buf:
                return buf
        else:
            time.sleep(0.01)
    return buf


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--port", default=PORT_DEFAULT)
    ap.add_argument("--keys", default="1,c,p,d,t",
                    help="comma-separated menu keys, sent in order")
    ap.add_argument("--timeout", type=float, default=180.0,
                    help="seconds to wait per test (default 180)")
    ap.add_argument("--boot-timeout", type=float, default=60.0,
                    help="seconds to wait for the menu banner")
    ap.add_argument("--por", action="store_true",
                    help="pulse the POR line via ft4232 before starting")
    ap.add_argument("--out", default=os.path.join(REPO, "results"))
    args = ap.parse_args()

    if args.por:
        print("== pulsing POR ==")
        subprocess.run([sys.executable,
                        os.path.join(REPO, "scripts", "ft4232_por.py"),
                        "--pulse"], check=True)
        time.sleep(1.0)

    os.makedirs(args.out, exist_ok=True)
    stamp = time.strftime("%Y%m%d_%H%M%S")
    transcript_path = os.path.join(args.out, "console_%s.log" % stamp)

    # Match the stty settings used manually: raw, no echo, no flow control.
    ser = serial.Serial(args.port, BAUD, timeout=0.05,
                        rtscts=False, xonxoff=False, dsrdtr=False)
    all_output = []
    try:
        ser.reset_input_buffer()
        # Wake the menu: it may already be sitting at the prompt.
        ser.write(b"\r")
        buf = read_until(ser, PROMPT, args.boot_timeout)
        if PROMPT not in buf:
            print("\n!! No menu prompt within %.0f s. Is the PDI programmed?"
                  % args.boot_timeout)
            return 2

        for key in [k.strip() for k in args.keys.split(",") if k.strip()]:
            print("\n\n== sending key '%s' ==" % key)
            t0 = time.time()
            ser.write(("%s\r" % key).encode())
            out = read_until(ser, PROMPT, args.timeout)
            dt = time.time() - t0
            per_key = os.path.join(args.out, "key_%s_%s.log" % (key, stamp))
            with open(per_key, "wb") as f:
                f.write(out)
            ok = (b"PASS" in out) or (b"INFO" in out)
            print("\n-- key '%s': %.1f s, %s (%d bytes) -> %s"
                  % (key, dt, "PASS/INFO seen" if ok else "no PASS/FAIL token",
                     len(out), os.path.basename(per_key)))
            all_output.append(out)

        with open(transcript_path, "wb") as f:
            f.write(b"".join(all_output))
        print("\nTranscript: %s" % transcript_path)
    finally:
        ser.close()
    return 0


if __name__ == "__main__":
    sys.exit(main())
