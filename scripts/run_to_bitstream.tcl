open_project build/ANZVP1202SOM_01/ANZVP1202SOM_01.xpr
reset_run synth_1
launch_runs synth_1 -jobs 16
wait_on_run synth_1
set st [get_property STATUS [get_runs synth_1]]
puts "synth_1 : $st"
if {[string first "Complete!" $st] == -1} { error "synth_1 failed: $st" }
launch_runs impl_1 -to_step write_bitstream -jobs 16
wait_on_run impl_1
set ist [get_property STATUS [get_runs impl_1]]
puts "impl_1 : $ist"
if {[string first "write_device_image Complete!" $ist] == -1 &&
    [string first "write_bitstream Complete!" $ist] == -1} { error "impl failed: $ist" }
puts "===== BUILD COMPLETE ====="
