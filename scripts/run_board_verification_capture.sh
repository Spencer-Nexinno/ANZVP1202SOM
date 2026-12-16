#!/usr/bin/env bash
# run_board_verification_capture.sh
#
# Host-side wrapper for verify_fabric_prbs_on_board.sh.
#
# Run this from a NORMAL terminal on the PC that has the ANZVP1202 carrier
# attached.  It captures preflight diagnostics, the full verification output,
# and the generated per-test transcripts into ONE timestamped directory under
# results/.  Paste the printed SUMMARY path back to WorkBuddy.
#
# Optional:
#   PORT=/dev/ttyUSB2 ./scripts/run_board_verification_capture.sh

set -uo pipefail

REPO=/home/eelab02-cto/FPGA_Proj/ANZVP1202SOM
PORT=${PORT:-/dev/ttyUSB1}
STAMP=$(date +%Y%m%d_%H%M%S)
CAPTURE="$REPO/results/verify_$STAMP"
RUN_LOG="$CAPTURE/run.log"
SUMMARY="$CAPTURE/summary.txt"
MARKER="$CAPTURE/.start_marker"

mkdir -p "$CAPTURE" "$REPO/results"
: > "$MARKER"

{
    echo "=== board verification capture ==="
    echo "DATE: $(date --iso-8601=seconds)"
    echo "HOST: $(hostname)"
    echo "USER: $(whoami)"
    echo "REPO: $REPO"
    echo "PORT: $PORT"
    echo

    echo "--- serial / USB nodes visible to THIS shell ---"
    ls -la /dev/ttyUSB* /dev/ttyACM* /dev/serial/by-id 2>&1 || true
    echo

    echo "--- Python module check ---"
    python3 - <<'PY' 2>&1 || true
import sys
print("python:", sys.version.split()[0], sys.executable)
for mod in ("serial", "ftdi1"):
    try:
        m = __import__(mod)
        print(f"{mod}: OK ({getattr(m, '__file__', 'builtin')})")
    except Exception as exc:
        print(f"{mod}: MISSING ({exc})")
PY
    echo

    echo "--- Xilinx tools ---"
    ls -l /opt/Xilinx/2026.1/Vitis/bin/xsdb 2>&1 || true
    echo

    echo "--- artifacts ---"
    stat -c '%y %s %n' \
        "$REPO/release/hardware/ANZVP1202SOM_01_app.pdi" \
        "$REPO/workspace/Board_Test/build/Board_Test.elf" 2>&1 || true
    echo

    echo "=== running verify_fabric_prbs_on_board.sh ==="
} | tee "$RUN_LOG"

set +e
"$REPO/scripts/verify_fabric_prbs_on_board.sh" 2>&1 | tee -a "$RUN_LOG"
rc=${PIPESTATUS[0]}

printf '%s\n' "$rc" > "$CAPTURE/EXIT_CODE"

{
    echo "=== board verification summary ==="
    echo "exit_code: $rc"
    echo "capture_dir: $CAPTURE"
    echo "main_log: $RUN_LOG"
    echo
    echo "--- key result lines ---"
    grep -aE \
        '== [0-9]\.|AUTO TEST|PASS|FAIL|ERROR|No menu prompt|programmed successfully|programming flow complete|JTAG programming confirmed|BOOT MODE|Transcript:|POR pulsed|done:' \
        "$RUN_LOG" 2>/dev/null || true
    echo
    echo "--- generated transcripts copied into capture dir ---"
    find "$CAPTURE" -maxdepth 1 -type f \
        \( -name 'console_*.log' -o -name 'key_*_*.log' \) \
        -printf '%f\n' 2>/dev/null | sort || true
} | tee "$SUMMARY"

# Copy any transcripts produced by run_board_tests.py into the capture dir.
find "$REPO/results" -maxdepth 1 -type f -newer "$MARKER" \
    \( -name 'console_*.log' -o -name 'key_*_*.log' \) \
    -exec cp -f {} "$CAPTURE/" \; 2>/dev/null || true

echo
echo "Capture directory: $CAPTURE"
echo "Main log:          $RUN_LOG"
echo "Summary:           $SUMMARY"
echo "Exit code:         $rc"
echo
echo "Paste this file back to WorkBuddy:"
echo "  $SUMMARY"
