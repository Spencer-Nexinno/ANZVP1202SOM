#!/usr/bin/env bash
# scripts/program_fpga.sh
#
# Program the ANZVP1202SOM AMD Versal Premium (XCVP1202) FPGA with the app
# PDI (PL bitstream + PMC/PSM firmware + A72 board-test ELF) over JTAG.
#
# Sequence:
#   1. Pulse the active-low FPGA POR via FT4232 channel A ADBUS6.
#   2. Run scripts/program_app_pdi.tcl in xsdb (checks BOOT MODE, applies the
#      Versal JTAG-boot recovery override if needed, then `device program`).
#   3. Watch the log for "== programmed successfully ==" / the flow-complete
#      marker, then terminate the xsdb process tree explicitly.  xsdb does
#      not reliably exit after `device program` when attached to a TTY, so
#      this wrapper kills it instead of waiting on its teardown.
#
# Run from a normal terminal on the host with FTDI/USB and hw_server
# (tcp:localhost:3121) available.
#
# Optional overrides:
#   PDI=<pdi>         PDI to program (default: release/hardware/ANZVP1202SOM_01_app.pdi)
#   POR=0             skip the POR pulse (default: 1)
#   POR_PY=<python>   python with ftdi1 bindings (default: /usr/bin/python3)
#   LOG=<path>        capture log path
#   XSDB=<path>       xsdb executable
#   PROG_TIMEOUT=<s>  JTAG programming timeout in seconds (default: 180)
#
# POR_PY is invoked with a sanitized environment: Vivado's PYTHONHOME and its
# bundled (older) libusb-1.0 break /usr/bin/python3's ftdi1 bindings, so both
# are cleared for the POR pulse only.

set -uo pipefail

SCRIPT_DIR=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
REPO=$(cd "$SCRIPT_DIR/.." && pwd)
PDI=${PDI:-$REPO/release/hardware/ANZVP1202SOM_01_app.pdi}
XSDB=${XSDB:-/opt/Xilinx/2026.1/Vitis/bin/xsdb}
POR_PY=${POR_PY:-/usr/bin/python3}
POR=${POR:-1}
PROG_TIMEOUT=${PROG_TIMEOUT:-180}
STAMP=$(date +%Y%m%d_%H%M%S)
LOG=${LOG:-$REPO/results/program_fpga_$STAMP.log}
SUCCESS_MARKER="== programmed successfully =="
FLOW_DONE_MARKER="== programming flow complete =="
TCL=${TCL:-$REPO/scripts/program_app_pdi.tcl}

die() {
    echo "ERROR: $*" >&2
    exit 1
}

# Recursively kill a process and all descendants (xsdb -> rlwrap -> loader).
kill_tree() {
    local sig=$1 pid=$2 child
    for child in $(pgrep -P "$pid" 2>/dev/null || true); do
        kill_tree "$sig" "$child"
    done
    kill -"$sig" "$pid" 2>/dev/null || true
}

kill_xsdb_session() {
    local pid=$1
    [ -n "$pid" ] || return 0
    if kill -0 "$pid" 2>/dev/null; then
        # setsid makes pid the session/process-group leader, so a single
        # negative-PGID signal reaches xsdb, rlwrap and loader.
        kill -TERM -- "-$pid" 2>/dev/null || kill_tree TERM "$pid"
        sleep 0.3
    fi
    if kill -0 "$pid" 2>/dev/null; then
        kill -KILL -- "-$pid" 2>/dev/null || kill_tree KILL "$pid"
        sleep 0.2
    fi
}

[ -f "$PDI" ] || die "PDI not found: $PDI"
[ -x "$XSDB" ] || die "xsdb not executable: $XSDB"
[ -f "$TCL" ] || die "Tcl programming script missing: $TCL"
[ -f "$REPO/scripts/ft4232_por.py" ] || die "POR script missing"
mkdir -p "$(dirname "$LOG")"

echo "== ANZVP1202SOM FPGA programming =="
echo "PDI: $PDI"
echo "LOG: $LOG"
echo "PDI md5: $(md5sum "$PDI" | awk '{print $1}')"

if [ "$POR" != "0" ]; then
    echo "== 1. POR pulse (FT4232 ADBUS6) =="
    # A console terminal (e.g. minicom on /dev/ttyUSB1) can transiently hold
    # the FT4232 USB interface; retry briefly before giving up.
    por_ok=0
    for attempt in 1 2 3; do
        if env -u PYTHONHOME -u PYTHONPATH \
            LD_LIBRARY_PATH=/usr/lib/x86_64-linux-gnu \
            "$POR_PY" "$REPO/scripts/ft4232_por.py" --pulse; then
            por_ok=1
            break
        fi
        echo "POR attempt $attempt failed; retrying in 1 s" >&2
        sleep 1
    done
    [ "$por_ok" = 1 ] || die "POR pulse failed after 3 attempts (check that minicom/serial port is not holding FT4232)"
    sleep 1
else
    echo "== 1. POR pulse skipped (POR=0) =="
fi

echo "== 2. JTAG program via xsdb =="
rm -f "$LOG"
PIDFILE=$(mktemp /tmp/anz_xsdb_pid.XXXXXX)
trap 'rm -f "$PIDFILE"' EXIT

# Start xsdb in its own session so the whole tree (bash wrapper, rlwrap,
# loader) belongs to one process group; stdin is /dev/null so xsdb never
# blocks waiting for interactive input or gets SIGTTIN/stopped on a TTY.
PDI="$PDI" setsid bash -c 'echo $$ > "$1"; shift; exec "$@"' _ "$PIDFILE" "$XSDB" "$TCL" \
    < /dev/null > "$LOG" 2>&1 &
launcher_pid=$!

# Wait for the session leader to record its PID.
for _ in $(seq 1 50); do
    [ -s "$PIDFILE" ] && break
    sleep 0.05
done
xsdb_pid=$(cat "$PIDFILE" 2>/dev/null || true)

saw_success=0
saw_complete=0
saw_error=0
marker_seen_at=0
deadline=$(( $(date +%s) + PROG_TIMEOUT ))

while true; do
    if grep -qF "$SUCCESS_MARKER" "$LOG" 2>/dev/null; then
        if [ "$saw_success" = 0 ]; then
            saw_success=1
            marker_seen_at=$(date +%s)
        fi
    fi
    if grep -qF "$FLOW_DONE_MARKER" "$LOG" 2>/dev/null; then
        saw_complete=1
        break
    fi
    if grep -qE "^ERROR:" "$LOG" 2>/dev/null || grep -qE "^ERROR: " "$LOG" 2>/dev/null; then
        saw_error=1
        break
    fi
    # If the Tcl script printed the success marker but did not reach the
    # flow-complete line within 1 s, stop waiting and terminate xsdb.
    if [ "$saw_success" = 1 ] && [ $(( $(date +%s) - marker_seen_at )) -ge 1 ]; then
        break
    fi
    if [ -n "$xsdb_pid" ] && ! kill -0 "$xsdb_pid" 2>/dev/null; then
        break
    fi
    if [ "$(date +%s)" -ge "$deadline" ]; then
        break
    fi
    sleep 0.2
done

# Explicitly tear down the xsdb process tree.  Even with the Tcl `exit` path
# xsdb can remain alive in teardown; never leave it hanging the shell.
if [ -n "$xsdb_pid" ]; then
    # Brief grace so the final marker lines flush to the log.
    for _ in $(seq 1 5); do
        kill -0 "$xsdb_pid" 2>/dev/null || break
        sleep 0.1
    done
    kill_xsdb_session "$xsdb_pid"
fi
# Reap the setsid launcher if it is still a child of this shell.
wait "$launcher_pid" 2>/dev/null || true

echo "--- xsdb output ---"
cat "$LOG" 2>/dev/null || true
echo "-------------------"

if [ "$saw_success" != 1 ] && ! grep -qF "$SUCCESS_MARKER" "$LOG" 2>/dev/null; then
    if grep -qF "PLM stalled during programming" "$LOG" 2>/dev/null; then
        die "JTAG programming stalled (PLM stalled during programming) - physical BOOTMODE switches are likely not in JTAG mode (0x0). Set BOOTMODE to JTAG and power-cycle the board, then re-run; see $LOG"
    fi
    if [ "$saw_error" = 1 ]; then
        die "JTAG programming reported an error; see $LOG"
    fi
    die "JTAG programming did not report success within ${PROG_TIMEOUT}s; see $LOG"
fi

echo "== 3. Result =="
echo "PROGRAM OK: $PDI log=$LOG"
exit 0
