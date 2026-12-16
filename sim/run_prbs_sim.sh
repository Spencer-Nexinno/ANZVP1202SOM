#!/usr/bin/env bash
# sim/run_prbs_sim.sh - Run the fabric PRBS-31 generator/checker self-test
# simulation (external-loopback model) with Vivado xsim.
#
# Verifies: checker locks, zero errors over a clean window, a single-bit
# inject produces exactly one counted error, and the bit counter advances.
#
# Usage: bash sim/run_prbs_sim.sh
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
WORK=/tmp/anz_prbs_sim

rm -rf "$WORK"
mkdir -p "$WORK"

XVLOG=/opt/Xilinx/2026.1/Vivado/bin/xvlog
XELAB=/opt/Xilinx/2026.1/Vivado/bin/xelab
XSIM=/opt/Xilinx/2026.1/Vivado/bin/xsim

cd "$WORK"
"$XVLOG" --sv "$ROOT/hdl/gt_prbs31.sv" "$ROOT/sim/tb_gt_prbs31.sv"
"$XELAB" tb_gt_prbs31 -debug typical -s tb_gt_prbs31
"$XSIM" tb_gt_prbs31 -R
