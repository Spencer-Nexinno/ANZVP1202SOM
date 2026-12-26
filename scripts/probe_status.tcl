if {[catch {connect} err]} { puts "CONNECT_ERR: $err"; exit 1 }
targets -set -nocase -filter {name =~ "*Versal*"}
if {[catch {device status jtag_status} st]} { puts "STATUS_ERR: $st" } else { puts $st }
