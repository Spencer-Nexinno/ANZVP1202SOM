set hw_server_url "localhost:3121"
set interval_ms 60000
set warning_c 75.0
set critical_c 85.0

if {[info exists ::env(HW_SERVER_URL)]} {
    set hw_server_url $::env(HW_SERVER_URL)
}
if {[info exists ::env(TEMP_WARN_C)]} {
    set warning_c $::env(TEMP_WARN_C)
}
if {[info exists ::env(TEMP_CRIT_C)]} {
    set critical_c $::env(TEMP_CRIT_C)
}
if {![string is double -strict $warning_c] ||
    ![string is double -strict $critical_c] ||
    $warning_c >= $critical_c} {
    error "TEMP_WARN_C and TEMP_CRIT_C must be numeric, with warning below critical"
}

proc temperature_to_celsius {value scale} {
    if {![string is double -strict $value]} {
        error "SysMon returned a non-numeric temperature: '$value'"
    }

    switch -nocase -- $scale {
        Celsius     { return [expr {double($value)}] }
        Fahrenheit  { return [expr {(double($value) - 32.0) * 5.0 / 9.0}] }
        Kelvin      { return [expr {double($value) - 273.15}] }
        default     { error "Unsupported SysMon temperature scale: '$scale'" }
    }
}

proc sample_sysmon {sysmon} {
    global log_channel warning_c critical_c max_sampled_c

    refresh_hw_sysmon $sysmon
    set name [get_property NAME $sysmon]
    set raw_temperature [get_property DEVICE_TEMP $sysmon]
    set scale [get_property DEVICE_TEMP_SCALE $sysmon]
    set temperature_c [temperature_to_celsius $raw_temperature $scale]

    if {![info exists max_sampled_c($name)] ||
        $temperature_c > $max_sampled_c($name)} {
        set max_sampled_c($name) $temperature_c
    }

    set status NORMAL
    if {$temperature_c >= $critical_c} {
        set status CRITICAL
    } elseif {$temperature_c >= $warning_c} {
        set status WARN
    }

    set timestamp [clock format [clock seconds] -format "%Y-%m-%dT%H:%M:%S%z"]
    set row [format "%s,%s,%.2f,%.2f,%s" \
        $timestamp [string map {, _} $name] $temperature_c \
        $max_sampled_c($name) $status]
    puts $row
    puts $log_channel $row
    flush $log_channel
}

open_hw_manager
connect_hw_server -url $hw_server_url
set targets [get_hw_targets -quiet]
if {[llength $targets] == 0} {
    error "No hardware targets found on $hw_server_url"
}
open_hw_target [lindex $targets 0]

set device ""
foreach candidate [get_hw_devices] {
    if {[string match -nocase "*xcvp1202*" [get_property PART $candidate]]} {
        set device $candidate
        break
    }
}
if {$device eq ""} {
    error "No XCVP1202 device found on the open hardware target"
}

current_hw_device $device
refresh_hw_device $device
set sysmons [get_hw_sysmons -of_objects $device]
if {[llength $sysmons] == 0} {
    error "No SysMon objects found for [get_property PART $device]"
}

if {[info exists ::env(TEMP_MONITOR_LOG)]} {
    set log_path [file normalize $::env(TEMP_MONITOR_LOG)]
} else {
    set log_path [file normalize "fpga_temperature.csv"]
}
set write_header [expr {![file exists $log_path] || [file size $log_path] == 0}]
set log_channel [open $log_path a]
fconfigure $log_channel -buffering line
if {$write_header} {
    puts $log_channel "timestamp,sysmon,current_c,max_sampled_c,status"
}

set sample_limit 0
if {[info exists ::env(TEMP_MONITOR_SAMPLES)]} {
    set sample_limit $::env(TEMP_MONITOR_SAMPLES)
}
if {![string is integer -strict $sample_limit] || $sample_limit < 0} {
    error "TEMP_MONITOR_SAMPLES must be zero (continuous) or a positive integer"
}

puts "Monitoring [get_property PART $device] every [expr {$interval_ms / 1000}] seconds."
puts "CSV log: $log_path (Ctrl+C to stop; no board settings are changed)"

set sample_count 0
while {$sample_limit == 0 || $sample_count < $sample_limit} {
    foreach sysmon $sysmons {
        sample_sysmon $sysmon
    }
    incr sample_count
    if {$sample_limit == 0 || $sample_count < $sample_limit} {
        after $interval_ms
    }
}

close $log_channel
