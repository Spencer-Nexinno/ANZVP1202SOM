//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Command: generate_target bd_6ccd.bd
//Design : bd_6ccd
//Purpose: IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CORE_GENERATION_INFO = "bd_6ccd,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=bd_6ccd,x_ipVersion=1.00.a,x_ipLanguage=VERILOG}" *) (* HW_HANDOFF = "bd_system_noc_lpddr4_0.hwdef" *) 
module bd_6ccd
   (CH0_LPDDR4_0_ca_a,
    CH0_LPDDR4_0_ca_b,
    CH0_LPDDR4_0_ck_c_a,
    CH0_LPDDR4_0_ck_c_b,
    CH0_LPDDR4_0_ck_t_a,
    CH0_LPDDR4_0_ck_t_b,
    CH0_LPDDR4_0_cke_a,
    CH0_LPDDR4_0_cke_b,
    CH0_LPDDR4_0_cs_a,
    CH0_LPDDR4_0_cs_b,
    CH0_LPDDR4_0_dmi_a,
    CH0_LPDDR4_0_dmi_b,
    CH0_LPDDR4_0_dq_a,
    CH0_LPDDR4_0_dq_b,
    CH0_LPDDR4_0_dqs_c_a,
    CH0_LPDDR4_0_dqs_c_b,
    CH0_LPDDR4_0_dqs_t_a,
    CH0_LPDDR4_0_dqs_t_b,
    CH0_LPDDR4_0_reset_n,
    CH0_LPDDR4_1_ca_a,
    CH0_LPDDR4_1_ca_b,
    CH0_LPDDR4_1_ck_c_a,
    CH0_LPDDR4_1_ck_c_b,
    CH0_LPDDR4_1_ck_t_a,
    CH0_LPDDR4_1_ck_t_b,
    CH0_LPDDR4_1_cke_a,
    CH0_LPDDR4_1_cke_b,
    CH0_LPDDR4_1_cs_a,
    CH0_LPDDR4_1_cs_b,
    CH0_LPDDR4_1_dmi_a,
    CH0_LPDDR4_1_dmi_b,
    CH0_LPDDR4_1_dq_a,
    CH0_LPDDR4_1_dq_b,
    CH0_LPDDR4_1_dqs_c_a,
    CH0_LPDDR4_1_dqs_c_b,
    CH0_LPDDR4_1_dqs_t_a,
    CH0_LPDDR4_1_dqs_t_b,
    CH0_LPDDR4_1_reset_n,
    CH1_LPDDR4_0_ca_a,
    CH1_LPDDR4_0_ca_b,
    CH1_LPDDR4_0_ck_c_a,
    CH1_LPDDR4_0_ck_c_b,
    CH1_LPDDR4_0_ck_t_a,
    CH1_LPDDR4_0_ck_t_b,
    CH1_LPDDR4_0_cke_a,
    CH1_LPDDR4_0_cke_b,
    CH1_LPDDR4_0_cs_a,
    CH1_LPDDR4_0_cs_b,
    CH1_LPDDR4_0_dmi_a,
    CH1_LPDDR4_0_dmi_b,
    CH1_LPDDR4_0_dq_a,
    CH1_LPDDR4_0_dq_b,
    CH1_LPDDR4_0_dqs_c_a,
    CH1_LPDDR4_0_dqs_c_b,
    CH1_LPDDR4_0_dqs_t_a,
    CH1_LPDDR4_0_dqs_t_b,
    CH1_LPDDR4_0_reset_n,
    CH1_LPDDR4_1_ca_a,
    CH1_LPDDR4_1_ca_b,
    CH1_LPDDR4_1_ck_c_a,
    CH1_LPDDR4_1_ck_c_b,
    CH1_LPDDR4_1_ck_t_a,
    CH1_LPDDR4_1_ck_t_b,
    CH1_LPDDR4_1_cke_a,
    CH1_LPDDR4_1_cke_b,
    CH1_LPDDR4_1_cs_a,
    CH1_LPDDR4_1_cs_b,
    CH1_LPDDR4_1_dmi_a,
    CH1_LPDDR4_1_dmi_b,
    CH1_LPDDR4_1_dq_a,
    CH1_LPDDR4_1_dq_b,
    CH1_LPDDR4_1_dqs_c_a,
    CH1_LPDDR4_1_dqs_c_b,
    CH1_LPDDR4_1_dqs_t_a,
    CH1_LPDDR4_1_dqs_t_b,
    CH1_LPDDR4_1_reset_n,
    S00_INI_internoc,
    sys_clk0_clk_n,
    sys_clk0_clk_p,
    sys_clk1_clk_n,
    sys_clk1_clk_p);
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH0_LPDDR4_0 CA_A" *) (* X_INTERFACE_MODE = "Master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CH0_LPDDR4_0, CAN_DEBUG false, MY_CATEGORY pl, NOC_ID -1, WRITE_BUFFER_SIZE 80" *) output [5:0]CH0_LPDDR4_0_ca_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH0_LPDDR4_0 CA_B" *) output [5:0]CH0_LPDDR4_0_ca_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH0_LPDDR4_0 CK_C_A" *) output [0:0]CH0_LPDDR4_0_ck_c_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH0_LPDDR4_0 CK_C_B" *) output [0:0]CH0_LPDDR4_0_ck_c_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH0_LPDDR4_0 CK_T_A" *) output [0:0]CH0_LPDDR4_0_ck_t_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH0_LPDDR4_0 CK_T_B" *) output [0:0]CH0_LPDDR4_0_ck_t_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH0_LPDDR4_0 CKE_A" *) output [0:0]CH0_LPDDR4_0_cke_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH0_LPDDR4_0 CKE_B" *) output [0:0]CH0_LPDDR4_0_cke_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH0_LPDDR4_0 CS_A" *) output [0:0]CH0_LPDDR4_0_cs_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH0_LPDDR4_0 CS_B" *) output [0:0]CH0_LPDDR4_0_cs_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH0_LPDDR4_0 DMI_A" *) inout [1:0]CH0_LPDDR4_0_dmi_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH0_LPDDR4_0 DMI_B" *) inout [1:0]CH0_LPDDR4_0_dmi_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH0_LPDDR4_0 DQ_A" *) inout [15:0]CH0_LPDDR4_0_dq_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH0_LPDDR4_0 DQ_B" *) inout [15:0]CH0_LPDDR4_0_dq_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH0_LPDDR4_0 DQS_C_A" *) inout [1:0]CH0_LPDDR4_0_dqs_c_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH0_LPDDR4_0 DQS_C_B" *) inout [1:0]CH0_LPDDR4_0_dqs_c_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH0_LPDDR4_0 DQS_T_A" *) inout [1:0]CH0_LPDDR4_0_dqs_t_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH0_LPDDR4_0 DQS_T_B" *) inout [1:0]CH0_LPDDR4_0_dqs_t_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH0_LPDDR4_0 RESET_N" *) output [0:0]CH0_LPDDR4_0_reset_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH0_LPDDR4_1 CA_A" *) (* X_INTERFACE_MODE = "Master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CH0_LPDDR4_1, CAN_DEBUG false, MY_CATEGORY pl, NOC_ID -1, WRITE_BUFFER_SIZE 80" *) output [5:0]CH0_LPDDR4_1_ca_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH0_LPDDR4_1 CA_B" *) output [5:0]CH0_LPDDR4_1_ca_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH0_LPDDR4_1 CK_C_A" *) output [0:0]CH0_LPDDR4_1_ck_c_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH0_LPDDR4_1 CK_C_B" *) output [0:0]CH0_LPDDR4_1_ck_c_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH0_LPDDR4_1 CK_T_A" *) output [0:0]CH0_LPDDR4_1_ck_t_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH0_LPDDR4_1 CK_T_B" *) output [0:0]CH0_LPDDR4_1_ck_t_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH0_LPDDR4_1 CKE_A" *) output [0:0]CH0_LPDDR4_1_cke_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH0_LPDDR4_1 CKE_B" *) output [0:0]CH0_LPDDR4_1_cke_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH0_LPDDR4_1 CS_A" *) output [0:0]CH0_LPDDR4_1_cs_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH0_LPDDR4_1 CS_B" *) output [0:0]CH0_LPDDR4_1_cs_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH0_LPDDR4_1 DMI_A" *) inout [1:0]CH0_LPDDR4_1_dmi_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH0_LPDDR4_1 DMI_B" *) inout [1:0]CH0_LPDDR4_1_dmi_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH0_LPDDR4_1 DQ_A" *) inout [15:0]CH0_LPDDR4_1_dq_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH0_LPDDR4_1 DQ_B" *) inout [15:0]CH0_LPDDR4_1_dq_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH0_LPDDR4_1 DQS_C_A" *) inout [1:0]CH0_LPDDR4_1_dqs_c_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH0_LPDDR4_1 DQS_C_B" *) inout [1:0]CH0_LPDDR4_1_dqs_c_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH0_LPDDR4_1 DQS_T_A" *) inout [1:0]CH0_LPDDR4_1_dqs_t_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH0_LPDDR4_1 DQS_T_B" *) inout [1:0]CH0_LPDDR4_1_dqs_t_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH0_LPDDR4_1 RESET_N" *) output [0:0]CH0_LPDDR4_1_reset_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH1_LPDDR4_0 CA_A" *) (* X_INTERFACE_MODE = "Master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CH1_LPDDR4_0, CAN_DEBUG false, MY_CATEGORY pl, NOC_ID -1, WRITE_BUFFER_SIZE 80" *) output [5:0]CH1_LPDDR4_0_ca_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH1_LPDDR4_0 CA_B" *) output [5:0]CH1_LPDDR4_0_ca_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH1_LPDDR4_0 CK_C_A" *) output [0:0]CH1_LPDDR4_0_ck_c_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH1_LPDDR4_0 CK_C_B" *) output [0:0]CH1_LPDDR4_0_ck_c_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH1_LPDDR4_0 CK_T_A" *) output [0:0]CH1_LPDDR4_0_ck_t_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH1_LPDDR4_0 CK_T_B" *) output [0:0]CH1_LPDDR4_0_ck_t_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH1_LPDDR4_0 CKE_A" *) output [0:0]CH1_LPDDR4_0_cke_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH1_LPDDR4_0 CKE_B" *) output [0:0]CH1_LPDDR4_0_cke_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH1_LPDDR4_0 CS_A" *) output [0:0]CH1_LPDDR4_0_cs_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH1_LPDDR4_0 CS_B" *) output [0:0]CH1_LPDDR4_0_cs_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH1_LPDDR4_0 DMI_A" *) inout [1:0]CH1_LPDDR4_0_dmi_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH1_LPDDR4_0 DMI_B" *) inout [1:0]CH1_LPDDR4_0_dmi_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH1_LPDDR4_0 DQ_A" *) inout [15:0]CH1_LPDDR4_0_dq_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH1_LPDDR4_0 DQ_B" *) inout [15:0]CH1_LPDDR4_0_dq_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH1_LPDDR4_0 DQS_C_A" *) inout [1:0]CH1_LPDDR4_0_dqs_c_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH1_LPDDR4_0 DQS_C_B" *) inout [1:0]CH1_LPDDR4_0_dqs_c_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH1_LPDDR4_0 DQS_T_A" *) inout [1:0]CH1_LPDDR4_0_dqs_t_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH1_LPDDR4_0 DQS_T_B" *) inout [1:0]CH1_LPDDR4_0_dqs_t_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH1_LPDDR4_0 RESET_N" *) output [0:0]CH1_LPDDR4_0_reset_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH1_LPDDR4_1 CA_A" *) (* X_INTERFACE_MODE = "Master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME CH1_LPDDR4_1, CAN_DEBUG false, MY_CATEGORY pl, NOC_ID -1, WRITE_BUFFER_SIZE 80" *) output [5:0]CH1_LPDDR4_1_ca_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH1_LPDDR4_1 CA_B" *) output [5:0]CH1_LPDDR4_1_ca_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH1_LPDDR4_1 CK_C_A" *) output [0:0]CH1_LPDDR4_1_ck_c_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH1_LPDDR4_1 CK_C_B" *) output [0:0]CH1_LPDDR4_1_ck_c_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH1_LPDDR4_1 CK_T_A" *) output [0:0]CH1_LPDDR4_1_ck_t_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH1_LPDDR4_1 CK_T_B" *) output [0:0]CH1_LPDDR4_1_ck_t_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH1_LPDDR4_1 CKE_A" *) output [0:0]CH1_LPDDR4_1_cke_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH1_LPDDR4_1 CKE_B" *) output [0:0]CH1_LPDDR4_1_cke_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH1_LPDDR4_1 CS_A" *) output [0:0]CH1_LPDDR4_1_cs_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH1_LPDDR4_1 CS_B" *) output [0:0]CH1_LPDDR4_1_cs_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH1_LPDDR4_1 DMI_A" *) inout [1:0]CH1_LPDDR4_1_dmi_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH1_LPDDR4_1 DMI_B" *) inout [1:0]CH1_LPDDR4_1_dmi_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH1_LPDDR4_1 DQ_A" *) inout [15:0]CH1_LPDDR4_1_dq_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH1_LPDDR4_1 DQ_B" *) inout [15:0]CH1_LPDDR4_1_dq_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH1_LPDDR4_1 DQS_C_A" *) inout [1:0]CH1_LPDDR4_1_dqs_c_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH1_LPDDR4_1 DQS_C_B" *) inout [1:0]CH1_LPDDR4_1_dqs_c_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH1_LPDDR4_1 DQS_T_A" *) inout [1:0]CH1_LPDDR4_1_dqs_t_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH1_LPDDR4_1 DQS_T_B" *) inout [1:0]CH1_LPDDR4_1_dqs_t_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 CH1_LPDDR4_1 RESET_N" *) output [0:0]CH1_LPDDR4_1_reset_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:inimm:1.0 S00_INI INTERNOC" *) (* X_INTERFACE_MODE = "Slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S00_INI, ADDR_WIDTH 64, COMPUTED_STRATEGY load, CONNECTIONS MC_0 {read_bw {1720} write_bw {1720} read_avg_burst {4} write_avg_burst {4}}, INI_STRATEGY auto, MY_CATEGORY pl, R_LATENCY 300, R_MAX_BURST_LENGTH 256, R_RATE_LIMITER 10, R_TRAFFIC_CLASS BEST_EFFORT, WRITE_BUFFER_SIZE 80, W_MAX_BURST_LENGTH 256, W_RATE_LIMITER 10, W_TRAFFIC_CLASS BEST_EFFORT" *) input [0:0]S00_INI_internoc;
  (* X_INTERFACE_INFO = "xilinx.com:interface:diff_clock:1.0 sys_clk0 CLK_N" *) (* X_INTERFACE_MODE = "Slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME sys_clk0, CAN_DEBUG false, FREQ_HZ 200000000" *) input [0:0]sys_clk0_clk_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:diff_clock:1.0 sys_clk0 CLK_P" *) input [0:0]sys_clk0_clk_p;
  (* X_INTERFACE_INFO = "xilinx.com:interface:diff_clock:1.0 sys_clk1 CLK_N" *) (* X_INTERFACE_MODE = "Slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME sys_clk1, CAN_DEBUG false, FREQ_HZ 200200000" *) input [0:0]sys_clk1_clk_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:diff_clock:1.0 sys_clk1 CLK_P" *) input [0:0]sys_clk1_clk_p;

  wire [5:0]CH0_LPDDR4_0_ca_a;
  wire [5:0]CH0_LPDDR4_0_ca_b;
  wire [0:0]CH0_LPDDR4_0_ck_c_a;
  wire [0:0]CH0_LPDDR4_0_ck_c_b;
  wire [0:0]CH0_LPDDR4_0_ck_t_a;
  wire [0:0]CH0_LPDDR4_0_ck_t_b;
  wire [0:0]CH0_LPDDR4_0_cke_a;
  wire [0:0]CH0_LPDDR4_0_cke_b;
  wire [0:0]CH0_LPDDR4_0_cs_a;
  wire [0:0]CH0_LPDDR4_0_cs_b;
  wire [1:0]CH0_LPDDR4_0_dmi_a;
  wire [1:0]CH0_LPDDR4_0_dmi_b;
  wire [15:0]CH0_LPDDR4_0_dq_a;
  wire [15:0]CH0_LPDDR4_0_dq_b;
  wire [1:0]CH0_LPDDR4_0_dqs_c_a;
  wire [1:0]CH0_LPDDR4_0_dqs_c_b;
  wire [1:0]CH0_LPDDR4_0_dqs_t_a;
  wire [1:0]CH0_LPDDR4_0_dqs_t_b;
  wire [0:0]CH0_LPDDR4_0_reset_n;
  wire [5:0]CH0_LPDDR4_1_ca_a;
  wire [5:0]CH0_LPDDR4_1_ca_b;
  wire [0:0]CH0_LPDDR4_1_ck_c_a;
  wire [0:0]CH0_LPDDR4_1_ck_c_b;
  wire [0:0]CH0_LPDDR4_1_ck_t_a;
  wire [0:0]CH0_LPDDR4_1_ck_t_b;
  wire [0:0]CH0_LPDDR4_1_cke_a;
  wire [0:0]CH0_LPDDR4_1_cke_b;
  wire [0:0]CH0_LPDDR4_1_cs_a;
  wire [0:0]CH0_LPDDR4_1_cs_b;
  wire [1:0]CH0_LPDDR4_1_dmi_a;
  wire [1:0]CH0_LPDDR4_1_dmi_b;
  wire [15:0]CH0_LPDDR4_1_dq_a;
  wire [15:0]CH0_LPDDR4_1_dq_b;
  wire [1:0]CH0_LPDDR4_1_dqs_c_a;
  wire [1:0]CH0_LPDDR4_1_dqs_c_b;
  wire [1:0]CH0_LPDDR4_1_dqs_t_a;
  wire [1:0]CH0_LPDDR4_1_dqs_t_b;
  wire [0:0]CH0_LPDDR4_1_reset_n;
  wire [5:0]CH1_LPDDR4_0_ca_a;
  wire [5:0]CH1_LPDDR4_0_ca_b;
  wire [0:0]CH1_LPDDR4_0_ck_c_a;
  wire [0:0]CH1_LPDDR4_0_ck_c_b;
  wire [0:0]CH1_LPDDR4_0_ck_t_a;
  wire [0:0]CH1_LPDDR4_0_ck_t_b;
  wire [0:0]CH1_LPDDR4_0_cke_a;
  wire [0:0]CH1_LPDDR4_0_cke_b;
  wire [0:0]CH1_LPDDR4_0_cs_a;
  wire [0:0]CH1_LPDDR4_0_cs_b;
  wire [1:0]CH1_LPDDR4_0_dmi_a;
  wire [1:0]CH1_LPDDR4_0_dmi_b;
  wire [15:0]CH1_LPDDR4_0_dq_a;
  wire [15:0]CH1_LPDDR4_0_dq_b;
  wire [1:0]CH1_LPDDR4_0_dqs_c_a;
  wire [1:0]CH1_LPDDR4_0_dqs_c_b;
  wire [1:0]CH1_LPDDR4_0_dqs_t_a;
  wire [1:0]CH1_LPDDR4_0_dqs_t_b;
  wire [0:0]CH1_LPDDR4_0_reset_n;
  wire [5:0]CH1_LPDDR4_1_ca_a;
  wire [5:0]CH1_LPDDR4_1_ca_b;
  wire [0:0]CH1_LPDDR4_1_ck_c_a;
  wire [0:0]CH1_LPDDR4_1_ck_c_b;
  wire [0:0]CH1_LPDDR4_1_ck_t_a;
  wire [0:0]CH1_LPDDR4_1_ck_t_b;
  wire [0:0]CH1_LPDDR4_1_cke_a;
  wire [0:0]CH1_LPDDR4_1_cke_b;
  wire [0:0]CH1_LPDDR4_1_cs_a;
  wire [0:0]CH1_LPDDR4_1_cs_b;
  wire [1:0]CH1_LPDDR4_1_dmi_a;
  wire [1:0]CH1_LPDDR4_1_dmi_b;
  wire [15:0]CH1_LPDDR4_1_dq_a;
  wire [15:0]CH1_LPDDR4_1_dq_b;
  wire [1:0]CH1_LPDDR4_1_dqs_c_a;
  wire [1:0]CH1_LPDDR4_1_dqs_c_b;
  wire [1:0]CH1_LPDDR4_1_dqs_t_a;
  wire [1:0]CH1_LPDDR4_1_dqs_t_b;
  wire [0:0]CH1_LPDDR4_1_reset_n;
  wire [0:0]sys_clk0_clk_n;
  wire [0:0]sys_clk0_clk_p;
  wire [0:0]sys_clk1_clk_n;
  wire [0:0]sys_clk1_clk_p;

  (* DONT_TOUCH *) 
  bd_6ccd_MC0_ddrc_0 MC0_ddrc
       (.ch0_lpddr4_ca_a(CH0_LPDDR4_0_ca_a),
        .ch0_lpddr4_ca_b(CH0_LPDDR4_0_ca_b),
        .ch0_lpddr4_ck_c_a(CH0_LPDDR4_0_ck_c_a),
        .ch0_lpddr4_ck_c_b(CH0_LPDDR4_0_ck_c_b),
        .ch0_lpddr4_ck_t_a(CH0_LPDDR4_0_ck_t_a),
        .ch0_lpddr4_ck_t_b(CH0_LPDDR4_0_ck_t_b),
        .ch0_lpddr4_cke_a(CH0_LPDDR4_0_cke_a),
        .ch0_lpddr4_cke_b(CH0_LPDDR4_0_cke_b),
        .ch0_lpddr4_cs_a(CH0_LPDDR4_0_cs_a),
        .ch0_lpddr4_cs_b(CH0_LPDDR4_0_cs_b),
        .ch0_lpddr4_dmi_a(CH0_LPDDR4_0_dmi_a),
        .ch0_lpddr4_dmi_b(CH0_LPDDR4_0_dmi_b),
        .ch0_lpddr4_dq_a(CH0_LPDDR4_0_dq_a),
        .ch0_lpddr4_dq_b(CH0_LPDDR4_0_dq_b),
        .ch0_lpddr4_dqs_c_a(CH0_LPDDR4_0_dqs_c_a),
        .ch0_lpddr4_dqs_c_b(CH0_LPDDR4_0_dqs_c_b),
        .ch0_lpddr4_dqs_t_a(CH0_LPDDR4_0_dqs_t_a),
        .ch0_lpddr4_dqs_t_b(CH0_LPDDR4_0_dqs_t_b),
        .ch0_lpddr4_reset_n(CH0_LPDDR4_0_reset_n),
        .ch1_lpddr4_ca_a(CH1_LPDDR4_0_ca_a),
        .ch1_lpddr4_ca_b(CH1_LPDDR4_0_ca_b),
        .ch1_lpddr4_ck_c_a(CH1_LPDDR4_0_ck_c_a),
        .ch1_lpddr4_ck_c_b(CH1_LPDDR4_0_ck_c_b),
        .ch1_lpddr4_ck_t_a(CH1_LPDDR4_0_ck_t_a),
        .ch1_lpddr4_ck_t_b(CH1_LPDDR4_0_ck_t_b),
        .ch1_lpddr4_cke_a(CH1_LPDDR4_0_cke_a),
        .ch1_lpddr4_cke_b(CH1_LPDDR4_0_cke_b),
        .ch1_lpddr4_cs_a(CH1_LPDDR4_0_cs_a),
        .ch1_lpddr4_cs_b(CH1_LPDDR4_0_cs_b),
        .ch1_lpddr4_dmi_a(CH1_LPDDR4_0_dmi_a),
        .ch1_lpddr4_dmi_b(CH1_LPDDR4_0_dmi_b),
        .ch1_lpddr4_dq_a(CH1_LPDDR4_0_dq_a),
        .ch1_lpddr4_dq_b(CH1_LPDDR4_0_dq_b),
        .ch1_lpddr4_dqs_c_a(CH1_LPDDR4_0_dqs_c_a),
        .ch1_lpddr4_dqs_c_b(CH1_LPDDR4_0_dqs_c_b),
        .ch1_lpddr4_dqs_t_a(CH1_LPDDR4_0_dqs_t_a),
        .ch1_lpddr4_dqs_t_b(CH1_LPDDR4_0_dqs_t_b),
        .ch1_lpddr4_reset_n(CH1_LPDDR4_0_reset_n),
        .from_noc_0(1'b0),
        .from_noc_1(1'b0),
        .from_noc_2(1'b0),
        .from_noc_3(1'b0),
        .sys_clk_n(sys_clk0_clk_n),
        .sys_clk_p(sys_clk0_clk_p));
  (* DONT_TOUCH *) 
  bd_6ccd_MC1_ddrc_0 MC1_ddrc
       (.ch0_lpddr4_ca_a(CH0_LPDDR4_1_ca_a),
        .ch0_lpddr4_ca_b(CH0_LPDDR4_1_ca_b),
        .ch0_lpddr4_ck_c_a(CH0_LPDDR4_1_ck_c_a),
        .ch0_lpddr4_ck_c_b(CH0_LPDDR4_1_ck_c_b),
        .ch0_lpddr4_ck_t_a(CH0_LPDDR4_1_ck_t_a),
        .ch0_lpddr4_ck_t_b(CH0_LPDDR4_1_ck_t_b),
        .ch0_lpddr4_cke_a(CH0_LPDDR4_1_cke_a),
        .ch0_lpddr4_cke_b(CH0_LPDDR4_1_cke_b),
        .ch0_lpddr4_cs_a(CH0_LPDDR4_1_cs_a),
        .ch0_lpddr4_cs_b(CH0_LPDDR4_1_cs_b),
        .ch0_lpddr4_dmi_a(CH0_LPDDR4_1_dmi_a),
        .ch0_lpddr4_dmi_b(CH0_LPDDR4_1_dmi_b),
        .ch0_lpddr4_dq_a(CH0_LPDDR4_1_dq_a),
        .ch0_lpddr4_dq_b(CH0_LPDDR4_1_dq_b),
        .ch0_lpddr4_dqs_c_a(CH0_LPDDR4_1_dqs_c_a),
        .ch0_lpddr4_dqs_c_b(CH0_LPDDR4_1_dqs_c_b),
        .ch0_lpddr4_dqs_t_a(CH0_LPDDR4_1_dqs_t_a),
        .ch0_lpddr4_dqs_t_b(CH0_LPDDR4_1_dqs_t_b),
        .ch0_lpddr4_reset_n(CH0_LPDDR4_1_reset_n),
        .ch1_lpddr4_ca_a(CH1_LPDDR4_1_ca_a),
        .ch1_lpddr4_ca_b(CH1_LPDDR4_1_ca_b),
        .ch1_lpddr4_ck_c_a(CH1_LPDDR4_1_ck_c_a),
        .ch1_lpddr4_ck_c_b(CH1_LPDDR4_1_ck_c_b),
        .ch1_lpddr4_ck_t_a(CH1_LPDDR4_1_ck_t_a),
        .ch1_lpddr4_ck_t_b(CH1_LPDDR4_1_ck_t_b),
        .ch1_lpddr4_cke_a(CH1_LPDDR4_1_cke_a),
        .ch1_lpddr4_cke_b(CH1_LPDDR4_1_cke_b),
        .ch1_lpddr4_cs_a(CH1_LPDDR4_1_cs_a),
        .ch1_lpddr4_cs_b(CH1_LPDDR4_1_cs_b),
        .ch1_lpddr4_dmi_a(CH1_LPDDR4_1_dmi_a),
        .ch1_lpddr4_dmi_b(CH1_LPDDR4_1_dmi_b),
        .ch1_lpddr4_dq_a(CH1_LPDDR4_1_dq_a),
        .ch1_lpddr4_dq_b(CH1_LPDDR4_1_dq_b),
        .ch1_lpddr4_dqs_c_a(CH1_LPDDR4_1_dqs_c_a),
        .ch1_lpddr4_dqs_c_b(CH1_LPDDR4_1_dqs_c_b),
        .ch1_lpddr4_dqs_t_a(CH1_LPDDR4_1_dqs_t_a),
        .ch1_lpddr4_dqs_t_b(CH1_LPDDR4_1_dqs_t_b),
        .ch1_lpddr4_reset_n(CH1_LPDDR4_1_reset_n),
        .from_noc_0(1'b0),
        .from_noc_1(1'b0),
        .from_noc_2(1'b0),
        .from_noc_3(1'b0),
        .sys_clk_n(sys_clk1_clk_n),
        .sys_clk_p(sys_clk1_clk_p));
endmodule
