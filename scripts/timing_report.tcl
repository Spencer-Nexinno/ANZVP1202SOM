# timing_report.tcl — print the post-route timing summary (WNS/TNS/WHS/THS).
# Run after implementation completes. Run from repo root.
open_project build/ANZVP1202SOM_01/ANZVP1202SOM_01.xpr
open_run impl_1
report_timing_summary -delay_type min_max -report_unconstrained -check_timing_verbose \
    -max_paths 10 -file build/timing_summary.rpt
report_timing_summary -delay_type min_max -max_paths 10
puts "=== TIMING REPORT WRITTEN to build/timing_summary.rpt ==="
