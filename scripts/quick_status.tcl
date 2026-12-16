open_project build/ANZVP1202SOM_01/ANZVP1202SOM_01.xpr
puts "synth_1: [get_property STATUS [get_runs synth_1]]"
puts "impl_1: [get_property STATUS [get_runs impl_1]]"
puts "=== OOC complete count ==="
set done 0; set tot 0
foreach r [get_runs *synth_1] {
    incr tot
    if {[get_property STATUS $r] eq "synth_design Complete!"} { incr done }
}
puts "$done / $tot OOC runs complete"
