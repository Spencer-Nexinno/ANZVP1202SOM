#!/usr/bin/env python3
"""
Drive the Board_Test menu over the USB serial console.

After the PDI has been programmed with xsdb (see /tmp/prog.tcl), this script
waits for the menu banner, then sends the requested menu keys one by one,
waiting for each test's own "==== NAME : PASS/FAIL ====" verdict line so
output is attributed to the right test.  A full transcript plus one file per
key are written under release/../results/ (default: <repo>/results/).

Per-key logs used to be matched on the menu prompt "Select:", which the test
app echoes back *before* the key is consumed - so every key_N.log ended up
holding test N-1's verdict.  Matching on the verdict line instead fixes that.

Usage examples:
    python3 scripts/run_board_tests.py                 # default keys 1,c,p,d,t
    python3 scripts/run_board_tests.py --keys 2,3,4,7,8 --timeout 300
    python3 scripts/run_board_tests.py --keys 1 --timeout 120
    python3 scripts/run_board_tests.py --por           # pulse POR first

Implemented menu keys: 1 IIC map, 2 QSPI scratch (confirm), 3 DDR patterns,
4 Ethernet PHY link (needs cable), 6 eMMC scratch (confirm), 7 SPI JEDEC,
8 PL UART, c Si5344, p Power, d PMBus dump, t Temp.

The firmware's console reads ONE character at a time (Console_GetChar), so
keys and yes/no answers are sent bare, and prompt sync wakes the idle menu
with a silent NUL instead of CR.  The runner never transmits a CR: any CR
appended to a key or answer (or used as a wake-up) would sit in the UART RX
FIFO and be eaten by the next "(y/n)" prompt as a "no".
Keys 2 and 6 both gate their write/verify/restore scratch phase behind such a
prompt; by default the runner watches for it and answers a bare 'y' so those
tests actually run their data path (use --no-confirm to decline).
"""

import argparse
import os
import re
import subprocess
import sys
import time

import serial

REPO = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
PORT_DEFAULT = "/dev/ttyUSB1"
BAUD = 115200
PROMPT = b"Select:"
BANNER = b"Select"  # menu prints the table then "Select: "
# BoardMenu_Run() prints the menu then blocks in Console_GetChar() forever;
# a parked menu emits nothing until a byte arrives.  NUL is an unknown,
# unechoed key there, so it reprints the menu without transmitting a CR that
# a "(y/n)" prompt could consume as a decline.
WAKE = b"\x00"

# Every test prints exactly one verdict line, e.g.
#   ==== Si5344 : PASS (0.012 s) ====
# or the guard refuses the run with "[guard] ... test refused".
VERDICT_RE = re.compile(rb"====\s+[^:\r\n]+?:\s+(PASS|FAIL|INFO)\b")
GUARD_RE = re.compile(rb"\[guard\][^\r\n]*(refused|stopped)[^\r\n]*")
# Both confirm-gated scratch tests (2 QSPI, 6 eMMC) end their prompt with
# "(y/n): ".  The answer must be a bare 'y' - no CR - for the same reason
# the menu key itself is sent bare.
CONFIRM_RE = re.compile(rb"\(y/n\)\s*:")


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


def drain(ser, quiet=0.35, max_time=5.0):
    """Discard anything already pending on the console.

    Sent keys are echoed by the test app and the test itself prints its
    results asynchronously, so a stale chunk must never be attributed to the
    next key.  Waits until the line has been idle for *quiet* seconds."""
    buf = b""
    idle_since = time.time()
    deadline = time.time() + max_time
    while time.time() < deadline:
        chunk = ser.read(256)
        if chunk:
            buf += chunk
            idle_since = time.time()
        elif buf and (time.time() - idle_since) >= quiet:
            break
        else:
            time.sleep(0.01)
    return buf


def read_verdict(ser, timeout, auto_confirm=True):
    """Read until this test's own verdict line (or a guard refusal) appears.

    The verdict is the only reliable per-test boundary: the menu prompt
    "Select:" is echoed back *before* the next test starts, so matching on it
    shifts every log by one key.  If *auto_confirm* is set, every "(y/n): "
    confirmation prompt gets a bare 'y' so destructive scratch tests run
    their write/verify/restore phase instead of silently declining.
    Returns (verdict_bytes, timed_out)."""
    buf = b""
    answered = 0
    deadline = time.time() + timeout
    while time.time() < deadline:
        chunk = ser.read(256)
        if chunk:
            sys.stdout.write(chunk.decode("utf-8", "replace"))
            sys.stdout.flush()
            buf += chunk
            if VERDICT_RE.search(buf) or GUARD_RE.search(buf):
                return buf, False
            prompts = len(CONFIRM_RE.findall(buf))
            if auto_confirm and prompts > answered:
                answered = prompts
                sys.stdout.write("[runner] answering confirm with 'y'\n")
                sys.stdout.flush()
                ser.write(b"y")
        else:
            time.sleep(0.01)
    return buf, True


def sync_prompt(ser, timeout):
    """Return True once the console is parked at a fresh "Select: " prompt.

    Call this before sending each key: a leftover prompt from the previous
    iteration makes the runner read the *previous* test's output and silently
    shifts every log by one keystroke.

    Wakes an idle menu with WAKE (NUL), never CR.  BoardMenu_Run() prints
    the menu then blocks forever, so a byte is needed to provoke a fresh
    "Select: ".  CR must not be used: Console_GetChar() eats one character,
    so a CR arriving while a test sits at "(y/n): " is consumed as a decline.
    NUL is unechoed and is not a menu key, so it just reprints the menu."""
    deadline = time.time() + timeout
    idle_since = time.time()
    tail = b""
    saw_prompt = False
    next_wake = 0.0
    while time.time() < deadline:
        if time.time() >= next_wake:
            ser.write(WAKE)
            next_wake = time.time() + 1.0
        chunk = ser.read(256)
        if chunk:
            sys.stdout.write(chunk.decode("utf-8", "replace"))
            sys.stdout.flush()
            tail = (tail + chunk)[-4096:]
            idle_since = time.time()
            if PROMPT in tail:
                saw_prompt = True
        elif saw_prompt and (time.time() - idle_since) >= 0.35:
            return True
        else:
            time.sleep(0.01)
    return False


def summarize(buf, timed_out):
    """Classify captured bytes the way the runner used to, plus the timeout."""
    if timed_out:
        return "TIMEOUT (no verdict line)"
    m = GUARD_RE.search(buf)
    if m:
        return "REFUSED by thermal guard"
    m = VERDICT_RE.search(buf)
    if m:
        return m.group(1).decode()
    if b"PASS" in buf:
        return "PASS token only"
    return "no PASS/FAIL token"


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--port", default=PORT_DEFAULT)
    ap.add_argument("--keys", default="1,c,p,d,t",
                    help="comma-separated menu keys, sent in order")
    ap.add_argument("--timeout", type=float, default=180.0,
                    help="seconds to wait per test (default 180)")
    ap.add_argument("--idle-timeout", type=float, default=20.0,
                    help="seconds to wait for the follow-up menu prompt "
                         "(default 20)")
    ap.add_argument("--boot-timeout", type=float, default=60.0,
                    help="seconds to wait for the menu banner")
    ap.add_argument("--por", action="store_true",
                    help="pulse the POR line via ft4232 before starting")
    ap.add_argument("--confirm", dest="confirm", action="store_true",
                    default=True,
                    help="auto-answer '(y/n)' confirm prompts with bare 'y' "
                         "(default; needed by keys 2 and 6)")
    ap.add_argument("--no-confirm", dest="confirm", action="store_false",
                    help="decline '(y/n)' confirm prompts instead")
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
        # sync_prompt probes for the menu with WAKE (NUL), never CR.
        if not sync_prompt(ser, args.boot_timeout):
            print("\n!! No menu prompt within %.0f s. Is the PDI programmed?"
                  % args.boot_timeout)
            return 2
        # Swallow the remainder of the banner so the first key's log starts
        # with that key's own output.
        drain(ser)

        verdicts = {}
        for key in [k.strip() for k in args.keys.split(",") if k.strip()]:
            if not sync_prompt(ser, args.idle_timeout):
                print("\n!! Lost the menu prompt before key '%s'; aborting."
                      % key)
                return 3
            print("\n\n== sending key '%s' ==" % key)
            t0 = time.time()
            ser.reset_input_buffer()
            # Bare key: Console_GetChar() consumes one char; a CR would linger
            # and be read as "no" by a confirmation prompt.
            ser.write(key.encode())
            out, timed_out = read_verdict(ser, args.timeout, args.confirm)
            # Consume the menu that follows the verdict so the next key's log
            # is not polluted by this test's tail.
            tail = read_until(ser, PROMPT, args.idle_timeout)
            drain(ser)
            out += tail
            dt = time.time() - t0
            per_key = os.path.join(args.out, "key_%s_%s.log" % (key, stamp))
            with open(per_key, "wb") as f:
                f.write(out)
            result = summarize(out, timed_out)
            verdicts[key] = result
            print("\n-- key '%s': %.1f s, %s (%d bytes) -> %s"
                  % (key, dt, result, len(out), os.path.basename(per_key)))
            all_output.append(out)

        with open(transcript_path, "wb") as f:
            f.write(b"".join(all_output))
        print("\nTranscript: %s" % transcript_path)
        print("\nSummary of verdicts:")
        for key, result in verdicts.items():
            print("  %s) %s" % (key, result))
    finally:
        ser.close()
    return 0


if __name__ == "__main__":
    sys.exit(main())
