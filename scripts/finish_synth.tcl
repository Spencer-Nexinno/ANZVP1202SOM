# Drive synth_1 -> impl_1 -> write_device_image to completion on the existing
# project. All 18 OOC IP synth runs are already complete; this just needs the
# top-level synthesis and implementation. Must be run from the repo root.
open_project build/ANZVP1202SOM_01/ANZVP1202SOM_01.xpr

# Top-level synth_1 was killed mid-run previously; reset to a clean state.
reset_run synth_1
launch_runs synth_1 -jobs 16
wait_on_run synth_1
set st [get_property STATUS [get_runs synth_1]]
puts "synth_1 : $st"
if {[string first "Complete!" $st] == -1} {
    error "synth_1 did not complete: $st"
}

puts "===== Starting Implementation ====="
# write_device_image (not write_bitstream) produces the hardware-only .pdi for
# Versal. It runs write_bitstream first, then packs the PDI.
launch_runs impl_1 -to_step write_device_image -jobs 16
wait_on_run impl_1
set ist [get_property STATUS [get_runs impl_1]]
puts "impl_1 : $ist"
if {[string first "write_device_image Complete!" $ist] == -1 &&
    [string first "write_bitstream Complete!" $ist] == -1} {
    error "Implementation/bitstream failed: $ist"
}

puts "===== BUILD COMPLETE ====="
puts "impl_1: $ist"
