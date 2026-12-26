if {[catch {connect} err]} { puts "CONNECT_ERR: $err" } else { puts "CONNECT_OK" }
if {[catch {targets} tgt]} { puts "TARGETS_ERR: $tgt" } else { puts "TARGETS: $tgt" }
