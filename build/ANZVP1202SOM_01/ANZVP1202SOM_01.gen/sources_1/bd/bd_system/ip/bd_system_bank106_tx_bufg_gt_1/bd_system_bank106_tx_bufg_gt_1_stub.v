// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
// Date        : Sun Dec  6 11:49:56 2026
// Host        : eelab02-cto running 64-bit Ubuntu 26.04.1 LTS
// Command     : write_verilog -force -mode synth_stub
//               /home/eelab02-cto/FPGA_Proj/ANZVP1202SOM/build/ANZVP1202SOM_01/ANZVP1202SOM_01.gen/sources_1/bd/bd_system/ip/bd_system_bank106_tx_bufg_gt_1/bd_system_bank106_tx_bufg_gt_1_stub.v
// Design      : bd_system_bank106_tx_bufg_gt_1
// Purpose     : Stub declaration of top-level module interface
// Device      : xcvp1202-vsva2785-1MP-i-S
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* CHECK_LICENSE_TYPE = "bd_system_bank106_tx_bufg_gt_1,bd_system_bank106_tx_bufg_gt_1_inst,{}" *) (* CORE_GENERATION_INFO = "bd_system_bank106_tx_bufg_gt_1,bd_system_bank106_tx_bufg_gt_1_inst,{x_ipProduct=Vivado 2026.1,x_ipVendor=xilinx.com,x_ipLibrary=ip,x_ipName=bufg_gt,x_ipVersion=1.0,x_ipCoreRevision=11,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) 
(* X_CORE_INFO = "bd_system_bank106_tx_bufg_gt_1_inst,Vivado 2026.1" *) 
module bd_system_bank106_tx_bufg_gt_1(outclk, gt_bufgtce, gt_bufgtcemask, 
  gt_bufgtclr, gt_bufgtclrmask, gt_bufgtdiv, usrclk)
/* synthesis syn_black_box black_box_pad_pin="gt_bufgtce,gt_bufgtcemask,gt_bufgtclr,gt_bufgtclrmask,gt_bufgtdiv[2:0]" */
/* synthesis syn_force_seq_prim="outclk" */
/* synthesis syn_force_seq_prim="usrclk" */;
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 outclk CLK" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME outclk, FREQ_HZ 322266000.0, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_system_gt_quad_base_0_1_ch0_txoutclk, INSERT_VIP 0" *) input outclk /* synthesis syn_isclock = 1 */;
  input gt_bufgtce;
  input gt_bufgtcemask;
  input gt_bufgtclr;
  input gt_bufgtclrmask;
  input [2:0]gt_bufgtdiv;
  (* X_INTERFACE_INFO = "xilinx.com:signal:gt_usrclk:1.0 usrclk CLK" *) (* X_INTERFACE_MODE = "master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME usrclk, FREQ_HZ 322266000.0, PARENT_ID undef, PHASE 0.0, CLK_DOMAIN bd_system_gt_quad_base_0_1_ch0_txoutclk" *) output usrclk /* synthesis syn_isclock = 1 */;
endmodule
