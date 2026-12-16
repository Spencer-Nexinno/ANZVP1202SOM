#!/usr/bin/env bash
# build_and_package.sh
#
# Finish the FPGA build (top-level synth + implementation + bitstream) on the
# EXISTING project, then package the app PDI (hardware + board-test ELF).
#
# This is the terminal-side continuation of the work done in this session:
# all 18 out-of-context IP synthesis runs are already complete; this script
# only runs the remaining top-level synthesis and implementation, then bootgen.
#
# Run from a NORMAL terminal on the host (NOT the WorkBuddy sandbox, which
# reaps long-running processes at ~10 min).
#
# Usage:
#   ./scripts/build_and_package.sh
#
# Idempotent: safe to re-run if interrupted. The project is resumable.

set -euo pipefail

REPO=/home/eelab02-cto/FPGA_Proj/ANZVP1202SOM
PROJ="$REPO/build/ANZVP1202SOM_01/ANZVP1202SOM_01.xpr"
VIVADO=/opt/Xilinx/2026.1/Vivado/bin/vivado
BOOTGEN=/opt/Xilinx/2026.1/Vivado/bin/bootgen
ELF="$REPO/workspace/Board_Test/build/Board_Test.elf"
IMPL_DIR="$REPO/build/ANZVP1202SOM_01/ANZVP1202SOM_01.runs/impl_1"
RELEASE="$REPO/release/hardware"
HARD_PDI="$RELEASE/ANZVP1202SOM_01.pdi"
APP_PDI="$RELEASE/ANZVP1202SOM_01_app.pdi"

echo "================================================="
echo "0. Pre-flight"
echo "================================================="
ls -la "$ELF" || { echo "ERROR: ELF missing, rebuild the app first"; exit 1; }
[ -f "$PROJ" ] || { echo "ERROR: project not found: $PROJ"; exit 1; }

echo "================================================="
echo "1. Synthesis + Implementation + write_device_image"
echo "================================================="
# This is the long step (20-60 min). All OOC IP runs are cached.
"$VIVADO" -mode batch -source "$REPO/scripts/finish_synth.tcl" \
    -nojournal -log "$REPO/build/run_to_bitstream.log"

echo ""
echo "================================================="
echo "2. Copy hardware PDI to release"
echo "================================================="
HARD_SRC=$(ls "$IMPL_DIR"/*.pdi 2>/dev/null | head -1)
if [ -z "$HARD_SRC" ]; then
    echo "ERROR: no .pdi produced by write_device_image in $IMPL_DIR"
    exit 1
fi
cp -f "$HARD_SRC" "$HARD_PDI"
echo "hardware PDI -> $HARD_PDI"

echo ""
echo "================================================="
echo "3. Timing summary (WNS/TNS)"
echo "================================================="
"$VIVADO" -mode batch -source "$REPO/scripts/timing_report.tcl" \
    -nojournal -log "$REPO/build/timing_report.log" 2>&1 | \
    grep -iE "WNS|TNS|WHS|THS|slack|failing" | head -20 || \
    echo "(timing report not produced; check impl_1 report_timing_summary manually)"

echo ""
echo "================================================="
echo "4. Generate app.bif and package app PDI (bootgen)"
echo "================================================="
APP_BIF="$IMPL_DIR/app.bif"
cat > "$APP_BIF" <<EOF
new_bif:
{
 id_code = 0x14d00093
 extended_id_code = 0x01
 id = 0x2
 image
 {
  name = pmc_subsys
  id = 0x1c000001
  partition
  {
   id = 0x01
   type = bootloader
   file = gen_files/plm.elf
  }
  partition
  {
   id = 0x09
   type = pmcdata, load = 0xf2000000
   file = gen_files/pmc_data.cdo
  }
 }
 image
 {
  name = lpd
  id = 0x4210002
  partition
  {
   id = 0x0C
   type = cdo
   file = gen_files/lpd_data.cdo
  }
  partition
  {
   id = 0x0B
   core = psm
   file = static_files/psm_fw.elf
  }
 }
 image
 {
  name = fpd
  id = 0x420c003
  partition
  {
   id = 0x08
   type = cdo
   file = gen_files/fpd_data.cdo
  }
 }
 image
 {
  name = pl_cfi
  id = 0x18700000
  partition
  {
   id = 0x03
   type = cdo
   file = ANZVP1202SOM_top.rcdo
  }
  partition
  {
   id = 0x05
   type = cdo
   file = ANZVP1202SOM_top.rnpi
  }
 }
 image
 {
  name = apu_subsystem
  id = 0x1c000000
  partition
  {
   id = 0x0
   type = elf
   core = a72-0
   file = $ELF
  }
 }
}
EOF
echo "app.bif written -> $APP_BIF"

# bootgen must run from impl_1 so it can resolve the pmc/lpd/fpd/pl_cfi files
# that write_device_image staged there.
pushd "$IMPL_DIR" > /dev/null
"$BOOTGEN" -arch versal -image app.bif -w -o "$APP_PDI"
popd > /dev/null
echo "app PDI -> $APP_PDI"

echo ""
echo "================================================="
echo "5. Verify app PDI contents"
echo "================================================="
"$BOOTGEN" -arch versal -dump "$APP_PDI" -dump_dir /tmp/anz_app_dump \
    > /tmp/anz_app_dump.log 2>&1 || true
grep -iE "apu_subsystem|a72-0|elf" /tmp/anz_app_dump.log | head -10

echo ""
echo "================================================="
echo "DONE"
echo "================================================="
echo "Next: program and run the board test"
echo "  ./scripts/verify_fabric_prbs_on_board.sh"
