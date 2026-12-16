#!/usr/bin/env bash
# verify_fabric_prbs_on_board.sh
#
# On-board verification of the reconstructed fabric-PRBS GT self-test.
# Run from a NORMAL terminal on the host that has the ANZVP1202 carrier
# attached over USB (this script cannot run inside a restricted sandbox).
#
# It:
#   1. sanity-checks the freshly rebuilt ELF and app PDI,
#   2. configures the FT4232 console channel B (/dev/ttyUSB1),
#   3. pulses the FPGA POR line,
#   4. JTAG-programs the app PDI (fabric PRBS RTL + ported test_gt.c),
#   5. runs the GTY106 (QSFP3) and GTY200 (QSFP1) fabric-PRBS menu tests and
#      captures their transcripts under results/.
#
# Prerequisites: BOOTMODE switches in JTAG mode (0x0) for step 4; QSFP cages
# fitted with external loopback modules for the PRBS tests.

set -euo pipefail

REPO=/home/eelab02-cto/FPGA_Proj/ANZVP1202SOM
PDI=$REPO/release/hardware/ANZVP1202SOM_01_app.pdi
ELF=$REPO/workspace/Board_Test/build/Board_Test.elf
PORT=${PORT:-/dev/ttyUSB1}
XSDB=/opt/Xilinx/2026.1/Vitis/bin/xsdb

echo "== 0. sanity: rebuilt artifacts =="
ls -la "$ELF" "$PDI"

echo "== 1. configure console ($PORT) =="
stty -F "$PORT" 115200 raw -echo -crtscts -ixon

echo "== 2. POR pulse (system python3 has the ftdi1 bindings) =="
python3 "$REPO/scripts/ft4232_por.py" --pulse
sleep 1

echo "== 3. JTAG program app PDI =="
# Always POR before programming: a second `device program` without POR can
# leave the PLM busy (error 0x03024001) and wedge JTAG (README issue #10).
# The Tcl wrapper also checks BOOT MODE and forces Versal JTAG boot recovery
# if the ROM reports "ROM in error state" (e.g. physical boot switches not 0x0).
PROG_LOG=$(mktemp /tmp/anz_jtag_program.XXXXXX.log)
set +e
PDI="$PDI" timeout 120 "$XSDB" "$REPO/scripts/program_app_pdi.tcl" 2>&1 | tee "$PROG_LOG"
prog_rc=${PIPESTATUS[0]}
set -e

# A post-program xsdb hang must not block the console tests.  Trust the
# explicit success marker from the Tcl flow, not the xsdb exit status.
if ! grep -q "programmed successfully" "$PROG_LOG"; then
    echo "ERROR: JTAG programming did not report success (xsdb rc=$prog_rc)"
    exit "${prog_rc:-1}"
fi
echo "== JTAG programming confirmed; xsdb rc=$prog_rc =="

echo "== 4. run GT fabric-PRBS tests over the console =="
# menu key 9 = GTY106 (QSFP3), key a = GTY200 (QSFP1).
python3 "$REPO/scripts/run_board_tests.py" \
    --port "$PORT" --keys 9,a --timeout 120

echo "== done: transcripts in $REPO/results/ =="
