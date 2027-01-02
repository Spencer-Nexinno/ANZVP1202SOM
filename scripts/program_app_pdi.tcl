# program_app_pdi.tcl
#
# Program a Versal PDI over JTAG.  If the boot ROM is not in JTAG boot mode
# (the usual cause of "ROM in error state"), apply the AMD Versal boot-mode
# recovery override before programming.

if {![info exists env(PDI)]} {
    puts stderr "ERROR: PDI environment variable is not set"
    exit 1
}
set pdi $env(PDI)

if {![file exists $pdi]} {
    puts stderr "ERROR: PDI does not exist: $pdi"
    exit 1
}

# Line-buffer stdout/stderr so the shell wrapper can watch the log for the
# success marker while xsdb is still attached.
catch {fconfigure stdout -buffering line}
catch {fconfigure stderr -buffering none}

proc finish {code} {
    # Explicit exit path after programming.  xsdb can still block in teardown
    # (especially when its stdin is a TTY and rlwrap is in the pipeline), so
    # the shell wrapper terminates the xsdb process tree once it has seen the
    # success marker.  Flush first so the marker is in the log before exit.
    flush stdout
    flush stderr
    catch {exit $code}
}

proc die {msg} {
    puts stderr "ERROR: $msg"
    flush stdout
    flush stderr
    catch {exit 1}
}

proc get_boot_mode {status} {
    set bootmode ""
    if {[regexp {BOOT MODE \(Bits \[15:12\]\):[ \t]+([01]{4})} $status -> bootmode]} {
        return $bootmode
    }
    return ""
}

proc force_jtag_boot {} {
    puts "== applying Versal JTAG-boot recovery override =="

    # AMD recovery sequence: enable ISO, override boot mode to JTAG, clear
    # MULTIBOOT, then reset the PMC so the boot ROM re-samples boot mode.
    if {[catch {
        mwr -force 0xf1120000 0xffbff
        mwr 0xf1260200 0x0100
        mwr -force 0xf1110004 0x0
    } err]} {
        die "boot-mode override writes failed: $err"
    }
    puts "BOOT_MODE_OVERRIDE = [mrd 0xf1260200]"

    if {[catch {targets -set -nocase -filter {name =~ "PMC"}} err]} {
        die "cannot select PMC target: $err"
    }
    if {[catch {rst} err]} {
        die "PMC reset failed: $err"
    }
    after 1000

    if {[catch {targets -set -nocase -filter {name =~ "*Versal*"}} err]} {
        die "cannot reselect Versal target after reset: $err"
    }
    if {[catch {device status jtag_status} status]} {
        die "device status after reset failed: $status"
    }
    puts $status
    set bootmode [get_boot_mode $status]
    puts "BOOT MODE after override = $bootmode"

    if {$bootmode ne "0000"} {
        die "could not force JTAG boot mode; set physical BOOTMODE switches to JTAG (0x0) and power-cycle"
    }
    return $bootmode
}

puts "== connect =="
if {[catch {connect} err]} {
    die "connect failed: $err"
}

# Wait for the JTAG target to enumerate; hw_server may have just started.
set ready 0
for {set i 0} {$i < 40} {incr i} {
    if {![catch {ta} tgt] && [string length [string trim $tgt]] > 0} {
        set ready 1
        break
    }
    after 100
}
if {!$ready} {
    die "no JTAG target found"
}

if {[catch {targets -set -nocase -filter {name =~ "*Versal*"}} err]} {
    die "cannot select Versal target: $err"
}

puts "== JTAG status before programming =="
if {[catch {device status jtag_status} status]} {
    die "device status jtag_status failed: $status"
}
puts $status
set bootmode [get_boot_mode $status]
puts "BOOT MODE = $bootmode"

if {$bootmode ne "0000"} {
    puts "BOOT MODE is not JTAG; forcing JTAG boot before programming"
    set bootmode [force_jtag_boot]
}

puts "== programming $pdi =="
set programmed 0
if {[catch {device program $pdi} err]} {
    if {[string first "ROM in error state" $err] >= 0} {
        puts "device program hit ROM in error state; retrying after forced JTAG boot recovery"
        force_jtag_boot
        if {[catch {device program $pdi} err2]} {
            die "device program failed after recovery: $err2"
        }
        set programmed 1
    } else {
        die "device program failed: $err"
    }
} else {
    set programmed 1
}

if {$programmed} {
    puts "== programmed successfully =="
}
# Do not call disconnect here: after `device program` the Versal target can
# be briefly busy re-enumerating and xsdb `disconnect` has been observed to
# hang.  The wrapper script watches this log for the success marker and kills
# the xsdb process tree, so this script always returns control to the shell.
puts "== programming flow complete =="
finish 0
