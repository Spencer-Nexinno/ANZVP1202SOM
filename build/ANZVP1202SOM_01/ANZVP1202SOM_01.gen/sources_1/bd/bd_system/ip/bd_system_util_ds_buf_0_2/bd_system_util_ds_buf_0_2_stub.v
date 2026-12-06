// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
// Date        : Sun Dec  6 11:50:44 2026
// Host        : eelab02-cto running 64-bit Ubuntu 26.04.1 LTS
// Command     : write_verilog -force -mode synth_stub
//               /home/eelab02-cto/FPGA_Proj/ANZVP1202SOM/build/ANZVP1202SOM_01/ANZVP1202SOM_01.gen/sources_1/bd/bd_system/ip/bd_system_util_ds_buf_0_2/bd_system_util_ds_buf_0_2_stub.v
// Design      : bd_system_util_ds_buf_0_2
// Purpose     : Stub declaration of top-level module interface
// Device      : xcvp1202-vsva2785-1MP-i-S
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* CHECK_LICENSE_TYPE = "bd_system_util_ds_buf_0_2,util_ds_buf,{}" *) (* core_generation_info = "bd_system_util_ds_buf_0_2,util_ds_buf,{x_ipProduct=Vivado 2026.1,x_ipVendor=xilinx.com,x_ipLibrary=ip,x_ipName=util_ds_buf,x_ipVersion=2.2,x_ipCoreRevision=10,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED,C_SIZE=1,C_BUF_TYPE=ibufds_gtme5,C_BUFGCE_DIV=1,C_BUFG_GT_SYNC=0,C_OBUFDS_GTE5_ADV=00,C_REFCLK_ICNTL_TX=00000,C_SIM_DEVICE=VERSAL_AI_CORE_ES1,C_DIVBY2=0}" *) (* downgradeipidentifiedwarnings = "yes" *) 
(* x_core_info = "util_ds_buf,Vivado 2026.1" *) 
module bd_system_util_ds_buf_0_2(IBUFDS_GTME5_I, IBUFDS_GTME5_IB, 
  IBUFDS_GTME5_CEB, IBUFDS_GTME5_O, IBUFDS_GTME5_ODIV2)
/* synthesis syn_black_box black_box_pad_pin="IBUFDS_GTME5_I[0:0],IBUFDS_GTME5_IB[0:0],IBUFDS_GTME5_CEB[0:0],IBUFDS_GTME5_O[0:0],IBUFDS_GTME5_ODIV2[0:0]" */;
  (* x_interface_info = "xilinx.com:interface:diff_clock:1.0 CLK_IN_D1 CLK_P" *) (* x_interface_mode = "slave CLK_IN_D1" *) (* x_interface_parameter = "XIL_INTERFACENAME CLK_IN_D1, BOARD.ASSOCIATED_PARAM DIFF_CLK_IN_BOARD_INTERFACE, CAN_DEBUG false, FREQ_HZ 156250000" *) input [0:0]IBUFDS_GTME5_I;
  (* x_interface_info = "xilinx.com:interface:diff_clock:1.0 CLK_IN_D1 CLK_N" *) input [0:0]IBUFDS_GTME5_IB;
  input [0:0]IBUFDS_GTME5_CEB;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 IBUFDS_GTME5_O CLK" *) (* x_interface_mode = "slave IBUFDS_GTME5_O" *) (* x_interface_parameter = "XIL_INTERFACENAME IBUFDS_GTME5_O, FREQ_HZ 156250000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_system_util_ds_buf_0_2_IBUFDS_GTME5_O, INSERT_VIP 0" *) output [0:0]IBUFDS_GTME5_O;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 IBUFDS_GTME5_ODIV2 CLK" *) (* x_interface_mode = "slave IBUFDS_GTME5_ODIV2" *) (* x_interface_parameter = "XIL_INTERFACENAME IBUFDS_GTME5_ODIV2, FREQ_HZ 156250000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_system_util_ds_buf_0_2_IBUFDS_GTME5_ODIV2, INSERT_VIP 0" *) output [0:0]IBUFDS_GTME5_ODIV2;
endmodule
