# Additional clean files
cmake_minimum_required(VERSION 3.16)

if("${CONFIG}" STREQUAL "" OR "${CONFIG}" STREQUAL "")
  file(REMOVE_RECURSE
  "/home/eelab02-cto/FPGA_Proj/ANZVP1202SOM/workspace/anzvp1202_platform/psv_cortexa72_0/standalone_domain/bsp/include/lwipopts.h"
  "/home/eelab02-cto/FPGA_Proj/ANZVP1202SOM/workspace/anzvp1202_platform/psv_cortexa72_0/standalone_domain/bsp/include/sleep.h"
  "/home/eelab02-cto/FPGA_Proj/ANZVP1202SOM/workspace/anzvp1202_platform/psv_cortexa72_0/standalone_domain/bsp/include/xemac_ieee_reg.h"
  "/home/eelab02-cto/FPGA_Proj/ANZVP1202SOM/workspace/anzvp1202_platform/psv_cortexa72_0/standalone_domain/bsp/include/xemacpsif_hw.h"
  "/home/eelab02-cto/FPGA_Proj/ANZVP1202SOM/workspace/anzvp1202_platform/psv_cortexa72_0/standalone_domain/bsp/include/xiltimer.h"
  "/home/eelab02-cto/FPGA_Proj/ANZVP1202SOM/workspace/anzvp1202_platform/psv_cortexa72_0/standalone_domain/bsp/include/xlwipconfig.h"
  "/home/eelab02-cto/FPGA_Proj/ANZVP1202SOM/workspace/anzvp1202_platform/psv_cortexa72_0/standalone_domain/bsp/include/xtimer_config.h"
  "/home/eelab02-cto/FPGA_Proj/ANZVP1202SOM/workspace/anzvp1202_platform/psv_cortexa72_0/standalone_domain/bsp/lib/liblwip220.a"
  "/home/eelab02-cto/FPGA_Proj/ANZVP1202SOM/workspace/anzvp1202_platform/psv_cortexa72_0/standalone_domain/bsp/lib/libxiltimer.a"
  )
endif()
