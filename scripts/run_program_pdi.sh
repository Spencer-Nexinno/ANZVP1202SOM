#!/bin/sh
# Program the rebuilt app PDI over JTAG via xsdb.
export PDI="/home/eelab02-cto/FPGA_Proj/ANZVP1202SOM/release/hardware/ANZVP1202SOM_01_app.pdi"
export PATH="/opt/Xilinx/2026.1/Vivado/bin:$PATH"
exec timeout 180 xsdb /home/eelab02-cto/FPGA_Proj/ANZVP1202SOM/scripts/program_app_pdi.tcl
