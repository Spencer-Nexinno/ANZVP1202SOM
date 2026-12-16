# Recover the two OOC synth runs that segfaulted (transient ISL crash in
# libxv_isl_iostreams.so), then re-launch the top-level synth_1.
open_project build/ANZVP1202SOM_01/ANZVP1202SOM_01.xpr

set failed_runs {
    bd_system_gt_quad_base_0_1_synth_1
    bd_system_util_ds_buf_0_1_synth_1
}

foreach r $failed_runs {
    if {[get_runs -quiet $r] ne ""} {
        puts "Resetting and re-launching $r ..."
        reset_run $r
        launch_runs $r -jobs 1
    }
}

# Wait for the two recovered runs.
wait_on_run $failed_runs

foreach r $failed_runs {
    set st [get_property STATUS [get_runs $r]]
    puts "$r : $st"
    if {[string first "Complete!" $st] == -1} {
        error "Recovered run $r did not complete: $st"
    }
}

# Now re-launch the top-level synthesis (it will pick up the completed OOC runs).
puts "Re-launching top-level synth_1 ..."
launch_runs synth_1 -jobs 16
wait_on_run synth_1
set st [get_property STATUS [get_runs synth_1]]
puts "synth_1 : $st"
if {[string first "Complete!" $st] == -1} {
    error "synth_1 did not complete: $st"
}
puts "=== SYNTHESIS RECOVERY COMPLETE ==="
