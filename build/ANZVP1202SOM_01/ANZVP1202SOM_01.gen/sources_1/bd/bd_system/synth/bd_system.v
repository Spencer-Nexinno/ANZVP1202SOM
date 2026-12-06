//Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
//Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
//--------------------------------------------------------------------------------
//Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
//Date        : Sun Dec  6 17:37:26 2026
//Host        : eelab02-cto running 64-bit Ubuntu 26.04.1 LTS
//Command     : generate_target bd_system.bd
//Design      : bd_system
//Purpose     : IP block netlist
//--------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module Serdes1_imp_1CPGOFP
   (AXI_LITE_araddr,
    AXI_LITE_arready,
    AXI_LITE_arvalid,
    AXI_LITE_awaddr,
    AXI_LITE_awready,
    AXI_LITE_awvalid,
    AXI_LITE_bready,
    AXI_LITE_bresp,
    AXI_LITE_bvalid,
    AXI_LITE_rdata,
    AXI_LITE_rready,
    AXI_LITE_rresp,
    AXI_LITE_rvalid,
    AXI_LITE_wdata,
    AXI_LITE_wready,
    AXI_LITE_wvalid,
    Bank_GTY_REFCLK_clk_n,
    Bank_GTY_REFCLK_clk_p,
    bank_GTY_Serial_grx_n,
    bank_GTY_Serial_grx_p,
    bank_GTY_Serial_gtx_n,
    bank_GTY_Serial_gtx_p,
    s_axi_lite_clk);
  input [17:0]AXI_LITE_araddr;
  output AXI_LITE_arready;
  input AXI_LITE_arvalid;
  input [17:0]AXI_LITE_awaddr;
  output AXI_LITE_awready;
  input AXI_LITE_awvalid;
  input AXI_LITE_bready;
  output [1:0]AXI_LITE_bresp;
  output AXI_LITE_bvalid;
  output [31:0]AXI_LITE_rdata;
  input AXI_LITE_rready;
  output [1:0]AXI_LITE_rresp;
  output AXI_LITE_rvalid;
  input [31:0]AXI_LITE_wdata;
  output AXI_LITE_wready;
  input AXI_LITE_wvalid;
  input [0:0]Bank_GTY_REFCLK_clk_n;
  input [0:0]Bank_GTY_REFCLK_clk_p;
  input [3:0]bank_GTY_Serial_grx_n;
  input [3:0]bank_GTY_Serial_grx_p;
  output [3:0]bank_GTY_Serial_gtx_n;
  output [3:0]bank_GTY_Serial_gtx_p;
  input s_axi_lite_clk;

  wire [17:0]AXI_LITE_araddr;
  wire AXI_LITE_arready;
  wire AXI_LITE_arvalid;
  wire [17:0]AXI_LITE_awaddr;
  wire AXI_LITE_awready;
  wire AXI_LITE_awvalid;
  wire AXI_LITE_bready;
  wire [1:0]AXI_LITE_bresp;
  wire AXI_LITE_bvalid;
  wire [31:0]AXI_LITE_rdata;
  wire AXI_LITE_rready;
  wire [1:0]AXI_LITE_rresp;
  wire AXI_LITE_rvalid;
  wire [31:0]AXI_LITE_wdata;
  wire AXI_LITE_wready;
  wire AXI_LITE_wvalid;
  wire [0:0]Bank_GTY_REFCLK_clk_n;
  wire [0:0]Bank_GTY_REFCLK_clk_p;
  wire [3:0]bank_GTY_Serial_grx_n;
  wire [3:0]bank_GTY_Serial_grx_p;
  wire [3:0]bank_GTY_Serial_gtx_n;
  wire [3:0]bank_GTY_Serial_gtx_p;
  wire bufg_gt_0_usrclk;
  wire bufg_gt_0_usrclk1;
  wire gt_quad_base_0_ch0_rxoutclk;
  wire gt_quad_base_0_ch0_txoutclk;
  wire s_axi_lite_clk;
  wire [0:0]util_ds_buf_0_IBUF_OUT;

  bd_system_bank106_rx_bufg_gt_0 bank106_rx_bufg_gt
       (.gt_bufgtce(1'b1),
        .gt_bufgtcemask(1'b0),
        .gt_bufgtclr(1'b0),
        .gt_bufgtclrmask(1'b0),
        .gt_bufgtdiv({1'b0,1'b0,1'b0}),
        .outclk(gt_quad_base_0_ch0_rxoutclk),
        .usrclk(bufg_gt_0_usrclk1));
  bd_system_bank106_tx_bufg_gt_0 bank106_tx_bufg_gt
       (.gt_bufgtce(1'b1),
        .gt_bufgtcemask(1'b0),
        .gt_bufgtclr(1'b0),
        .gt_bufgtclrmask(1'b0),
        .gt_bufgtdiv({1'b0,1'b0,1'b0}),
        .outclk(gt_quad_base_0_ch0_txoutclk),
        .usrclk(bufg_gt_0_usrclk));
  bd_system_gt_quad_base_0_0 gt_quad_base_0
       (.GT_REFCLK0(util_ds_buf_0_IBUF_OUT),
        .bgbypassb(1'b0),
        .bgmonitorenb(1'b0),
        .bgpdb(1'b0),
        .bgrcalovrd({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .bgrcalovrdenb(1'b0),
        .ch0_cdrbmcdrreq(1'b0),
        .ch0_cdrfreqos(1'b0),
        .ch0_cdrincpctrl(1'b0),
        .ch0_cdrstepdir(1'b0),
        .ch0_cdrstepsq(1'b0),
        .ch0_cdrstepsx(1'b0),
        .ch0_clkrsvd0(1'b0),
        .ch0_clkrsvd1(1'b0),
        .ch0_dfehold(1'b0),
        .ch0_dfeovrd(1'b0),
        .ch0_dmonfiforeset(1'b0),
        .ch0_dmonitorclk(1'b0),
        .ch0_eyescanreset(1'b0),
        .ch0_eyescantrigger(1'b0),
        .ch0_gtrsvd({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch0_gtrxreset(1'b0),
        .ch0_gttxreset(1'b0),
        .ch0_hsdppcsreset(1'b0),
        .ch0_iloreset(1'b0),
        .ch0_iloresetmask(1'b1),
        .ch0_loopback({1'b0,1'b0,1'b0}),
        .ch0_pcierstb(1'b1),
        .ch0_pcsrsvdin({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b0,1'b1,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch0_phyesmadaptsave(1'b0),
        .ch0_rxcdrhold(1'b0),
        .ch0_rxcdrovrden(1'b0),
        .ch0_rxcdrreset(1'b0),
        .ch0_rxchbondi({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch0_rxdapicodeovrden(1'b0),
        .ch0_rxdapicodereset(1'b0),
        .ch0_rxdapireset(1'b0),
        .ch0_rxdapiresetmask({1'b0,1'b0}),
        .ch0_rxdlyalignreq(1'b0),
        .ch0_rxeqtraining(1'b0),
        .ch0_rxgearboxslip(1'b0),
        .ch0_rxlatclk(1'b0),
        .ch0_rxlpmen(1'b0),
        .ch0_rxmldchaindone(1'b0),
        .ch0_rxmldchainreq(1'b0),
        .ch0_rxmlfinealignreq(1'b0),
        .ch0_rxmstdatapathreset(1'b0),
        .ch0_rxmstreset(1'b0),
        .ch0_rxoobreset(1'b0),
        .ch0_rxoutclk(gt_quad_base_0_ch0_rxoutclk),
        .ch0_rxpcsresetmask({1'b1,1'b1,1'b1,1'b1,1'b1}),
        .ch0_rxpd({1'b0,1'b0}),
        .ch0_rxphalignreq(1'b0),
        .ch0_rxphalignresetmask({1'b1,1'b1}),
        .ch0_rxphdlypd(1'b0),
        .ch0_rxphdlyreset(1'b0),
        .ch0_rxphsetinitreq(1'b0),
        .ch0_rxphshift180(1'b0),
        .ch0_rxpmaresetmask({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .ch0_rxpolarity(1'b0),
        .ch0_rxprbscntreset(1'b0),
        .ch0_rxprbssel({1'b0,1'b0,1'b0,1'b0}),
        .ch0_rxprogdivreset(1'b0),
        .ch0_rxqpien(1'b0),
        .ch0_rxrate({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch0_rxresetmode({1'b0,1'b0}),
        .ch0_rxslide(1'b0),
        .ch0_rxsyncallin(1'b0),
        .ch0_rxtermination(1'b0),
        .ch0_rxuserrdy(1'b0),
        .ch0_rxusrclk(bufg_gt_0_usrclk1),
        .ch0_txcominit(1'b0),
        .ch0_txcomsas(1'b0),
        .ch0_txcomwake(1'b0),
        .ch0_txctrl0({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch0_txctrl1({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch0_txctrl2({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch0_txdapicodeovrden(1'b0),
        .ch0_txdapicodereset(1'b0),
        .ch0_txdapireset(1'b0),
        .ch0_txdapiresetmask({1'b0,1'b0}),
        .ch0_txdata({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch0_txdeemph({1'b0,1'b0}),
        .ch0_txdetectrx(1'b0),
        .ch0_txdiffctrl({1'b1,1'b1,1'b0,1'b0,1'b1}),
        .ch0_txdlyalignreq(1'b0),
        .ch0_txelecidle(1'b0),
        .ch0_txheader({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch0_txinhibit(1'b0),
        .ch0_txlatclk(1'b0),
        .ch0_txmaincursor({1'b1,1'b0,1'b0,1'b1,1'b1,1'b0,1'b1}),
        .ch0_txmargin({1'b0,1'b0,1'b0}),
        .ch0_txmldchaindone(1'b0),
        .ch0_txmldchainreq(1'b0),
        .ch0_txmstdatapathreset(1'b0),
        .ch0_txmstreset(1'b0),
        .ch0_txoneszeros(1'b0),
        .ch0_txoutclk(gt_quad_base_0_ch0_txoutclk),
        .ch0_txpausedelayalign(1'b0),
        .ch0_txpcsresetmask(1'b1),
        .ch0_txpd({1'b0,1'b0}),
        .ch0_txphalignreq(1'b0),
        .ch0_txphalignresetmask({1'b1,1'b1}),
        .ch0_txphdlypd(1'b0),
        .ch0_txphdlyreset(1'b0),
        .ch0_txphdlytstclk(1'b0),
        .ch0_txphsetinitreq(1'b0),
        .ch0_txphshift180(1'b0),
        .ch0_txpicodeovrden(1'b0),
        .ch0_txpicodereset(1'b0),
        .ch0_txpippmen(1'b0),
        .ch0_txpippmstepsize({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch0_txpisopd(1'b0),
        .ch0_txpmaresetmask({1'b1,1'b1,1'b1}),
        .ch0_txpolarity(1'b0),
        .ch0_txpostcursor({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch0_txprbsforceerr(1'b0),
        .ch0_txprbssel({1'b0,1'b0,1'b0,1'b0}),
        .ch0_txprecursor({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch0_txprogdivreset(1'b0),
        .ch0_txqpibiasen(1'b0),
        .ch0_txqpiweakpu(1'b0),
        .ch0_txrate({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch0_txresetmode({1'b0,1'b0}),
        .ch0_txsequence({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch0_txswing(1'b0),
        .ch0_txsyncallin(1'b0),
        .ch0_txuserrdy(1'b0),
        .ch0_txusrclk(bufg_gt_0_usrclk),
        .ch1_cdrbmcdrreq(1'b0),
        .ch1_cdrfreqos(1'b0),
        .ch1_cdrincpctrl(1'b0),
        .ch1_cdrstepdir(1'b0),
        .ch1_cdrstepsq(1'b0),
        .ch1_cdrstepsx(1'b0),
        .ch1_clkrsvd0(1'b0),
        .ch1_clkrsvd1(1'b0),
        .ch1_dfehold(1'b0),
        .ch1_dfeovrd(1'b0),
        .ch1_dmonfiforeset(1'b0),
        .ch1_dmonitorclk(1'b0),
        .ch1_eyescanreset(1'b0),
        .ch1_eyescantrigger(1'b0),
        .ch1_gtrsvd({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch1_gtrxreset(1'b0),
        .ch1_gttxreset(1'b0),
        .ch1_hsdppcsreset(1'b0),
        .ch1_iloreset(1'b0),
        .ch1_iloresetmask(1'b1),
        .ch1_loopback({1'b0,1'b0,1'b0}),
        .ch1_pcierstb(1'b1),
        .ch1_pcsrsvdin({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b0,1'b1,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch1_phyesmadaptsave(1'b0),
        .ch1_rxcdrhold(1'b0),
        .ch1_rxcdrovrden(1'b0),
        .ch1_rxcdrreset(1'b0),
        .ch1_rxchbondi({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch1_rxdapicodeovrden(1'b0),
        .ch1_rxdapicodereset(1'b0),
        .ch1_rxdapireset(1'b0),
        .ch1_rxdapiresetmask({1'b0,1'b0}),
        .ch1_rxdlyalignreq(1'b0),
        .ch1_rxeqtraining(1'b0),
        .ch1_rxgearboxslip(1'b0),
        .ch1_rxlatclk(1'b0),
        .ch1_rxlpmen(1'b0),
        .ch1_rxmldchaindone(1'b0),
        .ch1_rxmldchainreq(1'b0),
        .ch1_rxmlfinealignreq(1'b0),
        .ch1_rxmstdatapathreset(1'b0),
        .ch1_rxmstreset(1'b0),
        .ch1_rxoobreset(1'b0),
        .ch1_rxpcsresetmask({1'b1,1'b1,1'b1,1'b1,1'b1}),
        .ch1_rxpd({1'b0,1'b0}),
        .ch1_rxphalignreq(1'b0),
        .ch1_rxphalignresetmask({1'b1,1'b1}),
        .ch1_rxphdlypd(1'b0),
        .ch1_rxphdlyreset(1'b0),
        .ch1_rxphsetinitreq(1'b0),
        .ch1_rxphshift180(1'b0),
        .ch1_rxpmaresetmask({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .ch1_rxpolarity(1'b0),
        .ch1_rxprbscntreset(1'b0),
        .ch1_rxprbssel({1'b0,1'b0,1'b0,1'b0}),
        .ch1_rxprogdivreset(1'b0),
        .ch1_rxqpien(1'b0),
        .ch1_rxrate({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch1_rxresetmode({1'b0,1'b0}),
        .ch1_rxslide(1'b0),
        .ch1_rxsyncallin(1'b0),
        .ch1_rxtermination(1'b0),
        .ch1_rxuserrdy(1'b0),
        .ch1_rxusrclk(bufg_gt_0_usrclk1),
        .ch1_txcominit(1'b0),
        .ch1_txcomsas(1'b0),
        .ch1_txcomwake(1'b0),
        .ch1_txctrl0({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch1_txctrl1({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch1_txctrl2({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch1_txdapicodeovrden(1'b0),
        .ch1_txdapicodereset(1'b0),
        .ch1_txdapireset(1'b0),
        .ch1_txdapiresetmask({1'b0,1'b0}),
        .ch1_txdata({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch1_txdeemph({1'b0,1'b0}),
        .ch1_txdetectrx(1'b0),
        .ch1_txdiffctrl({1'b1,1'b1,1'b0,1'b0,1'b1}),
        .ch1_txdlyalignreq(1'b0),
        .ch1_txelecidle(1'b0),
        .ch1_txheader({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch1_txinhibit(1'b0),
        .ch1_txlatclk(1'b0),
        .ch1_txmaincursor({1'b1,1'b0,1'b0,1'b1,1'b1,1'b0,1'b1}),
        .ch1_txmargin({1'b0,1'b0,1'b0}),
        .ch1_txmldchaindone(1'b0),
        .ch1_txmldchainreq(1'b0),
        .ch1_txmstdatapathreset(1'b0),
        .ch1_txmstreset(1'b0),
        .ch1_txoneszeros(1'b0),
        .ch1_txpausedelayalign(1'b0),
        .ch1_txpcsresetmask(1'b1),
        .ch1_txpd({1'b0,1'b0}),
        .ch1_txphalignreq(1'b0),
        .ch1_txphalignresetmask({1'b1,1'b1}),
        .ch1_txphdlypd(1'b0),
        .ch1_txphdlyreset(1'b0),
        .ch1_txphdlytstclk(1'b0),
        .ch1_txphsetinitreq(1'b0),
        .ch1_txphshift180(1'b0),
        .ch1_txpicodeovrden(1'b0),
        .ch1_txpicodereset(1'b0),
        .ch1_txpippmen(1'b0),
        .ch1_txpippmstepsize({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch1_txpisopd(1'b0),
        .ch1_txpmaresetmask({1'b1,1'b1,1'b1}),
        .ch1_txpolarity(1'b0),
        .ch1_txpostcursor({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch1_txprbsforceerr(1'b0),
        .ch1_txprbssel({1'b0,1'b0,1'b0,1'b0}),
        .ch1_txprecursor({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch1_txprogdivreset(1'b0),
        .ch1_txqpibiasen(1'b0),
        .ch1_txqpiweakpu(1'b0),
        .ch1_txrate({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch1_txresetmode({1'b0,1'b0}),
        .ch1_txsequence({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch1_txswing(1'b0),
        .ch1_txsyncallin(1'b0),
        .ch1_txuserrdy(1'b0),
        .ch1_txusrclk(bufg_gt_0_usrclk),
        .ch2_cdrbmcdrreq(1'b0),
        .ch2_cdrfreqos(1'b0),
        .ch2_cdrincpctrl(1'b0),
        .ch2_cdrstepdir(1'b0),
        .ch2_cdrstepsq(1'b0),
        .ch2_cdrstepsx(1'b0),
        .ch2_clkrsvd0(1'b0),
        .ch2_clkrsvd1(1'b0),
        .ch2_dfehold(1'b0),
        .ch2_dfeovrd(1'b0),
        .ch2_dmonfiforeset(1'b0),
        .ch2_dmonitorclk(1'b0),
        .ch2_eyescanreset(1'b0),
        .ch2_eyescantrigger(1'b0),
        .ch2_gtrsvd({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch2_gtrxreset(1'b0),
        .ch2_gttxreset(1'b0),
        .ch2_hsdppcsreset(1'b0),
        .ch2_iloreset(1'b0),
        .ch2_iloresetmask(1'b1),
        .ch2_loopback({1'b0,1'b0,1'b0}),
        .ch2_pcierstb(1'b1),
        .ch2_pcsrsvdin({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b0,1'b1,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch2_phyesmadaptsave(1'b0),
        .ch2_rxcdrhold(1'b0),
        .ch2_rxcdrovrden(1'b0),
        .ch2_rxcdrreset(1'b0),
        .ch2_rxchbondi({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch2_rxdapicodeovrden(1'b0),
        .ch2_rxdapicodereset(1'b0),
        .ch2_rxdapireset(1'b0),
        .ch2_rxdapiresetmask({1'b0,1'b0}),
        .ch2_rxdlyalignreq(1'b0),
        .ch2_rxeqtraining(1'b0),
        .ch2_rxgearboxslip(1'b0),
        .ch2_rxlatclk(1'b0),
        .ch2_rxlpmen(1'b0),
        .ch2_rxmldchaindone(1'b0),
        .ch2_rxmldchainreq(1'b0),
        .ch2_rxmlfinealignreq(1'b0),
        .ch2_rxmstdatapathreset(1'b0),
        .ch2_rxmstreset(1'b0),
        .ch2_rxoobreset(1'b0),
        .ch2_rxpcsresetmask({1'b1,1'b1,1'b1,1'b1,1'b1}),
        .ch2_rxpd({1'b0,1'b0}),
        .ch2_rxphalignreq(1'b0),
        .ch2_rxphalignresetmask({1'b1,1'b1}),
        .ch2_rxphdlypd(1'b0),
        .ch2_rxphdlyreset(1'b0),
        .ch2_rxphsetinitreq(1'b0),
        .ch2_rxphshift180(1'b0),
        .ch2_rxpmaresetmask({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .ch2_rxpolarity(1'b0),
        .ch2_rxprbscntreset(1'b0),
        .ch2_rxprbssel({1'b0,1'b0,1'b0,1'b0}),
        .ch2_rxprogdivreset(1'b0),
        .ch2_rxqpien(1'b0),
        .ch2_rxrate({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch2_rxresetmode({1'b0,1'b0}),
        .ch2_rxslide(1'b0),
        .ch2_rxsyncallin(1'b0),
        .ch2_rxtermination(1'b0),
        .ch2_rxuserrdy(1'b0),
        .ch2_rxusrclk(bufg_gt_0_usrclk1),
        .ch2_txcominit(1'b0),
        .ch2_txcomsas(1'b0),
        .ch2_txcomwake(1'b0),
        .ch2_txctrl0({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch2_txctrl1({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch2_txctrl2({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch2_txdapicodeovrden(1'b0),
        .ch2_txdapicodereset(1'b0),
        .ch2_txdapireset(1'b0),
        .ch2_txdapiresetmask({1'b0,1'b0}),
        .ch2_txdata({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch2_txdeemph({1'b0,1'b0}),
        .ch2_txdetectrx(1'b0),
        .ch2_txdiffctrl({1'b1,1'b1,1'b0,1'b0,1'b1}),
        .ch2_txdlyalignreq(1'b0),
        .ch2_txelecidle(1'b0),
        .ch2_txheader({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch2_txinhibit(1'b0),
        .ch2_txlatclk(1'b0),
        .ch2_txmaincursor({1'b1,1'b0,1'b0,1'b1,1'b1,1'b0,1'b1}),
        .ch2_txmargin({1'b0,1'b0,1'b0}),
        .ch2_txmldchaindone(1'b0),
        .ch2_txmldchainreq(1'b0),
        .ch2_txmstdatapathreset(1'b0),
        .ch2_txmstreset(1'b0),
        .ch2_txoneszeros(1'b0),
        .ch2_txpausedelayalign(1'b0),
        .ch2_txpcsresetmask(1'b1),
        .ch2_txpd({1'b0,1'b0}),
        .ch2_txphalignreq(1'b0),
        .ch2_txphalignresetmask({1'b1,1'b1}),
        .ch2_txphdlypd(1'b0),
        .ch2_txphdlyreset(1'b0),
        .ch2_txphdlytstclk(1'b0),
        .ch2_txphsetinitreq(1'b0),
        .ch2_txphshift180(1'b0),
        .ch2_txpicodeovrden(1'b0),
        .ch2_txpicodereset(1'b0),
        .ch2_txpippmen(1'b0),
        .ch2_txpippmstepsize({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch2_txpisopd(1'b0),
        .ch2_txpmaresetmask({1'b1,1'b1,1'b1}),
        .ch2_txpolarity(1'b0),
        .ch2_txpostcursor({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch2_txprbsforceerr(1'b0),
        .ch2_txprbssel({1'b0,1'b0,1'b0,1'b0}),
        .ch2_txprecursor({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch2_txprogdivreset(1'b0),
        .ch2_txqpibiasen(1'b0),
        .ch2_txqpiweakpu(1'b0),
        .ch2_txrate({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch2_txresetmode({1'b0,1'b0}),
        .ch2_txsequence({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch2_txswing(1'b0),
        .ch2_txsyncallin(1'b0),
        .ch2_txuserrdy(1'b0),
        .ch2_txusrclk(bufg_gt_0_usrclk),
        .ch3_cdrbmcdrreq(1'b0),
        .ch3_cdrfreqos(1'b0),
        .ch3_cdrincpctrl(1'b0),
        .ch3_cdrstepdir(1'b0),
        .ch3_cdrstepsq(1'b0),
        .ch3_cdrstepsx(1'b0),
        .ch3_clkrsvd0(1'b0),
        .ch3_clkrsvd1(1'b0),
        .ch3_dfehold(1'b0),
        .ch3_dfeovrd(1'b0),
        .ch3_dmonfiforeset(1'b0),
        .ch3_dmonitorclk(1'b0),
        .ch3_eyescanreset(1'b0),
        .ch3_eyescantrigger(1'b0),
        .ch3_gtrsvd({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch3_gtrxreset(1'b0),
        .ch3_gttxreset(1'b0),
        .ch3_hsdppcsreset(1'b0),
        .ch3_iloreset(1'b0),
        .ch3_iloresetmask(1'b1),
        .ch3_loopback({1'b0,1'b0,1'b0}),
        .ch3_pcierstb(1'b1),
        .ch3_pcsrsvdin({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b0,1'b1,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch3_phyesmadaptsave(1'b0),
        .ch3_rxcdrhold(1'b0),
        .ch3_rxcdrovrden(1'b0),
        .ch3_rxcdrreset(1'b0),
        .ch3_rxchbondi({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch3_rxdapicodeovrden(1'b0),
        .ch3_rxdapicodereset(1'b0),
        .ch3_rxdapireset(1'b0),
        .ch3_rxdapiresetmask({1'b0,1'b0}),
        .ch3_rxdlyalignreq(1'b0),
        .ch3_rxeqtraining(1'b0),
        .ch3_rxgearboxslip(1'b0),
        .ch3_rxlatclk(1'b0),
        .ch3_rxlpmen(1'b0),
        .ch3_rxmldchaindone(1'b0),
        .ch3_rxmldchainreq(1'b0),
        .ch3_rxmlfinealignreq(1'b0),
        .ch3_rxmstdatapathreset(1'b0),
        .ch3_rxmstreset(1'b0),
        .ch3_rxoobreset(1'b0),
        .ch3_rxpcsresetmask({1'b1,1'b1,1'b1,1'b1,1'b1}),
        .ch3_rxpd({1'b0,1'b0}),
        .ch3_rxphalignreq(1'b0),
        .ch3_rxphalignresetmask({1'b1,1'b1}),
        .ch3_rxphdlypd(1'b0),
        .ch3_rxphdlyreset(1'b0),
        .ch3_rxphsetinitreq(1'b0),
        .ch3_rxphshift180(1'b0),
        .ch3_rxpmaresetmask({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .ch3_rxpolarity(1'b0),
        .ch3_rxprbscntreset(1'b0),
        .ch3_rxprbssel({1'b0,1'b0,1'b0,1'b0}),
        .ch3_rxprogdivreset(1'b0),
        .ch3_rxqpien(1'b0),
        .ch3_rxrate({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch3_rxresetmode({1'b0,1'b0}),
        .ch3_rxslide(1'b0),
        .ch3_rxsyncallin(1'b0),
        .ch3_rxtermination(1'b0),
        .ch3_rxuserrdy(1'b0),
        .ch3_rxusrclk(bufg_gt_0_usrclk1),
        .ch3_txcominit(1'b0),
        .ch3_txcomsas(1'b0),
        .ch3_txcomwake(1'b0),
        .ch3_txctrl0({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch3_txctrl1({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch3_txctrl2({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch3_txdapicodeovrden(1'b0),
        .ch3_txdapicodereset(1'b0),
        .ch3_txdapireset(1'b0),
        .ch3_txdapiresetmask({1'b0,1'b0}),
        .ch3_txdata({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch3_txdeemph({1'b0,1'b0}),
        .ch3_txdetectrx(1'b0),
        .ch3_txdiffctrl({1'b1,1'b1,1'b0,1'b0,1'b1}),
        .ch3_txdlyalignreq(1'b0),
        .ch3_txelecidle(1'b0),
        .ch3_txheader({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch3_txinhibit(1'b0),
        .ch3_txlatclk(1'b0),
        .ch3_txmaincursor({1'b1,1'b0,1'b0,1'b1,1'b1,1'b0,1'b1}),
        .ch3_txmargin({1'b0,1'b0,1'b0}),
        .ch3_txmldchaindone(1'b0),
        .ch3_txmldchainreq(1'b0),
        .ch3_txmstdatapathreset(1'b0),
        .ch3_txmstreset(1'b0),
        .ch3_txoneszeros(1'b0),
        .ch3_txpausedelayalign(1'b0),
        .ch3_txpcsresetmask(1'b1),
        .ch3_txpd({1'b0,1'b0}),
        .ch3_txphalignreq(1'b0),
        .ch3_txphalignresetmask({1'b1,1'b1}),
        .ch3_txphdlypd(1'b0),
        .ch3_txphdlyreset(1'b0),
        .ch3_txphdlytstclk(1'b0),
        .ch3_txphsetinitreq(1'b0),
        .ch3_txphshift180(1'b0),
        .ch3_txpicodeovrden(1'b0),
        .ch3_txpicodereset(1'b0),
        .ch3_txpippmen(1'b0),
        .ch3_txpippmstepsize({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch3_txpisopd(1'b0),
        .ch3_txpmaresetmask({1'b1,1'b1,1'b1}),
        .ch3_txpolarity(1'b0),
        .ch3_txpostcursor({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch3_txprbsforceerr(1'b0),
        .ch3_txprbssel({1'b0,1'b0,1'b0,1'b0}),
        .ch3_txprecursor({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch3_txprogdivreset(1'b0),
        .ch3_txqpibiasen(1'b0),
        .ch3_txqpiweakpu(1'b0),
        .ch3_txrate({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch3_txresetmode({1'b0,1'b0}),
        .ch3_txsequence({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch3_txswing(1'b0),
        .ch3_txsyncallin(1'b0),
        .ch3_txuserrdy(1'b0),
        .ch3_txusrclk(bufg_gt_0_usrclk),
        .coestatusdebug(1'b0),
        .ctrlrsvdin({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .debugtraceclk(1'b0),
        .debugtraceready(1'b0),
        .gpi({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .hsclk0_lcpllfbdiv({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .hsclk0_lcpllpd(1'b0),
        .hsclk0_lcpllrefclksel({1'b0,1'b0,1'b1}),
        .hsclk0_lcpllreset(1'b0),
        .hsclk0_lcpllresetbypassmode(1'b0),
        .hsclk0_lcpllresetmask({1'b1,1'b1}),
        .hsclk0_lcpllsdmdata({1'b0,1'b1,1'b0,1'b0,1'b0,1'b1,1'b1,1'b1,1'b0,1'b1,1'b1,1'b1,1'b0,1'b0,1'b1,1'b0,1'b1,1'b1,1'b1,1'b1,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1}),
        .hsclk0_lcpllsdmtoggle(1'b0),
        .hsclk0_rpllfbdiv({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .hsclk0_rpllpd(1'b0),
        .hsclk0_rpllrefclksel({1'b0,1'b0,1'b1}),
        .hsclk0_rpllreset(1'b0),
        .hsclk0_rpllresetbypassmode(1'b0),
        .hsclk0_rpllresetmask({1'b1,1'b1}),
        .hsclk0_rpllsdmdata({1'b0,1'b0,1'b0,1'b1,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b0,1'b1,1'b1,1'b0,1'b1,1'b0,1'b0,1'b0,1'b1,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .hsclk0_rpllsdmtoggle(1'b0),
        .hsclk1_lcpllfbdiv({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .hsclk1_lcpllpd(1'b0),
        .hsclk1_lcpllrefclksel({1'b0,1'b0,1'b1}),
        .hsclk1_lcpllreset(1'b0),
        .hsclk1_lcpllresetbypassmode(1'b0),
        .hsclk1_lcpllresetmask({1'b1,1'b1}),
        .hsclk1_lcpllsdmdata({1'b0,1'b1,1'b0,1'b0,1'b0,1'b1,1'b1,1'b1,1'b0,1'b1,1'b1,1'b1,1'b0,1'b0,1'b1,1'b0,1'b1,1'b1,1'b1,1'b1,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1}),
        .hsclk1_lcpllsdmtoggle(1'b0),
        .hsclk1_rpllfbdiv({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .hsclk1_rpllpd(1'b0),
        .hsclk1_rpllrefclksel({1'b0,1'b0,1'b1}),
        .hsclk1_rpllreset(1'b0),
        .hsclk1_rpllresetbypassmode(1'b0),
        .hsclk1_rpllresetmask({1'b1,1'b1}),
        .hsclk1_rpllsdmdata({1'b0,1'b0,1'b0,1'b1,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b0,1'b1,1'b1,1'b0,1'b1,1'b0,1'b0,1'b0,1'b1,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .hsclk1_rpllsdmtoggle(1'b0),
        .pcielinkreachtarget(1'b0),
        .pcieltssm({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .pipenorthin({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .pipesouthin({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .rcalenb(1'b0),
        .refclk0_clktestsig(1'b0),
        .refclk0_gtrefclkpd(1'b0),
        .refclk1_clktestsig(1'b0),
        .refclk1_gtrefclkpd(1'b0),
        .resetdone_northin({1'b0,1'b0}),
        .resetdone_southin({1'b0,1'b0}),
        .rxmarginclk(1'b0),
        .rxmarginreqcmd({1'b0,1'b0,1'b0,1'b0}),
        .rxmarginreqlanenum({1'b0,1'b0}),
        .rxmarginreqpayld({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .rxmarginreqreq(1'b0),
        .rxmarginresack(1'b0),
        .rxn(bank_GTY_Serial_grx_n),
        .rxp(bank_GTY_Serial_grx_p),
        .rxpinorthin({1'b0,1'b0,1'b0,1'b0}),
        .rxpisouthin({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_lite_araddr(AXI_LITE_araddr),
        .s_axi_lite_arready(AXI_LITE_arready),
        .s_axi_lite_arvalid(AXI_LITE_arvalid),
        .s_axi_lite_awaddr(AXI_LITE_awaddr),
        .s_axi_lite_awready(AXI_LITE_awready),
        .s_axi_lite_awvalid(AXI_LITE_awvalid),
        .s_axi_lite_bready(AXI_LITE_bready),
        .s_axi_lite_bresp(AXI_LITE_bresp),
        .s_axi_lite_bvalid(AXI_LITE_bvalid),
        .s_axi_lite_clk(s_axi_lite_clk),
        .s_axi_lite_rdata(AXI_LITE_rdata),
        .s_axi_lite_resetn(1'b1),
        .s_axi_lite_rready(AXI_LITE_rready),
        .s_axi_lite_rresp(AXI_LITE_rresp),
        .s_axi_lite_rvalid(AXI_LITE_rvalid),
        .s_axi_lite_wdata(AXI_LITE_wdata),
        .s_axi_lite_wready(AXI_LITE_wready),
        .s_axi_lite_wvalid(AXI_LITE_wvalid),
        .trigackout0(1'b0),
        .trigin0(1'b0),
        .txn(bank_GTY_Serial_gtx_n),
        .txp(bank_GTY_Serial_gtx_p),
        .txpinorthin({1'b0,1'b0,1'b0,1'b0}),
        .txpisouthin({1'b0,1'b0,1'b0,1'b0}),
        .ubenable(1'b1),
        .ubintr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ubiolmbrst(1'b0),
        .ubmbrst(1'b0),
        .ubrxuart(1'b0));
  bd_system_util_ds_buf_0_0 util_ds_buf_0
       (.IBUF_DS_CEB(1'b0),
        .IBUF_DS_N(Bank_GTY_REFCLK_clk_n),
        .IBUF_DS_P(Bank_GTY_REFCLK_clk_p),
        .IBUF_OUT(util_ds_buf_0_IBUF_OUT));
endmodule

module Serdes2_imp_J2LPRQ
   (AXI_LITE_araddr,
    AXI_LITE_arready,
    AXI_LITE_arvalid,
    AXI_LITE_awaddr,
    AXI_LITE_awready,
    AXI_LITE_awvalid,
    AXI_LITE_bready,
    AXI_LITE_bresp,
    AXI_LITE_bvalid,
    AXI_LITE_rdata,
    AXI_LITE_rready,
    AXI_LITE_rresp,
    AXI_LITE_rvalid,
    AXI_LITE_wdata,
    AXI_LITE_wready,
    AXI_LITE_wvalid,
    Bank106_GT_REFCLK_clk_n,
    Bank106_GT_REFCLK_clk_p,
    bank106_GT_Serial_grx_n,
    bank106_GT_Serial_grx_p,
    bank106_GT_Serial_gtx_n,
    bank106_GT_Serial_gtx_p,
    s_axi_lite_clk);
  input [17:0]AXI_LITE_araddr;
  output AXI_LITE_arready;
  input AXI_LITE_arvalid;
  input [17:0]AXI_LITE_awaddr;
  output AXI_LITE_awready;
  input AXI_LITE_awvalid;
  input AXI_LITE_bready;
  output [1:0]AXI_LITE_bresp;
  output AXI_LITE_bvalid;
  output [31:0]AXI_LITE_rdata;
  input AXI_LITE_rready;
  output [1:0]AXI_LITE_rresp;
  output AXI_LITE_rvalid;
  input [31:0]AXI_LITE_wdata;
  output AXI_LITE_wready;
  input AXI_LITE_wvalid;
  input [0:0]Bank106_GT_REFCLK_clk_n;
  input [0:0]Bank106_GT_REFCLK_clk_p;
  input [3:0]bank106_GT_Serial_grx_n;
  input [3:0]bank106_GT_Serial_grx_p;
  output [3:0]bank106_GT_Serial_gtx_n;
  output [3:0]bank106_GT_Serial_gtx_p;
  input s_axi_lite_clk;

  wire [17:0]AXI_LITE_araddr;
  wire AXI_LITE_arready;
  wire AXI_LITE_arvalid;
  wire [17:0]AXI_LITE_awaddr;
  wire AXI_LITE_awready;
  wire AXI_LITE_awvalid;
  wire AXI_LITE_bready;
  wire [1:0]AXI_LITE_bresp;
  wire AXI_LITE_bvalid;
  wire [31:0]AXI_LITE_rdata;
  wire AXI_LITE_rready;
  wire [1:0]AXI_LITE_rresp;
  wire AXI_LITE_rvalid;
  wire [31:0]AXI_LITE_wdata;
  wire AXI_LITE_wready;
  wire AXI_LITE_wvalid;
  wire [0:0]Bank106_GT_REFCLK_clk_n;
  wire [0:0]Bank106_GT_REFCLK_clk_p;
  wire [3:0]bank106_GT_Serial_grx_n;
  wire [3:0]bank106_GT_Serial_grx_p;
  wire [3:0]bank106_GT_Serial_gtx_n;
  wire [3:0]bank106_GT_Serial_gtx_p;
  wire bufg_gt_0_usrclk;
  wire bufg_gt_0_usrclk1;
  wire gt_quad_base_0_ch0_rxoutclk;
  wire gt_quad_base_0_ch0_txoutclk;
  wire s_axi_lite_clk;
  wire [0:0]util_ds_buf_0_IBUF_OUT;

  bd_system_bank106_rx_bufg_gt_1 bank106_rx_bufg_gt
       (.gt_bufgtce(1'b1),
        .gt_bufgtcemask(1'b0),
        .gt_bufgtclr(1'b0),
        .gt_bufgtclrmask(1'b0),
        .gt_bufgtdiv({1'b0,1'b0,1'b0}),
        .outclk(gt_quad_base_0_ch0_rxoutclk),
        .usrclk(bufg_gt_0_usrclk1));
  bd_system_bank106_tx_bufg_gt_1 bank106_tx_bufg_gt
       (.gt_bufgtce(1'b1),
        .gt_bufgtcemask(1'b0),
        .gt_bufgtclr(1'b0),
        .gt_bufgtclrmask(1'b0),
        .gt_bufgtdiv({1'b0,1'b0,1'b0}),
        .outclk(gt_quad_base_0_ch0_txoutclk),
        .usrclk(bufg_gt_0_usrclk));
  bd_system_gt_quad_base_0_1 gt_quad_base_0
       (.GT_REFCLK0(util_ds_buf_0_IBUF_OUT),
        .bgbypassb(1'b0),
        .bgmonitorenb(1'b0),
        .bgpdb(1'b0),
        .bgrcalovrd({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .bgrcalovrdenb(1'b0),
        .ch0_cdrbmcdrreq(1'b0),
        .ch0_cdrfreqos(1'b0),
        .ch0_cdrincpctrl(1'b0),
        .ch0_cdrstepdir(1'b0),
        .ch0_cdrstepsq(1'b0),
        .ch0_cdrstepsx(1'b0),
        .ch0_clkrsvd0(1'b0),
        .ch0_clkrsvd1(1'b0),
        .ch0_dfehold(1'b0),
        .ch0_dfeovrd(1'b0),
        .ch0_dmonfiforeset(1'b0),
        .ch0_dmonitorclk(1'b0),
        .ch0_eyescanreset(1'b0),
        .ch0_eyescantrigger(1'b0),
        .ch0_gtrsvd({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch0_gtrxreset(1'b0),
        .ch0_gttxreset(1'b0),
        .ch0_hsdppcsreset(1'b0),
        .ch0_iloreset(1'b0),
        .ch0_iloresetmask(1'b1),
        .ch0_loopback({1'b0,1'b0,1'b0}),
        .ch0_pcierstb(1'b1),
        .ch0_pcsrsvdin({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b0,1'b1,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch0_phyesmadaptsave(1'b0),
        .ch0_rxcdrhold(1'b0),
        .ch0_rxcdrovrden(1'b0),
        .ch0_rxcdrreset(1'b0),
        .ch0_rxchbondi({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch0_rxdapicodeovrden(1'b0),
        .ch0_rxdapicodereset(1'b0),
        .ch0_rxdapireset(1'b0),
        .ch0_rxdapiresetmask({1'b0,1'b0}),
        .ch0_rxdlyalignreq(1'b0),
        .ch0_rxeqtraining(1'b0),
        .ch0_rxgearboxslip(1'b0),
        .ch0_rxlatclk(1'b0),
        .ch0_rxlpmen(1'b0),
        .ch0_rxmldchaindone(1'b0),
        .ch0_rxmldchainreq(1'b0),
        .ch0_rxmlfinealignreq(1'b0),
        .ch0_rxmstdatapathreset(1'b0),
        .ch0_rxmstreset(1'b0),
        .ch0_rxoobreset(1'b0),
        .ch0_rxoutclk(gt_quad_base_0_ch0_rxoutclk),
        .ch0_rxpcsresetmask({1'b1,1'b1,1'b1,1'b1,1'b1}),
        .ch0_rxpd({1'b0,1'b0}),
        .ch0_rxphalignreq(1'b0),
        .ch0_rxphalignresetmask({1'b1,1'b1}),
        .ch0_rxphdlypd(1'b0),
        .ch0_rxphdlyreset(1'b0),
        .ch0_rxphsetinitreq(1'b0),
        .ch0_rxphshift180(1'b0),
        .ch0_rxpmaresetmask({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .ch0_rxpolarity(1'b0),
        .ch0_rxprbscntreset(1'b0),
        .ch0_rxprbssel({1'b0,1'b0,1'b0,1'b0}),
        .ch0_rxprogdivreset(1'b0),
        .ch0_rxqpien(1'b0),
        .ch0_rxrate({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch0_rxresetmode({1'b0,1'b0}),
        .ch0_rxslide(1'b0),
        .ch0_rxsyncallin(1'b0),
        .ch0_rxtermination(1'b0),
        .ch0_rxuserrdy(1'b0),
        .ch0_rxusrclk(bufg_gt_0_usrclk1),
        .ch0_txcominit(1'b0),
        .ch0_txcomsas(1'b0),
        .ch0_txcomwake(1'b0),
        .ch0_txctrl0({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch0_txctrl1({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch0_txctrl2({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch0_txdapicodeovrden(1'b0),
        .ch0_txdapicodereset(1'b0),
        .ch0_txdapireset(1'b0),
        .ch0_txdapiresetmask({1'b0,1'b0}),
        .ch0_txdata({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch0_txdeemph({1'b0,1'b0}),
        .ch0_txdetectrx(1'b0),
        .ch0_txdiffctrl({1'b1,1'b1,1'b0,1'b0,1'b1}),
        .ch0_txdlyalignreq(1'b0),
        .ch0_txelecidle(1'b0),
        .ch0_txheader({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch0_txinhibit(1'b0),
        .ch0_txlatclk(1'b0),
        .ch0_txmaincursor({1'b1,1'b0,1'b0,1'b1,1'b1,1'b0,1'b1}),
        .ch0_txmargin({1'b0,1'b0,1'b0}),
        .ch0_txmldchaindone(1'b0),
        .ch0_txmldchainreq(1'b0),
        .ch0_txmstdatapathreset(1'b0),
        .ch0_txmstreset(1'b0),
        .ch0_txoneszeros(1'b0),
        .ch0_txoutclk(gt_quad_base_0_ch0_txoutclk),
        .ch0_txpausedelayalign(1'b0),
        .ch0_txpcsresetmask(1'b1),
        .ch0_txpd({1'b0,1'b0}),
        .ch0_txphalignreq(1'b0),
        .ch0_txphalignresetmask({1'b1,1'b1}),
        .ch0_txphdlypd(1'b0),
        .ch0_txphdlyreset(1'b0),
        .ch0_txphdlytstclk(1'b0),
        .ch0_txphsetinitreq(1'b0),
        .ch0_txphshift180(1'b0),
        .ch0_txpicodeovrden(1'b0),
        .ch0_txpicodereset(1'b0),
        .ch0_txpippmen(1'b0),
        .ch0_txpippmstepsize({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch0_txpisopd(1'b0),
        .ch0_txpmaresetmask({1'b1,1'b1,1'b1}),
        .ch0_txpolarity(1'b0),
        .ch0_txpostcursor({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch0_txprbsforceerr(1'b0),
        .ch0_txprbssel({1'b0,1'b0,1'b0,1'b0}),
        .ch0_txprecursor({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch0_txprogdivreset(1'b0),
        .ch0_txqpibiasen(1'b0),
        .ch0_txqpiweakpu(1'b0),
        .ch0_txrate({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch0_txresetmode({1'b0,1'b0}),
        .ch0_txsequence({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch0_txswing(1'b0),
        .ch0_txsyncallin(1'b0),
        .ch0_txuserrdy(1'b0),
        .ch0_txusrclk(bufg_gt_0_usrclk),
        .ch1_cdrbmcdrreq(1'b0),
        .ch1_cdrfreqos(1'b0),
        .ch1_cdrincpctrl(1'b0),
        .ch1_cdrstepdir(1'b0),
        .ch1_cdrstepsq(1'b0),
        .ch1_cdrstepsx(1'b0),
        .ch1_clkrsvd0(1'b0),
        .ch1_clkrsvd1(1'b0),
        .ch1_dfehold(1'b0),
        .ch1_dfeovrd(1'b0),
        .ch1_dmonfiforeset(1'b0),
        .ch1_dmonitorclk(1'b0),
        .ch1_eyescanreset(1'b0),
        .ch1_eyescantrigger(1'b0),
        .ch1_gtrsvd({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch1_gtrxreset(1'b0),
        .ch1_gttxreset(1'b0),
        .ch1_hsdppcsreset(1'b0),
        .ch1_iloreset(1'b0),
        .ch1_iloresetmask(1'b1),
        .ch1_loopback({1'b0,1'b0,1'b0}),
        .ch1_pcierstb(1'b1),
        .ch1_pcsrsvdin({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b0,1'b1,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch1_phyesmadaptsave(1'b0),
        .ch1_rxcdrhold(1'b0),
        .ch1_rxcdrovrden(1'b0),
        .ch1_rxcdrreset(1'b0),
        .ch1_rxchbondi({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch1_rxdapicodeovrden(1'b0),
        .ch1_rxdapicodereset(1'b0),
        .ch1_rxdapireset(1'b0),
        .ch1_rxdapiresetmask({1'b0,1'b0}),
        .ch1_rxdlyalignreq(1'b0),
        .ch1_rxeqtraining(1'b0),
        .ch1_rxgearboxslip(1'b0),
        .ch1_rxlatclk(1'b0),
        .ch1_rxlpmen(1'b0),
        .ch1_rxmldchaindone(1'b0),
        .ch1_rxmldchainreq(1'b0),
        .ch1_rxmlfinealignreq(1'b0),
        .ch1_rxmstdatapathreset(1'b0),
        .ch1_rxmstreset(1'b0),
        .ch1_rxoobreset(1'b0),
        .ch1_rxpcsresetmask({1'b1,1'b1,1'b1,1'b1,1'b1}),
        .ch1_rxpd({1'b0,1'b0}),
        .ch1_rxphalignreq(1'b0),
        .ch1_rxphalignresetmask({1'b1,1'b1}),
        .ch1_rxphdlypd(1'b0),
        .ch1_rxphdlyreset(1'b0),
        .ch1_rxphsetinitreq(1'b0),
        .ch1_rxphshift180(1'b0),
        .ch1_rxpmaresetmask({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .ch1_rxpolarity(1'b0),
        .ch1_rxprbscntreset(1'b0),
        .ch1_rxprbssel({1'b0,1'b0,1'b0,1'b0}),
        .ch1_rxprogdivreset(1'b0),
        .ch1_rxqpien(1'b0),
        .ch1_rxrate({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch1_rxresetmode({1'b0,1'b0}),
        .ch1_rxslide(1'b0),
        .ch1_rxsyncallin(1'b0),
        .ch1_rxtermination(1'b0),
        .ch1_rxuserrdy(1'b0),
        .ch1_rxusrclk(bufg_gt_0_usrclk1),
        .ch1_txcominit(1'b0),
        .ch1_txcomsas(1'b0),
        .ch1_txcomwake(1'b0),
        .ch1_txctrl0({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch1_txctrl1({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch1_txctrl2({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch1_txdapicodeovrden(1'b0),
        .ch1_txdapicodereset(1'b0),
        .ch1_txdapireset(1'b0),
        .ch1_txdapiresetmask({1'b0,1'b0}),
        .ch1_txdata({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch1_txdeemph({1'b0,1'b0}),
        .ch1_txdetectrx(1'b0),
        .ch1_txdiffctrl({1'b1,1'b1,1'b0,1'b0,1'b1}),
        .ch1_txdlyalignreq(1'b0),
        .ch1_txelecidle(1'b0),
        .ch1_txheader({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch1_txinhibit(1'b0),
        .ch1_txlatclk(1'b0),
        .ch1_txmaincursor({1'b1,1'b0,1'b0,1'b1,1'b1,1'b0,1'b1}),
        .ch1_txmargin({1'b0,1'b0,1'b0}),
        .ch1_txmldchaindone(1'b0),
        .ch1_txmldchainreq(1'b0),
        .ch1_txmstdatapathreset(1'b0),
        .ch1_txmstreset(1'b0),
        .ch1_txoneszeros(1'b0),
        .ch1_txpausedelayalign(1'b0),
        .ch1_txpcsresetmask(1'b1),
        .ch1_txpd({1'b0,1'b0}),
        .ch1_txphalignreq(1'b0),
        .ch1_txphalignresetmask({1'b1,1'b1}),
        .ch1_txphdlypd(1'b0),
        .ch1_txphdlyreset(1'b0),
        .ch1_txphdlytstclk(1'b0),
        .ch1_txphsetinitreq(1'b0),
        .ch1_txphshift180(1'b0),
        .ch1_txpicodeovrden(1'b0),
        .ch1_txpicodereset(1'b0),
        .ch1_txpippmen(1'b0),
        .ch1_txpippmstepsize({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch1_txpisopd(1'b0),
        .ch1_txpmaresetmask({1'b1,1'b1,1'b1}),
        .ch1_txpolarity(1'b0),
        .ch1_txpostcursor({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch1_txprbsforceerr(1'b0),
        .ch1_txprbssel({1'b0,1'b0,1'b0,1'b0}),
        .ch1_txprecursor({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch1_txprogdivreset(1'b0),
        .ch1_txqpibiasen(1'b0),
        .ch1_txqpiweakpu(1'b0),
        .ch1_txrate({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch1_txresetmode({1'b0,1'b0}),
        .ch1_txsequence({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch1_txswing(1'b0),
        .ch1_txsyncallin(1'b0),
        .ch1_txuserrdy(1'b0),
        .ch1_txusrclk(bufg_gt_0_usrclk),
        .ch2_cdrbmcdrreq(1'b0),
        .ch2_cdrfreqos(1'b0),
        .ch2_cdrincpctrl(1'b0),
        .ch2_cdrstepdir(1'b0),
        .ch2_cdrstepsq(1'b0),
        .ch2_cdrstepsx(1'b0),
        .ch2_clkrsvd0(1'b0),
        .ch2_clkrsvd1(1'b0),
        .ch2_dfehold(1'b0),
        .ch2_dfeovrd(1'b0),
        .ch2_dmonfiforeset(1'b0),
        .ch2_dmonitorclk(1'b0),
        .ch2_eyescanreset(1'b0),
        .ch2_eyescantrigger(1'b0),
        .ch2_gtrsvd({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch2_gtrxreset(1'b0),
        .ch2_gttxreset(1'b0),
        .ch2_hsdppcsreset(1'b0),
        .ch2_iloreset(1'b0),
        .ch2_iloresetmask(1'b1),
        .ch2_loopback({1'b0,1'b0,1'b0}),
        .ch2_pcierstb(1'b1),
        .ch2_pcsrsvdin({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b0,1'b1,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch2_phyesmadaptsave(1'b0),
        .ch2_rxcdrhold(1'b0),
        .ch2_rxcdrovrden(1'b0),
        .ch2_rxcdrreset(1'b0),
        .ch2_rxchbondi({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch2_rxdapicodeovrden(1'b0),
        .ch2_rxdapicodereset(1'b0),
        .ch2_rxdapireset(1'b0),
        .ch2_rxdapiresetmask({1'b0,1'b0}),
        .ch2_rxdlyalignreq(1'b0),
        .ch2_rxeqtraining(1'b0),
        .ch2_rxgearboxslip(1'b0),
        .ch2_rxlatclk(1'b0),
        .ch2_rxlpmen(1'b0),
        .ch2_rxmldchaindone(1'b0),
        .ch2_rxmldchainreq(1'b0),
        .ch2_rxmlfinealignreq(1'b0),
        .ch2_rxmstdatapathreset(1'b0),
        .ch2_rxmstreset(1'b0),
        .ch2_rxoobreset(1'b0),
        .ch2_rxpcsresetmask({1'b1,1'b1,1'b1,1'b1,1'b1}),
        .ch2_rxpd({1'b0,1'b0}),
        .ch2_rxphalignreq(1'b0),
        .ch2_rxphalignresetmask({1'b1,1'b1}),
        .ch2_rxphdlypd(1'b0),
        .ch2_rxphdlyreset(1'b0),
        .ch2_rxphsetinitreq(1'b0),
        .ch2_rxphshift180(1'b0),
        .ch2_rxpmaresetmask({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .ch2_rxpolarity(1'b0),
        .ch2_rxprbscntreset(1'b0),
        .ch2_rxprbssel({1'b0,1'b0,1'b0,1'b0}),
        .ch2_rxprogdivreset(1'b0),
        .ch2_rxqpien(1'b0),
        .ch2_rxrate({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch2_rxresetmode({1'b0,1'b0}),
        .ch2_rxslide(1'b0),
        .ch2_rxsyncallin(1'b0),
        .ch2_rxtermination(1'b0),
        .ch2_rxuserrdy(1'b0),
        .ch2_rxusrclk(bufg_gt_0_usrclk1),
        .ch2_txcominit(1'b0),
        .ch2_txcomsas(1'b0),
        .ch2_txcomwake(1'b0),
        .ch2_txctrl0({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch2_txctrl1({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch2_txctrl2({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch2_txdapicodeovrden(1'b0),
        .ch2_txdapicodereset(1'b0),
        .ch2_txdapireset(1'b0),
        .ch2_txdapiresetmask({1'b0,1'b0}),
        .ch2_txdata({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch2_txdeemph({1'b0,1'b0}),
        .ch2_txdetectrx(1'b0),
        .ch2_txdiffctrl({1'b1,1'b1,1'b0,1'b0,1'b1}),
        .ch2_txdlyalignreq(1'b0),
        .ch2_txelecidle(1'b0),
        .ch2_txheader({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch2_txinhibit(1'b0),
        .ch2_txlatclk(1'b0),
        .ch2_txmaincursor({1'b1,1'b0,1'b0,1'b1,1'b1,1'b0,1'b1}),
        .ch2_txmargin({1'b0,1'b0,1'b0}),
        .ch2_txmldchaindone(1'b0),
        .ch2_txmldchainreq(1'b0),
        .ch2_txmstdatapathreset(1'b0),
        .ch2_txmstreset(1'b0),
        .ch2_txoneszeros(1'b0),
        .ch2_txpausedelayalign(1'b0),
        .ch2_txpcsresetmask(1'b1),
        .ch2_txpd({1'b0,1'b0}),
        .ch2_txphalignreq(1'b0),
        .ch2_txphalignresetmask({1'b1,1'b1}),
        .ch2_txphdlypd(1'b0),
        .ch2_txphdlyreset(1'b0),
        .ch2_txphdlytstclk(1'b0),
        .ch2_txphsetinitreq(1'b0),
        .ch2_txphshift180(1'b0),
        .ch2_txpicodeovrden(1'b0),
        .ch2_txpicodereset(1'b0),
        .ch2_txpippmen(1'b0),
        .ch2_txpippmstepsize({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch2_txpisopd(1'b0),
        .ch2_txpmaresetmask({1'b1,1'b1,1'b1}),
        .ch2_txpolarity(1'b0),
        .ch2_txpostcursor({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch2_txprbsforceerr(1'b0),
        .ch2_txprbssel({1'b0,1'b0,1'b0,1'b0}),
        .ch2_txprecursor({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch2_txprogdivreset(1'b0),
        .ch2_txqpibiasen(1'b0),
        .ch2_txqpiweakpu(1'b0),
        .ch2_txrate({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch2_txresetmode({1'b0,1'b0}),
        .ch2_txsequence({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch2_txswing(1'b0),
        .ch2_txsyncallin(1'b0),
        .ch2_txuserrdy(1'b0),
        .ch2_txusrclk(bufg_gt_0_usrclk),
        .ch3_cdrbmcdrreq(1'b0),
        .ch3_cdrfreqos(1'b0),
        .ch3_cdrincpctrl(1'b0),
        .ch3_cdrstepdir(1'b0),
        .ch3_cdrstepsq(1'b0),
        .ch3_cdrstepsx(1'b0),
        .ch3_clkrsvd0(1'b0),
        .ch3_clkrsvd1(1'b0),
        .ch3_dfehold(1'b0),
        .ch3_dfeovrd(1'b0),
        .ch3_dmonfiforeset(1'b0),
        .ch3_dmonitorclk(1'b0),
        .ch3_eyescanreset(1'b0),
        .ch3_eyescantrigger(1'b0),
        .ch3_gtrsvd({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch3_gtrxreset(1'b0),
        .ch3_gttxreset(1'b0),
        .ch3_hsdppcsreset(1'b0),
        .ch3_iloreset(1'b0),
        .ch3_iloresetmask(1'b1),
        .ch3_loopback({1'b0,1'b0,1'b0}),
        .ch3_pcierstb(1'b1),
        .ch3_pcsrsvdin({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b0,1'b0,1'b1,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch3_phyesmadaptsave(1'b0),
        .ch3_rxcdrhold(1'b0),
        .ch3_rxcdrovrden(1'b0),
        .ch3_rxcdrreset(1'b0),
        .ch3_rxchbondi({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch3_rxdapicodeovrden(1'b0),
        .ch3_rxdapicodereset(1'b0),
        .ch3_rxdapireset(1'b0),
        .ch3_rxdapiresetmask({1'b0,1'b0}),
        .ch3_rxdlyalignreq(1'b0),
        .ch3_rxeqtraining(1'b0),
        .ch3_rxgearboxslip(1'b0),
        .ch3_rxlatclk(1'b0),
        .ch3_rxlpmen(1'b0),
        .ch3_rxmldchaindone(1'b0),
        .ch3_rxmldchainreq(1'b0),
        .ch3_rxmlfinealignreq(1'b0),
        .ch3_rxmstdatapathreset(1'b0),
        .ch3_rxmstreset(1'b0),
        .ch3_rxoobreset(1'b0),
        .ch3_rxpcsresetmask({1'b1,1'b1,1'b1,1'b1,1'b1}),
        .ch3_rxpd({1'b0,1'b0}),
        .ch3_rxphalignreq(1'b0),
        .ch3_rxphalignresetmask({1'b1,1'b1}),
        .ch3_rxphdlypd(1'b0),
        .ch3_rxphdlyreset(1'b0),
        .ch3_rxphsetinitreq(1'b0),
        .ch3_rxphshift180(1'b0),
        .ch3_rxpmaresetmask({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .ch3_rxpolarity(1'b0),
        .ch3_rxprbscntreset(1'b0),
        .ch3_rxprbssel({1'b0,1'b0,1'b0,1'b0}),
        .ch3_rxprogdivreset(1'b0),
        .ch3_rxqpien(1'b0),
        .ch3_rxrate({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch3_rxresetmode({1'b0,1'b0}),
        .ch3_rxslide(1'b0),
        .ch3_rxsyncallin(1'b0),
        .ch3_rxtermination(1'b0),
        .ch3_rxuserrdy(1'b0),
        .ch3_rxusrclk(bufg_gt_0_usrclk1),
        .ch3_txcominit(1'b0),
        .ch3_txcomsas(1'b0),
        .ch3_txcomwake(1'b0),
        .ch3_txctrl0({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch3_txctrl1({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch3_txctrl2({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch3_txdapicodeovrden(1'b0),
        .ch3_txdapicodereset(1'b0),
        .ch3_txdapireset(1'b0),
        .ch3_txdapiresetmask({1'b0,1'b0}),
        .ch3_txdata({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch3_txdeemph({1'b0,1'b0}),
        .ch3_txdetectrx(1'b0),
        .ch3_txdiffctrl({1'b1,1'b1,1'b0,1'b0,1'b1}),
        .ch3_txdlyalignreq(1'b0),
        .ch3_txelecidle(1'b0),
        .ch3_txheader({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch3_txinhibit(1'b0),
        .ch3_txlatclk(1'b0),
        .ch3_txmaincursor({1'b1,1'b0,1'b0,1'b1,1'b1,1'b0,1'b1}),
        .ch3_txmargin({1'b0,1'b0,1'b0}),
        .ch3_txmldchaindone(1'b0),
        .ch3_txmldchainreq(1'b0),
        .ch3_txmstdatapathreset(1'b0),
        .ch3_txmstreset(1'b0),
        .ch3_txoneszeros(1'b0),
        .ch3_txpausedelayalign(1'b0),
        .ch3_txpcsresetmask(1'b1),
        .ch3_txpd({1'b0,1'b0}),
        .ch3_txphalignreq(1'b0),
        .ch3_txphalignresetmask({1'b1,1'b1}),
        .ch3_txphdlypd(1'b0),
        .ch3_txphdlyreset(1'b0),
        .ch3_txphdlytstclk(1'b0),
        .ch3_txphsetinitreq(1'b0),
        .ch3_txphshift180(1'b0),
        .ch3_txpicodeovrden(1'b0),
        .ch3_txpicodereset(1'b0),
        .ch3_txpippmen(1'b0),
        .ch3_txpippmstepsize({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch3_txpisopd(1'b0),
        .ch3_txpmaresetmask({1'b1,1'b1,1'b1}),
        .ch3_txpolarity(1'b0),
        .ch3_txpostcursor({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch3_txprbsforceerr(1'b0),
        .ch3_txprbssel({1'b0,1'b0,1'b0,1'b0}),
        .ch3_txprecursor({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch3_txprogdivreset(1'b0),
        .ch3_txqpibiasen(1'b0),
        .ch3_txqpiweakpu(1'b0),
        .ch3_txrate({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch3_txresetmode({1'b0,1'b0}),
        .ch3_txsequence({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ch3_txswing(1'b0),
        .ch3_txsyncallin(1'b0),
        .ch3_txuserrdy(1'b0),
        .ch3_txusrclk(bufg_gt_0_usrclk),
        .coestatusdebug(1'b0),
        .ctrlrsvdin({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .debugtraceclk(1'b0),
        .debugtraceready(1'b0),
        .gpi({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .hsclk0_lcpllfbdiv({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .hsclk0_lcpllpd(1'b0),
        .hsclk0_lcpllrefclksel({1'b0,1'b0,1'b1}),
        .hsclk0_lcpllreset(1'b0),
        .hsclk0_lcpllresetbypassmode(1'b0),
        .hsclk0_lcpllresetmask({1'b1,1'b1}),
        .hsclk0_lcpllsdmdata({1'b0,1'b1,1'b0,1'b0,1'b0,1'b1,1'b1,1'b1,1'b0,1'b1,1'b1,1'b1,1'b0,1'b0,1'b1,1'b0,1'b1,1'b1,1'b1,1'b1,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1}),
        .hsclk0_lcpllsdmtoggle(1'b0),
        .hsclk0_rpllfbdiv({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .hsclk0_rpllpd(1'b0),
        .hsclk0_rpllrefclksel({1'b0,1'b0,1'b1}),
        .hsclk0_rpllreset(1'b0),
        .hsclk0_rpllresetbypassmode(1'b0),
        .hsclk0_rpllresetmask({1'b1,1'b1}),
        .hsclk0_rpllsdmdata({1'b0,1'b0,1'b0,1'b1,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b0,1'b1,1'b1,1'b0,1'b1,1'b0,1'b0,1'b0,1'b1,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .hsclk0_rpllsdmtoggle(1'b0),
        .hsclk1_lcpllfbdiv({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .hsclk1_lcpllpd(1'b0),
        .hsclk1_lcpllrefclksel({1'b0,1'b0,1'b1}),
        .hsclk1_lcpllreset(1'b0),
        .hsclk1_lcpllresetbypassmode(1'b0),
        .hsclk1_lcpllresetmask({1'b1,1'b1}),
        .hsclk1_lcpllsdmdata({1'b0,1'b1,1'b0,1'b0,1'b0,1'b1,1'b1,1'b1,1'b0,1'b1,1'b1,1'b1,1'b0,1'b0,1'b1,1'b0,1'b1,1'b1,1'b1,1'b1,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1}),
        .hsclk1_lcpllsdmtoggle(1'b0),
        .hsclk1_rpllfbdiv({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .hsclk1_rpllpd(1'b0),
        .hsclk1_rpllrefclksel({1'b0,1'b0,1'b1}),
        .hsclk1_rpllreset(1'b0),
        .hsclk1_rpllresetbypassmode(1'b0),
        .hsclk1_rpllresetmask({1'b1,1'b1}),
        .hsclk1_rpllsdmdata({1'b0,1'b0,1'b0,1'b1,1'b0,1'b0,1'b0,1'b1,1'b0,1'b1,1'b0,1'b0,1'b1,1'b1,1'b0,1'b1,1'b0,1'b0,1'b0,1'b1,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .hsclk1_rpllsdmtoggle(1'b0),
        .pcielinkreachtarget(1'b0),
        .pcieltssm({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .pipenorthin({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .pipesouthin({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .rcalenb(1'b0),
        .refclk0_clktestsig(1'b0),
        .refclk0_gtrefclkpd(1'b0),
        .refclk1_clktestsig(1'b0),
        .refclk1_gtrefclkpd(1'b0),
        .resetdone_northin({1'b0,1'b0}),
        .resetdone_southin({1'b0,1'b0}),
        .rxmarginclk(1'b0),
        .rxmarginreqcmd({1'b0,1'b0,1'b0,1'b0}),
        .rxmarginreqlanenum({1'b0,1'b0}),
        .rxmarginreqpayld({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .rxmarginreqreq(1'b0),
        .rxmarginresack(1'b0),
        .rxn(bank106_GT_Serial_grx_n),
        .rxp(bank106_GT_Serial_grx_p),
        .rxpinorthin({1'b0,1'b0,1'b0,1'b0}),
        .rxpisouthin({1'b0,1'b0,1'b0,1'b0}),
        .s_axi_lite_araddr(AXI_LITE_araddr),
        .s_axi_lite_arready(AXI_LITE_arready),
        .s_axi_lite_arvalid(AXI_LITE_arvalid),
        .s_axi_lite_awaddr(AXI_LITE_awaddr),
        .s_axi_lite_awready(AXI_LITE_awready),
        .s_axi_lite_awvalid(AXI_LITE_awvalid),
        .s_axi_lite_bready(AXI_LITE_bready),
        .s_axi_lite_bresp(AXI_LITE_bresp),
        .s_axi_lite_bvalid(AXI_LITE_bvalid),
        .s_axi_lite_clk(s_axi_lite_clk),
        .s_axi_lite_rdata(AXI_LITE_rdata),
        .s_axi_lite_resetn(1'b1),
        .s_axi_lite_rready(AXI_LITE_rready),
        .s_axi_lite_rresp(AXI_LITE_rresp),
        .s_axi_lite_rvalid(AXI_LITE_rvalid),
        .s_axi_lite_wdata(AXI_LITE_wdata),
        .s_axi_lite_wready(AXI_LITE_wready),
        .s_axi_lite_wvalid(AXI_LITE_wvalid),
        .trigackout0(1'b0),
        .trigin0(1'b0),
        .txn(bank106_GT_Serial_gtx_n),
        .txp(bank106_GT_Serial_gtx_p),
        .txpinorthin({1'b0,1'b0,1'b0,1'b0}),
        .txpisouthin({1'b0,1'b0,1'b0,1'b0}),
        .ubenable(1'b1),
        .ubintr({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .ubiolmbrst(1'b0),
        .ubmbrst(1'b0),
        .ubrxuart(1'b0));
  bd_system_util_ds_buf_0_1 util_ds_buf_0
       (.IBUF_DS_CEB(1'b0),
        .IBUF_DS_N(Bank106_GT_REFCLK_clk_n),
        .IBUF_DS_P(Bank106_GT_REFCLK_clk_p),
        .IBUF_OUT(util_ds_buf_0_IBUF_OUT));
endmodule

module Serdes3_imp_1BL0AYW
   (Bank206_GT_REFCLK_clk_n,
    Bank206_GT_REFCLK_clk_p,
    bank206_GT_Serial_grx_n,
    bank206_GT_Serial_grx_p,
    bank206_GT_Serial_gtx_n,
    bank206_GT_Serial_gtx_p,
    freerun_clk,
    rst_in);
  input [0:0]Bank206_GT_REFCLK_clk_n;
  input [0:0]Bank206_GT_REFCLK_clk_p;
  input [3:0]bank206_GT_Serial_grx_n;
  input [3:0]bank206_GT_Serial_grx_p;
  output [3:0]bank206_GT_Serial_gtx_n;
  output [3:0]bank206_GT_Serial_gtx_p;
  input freerun_clk;
  input rst_in;

  wire [0:0]Bank206_GT_REFCLK_clk_n;
  wire [0:0]Bank206_GT_REFCLK_clk_p;
  wire [3:0]bank206_GT_Serial_grx_n;
  wire [3:0]bank206_GT_Serial_grx_p;
  wire [3:0]bank206_GT_Serial_gtx_n;
  wire [3:0]bank206_GT_Serial_gtx_p;
  wire bank206_rx_bufg_gt_usrclk;
  wire bank206_tx_bufg_gt_usrclk;
  wire freerun_clk;
  wire gtwiz_versal_0_QUAD0_RX0_outclk;
  wire gtwiz_versal_0_QUAD0_TX0_outclk;
  wire rst_in;
  wire [0:0]util_ds_buf_0_IBUFDS_GTME5_O;

  bd_system_bank206_rx_bufg_gt_0 bank206_rx_bufg_gt
       (.gt_bufgtce(1'b1),
        .gt_bufgtcemask(1'b0),
        .gt_bufgtclr(1'b0),
        .gt_bufgtclrmask(1'b0),
        .gt_bufgtdiv({1'b0,1'b0,1'b0}),
        .outclk(gtwiz_versal_0_QUAD0_RX0_outclk),
        .usrclk(bank206_rx_bufg_gt_usrclk));
  bd_system_bank206_tx_bufg_gt_0 bank206_tx_bufg_gt
       (.gt_bufgtce(1'b1),
        .gt_bufgtcemask(1'b0),
        .gt_bufgtclr(1'b0),
        .gt_bufgtclrmask(1'b0),
        .gt_bufgtdiv({1'b0,1'b0,1'b0}),
        .outclk(gtwiz_versal_0_QUAD0_TX0_outclk),
        .usrclk(bank206_tx_bufg_gt_usrclk));
  bd_system_gtwiz_versal_0_0 gtwiz_versal_0
       (.INTF0_RX0_ch_gtrxreset(1'b0),
        .INTF0_RX0_ch_rxcdrhold(1'b0),
        .INTF0_RX0_ch_rxcdrovrden({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INTF0_RX0_ch_rxcdrreset({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INTF0_RX0_ch_rxlatclk(1'b0),
        .INTF0_RX0_ch_rxpcsresetmask({1'b1,1'b1,1'b1}),
        .INTF0_RX0_ch_rxpd({1'b0,1'b0}),
        .INTF0_RX0_ch_rxperst(1'b0),
        .INTF0_RX0_ch_rxpmaresetmask({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .INTF0_RX0_ch_rxpolarity(1'b0),
        .INTF0_RX0_ch_rxprbscntreset(1'b0),
        .INTF0_RX0_ch_rxprbscntstop(1'b0),
        .INTF0_RX0_ch_rxprbssel({1'b0,1'b0,1'b0,1'b0}),
        .INTF0_RX0_ch_rxprogdivreset(1'b0),
        .INTF0_RX0_ch_rxqprbsen(1'b0),
        .INTF0_RX0_ch_rxrate({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INTF0_RX0_ch_rxresetmode({1'b0,1'b0}),
        .INTF0_RX0_ch_rxrsv0(1'b0),
        .INTF0_RX0_ch_rxrsv1(1'b0),
        .INTF0_RX0_ch_rxrsv2(1'b0),
        .INTF0_RX1_ch_gtrxreset(1'b0),
        .INTF0_RX1_ch_rxcdrhold(1'b0),
        .INTF0_RX1_ch_rxcdrovrden({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INTF0_RX1_ch_rxcdrreset({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INTF0_RX1_ch_rxlatclk(1'b0),
        .INTF0_RX1_ch_rxpcsresetmask({1'b1,1'b1,1'b1}),
        .INTF0_RX1_ch_rxpd({1'b0,1'b0}),
        .INTF0_RX1_ch_rxperst(1'b0),
        .INTF0_RX1_ch_rxpmaresetmask({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .INTF0_RX1_ch_rxpolarity(1'b0),
        .INTF0_RX1_ch_rxprbscntreset(1'b0),
        .INTF0_RX1_ch_rxprbscntstop(1'b0),
        .INTF0_RX1_ch_rxprbssel({1'b0,1'b0,1'b0,1'b0}),
        .INTF0_RX1_ch_rxprogdivreset(1'b0),
        .INTF0_RX1_ch_rxqprbsen(1'b0),
        .INTF0_RX1_ch_rxrate({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INTF0_RX1_ch_rxresetmode({1'b0,1'b0}),
        .INTF0_RX1_ch_rxrsv0(1'b0),
        .INTF0_RX1_ch_rxrsv1(1'b0),
        .INTF0_RX1_ch_rxrsv2(1'b0),
        .INTF0_RX2_ch_gtrxreset(1'b0),
        .INTF0_RX2_ch_rxcdrhold(1'b0),
        .INTF0_RX2_ch_rxcdrovrden({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INTF0_RX2_ch_rxcdrreset({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INTF0_RX2_ch_rxlatclk(1'b0),
        .INTF0_RX2_ch_rxpcsresetmask({1'b1,1'b1,1'b1}),
        .INTF0_RX2_ch_rxpd({1'b0,1'b0}),
        .INTF0_RX2_ch_rxperst(1'b0),
        .INTF0_RX2_ch_rxpmaresetmask({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .INTF0_RX2_ch_rxpolarity(1'b0),
        .INTF0_RX2_ch_rxprbscntreset(1'b0),
        .INTF0_RX2_ch_rxprbscntstop(1'b0),
        .INTF0_RX2_ch_rxprbssel({1'b0,1'b0,1'b0,1'b0}),
        .INTF0_RX2_ch_rxprogdivreset(1'b0),
        .INTF0_RX2_ch_rxqprbsen(1'b0),
        .INTF0_RX2_ch_rxrate({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INTF0_RX2_ch_rxresetmode({1'b0,1'b0}),
        .INTF0_RX2_ch_rxrsv0(1'b0),
        .INTF0_RX2_ch_rxrsv1(1'b0),
        .INTF0_RX2_ch_rxrsv2(1'b0),
        .INTF0_RX3_ch_gtrxreset(1'b0),
        .INTF0_RX3_ch_rxcdrhold(1'b0),
        .INTF0_RX3_ch_rxcdrovrden({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INTF0_RX3_ch_rxcdrreset({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INTF0_RX3_ch_rxlatclk(1'b0),
        .INTF0_RX3_ch_rxpcsresetmask({1'b1,1'b1,1'b1}),
        .INTF0_RX3_ch_rxpd({1'b0,1'b0}),
        .INTF0_RX3_ch_rxperst(1'b0),
        .INTF0_RX3_ch_rxpmaresetmask({1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .INTF0_RX3_ch_rxpolarity(1'b0),
        .INTF0_RX3_ch_rxprbscntreset(1'b0),
        .INTF0_RX3_ch_rxprbscntstop(1'b0),
        .INTF0_RX3_ch_rxprbssel({1'b0,1'b0,1'b0,1'b0}),
        .INTF0_RX3_ch_rxprogdivreset(1'b0),
        .INTF0_RX3_ch_rxqprbsen(1'b0),
        .INTF0_RX3_ch_rxrate({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INTF0_RX3_ch_rxresetmode({1'b0,1'b0}),
        .INTF0_RX3_ch_rxrsv0(1'b0),
        .INTF0_RX3_ch_rxrsv1(1'b0),
        .INTF0_RX3_ch_rxrsv2(1'b0),
        .INTF0_TX0_ch_gttxreset(1'b0),
        .INTF0_TX0_ch_txdata({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INTF0_TX0_ch_txinhibit(1'b0),
        .INTF0_TX0_ch_txlatclk(1'b0),
        .INTF0_TX0_ch_txmaincursor({1'b1,1'b0,1'b0,1'b1,1'b1,1'b0,1'b1}),
        .INTF0_TX0_ch_txpcsresetmask(1'b1),
        .INTF0_TX0_ch_txpd({1'b0,1'b0}),
        .INTF0_TX0_ch_txperst(1'b0),
        .INTF0_TX0_ch_txpisopd(1'b0),
        .INTF0_TX0_ch_txpmaresetmask({1'b1,1'b1}),
        .INTF0_TX0_ch_txpolarity(1'b0),
        .INTF0_TX0_ch_txpostcursor({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INTF0_TX0_ch_txprbsforceerr(1'b0),
        .INTF0_TX0_ch_txprbssel({1'b0,1'b0,1'b0,1'b0}),
        .INTF0_TX0_ch_txprecursor({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INTF0_TX0_ch_txprecursor2({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INTF0_TX0_ch_txprecursor3({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INTF0_TX0_ch_txprogdivreset(1'b0),
        .INTF0_TX0_ch_txqprbsen(1'b0),
        .INTF0_TX0_ch_txrate({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INTF0_TX0_ch_txresetmode({1'b0,1'b0}),
        .INTF0_TX0_ch_txrsv0({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INTF0_TX0_ch_txrsv1({1'b0,1'b0,1'b0,1'b0}),
        .INTF0_TX1_ch_gttxreset(1'b0),
        .INTF0_TX1_ch_txdata({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INTF0_TX1_ch_txinhibit(1'b0),
        .INTF0_TX1_ch_txlatclk(1'b0),
        .INTF0_TX1_ch_txmaincursor({1'b1,1'b0,1'b0,1'b1,1'b1,1'b0,1'b1}),
        .INTF0_TX1_ch_txpcsresetmask(1'b1),
        .INTF0_TX1_ch_txpd({1'b0,1'b0}),
        .INTF0_TX1_ch_txperst(1'b0),
        .INTF0_TX1_ch_txpisopd(1'b0),
        .INTF0_TX1_ch_txpmaresetmask({1'b1,1'b1}),
        .INTF0_TX1_ch_txpolarity(1'b0),
        .INTF0_TX1_ch_txpostcursor({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INTF0_TX1_ch_txprbsforceerr(1'b0),
        .INTF0_TX1_ch_txprbssel({1'b0,1'b0,1'b0,1'b0}),
        .INTF0_TX1_ch_txprecursor({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INTF0_TX1_ch_txprecursor2({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INTF0_TX1_ch_txprecursor3({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INTF0_TX1_ch_txprogdivreset(1'b0),
        .INTF0_TX1_ch_txqprbsen(1'b0),
        .INTF0_TX1_ch_txrate({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INTF0_TX1_ch_txresetmode({1'b0,1'b0}),
        .INTF0_TX1_ch_txrsv0({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INTF0_TX1_ch_txrsv1({1'b0,1'b0,1'b0,1'b0}),
        .INTF0_TX2_ch_gttxreset(1'b0),
        .INTF0_TX2_ch_txdata({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INTF0_TX2_ch_txinhibit(1'b0),
        .INTF0_TX2_ch_txlatclk(1'b0),
        .INTF0_TX2_ch_txmaincursor({1'b1,1'b0,1'b0,1'b1,1'b1,1'b0,1'b1}),
        .INTF0_TX2_ch_txpcsresetmask(1'b1),
        .INTF0_TX2_ch_txpd({1'b0,1'b0}),
        .INTF0_TX2_ch_txperst(1'b0),
        .INTF0_TX2_ch_txpisopd(1'b0),
        .INTF0_TX2_ch_txpmaresetmask({1'b1,1'b1}),
        .INTF0_TX2_ch_txpolarity(1'b0),
        .INTF0_TX2_ch_txpostcursor({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INTF0_TX2_ch_txprbsforceerr(1'b0),
        .INTF0_TX2_ch_txprbssel({1'b0,1'b0,1'b0,1'b0}),
        .INTF0_TX2_ch_txprecursor({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INTF0_TX2_ch_txprecursor2({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INTF0_TX2_ch_txprecursor3({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INTF0_TX2_ch_txprogdivreset(1'b0),
        .INTF0_TX2_ch_txqprbsen(1'b0),
        .INTF0_TX2_ch_txrate({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INTF0_TX2_ch_txresetmode({1'b0,1'b0}),
        .INTF0_TX2_ch_txrsv0({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INTF0_TX2_ch_txrsv1({1'b0,1'b0,1'b0,1'b0}),
        .INTF0_TX3_ch_gttxreset(1'b0),
        .INTF0_TX3_ch_txdata({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INTF0_TX3_ch_txinhibit(1'b0),
        .INTF0_TX3_ch_txlatclk(1'b0),
        .INTF0_TX3_ch_txmaincursor({1'b1,1'b0,1'b0,1'b1,1'b1,1'b0,1'b1}),
        .INTF0_TX3_ch_txpcsresetmask(1'b1),
        .INTF0_TX3_ch_txpd({1'b0,1'b0}),
        .INTF0_TX3_ch_txperst(1'b0),
        .INTF0_TX3_ch_txpisopd(1'b0),
        .INTF0_TX3_ch_txpmaresetmask({1'b1,1'b1}),
        .INTF0_TX3_ch_txpolarity(1'b0),
        .INTF0_TX3_ch_txpostcursor({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INTF0_TX3_ch_txprbsforceerr(1'b0),
        .INTF0_TX3_ch_txprbssel({1'b0,1'b0,1'b0,1'b0}),
        .INTF0_TX3_ch_txprecursor({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INTF0_TX3_ch_txprecursor2({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INTF0_TX3_ch_txprecursor3({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INTF0_TX3_ch_txprogdivreset(1'b0),
        .INTF0_TX3_ch_txqprbsen(1'b0),
        .INTF0_TX3_ch_txrate({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INTF0_TX3_ch_txresetmode({1'b0,1'b0}),
        .INTF0_TX3_ch_txrsv0({1'b0,1'b0,1'b0,1'b0,1'b0}),
        .INTF0_TX3_ch_txrsv1({1'b0,1'b0,1'b0,1'b0}),
        .INTF0_rst_all_in(rst_in),
        .INTF0_rst_rx_datapath_in(1'b0),
        .INTF0_rst_rx_pll_and_datapath_in(1'b0),
        .INTF0_rst_tx_datapath_in(1'b0),
        .INTF0_rst_tx_pll_and_datapath_in(1'b0),
        .QUAD0_GTREFCLK0(util_ds_buf_0_IBUFDS_GTME5_O),
        .QUAD0_RX0_outclk(gtwiz_versal_0_QUAD0_RX0_outclk),
        .QUAD0_RX0_usrclk(bank206_rx_bufg_gt_usrclk),
        .QUAD0_RX1_usrclk(bank206_rx_bufg_gt_usrclk),
        .QUAD0_RX2_usrclk(bank206_rx_bufg_gt_usrclk),
        .QUAD0_RX3_usrclk(bank206_rx_bufg_gt_usrclk),
        .QUAD0_TX0_outclk(gtwiz_versal_0_QUAD0_TX0_outclk),
        .QUAD0_TX0_usrclk(bank206_tx_bufg_gt_usrclk),
        .QUAD0_TX1_usrclk(bank206_tx_bufg_gt_usrclk),
        .QUAD0_TX2_usrclk(bank206_tx_bufg_gt_usrclk),
        .QUAD0_TX3_usrclk(bank206_tx_bufg_gt_usrclk),
        .QUAD0_gpi({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .QUAD0_rxn(bank206_GT_Serial_grx_n),
        .QUAD0_rxp(bank206_GT_Serial_grx_p),
        .QUAD0_txn(bank206_GT_Serial_gtx_n),
        .QUAD0_txp(bank206_GT_Serial_gtx_p),
        .gtwiz_freerun_clk(freerun_clk));
  bd_system_util_ds_buf_0_2 util_ds_buf_0
       (.IBUFDS_GTME5_CEB(1'b0),
        .IBUFDS_GTME5_I(Bank206_GT_REFCLK_clk_p),
        .IBUFDS_GTME5_IB(Bank206_GT_REFCLK_clk_n),
        .IBUFDS_GTME5_O(util_ds_buf_0_IBUFDS_GTME5_O));
endmodule

(* CORE_GENERATION_INFO = "bd_system,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=bd_system,x_ipVersion=1.00.a,x_ipLanguage=VERILOG}" *) (* HW_HANDOFF = "bd_system.hwdef" *) 
module bd_system
   (Bank106_GT_REFCLK_clk_n,
    Bank106_GT_REFCLK_clk_p,
    Bank200_GT_REFCLK_clk_n,
    Bank200_GT_REFCLK_clk_p,
    Bank206_GT_REFCLK_clk_n,
    Bank206_GT_REFCLK_clk_p,
    LPDDR4_CLK1_clk_n,
    LPDDR4_CLK1_clk_p,
    LPDDR4_CLK2_clk_n,
    LPDDR4_CLK2_clk_p,
    LPDDR4_CLK3_clk_n,
    LPDDR4_CLK3_clk_p,
    PL_GPIO_tri_i,
    PL_GPIO_tri_o,
    PL_GPIO_tri_t,
    PL_UART_rxd,
    PL_UART_txd,
    TRIP1_CH0_LPDDR4_ca_a,
    TRIP1_CH0_LPDDR4_ca_b,
    TRIP1_CH0_LPDDR4_ck_c_a,
    TRIP1_CH0_LPDDR4_ck_c_b,
    TRIP1_CH0_LPDDR4_ck_t_a,
    TRIP1_CH0_LPDDR4_ck_t_b,
    TRIP1_CH0_LPDDR4_cke_a,
    TRIP1_CH0_LPDDR4_cke_b,
    TRIP1_CH0_LPDDR4_cs_a,
    TRIP1_CH0_LPDDR4_cs_b,
    TRIP1_CH0_LPDDR4_dmi_a,
    TRIP1_CH0_LPDDR4_dmi_b,
    TRIP1_CH0_LPDDR4_dq_a,
    TRIP1_CH0_LPDDR4_dq_b,
    TRIP1_CH0_LPDDR4_dqs_c_a,
    TRIP1_CH0_LPDDR4_dqs_c_b,
    TRIP1_CH0_LPDDR4_dqs_t_a,
    TRIP1_CH0_LPDDR4_dqs_t_b,
    TRIP1_CH0_LPDDR4_reset_n,
    TRIP1_CH1_LPDDR4_ca_a,
    TRIP1_CH1_LPDDR4_ca_b,
    TRIP1_CH1_LPDDR4_ck_c_a,
    TRIP1_CH1_LPDDR4_ck_c_b,
    TRIP1_CH1_LPDDR4_ck_t_a,
    TRIP1_CH1_LPDDR4_ck_t_b,
    TRIP1_CH1_LPDDR4_cke_a,
    TRIP1_CH1_LPDDR4_cke_b,
    TRIP1_CH1_LPDDR4_cs_a,
    TRIP1_CH1_LPDDR4_cs_b,
    TRIP1_CH1_LPDDR4_dmi_a,
    TRIP1_CH1_LPDDR4_dmi_b,
    TRIP1_CH1_LPDDR4_dq_a,
    TRIP1_CH1_LPDDR4_dq_b,
    TRIP1_CH1_LPDDR4_dqs_c_a,
    TRIP1_CH1_LPDDR4_dqs_c_b,
    TRIP1_CH1_LPDDR4_dqs_t_a,
    TRIP1_CH1_LPDDR4_dqs_t_b,
    TRIP1_CH1_LPDDR4_reset_n,
    TRIP2_CH0_LPDDR4_ca_a,
    TRIP2_CH0_LPDDR4_ca_b,
    TRIP2_CH0_LPDDR4_ck_c_a,
    TRIP2_CH0_LPDDR4_ck_c_b,
    TRIP2_CH0_LPDDR4_ck_t_a,
    TRIP2_CH0_LPDDR4_ck_t_b,
    TRIP2_CH0_LPDDR4_cke_a,
    TRIP2_CH0_LPDDR4_cke_b,
    TRIP2_CH0_LPDDR4_cs_a,
    TRIP2_CH0_LPDDR4_cs_b,
    TRIP2_CH0_LPDDR4_dmi_a,
    TRIP2_CH0_LPDDR4_dmi_b,
    TRIP2_CH0_LPDDR4_dq_a,
    TRIP2_CH0_LPDDR4_dq_b,
    TRIP2_CH0_LPDDR4_dqs_c_a,
    TRIP2_CH0_LPDDR4_dqs_c_b,
    TRIP2_CH0_LPDDR4_dqs_t_a,
    TRIP2_CH0_LPDDR4_dqs_t_b,
    TRIP2_CH0_LPDDR4_reset_n,
    TRIP2_CH1_LPDDR4_ca_a,
    TRIP2_CH1_LPDDR4_ca_b,
    TRIP2_CH1_LPDDR4_ck_c_a,
    TRIP2_CH1_LPDDR4_ck_c_b,
    TRIP2_CH1_LPDDR4_ck_t_a,
    TRIP2_CH1_LPDDR4_ck_t_b,
    TRIP2_CH1_LPDDR4_cke_a,
    TRIP2_CH1_LPDDR4_cke_b,
    TRIP2_CH1_LPDDR4_cs_a,
    TRIP2_CH1_LPDDR4_cs_b,
    TRIP2_CH1_LPDDR4_dmi_a,
    TRIP2_CH1_LPDDR4_dmi_b,
    TRIP2_CH1_LPDDR4_dq_a,
    TRIP2_CH1_LPDDR4_dq_b,
    TRIP2_CH1_LPDDR4_dqs_c_a,
    TRIP2_CH1_LPDDR4_dqs_c_b,
    TRIP2_CH1_LPDDR4_dqs_t_a,
    TRIP2_CH1_LPDDR4_dqs_t_b,
    TRIP2_CH1_LPDDR4_reset_n,
    TRIP3_CH0_LPDDR4_ca_a,
    TRIP3_CH0_LPDDR4_ca_b,
    TRIP3_CH0_LPDDR4_ck_c_a,
    TRIP3_CH0_LPDDR4_ck_c_b,
    TRIP3_CH0_LPDDR4_ck_t_a,
    TRIP3_CH0_LPDDR4_ck_t_b,
    TRIP3_CH0_LPDDR4_cke_a,
    TRIP3_CH0_LPDDR4_cke_b,
    TRIP3_CH0_LPDDR4_cs_a,
    TRIP3_CH0_LPDDR4_cs_b,
    TRIP3_CH0_LPDDR4_dmi_a,
    TRIP3_CH0_LPDDR4_dmi_b,
    TRIP3_CH0_LPDDR4_dq_a,
    TRIP3_CH0_LPDDR4_dq_b,
    TRIP3_CH0_LPDDR4_dqs_c_a,
    TRIP3_CH0_LPDDR4_dqs_c_b,
    TRIP3_CH0_LPDDR4_dqs_t_a,
    TRIP3_CH0_LPDDR4_dqs_t_b,
    TRIP3_CH0_LPDDR4_reset_n,
    TRIP3_CH1_LPDDR4_ca_a,
    TRIP3_CH1_LPDDR4_ca_b,
    TRIP3_CH1_LPDDR4_ck_c_a,
    TRIP3_CH1_LPDDR4_ck_c_b,
    TRIP3_CH1_LPDDR4_ck_t_a,
    TRIP3_CH1_LPDDR4_ck_t_b,
    TRIP3_CH1_LPDDR4_cke_a,
    TRIP3_CH1_LPDDR4_cke_b,
    TRIP3_CH1_LPDDR4_cs_a,
    TRIP3_CH1_LPDDR4_cs_b,
    TRIP3_CH1_LPDDR4_dmi_a,
    TRIP3_CH1_LPDDR4_dmi_b,
    TRIP3_CH1_LPDDR4_dq_a,
    TRIP3_CH1_LPDDR4_dq_b,
    TRIP3_CH1_LPDDR4_dqs_c_a,
    TRIP3_CH1_LPDDR4_dqs_c_b,
    TRIP3_CH1_LPDDR4_dqs_t_a,
    TRIP3_CH1_LPDDR4_dqs_t_b,
    TRIP3_CH1_LPDDR4_reset_n,
    bank106_GT_Serial_grx_n,
    bank106_GT_Serial_grx_p,
    bank106_GT_Serial_gtx_n,
    bank106_GT_Serial_gtx_p,
    bank200_GT_Serial_grx_n,
    bank200_GT_Serial_grx_p,
    bank200_GT_Serial_gtx_n,
    bank200_GT_Serial_gtx_p,
    bank206_GT_Serial_grx_n,
    bank206_GT_Serial_grx_p,
    bank206_GT_Serial_gtx_n,
    bank206_GT_Serial_gtx_p);
  (* X_INTERFACE_INFO = "xilinx.com:interface:diff_clock:1.0 Bank106_GT_REFCLK CLK_N" *) (* X_INTERFACE_MODE = "Slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME Bank106_GT_REFCLK, CAN_DEBUG false, FREQ_HZ 156250000" *) input [0:0]Bank106_GT_REFCLK_clk_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:diff_clock:1.0 Bank106_GT_REFCLK CLK_P" *) input [0:0]Bank106_GT_REFCLK_clk_p;
  (* X_INTERFACE_INFO = "xilinx.com:interface:diff_clock:1.0 Bank200_GT_REFCLK CLK_N" *) (* X_INTERFACE_MODE = "Slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME Bank200_GT_REFCLK, CAN_DEBUG false, FREQ_HZ 156250000" *) input [0:0]Bank200_GT_REFCLK_clk_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:diff_clock:1.0 Bank200_GT_REFCLK CLK_P" *) input [0:0]Bank200_GT_REFCLK_clk_p;
  (* X_INTERFACE_INFO = "xilinx.com:interface:diff_clock:1.0 Bank206_GT_REFCLK CLK_N" *) (* X_INTERFACE_MODE = "Slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME Bank206_GT_REFCLK, CAN_DEBUG false, FREQ_HZ 156250000" *) input [0:0]Bank206_GT_REFCLK_clk_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:diff_clock:1.0 Bank206_GT_REFCLK CLK_P" *) input [0:0]Bank206_GT_REFCLK_clk_p;
  (* X_INTERFACE_INFO = "xilinx.com:interface:diff_clock:1.0 LPDDR4_CLK1 CLK_N" *) (* X_INTERFACE_MODE = "Slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME LPDDR4_CLK1, CAN_DEBUG false, FREQ_HZ 200000000" *) input [0:0]LPDDR4_CLK1_clk_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:diff_clock:1.0 LPDDR4_CLK1 CLK_P" *) input [0:0]LPDDR4_CLK1_clk_p;
  (* X_INTERFACE_INFO = "xilinx.com:interface:diff_clock:1.0 LPDDR4_CLK2 CLK_N" *) (* X_INTERFACE_MODE = "Slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME LPDDR4_CLK2, CAN_DEBUG false, FREQ_HZ 200000000" *) input [0:0]LPDDR4_CLK2_clk_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:diff_clock:1.0 LPDDR4_CLK2 CLK_P" *) input [0:0]LPDDR4_CLK2_clk_p;
  (* X_INTERFACE_INFO = "xilinx.com:interface:diff_clock:1.0 LPDDR4_CLK3 CLK_N" *) (* X_INTERFACE_MODE = "Slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME LPDDR4_CLK3, CAN_DEBUG false, FREQ_HZ 200200000" *) input [0:0]LPDDR4_CLK3_clk_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:diff_clock:1.0 LPDDR4_CLK3 CLK_P" *) input [0:0]LPDDR4_CLK3_clk_p;
  (* X_INTERFACE_INFO = "xilinx.com:interface:gpio:1.0 PL_GPIO TRI_I" *) (* X_INTERFACE_MODE = "Master" *) input [3:0]PL_GPIO_tri_i;
  (* X_INTERFACE_INFO = "xilinx.com:interface:gpio:1.0 PL_GPIO TRI_O" *) output [3:0]PL_GPIO_tri_o;
  (* X_INTERFACE_INFO = "xilinx.com:interface:gpio:1.0 PL_GPIO TRI_T" *) output [3:0]PL_GPIO_tri_t;
  (* X_INTERFACE_INFO = "xilinx.com:interface:uart:1.0 PL_UART RxD" *) (* X_INTERFACE_MODE = "Master" *) input PL_UART_rxd;
  (* X_INTERFACE_INFO = "xilinx.com:interface:uart:1.0 PL_UART TxD" *) output PL_UART_txd;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP1_CH0_LPDDR4 CA_A" *) (* X_INTERFACE_MODE = "Master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME TRIP1_CH0_LPDDR4, CAN_DEBUG false" *) output [5:0]TRIP1_CH0_LPDDR4_ca_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP1_CH0_LPDDR4 CA_B" *) output [5:0]TRIP1_CH0_LPDDR4_ca_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP1_CH0_LPDDR4 CK_C_A" *) output [0:0]TRIP1_CH0_LPDDR4_ck_c_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP1_CH0_LPDDR4 CK_C_B" *) output [0:0]TRIP1_CH0_LPDDR4_ck_c_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP1_CH0_LPDDR4 CK_T_A" *) output [0:0]TRIP1_CH0_LPDDR4_ck_t_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP1_CH0_LPDDR4 CK_T_B" *) output [0:0]TRIP1_CH0_LPDDR4_ck_t_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP1_CH0_LPDDR4 CKE_A" *) output [0:0]TRIP1_CH0_LPDDR4_cke_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP1_CH0_LPDDR4 CKE_B" *) output [0:0]TRIP1_CH0_LPDDR4_cke_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP1_CH0_LPDDR4 CS_A" *) output [0:0]TRIP1_CH0_LPDDR4_cs_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP1_CH0_LPDDR4 CS_B" *) output [0:0]TRIP1_CH0_LPDDR4_cs_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP1_CH0_LPDDR4 DMI_A" *) inout [1:0]TRIP1_CH0_LPDDR4_dmi_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP1_CH0_LPDDR4 DMI_B" *) inout [1:0]TRIP1_CH0_LPDDR4_dmi_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP1_CH0_LPDDR4 DQ_A" *) inout [15:0]TRIP1_CH0_LPDDR4_dq_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP1_CH0_LPDDR4 DQ_B" *) inout [15:0]TRIP1_CH0_LPDDR4_dq_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP1_CH0_LPDDR4 DQS_C_A" *) inout [1:0]TRIP1_CH0_LPDDR4_dqs_c_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP1_CH0_LPDDR4 DQS_C_B" *) inout [1:0]TRIP1_CH0_LPDDR4_dqs_c_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP1_CH0_LPDDR4 DQS_T_A" *) inout [1:0]TRIP1_CH0_LPDDR4_dqs_t_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP1_CH0_LPDDR4 DQS_T_B" *) inout [1:0]TRIP1_CH0_LPDDR4_dqs_t_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP1_CH0_LPDDR4 RESET_N" *) output [0:0]TRIP1_CH0_LPDDR4_reset_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP1_CH1_LPDDR4 CA_A" *) (* X_INTERFACE_MODE = "Master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME TRIP1_CH1_LPDDR4, CAN_DEBUG false" *) output [5:0]TRIP1_CH1_LPDDR4_ca_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP1_CH1_LPDDR4 CA_B" *) output [5:0]TRIP1_CH1_LPDDR4_ca_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP1_CH1_LPDDR4 CK_C_A" *) output [0:0]TRIP1_CH1_LPDDR4_ck_c_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP1_CH1_LPDDR4 CK_C_B" *) output [0:0]TRIP1_CH1_LPDDR4_ck_c_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP1_CH1_LPDDR4 CK_T_A" *) output [0:0]TRIP1_CH1_LPDDR4_ck_t_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP1_CH1_LPDDR4 CK_T_B" *) output [0:0]TRIP1_CH1_LPDDR4_ck_t_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP1_CH1_LPDDR4 CKE_A" *) output [0:0]TRIP1_CH1_LPDDR4_cke_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP1_CH1_LPDDR4 CKE_B" *) output [0:0]TRIP1_CH1_LPDDR4_cke_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP1_CH1_LPDDR4 CS_A" *) output [0:0]TRIP1_CH1_LPDDR4_cs_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP1_CH1_LPDDR4 CS_B" *) output [0:0]TRIP1_CH1_LPDDR4_cs_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP1_CH1_LPDDR4 DMI_A" *) inout [1:0]TRIP1_CH1_LPDDR4_dmi_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP1_CH1_LPDDR4 DMI_B" *) inout [1:0]TRIP1_CH1_LPDDR4_dmi_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP1_CH1_LPDDR4 DQ_A" *) inout [15:0]TRIP1_CH1_LPDDR4_dq_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP1_CH1_LPDDR4 DQ_B" *) inout [15:0]TRIP1_CH1_LPDDR4_dq_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP1_CH1_LPDDR4 DQS_C_A" *) inout [1:0]TRIP1_CH1_LPDDR4_dqs_c_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP1_CH1_LPDDR4 DQS_C_B" *) inout [1:0]TRIP1_CH1_LPDDR4_dqs_c_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP1_CH1_LPDDR4 DQS_T_A" *) inout [1:0]TRIP1_CH1_LPDDR4_dqs_t_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP1_CH1_LPDDR4 DQS_T_B" *) inout [1:0]TRIP1_CH1_LPDDR4_dqs_t_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP1_CH1_LPDDR4 RESET_N" *) output [0:0]TRIP1_CH1_LPDDR4_reset_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP2_CH0_LPDDR4 CA_A" *) (* X_INTERFACE_MODE = "Master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME TRIP2_CH0_LPDDR4, CAN_DEBUG false" *) output [5:0]TRIP2_CH0_LPDDR4_ca_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP2_CH0_LPDDR4 CA_B" *) output [5:0]TRIP2_CH0_LPDDR4_ca_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP2_CH0_LPDDR4 CK_C_A" *) output [0:0]TRIP2_CH0_LPDDR4_ck_c_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP2_CH0_LPDDR4 CK_C_B" *) output [0:0]TRIP2_CH0_LPDDR4_ck_c_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP2_CH0_LPDDR4 CK_T_A" *) output [0:0]TRIP2_CH0_LPDDR4_ck_t_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP2_CH0_LPDDR4 CK_T_B" *) output [0:0]TRIP2_CH0_LPDDR4_ck_t_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP2_CH0_LPDDR4 CKE_A" *) output [0:0]TRIP2_CH0_LPDDR4_cke_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP2_CH0_LPDDR4 CKE_B" *) output [0:0]TRIP2_CH0_LPDDR4_cke_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP2_CH0_LPDDR4 CS_A" *) output [0:0]TRIP2_CH0_LPDDR4_cs_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP2_CH0_LPDDR4 CS_B" *) output [0:0]TRIP2_CH0_LPDDR4_cs_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP2_CH0_LPDDR4 DMI_A" *) inout [1:0]TRIP2_CH0_LPDDR4_dmi_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP2_CH0_LPDDR4 DMI_B" *) inout [1:0]TRIP2_CH0_LPDDR4_dmi_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP2_CH0_LPDDR4 DQ_A" *) inout [15:0]TRIP2_CH0_LPDDR4_dq_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP2_CH0_LPDDR4 DQ_B" *) inout [15:0]TRIP2_CH0_LPDDR4_dq_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP2_CH0_LPDDR4 DQS_C_A" *) inout [1:0]TRIP2_CH0_LPDDR4_dqs_c_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP2_CH0_LPDDR4 DQS_C_B" *) inout [1:0]TRIP2_CH0_LPDDR4_dqs_c_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP2_CH0_LPDDR4 DQS_T_A" *) inout [1:0]TRIP2_CH0_LPDDR4_dqs_t_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP2_CH0_LPDDR4 DQS_T_B" *) inout [1:0]TRIP2_CH0_LPDDR4_dqs_t_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP2_CH0_LPDDR4 RESET_N" *) output [0:0]TRIP2_CH0_LPDDR4_reset_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP2_CH1_LPDDR4 CA_A" *) (* X_INTERFACE_MODE = "Master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME TRIP2_CH1_LPDDR4, CAN_DEBUG false" *) output [5:0]TRIP2_CH1_LPDDR4_ca_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP2_CH1_LPDDR4 CA_B" *) output [5:0]TRIP2_CH1_LPDDR4_ca_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP2_CH1_LPDDR4 CK_C_A" *) output [0:0]TRIP2_CH1_LPDDR4_ck_c_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP2_CH1_LPDDR4 CK_C_B" *) output [0:0]TRIP2_CH1_LPDDR4_ck_c_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP2_CH1_LPDDR4 CK_T_A" *) output [0:0]TRIP2_CH1_LPDDR4_ck_t_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP2_CH1_LPDDR4 CK_T_B" *) output [0:0]TRIP2_CH1_LPDDR4_ck_t_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP2_CH1_LPDDR4 CKE_A" *) output [0:0]TRIP2_CH1_LPDDR4_cke_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP2_CH1_LPDDR4 CKE_B" *) output [0:0]TRIP2_CH1_LPDDR4_cke_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP2_CH1_LPDDR4 CS_A" *) output [0:0]TRIP2_CH1_LPDDR4_cs_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP2_CH1_LPDDR4 CS_B" *) output [0:0]TRIP2_CH1_LPDDR4_cs_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP2_CH1_LPDDR4 DMI_A" *) inout [1:0]TRIP2_CH1_LPDDR4_dmi_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP2_CH1_LPDDR4 DMI_B" *) inout [1:0]TRIP2_CH1_LPDDR4_dmi_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP2_CH1_LPDDR4 DQ_A" *) inout [15:0]TRIP2_CH1_LPDDR4_dq_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP2_CH1_LPDDR4 DQ_B" *) inout [15:0]TRIP2_CH1_LPDDR4_dq_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP2_CH1_LPDDR4 DQS_C_A" *) inout [1:0]TRIP2_CH1_LPDDR4_dqs_c_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP2_CH1_LPDDR4 DQS_C_B" *) inout [1:0]TRIP2_CH1_LPDDR4_dqs_c_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP2_CH1_LPDDR4 DQS_T_A" *) inout [1:0]TRIP2_CH1_LPDDR4_dqs_t_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP2_CH1_LPDDR4 DQS_T_B" *) inout [1:0]TRIP2_CH1_LPDDR4_dqs_t_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP2_CH1_LPDDR4 RESET_N" *) output [0:0]TRIP2_CH1_LPDDR4_reset_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP3_CH0_LPDDR4 CA_A" *) (* X_INTERFACE_MODE = "Master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME TRIP3_CH0_LPDDR4, CAN_DEBUG false" *) output [5:0]TRIP3_CH0_LPDDR4_ca_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP3_CH0_LPDDR4 CA_B" *) output [5:0]TRIP3_CH0_LPDDR4_ca_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP3_CH0_LPDDR4 CK_C_A" *) output [0:0]TRIP3_CH0_LPDDR4_ck_c_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP3_CH0_LPDDR4 CK_C_B" *) output [0:0]TRIP3_CH0_LPDDR4_ck_c_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP3_CH0_LPDDR4 CK_T_A" *) output [0:0]TRIP3_CH0_LPDDR4_ck_t_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP3_CH0_LPDDR4 CK_T_B" *) output [0:0]TRIP3_CH0_LPDDR4_ck_t_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP3_CH0_LPDDR4 CKE_A" *) output [0:0]TRIP3_CH0_LPDDR4_cke_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP3_CH0_LPDDR4 CKE_B" *) output [0:0]TRIP3_CH0_LPDDR4_cke_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP3_CH0_LPDDR4 CS_A" *) output [0:0]TRIP3_CH0_LPDDR4_cs_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP3_CH0_LPDDR4 CS_B" *) output [0:0]TRIP3_CH0_LPDDR4_cs_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP3_CH0_LPDDR4 DMI_A" *) inout [1:0]TRIP3_CH0_LPDDR4_dmi_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP3_CH0_LPDDR4 DMI_B" *) inout [1:0]TRIP3_CH0_LPDDR4_dmi_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP3_CH0_LPDDR4 DQ_A" *) inout [15:0]TRIP3_CH0_LPDDR4_dq_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP3_CH0_LPDDR4 DQ_B" *) inout [15:0]TRIP3_CH0_LPDDR4_dq_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP3_CH0_LPDDR4 DQS_C_A" *) inout [1:0]TRIP3_CH0_LPDDR4_dqs_c_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP3_CH0_LPDDR4 DQS_C_B" *) inout [1:0]TRIP3_CH0_LPDDR4_dqs_c_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP3_CH0_LPDDR4 DQS_T_A" *) inout [1:0]TRIP3_CH0_LPDDR4_dqs_t_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP3_CH0_LPDDR4 DQS_T_B" *) inout [1:0]TRIP3_CH0_LPDDR4_dqs_t_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP3_CH0_LPDDR4 RESET_N" *) output [0:0]TRIP3_CH0_LPDDR4_reset_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP3_CH1_LPDDR4 CA_A" *) (* X_INTERFACE_MODE = "Master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME TRIP3_CH1_LPDDR4, CAN_DEBUG false" *) output [5:0]TRIP3_CH1_LPDDR4_ca_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP3_CH1_LPDDR4 CA_B" *) output [5:0]TRIP3_CH1_LPDDR4_ca_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP3_CH1_LPDDR4 CK_C_A" *) output [0:0]TRIP3_CH1_LPDDR4_ck_c_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP3_CH1_LPDDR4 CK_C_B" *) output [0:0]TRIP3_CH1_LPDDR4_ck_c_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP3_CH1_LPDDR4 CK_T_A" *) output [0:0]TRIP3_CH1_LPDDR4_ck_t_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP3_CH1_LPDDR4 CK_T_B" *) output [0:0]TRIP3_CH1_LPDDR4_ck_t_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP3_CH1_LPDDR4 CKE_A" *) output [0:0]TRIP3_CH1_LPDDR4_cke_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP3_CH1_LPDDR4 CKE_B" *) output [0:0]TRIP3_CH1_LPDDR4_cke_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP3_CH1_LPDDR4 CS_A" *) output [0:0]TRIP3_CH1_LPDDR4_cs_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP3_CH1_LPDDR4 CS_B" *) output [0:0]TRIP3_CH1_LPDDR4_cs_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP3_CH1_LPDDR4 DMI_A" *) inout [1:0]TRIP3_CH1_LPDDR4_dmi_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP3_CH1_LPDDR4 DMI_B" *) inout [1:0]TRIP3_CH1_LPDDR4_dmi_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP3_CH1_LPDDR4 DQ_A" *) inout [15:0]TRIP3_CH1_LPDDR4_dq_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP3_CH1_LPDDR4 DQ_B" *) inout [15:0]TRIP3_CH1_LPDDR4_dq_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP3_CH1_LPDDR4 DQS_C_A" *) inout [1:0]TRIP3_CH1_LPDDR4_dqs_c_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP3_CH1_LPDDR4 DQS_C_B" *) inout [1:0]TRIP3_CH1_LPDDR4_dqs_c_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP3_CH1_LPDDR4 DQS_T_A" *) inout [1:0]TRIP3_CH1_LPDDR4_dqs_t_a;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP3_CH1_LPDDR4 DQS_T_B" *) inout [1:0]TRIP3_CH1_LPDDR4_dqs_t_b;
  (* X_INTERFACE_INFO = "xilinx.com:interface:lpddr4:1.0 TRIP3_CH1_LPDDR4 RESET_N" *) output [0:0]TRIP3_CH1_LPDDR4_reset_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:gt:1.0 bank106_GT_Serial GRX_N" *) (* X_INTERFACE_MODE = "Master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME bank106_GT_Serial, CAN_DEBUG false" *) input [3:0]bank106_GT_Serial_grx_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:gt:1.0 bank106_GT_Serial GRX_P" *) input [3:0]bank106_GT_Serial_grx_p;
  (* X_INTERFACE_INFO = "xilinx.com:interface:gt:1.0 bank106_GT_Serial GTX_N" *) output [3:0]bank106_GT_Serial_gtx_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:gt:1.0 bank106_GT_Serial GTX_P" *) output [3:0]bank106_GT_Serial_gtx_p;
  (* X_INTERFACE_INFO = "xilinx.com:interface:gt:1.0 bank200_GT_Serial GRX_N" *) (* X_INTERFACE_MODE = "Master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME bank200_GT_Serial, CAN_DEBUG false" *) input [3:0]bank200_GT_Serial_grx_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:gt:1.0 bank200_GT_Serial GRX_P" *) input [3:0]bank200_GT_Serial_grx_p;
  (* X_INTERFACE_INFO = "xilinx.com:interface:gt:1.0 bank200_GT_Serial GTX_N" *) output [3:0]bank200_GT_Serial_gtx_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:gt:1.0 bank200_GT_Serial GTX_P" *) output [3:0]bank200_GT_Serial_gtx_p;
  (* X_INTERFACE_INFO = "xilinx.com:interface:gt:1.0 bank206_GT_Serial GRX_N" *) (* X_INTERFACE_MODE = "Master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME bank206_GT_Serial, CAN_DEBUG false" *) input [3:0]bank206_GT_Serial_grx_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:gt:1.0 bank206_GT_Serial GRX_P" *) input [3:0]bank206_GT_Serial_grx_p;
  (* X_INTERFACE_INFO = "xilinx.com:interface:gt:1.0 bank206_GT_Serial GTX_N" *) output [3:0]bank206_GT_Serial_gtx_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:gt:1.0 bank206_GT_Serial GTX_P" *) output [3:0]bank206_GT_Serial_gtx_p;

  wire [0:0]Bank106_GT_REFCLK_clk_n;
  wire [0:0]Bank106_GT_REFCLK_clk_p;
  wire [0:0]Bank200_GT_REFCLK_clk_n;
  wire [0:0]Bank200_GT_REFCLK_clk_p;
  wire [0:0]Bank206_GT_REFCLK_clk_n;
  wire [0:0]Bank206_GT_REFCLK_clk_p;
  (* HARD_CONN = "true" *) wire [63:0]CIPS_0_FPD_AXI_NOC_0_ARADDR;
  (* HARD_CONN = "true" *) wire [1:0]CIPS_0_FPD_AXI_NOC_0_ARBURST;
  (* HARD_CONN = "true" *) wire [3:0]CIPS_0_FPD_AXI_NOC_0_ARCACHE;
  (* HARD_CONN = "true" *) wire [15:0]CIPS_0_FPD_AXI_NOC_0_ARID;
  (* HARD_CONN = "true" *) wire [7:0]CIPS_0_FPD_AXI_NOC_0_ARLEN;
  (* HARD_CONN = "true" *) wire CIPS_0_FPD_AXI_NOC_0_ARLOCK;
  (* HARD_CONN = "true" *) wire [2:0]CIPS_0_FPD_AXI_NOC_0_ARPROT;
  (* HARD_CONN = "true" *) wire [3:0]CIPS_0_FPD_AXI_NOC_0_ARQOS;
  (* HARD_CONN = "true" *) wire [0:0]CIPS_0_FPD_AXI_NOC_0_ARREADY;
  (* HARD_CONN = "true" *) wire [2:0]CIPS_0_FPD_AXI_NOC_0_ARSIZE;
  (* HARD_CONN = "true" *) wire [17:0]CIPS_0_FPD_AXI_NOC_0_ARUSER;
  (* HARD_CONN = "true" *) wire CIPS_0_FPD_AXI_NOC_0_ARVALID;
  (* HARD_CONN = "true" *) wire [63:0]CIPS_0_FPD_AXI_NOC_0_AWADDR;
  (* HARD_CONN = "true" *) wire [1:0]CIPS_0_FPD_AXI_NOC_0_AWBURST;
  (* HARD_CONN = "true" *) wire [3:0]CIPS_0_FPD_AXI_NOC_0_AWCACHE;
  (* HARD_CONN = "true" *) wire [15:0]CIPS_0_FPD_AXI_NOC_0_AWID;
  (* HARD_CONN = "true" *) wire [7:0]CIPS_0_FPD_AXI_NOC_0_AWLEN;
  (* HARD_CONN = "true" *) wire CIPS_0_FPD_AXI_NOC_0_AWLOCK;
  (* HARD_CONN = "true" *) wire [2:0]CIPS_0_FPD_AXI_NOC_0_AWPROT;
  (* HARD_CONN = "true" *) wire [3:0]CIPS_0_FPD_AXI_NOC_0_AWQOS;
  (* HARD_CONN = "true" *) wire [0:0]CIPS_0_FPD_AXI_NOC_0_AWREADY;
  (* HARD_CONN = "true" *) wire [2:0]CIPS_0_FPD_AXI_NOC_0_AWSIZE;
  (* HARD_CONN = "true" *) wire [17:0]CIPS_0_FPD_AXI_NOC_0_AWUSER;
  (* HARD_CONN = "true" *) wire CIPS_0_FPD_AXI_NOC_0_AWVALID;
  (* HARD_CONN = "true" *) wire [15:0]CIPS_0_FPD_AXI_NOC_0_BID;
  (* HARD_CONN = "true" *) wire CIPS_0_FPD_AXI_NOC_0_BREADY;
  (* HARD_CONN = "true" *) wire [1:0]CIPS_0_FPD_AXI_NOC_0_BRESP;
  (* HARD_CONN = "true" *) wire [0:0]CIPS_0_FPD_AXI_NOC_0_BVALID;
  (* HARD_CONN = "true" *) wire [127:0]CIPS_0_FPD_AXI_NOC_0_RDATA;
  (* HARD_CONN = "true" *) wire [15:0]CIPS_0_FPD_AXI_NOC_0_RID;
  (* HARD_CONN = "true" *) wire [0:0]CIPS_0_FPD_AXI_NOC_0_RLAST;
  (* HARD_CONN = "true" *) wire CIPS_0_FPD_AXI_NOC_0_RREADY;
  (* HARD_CONN = "true" *) wire [1:0]CIPS_0_FPD_AXI_NOC_0_RRESP;
  (* HARD_CONN = "true" *) wire [0:0]CIPS_0_FPD_AXI_NOC_0_RVALID;
  (* HARD_CONN = "true" *) wire [127:0]CIPS_0_FPD_AXI_NOC_0_WDATA;
  (* HARD_CONN = "true" *) wire CIPS_0_FPD_AXI_NOC_0_WLAST;
  (* HARD_CONN = "true" *) wire [0:0]CIPS_0_FPD_AXI_NOC_0_WREADY;
  (* HARD_CONN = "true" *) wire [15:0]CIPS_0_FPD_AXI_NOC_0_WSTRB;
  (* HARD_CONN = "true" *) wire CIPS_0_FPD_AXI_NOC_0_WVALID;
  (* HARD_CONN = "true" *) wire [63:0]CIPS_0_FPD_AXI_NOC_1_ARADDR;
  (* HARD_CONN = "true" *) wire [1:0]CIPS_0_FPD_AXI_NOC_1_ARBURST;
  (* HARD_CONN = "true" *) wire [3:0]CIPS_0_FPD_AXI_NOC_1_ARCACHE;
  (* HARD_CONN = "true" *) wire [15:0]CIPS_0_FPD_AXI_NOC_1_ARID;
  (* HARD_CONN = "true" *) wire [7:0]CIPS_0_FPD_AXI_NOC_1_ARLEN;
  (* HARD_CONN = "true" *) wire CIPS_0_FPD_AXI_NOC_1_ARLOCK;
  (* HARD_CONN = "true" *) wire [2:0]CIPS_0_FPD_AXI_NOC_1_ARPROT;
  (* HARD_CONN = "true" *) wire [3:0]CIPS_0_FPD_AXI_NOC_1_ARQOS;
  (* HARD_CONN = "true" *) wire [0:0]CIPS_0_FPD_AXI_NOC_1_ARREADY;
  (* HARD_CONN = "true" *) wire [2:0]CIPS_0_FPD_AXI_NOC_1_ARSIZE;
  (* HARD_CONN = "true" *) wire [17:0]CIPS_0_FPD_AXI_NOC_1_ARUSER;
  (* HARD_CONN = "true" *) wire CIPS_0_FPD_AXI_NOC_1_ARVALID;
  (* HARD_CONN = "true" *) wire [63:0]CIPS_0_FPD_AXI_NOC_1_AWADDR;
  (* HARD_CONN = "true" *) wire [1:0]CIPS_0_FPD_AXI_NOC_1_AWBURST;
  (* HARD_CONN = "true" *) wire [3:0]CIPS_0_FPD_AXI_NOC_1_AWCACHE;
  (* HARD_CONN = "true" *) wire [15:0]CIPS_0_FPD_AXI_NOC_1_AWID;
  (* HARD_CONN = "true" *) wire [7:0]CIPS_0_FPD_AXI_NOC_1_AWLEN;
  (* HARD_CONN = "true" *) wire CIPS_0_FPD_AXI_NOC_1_AWLOCK;
  (* HARD_CONN = "true" *) wire [2:0]CIPS_0_FPD_AXI_NOC_1_AWPROT;
  (* HARD_CONN = "true" *) wire [3:0]CIPS_0_FPD_AXI_NOC_1_AWQOS;
  (* HARD_CONN = "true" *) wire [0:0]CIPS_0_FPD_AXI_NOC_1_AWREADY;
  (* HARD_CONN = "true" *) wire [2:0]CIPS_0_FPD_AXI_NOC_1_AWSIZE;
  (* HARD_CONN = "true" *) wire [17:0]CIPS_0_FPD_AXI_NOC_1_AWUSER;
  (* HARD_CONN = "true" *) wire CIPS_0_FPD_AXI_NOC_1_AWVALID;
  (* HARD_CONN = "true" *) wire [15:0]CIPS_0_FPD_AXI_NOC_1_BID;
  (* HARD_CONN = "true" *) wire CIPS_0_FPD_AXI_NOC_1_BREADY;
  (* HARD_CONN = "true" *) wire [1:0]CIPS_0_FPD_AXI_NOC_1_BRESP;
  (* HARD_CONN = "true" *) wire [0:0]CIPS_0_FPD_AXI_NOC_1_BVALID;
  (* HARD_CONN = "true" *) wire [127:0]CIPS_0_FPD_AXI_NOC_1_RDATA;
  (* HARD_CONN = "true" *) wire [15:0]CIPS_0_FPD_AXI_NOC_1_RID;
  (* HARD_CONN = "true" *) wire [0:0]CIPS_0_FPD_AXI_NOC_1_RLAST;
  (* HARD_CONN = "true" *) wire CIPS_0_FPD_AXI_NOC_1_RREADY;
  (* HARD_CONN = "true" *) wire [1:0]CIPS_0_FPD_AXI_NOC_1_RRESP;
  (* HARD_CONN = "true" *) wire [0:0]CIPS_0_FPD_AXI_NOC_1_RVALID;
  (* HARD_CONN = "true" *) wire [127:0]CIPS_0_FPD_AXI_NOC_1_WDATA;
  (* HARD_CONN = "true" *) wire CIPS_0_FPD_AXI_NOC_1_WLAST;
  (* HARD_CONN = "true" *) wire [0:0]CIPS_0_FPD_AXI_NOC_1_WREADY;
  (* HARD_CONN = "true" *) wire [15:0]CIPS_0_FPD_AXI_NOC_1_WSTRB;
  (* HARD_CONN = "true" *) wire CIPS_0_FPD_AXI_NOC_1_WVALID;
  (* HARD_CONN = "true" *) wire [63:0]CIPS_0_FPD_CCI_NOC_0_ARADDR;
  (* HARD_CONN = "true" *) wire [1:0]CIPS_0_FPD_CCI_NOC_0_ARBURST;
  (* HARD_CONN = "true" *) wire [3:0]CIPS_0_FPD_CCI_NOC_0_ARCACHE;
  (* HARD_CONN = "true" *) wire [15:0]CIPS_0_FPD_CCI_NOC_0_ARID;
  (* HARD_CONN = "true" *) wire [7:0]CIPS_0_FPD_CCI_NOC_0_ARLEN;
  (* HARD_CONN = "true" *) wire CIPS_0_FPD_CCI_NOC_0_ARLOCK;
  (* HARD_CONN = "true" *) wire [2:0]CIPS_0_FPD_CCI_NOC_0_ARPROT;
  (* HARD_CONN = "true" *) wire [3:0]CIPS_0_FPD_CCI_NOC_0_ARQOS;
  (* HARD_CONN = "true" *) wire [0:0]CIPS_0_FPD_CCI_NOC_0_ARREADY;
  (* HARD_CONN = "true" *) wire [2:0]CIPS_0_FPD_CCI_NOC_0_ARSIZE;
  (* HARD_CONN = "true" *) wire [17:0]CIPS_0_FPD_CCI_NOC_0_ARUSER;
  (* HARD_CONN = "true" *) wire CIPS_0_FPD_CCI_NOC_0_ARVALID;
  (* HARD_CONN = "true" *) wire [63:0]CIPS_0_FPD_CCI_NOC_0_AWADDR;
  (* HARD_CONN = "true" *) wire [1:0]CIPS_0_FPD_CCI_NOC_0_AWBURST;
  (* HARD_CONN = "true" *) wire [3:0]CIPS_0_FPD_CCI_NOC_0_AWCACHE;
  (* HARD_CONN = "true" *) wire [15:0]CIPS_0_FPD_CCI_NOC_0_AWID;
  (* HARD_CONN = "true" *) wire [7:0]CIPS_0_FPD_CCI_NOC_0_AWLEN;
  (* HARD_CONN = "true" *) wire CIPS_0_FPD_CCI_NOC_0_AWLOCK;
  (* HARD_CONN = "true" *) wire [2:0]CIPS_0_FPD_CCI_NOC_0_AWPROT;
  (* HARD_CONN = "true" *) wire [3:0]CIPS_0_FPD_CCI_NOC_0_AWQOS;
  (* HARD_CONN = "true" *) wire [0:0]CIPS_0_FPD_CCI_NOC_0_AWREADY;
  (* HARD_CONN = "true" *) wire [2:0]CIPS_0_FPD_CCI_NOC_0_AWSIZE;
  (* HARD_CONN = "true" *) wire [17:0]CIPS_0_FPD_CCI_NOC_0_AWUSER;
  (* HARD_CONN = "true" *) wire CIPS_0_FPD_CCI_NOC_0_AWVALID;
  (* HARD_CONN = "true" *) wire [15:0]CIPS_0_FPD_CCI_NOC_0_BID;
  (* HARD_CONN = "true" *) wire CIPS_0_FPD_CCI_NOC_0_BREADY;
  (* HARD_CONN = "true" *) wire [1:0]CIPS_0_FPD_CCI_NOC_0_BRESP;
  (* HARD_CONN = "true" *) wire [0:0]CIPS_0_FPD_CCI_NOC_0_BVALID;
  (* HARD_CONN = "true" *) wire [127:0]CIPS_0_FPD_CCI_NOC_0_RDATA;
  (* HARD_CONN = "true" *) wire [15:0]CIPS_0_FPD_CCI_NOC_0_RID;
  (* HARD_CONN = "true" *) wire [0:0]CIPS_0_FPD_CCI_NOC_0_RLAST;
  (* HARD_CONN = "true" *) wire CIPS_0_FPD_CCI_NOC_0_RREADY;
  (* HARD_CONN = "true" *) wire [1:0]CIPS_0_FPD_CCI_NOC_0_RRESP;
  (* HARD_CONN = "true" *) wire [0:0]CIPS_0_FPD_CCI_NOC_0_RVALID;
  (* HARD_CONN = "true" *) wire [127:0]CIPS_0_FPD_CCI_NOC_0_WDATA;
  (* HARD_CONN = "true" *) wire CIPS_0_FPD_CCI_NOC_0_WLAST;
  (* HARD_CONN = "true" *) wire [0:0]CIPS_0_FPD_CCI_NOC_0_WREADY;
  (* HARD_CONN = "true" *) wire [15:0]CIPS_0_FPD_CCI_NOC_0_WSTRB;
  (* HARD_CONN = "true" *) wire [16:0]CIPS_0_FPD_CCI_NOC_0_WUSER;
  (* HARD_CONN = "true" *) wire CIPS_0_FPD_CCI_NOC_0_WVALID;
  (* HARD_CONN = "true" *) wire [63:0]CIPS_0_FPD_CCI_NOC_1_ARADDR;
  (* HARD_CONN = "true" *) wire [1:0]CIPS_0_FPD_CCI_NOC_1_ARBURST;
  (* HARD_CONN = "true" *) wire [3:0]CIPS_0_FPD_CCI_NOC_1_ARCACHE;
  (* HARD_CONN = "true" *) wire [15:0]CIPS_0_FPD_CCI_NOC_1_ARID;
  (* HARD_CONN = "true" *) wire [7:0]CIPS_0_FPD_CCI_NOC_1_ARLEN;
  (* HARD_CONN = "true" *) wire CIPS_0_FPD_CCI_NOC_1_ARLOCK;
  (* HARD_CONN = "true" *) wire [2:0]CIPS_0_FPD_CCI_NOC_1_ARPROT;
  (* HARD_CONN = "true" *) wire [3:0]CIPS_0_FPD_CCI_NOC_1_ARQOS;
  (* HARD_CONN = "true" *) wire [0:0]CIPS_0_FPD_CCI_NOC_1_ARREADY;
  (* HARD_CONN = "true" *) wire [2:0]CIPS_0_FPD_CCI_NOC_1_ARSIZE;
  (* HARD_CONN = "true" *) wire [17:0]CIPS_0_FPD_CCI_NOC_1_ARUSER;
  (* HARD_CONN = "true" *) wire CIPS_0_FPD_CCI_NOC_1_ARVALID;
  (* HARD_CONN = "true" *) wire [63:0]CIPS_0_FPD_CCI_NOC_1_AWADDR;
  (* HARD_CONN = "true" *) wire [1:0]CIPS_0_FPD_CCI_NOC_1_AWBURST;
  (* HARD_CONN = "true" *) wire [3:0]CIPS_0_FPD_CCI_NOC_1_AWCACHE;
  (* HARD_CONN = "true" *) wire [15:0]CIPS_0_FPD_CCI_NOC_1_AWID;
  (* HARD_CONN = "true" *) wire [7:0]CIPS_0_FPD_CCI_NOC_1_AWLEN;
  (* HARD_CONN = "true" *) wire CIPS_0_FPD_CCI_NOC_1_AWLOCK;
  (* HARD_CONN = "true" *) wire [2:0]CIPS_0_FPD_CCI_NOC_1_AWPROT;
  (* HARD_CONN = "true" *) wire [3:0]CIPS_0_FPD_CCI_NOC_1_AWQOS;
  (* HARD_CONN = "true" *) wire [0:0]CIPS_0_FPD_CCI_NOC_1_AWREADY;
  (* HARD_CONN = "true" *) wire [2:0]CIPS_0_FPD_CCI_NOC_1_AWSIZE;
  (* HARD_CONN = "true" *) wire [17:0]CIPS_0_FPD_CCI_NOC_1_AWUSER;
  (* HARD_CONN = "true" *) wire CIPS_0_FPD_CCI_NOC_1_AWVALID;
  (* HARD_CONN = "true" *) wire [15:0]CIPS_0_FPD_CCI_NOC_1_BID;
  (* HARD_CONN = "true" *) wire CIPS_0_FPD_CCI_NOC_1_BREADY;
  (* HARD_CONN = "true" *) wire [1:0]CIPS_0_FPD_CCI_NOC_1_BRESP;
  (* HARD_CONN = "true" *) wire [0:0]CIPS_0_FPD_CCI_NOC_1_BVALID;
  (* HARD_CONN = "true" *) wire [127:0]CIPS_0_FPD_CCI_NOC_1_RDATA;
  (* HARD_CONN = "true" *) wire [15:0]CIPS_0_FPD_CCI_NOC_1_RID;
  (* HARD_CONN = "true" *) wire [0:0]CIPS_0_FPD_CCI_NOC_1_RLAST;
  (* HARD_CONN = "true" *) wire CIPS_0_FPD_CCI_NOC_1_RREADY;
  (* HARD_CONN = "true" *) wire [1:0]CIPS_0_FPD_CCI_NOC_1_RRESP;
  (* HARD_CONN = "true" *) wire [0:0]CIPS_0_FPD_CCI_NOC_1_RVALID;
  (* HARD_CONN = "true" *) wire [127:0]CIPS_0_FPD_CCI_NOC_1_WDATA;
  (* HARD_CONN = "true" *) wire CIPS_0_FPD_CCI_NOC_1_WLAST;
  (* HARD_CONN = "true" *) wire [0:0]CIPS_0_FPD_CCI_NOC_1_WREADY;
  (* HARD_CONN = "true" *) wire [15:0]CIPS_0_FPD_CCI_NOC_1_WSTRB;
  (* HARD_CONN = "true" *) wire [16:0]CIPS_0_FPD_CCI_NOC_1_WUSER;
  (* HARD_CONN = "true" *) wire CIPS_0_FPD_CCI_NOC_1_WVALID;
  (* HARD_CONN = "true" *) wire [63:0]CIPS_0_FPD_CCI_NOC_2_ARADDR;
  (* HARD_CONN = "true" *) wire [1:0]CIPS_0_FPD_CCI_NOC_2_ARBURST;
  (* HARD_CONN = "true" *) wire [3:0]CIPS_0_FPD_CCI_NOC_2_ARCACHE;
  (* HARD_CONN = "true" *) wire [15:0]CIPS_0_FPD_CCI_NOC_2_ARID;
  (* HARD_CONN = "true" *) wire [7:0]CIPS_0_FPD_CCI_NOC_2_ARLEN;
  (* HARD_CONN = "true" *) wire CIPS_0_FPD_CCI_NOC_2_ARLOCK;
  (* HARD_CONN = "true" *) wire [2:0]CIPS_0_FPD_CCI_NOC_2_ARPROT;
  (* HARD_CONN = "true" *) wire [3:0]CIPS_0_FPD_CCI_NOC_2_ARQOS;
  (* HARD_CONN = "true" *) wire [0:0]CIPS_0_FPD_CCI_NOC_2_ARREADY;
  (* HARD_CONN = "true" *) wire [2:0]CIPS_0_FPD_CCI_NOC_2_ARSIZE;
  (* HARD_CONN = "true" *) wire [17:0]CIPS_0_FPD_CCI_NOC_2_ARUSER;
  (* HARD_CONN = "true" *) wire CIPS_0_FPD_CCI_NOC_2_ARVALID;
  (* HARD_CONN = "true" *) wire [63:0]CIPS_0_FPD_CCI_NOC_2_AWADDR;
  (* HARD_CONN = "true" *) wire [1:0]CIPS_0_FPD_CCI_NOC_2_AWBURST;
  (* HARD_CONN = "true" *) wire [3:0]CIPS_0_FPD_CCI_NOC_2_AWCACHE;
  (* HARD_CONN = "true" *) wire [15:0]CIPS_0_FPD_CCI_NOC_2_AWID;
  (* HARD_CONN = "true" *) wire [7:0]CIPS_0_FPD_CCI_NOC_2_AWLEN;
  (* HARD_CONN = "true" *) wire CIPS_0_FPD_CCI_NOC_2_AWLOCK;
  (* HARD_CONN = "true" *) wire [2:0]CIPS_0_FPD_CCI_NOC_2_AWPROT;
  (* HARD_CONN = "true" *) wire [3:0]CIPS_0_FPD_CCI_NOC_2_AWQOS;
  (* HARD_CONN = "true" *) wire [0:0]CIPS_0_FPD_CCI_NOC_2_AWREADY;
  (* HARD_CONN = "true" *) wire [2:0]CIPS_0_FPD_CCI_NOC_2_AWSIZE;
  (* HARD_CONN = "true" *) wire [17:0]CIPS_0_FPD_CCI_NOC_2_AWUSER;
  (* HARD_CONN = "true" *) wire CIPS_0_FPD_CCI_NOC_2_AWVALID;
  (* HARD_CONN = "true" *) wire [15:0]CIPS_0_FPD_CCI_NOC_2_BID;
  (* HARD_CONN = "true" *) wire CIPS_0_FPD_CCI_NOC_2_BREADY;
  (* HARD_CONN = "true" *) wire [1:0]CIPS_0_FPD_CCI_NOC_2_BRESP;
  (* HARD_CONN = "true" *) wire [0:0]CIPS_0_FPD_CCI_NOC_2_BVALID;
  (* HARD_CONN = "true" *) wire [127:0]CIPS_0_FPD_CCI_NOC_2_RDATA;
  (* HARD_CONN = "true" *) wire [15:0]CIPS_0_FPD_CCI_NOC_2_RID;
  (* HARD_CONN = "true" *) wire [0:0]CIPS_0_FPD_CCI_NOC_2_RLAST;
  (* HARD_CONN = "true" *) wire CIPS_0_FPD_CCI_NOC_2_RREADY;
  (* HARD_CONN = "true" *) wire [1:0]CIPS_0_FPD_CCI_NOC_2_RRESP;
  (* HARD_CONN = "true" *) wire [0:0]CIPS_0_FPD_CCI_NOC_2_RVALID;
  (* HARD_CONN = "true" *) wire [127:0]CIPS_0_FPD_CCI_NOC_2_WDATA;
  (* HARD_CONN = "true" *) wire CIPS_0_FPD_CCI_NOC_2_WLAST;
  (* HARD_CONN = "true" *) wire [0:0]CIPS_0_FPD_CCI_NOC_2_WREADY;
  (* HARD_CONN = "true" *) wire [15:0]CIPS_0_FPD_CCI_NOC_2_WSTRB;
  (* HARD_CONN = "true" *) wire [16:0]CIPS_0_FPD_CCI_NOC_2_WUSER;
  (* HARD_CONN = "true" *) wire CIPS_0_FPD_CCI_NOC_2_WVALID;
  (* HARD_CONN = "true" *) wire [63:0]CIPS_0_FPD_CCI_NOC_3_ARADDR;
  (* HARD_CONN = "true" *) wire [1:0]CIPS_0_FPD_CCI_NOC_3_ARBURST;
  (* HARD_CONN = "true" *) wire [3:0]CIPS_0_FPD_CCI_NOC_3_ARCACHE;
  (* HARD_CONN = "true" *) wire [15:0]CIPS_0_FPD_CCI_NOC_3_ARID;
  (* HARD_CONN = "true" *) wire [7:0]CIPS_0_FPD_CCI_NOC_3_ARLEN;
  (* HARD_CONN = "true" *) wire CIPS_0_FPD_CCI_NOC_3_ARLOCK;
  (* HARD_CONN = "true" *) wire [2:0]CIPS_0_FPD_CCI_NOC_3_ARPROT;
  (* HARD_CONN = "true" *) wire [3:0]CIPS_0_FPD_CCI_NOC_3_ARQOS;
  (* HARD_CONN = "true" *) wire [0:0]CIPS_0_FPD_CCI_NOC_3_ARREADY;
  (* HARD_CONN = "true" *) wire [2:0]CIPS_0_FPD_CCI_NOC_3_ARSIZE;
  (* HARD_CONN = "true" *) wire [17:0]CIPS_0_FPD_CCI_NOC_3_ARUSER;
  (* HARD_CONN = "true" *) wire CIPS_0_FPD_CCI_NOC_3_ARVALID;
  (* HARD_CONN = "true" *) wire [63:0]CIPS_0_FPD_CCI_NOC_3_AWADDR;
  (* HARD_CONN = "true" *) wire [1:0]CIPS_0_FPD_CCI_NOC_3_AWBURST;
  (* HARD_CONN = "true" *) wire [3:0]CIPS_0_FPD_CCI_NOC_3_AWCACHE;
  (* HARD_CONN = "true" *) wire [15:0]CIPS_0_FPD_CCI_NOC_3_AWID;
  (* HARD_CONN = "true" *) wire [7:0]CIPS_0_FPD_CCI_NOC_3_AWLEN;
  (* HARD_CONN = "true" *) wire CIPS_0_FPD_CCI_NOC_3_AWLOCK;
  (* HARD_CONN = "true" *) wire [2:0]CIPS_0_FPD_CCI_NOC_3_AWPROT;
  (* HARD_CONN = "true" *) wire [3:0]CIPS_0_FPD_CCI_NOC_3_AWQOS;
  (* HARD_CONN = "true" *) wire [0:0]CIPS_0_FPD_CCI_NOC_3_AWREADY;
  (* HARD_CONN = "true" *) wire [2:0]CIPS_0_FPD_CCI_NOC_3_AWSIZE;
  (* HARD_CONN = "true" *) wire [17:0]CIPS_0_FPD_CCI_NOC_3_AWUSER;
  (* HARD_CONN = "true" *) wire CIPS_0_FPD_CCI_NOC_3_AWVALID;
  (* HARD_CONN = "true" *) wire [15:0]CIPS_0_FPD_CCI_NOC_3_BID;
  (* HARD_CONN = "true" *) wire CIPS_0_FPD_CCI_NOC_3_BREADY;
  (* HARD_CONN = "true" *) wire [1:0]CIPS_0_FPD_CCI_NOC_3_BRESP;
  (* HARD_CONN = "true" *) wire [0:0]CIPS_0_FPD_CCI_NOC_3_BVALID;
  (* HARD_CONN = "true" *) wire [127:0]CIPS_0_FPD_CCI_NOC_3_RDATA;
  (* HARD_CONN = "true" *) wire [15:0]CIPS_0_FPD_CCI_NOC_3_RID;
  (* HARD_CONN = "true" *) wire [0:0]CIPS_0_FPD_CCI_NOC_3_RLAST;
  (* HARD_CONN = "true" *) wire CIPS_0_FPD_CCI_NOC_3_RREADY;
  (* HARD_CONN = "true" *) wire [1:0]CIPS_0_FPD_CCI_NOC_3_RRESP;
  (* HARD_CONN = "true" *) wire [0:0]CIPS_0_FPD_CCI_NOC_3_RVALID;
  (* HARD_CONN = "true" *) wire [127:0]CIPS_0_FPD_CCI_NOC_3_WDATA;
  (* HARD_CONN = "true" *) wire CIPS_0_FPD_CCI_NOC_3_WLAST;
  (* HARD_CONN = "true" *) wire [0:0]CIPS_0_FPD_CCI_NOC_3_WREADY;
  (* HARD_CONN = "true" *) wire [15:0]CIPS_0_FPD_CCI_NOC_3_WSTRB;
  (* HARD_CONN = "true" *) wire [16:0]CIPS_0_FPD_CCI_NOC_3_WUSER;
  (* HARD_CONN = "true" *) wire CIPS_0_FPD_CCI_NOC_3_WVALID;
  (* HARD_CONN = "true" *) wire [63:0]CIPS_0_LPD_AXI_NOC_0_ARADDR;
  (* HARD_CONN = "true" *) wire [1:0]CIPS_0_LPD_AXI_NOC_0_ARBURST;
  (* HARD_CONN = "true" *) wire [3:0]CIPS_0_LPD_AXI_NOC_0_ARCACHE;
  (* HARD_CONN = "true" *) wire [15:0]CIPS_0_LPD_AXI_NOC_0_ARID;
  (* HARD_CONN = "true" *) wire [7:0]CIPS_0_LPD_AXI_NOC_0_ARLEN;
  (* HARD_CONN = "true" *) wire CIPS_0_LPD_AXI_NOC_0_ARLOCK;
  (* HARD_CONN = "true" *) wire [2:0]CIPS_0_LPD_AXI_NOC_0_ARPROT;
  (* HARD_CONN = "true" *) wire [3:0]CIPS_0_LPD_AXI_NOC_0_ARQOS;
  (* HARD_CONN = "true" *) wire [0:0]CIPS_0_LPD_AXI_NOC_0_ARREADY;
  (* HARD_CONN = "true" *) wire [2:0]CIPS_0_LPD_AXI_NOC_0_ARSIZE;
  (* HARD_CONN = "true" *) wire [17:0]CIPS_0_LPD_AXI_NOC_0_ARUSER;
  (* HARD_CONN = "true" *) wire CIPS_0_LPD_AXI_NOC_0_ARVALID;
  (* HARD_CONN = "true" *) wire [63:0]CIPS_0_LPD_AXI_NOC_0_AWADDR;
  (* HARD_CONN = "true" *) wire [1:0]CIPS_0_LPD_AXI_NOC_0_AWBURST;
  (* HARD_CONN = "true" *) wire [3:0]CIPS_0_LPD_AXI_NOC_0_AWCACHE;
  (* HARD_CONN = "true" *) wire [15:0]CIPS_0_LPD_AXI_NOC_0_AWID;
  (* HARD_CONN = "true" *) wire [7:0]CIPS_0_LPD_AXI_NOC_0_AWLEN;
  (* HARD_CONN = "true" *) wire CIPS_0_LPD_AXI_NOC_0_AWLOCK;
  (* HARD_CONN = "true" *) wire [2:0]CIPS_0_LPD_AXI_NOC_0_AWPROT;
  (* HARD_CONN = "true" *) wire [3:0]CIPS_0_LPD_AXI_NOC_0_AWQOS;
  (* HARD_CONN = "true" *) wire [0:0]CIPS_0_LPD_AXI_NOC_0_AWREADY;
  (* HARD_CONN = "true" *) wire [2:0]CIPS_0_LPD_AXI_NOC_0_AWSIZE;
  (* HARD_CONN = "true" *) wire [17:0]CIPS_0_LPD_AXI_NOC_0_AWUSER;
  (* HARD_CONN = "true" *) wire CIPS_0_LPD_AXI_NOC_0_AWVALID;
  (* HARD_CONN = "true" *) wire [15:0]CIPS_0_LPD_AXI_NOC_0_BID;
  (* HARD_CONN = "true" *) wire CIPS_0_LPD_AXI_NOC_0_BREADY;
  (* HARD_CONN = "true" *) wire [1:0]CIPS_0_LPD_AXI_NOC_0_BRESP;
  (* HARD_CONN = "true" *) wire [0:0]CIPS_0_LPD_AXI_NOC_0_BVALID;
  (* HARD_CONN = "true" *) wire [127:0]CIPS_0_LPD_AXI_NOC_0_RDATA;
  (* HARD_CONN = "true" *) wire [15:0]CIPS_0_LPD_AXI_NOC_0_RID;
  (* HARD_CONN = "true" *) wire [0:0]CIPS_0_LPD_AXI_NOC_0_RLAST;
  (* HARD_CONN = "true" *) wire CIPS_0_LPD_AXI_NOC_0_RREADY;
  (* HARD_CONN = "true" *) wire [1:0]CIPS_0_LPD_AXI_NOC_0_RRESP;
  (* HARD_CONN = "true" *) wire [0:0]CIPS_0_LPD_AXI_NOC_0_RVALID;
  (* HARD_CONN = "true" *) wire [127:0]CIPS_0_LPD_AXI_NOC_0_WDATA;
  (* HARD_CONN = "true" *) wire CIPS_0_LPD_AXI_NOC_0_WLAST;
  (* HARD_CONN = "true" *) wire [0:0]CIPS_0_LPD_AXI_NOC_0_WREADY;
  (* HARD_CONN = "true" *) wire [15:0]CIPS_0_LPD_AXI_NOC_0_WSTRB;
  (* HARD_CONN = "true" *) wire CIPS_0_LPD_AXI_NOC_0_WVALID;
  wire [43:0]CIPS_0_M_AXI_FPD_ARADDR;
  wire [1:0]CIPS_0_M_AXI_FPD_ARBURST;
  wire [3:0]CIPS_0_M_AXI_FPD_ARCACHE;
  wire [15:0]CIPS_0_M_AXI_FPD_ARID;
  wire [7:0]CIPS_0_M_AXI_FPD_ARLEN;
  wire CIPS_0_M_AXI_FPD_ARLOCK;
  wire [2:0]CIPS_0_M_AXI_FPD_ARPROT;
  wire [3:0]CIPS_0_M_AXI_FPD_ARQOS;
  wire CIPS_0_M_AXI_FPD_ARREADY;
  wire [2:0]CIPS_0_M_AXI_FPD_ARSIZE;
  wire [15:0]CIPS_0_M_AXI_FPD_ARUSER;
  wire CIPS_0_M_AXI_FPD_ARVALID;
  wire [43:0]CIPS_0_M_AXI_FPD_AWADDR;
  wire [1:0]CIPS_0_M_AXI_FPD_AWBURST;
  wire [3:0]CIPS_0_M_AXI_FPD_AWCACHE;
  wire [15:0]CIPS_0_M_AXI_FPD_AWID;
  wire [7:0]CIPS_0_M_AXI_FPD_AWLEN;
  wire CIPS_0_M_AXI_FPD_AWLOCK;
  wire [2:0]CIPS_0_M_AXI_FPD_AWPROT;
  wire [3:0]CIPS_0_M_AXI_FPD_AWQOS;
  wire CIPS_0_M_AXI_FPD_AWREADY;
  wire [2:0]CIPS_0_M_AXI_FPD_AWSIZE;
  wire [15:0]CIPS_0_M_AXI_FPD_AWUSER;
  wire CIPS_0_M_AXI_FPD_AWVALID;
  wire [15:0]CIPS_0_M_AXI_FPD_BID;
  wire CIPS_0_M_AXI_FPD_BREADY;
  wire [1:0]CIPS_0_M_AXI_FPD_BRESP;
  wire CIPS_0_M_AXI_FPD_BVALID;
  wire [127:0]CIPS_0_M_AXI_FPD_RDATA;
  wire [15:0]CIPS_0_M_AXI_FPD_RID;
  wire CIPS_0_M_AXI_FPD_RLAST;
  wire CIPS_0_M_AXI_FPD_RREADY;
  wire [1:0]CIPS_0_M_AXI_FPD_RRESP;
  wire CIPS_0_M_AXI_FPD_RVALID;
  wire [127:0]CIPS_0_M_AXI_FPD_WDATA;
  wire CIPS_0_M_AXI_FPD_WLAST;
  wire CIPS_0_M_AXI_FPD_WREADY;
  wire [15:0]CIPS_0_M_AXI_FPD_WSTRB;
  wire CIPS_0_M_AXI_FPD_WVALID;
  (* HARD_CONN = "true" *) wire [63:0]CIPS_0_PMC_NOC_AXI_0_ARADDR;
  (* HARD_CONN = "true" *) wire [1:0]CIPS_0_PMC_NOC_AXI_0_ARBURST;
  (* HARD_CONN = "true" *) wire [3:0]CIPS_0_PMC_NOC_AXI_0_ARCACHE;
  (* HARD_CONN = "true" *) wire [15:0]CIPS_0_PMC_NOC_AXI_0_ARID;
  (* HARD_CONN = "true" *) wire [7:0]CIPS_0_PMC_NOC_AXI_0_ARLEN;
  (* HARD_CONN = "true" *) wire CIPS_0_PMC_NOC_AXI_0_ARLOCK;
  (* HARD_CONN = "true" *) wire [2:0]CIPS_0_PMC_NOC_AXI_0_ARPROT;
  (* HARD_CONN = "true" *) wire [3:0]CIPS_0_PMC_NOC_AXI_0_ARQOS;
  (* HARD_CONN = "true" *) wire [0:0]CIPS_0_PMC_NOC_AXI_0_ARREADY;
  (* HARD_CONN = "true" *) wire [3:0]CIPS_0_PMC_NOC_AXI_0_ARREGION;
  (* HARD_CONN = "true" *) wire [2:0]CIPS_0_PMC_NOC_AXI_0_ARSIZE;
  (* HARD_CONN = "true" *) wire [17:0]CIPS_0_PMC_NOC_AXI_0_ARUSER;
  (* HARD_CONN = "true" *) wire CIPS_0_PMC_NOC_AXI_0_ARVALID;
  (* HARD_CONN = "true" *) wire [63:0]CIPS_0_PMC_NOC_AXI_0_AWADDR;
  (* HARD_CONN = "true" *) wire [1:0]CIPS_0_PMC_NOC_AXI_0_AWBURST;
  (* HARD_CONN = "true" *) wire [3:0]CIPS_0_PMC_NOC_AXI_0_AWCACHE;
  (* HARD_CONN = "true" *) wire [15:0]CIPS_0_PMC_NOC_AXI_0_AWID;
  (* HARD_CONN = "true" *) wire [7:0]CIPS_0_PMC_NOC_AXI_0_AWLEN;
  (* HARD_CONN = "true" *) wire CIPS_0_PMC_NOC_AXI_0_AWLOCK;
  (* HARD_CONN = "true" *) wire [2:0]CIPS_0_PMC_NOC_AXI_0_AWPROT;
  (* HARD_CONN = "true" *) wire [3:0]CIPS_0_PMC_NOC_AXI_0_AWQOS;
  (* HARD_CONN = "true" *) wire [0:0]CIPS_0_PMC_NOC_AXI_0_AWREADY;
  (* HARD_CONN = "true" *) wire [3:0]CIPS_0_PMC_NOC_AXI_0_AWREGION;
  (* HARD_CONN = "true" *) wire [2:0]CIPS_0_PMC_NOC_AXI_0_AWSIZE;
  (* HARD_CONN = "true" *) wire [17:0]CIPS_0_PMC_NOC_AXI_0_AWUSER;
  (* HARD_CONN = "true" *) wire CIPS_0_PMC_NOC_AXI_0_AWVALID;
  (* HARD_CONN = "true" *) wire [15:0]CIPS_0_PMC_NOC_AXI_0_BID;
  (* HARD_CONN = "true" *) wire CIPS_0_PMC_NOC_AXI_0_BREADY;
  (* HARD_CONN = "true" *) wire [1:0]CIPS_0_PMC_NOC_AXI_0_BRESP;
  (* HARD_CONN = "true" *) wire [15:0]CIPS_0_PMC_NOC_AXI_0_BUSER;
  (* HARD_CONN = "true" *) wire [0:0]CIPS_0_PMC_NOC_AXI_0_BVALID;
  (* HARD_CONN = "true" *) wire [127:0]CIPS_0_PMC_NOC_AXI_0_RDATA;
  (* HARD_CONN = "true" *) wire [15:0]CIPS_0_PMC_NOC_AXI_0_RID;
  (* HARD_CONN = "true" *) wire [0:0]CIPS_0_PMC_NOC_AXI_0_RLAST;
  (* HARD_CONN = "true" *) wire CIPS_0_PMC_NOC_AXI_0_RREADY;
  (* HARD_CONN = "true" *) wire [1:0]CIPS_0_PMC_NOC_AXI_0_RRESP;
  (* HARD_CONN = "true" *) wire [16:0]CIPS_0_PMC_NOC_AXI_0_RUSER;
  (* HARD_CONN = "true" *) wire [0:0]CIPS_0_PMC_NOC_AXI_0_RVALID;
  (* HARD_CONN = "true" *) wire [127:0]CIPS_0_PMC_NOC_AXI_0_WDATA;
  (* HARD_CONN = "true" *) wire CIPS_0_PMC_NOC_AXI_0_WLAST;
  (* HARD_CONN = "true" *) wire [0:0]CIPS_0_PMC_NOC_AXI_0_WREADY;
  (* HARD_CONN = "true" *) wire [15:0]CIPS_0_PMC_NOC_AXI_0_WSTRB;
  (* HARD_CONN = "true" *) wire [16:0]CIPS_0_PMC_NOC_AXI_0_WUSER;
  (* HARD_CONN = "true" *) wire CIPS_0_PMC_NOC_AXI_0_WVALID;
  (* HARD_CONN = "true" *) wire CIPS_0_fpd_axi_noc_axi0_clk;
  (* HARD_CONN = "true" *) wire CIPS_0_fpd_axi_noc_axi1_clk;
  (* HARD_CONN = "true" *) wire CIPS_0_fpd_cci_noc_axi0_clk;
  (* HARD_CONN = "true" *) wire CIPS_0_fpd_cci_noc_axi1_clk;
  (* HARD_CONN = "true" *) wire CIPS_0_fpd_cci_noc_axi2_clk;
  (* HARD_CONN = "true" *) wire CIPS_0_fpd_cci_noc_axi3_clk;
  (* HARD_CONN = "true" *) wire CIPS_0_lpd_axi_noc_clk;
  wire CIPS_0_pl_clk0;
  wire CIPS_0_pl_resetn1;
  (* HARD_CONN = "true" *) wire CIPS_0_pmc_axi_noc_axi0_clk;
  wire [0:0]LPDDR4_CLK1_clk_n;
  wire [0:0]LPDDR4_CLK1_clk_p;
  wire [0:0]LPDDR4_CLK2_clk_n;
  wire [0:0]LPDDR4_CLK2_clk_p;
  wire [0:0]LPDDR4_CLK3_clk_n;
  wire [0:0]LPDDR4_CLK3_clk_p;
  wire [3:0]PL_GPIO_tri_i;
  wire [3:0]PL_GPIO_tri_o;
  wire [3:0]PL_GPIO_tri_t;
  wire PL_UART_rxd;
  wire PL_UART_txd;
  wire [5:0]TRIP1_CH0_LPDDR4_ca_a;
  wire [5:0]TRIP1_CH0_LPDDR4_ca_b;
  wire [0:0]TRIP1_CH0_LPDDR4_ck_c_a;
  wire [0:0]TRIP1_CH0_LPDDR4_ck_c_b;
  wire [0:0]TRIP1_CH0_LPDDR4_ck_t_a;
  wire [0:0]TRIP1_CH0_LPDDR4_ck_t_b;
  wire [0:0]TRIP1_CH0_LPDDR4_cke_a;
  wire [0:0]TRIP1_CH0_LPDDR4_cke_b;
  wire [0:0]TRIP1_CH0_LPDDR4_cs_a;
  wire [0:0]TRIP1_CH0_LPDDR4_cs_b;
  wire [1:0]TRIP1_CH0_LPDDR4_dmi_a;
  wire [1:0]TRIP1_CH0_LPDDR4_dmi_b;
  wire [15:0]TRIP1_CH0_LPDDR4_dq_a;
  wire [15:0]TRIP1_CH0_LPDDR4_dq_b;
  wire [1:0]TRIP1_CH0_LPDDR4_dqs_c_a;
  wire [1:0]TRIP1_CH0_LPDDR4_dqs_c_b;
  wire [1:0]TRIP1_CH0_LPDDR4_dqs_t_a;
  wire [1:0]TRIP1_CH0_LPDDR4_dqs_t_b;
  wire [0:0]TRIP1_CH0_LPDDR4_reset_n;
  wire [5:0]TRIP1_CH1_LPDDR4_ca_a;
  wire [5:0]TRIP1_CH1_LPDDR4_ca_b;
  wire [0:0]TRIP1_CH1_LPDDR4_ck_c_a;
  wire [0:0]TRIP1_CH1_LPDDR4_ck_c_b;
  wire [0:0]TRIP1_CH1_LPDDR4_ck_t_a;
  wire [0:0]TRIP1_CH1_LPDDR4_ck_t_b;
  wire [0:0]TRIP1_CH1_LPDDR4_cke_a;
  wire [0:0]TRIP1_CH1_LPDDR4_cke_b;
  wire [0:0]TRIP1_CH1_LPDDR4_cs_a;
  wire [0:0]TRIP1_CH1_LPDDR4_cs_b;
  wire [1:0]TRIP1_CH1_LPDDR4_dmi_a;
  wire [1:0]TRIP1_CH1_LPDDR4_dmi_b;
  wire [15:0]TRIP1_CH1_LPDDR4_dq_a;
  wire [15:0]TRIP1_CH1_LPDDR4_dq_b;
  wire [1:0]TRIP1_CH1_LPDDR4_dqs_c_a;
  wire [1:0]TRIP1_CH1_LPDDR4_dqs_c_b;
  wire [1:0]TRIP1_CH1_LPDDR4_dqs_t_a;
  wire [1:0]TRIP1_CH1_LPDDR4_dqs_t_b;
  wire [0:0]TRIP1_CH1_LPDDR4_reset_n;
  wire [5:0]TRIP2_CH0_LPDDR4_ca_a;
  wire [5:0]TRIP2_CH0_LPDDR4_ca_b;
  wire [0:0]TRIP2_CH0_LPDDR4_ck_c_a;
  wire [0:0]TRIP2_CH0_LPDDR4_ck_c_b;
  wire [0:0]TRIP2_CH0_LPDDR4_ck_t_a;
  wire [0:0]TRIP2_CH0_LPDDR4_ck_t_b;
  wire [0:0]TRIP2_CH0_LPDDR4_cke_a;
  wire [0:0]TRIP2_CH0_LPDDR4_cke_b;
  wire [0:0]TRIP2_CH0_LPDDR4_cs_a;
  wire [0:0]TRIP2_CH0_LPDDR4_cs_b;
  wire [1:0]TRIP2_CH0_LPDDR4_dmi_a;
  wire [1:0]TRIP2_CH0_LPDDR4_dmi_b;
  wire [15:0]TRIP2_CH0_LPDDR4_dq_a;
  wire [15:0]TRIP2_CH0_LPDDR4_dq_b;
  wire [1:0]TRIP2_CH0_LPDDR4_dqs_c_a;
  wire [1:0]TRIP2_CH0_LPDDR4_dqs_c_b;
  wire [1:0]TRIP2_CH0_LPDDR4_dqs_t_a;
  wire [1:0]TRIP2_CH0_LPDDR4_dqs_t_b;
  wire [0:0]TRIP2_CH0_LPDDR4_reset_n;
  wire [5:0]TRIP2_CH1_LPDDR4_ca_a;
  wire [5:0]TRIP2_CH1_LPDDR4_ca_b;
  wire [0:0]TRIP2_CH1_LPDDR4_ck_c_a;
  wire [0:0]TRIP2_CH1_LPDDR4_ck_c_b;
  wire [0:0]TRIP2_CH1_LPDDR4_ck_t_a;
  wire [0:0]TRIP2_CH1_LPDDR4_ck_t_b;
  wire [0:0]TRIP2_CH1_LPDDR4_cke_a;
  wire [0:0]TRIP2_CH1_LPDDR4_cke_b;
  wire [0:0]TRIP2_CH1_LPDDR4_cs_a;
  wire [0:0]TRIP2_CH1_LPDDR4_cs_b;
  wire [1:0]TRIP2_CH1_LPDDR4_dmi_a;
  wire [1:0]TRIP2_CH1_LPDDR4_dmi_b;
  wire [15:0]TRIP2_CH1_LPDDR4_dq_a;
  wire [15:0]TRIP2_CH1_LPDDR4_dq_b;
  wire [1:0]TRIP2_CH1_LPDDR4_dqs_c_a;
  wire [1:0]TRIP2_CH1_LPDDR4_dqs_c_b;
  wire [1:0]TRIP2_CH1_LPDDR4_dqs_t_a;
  wire [1:0]TRIP2_CH1_LPDDR4_dqs_t_b;
  wire [0:0]TRIP2_CH1_LPDDR4_reset_n;
  wire [5:0]TRIP3_CH0_LPDDR4_ca_a;
  wire [5:0]TRIP3_CH0_LPDDR4_ca_b;
  wire [0:0]TRIP3_CH0_LPDDR4_ck_c_a;
  wire [0:0]TRIP3_CH0_LPDDR4_ck_c_b;
  wire [0:0]TRIP3_CH0_LPDDR4_ck_t_a;
  wire [0:0]TRIP3_CH0_LPDDR4_ck_t_b;
  wire [0:0]TRIP3_CH0_LPDDR4_cke_a;
  wire [0:0]TRIP3_CH0_LPDDR4_cke_b;
  wire [0:0]TRIP3_CH0_LPDDR4_cs_a;
  wire [0:0]TRIP3_CH0_LPDDR4_cs_b;
  wire [1:0]TRIP3_CH0_LPDDR4_dmi_a;
  wire [1:0]TRIP3_CH0_LPDDR4_dmi_b;
  wire [15:0]TRIP3_CH0_LPDDR4_dq_a;
  wire [15:0]TRIP3_CH0_LPDDR4_dq_b;
  wire [1:0]TRIP3_CH0_LPDDR4_dqs_c_a;
  wire [1:0]TRIP3_CH0_LPDDR4_dqs_c_b;
  wire [1:0]TRIP3_CH0_LPDDR4_dqs_t_a;
  wire [1:0]TRIP3_CH0_LPDDR4_dqs_t_b;
  wire [0:0]TRIP3_CH0_LPDDR4_reset_n;
  wire [5:0]TRIP3_CH1_LPDDR4_ca_a;
  wire [5:0]TRIP3_CH1_LPDDR4_ca_b;
  wire [0:0]TRIP3_CH1_LPDDR4_ck_c_a;
  wire [0:0]TRIP3_CH1_LPDDR4_ck_c_b;
  wire [0:0]TRIP3_CH1_LPDDR4_ck_t_a;
  wire [0:0]TRIP3_CH1_LPDDR4_ck_t_b;
  wire [0:0]TRIP3_CH1_LPDDR4_cke_a;
  wire [0:0]TRIP3_CH1_LPDDR4_cke_b;
  wire [0:0]TRIP3_CH1_LPDDR4_cs_a;
  wire [0:0]TRIP3_CH1_LPDDR4_cs_b;
  wire [1:0]TRIP3_CH1_LPDDR4_dmi_a;
  wire [1:0]TRIP3_CH1_LPDDR4_dmi_b;
  wire [15:0]TRIP3_CH1_LPDDR4_dq_a;
  wire [15:0]TRIP3_CH1_LPDDR4_dq_b;
  wire [1:0]TRIP3_CH1_LPDDR4_dqs_c_a;
  wire [1:0]TRIP3_CH1_LPDDR4_dqs_c_b;
  wire [1:0]TRIP3_CH1_LPDDR4_dqs_t_a;
  wire [1:0]TRIP3_CH1_LPDDR4_dqs_t_b;
  wire [0:0]TRIP3_CH1_LPDDR4_reset_n;
  wire axi_intc_0_irq;
  wire axi_uartlite_0_interrupt;
  wire [3:0]bank106_GT_Serial_grx_n;
  wire [3:0]bank106_GT_Serial_grx_p;
  wire [3:0]bank106_GT_Serial_gtx_n;
  wire [3:0]bank106_GT_Serial_gtx_p;
  wire [3:0]bank200_GT_Serial_grx_n;
  wire [3:0]bank200_GT_Serial_grx_p;
  wire [3:0]bank200_GT_Serial_gtx_n;
  wire [3:0]bank200_GT_Serial_gtx_p;
  wire [3:0]bank206_GT_Serial_grx_n;
  wire [3:0]bank206_GT_Serial_grx_p;
  wire [3:0]bank206_GT_Serial_gtx_n;
  wire [3:0]bank206_GT_Serial_gtx_p;
  wire [0:0]cips_noc_M00_INI_INTERNOC;
  wire [0:0]cips_noc_M01_INI_INTERNOC;
  wire clk_wizard_0_clk_out1;
  wire clk_wizard_0_locked;
  wire [0:0]proc_sys_reset_0_peripheral_aresetn;
  wire [8:0]smartconnect_0_M00_AXI_ARADDR;
  wire smartconnect_0_M00_AXI_ARREADY;
  wire smartconnect_0_M00_AXI_ARVALID;
  wire [8:0]smartconnect_0_M00_AXI_AWADDR;
  wire smartconnect_0_M00_AXI_AWREADY;
  wire smartconnect_0_M00_AXI_AWVALID;
  wire smartconnect_0_M00_AXI_BREADY;
  wire [1:0]smartconnect_0_M00_AXI_BRESP;
  wire smartconnect_0_M00_AXI_BVALID;
  wire [31:0]smartconnect_0_M00_AXI_RDATA;
  wire smartconnect_0_M00_AXI_RREADY;
  wire [1:0]smartconnect_0_M00_AXI_RRESP;
  wire smartconnect_0_M00_AXI_RVALID;
  wire [31:0]smartconnect_0_M00_AXI_WDATA;
  wire smartconnect_0_M00_AXI_WREADY;
  wire [3:0]smartconnect_0_M00_AXI_WSTRB;
  wire smartconnect_0_M00_AXI_WVALID;
  wire [17:0]smartconnect_0_M01_AXI_ARADDR;
  wire smartconnect_0_M01_AXI_ARREADY;
  wire smartconnect_0_M01_AXI_ARVALID;
  wire [17:0]smartconnect_0_M01_AXI_AWADDR;
  wire smartconnect_0_M01_AXI_AWREADY;
  wire smartconnect_0_M01_AXI_AWVALID;
  wire smartconnect_0_M01_AXI_BREADY;
  wire [1:0]smartconnect_0_M01_AXI_BRESP;
  wire smartconnect_0_M01_AXI_BVALID;
  wire [31:0]smartconnect_0_M01_AXI_RDATA;
  wire smartconnect_0_M01_AXI_RREADY;
  wire [1:0]smartconnect_0_M01_AXI_RRESP;
  wire smartconnect_0_M01_AXI_RVALID;
  wire [31:0]smartconnect_0_M01_AXI_WDATA;
  wire smartconnect_0_M01_AXI_WREADY;
  wire smartconnect_0_M01_AXI_WVALID;
  wire [8:0]smartconnect_0_M02_AXI_ARADDR;
  wire smartconnect_0_M02_AXI_ARREADY;
  wire smartconnect_0_M02_AXI_ARVALID;
  wire [8:0]smartconnect_0_M02_AXI_AWADDR;
  wire smartconnect_0_M02_AXI_AWREADY;
  wire smartconnect_0_M02_AXI_AWVALID;
  wire smartconnect_0_M02_AXI_BREADY;
  wire [1:0]smartconnect_0_M02_AXI_BRESP;
  wire smartconnect_0_M02_AXI_BVALID;
  wire [31:0]smartconnect_0_M02_AXI_RDATA;
  wire smartconnect_0_M02_AXI_RREADY;
  wire [1:0]smartconnect_0_M02_AXI_RRESP;
  wire smartconnect_0_M02_AXI_RVALID;
  wire [31:0]smartconnect_0_M02_AXI_WDATA;
  wire smartconnect_0_M02_AXI_WREADY;
  wire [3:0]smartconnect_0_M02_AXI_WSTRB;
  wire smartconnect_0_M02_AXI_WVALID;
  wire [3:0]smartconnect_0_M03_AXI_ARADDR;
  wire smartconnect_0_M03_AXI_ARREADY;
  wire smartconnect_0_M03_AXI_ARVALID;
  wire [3:0]smartconnect_0_M03_AXI_AWADDR;
  wire smartconnect_0_M03_AXI_AWREADY;
  wire smartconnect_0_M03_AXI_AWVALID;
  wire smartconnect_0_M03_AXI_BREADY;
  wire [1:0]smartconnect_0_M03_AXI_BRESP;
  wire smartconnect_0_M03_AXI_BVALID;
  wire [31:0]smartconnect_0_M03_AXI_RDATA;
  wire smartconnect_0_M03_AXI_RREADY;
  wire [1:0]smartconnect_0_M03_AXI_RRESP;
  wire smartconnect_0_M03_AXI_RVALID;
  wire [31:0]smartconnect_0_M03_AXI_WDATA;
  wire smartconnect_0_M03_AXI_WREADY;
  wire [3:0]smartconnect_0_M03_AXI_WSTRB;
  wire smartconnect_0_M03_AXI_WVALID;
  wire [17:0]smartconnect_0_M04_AXI_ARADDR;
  wire smartconnect_0_M04_AXI_ARREADY;
  wire smartconnect_0_M04_AXI_ARVALID;
  wire [17:0]smartconnect_0_M04_AXI_AWADDR;
  wire smartconnect_0_M04_AXI_AWREADY;
  wire smartconnect_0_M04_AXI_AWVALID;
  wire smartconnect_0_M04_AXI_BREADY;
  wire [1:0]smartconnect_0_M04_AXI_BRESP;
  wire smartconnect_0_M04_AXI_BVALID;
  wire [31:0]smartconnect_0_M04_AXI_RDATA;
  wire smartconnect_0_M04_AXI_RREADY;
  wire [1:0]smartconnect_0_M04_AXI_RRESP;
  wire smartconnect_0_M04_AXI_RVALID;
  wire [31:0]smartconnect_0_M04_AXI_WDATA;
  wire smartconnect_0_M04_AXI_WREADY;
  wire smartconnect_0_M04_AXI_WVALID;

  bd_system_CIPS_0_0 CIPS_0
       (.FPD_AXI_NOC_0_araddr(CIPS_0_FPD_AXI_NOC_0_ARADDR),
        .FPD_AXI_NOC_0_arburst(CIPS_0_FPD_AXI_NOC_0_ARBURST),
        .FPD_AXI_NOC_0_arcache(CIPS_0_FPD_AXI_NOC_0_ARCACHE),
        .FPD_AXI_NOC_0_arid(CIPS_0_FPD_AXI_NOC_0_ARID),
        .FPD_AXI_NOC_0_arlen(CIPS_0_FPD_AXI_NOC_0_ARLEN),
        .FPD_AXI_NOC_0_arlock(CIPS_0_FPD_AXI_NOC_0_ARLOCK),
        .FPD_AXI_NOC_0_arprot(CIPS_0_FPD_AXI_NOC_0_ARPROT),
        .FPD_AXI_NOC_0_arqos(CIPS_0_FPD_AXI_NOC_0_ARQOS),
        .FPD_AXI_NOC_0_arready(CIPS_0_FPD_AXI_NOC_0_ARREADY),
        .FPD_AXI_NOC_0_arsize(CIPS_0_FPD_AXI_NOC_0_ARSIZE),
        .FPD_AXI_NOC_0_aruser(CIPS_0_FPD_AXI_NOC_0_ARUSER),
        .FPD_AXI_NOC_0_arvalid(CIPS_0_FPD_AXI_NOC_0_ARVALID),
        .FPD_AXI_NOC_0_awaddr(CIPS_0_FPD_AXI_NOC_0_AWADDR),
        .FPD_AXI_NOC_0_awburst(CIPS_0_FPD_AXI_NOC_0_AWBURST),
        .FPD_AXI_NOC_0_awcache(CIPS_0_FPD_AXI_NOC_0_AWCACHE),
        .FPD_AXI_NOC_0_awid(CIPS_0_FPD_AXI_NOC_0_AWID),
        .FPD_AXI_NOC_0_awlen(CIPS_0_FPD_AXI_NOC_0_AWLEN),
        .FPD_AXI_NOC_0_awlock(CIPS_0_FPD_AXI_NOC_0_AWLOCK),
        .FPD_AXI_NOC_0_awprot(CIPS_0_FPD_AXI_NOC_0_AWPROT),
        .FPD_AXI_NOC_0_awqos(CIPS_0_FPD_AXI_NOC_0_AWQOS),
        .FPD_AXI_NOC_0_awready(CIPS_0_FPD_AXI_NOC_0_AWREADY),
        .FPD_AXI_NOC_0_awsize(CIPS_0_FPD_AXI_NOC_0_AWSIZE),
        .FPD_AXI_NOC_0_awuser(CIPS_0_FPD_AXI_NOC_0_AWUSER),
        .FPD_AXI_NOC_0_awvalid(CIPS_0_FPD_AXI_NOC_0_AWVALID),
        .FPD_AXI_NOC_0_bid(CIPS_0_FPD_AXI_NOC_0_BID),
        .FPD_AXI_NOC_0_bready(CIPS_0_FPD_AXI_NOC_0_BREADY),
        .FPD_AXI_NOC_0_bresp(CIPS_0_FPD_AXI_NOC_0_BRESP),
        .FPD_AXI_NOC_0_bvalid(CIPS_0_FPD_AXI_NOC_0_BVALID),
        .FPD_AXI_NOC_0_rdata(CIPS_0_FPD_AXI_NOC_0_RDATA),
        .FPD_AXI_NOC_0_rid(CIPS_0_FPD_AXI_NOC_0_RID),
        .FPD_AXI_NOC_0_rlast(CIPS_0_FPD_AXI_NOC_0_RLAST),
        .FPD_AXI_NOC_0_rready(CIPS_0_FPD_AXI_NOC_0_RREADY),
        .FPD_AXI_NOC_0_rresp(CIPS_0_FPD_AXI_NOC_0_RRESP),
        .FPD_AXI_NOC_0_rvalid(CIPS_0_FPD_AXI_NOC_0_RVALID),
        .FPD_AXI_NOC_0_wdata(CIPS_0_FPD_AXI_NOC_0_WDATA),
        .FPD_AXI_NOC_0_wlast(CIPS_0_FPD_AXI_NOC_0_WLAST),
        .FPD_AXI_NOC_0_wready(CIPS_0_FPD_AXI_NOC_0_WREADY),
        .FPD_AXI_NOC_0_wstrb(CIPS_0_FPD_AXI_NOC_0_WSTRB),
        .FPD_AXI_NOC_0_wvalid(CIPS_0_FPD_AXI_NOC_0_WVALID),
        .FPD_AXI_NOC_1_araddr(CIPS_0_FPD_AXI_NOC_1_ARADDR),
        .FPD_AXI_NOC_1_arburst(CIPS_0_FPD_AXI_NOC_1_ARBURST),
        .FPD_AXI_NOC_1_arcache(CIPS_0_FPD_AXI_NOC_1_ARCACHE),
        .FPD_AXI_NOC_1_arid(CIPS_0_FPD_AXI_NOC_1_ARID),
        .FPD_AXI_NOC_1_arlen(CIPS_0_FPD_AXI_NOC_1_ARLEN),
        .FPD_AXI_NOC_1_arlock(CIPS_0_FPD_AXI_NOC_1_ARLOCK),
        .FPD_AXI_NOC_1_arprot(CIPS_0_FPD_AXI_NOC_1_ARPROT),
        .FPD_AXI_NOC_1_arqos(CIPS_0_FPD_AXI_NOC_1_ARQOS),
        .FPD_AXI_NOC_1_arready(CIPS_0_FPD_AXI_NOC_1_ARREADY),
        .FPD_AXI_NOC_1_arsize(CIPS_0_FPD_AXI_NOC_1_ARSIZE),
        .FPD_AXI_NOC_1_aruser(CIPS_0_FPD_AXI_NOC_1_ARUSER),
        .FPD_AXI_NOC_1_arvalid(CIPS_0_FPD_AXI_NOC_1_ARVALID),
        .FPD_AXI_NOC_1_awaddr(CIPS_0_FPD_AXI_NOC_1_AWADDR),
        .FPD_AXI_NOC_1_awburst(CIPS_0_FPD_AXI_NOC_1_AWBURST),
        .FPD_AXI_NOC_1_awcache(CIPS_0_FPD_AXI_NOC_1_AWCACHE),
        .FPD_AXI_NOC_1_awid(CIPS_0_FPD_AXI_NOC_1_AWID),
        .FPD_AXI_NOC_1_awlen(CIPS_0_FPD_AXI_NOC_1_AWLEN),
        .FPD_AXI_NOC_1_awlock(CIPS_0_FPD_AXI_NOC_1_AWLOCK),
        .FPD_AXI_NOC_1_awprot(CIPS_0_FPD_AXI_NOC_1_AWPROT),
        .FPD_AXI_NOC_1_awqos(CIPS_0_FPD_AXI_NOC_1_AWQOS),
        .FPD_AXI_NOC_1_awready(CIPS_0_FPD_AXI_NOC_1_AWREADY),
        .FPD_AXI_NOC_1_awsize(CIPS_0_FPD_AXI_NOC_1_AWSIZE),
        .FPD_AXI_NOC_1_awuser(CIPS_0_FPD_AXI_NOC_1_AWUSER),
        .FPD_AXI_NOC_1_awvalid(CIPS_0_FPD_AXI_NOC_1_AWVALID),
        .FPD_AXI_NOC_1_bid(CIPS_0_FPD_AXI_NOC_1_BID),
        .FPD_AXI_NOC_1_bready(CIPS_0_FPD_AXI_NOC_1_BREADY),
        .FPD_AXI_NOC_1_bresp(CIPS_0_FPD_AXI_NOC_1_BRESP),
        .FPD_AXI_NOC_1_bvalid(CIPS_0_FPD_AXI_NOC_1_BVALID),
        .FPD_AXI_NOC_1_rdata(CIPS_0_FPD_AXI_NOC_1_RDATA),
        .FPD_AXI_NOC_1_rid(CIPS_0_FPD_AXI_NOC_1_RID),
        .FPD_AXI_NOC_1_rlast(CIPS_0_FPD_AXI_NOC_1_RLAST),
        .FPD_AXI_NOC_1_rready(CIPS_0_FPD_AXI_NOC_1_RREADY),
        .FPD_AXI_NOC_1_rresp(CIPS_0_FPD_AXI_NOC_1_RRESP),
        .FPD_AXI_NOC_1_rvalid(CIPS_0_FPD_AXI_NOC_1_RVALID),
        .FPD_AXI_NOC_1_wdata(CIPS_0_FPD_AXI_NOC_1_WDATA),
        .FPD_AXI_NOC_1_wlast(CIPS_0_FPD_AXI_NOC_1_WLAST),
        .FPD_AXI_NOC_1_wready(CIPS_0_FPD_AXI_NOC_1_WREADY),
        .FPD_AXI_NOC_1_wstrb(CIPS_0_FPD_AXI_NOC_1_WSTRB),
        .FPD_AXI_NOC_1_wvalid(CIPS_0_FPD_AXI_NOC_1_WVALID),
        .FPD_CCI_NOC_0_araddr(CIPS_0_FPD_CCI_NOC_0_ARADDR),
        .FPD_CCI_NOC_0_arburst(CIPS_0_FPD_CCI_NOC_0_ARBURST),
        .FPD_CCI_NOC_0_arcache(CIPS_0_FPD_CCI_NOC_0_ARCACHE),
        .FPD_CCI_NOC_0_arid(CIPS_0_FPD_CCI_NOC_0_ARID),
        .FPD_CCI_NOC_0_arlen(CIPS_0_FPD_CCI_NOC_0_ARLEN),
        .FPD_CCI_NOC_0_arlock(CIPS_0_FPD_CCI_NOC_0_ARLOCK),
        .FPD_CCI_NOC_0_arprot(CIPS_0_FPD_CCI_NOC_0_ARPROT),
        .FPD_CCI_NOC_0_arqos(CIPS_0_FPD_CCI_NOC_0_ARQOS),
        .FPD_CCI_NOC_0_arready(CIPS_0_FPD_CCI_NOC_0_ARREADY),
        .FPD_CCI_NOC_0_arsize(CIPS_0_FPD_CCI_NOC_0_ARSIZE),
        .FPD_CCI_NOC_0_aruser(CIPS_0_FPD_CCI_NOC_0_ARUSER),
        .FPD_CCI_NOC_0_arvalid(CIPS_0_FPD_CCI_NOC_0_ARVALID),
        .FPD_CCI_NOC_0_awaddr(CIPS_0_FPD_CCI_NOC_0_AWADDR),
        .FPD_CCI_NOC_0_awburst(CIPS_0_FPD_CCI_NOC_0_AWBURST),
        .FPD_CCI_NOC_0_awcache(CIPS_0_FPD_CCI_NOC_0_AWCACHE),
        .FPD_CCI_NOC_0_awid(CIPS_0_FPD_CCI_NOC_0_AWID),
        .FPD_CCI_NOC_0_awlen(CIPS_0_FPD_CCI_NOC_0_AWLEN),
        .FPD_CCI_NOC_0_awlock(CIPS_0_FPD_CCI_NOC_0_AWLOCK),
        .FPD_CCI_NOC_0_awprot(CIPS_0_FPD_CCI_NOC_0_AWPROT),
        .FPD_CCI_NOC_0_awqos(CIPS_0_FPD_CCI_NOC_0_AWQOS),
        .FPD_CCI_NOC_0_awready(CIPS_0_FPD_CCI_NOC_0_AWREADY),
        .FPD_CCI_NOC_0_awsize(CIPS_0_FPD_CCI_NOC_0_AWSIZE),
        .FPD_CCI_NOC_0_awuser(CIPS_0_FPD_CCI_NOC_0_AWUSER),
        .FPD_CCI_NOC_0_awvalid(CIPS_0_FPD_CCI_NOC_0_AWVALID),
        .FPD_CCI_NOC_0_bid(CIPS_0_FPD_CCI_NOC_0_BID),
        .FPD_CCI_NOC_0_bready(CIPS_0_FPD_CCI_NOC_0_BREADY),
        .FPD_CCI_NOC_0_bresp(CIPS_0_FPD_CCI_NOC_0_BRESP),
        .FPD_CCI_NOC_0_bvalid(CIPS_0_FPD_CCI_NOC_0_BVALID),
        .FPD_CCI_NOC_0_rdata(CIPS_0_FPD_CCI_NOC_0_RDATA),
        .FPD_CCI_NOC_0_rid(CIPS_0_FPD_CCI_NOC_0_RID),
        .FPD_CCI_NOC_0_rlast(CIPS_0_FPD_CCI_NOC_0_RLAST),
        .FPD_CCI_NOC_0_rready(CIPS_0_FPD_CCI_NOC_0_RREADY),
        .FPD_CCI_NOC_0_rresp(CIPS_0_FPD_CCI_NOC_0_RRESP),
        .FPD_CCI_NOC_0_rvalid(CIPS_0_FPD_CCI_NOC_0_RVALID),
        .FPD_CCI_NOC_0_wdata(CIPS_0_FPD_CCI_NOC_0_WDATA),
        .FPD_CCI_NOC_0_wlast(CIPS_0_FPD_CCI_NOC_0_WLAST),
        .FPD_CCI_NOC_0_wready(CIPS_0_FPD_CCI_NOC_0_WREADY),
        .FPD_CCI_NOC_0_wstrb(CIPS_0_FPD_CCI_NOC_0_WSTRB),
        .FPD_CCI_NOC_0_wuser(CIPS_0_FPD_CCI_NOC_0_WUSER),
        .FPD_CCI_NOC_0_wvalid(CIPS_0_FPD_CCI_NOC_0_WVALID),
        .FPD_CCI_NOC_1_araddr(CIPS_0_FPD_CCI_NOC_1_ARADDR),
        .FPD_CCI_NOC_1_arburst(CIPS_0_FPD_CCI_NOC_1_ARBURST),
        .FPD_CCI_NOC_1_arcache(CIPS_0_FPD_CCI_NOC_1_ARCACHE),
        .FPD_CCI_NOC_1_arid(CIPS_0_FPD_CCI_NOC_1_ARID),
        .FPD_CCI_NOC_1_arlen(CIPS_0_FPD_CCI_NOC_1_ARLEN),
        .FPD_CCI_NOC_1_arlock(CIPS_0_FPD_CCI_NOC_1_ARLOCK),
        .FPD_CCI_NOC_1_arprot(CIPS_0_FPD_CCI_NOC_1_ARPROT),
        .FPD_CCI_NOC_1_arqos(CIPS_0_FPD_CCI_NOC_1_ARQOS),
        .FPD_CCI_NOC_1_arready(CIPS_0_FPD_CCI_NOC_1_ARREADY),
        .FPD_CCI_NOC_1_arsize(CIPS_0_FPD_CCI_NOC_1_ARSIZE),
        .FPD_CCI_NOC_1_aruser(CIPS_0_FPD_CCI_NOC_1_ARUSER),
        .FPD_CCI_NOC_1_arvalid(CIPS_0_FPD_CCI_NOC_1_ARVALID),
        .FPD_CCI_NOC_1_awaddr(CIPS_0_FPD_CCI_NOC_1_AWADDR),
        .FPD_CCI_NOC_1_awburst(CIPS_0_FPD_CCI_NOC_1_AWBURST),
        .FPD_CCI_NOC_1_awcache(CIPS_0_FPD_CCI_NOC_1_AWCACHE),
        .FPD_CCI_NOC_1_awid(CIPS_0_FPD_CCI_NOC_1_AWID),
        .FPD_CCI_NOC_1_awlen(CIPS_0_FPD_CCI_NOC_1_AWLEN),
        .FPD_CCI_NOC_1_awlock(CIPS_0_FPD_CCI_NOC_1_AWLOCK),
        .FPD_CCI_NOC_1_awprot(CIPS_0_FPD_CCI_NOC_1_AWPROT),
        .FPD_CCI_NOC_1_awqos(CIPS_0_FPD_CCI_NOC_1_AWQOS),
        .FPD_CCI_NOC_1_awready(CIPS_0_FPD_CCI_NOC_1_AWREADY),
        .FPD_CCI_NOC_1_awsize(CIPS_0_FPD_CCI_NOC_1_AWSIZE),
        .FPD_CCI_NOC_1_awuser(CIPS_0_FPD_CCI_NOC_1_AWUSER),
        .FPD_CCI_NOC_1_awvalid(CIPS_0_FPD_CCI_NOC_1_AWVALID),
        .FPD_CCI_NOC_1_bid(CIPS_0_FPD_CCI_NOC_1_BID),
        .FPD_CCI_NOC_1_bready(CIPS_0_FPD_CCI_NOC_1_BREADY),
        .FPD_CCI_NOC_1_bresp(CIPS_0_FPD_CCI_NOC_1_BRESP),
        .FPD_CCI_NOC_1_bvalid(CIPS_0_FPD_CCI_NOC_1_BVALID),
        .FPD_CCI_NOC_1_rdata(CIPS_0_FPD_CCI_NOC_1_RDATA),
        .FPD_CCI_NOC_1_rid(CIPS_0_FPD_CCI_NOC_1_RID),
        .FPD_CCI_NOC_1_rlast(CIPS_0_FPD_CCI_NOC_1_RLAST),
        .FPD_CCI_NOC_1_rready(CIPS_0_FPD_CCI_NOC_1_RREADY),
        .FPD_CCI_NOC_1_rresp(CIPS_0_FPD_CCI_NOC_1_RRESP),
        .FPD_CCI_NOC_1_rvalid(CIPS_0_FPD_CCI_NOC_1_RVALID),
        .FPD_CCI_NOC_1_wdata(CIPS_0_FPD_CCI_NOC_1_WDATA),
        .FPD_CCI_NOC_1_wlast(CIPS_0_FPD_CCI_NOC_1_WLAST),
        .FPD_CCI_NOC_1_wready(CIPS_0_FPD_CCI_NOC_1_WREADY),
        .FPD_CCI_NOC_1_wstrb(CIPS_0_FPD_CCI_NOC_1_WSTRB),
        .FPD_CCI_NOC_1_wuser(CIPS_0_FPD_CCI_NOC_1_WUSER),
        .FPD_CCI_NOC_1_wvalid(CIPS_0_FPD_CCI_NOC_1_WVALID),
        .FPD_CCI_NOC_2_araddr(CIPS_0_FPD_CCI_NOC_2_ARADDR),
        .FPD_CCI_NOC_2_arburst(CIPS_0_FPD_CCI_NOC_2_ARBURST),
        .FPD_CCI_NOC_2_arcache(CIPS_0_FPD_CCI_NOC_2_ARCACHE),
        .FPD_CCI_NOC_2_arid(CIPS_0_FPD_CCI_NOC_2_ARID),
        .FPD_CCI_NOC_2_arlen(CIPS_0_FPD_CCI_NOC_2_ARLEN),
        .FPD_CCI_NOC_2_arlock(CIPS_0_FPD_CCI_NOC_2_ARLOCK),
        .FPD_CCI_NOC_2_arprot(CIPS_0_FPD_CCI_NOC_2_ARPROT),
        .FPD_CCI_NOC_2_arqos(CIPS_0_FPD_CCI_NOC_2_ARQOS),
        .FPD_CCI_NOC_2_arready(CIPS_0_FPD_CCI_NOC_2_ARREADY),
        .FPD_CCI_NOC_2_arsize(CIPS_0_FPD_CCI_NOC_2_ARSIZE),
        .FPD_CCI_NOC_2_aruser(CIPS_0_FPD_CCI_NOC_2_ARUSER),
        .FPD_CCI_NOC_2_arvalid(CIPS_0_FPD_CCI_NOC_2_ARVALID),
        .FPD_CCI_NOC_2_awaddr(CIPS_0_FPD_CCI_NOC_2_AWADDR),
        .FPD_CCI_NOC_2_awburst(CIPS_0_FPD_CCI_NOC_2_AWBURST),
        .FPD_CCI_NOC_2_awcache(CIPS_0_FPD_CCI_NOC_2_AWCACHE),
        .FPD_CCI_NOC_2_awid(CIPS_0_FPD_CCI_NOC_2_AWID),
        .FPD_CCI_NOC_2_awlen(CIPS_0_FPD_CCI_NOC_2_AWLEN),
        .FPD_CCI_NOC_2_awlock(CIPS_0_FPD_CCI_NOC_2_AWLOCK),
        .FPD_CCI_NOC_2_awprot(CIPS_0_FPD_CCI_NOC_2_AWPROT),
        .FPD_CCI_NOC_2_awqos(CIPS_0_FPD_CCI_NOC_2_AWQOS),
        .FPD_CCI_NOC_2_awready(CIPS_0_FPD_CCI_NOC_2_AWREADY),
        .FPD_CCI_NOC_2_awsize(CIPS_0_FPD_CCI_NOC_2_AWSIZE),
        .FPD_CCI_NOC_2_awuser(CIPS_0_FPD_CCI_NOC_2_AWUSER),
        .FPD_CCI_NOC_2_awvalid(CIPS_0_FPD_CCI_NOC_2_AWVALID),
        .FPD_CCI_NOC_2_bid(CIPS_0_FPD_CCI_NOC_2_BID),
        .FPD_CCI_NOC_2_bready(CIPS_0_FPD_CCI_NOC_2_BREADY),
        .FPD_CCI_NOC_2_bresp(CIPS_0_FPD_CCI_NOC_2_BRESP),
        .FPD_CCI_NOC_2_bvalid(CIPS_0_FPD_CCI_NOC_2_BVALID),
        .FPD_CCI_NOC_2_rdata(CIPS_0_FPD_CCI_NOC_2_RDATA),
        .FPD_CCI_NOC_2_rid(CIPS_0_FPD_CCI_NOC_2_RID),
        .FPD_CCI_NOC_2_rlast(CIPS_0_FPD_CCI_NOC_2_RLAST),
        .FPD_CCI_NOC_2_rready(CIPS_0_FPD_CCI_NOC_2_RREADY),
        .FPD_CCI_NOC_2_rresp(CIPS_0_FPD_CCI_NOC_2_RRESP),
        .FPD_CCI_NOC_2_rvalid(CIPS_0_FPD_CCI_NOC_2_RVALID),
        .FPD_CCI_NOC_2_wdata(CIPS_0_FPD_CCI_NOC_2_WDATA),
        .FPD_CCI_NOC_2_wlast(CIPS_0_FPD_CCI_NOC_2_WLAST),
        .FPD_CCI_NOC_2_wready(CIPS_0_FPD_CCI_NOC_2_WREADY),
        .FPD_CCI_NOC_2_wstrb(CIPS_0_FPD_CCI_NOC_2_WSTRB),
        .FPD_CCI_NOC_2_wuser(CIPS_0_FPD_CCI_NOC_2_WUSER),
        .FPD_CCI_NOC_2_wvalid(CIPS_0_FPD_CCI_NOC_2_WVALID),
        .FPD_CCI_NOC_3_araddr(CIPS_0_FPD_CCI_NOC_3_ARADDR),
        .FPD_CCI_NOC_3_arburst(CIPS_0_FPD_CCI_NOC_3_ARBURST),
        .FPD_CCI_NOC_3_arcache(CIPS_0_FPD_CCI_NOC_3_ARCACHE),
        .FPD_CCI_NOC_3_arid(CIPS_0_FPD_CCI_NOC_3_ARID),
        .FPD_CCI_NOC_3_arlen(CIPS_0_FPD_CCI_NOC_3_ARLEN),
        .FPD_CCI_NOC_3_arlock(CIPS_0_FPD_CCI_NOC_3_ARLOCK),
        .FPD_CCI_NOC_3_arprot(CIPS_0_FPD_CCI_NOC_3_ARPROT),
        .FPD_CCI_NOC_3_arqos(CIPS_0_FPD_CCI_NOC_3_ARQOS),
        .FPD_CCI_NOC_3_arready(CIPS_0_FPD_CCI_NOC_3_ARREADY),
        .FPD_CCI_NOC_3_arsize(CIPS_0_FPD_CCI_NOC_3_ARSIZE),
        .FPD_CCI_NOC_3_aruser(CIPS_0_FPD_CCI_NOC_3_ARUSER),
        .FPD_CCI_NOC_3_arvalid(CIPS_0_FPD_CCI_NOC_3_ARVALID),
        .FPD_CCI_NOC_3_awaddr(CIPS_0_FPD_CCI_NOC_3_AWADDR),
        .FPD_CCI_NOC_3_awburst(CIPS_0_FPD_CCI_NOC_3_AWBURST),
        .FPD_CCI_NOC_3_awcache(CIPS_0_FPD_CCI_NOC_3_AWCACHE),
        .FPD_CCI_NOC_3_awid(CIPS_0_FPD_CCI_NOC_3_AWID),
        .FPD_CCI_NOC_3_awlen(CIPS_0_FPD_CCI_NOC_3_AWLEN),
        .FPD_CCI_NOC_3_awlock(CIPS_0_FPD_CCI_NOC_3_AWLOCK),
        .FPD_CCI_NOC_3_awprot(CIPS_0_FPD_CCI_NOC_3_AWPROT),
        .FPD_CCI_NOC_3_awqos(CIPS_0_FPD_CCI_NOC_3_AWQOS),
        .FPD_CCI_NOC_3_awready(CIPS_0_FPD_CCI_NOC_3_AWREADY),
        .FPD_CCI_NOC_3_awsize(CIPS_0_FPD_CCI_NOC_3_AWSIZE),
        .FPD_CCI_NOC_3_awuser(CIPS_0_FPD_CCI_NOC_3_AWUSER),
        .FPD_CCI_NOC_3_awvalid(CIPS_0_FPD_CCI_NOC_3_AWVALID),
        .FPD_CCI_NOC_3_bid(CIPS_0_FPD_CCI_NOC_3_BID),
        .FPD_CCI_NOC_3_bready(CIPS_0_FPD_CCI_NOC_3_BREADY),
        .FPD_CCI_NOC_3_bresp(CIPS_0_FPD_CCI_NOC_3_BRESP),
        .FPD_CCI_NOC_3_bvalid(CIPS_0_FPD_CCI_NOC_3_BVALID),
        .FPD_CCI_NOC_3_rdata(CIPS_0_FPD_CCI_NOC_3_RDATA),
        .FPD_CCI_NOC_3_rid(CIPS_0_FPD_CCI_NOC_3_RID),
        .FPD_CCI_NOC_3_rlast(CIPS_0_FPD_CCI_NOC_3_RLAST),
        .FPD_CCI_NOC_3_rready(CIPS_0_FPD_CCI_NOC_3_RREADY),
        .FPD_CCI_NOC_3_rresp(CIPS_0_FPD_CCI_NOC_3_RRESP),
        .FPD_CCI_NOC_3_rvalid(CIPS_0_FPD_CCI_NOC_3_RVALID),
        .FPD_CCI_NOC_3_wdata(CIPS_0_FPD_CCI_NOC_3_WDATA),
        .FPD_CCI_NOC_3_wlast(CIPS_0_FPD_CCI_NOC_3_WLAST),
        .FPD_CCI_NOC_3_wready(CIPS_0_FPD_CCI_NOC_3_WREADY),
        .FPD_CCI_NOC_3_wstrb(CIPS_0_FPD_CCI_NOC_3_WSTRB),
        .FPD_CCI_NOC_3_wuser(CIPS_0_FPD_CCI_NOC_3_WUSER),
        .FPD_CCI_NOC_3_wvalid(CIPS_0_FPD_CCI_NOC_3_WVALID),
        .LPD_AXI_NOC_0_araddr(CIPS_0_LPD_AXI_NOC_0_ARADDR),
        .LPD_AXI_NOC_0_arburst(CIPS_0_LPD_AXI_NOC_0_ARBURST),
        .LPD_AXI_NOC_0_arcache(CIPS_0_LPD_AXI_NOC_0_ARCACHE),
        .LPD_AXI_NOC_0_arid(CIPS_0_LPD_AXI_NOC_0_ARID),
        .LPD_AXI_NOC_0_arlen(CIPS_0_LPD_AXI_NOC_0_ARLEN),
        .LPD_AXI_NOC_0_arlock(CIPS_0_LPD_AXI_NOC_0_ARLOCK),
        .LPD_AXI_NOC_0_arprot(CIPS_0_LPD_AXI_NOC_0_ARPROT),
        .LPD_AXI_NOC_0_arqos(CIPS_0_LPD_AXI_NOC_0_ARQOS),
        .LPD_AXI_NOC_0_arready(CIPS_0_LPD_AXI_NOC_0_ARREADY),
        .LPD_AXI_NOC_0_arsize(CIPS_0_LPD_AXI_NOC_0_ARSIZE),
        .LPD_AXI_NOC_0_aruser(CIPS_0_LPD_AXI_NOC_0_ARUSER),
        .LPD_AXI_NOC_0_arvalid(CIPS_0_LPD_AXI_NOC_0_ARVALID),
        .LPD_AXI_NOC_0_awaddr(CIPS_0_LPD_AXI_NOC_0_AWADDR),
        .LPD_AXI_NOC_0_awburst(CIPS_0_LPD_AXI_NOC_0_AWBURST),
        .LPD_AXI_NOC_0_awcache(CIPS_0_LPD_AXI_NOC_0_AWCACHE),
        .LPD_AXI_NOC_0_awid(CIPS_0_LPD_AXI_NOC_0_AWID),
        .LPD_AXI_NOC_0_awlen(CIPS_0_LPD_AXI_NOC_0_AWLEN),
        .LPD_AXI_NOC_0_awlock(CIPS_0_LPD_AXI_NOC_0_AWLOCK),
        .LPD_AXI_NOC_0_awprot(CIPS_0_LPD_AXI_NOC_0_AWPROT),
        .LPD_AXI_NOC_0_awqos(CIPS_0_LPD_AXI_NOC_0_AWQOS),
        .LPD_AXI_NOC_0_awready(CIPS_0_LPD_AXI_NOC_0_AWREADY),
        .LPD_AXI_NOC_0_awsize(CIPS_0_LPD_AXI_NOC_0_AWSIZE),
        .LPD_AXI_NOC_0_awuser(CIPS_0_LPD_AXI_NOC_0_AWUSER),
        .LPD_AXI_NOC_0_awvalid(CIPS_0_LPD_AXI_NOC_0_AWVALID),
        .LPD_AXI_NOC_0_bid(CIPS_0_LPD_AXI_NOC_0_BID),
        .LPD_AXI_NOC_0_bready(CIPS_0_LPD_AXI_NOC_0_BREADY),
        .LPD_AXI_NOC_0_bresp(CIPS_0_LPD_AXI_NOC_0_BRESP),
        .LPD_AXI_NOC_0_bvalid(CIPS_0_LPD_AXI_NOC_0_BVALID),
        .LPD_AXI_NOC_0_rdata(CIPS_0_LPD_AXI_NOC_0_RDATA),
        .LPD_AXI_NOC_0_rid(CIPS_0_LPD_AXI_NOC_0_RID),
        .LPD_AXI_NOC_0_rlast(CIPS_0_LPD_AXI_NOC_0_RLAST),
        .LPD_AXI_NOC_0_rready(CIPS_0_LPD_AXI_NOC_0_RREADY),
        .LPD_AXI_NOC_0_rresp(CIPS_0_LPD_AXI_NOC_0_RRESP),
        .LPD_AXI_NOC_0_rvalid(CIPS_0_LPD_AXI_NOC_0_RVALID),
        .LPD_AXI_NOC_0_wdata(CIPS_0_LPD_AXI_NOC_0_WDATA),
        .LPD_AXI_NOC_0_wlast(CIPS_0_LPD_AXI_NOC_0_WLAST),
        .LPD_AXI_NOC_0_wready(CIPS_0_LPD_AXI_NOC_0_WREADY),
        .LPD_AXI_NOC_0_wstrb(CIPS_0_LPD_AXI_NOC_0_WSTRB),
        .LPD_AXI_NOC_0_wvalid(CIPS_0_LPD_AXI_NOC_0_WVALID),
        .M_AXI_FPD_araddr(CIPS_0_M_AXI_FPD_ARADDR),
        .M_AXI_FPD_arburst(CIPS_0_M_AXI_FPD_ARBURST),
        .M_AXI_FPD_arcache(CIPS_0_M_AXI_FPD_ARCACHE),
        .M_AXI_FPD_arid(CIPS_0_M_AXI_FPD_ARID),
        .M_AXI_FPD_arlen(CIPS_0_M_AXI_FPD_ARLEN),
        .M_AXI_FPD_arlock(CIPS_0_M_AXI_FPD_ARLOCK),
        .M_AXI_FPD_arprot(CIPS_0_M_AXI_FPD_ARPROT),
        .M_AXI_FPD_arqos(CIPS_0_M_AXI_FPD_ARQOS),
        .M_AXI_FPD_arready(CIPS_0_M_AXI_FPD_ARREADY),
        .M_AXI_FPD_arsize(CIPS_0_M_AXI_FPD_ARSIZE),
        .M_AXI_FPD_aruser(CIPS_0_M_AXI_FPD_ARUSER),
        .M_AXI_FPD_arvalid(CIPS_0_M_AXI_FPD_ARVALID),
        .M_AXI_FPD_awaddr(CIPS_0_M_AXI_FPD_AWADDR),
        .M_AXI_FPD_awburst(CIPS_0_M_AXI_FPD_AWBURST),
        .M_AXI_FPD_awcache(CIPS_0_M_AXI_FPD_AWCACHE),
        .M_AXI_FPD_awid(CIPS_0_M_AXI_FPD_AWID),
        .M_AXI_FPD_awlen(CIPS_0_M_AXI_FPD_AWLEN),
        .M_AXI_FPD_awlock(CIPS_0_M_AXI_FPD_AWLOCK),
        .M_AXI_FPD_awprot(CIPS_0_M_AXI_FPD_AWPROT),
        .M_AXI_FPD_awqos(CIPS_0_M_AXI_FPD_AWQOS),
        .M_AXI_FPD_awready(CIPS_0_M_AXI_FPD_AWREADY),
        .M_AXI_FPD_awsize(CIPS_0_M_AXI_FPD_AWSIZE),
        .M_AXI_FPD_awuser(CIPS_0_M_AXI_FPD_AWUSER),
        .M_AXI_FPD_awvalid(CIPS_0_M_AXI_FPD_AWVALID),
        .M_AXI_FPD_bid(CIPS_0_M_AXI_FPD_BID),
        .M_AXI_FPD_bready(CIPS_0_M_AXI_FPD_BREADY),
        .M_AXI_FPD_bresp(CIPS_0_M_AXI_FPD_BRESP),
        .M_AXI_FPD_bvalid(CIPS_0_M_AXI_FPD_BVALID),
        .M_AXI_FPD_rdata(CIPS_0_M_AXI_FPD_RDATA),
        .M_AXI_FPD_rid(CIPS_0_M_AXI_FPD_RID),
        .M_AXI_FPD_rlast(CIPS_0_M_AXI_FPD_RLAST),
        .M_AXI_FPD_rready(CIPS_0_M_AXI_FPD_RREADY),
        .M_AXI_FPD_rresp(CIPS_0_M_AXI_FPD_RRESP),
        .M_AXI_FPD_rvalid(CIPS_0_M_AXI_FPD_RVALID),
        .M_AXI_FPD_wdata(CIPS_0_M_AXI_FPD_WDATA),
        .M_AXI_FPD_wlast(CIPS_0_M_AXI_FPD_WLAST),
        .M_AXI_FPD_wready(CIPS_0_M_AXI_FPD_WREADY),
        .M_AXI_FPD_wstrb(CIPS_0_M_AXI_FPD_WSTRB),
        .M_AXI_FPD_wvalid(CIPS_0_M_AXI_FPD_WVALID),
        .PMC_NOC_AXI_0_araddr(CIPS_0_PMC_NOC_AXI_0_ARADDR),
        .PMC_NOC_AXI_0_arburst(CIPS_0_PMC_NOC_AXI_0_ARBURST),
        .PMC_NOC_AXI_0_arcache(CIPS_0_PMC_NOC_AXI_0_ARCACHE),
        .PMC_NOC_AXI_0_arid(CIPS_0_PMC_NOC_AXI_0_ARID),
        .PMC_NOC_AXI_0_arlen(CIPS_0_PMC_NOC_AXI_0_ARLEN),
        .PMC_NOC_AXI_0_arlock(CIPS_0_PMC_NOC_AXI_0_ARLOCK),
        .PMC_NOC_AXI_0_arprot(CIPS_0_PMC_NOC_AXI_0_ARPROT),
        .PMC_NOC_AXI_0_arqos(CIPS_0_PMC_NOC_AXI_0_ARQOS),
        .PMC_NOC_AXI_0_arready(CIPS_0_PMC_NOC_AXI_0_ARREADY),
        .PMC_NOC_AXI_0_arregion(CIPS_0_PMC_NOC_AXI_0_ARREGION),
        .PMC_NOC_AXI_0_arsize(CIPS_0_PMC_NOC_AXI_0_ARSIZE),
        .PMC_NOC_AXI_0_aruser(CIPS_0_PMC_NOC_AXI_0_ARUSER),
        .PMC_NOC_AXI_0_arvalid(CIPS_0_PMC_NOC_AXI_0_ARVALID),
        .PMC_NOC_AXI_0_awaddr(CIPS_0_PMC_NOC_AXI_0_AWADDR),
        .PMC_NOC_AXI_0_awburst(CIPS_0_PMC_NOC_AXI_0_AWBURST),
        .PMC_NOC_AXI_0_awcache(CIPS_0_PMC_NOC_AXI_0_AWCACHE),
        .PMC_NOC_AXI_0_awid(CIPS_0_PMC_NOC_AXI_0_AWID),
        .PMC_NOC_AXI_0_awlen(CIPS_0_PMC_NOC_AXI_0_AWLEN),
        .PMC_NOC_AXI_0_awlock(CIPS_0_PMC_NOC_AXI_0_AWLOCK),
        .PMC_NOC_AXI_0_awprot(CIPS_0_PMC_NOC_AXI_0_AWPROT),
        .PMC_NOC_AXI_0_awqos(CIPS_0_PMC_NOC_AXI_0_AWQOS),
        .PMC_NOC_AXI_0_awready(CIPS_0_PMC_NOC_AXI_0_AWREADY),
        .PMC_NOC_AXI_0_awregion(CIPS_0_PMC_NOC_AXI_0_AWREGION),
        .PMC_NOC_AXI_0_awsize(CIPS_0_PMC_NOC_AXI_0_AWSIZE),
        .PMC_NOC_AXI_0_awuser(CIPS_0_PMC_NOC_AXI_0_AWUSER),
        .PMC_NOC_AXI_0_awvalid(CIPS_0_PMC_NOC_AXI_0_AWVALID),
        .PMC_NOC_AXI_0_bid(CIPS_0_PMC_NOC_AXI_0_BID),
        .PMC_NOC_AXI_0_bready(CIPS_0_PMC_NOC_AXI_0_BREADY),
        .PMC_NOC_AXI_0_bresp(CIPS_0_PMC_NOC_AXI_0_BRESP),
        .PMC_NOC_AXI_0_buser(CIPS_0_PMC_NOC_AXI_0_BUSER),
        .PMC_NOC_AXI_0_bvalid(CIPS_0_PMC_NOC_AXI_0_BVALID),
        .PMC_NOC_AXI_0_rdata(CIPS_0_PMC_NOC_AXI_0_RDATA),
        .PMC_NOC_AXI_0_rid(CIPS_0_PMC_NOC_AXI_0_RID),
        .PMC_NOC_AXI_0_rlast(CIPS_0_PMC_NOC_AXI_0_RLAST),
        .PMC_NOC_AXI_0_rready(CIPS_0_PMC_NOC_AXI_0_RREADY),
        .PMC_NOC_AXI_0_rresp(CIPS_0_PMC_NOC_AXI_0_RRESP),
        .PMC_NOC_AXI_0_ruser(CIPS_0_PMC_NOC_AXI_0_RUSER),
        .PMC_NOC_AXI_0_rvalid(CIPS_0_PMC_NOC_AXI_0_RVALID),
        .PMC_NOC_AXI_0_wdata(CIPS_0_PMC_NOC_AXI_0_WDATA),
        .PMC_NOC_AXI_0_wlast(CIPS_0_PMC_NOC_AXI_0_WLAST),
        .PMC_NOC_AXI_0_wready(CIPS_0_PMC_NOC_AXI_0_WREADY),
        .PMC_NOC_AXI_0_wstrb(CIPS_0_PMC_NOC_AXI_0_WSTRB),
        .PMC_NOC_AXI_0_wuser(CIPS_0_PMC_NOC_AXI_0_WUSER),
        .PMC_NOC_AXI_0_wvalid(CIPS_0_PMC_NOC_AXI_0_WVALID),
        .fpd_axi_noc_axi0_clk(CIPS_0_fpd_axi_noc_axi0_clk),
        .fpd_axi_noc_axi1_clk(CIPS_0_fpd_axi_noc_axi1_clk),
        .fpd_cci_noc_axi0_clk(CIPS_0_fpd_cci_noc_axi0_clk),
        .fpd_cci_noc_axi1_clk(CIPS_0_fpd_cci_noc_axi1_clk),
        .fpd_cci_noc_axi2_clk(CIPS_0_fpd_cci_noc_axi2_clk),
        .fpd_cci_noc_axi3_clk(CIPS_0_fpd_cci_noc_axi3_clk),
        .lpd_axi_noc_clk(CIPS_0_lpd_axi_noc_clk),
        .m_axi_fpd_aclk(clk_wizard_0_clk_out1),
        .pl0_ref_clk(CIPS_0_pl_clk0),
        .pl0_resetn(CIPS_0_pl_resetn1),
        .pl_ps_irq0(axi_intc_0_irq),
        .pmc_axi_noc_axi0_clk(CIPS_0_pmc_axi_noc_axi0_clk));
  Serdes1_imp_1CPGOFP Serdes1
       (.AXI_LITE_araddr(smartconnect_0_M01_AXI_ARADDR),
        .AXI_LITE_arready(smartconnect_0_M01_AXI_ARREADY),
        .AXI_LITE_arvalid(smartconnect_0_M01_AXI_ARVALID),
        .AXI_LITE_awaddr(smartconnect_0_M01_AXI_AWADDR),
        .AXI_LITE_awready(smartconnect_0_M01_AXI_AWREADY),
        .AXI_LITE_awvalid(smartconnect_0_M01_AXI_AWVALID),
        .AXI_LITE_bready(smartconnect_0_M01_AXI_BREADY),
        .AXI_LITE_bresp(smartconnect_0_M01_AXI_BRESP),
        .AXI_LITE_bvalid(smartconnect_0_M01_AXI_BVALID),
        .AXI_LITE_rdata(smartconnect_0_M01_AXI_RDATA),
        .AXI_LITE_rready(smartconnect_0_M01_AXI_RREADY),
        .AXI_LITE_rresp(smartconnect_0_M01_AXI_RRESP),
        .AXI_LITE_rvalid(smartconnect_0_M01_AXI_RVALID),
        .AXI_LITE_wdata(smartconnect_0_M01_AXI_WDATA),
        .AXI_LITE_wready(smartconnect_0_M01_AXI_WREADY),
        .AXI_LITE_wvalid(smartconnect_0_M01_AXI_WVALID),
        .Bank_GTY_REFCLK_clk_n(Bank106_GT_REFCLK_clk_n),
        .Bank_GTY_REFCLK_clk_p(Bank106_GT_REFCLK_clk_p),
        .bank_GTY_Serial_grx_n(bank106_GT_Serial_grx_n),
        .bank_GTY_Serial_grx_p(bank106_GT_Serial_grx_p),
        .bank_GTY_Serial_gtx_n(bank106_GT_Serial_gtx_n),
        .bank_GTY_Serial_gtx_p(bank106_GT_Serial_gtx_p),
        .s_axi_lite_clk(clk_wizard_0_clk_out1));
  Serdes2_imp_J2LPRQ Serdes2
       (.AXI_LITE_araddr(smartconnect_0_M04_AXI_ARADDR),
        .AXI_LITE_arready(smartconnect_0_M04_AXI_ARREADY),
        .AXI_LITE_arvalid(smartconnect_0_M04_AXI_ARVALID),
        .AXI_LITE_awaddr(smartconnect_0_M04_AXI_AWADDR),
        .AXI_LITE_awready(smartconnect_0_M04_AXI_AWREADY),
        .AXI_LITE_awvalid(smartconnect_0_M04_AXI_AWVALID),
        .AXI_LITE_bready(smartconnect_0_M04_AXI_BREADY),
        .AXI_LITE_bresp(smartconnect_0_M04_AXI_BRESP),
        .AXI_LITE_bvalid(smartconnect_0_M04_AXI_BVALID),
        .AXI_LITE_rdata(smartconnect_0_M04_AXI_RDATA),
        .AXI_LITE_rready(smartconnect_0_M04_AXI_RREADY),
        .AXI_LITE_rresp(smartconnect_0_M04_AXI_RRESP),
        .AXI_LITE_rvalid(smartconnect_0_M04_AXI_RVALID),
        .AXI_LITE_wdata(smartconnect_0_M04_AXI_WDATA),
        .AXI_LITE_wready(smartconnect_0_M04_AXI_WREADY),
        .AXI_LITE_wvalid(smartconnect_0_M04_AXI_WVALID),
        .Bank106_GT_REFCLK_clk_n(Bank200_GT_REFCLK_clk_n),
        .Bank106_GT_REFCLK_clk_p(Bank200_GT_REFCLK_clk_p),
        .bank106_GT_Serial_grx_n(bank200_GT_Serial_grx_n),
        .bank106_GT_Serial_grx_p(bank200_GT_Serial_grx_p),
        .bank106_GT_Serial_gtx_n(bank200_GT_Serial_gtx_n),
        .bank106_GT_Serial_gtx_p(bank200_GT_Serial_gtx_p),
        .s_axi_lite_clk(clk_wizard_0_clk_out1));
  Serdes3_imp_1BL0AYW Serdes3
       (.Bank206_GT_REFCLK_clk_n(Bank206_GT_REFCLK_clk_n),
        .Bank206_GT_REFCLK_clk_p(Bank206_GT_REFCLK_clk_p),
        .bank206_GT_Serial_grx_n(bank206_GT_Serial_grx_n),
        .bank206_GT_Serial_grx_p(bank206_GT_Serial_grx_p),
        .bank206_GT_Serial_gtx_n(bank206_GT_Serial_gtx_n),
        .bank206_GT_Serial_gtx_p(bank206_GT_Serial_gtx_p),
        .freerun_clk(clk_wizard_0_clk_out1),
        .rst_in(proc_sys_reset_0_peripheral_aresetn));
  bd_system_axi_gpio_0_0 axi_gpio_0
       (.gpio_io_i(PL_GPIO_tri_i),
        .gpio_io_o(PL_GPIO_tri_o),
        .gpio_io_t(PL_GPIO_tri_t),
        .s_axi_aclk(clk_wizard_0_clk_out1),
        .s_axi_araddr(smartconnect_0_M02_AXI_ARADDR),
        .s_axi_aresetn(proc_sys_reset_0_peripheral_aresetn),
        .s_axi_arready(smartconnect_0_M02_AXI_ARREADY),
        .s_axi_arvalid(smartconnect_0_M02_AXI_ARVALID),
        .s_axi_awaddr(smartconnect_0_M02_AXI_AWADDR),
        .s_axi_awready(smartconnect_0_M02_AXI_AWREADY),
        .s_axi_awvalid(smartconnect_0_M02_AXI_AWVALID),
        .s_axi_bready(smartconnect_0_M02_AXI_BREADY),
        .s_axi_bresp(smartconnect_0_M02_AXI_BRESP),
        .s_axi_bvalid(smartconnect_0_M02_AXI_BVALID),
        .s_axi_rdata(smartconnect_0_M02_AXI_RDATA),
        .s_axi_rready(smartconnect_0_M02_AXI_RREADY),
        .s_axi_rresp(smartconnect_0_M02_AXI_RRESP),
        .s_axi_rvalid(smartconnect_0_M02_AXI_RVALID),
        .s_axi_wdata(smartconnect_0_M02_AXI_WDATA),
        .s_axi_wready(smartconnect_0_M02_AXI_WREADY),
        .s_axi_wstrb(smartconnect_0_M02_AXI_WSTRB),
        .s_axi_wvalid(smartconnect_0_M02_AXI_WVALID));
  bd_system_axi_intc_0_0 axi_intc_0
       (.intr(axi_uartlite_0_interrupt),
        .irq(axi_intc_0_irq),
        .s_axi_aclk(clk_wizard_0_clk_out1),
        .s_axi_araddr(smartconnect_0_M00_AXI_ARADDR),
        .s_axi_aresetn(proc_sys_reset_0_peripheral_aresetn),
        .s_axi_arready(smartconnect_0_M00_AXI_ARREADY),
        .s_axi_arvalid(smartconnect_0_M00_AXI_ARVALID),
        .s_axi_awaddr(smartconnect_0_M00_AXI_AWADDR),
        .s_axi_awready(smartconnect_0_M00_AXI_AWREADY),
        .s_axi_awvalid(smartconnect_0_M00_AXI_AWVALID),
        .s_axi_bready(smartconnect_0_M00_AXI_BREADY),
        .s_axi_bresp(smartconnect_0_M00_AXI_BRESP),
        .s_axi_bvalid(smartconnect_0_M00_AXI_BVALID),
        .s_axi_rdata(smartconnect_0_M00_AXI_RDATA),
        .s_axi_rready(smartconnect_0_M00_AXI_RREADY),
        .s_axi_rresp(smartconnect_0_M00_AXI_RRESP),
        .s_axi_rvalid(smartconnect_0_M00_AXI_RVALID),
        .s_axi_wdata(smartconnect_0_M00_AXI_WDATA),
        .s_axi_wready(smartconnect_0_M00_AXI_WREADY),
        .s_axi_wstrb(smartconnect_0_M00_AXI_WSTRB),
        .s_axi_wvalid(smartconnect_0_M00_AXI_WVALID));
  bd_system_axi_uartlite_0_0 axi_uartlite_0
       (.interrupt(axi_uartlite_0_interrupt),
        .rx(PL_UART_rxd),
        .s_axi_aclk(clk_wizard_0_clk_out1),
        .s_axi_araddr(smartconnect_0_M03_AXI_ARADDR),
        .s_axi_aresetn(proc_sys_reset_0_peripheral_aresetn),
        .s_axi_arready(smartconnect_0_M03_AXI_ARREADY),
        .s_axi_arvalid(smartconnect_0_M03_AXI_ARVALID),
        .s_axi_awaddr(smartconnect_0_M03_AXI_AWADDR),
        .s_axi_awready(smartconnect_0_M03_AXI_AWREADY),
        .s_axi_awvalid(smartconnect_0_M03_AXI_AWVALID),
        .s_axi_bready(smartconnect_0_M03_AXI_BREADY),
        .s_axi_bresp(smartconnect_0_M03_AXI_BRESP),
        .s_axi_bvalid(smartconnect_0_M03_AXI_BVALID),
        .s_axi_rdata(smartconnect_0_M03_AXI_RDATA),
        .s_axi_rready(smartconnect_0_M03_AXI_RREADY),
        .s_axi_rresp(smartconnect_0_M03_AXI_RRESP),
        .s_axi_rvalid(smartconnect_0_M03_AXI_RVALID),
        .s_axi_wdata(smartconnect_0_M03_AXI_WDATA),
        .s_axi_wready(smartconnect_0_M03_AXI_WREADY),
        .s_axi_wstrb(smartconnect_0_M03_AXI_WSTRB),
        .s_axi_wvalid(smartconnect_0_M03_AXI_WVALID),
        .tx(PL_UART_txd));
  bd_system_cips_noc_0 cips_noc
       (.M00_INI_internoc(cips_noc_M00_INI_INTERNOC),
        .M01_INI_internoc(cips_noc_M01_INI_INTERNOC),
        .S00_AXI_araddr(CIPS_0_FPD_CCI_NOC_0_ARADDR),
        .S00_AXI_arburst(CIPS_0_FPD_CCI_NOC_0_ARBURST),
        .S00_AXI_arcache(CIPS_0_FPD_CCI_NOC_0_ARCACHE),
        .S00_AXI_arid(CIPS_0_FPD_CCI_NOC_0_ARID),
        .S00_AXI_arlen(CIPS_0_FPD_CCI_NOC_0_ARLEN),
        .S00_AXI_arlock(CIPS_0_FPD_CCI_NOC_0_ARLOCK),
        .S00_AXI_arprot(CIPS_0_FPD_CCI_NOC_0_ARPROT),
        .S00_AXI_arqos(CIPS_0_FPD_CCI_NOC_0_ARQOS),
        .S00_AXI_arready(CIPS_0_FPD_CCI_NOC_0_ARREADY),
        .S00_AXI_arregion({1'b0,1'b0,1'b0,1'b0}),
        .S00_AXI_arsize(CIPS_0_FPD_CCI_NOC_0_ARSIZE),
        .S00_AXI_aruser(CIPS_0_FPD_CCI_NOC_0_ARUSER),
        .S00_AXI_arvalid(CIPS_0_FPD_CCI_NOC_0_ARVALID),
        .S00_AXI_awaddr(CIPS_0_FPD_CCI_NOC_0_AWADDR),
        .S00_AXI_awburst(CIPS_0_FPD_CCI_NOC_0_AWBURST),
        .S00_AXI_awcache(CIPS_0_FPD_CCI_NOC_0_AWCACHE),
        .S00_AXI_awid(CIPS_0_FPD_CCI_NOC_0_AWID),
        .S00_AXI_awlen(CIPS_0_FPD_CCI_NOC_0_AWLEN),
        .S00_AXI_awlock(CIPS_0_FPD_CCI_NOC_0_AWLOCK),
        .S00_AXI_awprot(CIPS_0_FPD_CCI_NOC_0_AWPROT),
        .S00_AXI_awqos(CIPS_0_FPD_CCI_NOC_0_AWQOS),
        .S00_AXI_awready(CIPS_0_FPD_CCI_NOC_0_AWREADY),
        .S00_AXI_awregion({1'b0,1'b0,1'b0,1'b0}),
        .S00_AXI_awsize(CIPS_0_FPD_CCI_NOC_0_AWSIZE),
        .S00_AXI_awuser(CIPS_0_FPD_CCI_NOC_0_AWUSER),
        .S00_AXI_awvalid(CIPS_0_FPD_CCI_NOC_0_AWVALID),
        .S00_AXI_bid(CIPS_0_FPD_CCI_NOC_0_BID),
        .S00_AXI_bready(CIPS_0_FPD_CCI_NOC_0_BREADY),
        .S00_AXI_bresp(CIPS_0_FPD_CCI_NOC_0_BRESP),
        .S00_AXI_bvalid(CIPS_0_FPD_CCI_NOC_0_BVALID),
        .S00_AXI_rdata(CIPS_0_FPD_CCI_NOC_0_RDATA),
        .S00_AXI_rid(CIPS_0_FPD_CCI_NOC_0_RID),
        .S00_AXI_rlast(CIPS_0_FPD_CCI_NOC_0_RLAST),
        .S00_AXI_rready(CIPS_0_FPD_CCI_NOC_0_RREADY),
        .S00_AXI_rresp(CIPS_0_FPD_CCI_NOC_0_RRESP),
        .S00_AXI_rvalid(CIPS_0_FPD_CCI_NOC_0_RVALID),
        .S00_AXI_wdata(CIPS_0_FPD_CCI_NOC_0_WDATA),
        .S00_AXI_wlast(CIPS_0_FPD_CCI_NOC_0_WLAST),
        .S00_AXI_wready(CIPS_0_FPD_CCI_NOC_0_WREADY),
        .S00_AXI_wstrb(CIPS_0_FPD_CCI_NOC_0_WSTRB),
        .S00_AXI_wuser(CIPS_0_FPD_CCI_NOC_0_WUSER),
        .S00_AXI_wvalid(CIPS_0_FPD_CCI_NOC_0_WVALID),
        .S01_AXI_araddr(CIPS_0_FPD_CCI_NOC_1_ARADDR),
        .S01_AXI_arburst(CIPS_0_FPD_CCI_NOC_1_ARBURST),
        .S01_AXI_arcache(CIPS_0_FPD_CCI_NOC_1_ARCACHE),
        .S01_AXI_arid(CIPS_0_FPD_CCI_NOC_1_ARID),
        .S01_AXI_arlen(CIPS_0_FPD_CCI_NOC_1_ARLEN),
        .S01_AXI_arlock(CIPS_0_FPD_CCI_NOC_1_ARLOCK),
        .S01_AXI_arprot(CIPS_0_FPD_CCI_NOC_1_ARPROT),
        .S01_AXI_arqos(CIPS_0_FPD_CCI_NOC_1_ARQOS),
        .S01_AXI_arready(CIPS_0_FPD_CCI_NOC_1_ARREADY),
        .S01_AXI_arregion({1'b0,1'b0,1'b0,1'b0}),
        .S01_AXI_arsize(CIPS_0_FPD_CCI_NOC_1_ARSIZE),
        .S01_AXI_aruser(CIPS_0_FPD_CCI_NOC_1_ARUSER),
        .S01_AXI_arvalid(CIPS_0_FPD_CCI_NOC_1_ARVALID),
        .S01_AXI_awaddr(CIPS_0_FPD_CCI_NOC_1_AWADDR),
        .S01_AXI_awburst(CIPS_0_FPD_CCI_NOC_1_AWBURST),
        .S01_AXI_awcache(CIPS_0_FPD_CCI_NOC_1_AWCACHE),
        .S01_AXI_awid(CIPS_0_FPD_CCI_NOC_1_AWID),
        .S01_AXI_awlen(CIPS_0_FPD_CCI_NOC_1_AWLEN),
        .S01_AXI_awlock(CIPS_0_FPD_CCI_NOC_1_AWLOCK),
        .S01_AXI_awprot(CIPS_0_FPD_CCI_NOC_1_AWPROT),
        .S01_AXI_awqos(CIPS_0_FPD_CCI_NOC_1_AWQOS),
        .S01_AXI_awready(CIPS_0_FPD_CCI_NOC_1_AWREADY),
        .S01_AXI_awregion({1'b0,1'b0,1'b0,1'b0}),
        .S01_AXI_awsize(CIPS_0_FPD_CCI_NOC_1_AWSIZE),
        .S01_AXI_awuser(CIPS_0_FPD_CCI_NOC_1_AWUSER),
        .S01_AXI_awvalid(CIPS_0_FPD_CCI_NOC_1_AWVALID),
        .S01_AXI_bid(CIPS_0_FPD_CCI_NOC_1_BID),
        .S01_AXI_bready(CIPS_0_FPD_CCI_NOC_1_BREADY),
        .S01_AXI_bresp(CIPS_0_FPD_CCI_NOC_1_BRESP),
        .S01_AXI_bvalid(CIPS_0_FPD_CCI_NOC_1_BVALID),
        .S01_AXI_rdata(CIPS_0_FPD_CCI_NOC_1_RDATA),
        .S01_AXI_rid(CIPS_0_FPD_CCI_NOC_1_RID),
        .S01_AXI_rlast(CIPS_0_FPD_CCI_NOC_1_RLAST),
        .S01_AXI_rready(CIPS_0_FPD_CCI_NOC_1_RREADY),
        .S01_AXI_rresp(CIPS_0_FPD_CCI_NOC_1_RRESP),
        .S01_AXI_rvalid(CIPS_0_FPD_CCI_NOC_1_RVALID),
        .S01_AXI_wdata(CIPS_0_FPD_CCI_NOC_1_WDATA),
        .S01_AXI_wlast(CIPS_0_FPD_CCI_NOC_1_WLAST),
        .S01_AXI_wready(CIPS_0_FPD_CCI_NOC_1_WREADY),
        .S01_AXI_wstrb(CIPS_0_FPD_CCI_NOC_1_WSTRB),
        .S01_AXI_wuser(CIPS_0_FPD_CCI_NOC_1_WUSER),
        .S01_AXI_wvalid(CIPS_0_FPD_CCI_NOC_1_WVALID),
        .S02_AXI_araddr(CIPS_0_FPD_CCI_NOC_2_ARADDR),
        .S02_AXI_arburst(CIPS_0_FPD_CCI_NOC_2_ARBURST),
        .S02_AXI_arcache(CIPS_0_FPD_CCI_NOC_2_ARCACHE),
        .S02_AXI_arid(CIPS_0_FPD_CCI_NOC_2_ARID),
        .S02_AXI_arlen(CIPS_0_FPD_CCI_NOC_2_ARLEN),
        .S02_AXI_arlock(CIPS_0_FPD_CCI_NOC_2_ARLOCK),
        .S02_AXI_arprot(CIPS_0_FPD_CCI_NOC_2_ARPROT),
        .S02_AXI_arqos(CIPS_0_FPD_CCI_NOC_2_ARQOS),
        .S02_AXI_arready(CIPS_0_FPD_CCI_NOC_2_ARREADY),
        .S02_AXI_arregion({1'b0,1'b0,1'b0,1'b0}),
        .S02_AXI_arsize(CIPS_0_FPD_CCI_NOC_2_ARSIZE),
        .S02_AXI_aruser(CIPS_0_FPD_CCI_NOC_2_ARUSER),
        .S02_AXI_arvalid(CIPS_0_FPD_CCI_NOC_2_ARVALID),
        .S02_AXI_awaddr(CIPS_0_FPD_CCI_NOC_2_AWADDR),
        .S02_AXI_awburst(CIPS_0_FPD_CCI_NOC_2_AWBURST),
        .S02_AXI_awcache(CIPS_0_FPD_CCI_NOC_2_AWCACHE),
        .S02_AXI_awid(CIPS_0_FPD_CCI_NOC_2_AWID),
        .S02_AXI_awlen(CIPS_0_FPD_CCI_NOC_2_AWLEN),
        .S02_AXI_awlock(CIPS_0_FPD_CCI_NOC_2_AWLOCK),
        .S02_AXI_awprot(CIPS_0_FPD_CCI_NOC_2_AWPROT),
        .S02_AXI_awqos(CIPS_0_FPD_CCI_NOC_2_AWQOS),
        .S02_AXI_awready(CIPS_0_FPD_CCI_NOC_2_AWREADY),
        .S02_AXI_awregion({1'b0,1'b0,1'b0,1'b0}),
        .S02_AXI_awsize(CIPS_0_FPD_CCI_NOC_2_AWSIZE),
        .S02_AXI_awuser(CIPS_0_FPD_CCI_NOC_2_AWUSER),
        .S02_AXI_awvalid(CIPS_0_FPD_CCI_NOC_2_AWVALID),
        .S02_AXI_bid(CIPS_0_FPD_CCI_NOC_2_BID),
        .S02_AXI_bready(CIPS_0_FPD_CCI_NOC_2_BREADY),
        .S02_AXI_bresp(CIPS_0_FPD_CCI_NOC_2_BRESP),
        .S02_AXI_bvalid(CIPS_0_FPD_CCI_NOC_2_BVALID),
        .S02_AXI_rdata(CIPS_0_FPD_CCI_NOC_2_RDATA),
        .S02_AXI_rid(CIPS_0_FPD_CCI_NOC_2_RID),
        .S02_AXI_rlast(CIPS_0_FPD_CCI_NOC_2_RLAST),
        .S02_AXI_rready(CIPS_0_FPD_CCI_NOC_2_RREADY),
        .S02_AXI_rresp(CIPS_0_FPD_CCI_NOC_2_RRESP),
        .S02_AXI_rvalid(CIPS_0_FPD_CCI_NOC_2_RVALID),
        .S02_AXI_wdata(CIPS_0_FPD_CCI_NOC_2_WDATA),
        .S02_AXI_wlast(CIPS_0_FPD_CCI_NOC_2_WLAST),
        .S02_AXI_wready(CIPS_0_FPD_CCI_NOC_2_WREADY),
        .S02_AXI_wstrb(CIPS_0_FPD_CCI_NOC_2_WSTRB),
        .S02_AXI_wuser(CIPS_0_FPD_CCI_NOC_2_WUSER),
        .S02_AXI_wvalid(CIPS_0_FPD_CCI_NOC_2_WVALID),
        .S03_AXI_araddr(CIPS_0_FPD_CCI_NOC_3_ARADDR),
        .S03_AXI_arburst(CIPS_0_FPD_CCI_NOC_3_ARBURST),
        .S03_AXI_arcache(CIPS_0_FPD_CCI_NOC_3_ARCACHE),
        .S03_AXI_arid(CIPS_0_FPD_CCI_NOC_3_ARID),
        .S03_AXI_arlen(CIPS_0_FPD_CCI_NOC_3_ARLEN),
        .S03_AXI_arlock(CIPS_0_FPD_CCI_NOC_3_ARLOCK),
        .S03_AXI_arprot(CIPS_0_FPD_CCI_NOC_3_ARPROT),
        .S03_AXI_arqos(CIPS_0_FPD_CCI_NOC_3_ARQOS),
        .S03_AXI_arready(CIPS_0_FPD_CCI_NOC_3_ARREADY),
        .S03_AXI_arregion({1'b0,1'b0,1'b0,1'b0}),
        .S03_AXI_arsize(CIPS_0_FPD_CCI_NOC_3_ARSIZE),
        .S03_AXI_aruser(CIPS_0_FPD_CCI_NOC_3_ARUSER),
        .S03_AXI_arvalid(CIPS_0_FPD_CCI_NOC_3_ARVALID),
        .S03_AXI_awaddr(CIPS_0_FPD_CCI_NOC_3_AWADDR),
        .S03_AXI_awburst(CIPS_0_FPD_CCI_NOC_3_AWBURST),
        .S03_AXI_awcache(CIPS_0_FPD_CCI_NOC_3_AWCACHE),
        .S03_AXI_awid(CIPS_0_FPD_CCI_NOC_3_AWID),
        .S03_AXI_awlen(CIPS_0_FPD_CCI_NOC_3_AWLEN),
        .S03_AXI_awlock(CIPS_0_FPD_CCI_NOC_3_AWLOCK),
        .S03_AXI_awprot(CIPS_0_FPD_CCI_NOC_3_AWPROT),
        .S03_AXI_awqos(CIPS_0_FPD_CCI_NOC_3_AWQOS),
        .S03_AXI_awready(CIPS_0_FPD_CCI_NOC_3_AWREADY),
        .S03_AXI_awregion({1'b0,1'b0,1'b0,1'b0}),
        .S03_AXI_awsize(CIPS_0_FPD_CCI_NOC_3_AWSIZE),
        .S03_AXI_awuser(CIPS_0_FPD_CCI_NOC_3_AWUSER),
        .S03_AXI_awvalid(CIPS_0_FPD_CCI_NOC_3_AWVALID),
        .S03_AXI_bid(CIPS_0_FPD_CCI_NOC_3_BID),
        .S03_AXI_bready(CIPS_0_FPD_CCI_NOC_3_BREADY),
        .S03_AXI_bresp(CIPS_0_FPD_CCI_NOC_3_BRESP),
        .S03_AXI_bvalid(CIPS_0_FPD_CCI_NOC_3_BVALID),
        .S03_AXI_rdata(CIPS_0_FPD_CCI_NOC_3_RDATA),
        .S03_AXI_rid(CIPS_0_FPD_CCI_NOC_3_RID),
        .S03_AXI_rlast(CIPS_0_FPD_CCI_NOC_3_RLAST),
        .S03_AXI_rready(CIPS_0_FPD_CCI_NOC_3_RREADY),
        .S03_AXI_rresp(CIPS_0_FPD_CCI_NOC_3_RRESP),
        .S03_AXI_rvalid(CIPS_0_FPD_CCI_NOC_3_RVALID),
        .S03_AXI_wdata(CIPS_0_FPD_CCI_NOC_3_WDATA),
        .S03_AXI_wlast(CIPS_0_FPD_CCI_NOC_3_WLAST),
        .S03_AXI_wready(CIPS_0_FPD_CCI_NOC_3_WREADY),
        .S03_AXI_wstrb(CIPS_0_FPD_CCI_NOC_3_WSTRB),
        .S03_AXI_wuser(CIPS_0_FPD_CCI_NOC_3_WUSER),
        .S03_AXI_wvalid(CIPS_0_FPD_CCI_NOC_3_WVALID),
        .S04_AXI_araddr(CIPS_0_FPD_AXI_NOC_0_ARADDR),
        .S04_AXI_arburst(CIPS_0_FPD_AXI_NOC_0_ARBURST),
        .S04_AXI_arcache(CIPS_0_FPD_AXI_NOC_0_ARCACHE),
        .S04_AXI_arid(CIPS_0_FPD_AXI_NOC_0_ARID),
        .S04_AXI_arlen(CIPS_0_FPD_AXI_NOC_0_ARLEN),
        .S04_AXI_arlock(CIPS_0_FPD_AXI_NOC_0_ARLOCK),
        .S04_AXI_arprot(CIPS_0_FPD_AXI_NOC_0_ARPROT),
        .S04_AXI_arqos(CIPS_0_FPD_AXI_NOC_0_ARQOS),
        .S04_AXI_arready(CIPS_0_FPD_AXI_NOC_0_ARREADY),
        .S04_AXI_arregion({1'b0,1'b0,1'b0,1'b0}),
        .S04_AXI_arsize(CIPS_0_FPD_AXI_NOC_0_ARSIZE),
        .S04_AXI_aruser(CIPS_0_FPD_AXI_NOC_0_ARUSER),
        .S04_AXI_arvalid(CIPS_0_FPD_AXI_NOC_0_ARVALID),
        .S04_AXI_awaddr(CIPS_0_FPD_AXI_NOC_0_AWADDR),
        .S04_AXI_awburst(CIPS_0_FPD_AXI_NOC_0_AWBURST),
        .S04_AXI_awcache(CIPS_0_FPD_AXI_NOC_0_AWCACHE),
        .S04_AXI_awid(CIPS_0_FPD_AXI_NOC_0_AWID),
        .S04_AXI_awlen(CIPS_0_FPD_AXI_NOC_0_AWLEN),
        .S04_AXI_awlock(CIPS_0_FPD_AXI_NOC_0_AWLOCK),
        .S04_AXI_awprot(CIPS_0_FPD_AXI_NOC_0_AWPROT),
        .S04_AXI_awqos(CIPS_0_FPD_AXI_NOC_0_AWQOS),
        .S04_AXI_awready(CIPS_0_FPD_AXI_NOC_0_AWREADY),
        .S04_AXI_awregion({1'b0,1'b0,1'b0,1'b0}),
        .S04_AXI_awsize(CIPS_0_FPD_AXI_NOC_0_AWSIZE),
        .S04_AXI_awuser(CIPS_0_FPD_AXI_NOC_0_AWUSER),
        .S04_AXI_awvalid(CIPS_0_FPD_AXI_NOC_0_AWVALID),
        .S04_AXI_bid(CIPS_0_FPD_AXI_NOC_0_BID),
        .S04_AXI_bready(CIPS_0_FPD_AXI_NOC_0_BREADY),
        .S04_AXI_bresp(CIPS_0_FPD_AXI_NOC_0_BRESP),
        .S04_AXI_bvalid(CIPS_0_FPD_AXI_NOC_0_BVALID),
        .S04_AXI_rdata(CIPS_0_FPD_AXI_NOC_0_RDATA),
        .S04_AXI_rid(CIPS_0_FPD_AXI_NOC_0_RID),
        .S04_AXI_rlast(CIPS_0_FPD_AXI_NOC_0_RLAST),
        .S04_AXI_rready(CIPS_0_FPD_AXI_NOC_0_RREADY),
        .S04_AXI_rresp(CIPS_0_FPD_AXI_NOC_0_RRESP),
        .S04_AXI_rvalid(CIPS_0_FPD_AXI_NOC_0_RVALID),
        .S04_AXI_wdata(CIPS_0_FPD_AXI_NOC_0_WDATA),
        .S04_AXI_wlast(CIPS_0_FPD_AXI_NOC_0_WLAST),
        .S04_AXI_wready(CIPS_0_FPD_AXI_NOC_0_WREADY),
        .S04_AXI_wstrb(CIPS_0_FPD_AXI_NOC_0_WSTRB),
        .S04_AXI_wuser({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .S04_AXI_wvalid(CIPS_0_FPD_AXI_NOC_0_WVALID),
        .S05_AXI_araddr(CIPS_0_FPD_AXI_NOC_1_ARADDR),
        .S05_AXI_arburst(CIPS_0_FPD_AXI_NOC_1_ARBURST),
        .S05_AXI_arcache(CIPS_0_FPD_AXI_NOC_1_ARCACHE),
        .S05_AXI_arid(CIPS_0_FPD_AXI_NOC_1_ARID),
        .S05_AXI_arlen(CIPS_0_FPD_AXI_NOC_1_ARLEN),
        .S05_AXI_arlock(CIPS_0_FPD_AXI_NOC_1_ARLOCK),
        .S05_AXI_arprot(CIPS_0_FPD_AXI_NOC_1_ARPROT),
        .S05_AXI_arqos(CIPS_0_FPD_AXI_NOC_1_ARQOS),
        .S05_AXI_arready(CIPS_0_FPD_AXI_NOC_1_ARREADY),
        .S05_AXI_arregion({1'b0,1'b0,1'b0,1'b0}),
        .S05_AXI_arsize(CIPS_0_FPD_AXI_NOC_1_ARSIZE),
        .S05_AXI_aruser(CIPS_0_FPD_AXI_NOC_1_ARUSER),
        .S05_AXI_arvalid(CIPS_0_FPD_AXI_NOC_1_ARVALID),
        .S05_AXI_awaddr(CIPS_0_FPD_AXI_NOC_1_AWADDR),
        .S05_AXI_awburst(CIPS_0_FPD_AXI_NOC_1_AWBURST),
        .S05_AXI_awcache(CIPS_0_FPD_AXI_NOC_1_AWCACHE),
        .S05_AXI_awid(CIPS_0_FPD_AXI_NOC_1_AWID),
        .S05_AXI_awlen(CIPS_0_FPD_AXI_NOC_1_AWLEN),
        .S05_AXI_awlock(CIPS_0_FPD_AXI_NOC_1_AWLOCK),
        .S05_AXI_awprot(CIPS_0_FPD_AXI_NOC_1_AWPROT),
        .S05_AXI_awqos(CIPS_0_FPD_AXI_NOC_1_AWQOS),
        .S05_AXI_awready(CIPS_0_FPD_AXI_NOC_1_AWREADY),
        .S05_AXI_awregion({1'b0,1'b0,1'b0,1'b0}),
        .S05_AXI_awsize(CIPS_0_FPD_AXI_NOC_1_AWSIZE),
        .S05_AXI_awuser(CIPS_0_FPD_AXI_NOC_1_AWUSER),
        .S05_AXI_awvalid(CIPS_0_FPD_AXI_NOC_1_AWVALID),
        .S05_AXI_bid(CIPS_0_FPD_AXI_NOC_1_BID),
        .S05_AXI_bready(CIPS_0_FPD_AXI_NOC_1_BREADY),
        .S05_AXI_bresp(CIPS_0_FPD_AXI_NOC_1_BRESP),
        .S05_AXI_bvalid(CIPS_0_FPD_AXI_NOC_1_BVALID),
        .S05_AXI_rdata(CIPS_0_FPD_AXI_NOC_1_RDATA),
        .S05_AXI_rid(CIPS_0_FPD_AXI_NOC_1_RID),
        .S05_AXI_rlast(CIPS_0_FPD_AXI_NOC_1_RLAST),
        .S05_AXI_rready(CIPS_0_FPD_AXI_NOC_1_RREADY),
        .S05_AXI_rresp(CIPS_0_FPD_AXI_NOC_1_RRESP),
        .S05_AXI_rvalid(CIPS_0_FPD_AXI_NOC_1_RVALID),
        .S05_AXI_wdata(CIPS_0_FPD_AXI_NOC_1_WDATA),
        .S05_AXI_wlast(CIPS_0_FPD_AXI_NOC_1_WLAST),
        .S05_AXI_wready(CIPS_0_FPD_AXI_NOC_1_WREADY),
        .S05_AXI_wstrb(CIPS_0_FPD_AXI_NOC_1_WSTRB),
        .S05_AXI_wuser({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .S05_AXI_wvalid(CIPS_0_FPD_AXI_NOC_1_WVALID),
        .S06_AXI_araddr(CIPS_0_LPD_AXI_NOC_0_ARADDR),
        .S06_AXI_arburst(CIPS_0_LPD_AXI_NOC_0_ARBURST),
        .S06_AXI_arcache(CIPS_0_LPD_AXI_NOC_0_ARCACHE),
        .S06_AXI_arid(CIPS_0_LPD_AXI_NOC_0_ARID),
        .S06_AXI_arlen(CIPS_0_LPD_AXI_NOC_0_ARLEN),
        .S06_AXI_arlock(CIPS_0_LPD_AXI_NOC_0_ARLOCK),
        .S06_AXI_arprot(CIPS_0_LPD_AXI_NOC_0_ARPROT),
        .S06_AXI_arqos(CIPS_0_LPD_AXI_NOC_0_ARQOS),
        .S06_AXI_arready(CIPS_0_LPD_AXI_NOC_0_ARREADY),
        .S06_AXI_arregion({1'b0,1'b0,1'b0,1'b0}),
        .S06_AXI_arsize(CIPS_0_LPD_AXI_NOC_0_ARSIZE),
        .S06_AXI_aruser(CIPS_0_LPD_AXI_NOC_0_ARUSER),
        .S06_AXI_arvalid(CIPS_0_LPD_AXI_NOC_0_ARVALID),
        .S06_AXI_awaddr(CIPS_0_LPD_AXI_NOC_0_AWADDR),
        .S06_AXI_awburst(CIPS_0_LPD_AXI_NOC_0_AWBURST),
        .S06_AXI_awcache(CIPS_0_LPD_AXI_NOC_0_AWCACHE),
        .S06_AXI_awid(CIPS_0_LPD_AXI_NOC_0_AWID),
        .S06_AXI_awlen(CIPS_0_LPD_AXI_NOC_0_AWLEN),
        .S06_AXI_awlock(CIPS_0_LPD_AXI_NOC_0_AWLOCK),
        .S06_AXI_awprot(CIPS_0_LPD_AXI_NOC_0_AWPROT),
        .S06_AXI_awqos(CIPS_0_LPD_AXI_NOC_0_AWQOS),
        .S06_AXI_awready(CIPS_0_LPD_AXI_NOC_0_AWREADY),
        .S06_AXI_awregion({1'b0,1'b0,1'b0,1'b0}),
        .S06_AXI_awsize(CIPS_0_LPD_AXI_NOC_0_AWSIZE),
        .S06_AXI_awuser(CIPS_0_LPD_AXI_NOC_0_AWUSER),
        .S06_AXI_awvalid(CIPS_0_LPD_AXI_NOC_0_AWVALID),
        .S06_AXI_bid(CIPS_0_LPD_AXI_NOC_0_BID),
        .S06_AXI_bready(CIPS_0_LPD_AXI_NOC_0_BREADY),
        .S06_AXI_bresp(CIPS_0_LPD_AXI_NOC_0_BRESP),
        .S06_AXI_bvalid(CIPS_0_LPD_AXI_NOC_0_BVALID),
        .S06_AXI_rdata(CIPS_0_LPD_AXI_NOC_0_RDATA),
        .S06_AXI_rid(CIPS_0_LPD_AXI_NOC_0_RID),
        .S06_AXI_rlast(CIPS_0_LPD_AXI_NOC_0_RLAST),
        .S06_AXI_rready(CIPS_0_LPD_AXI_NOC_0_RREADY),
        .S06_AXI_rresp(CIPS_0_LPD_AXI_NOC_0_RRESP),
        .S06_AXI_rvalid(CIPS_0_LPD_AXI_NOC_0_RVALID),
        .S06_AXI_wdata(CIPS_0_LPD_AXI_NOC_0_WDATA),
        .S06_AXI_wlast(CIPS_0_LPD_AXI_NOC_0_WLAST),
        .S06_AXI_wready(CIPS_0_LPD_AXI_NOC_0_WREADY),
        .S06_AXI_wstrb(CIPS_0_LPD_AXI_NOC_0_WSTRB),
        .S06_AXI_wuser({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .S06_AXI_wvalid(CIPS_0_LPD_AXI_NOC_0_WVALID),
        .S07_AXI_araddr(CIPS_0_PMC_NOC_AXI_0_ARADDR),
        .S07_AXI_arburst(CIPS_0_PMC_NOC_AXI_0_ARBURST),
        .S07_AXI_arcache(CIPS_0_PMC_NOC_AXI_0_ARCACHE),
        .S07_AXI_arid(CIPS_0_PMC_NOC_AXI_0_ARID),
        .S07_AXI_arlen(CIPS_0_PMC_NOC_AXI_0_ARLEN),
        .S07_AXI_arlock(CIPS_0_PMC_NOC_AXI_0_ARLOCK),
        .S07_AXI_arprot(CIPS_0_PMC_NOC_AXI_0_ARPROT),
        .S07_AXI_arqos(CIPS_0_PMC_NOC_AXI_0_ARQOS),
        .S07_AXI_arready(CIPS_0_PMC_NOC_AXI_0_ARREADY),
        .S07_AXI_arregion(CIPS_0_PMC_NOC_AXI_0_ARREGION),
        .S07_AXI_arsize(CIPS_0_PMC_NOC_AXI_0_ARSIZE),
        .S07_AXI_aruser(CIPS_0_PMC_NOC_AXI_0_ARUSER),
        .S07_AXI_arvalid(CIPS_0_PMC_NOC_AXI_0_ARVALID),
        .S07_AXI_awaddr(CIPS_0_PMC_NOC_AXI_0_AWADDR),
        .S07_AXI_awburst(CIPS_0_PMC_NOC_AXI_0_AWBURST),
        .S07_AXI_awcache(CIPS_0_PMC_NOC_AXI_0_AWCACHE),
        .S07_AXI_awid(CIPS_0_PMC_NOC_AXI_0_AWID),
        .S07_AXI_awlen(CIPS_0_PMC_NOC_AXI_0_AWLEN),
        .S07_AXI_awlock(CIPS_0_PMC_NOC_AXI_0_AWLOCK),
        .S07_AXI_awprot(CIPS_0_PMC_NOC_AXI_0_AWPROT),
        .S07_AXI_awqos(CIPS_0_PMC_NOC_AXI_0_AWQOS),
        .S07_AXI_awready(CIPS_0_PMC_NOC_AXI_0_AWREADY),
        .S07_AXI_awregion(CIPS_0_PMC_NOC_AXI_0_AWREGION),
        .S07_AXI_awsize(CIPS_0_PMC_NOC_AXI_0_AWSIZE),
        .S07_AXI_awuser(CIPS_0_PMC_NOC_AXI_0_AWUSER),
        .S07_AXI_awvalid(CIPS_0_PMC_NOC_AXI_0_AWVALID),
        .S07_AXI_bid(CIPS_0_PMC_NOC_AXI_0_BID),
        .S07_AXI_bready(CIPS_0_PMC_NOC_AXI_0_BREADY),
        .S07_AXI_bresp(CIPS_0_PMC_NOC_AXI_0_BRESP),
        .S07_AXI_buser(CIPS_0_PMC_NOC_AXI_0_BUSER),
        .S07_AXI_bvalid(CIPS_0_PMC_NOC_AXI_0_BVALID),
        .S07_AXI_rdata(CIPS_0_PMC_NOC_AXI_0_RDATA),
        .S07_AXI_rid(CIPS_0_PMC_NOC_AXI_0_RID),
        .S07_AXI_rlast(CIPS_0_PMC_NOC_AXI_0_RLAST),
        .S07_AXI_rready(CIPS_0_PMC_NOC_AXI_0_RREADY),
        .S07_AXI_rresp(CIPS_0_PMC_NOC_AXI_0_RRESP),
        .S07_AXI_ruser(CIPS_0_PMC_NOC_AXI_0_RUSER),
        .S07_AXI_rvalid(CIPS_0_PMC_NOC_AXI_0_RVALID),
        .S07_AXI_wdata(CIPS_0_PMC_NOC_AXI_0_WDATA),
        .S07_AXI_wlast(CIPS_0_PMC_NOC_AXI_0_WLAST),
        .S07_AXI_wready(CIPS_0_PMC_NOC_AXI_0_WREADY),
        .S07_AXI_wstrb(CIPS_0_PMC_NOC_AXI_0_WSTRB),
        .S07_AXI_wuser(CIPS_0_PMC_NOC_AXI_0_WUSER),
        .S07_AXI_wvalid(CIPS_0_PMC_NOC_AXI_0_WVALID),
        .aclk0(clk_wizard_0_clk_out1),
        .aclk1(CIPS_0_fpd_cci_noc_axi0_clk),
        .aclk2(CIPS_0_fpd_cci_noc_axi1_clk),
        .aclk3(CIPS_0_fpd_cci_noc_axi2_clk),
        .aclk4(CIPS_0_fpd_cci_noc_axi3_clk),
        .aclk5(CIPS_0_fpd_axi_noc_axi0_clk),
        .aclk6(CIPS_0_fpd_axi_noc_axi1_clk),
        .aclk7(CIPS_0_lpd_axi_noc_clk),
        .aclk8(CIPS_0_pmc_axi_noc_axi0_clk));
  bd_system_clk_wizard_0_0 clk_wizard_0
       (.clk_in1(CIPS_0_pl_clk0),
        .clk_out1(clk_wizard_0_clk_out1),
        .locked(clk_wizard_0_locked),
        .resetn(CIPS_0_pl_resetn1));
  bd_system_noc_lpddr4_0 noc_lpddr4
       (.CH0_LPDDR4_0_ca_a(TRIP2_CH0_LPDDR4_ca_a),
        .CH0_LPDDR4_0_ca_b(TRIP2_CH0_LPDDR4_ca_b),
        .CH0_LPDDR4_0_ck_c_a(TRIP2_CH0_LPDDR4_ck_c_a),
        .CH0_LPDDR4_0_ck_c_b(TRIP2_CH0_LPDDR4_ck_c_b),
        .CH0_LPDDR4_0_ck_t_a(TRIP2_CH0_LPDDR4_ck_t_a),
        .CH0_LPDDR4_0_ck_t_b(TRIP2_CH0_LPDDR4_ck_t_b),
        .CH0_LPDDR4_0_cke_a(TRIP2_CH0_LPDDR4_cke_a),
        .CH0_LPDDR4_0_cke_b(TRIP2_CH0_LPDDR4_cke_b),
        .CH0_LPDDR4_0_cs_a(TRIP2_CH0_LPDDR4_cs_a),
        .CH0_LPDDR4_0_cs_b(TRIP2_CH0_LPDDR4_cs_b),
        .CH0_LPDDR4_0_dmi_a(TRIP2_CH0_LPDDR4_dmi_a),
        .CH0_LPDDR4_0_dmi_b(TRIP2_CH0_LPDDR4_dmi_b),
        .CH0_LPDDR4_0_dq_a(TRIP2_CH0_LPDDR4_dq_a),
        .CH0_LPDDR4_0_dq_b(TRIP2_CH0_LPDDR4_dq_b),
        .CH0_LPDDR4_0_dqs_c_a(TRIP2_CH0_LPDDR4_dqs_c_a),
        .CH0_LPDDR4_0_dqs_c_b(TRIP2_CH0_LPDDR4_dqs_c_b),
        .CH0_LPDDR4_0_dqs_t_a(TRIP2_CH0_LPDDR4_dqs_t_a),
        .CH0_LPDDR4_0_dqs_t_b(TRIP2_CH0_LPDDR4_dqs_t_b),
        .CH0_LPDDR4_0_reset_n(TRIP2_CH0_LPDDR4_reset_n),
        .CH0_LPDDR4_1_ca_a(TRIP3_CH0_LPDDR4_ca_a),
        .CH0_LPDDR4_1_ca_b(TRIP3_CH0_LPDDR4_ca_b),
        .CH0_LPDDR4_1_ck_c_a(TRIP3_CH0_LPDDR4_ck_c_a),
        .CH0_LPDDR4_1_ck_c_b(TRIP3_CH0_LPDDR4_ck_c_b),
        .CH0_LPDDR4_1_ck_t_a(TRIP3_CH0_LPDDR4_ck_t_a),
        .CH0_LPDDR4_1_ck_t_b(TRIP3_CH0_LPDDR4_ck_t_b),
        .CH0_LPDDR4_1_cke_a(TRIP3_CH0_LPDDR4_cke_a),
        .CH0_LPDDR4_1_cke_b(TRIP3_CH0_LPDDR4_cke_b),
        .CH0_LPDDR4_1_cs_a(TRIP3_CH0_LPDDR4_cs_a),
        .CH0_LPDDR4_1_cs_b(TRIP3_CH0_LPDDR4_cs_b),
        .CH0_LPDDR4_1_dmi_a(TRIP3_CH0_LPDDR4_dmi_a),
        .CH0_LPDDR4_1_dmi_b(TRIP3_CH0_LPDDR4_dmi_b),
        .CH0_LPDDR4_1_dq_a(TRIP3_CH0_LPDDR4_dq_a),
        .CH0_LPDDR4_1_dq_b(TRIP3_CH0_LPDDR4_dq_b),
        .CH0_LPDDR4_1_dqs_c_a(TRIP3_CH0_LPDDR4_dqs_c_a),
        .CH0_LPDDR4_1_dqs_c_b(TRIP3_CH0_LPDDR4_dqs_c_b),
        .CH0_LPDDR4_1_dqs_t_a(TRIP3_CH0_LPDDR4_dqs_t_a),
        .CH0_LPDDR4_1_dqs_t_b(TRIP3_CH0_LPDDR4_dqs_t_b),
        .CH0_LPDDR4_1_reset_n(TRIP3_CH0_LPDDR4_reset_n),
        .CH1_LPDDR4_0_ca_a(TRIP2_CH1_LPDDR4_ca_a),
        .CH1_LPDDR4_0_ca_b(TRIP2_CH1_LPDDR4_ca_b),
        .CH1_LPDDR4_0_ck_c_a(TRIP2_CH1_LPDDR4_ck_c_a),
        .CH1_LPDDR4_0_ck_c_b(TRIP2_CH1_LPDDR4_ck_c_b),
        .CH1_LPDDR4_0_ck_t_a(TRIP2_CH1_LPDDR4_ck_t_a),
        .CH1_LPDDR4_0_ck_t_b(TRIP2_CH1_LPDDR4_ck_t_b),
        .CH1_LPDDR4_0_cke_a(TRIP2_CH1_LPDDR4_cke_a),
        .CH1_LPDDR4_0_cke_b(TRIP2_CH1_LPDDR4_cke_b),
        .CH1_LPDDR4_0_cs_a(TRIP2_CH1_LPDDR4_cs_a),
        .CH1_LPDDR4_0_cs_b(TRIP2_CH1_LPDDR4_cs_b),
        .CH1_LPDDR4_0_dmi_a(TRIP2_CH1_LPDDR4_dmi_a),
        .CH1_LPDDR4_0_dmi_b(TRIP2_CH1_LPDDR4_dmi_b),
        .CH1_LPDDR4_0_dq_a(TRIP2_CH1_LPDDR4_dq_a),
        .CH1_LPDDR4_0_dq_b(TRIP2_CH1_LPDDR4_dq_b),
        .CH1_LPDDR4_0_dqs_c_a(TRIP2_CH1_LPDDR4_dqs_c_a),
        .CH1_LPDDR4_0_dqs_c_b(TRIP2_CH1_LPDDR4_dqs_c_b),
        .CH1_LPDDR4_0_dqs_t_a(TRIP2_CH1_LPDDR4_dqs_t_a),
        .CH1_LPDDR4_0_dqs_t_b(TRIP2_CH1_LPDDR4_dqs_t_b),
        .CH1_LPDDR4_0_reset_n(TRIP2_CH1_LPDDR4_reset_n),
        .CH1_LPDDR4_1_ca_a(TRIP3_CH1_LPDDR4_ca_a),
        .CH1_LPDDR4_1_ca_b(TRIP3_CH1_LPDDR4_ca_b),
        .CH1_LPDDR4_1_ck_c_a(TRIP3_CH1_LPDDR4_ck_c_a),
        .CH1_LPDDR4_1_ck_c_b(TRIP3_CH1_LPDDR4_ck_c_b),
        .CH1_LPDDR4_1_ck_t_a(TRIP3_CH1_LPDDR4_ck_t_a),
        .CH1_LPDDR4_1_ck_t_b(TRIP3_CH1_LPDDR4_ck_t_b),
        .CH1_LPDDR4_1_cke_a(TRIP3_CH1_LPDDR4_cke_a),
        .CH1_LPDDR4_1_cke_b(TRIP3_CH1_LPDDR4_cke_b),
        .CH1_LPDDR4_1_cs_a(TRIP3_CH1_LPDDR4_cs_a),
        .CH1_LPDDR4_1_cs_b(TRIP3_CH1_LPDDR4_cs_b),
        .CH1_LPDDR4_1_dmi_a(TRIP3_CH1_LPDDR4_dmi_a),
        .CH1_LPDDR4_1_dmi_b(TRIP3_CH1_LPDDR4_dmi_b),
        .CH1_LPDDR4_1_dq_a(TRIP3_CH1_LPDDR4_dq_a),
        .CH1_LPDDR4_1_dq_b(TRIP3_CH1_LPDDR4_dq_b),
        .CH1_LPDDR4_1_dqs_c_a(TRIP3_CH1_LPDDR4_dqs_c_a),
        .CH1_LPDDR4_1_dqs_c_b(TRIP3_CH1_LPDDR4_dqs_c_b),
        .CH1_LPDDR4_1_dqs_t_a(TRIP3_CH1_LPDDR4_dqs_t_a),
        .CH1_LPDDR4_1_dqs_t_b(TRIP3_CH1_LPDDR4_dqs_t_b),
        .CH1_LPDDR4_1_reset_n(TRIP3_CH1_LPDDR4_reset_n),
        .S00_INI_internoc(cips_noc_M01_INI_INTERNOC),
        .sys_clk0_clk_n(LPDDR4_CLK2_clk_n),
        .sys_clk0_clk_p(LPDDR4_CLK2_clk_p),
        .sys_clk1_clk_n(LPDDR4_CLK3_clk_n),
        .sys_clk1_clk_p(LPDDR4_CLK3_clk_p));
  bd_system_proc_sys_reset_0_0 proc_sys_reset_0
       (.aux_reset_in(1'b1),
        .dcm_locked(clk_wizard_0_locked),
        .ext_reset_in(CIPS_0_pl_resetn1),
        .mb_debug_sys_rst(1'b0),
        .peripheral_aresetn(proc_sys_reset_0_peripheral_aresetn),
        .slowest_sync_clk(clk_wizard_0_clk_out1));
  bd_system_smartconnect_0_0 smartconnect_0
       (.M00_AXI_araddr(smartconnect_0_M00_AXI_ARADDR),
        .M00_AXI_arready(smartconnect_0_M00_AXI_ARREADY),
        .M00_AXI_arvalid(smartconnect_0_M00_AXI_ARVALID),
        .M00_AXI_awaddr(smartconnect_0_M00_AXI_AWADDR),
        .M00_AXI_awready(smartconnect_0_M00_AXI_AWREADY),
        .M00_AXI_awvalid(smartconnect_0_M00_AXI_AWVALID),
        .M00_AXI_bready(smartconnect_0_M00_AXI_BREADY),
        .M00_AXI_bresp(smartconnect_0_M00_AXI_BRESP),
        .M00_AXI_bvalid(smartconnect_0_M00_AXI_BVALID),
        .M00_AXI_rdata(smartconnect_0_M00_AXI_RDATA),
        .M00_AXI_rready(smartconnect_0_M00_AXI_RREADY),
        .M00_AXI_rresp(smartconnect_0_M00_AXI_RRESP),
        .M00_AXI_rvalid(smartconnect_0_M00_AXI_RVALID),
        .M00_AXI_wdata(smartconnect_0_M00_AXI_WDATA),
        .M00_AXI_wready(smartconnect_0_M00_AXI_WREADY),
        .M00_AXI_wstrb(smartconnect_0_M00_AXI_WSTRB),
        .M00_AXI_wvalid(smartconnect_0_M00_AXI_WVALID),
        .M01_AXI_araddr(smartconnect_0_M01_AXI_ARADDR),
        .M01_AXI_arready(smartconnect_0_M01_AXI_ARREADY),
        .M01_AXI_arvalid(smartconnect_0_M01_AXI_ARVALID),
        .M01_AXI_awaddr(smartconnect_0_M01_AXI_AWADDR),
        .M01_AXI_awready(smartconnect_0_M01_AXI_AWREADY),
        .M01_AXI_awvalid(smartconnect_0_M01_AXI_AWVALID),
        .M01_AXI_bready(smartconnect_0_M01_AXI_BREADY),
        .M01_AXI_bresp(smartconnect_0_M01_AXI_BRESP),
        .M01_AXI_bvalid(smartconnect_0_M01_AXI_BVALID),
        .M01_AXI_rdata(smartconnect_0_M01_AXI_RDATA),
        .M01_AXI_rready(smartconnect_0_M01_AXI_RREADY),
        .M01_AXI_rresp(smartconnect_0_M01_AXI_RRESP),
        .M01_AXI_rvalid(smartconnect_0_M01_AXI_RVALID),
        .M01_AXI_wdata(smartconnect_0_M01_AXI_WDATA),
        .M01_AXI_wready(smartconnect_0_M01_AXI_WREADY),
        .M01_AXI_wvalid(smartconnect_0_M01_AXI_WVALID),
        .M02_AXI_araddr(smartconnect_0_M02_AXI_ARADDR),
        .M02_AXI_arready(smartconnect_0_M02_AXI_ARREADY),
        .M02_AXI_arvalid(smartconnect_0_M02_AXI_ARVALID),
        .M02_AXI_awaddr(smartconnect_0_M02_AXI_AWADDR),
        .M02_AXI_awready(smartconnect_0_M02_AXI_AWREADY),
        .M02_AXI_awvalid(smartconnect_0_M02_AXI_AWVALID),
        .M02_AXI_bready(smartconnect_0_M02_AXI_BREADY),
        .M02_AXI_bresp(smartconnect_0_M02_AXI_BRESP),
        .M02_AXI_bvalid(smartconnect_0_M02_AXI_BVALID),
        .M02_AXI_rdata(smartconnect_0_M02_AXI_RDATA),
        .M02_AXI_rready(smartconnect_0_M02_AXI_RREADY),
        .M02_AXI_rresp(smartconnect_0_M02_AXI_RRESP),
        .M02_AXI_rvalid(smartconnect_0_M02_AXI_RVALID),
        .M02_AXI_wdata(smartconnect_0_M02_AXI_WDATA),
        .M02_AXI_wready(smartconnect_0_M02_AXI_WREADY),
        .M02_AXI_wstrb(smartconnect_0_M02_AXI_WSTRB),
        .M02_AXI_wvalid(smartconnect_0_M02_AXI_WVALID),
        .M03_AXI_araddr(smartconnect_0_M03_AXI_ARADDR),
        .M03_AXI_arready(smartconnect_0_M03_AXI_ARREADY),
        .M03_AXI_arvalid(smartconnect_0_M03_AXI_ARVALID),
        .M03_AXI_awaddr(smartconnect_0_M03_AXI_AWADDR),
        .M03_AXI_awready(smartconnect_0_M03_AXI_AWREADY),
        .M03_AXI_awvalid(smartconnect_0_M03_AXI_AWVALID),
        .M03_AXI_bready(smartconnect_0_M03_AXI_BREADY),
        .M03_AXI_bresp(smartconnect_0_M03_AXI_BRESP),
        .M03_AXI_bvalid(smartconnect_0_M03_AXI_BVALID),
        .M03_AXI_rdata(smartconnect_0_M03_AXI_RDATA),
        .M03_AXI_rready(smartconnect_0_M03_AXI_RREADY),
        .M03_AXI_rresp(smartconnect_0_M03_AXI_RRESP),
        .M03_AXI_rvalid(smartconnect_0_M03_AXI_RVALID),
        .M03_AXI_wdata(smartconnect_0_M03_AXI_WDATA),
        .M03_AXI_wready(smartconnect_0_M03_AXI_WREADY),
        .M03_AXI_wstrb(smartconnect_0_M03_AXI_WSTRB),
        .M03_AXI_wvalid(smartconnect_0_M03_AXI_WVALID),
        .M04_AXI_araddr(smartconnect_0_M04_AXI_ARADDR),
        .M04_AXI_arready(smartconnect_0_M04_AXI_ARREADY),
        .M04_AXI_arvalid(smartconnect_0_M04_AXI_ARVALID),
        .M04_AXI_awaddr(smartconnect_0_M04_AXI_AWADDR),
        .M04_AXI_awready(smartconnect_0_M04_AXI_AWREADY),
        .M04_AXI_awvalid(smartconnect_0_M04_AXI_AWVALID),
        .M04_AXI_bready(smartconnect_0_M04_AXI_BREADY),
        .M04_AXI_bresp(smartconnect_0_M04_AXI_BRESP),
        .M04_AXI_bvalid(smartconnect_0_M04_AXI_BVALID),
        .M04_AXI_rdata(smartconnect_0_M04_AXI_RDATA),
        .M04_AXI_rready(smartconnect_0_M04_AXI_RREADY),
        .M04_AXI_rresp(smartconnect_0_M04_AXI_RRESP),
        .M04_AXI_rvalid(smartconnect_0_M04_AXI_RVALID),
        .M04_AXI_wdata(smartconnect_0_M04_AXI_WDATA),
        .M04_AXI_wready(smartconnect_0_M04_AXI_WREADY),
        .M04_AXI_wvalid(smartconnect_0_M04_AXI_WVALID),
        .S00_AXI_araddr(CIPS_0_M_AXI_FPD_ARADDR),
        .S00_AXI_arburst(CIPS_0_M_AXI_FPD_ARBURST),
        .S00_AXI_arcache(CIPS_0_M_AXI_FPD_ARCACHE),
        .S00_AXI_arid(CIPS_0_M_AXI_FPD_ARID),
        .S00_AXI_arlen(CIPS_0_M_AXI_FPD_ARLEN),
        .S00_AXI_arlock(CIPS_0_M_AXI_FPD_ARLOCK),
        .S00_AXI_arprot(CIPS_0_M_AXI_FPD_ARPROT),
        .S00_AXI_arqos(CIPS_0_M_AXI_FPD_ARQOS),
        .S00_AXI_arready(CIPS_0_M_AXI_FPD_ARREADY),
        .S00_AXI_arsize(CIPS_0_M_AXI_FPD_ARSIZE),
        .S00_AXI_aruser(CIPS_0_M_AXI_FPD_ARUSER),
        .S00_AXI_arvalid(CIPS_0_M_AXI_FPD_ARVALID),
        .S00_AXI_awaddr(CIPS_0_M_AXI_FPD_AWADDR),
        .S00_AXI_awburst(CIPS_0_M_AXI_FPD_AWBURST),
        .S00_AXI_awcache(CIPS_0_M_AXI_FPD_AWCACHE),
        .S00_AXI_awid(CIPS_0_M_AXI_FPD_AWID),
        .S00_AXI_awlen(CIPS_0_M_AXI_FPD_AWLEN),
        .S00_AXI_awlock(CIPS_0_M_AXI_FPD_AWLOCK),
        .S00_AXI_awprot(CIPS_0_M_AXI_FPD_AWPROT),
        .S00_AXI_awqos(CIPS_0_M_AXI_FPD_AWQOS),
        .S00_AXI_awready(CIPS_0_M_AXI_FPD_AWREADY),
        .S00_AXI_awsize(CIPS_0_M_AXI_FPD_AWSIZE),
        .S00_AXI_awuser(CIPS_0_M_AXI_FPD_AWUSER),
        .S00_AXI_awvalid(CIPS_0_M_AXI_FPD_AWVALID),
        .S00_AXI_bid(CIPS_0_M_AXI_FPD_BID),
        .S00_AXI_bready(CIPS_0_M_AXI_FPD_BREADY),
        .S00_AXI_bresp(CIPS_0_M_AXI_FPD_BRESP),
        .S00_AXI_bvalid(CIPS_0_M_AXI_FPD_BVALID),
        .S00_AXI_rdata(CIPS_0_M_AXI_FPD_RDATA),
        .S00_AXI_rid(CIPS_0_M_AXI_FPD_RID),
        .S00_AXI_rlast(CIPS_0_M_AXI_FPD_RLAST),
        .S00_AXI_rready(CIPS_0_M_AXI_FPD_RREADY),
        .S00_AXI_rresp(CIPS_0_M_AXI_FPD_RRESP),
        .S00_AXI_rvalid(CIPS_0_M_AXI_FPD_RVALID),
        .S00_AXI_wdata(CIPS_0_M_AXI_FPD_WDATA),
        .S00_AXI_wlast(CIPS_0_M_AXI_FPD_WLAST),
        .S00_AXI_wready(CIPS_0_M_AXI_FPD_WREADY),
        .S00_AXI_wstrb(CIPS_0_M_AXI_FPD_WSTRB),
        .S00_AXI_wvalid(CIPS_0_M_AXI_FPD_WVALID),
        .aclk(clk_wizard_0_clk_out1),
        .aresetn(proc_sys_reset_0_peripheral_aresetn));
  bd_system_sys_noc_lpddr4_0 sys_noc_lpddr4
       (.CH0_LPDDR4_0_ca_a(TRIP1_CH0_LPDDR4_ca_a),
        .CH0_LPDDR4_0_ca_b(TRIP1_CH0_LPDDR4_ca_b),
        .CH0_LPDDR4_0_ck_c_a(TRIP1_CH0_LPDDR4_ck_c_a),
        .CH0_LPDDR4_0_ck_c_b(TRIP1_CH0_LPDDR4_ck_c_b),
        .CH0_LPDDR4_0_ck_t_a(TRIP1_CH0_LPDDR4_ck_t_a),
        .CH0_LPDDR4_0_ck_t_b(TRIP1_CH0_LPDDR4_ck_t_b),
        .CH0_LPDDR4_0_cke_a(TRIP1_CH0_LPDDR4_cke_a),
        .CH0_LPDDR4_0_cke_b(TRIP1_CH0_LPDDR4_cke_b),
        .CH0_LPDDR4_0_cs_a(TRIP1_CH0_LPDDR4_cs_a),
        .CH0_LPDDR4_0_cs_b(TRIP1_CH0_LPDDR4_cs_b),
        .CH0_LPDDR4_0_dmi_a(TRIP1_CH0_LPDDR4_dmi_a),
        .CH0_LPDDR4_0_dmi_b(TRIP1_CH0_LPDDR4_dmi_b),
        .CH0_LPDDR4_0_dq_a(TRIP1_CH0_LPDDR4_dq_a),
        .CH0_LPDDR4_0_dq_b(TRIP1_CH0_LPDDR4_dq_b),
        .CH0_LPDDR4_0_dqs_c_a(TRIP1_CH0_LPDDR4_dqs_c_a),
        .CH0_LPDDR4_0_dqs_c_b(TRIP1_CH0_LPDDR4_dqs_c_b),
        .CH0_LPDDR4_0_dqs_t_a(TRIP1_CH0_LPDDR4_dqs_t_a),
        .CH0_LPDDR4_0_dqs_t_b(TRIP1_CH0_LPDDR4_dqs_t_b),
        .CH0_LPDDR4_0_reset_n(TRIP1_CH0_LPDDR4_reset_n),
        .CH1_LPDDR4_0_ca_a(TRIP1_CH1_LPDDR4_ca_a),
        .CH1_LPDDR4_0_ca_b(TRIP1_CH1_LPDDR4_ca_b),
        .CH1_LPDDR4_0_ck_c_a(TRIP1_CH1_LPDDR4_ck_c_a),
        .CH1_LPDDR4_0_ck_c_b(TRIP1_CH1_LPDDR4_ck_c_b),
        .CH1_LPDDR4_0_ck_t_a(TRIP1_CH1_LPDDR4_ck_t_a),
        .CH1_LPDDR4_0_ck_t_b(TRIP1_CH1_LPDDR4_ck_t_b),
        .CH1_LPDDR4_0_cke_a(TRIP1_CH1_LPDDR4_cke_a),
        .CH1_LPDDR4_0_cke_b(TRIP1_CH1_LPDDR4_cke_b),
        .CH1_LPDDR4_0_cs_a(TRIP1_CH1_LPDDR4_cs_a),
        .CH1_LPDDR4_0_cs_b(TRIP1_CH1_LPDDR4_cs_b),
        .CH1_LPDDR4_0_dmi_a(TRIP1_CH1_LPDDR4_dmi_a),
        .CH1_LPDDR4_0_dmi_b(TRIP1_CH1_LPDDR4_dmi_b),
        .CH1_LPDDR4_0_dq_a(TRIP1_CH1_LPDDR4_dq_a),
        .CH1_LPDDR4_0_dq_b(TRIP1_CH1_LPDDR4_dq_b),
        .CH1_LPDDR4_0_dqs_c_a(TRIP1_CH1_LPDDR4_dqs_c_a),
        .CH1_LPDDR4_0_dqs_c_b(TRIP1_CH1_LPDDR4_dqs_c_b),
        .CH1_LPDDR4_0_dqs_t_a(TRIP1_CH1_LPDDR4_dqs_t_a),
        .CH1_LPDDR4_0_dqs_t_b(TRIP1_CH1_LPDDR4_dqs_t_b),
        .CH1_LPDDR4_0_reset_n(TRIP1_CH1_LPDDR4_reset_n),
        .S00_INI_internoc(cips_noc_M00_INI_INTERNOC),
        .sys_clk0_clk_n(LPDDR4_CLK1_clk_n),
        .sys_clk0_clk_p(LPDDR4_CLK1_clk_p));
endmodule
