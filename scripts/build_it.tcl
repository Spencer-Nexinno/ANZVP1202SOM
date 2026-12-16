###############################################################################
# ANZVP1202 SOM Project Build Script
# Vivado 2026.1
###############################################################################

###############################################################################
# Version Control
###############################################################################

set VERSION "01"

set BASE_PROJECT_NAME "ANZVP1202SOM"
set PROJECT_NAME "${BASE_PROJECT_NAME}_${VERSION}"

###############################################################################
# Device
###############################################################################

set FPGA_PART "xcvp1202-vsva2785-1MP-i-S"

###############################################################################
# Directory Structure
###############################################################################

set SCRIPT_DIR [file normalize [file dirname [info script]]]
set ROOT_DIR   [file normalize "$SCRIPT_DIR/.."]

# Windows: map ROOT_DIR to a short drive letter (subst) to avoid MAX_PATH
# (260 chars) failures in the Versal PLM/BSP build (mb-gcc)
#######################################################################

set SUBST_DRIVE "V:"

if {$tcl_platform(platform) eq "windows" && \
    ![string equal -nocase [string range $ROOT_DIR 0 1] $SUBST_DRIVE]} {

    set mapped ""

    foreach line [split [exec subst] "\n"] {
        regexp -nocase "^${SUBST_DRIVE}\\\\: => (.+)$" \
            [string trim $line] -> mapped
    }

    if {$mapped eq ""} {
        exec subst $SUBST_DRIVE [file nativename $ROOT_DIR]
        puts "Mapped $SUBST_DRIVE => $ROOT_DIR"
    } elseif {![string equal -nocase \
        [file normalize $mapped] $ROOT_DIR]} {
        error "$SUBST_DRIVE is already mapped to '$mapped'. \
Run 'subst $SUBST_DRIVE /D' or change SUBST_DRIVE."
    }

    set ROOT_DIR [file normalize "$SUBST_DRIVE/"]
}


set PROJECT_DIR    [file normalize "$ROOT_DIR/build/$PROJECT_NAME"]
set HDL_DIR        [file normalize "$ROOT_DIR/hdl"]
set CONSTRAINT_DIR [file normalize "$ROOT_DIR/constrains"]
set RELEASE_DIR    [file normalize "$ROOT_DIR/release/hardware"]

set BD_SCRIPT      [file normalize "$SCRIPT_DIR/bd_system.tcl"]

###############################################################################
# Create Project
###############################################################################

puts "================================================="
puts "Creating Project : $PROJECT_NAME"
puts "Location         : $PROJECT_DIR"
puts "Device           : $FPGA_PART"
puts "================================================="

file mkdir $PROJECT_DIR
file mkdir $RELEASE_DIR

create_project \
    $PROJECT_NAME \
    $PROJECT_DIR \
    -part $FPGA_PART \
    -force

set_property target_language Verilog [current_project]

###############################################################################
# Add RTL Sources (BEFORE the block design so that BD module references such
# as gt_prbs_quad resolve via create_bd_cell -type module -reference).
###############################################################################

puts "Adding RTL Sources..."

add_files -norecurse \
    [glob $HDL_DIR/ANZVP1202SOM_top.sv]

# Fabric PRBS-31 self-test RTL (module references inside the GTYP quads).
add_files -norecurse \
    [glob $HDL_DIR/gt_prbs31.sv] \
    [glob $HDL_DIR/gt_prbs_quad.sv]

update_compile_order -fileset sources_1

###############################################################################
# Generate Block Design
###############################################################################

puts "Generating Block Design..."

source $BD_SCRIPT

###############################################################################
# Validate / Save BD
###############################################################################

validate_bd_design
save_bd_design

set bd_file [get_files bd_system.bd]

generate_target all $bd_file

###############################################################################
# Add Constraints
###############################################################################

puts "Adding Constraints..."

set xdc_files [concat \
    [glob -nocomplain "$CONSTRAINT_DIR/lpddr4.xdc"] \
    [glob -nocomplain "$CONSTRAINT_DIR/ANZVP1202SOM_interfaces.xdc"]]


if {[llength $xdc_files] > 0} {

    add_files -fileset constrs_1 $xdc_files

}

# CDC clock-groups constraint for the GT recovered clocks.  These clocks are
# generated during implementation (not visible at synthesis), so this file is
# marked used_in_synthesis=false and applied only during implementation.
set cdc_xdc [glob -nocomplain "$CONSTRAINT_DIR/gt_prbs_cdc.xdc"]
if {[llength $cdc_xdc] > 0} {
    add_files -fileset constrs_1 $cdc_xdc
    set_property used_in_synthesis false [get_files $cdc_xdc]
    set_property used_in_implementation true [get_files $cdc_xdc]
}

###############################################################################
# Set Top Module
###############################################################################

#make_wrapper -files [get_files bd_system.bd] -top
#add_files -norecurse \
#    ${PROJECT_DIR}/${PROJECT_NAME}.srcs/sources_1/bd/bd_system/hdl/bd_system_wrapper.v
#	
#set_property top bd_system_wrapper [current_fileset]


set_property top ANZVP1202SOM_top [current_fileset]

update_compile_order -fileset sources_1
###############################################################################
# Update Compile Order
###############################################################################
update_compile_order -fileset sources_1

###############################################################################
# Run Synthesis
###############################################################################
puts "================================================="
puts "Starting Synthesis"
puts "================================================="

launch_runs synth_1 -jobs 16
wait_on_run synth_1

set synth_status [get_property STATUS [get_runs synth_1]]
if {[string first "synth_design Complete!" $synth_status] == -1} {
    error "Synthesis did not complete successfully: $synth_status"
}

# NOTE: no post-synthesis LOC override for the Serdes2 GT quad.  Setting LOC
# on quad_inst is illegal (GTYP_QUAD site / GTYP_CHANNEL_IPADP bel mismatch)
# and conflicts with the PACKAGE_PIN-locked RPM shape in the interface XDC,
# which already pins the quad to its real Bank200 site.  Vivado ignored the
# old override and emitted 12-1411 critical warnings.

###############################################################################
# Run Implementation
###############################################################################
puts "================================================="
puts "Starting Implementation"
puts "================================================="

launch_runs impl_1 -to_step write_bitstream -jobs 16
wait_on_run impl_1

set impl_status [get_property STATUS [get_runs impl_1]]
if {[string first "write_device_image Complete!" $impl_status] == -1 &&
    [string first "write_bitstream Complete!" $impl_status] == -1} {
    error "Implementation or bitstream generation failed: $impl_status"
}

###############################################################################
# Report Status
###############################################################################
set pdifile [glob -nocomplain \
    "$PROJECT_DIR/$PROJECT_NAME.runs/impl_1/*.pdi"]

puts ""
puts "================================================="
puts "Build Complete"
puts "================================================="

if {[llength $pdifile] > 0} {
    puts "Bitstream Generated:"
    set generated_pdi [lindex $pdifile 0]
    puts $generated_pdi
    set release_pdi "$RELEASE_DIR/${PROJECT_NAME}.pdi"
    file copy -force $generated_pdi $release_pdi
    puts "PDI Copied:"
    puts $release_pdi
} else {
    error "Bitstream/PDI was not generated!"
}

###############################################################################
# Generate XSA
###############################################################################

write_hw_platform \
    -fixed \
    -include_bit \
    -force \
    "$RELEASE_DIR/${PROJECT_NAME}.xsa"

puts "XSA Exported:"
puts "$RELEASE_DIR/${PROJECT_NAME}.xsa"
