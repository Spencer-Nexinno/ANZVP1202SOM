// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// -------------------------------------------------------------------------------
// This file contains confidential and proprietary information
// of AMD and is protected under U.S. and international copyright
// and other intellectual property laws.
//
// DISCLAIMER
// This disclaimer is not a license and does not grant any
// rights to the materials distributed herewith. Except as
// otherwise provided in a valid license issued to you by
// AMD, and to the maximum extent permitted by applicable
// law: (1) THESE MATERIALS ARE MADE AVAILABLE "AS IS" AND
// WITH ALL FAULTS, AND AMD HEREBY DISCLAIMS ALL WARRANTIES
// AND CONDITIONS, EXPRESS, IMPLIED, OR STATUTORY, INCLUDING
// BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY, NON-
// INFRINGEMENT, OR FITNESS FOR ANY PARTICULAR PURPOSE; and
// (2) AMD shall not be liable (whether in contract or tort,
// including negligence, or under any other theory of
// liability) for any loss or damage of any kind or nature
// related to, arising under or in connection with these
// materials, including for any direct, or any indirect,
// special, incidental, or consequential loss or damage
// (including loss of data, profits, goodwill, or any type of
// loss or damage suffered as a result of any action brought
// by a third party) even if such damage or loss was
// reasonably foreseeable or AMD had been advised of the
// possibility of the same.
//
// CRITICAL APPLICATIONS
// AMD products are not designed or intended to be fail-
// safe, or for use in any application requiring fail-safe
// performance, such as life-support or safety devices or
// systems, Class III medical devices, nuclear facilities,
// applications related to the deployment of airbags, or any
// other applications that could lead to death, personal
// injury, or severe property or environmental damage
// (individually and collectively, "Critical
// Applications"). Customer assumes the sole risk and
// liability of any use of AMD products in Critical
// Applications, subject only to applicable laws and
// regulations governing limitations on product liability.
//
// THIS COPYRIGHT NOTICE AND DISCLAIMER MUST BE RETAINED AS
// PART OF THIS FILE AT ALL TIMES.
//
// DO NOT MODIFY THIS FILE.

// MODULE VLNV: amd.com:blockdesign:bd_system:1.0

`timescale 1ps / 1ps

`include "vivado_interfaces.svh"

module bd_system_sv (
  (* X_INTERFACE_IGNORE = "true" *)
  input wire [0:0] LPDDR4_CLK1_clk_p,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire [0:0] LPDDR4_CLK1_clk_n,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [15:0] TRIP2_CH0_LPDDR4_dq_a,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [15:0] TRIP2_CH0_LPDDR4_dq_b,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [1:0] TRIP2_CH0_LPDDR4_dqs_t_a,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [1:0] TRIP2_CH0_LPDDR4_dqs_t_b,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [1:0] TRIP2_CH0_LPDDR4_dqs_c_a,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [1:0] TRIP2_CH0_LPDDR4_dqs_c_b,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [5:0] TRIP2_CH0_LPDDR4_ca_a,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [5:0] TRIP2_CH0_LPDDR4_ca_b,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:0] TRIP2_CH0_LPDDR4_cs_a,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:0] TRIP2_CH0_LPDDR4_cs_b,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:0] TRIP2_CH0_LPDDR4_ck_t_a,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:0] TRIP2_CH0_LPDDR4_ck_t_b,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:0] TRIP2_CH0_LPDDR4_ck_c_a,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:0] TRIP2_CH0_LPDDR4_ck_c_b,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:0] TRIP2_CH0_LPDDR4_cke_a,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:0] TRIP2_CH0_LPDDR4_cke_b,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [1:0] TRIP2_CH0_LPDDR4_dmi_a,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [1:0] TRIP2_CH0_LPDDR4_dmi_b,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:0] TRIP2_CH0_LPDDR4_reset_n,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire [0:0] LPDDR4_CLK2_clk_p,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire [0:0] LPDDR4_CLK2_clk_n,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [15:0] TRIP2_CH1_LPDDR4_dq_a,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [15:0] TRIP2_CH1_LPDDR4_dq_b,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [1:0] TRIP2_CH1_LPDDR4_dqs_t_a,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [1:0] TRIP2_CH1_LPDDR4_dqs_t_b,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [1:0] TRIP2_CH1_LPDDR4_dqs_c_a,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [1:0] TRIP2_CH1_LPDDR4_dqs_c_b,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [5:0] TRIP2_CH1_LPDDR4_ca_a,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [5:0] TRIP2_CH1_LPDDR4_ca_b,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:0] TRIP2_CH1_LPDDR4_cs_a,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:0] TRIP2_CH1_LPDDR4_cs_b,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:0] TRIP2_CH1_LPDDR4_ck_t_a,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:0] TRIP2_CH1_LPDDR4_ck_t_b,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:0] TRIP2_CH1_LPDDR4_ck_c_a,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:0] TRIP2_CH1_LPDDR4_ck_c_b,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:0] TRIP2_CH1_LPDDR4_cke_a,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:0] TRIP2_CH1_LPDDR4_cke_b,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [1:0] TRIP2_CH1_LPDDR4_dmi_a,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [1:0] TRIP2_CH1_LPDDR4_dmi_b,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:0] TRIP2_CH1_LPDDR4_reset_n,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [15:0] TRIP1_CH0_LPDDR4_dq_a,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [15:0] TRIP1_CH0_LPDDR4_dq_b,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [1:0] TRIP1_CH0_LPDDR4_dqs_t_a,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [1:0] TRIP1_CH0_LPDDR4_dqs_t_b,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [1:0] TRIP1_CH0_LPDDR4_dqs_c_a,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [1:0] TRIP1_CH0_LPDDR4_dqs_c_b,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [5:0] TRIP1_CH0_LPDDR4_ca_a,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [5:0] TRIP1_CH0_LPDDR4_ca_b,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:0] TRIP1_CH0_LPDDR4_cs_a,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:0] TRIP1_CH0_LPDDR4_cs_b,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:0] TRIP1_CH0_LPDDR4_ck_t_a,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:0] TRIP1_CH0_LPDDR4_ck_t_b,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:0] TRIP1_CH0_LPDDR4_ck_c_a,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:0] TRIP1_CH0_LPDDR4_ck_c_b,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:0] TRIP1_CH0_LPDDR4_cke_a,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:0] TRIP1_CH0_LPDDR4_cke_b,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [1:0] TRIP1_CH0_LPDDR4_dmi_a,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [1:0] TRIP1_CH0_LPDDR4_dmi_b,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:0] TRIP1_CH0_LPDDR4_reset_n,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [15:0] TRIP1_CH1_LPDDR4_dq_a,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [15:0] TRIP1_CH1_LPDDR4_dq_b,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [1:0] TRIP1_CH1_LPDDR4_dqs_t_a,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [1:0] TRIP1_CH1_LPDDR4_dqs_t_b,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [1:0] TRIP1_CH1_LPDDR4_dqs_c_a,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [1:0] TRIP1_CH1_LPDDR4_dqs_c_b,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [5:0] TRIP1_CH1_LPDDR4_ca_a,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [5:0] TRIP1_CH1_LPDDR4_ca_b,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:0] TRIP1_CH1_LPDDR4_cs_a,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:0] TRIP1_CH1_LPDDR4_cs_b,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:0] TRIP1_CH1_LPDDR4_ck_t_a,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:0] TRIP1_CH1_LPDDR4_ck_t_b,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:0] TRIP1_CH1_LPDDR4_ck_c_a,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:0] TRIP1_CH1_LPDDR4_ck_c_b,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:0] TRIP1_CH1_LPDDR4_cke_a,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:0] TRIP1_CH1_LPDDR4_cke_b,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [1:0] TRIP1_CH1_LPDDR4_dmi_a,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [1:0] TRIP1_CH1_LPDDR4_dmi_b,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:0] TRIP1_CH1_LPDDR4_reset_n,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [15:0] TRIP3_CH0_LPDDR4_dq_a,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [15:0] TRIP3_CH0_LPDDR4_dq_b,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [1:0] TRIP3_CH0_LPDDR4_dqs_t_a,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [1:0] TRIP3_CH0_LPDDR4_dqs_t_b,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [1:0] TRIP3_CH0_LPDDR4_dqs_c_a,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [1:0] TRIP3_CH0_LPDDR4_dqs_c_b,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [5:0] TRIP3_CH0_LPDDR4_ca_a,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [5:0] TRIP3_CH0_LPDDR4_ca_b,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:0] TRIP3_CH0_LPDDR4_cs_a,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:0] TRIP3_CH0_LPDDR4_cs_b,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:0] TRIP3_CH0_LPDDR4_ck_t_a,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:0] TRIP3_CH0_LPDDR4_ck_t_b,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:0] TRIP3_CH0_LPDDR4_ck_c_a,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:0] TRIP3_CH0_LPDDR4_ck_c_b,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:0] TRIP3_CH0_LPDDR4_cke_a,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:0] TRIP3_CH0_LPDDR4_cke_b,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [1:0] TRIP3_CH0_LPDDR4_dmi_a,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [1:0] TRIP3_CH0_LPDDR4_dmi_b,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:0] TRIP3_CH0_LPDDR4_reset_n,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [15:0] TRIP3_CH1_LPDDR4_dq_a,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [15:0] TRIP3_CH1_LPDDR4_dq_b,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [1:0] TRIP3_CH1_LPDDR4_dqs_t_a,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [1:0] TRIP3_CH1_LPDDR4_dqs_t_b,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [1:0] TRIP3_CH1_LPDDR4_dqs_c_a,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [1:0] TRIP3_CH1_LPDDR4_dqs_c_b,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [5:0] TRIP3_CH1_LPDDR4_ca_a,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [5:0] TRIP3_CH1_LPDDR4_ca_b,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:0] TRIP3_CH1_LPDDR4_cs_a,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:0] TRIP3_CH1_LPDDR4_cs_b,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:0] TRIP3_CH1_LPDDR4_ck_t_a,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:0] TRIP3_CH1_LPDDR4_ck_t_b,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:0] TRIP3_CH1_LPDDR4_ck_c_a,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:0] TRIP3_CH1_LPDDR4_ck_c_b,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:0] TRIP3_CH1_LPDDR4_cke_a,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:0] TRIP3_CH1_LPDDR4_cke_b,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [1:0] TRIP3_CH1_LPDDR4_dmi_a,
  (* X_INTERFACE_IGNORE = "true" *)
  inout wire [1:0] TRIP3_CH1_LPDDR4_dmi_b,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [0:0] TRIP3_CH1_LPDDR4_reset_n,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire [0:0] LPDDR4_CLK3_clk_p,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire [0:0] LPDDR4_CLK3_clk_n,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire [3:0] bank106_GT_Serial_grx_n,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire [3:0] bank106_GT_Serial_grx_p,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [3:0] bank106_GT_Serial_gtx_n,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [3:0] bank106_GT_Serial_gtx_p,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire [3:0] PL_GPIO_tri_i,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [3:0] PL_GPIO_tri_o,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [3:0] PL_GPIO_tri_t,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire PL_UART_rxd,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire PL_UART_txd,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire [0:0] Bank106_GT_REFCLK_clk_n,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire [0:0] Bank106_GT_REFCLK_clk_p,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire [3:0] bank200_GT_Serial_grx_n,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire [3:0] bank200_GT_Serial_grx_p,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [3:0] bank200_GT_Serial_gtx_n,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [3:0] bank200_GT_Serial_gtx_p,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire [0:0] Bank200_GT_REFCLK_clk_n,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire [0:0] Bank200_GT_REFCLK_clk_p,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire [3:0] bank206_GT_Serial_grx_n,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire [3:0] bank206_GT_Serial_grx_p,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [3:0] bank206_GT_Serial_gtx_n,
  (* X_INTERFACE_IGNORE = "true" *)
  output wire [3:0] bank206_GT_Serial_gtx_p,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire [0:0] Bank206_GT_REFCLK_clk_n,
  (* X_INTERFACE_IGNORE = "true" *)
  input wire [0:0] Bank206_GT_REFCLK_clk_p
);

  bd_system inst (
    .LPDDR4_CLK1_clk_p(LPDDR4_CLK1_clk_p),
    .LPDDR4_CLK1_clk_n(LPDDR4_CLK1_clk_n),
    .TRIP2_CH0_LPDDR4_dq_a(TRIP2_CH0_LPDDR4_dq_a),
    .TRIP2_CH0_LPDDR4_dq_b(TRIP2_CH0_LPDDR4_dq_b),
    .TRIP2_CH0_LPDDR4_dqs_t_a(TRIP2_CH0_LPDDR4_dqs_t_a),
    .TRIP2_CH0_LPDDR4_dqs_t_b(TRIP2_CH0_LPDDR4_dqs_t_b),
    .TRIP2_CH0_LPDDR4_dqs_c_a(TRIP2_CH0_LPDDR4_dqs_c_a),
    .TRIP2_CH0_LPDDR4_dqs_c_b(TRIP2_CH0_LPDDR4_dqs_c_b),
    .TRIP2_CH0_LPDDR4_ca_a(TRIP2_CH0_LPDDR4_ca_a),
    .TRIP2_CH0_LPDDR4_ca_b(TRIP2_CH0_LPDDR4_ca_b),
    .TRIP2_CH0_LPDDR4_cs_a(TRIP2_CH0_LPDDR4_cs_a),
    .TRIP2_CH0_LPDDR4_cs_b(TRIP2_CH0_LPDDR4_cs_b),
    .TRIP2_CH0_LPDDR4_ck_t_a(TRIP2_CH0_LPDDR4_ck_t_a),
    .TRIP2_CH0_LPDDR4_ck_t_b(TRIP2_CH0_LPDDR4_ck_t_b),
    .TRIP2_CH0_LPDDR4_ck_c_a(TRIP2_CH0_LPDDR4_ck_c_a),
    .TRIP2_CH0_LPDDR4_ck_c_b(TRIP2_CH0_LPDDR4_ck_c_b),
    .TRIP2_CH0_LPDDR4_cke_a(TRIP2_CH0_LPDDR4_cke_a),
    .TRIP2_CH0_LPDDR4_cke_b(TRIP2_CH0_LPDDR4_cke_b),
    .TRIP2_CH0_LPDDR4_dmi_a(TRIP2_CH0_LPDDR4_dmi_a),
    .TRIP2_CH0_LPDDR4_dmi_b(TRIP2_CH0_LPDDR4_dmi_b),
    .TRIP2_CH0_LPDDR4_reset_n(TRIP2_CH0_LPDDR4_reset_n),
    .LPDDR4_CLK2_clk_p(LPDDR4_CLK2_clk_p),
    .LPDDR4_CLK2_clk_n(LPDDR4_CLK2_clk_n),
    .TRIP2_CH1_LPDDR4_dq_a(TRIP2_CH1_LPDDR4_dq_a),
    .TRIP2_CH1_LPDDR4_dq_b(TRIP2_CH1_LPDDR4_dq_b),
    .TRIP2_CH1_LPDDR4_dqs_t_a(TRIP2_CH1_LPDDR4_dqs_t_a),
    .TRIP2_CH1_LPDDR4_dqs_t_b(TRIP2_CH1_LPDDR4_dqs_t_b),
    .TRIP2_CH1_LPDDR4_dqs_c_a(TRIP2_CH1_LPDDR4_dqs_c_a),
    .TRIP2_CH1_LPDDR4_dqs_c_b(TRIP2_CH1_LPDDR4_dqs_c_b),
    .TRIP2_CH1_LPDDR4_ca_a(TRIP2_CH1_LPDDR4_ca_a),
    .TRIP2_CH1_LPDDR4_ca_b(TRIP2_CH1_LPDDR4_ca_b),
    .TRIP2_CH1_LPDDR4_cs_a(TRIP2_CH1_LPDDR4_cs_a),
    .TRIP2_CH1_LPDDR4_cs_b(TRIP2_CH1_LPDDR4_cs_b),
    .TRIP2_CH1_LPDDR4_ck_t_a(TRIP2_CH1_LPDDR4_ck_t_a),
    .TRIP2_CH1_LPDDR4_ck_t_b(TRIP2_CH1_LPDDR4_ck_t_b),
    .TRIP2_CH1_LPDDR4_ck_c_a(TRIP2_CH1_LPDDR4_ck_c_a),
    .TRIP2_CH1_LPDDR4_ck_c_b(TRIP2_CH1_LPDDR4_ck_c_b),
    .TRIP2_CH1_LPDDR4_cke_a(TRIP2_CH1_LPDDR4_cke_a),
    .TRIP2_CH1_LPDDR4_cke_b(TRIP2_CH1_LPDDR4_cke_b),
    .TRIP2_CH1_LPDDR4_dmi_a(TRIP2_CH1_LPDDR4_dmi_a),
    .TRIP2_CH1_LPDDR4_dmi_b(TRIP2_CH1_LPDDR4_dmi_b),
    .TRIP2_CH1_LPDDR4_reset_n(TRIP2_CH1_LPDDR4_reset_n),
    .TRIP1_CH0_LPDDR4_dq_a(TRIP1_CH0_LPDDR4_dq_a),
    .TRIP1_CH0_LPDDR4_dq_b(TRIP1_CH0_LPDDR4_dq_b),
    .TRIP1_CH0_LPDDR4_dqs_t_a(TRIP1_CH0_LPDDR4_dqs_t_a),
    .TRIP1_CH0_LPDDR4_dqs_t_b(TRIP1_CH0_LPDDR4_dqs_t_b),
    .TRIP1_CH0_LPDDR4_dqs_c_a(TRIP1_CH0_LPDDR4_dqs_c_a),
    .TRIP1_CH0_LPDDR4_dqs_c_b(TRIP1_CH0_LPDDR4_dqs_c_b),
    .TRIP1_CH0_LPDDR4_ca_a(TRIP1_CH0_LPDDR4_ca_a),
    .TRIP1_CH0_LPDDR4_ca_b(TRIP1_CH0_LPDDR4_ca_b),
    .TRIP1_CH0_LPDDR4_cs_a(TRIP1_CH0_LPDDR4_cs_a),
    .TRIP1_CH0_LPDDR4_cs_b(TRIP1_CH0_LPDDR4_cs_b),
    .TRIP1_CH0_LPDDR4_ck_t_a(TRIP1_CH0_LPDDR4_ck_t_a),
    .TRIP1_CH0_LPDDR4_ck_t_b(TRIP1_CH0_LPDDR4_ck_t_b),
    .TRIP1_CH0_LPDDR4_ck_c_a(TRIP1_CH0_LPDDR4_ck_c_a),
    .TRIP1_CH0_LPDDR4_ck_c_b(TRIP1_CH0_LPDDR4_ck_c_b),
    .TRIP1_CH0_LPDDR4_cke_a(TRIP1_CH0_LPDDR4_cke_a),
    .TRIP1_CH0_LPDDR4_cke_b(TRIP1_CH0_LPDDR4_cke_b),
    .TRIP1_CH0_LPDDR4_dmi_a(TRIP1_CH0_LPDDR4_dmi_a),
    .TRIP1_CH0_LPDDR4_dmi_b(TRIP1_CH0_LPDDR4_dmi_b),
    .TRIP1_CH0_LPDDR4_reset_n(TRIP1_CH0_LPDDR4_reset_n),
    .TRIP1_CH1_LPDDR4_dq_a(TRIP1_CH1_LPDDR4_dq_a),
    .TRIP1_CH1_LPDDR4_dq_b(TRIP1_CH1_LPDDR4_dq_b),
    .TRIP1_CH1_LPDDR4_dqs_t_a(TRIP1_CH1_LPDDR4_dqs_t_a),
    .TRIP1_CH1_LPDDR4_dqs_t_b(TRIP1_CH1_LPDDR4_dqs_t_b),
    .TRIP1_CH1_LPDDR4_dqs_c_a(TRIP1_CH1_LPDDR4_dqs_c_a),
    .TRIP1_CH1_LPDDR4_dqs_c_b(TRIP1_CH1_LPDDR4_dqs_c_b),
    .TRIP1_CH1_LPDDR4_ca_a(TRIP1_CH1_LPDDR4_ca_a),
    .TRIP1_CH1_LPDDR4_ca_b(TRIP1_CH1_LPDDR4_ca_b),
    .TRIP1_CH1_LPDDR4_cs_a(TRIP1_CH1_LPDDR4_cs_a),
    .TRIP1_CH1_LPDDR4_cs_b(TRIP1_CH1_LPDDR4_cs_b),
    .TRIP1_CH1_LPDDR4_ck_t_a(TRIP1_CH1_LPDDR4_ck_t_a),
    .TRIP1_CH1_LPDDR4_ck_t_b(TRIP1_CH1_LPDDR4_ck_t_b),
    .TRIP1_CH1_LPDDR4_ck_c_a(TRIP1_CH1_LPDDR4_ck_c_a),
    .TRIP1_CH1_LPDDR4_ck_c_b(TRIP1_CH1_LPDDR4_ck_c_b),
    .TRIP1_CH1_LPDDR4_cke_a(TRIP1_CH1_LPDDR4_cke_a),
    .TRIP1_CH1_LPDDR4_cke_b(TRIP1_CH1_LPDDR4_cke_b),
    .TRIP1_CH1_LPDDR4_dmi_a(TRIP1_CH1_LPDDR4_dmi_a),
    .TRIP1_CH1_LPDDR4_dmi_b(TRIP1_CH1_LPDDR4_dmi_b),
    .TRIP1_CH1_LPDDR4_reset_n(TRIP1_CH1_LPDDR4_reset_n),
    .TRIP3_CH0_LPDDR4_dq_a(TRIP3_CH0_LPDDR4_dq_a),
    .TRIP3_CH0_LPDDR4_dq_b(TRIP3_CH0_LPDDR4_dq_b),
    .TRIP3_CH0_LPDDR4_dqs_t_a(TRIP3_CH0_LPDDR4_dqs_t_a),
    .TRIP3_CH0_LPDDR4_dqs_t_b(TRIP3_CH0_LPDDR4_dqs_t_b),
    .TRIP3_CH0_LPDDR4_dqs_c_a(TRIP3_CH0_LPDDR4_dqs_c_a),
    .TRIP3_CH0_LPDDR4_dqs_c_b(TRIP3_CH0_LPDDR4_dqs_c_b),
    .TRIP3_CH0_LPDDR4_ca_a(TRIP3_CH0_LPDDR4_ca_a),
    .TRIP3_CH0_LPDDR4_ca_b(TRIP3_CH0_LPDDR4_ca_b),
    .TRIP3_CH0_LPDDR4_cs_a(TRIP3_CH0_LPDDR4_cs_a),
    .TRIP3_CH0_LPDDR4_cs_b(TRIP3_CH0_LPDDR4_cs_b),
    .TRIP3_CH0_LPDDR4_ck_t_a(TRIP3_CH0_LPDDR4_ck_t_a),
    .TRIP3_CH0_LPDDR4_ck_t_b(TRIP3_CH0_LPDDR4_ck_t_b),
    .TRIP3_CH0_LPDDR4_ck_c_a(TRIP3_CH0_LPDDR4_ck_c_a),
    .TRIP3_CH0_LPDDR4_ck_c_b(TRIP3_CH0_LPDDR4_ck_c_b),
    .TRIP3_CH0_LPDDR4_cke_a(TRIP3_CH0_LPDDR4_cke_a),
    .TRIP3_CH0_LPDDR4_cke_b(TRIP3_CH0_LPDDR4_cke_b),
    .TRIP3_CH0_LPDDR4_dmi_a(TRIP3_CH0_LPDDR4_dmi_a),
    .TRIP3_CH0_LPDDR4_dmi_b(TRIP3_CH0_LPDDR4_dmi_b),
    .TRIP3_CH0_LPDDR4_reset_n(TRIP3_CH0_LPDDR4_reset_n),
    .TRIP3_CH1_LPDDR4_dq_a(TRIP3_CH1_LPDDR4_dq_a),
    .TRIP3_CH1_LPDDR4_dq_b(TRIP3_CH1_LPDDR4_dq_b),
    .TRIP3_CH1_LPDDR4_dqs_t_a(TRIP3_CH1_LPDDR4_dqs_t_a),
    .TRIP3_CH1_LPDDR4_dqs_t_b(TRIP3_CH1_LPDDR4_dqs_t_b),
    .TRIP3_CH1_LPDDR4_dqs_c_a(TRIP3_CH1_LPDDR4_dqs_c_a),
    .TRIP3_CH1_LPDDR4_dqs_c_b(TRIP3_CH1_LPDDR4_dqs_c_b),
    .TRIP3_CH1_LPDDR4_ca_a(TRIP3_CH1_LPDDR4_ca_a),
    .TRIP3_CH1_LPDDR4_ca_b(TRIP3_CH1_LPDDR4_ca_b),
    .TRIP3_CH1_LPDDR4_cs_a(TRIP3_CH1_LPDDR4_cs_a),
    .TRIP3_CH1_LPDDR4_cs_b(TRIP3_CH1_LPDDR4_cs_b),
    .TRIP3_CH1_LPDDR4_ck_t_a(TRIP3_CH1_LPDDR4_ck_t_a),
    .TRIP3_CH1_LPDDR4_ck_t_b(TRIP3_CH1_LPDDR4_ck_t_b),
    .TRIP3_CH1_LPDDR4_ck_c_a(TRIP3_CH1_LPDDR4_ck_c_a),
    .TRIP3_CH1_LPDDR4_ck_c_b(TRIP3_CH1_LPDDR4_ck_c_b),
    .TRIP3_CH1_LPDDR4_cke_a(TRIP3_CH1_LPDDR4_cke_a),
    .TRIP3_CH1_LPDDR4_cke_b(TRIP3_CH1_LPDDR4_cke_b),
    .TRIP3_CH1_LPDDR4_dmi_a(TRIP3_CH1_LPDDR4_dmi_a),
    .TRIP3_CH1_LPDDR4_dmi_b(TRIP3_CH1_LPDDR4_dmi_b),
    .TRIP3_CH1_LPDDR4_reset_n(TRIP3_CH1_LPDDR4_reset_n),
    .LPDDR4_CLK3_clk_p(LPDDR4_CLK3_clk_p),
    .LPDDR4_CLK3_clk_n(LPDDR4_CLK3_clk_n),
    .bank106_GT_Serial_grx_n(bank106_GT_Serial_grx_n),
    .bank106_GT_Serial_grx_p(bank106_GT_Serial_grx_p),
    .bank106_GT_Serial_gtx_n(bank106_GT_Serial_gtx_n),
    .bank106_GT_Serial_gtx_p(bank106_GT_Serial_gtx_p),
    .PL_GPIO_tri_i(PL_GPIO_tri_i),
    .PL_GPIO_tri_o(PL_GPIO_tri_o),
    .PL_GPIO_tri_t(PL_GPIO_tri_t),
    .PL_UART_rxd(PL_UART_rxd),
    .PL_UART_txd(PL_UART_txd),
    .Bank106_GT_REFCLK_clk_n(Bank106_GT_REFCLK_clk_n),
    .Bank106_GT_REFCLK_clk_p(Bank106_GT_REFCLK_clk_p),
    .bank200_GT_Serial_grx_n(bank200_GT_Serial_grx_n),
    .bank200_GT_Serial_grx_p(bank200_GT_Serial_grx_p),
    .bank200_GT_Serial_gtx_n(bank200_GT_Serial_gtx_n),
    .bank200_GT_Serial_gtx_p(bank200_GT_Serial_gtx_p),
    .Bank200_GT_REFCLK_clk_n(Bank200_GT_REFCLK_clk_n),
    .Bank200_GT_REFCLK_clk_p(Bank200_GT_REFCLK_clk_p),
    .bank206_GT_Serial_grx_n(bank206_GT_Serial_grx_n),
    .bank206_GT_Serial_grx_p(bank206_GT_Serial_grx_p),
    .bank206_GT_Serial_gtx_n(bank206_GT_Serial_gtx_n),
    .bank206_GT_Serial_gtx_p(bank206_GT_Serial_gtx_p),
    .Bank206_GT_REFCLK_clk_n(Bank206_GT_REFCLK_clk_n),
    .Bank206_GT_REFCLK_clk_p(Bank206_GT_REFCLK_clk_p)
  );

endmodule
