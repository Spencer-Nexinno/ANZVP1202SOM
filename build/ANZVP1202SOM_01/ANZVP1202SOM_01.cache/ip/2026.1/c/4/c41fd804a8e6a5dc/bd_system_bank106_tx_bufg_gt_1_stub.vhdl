-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
-- Date        : Sun Dec  6 11:49:55 2026
-- Host        : eelab02-cto running 64-bit Ubuntu 26.04.1 LTS
-- Command     : write_vhdl -force -mode synth_stub -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
--               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ bd_system_bank106_tx_bufg_gt_1_stub.vhdl
-- Design      : bd_system_bank106_tx_bufg_gt_1
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xcvp1202-vsva2785-1MP-i-S
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  Port ( 
    outclk : in STD_LOGIC;
    gt_bufgtce : in STD_LOGIC;
    gt_bufgtcemask : in STD_LOGIC;
    gt_bufgtclr : in STD_LOGIC;
    gt_bufgtclrmask : in STD_LOGIC;
    gt_bufgtdiv : in STD_LOGIC_VECTOR ( 2 downto 0 );
    usrclk : out STD_LOGIC
  );

  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "bd_system_bank106_tx_bufg_gt_1,bd_system_bank106_tx_bufg_gt_1_inst,{}";
  attribute CORE_GENERATION_INFO : string;
  attribute CORE_GENERATION_INFO of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "bd_system_bank106_tx_bufg_gt_1,bd_system_bank106_tx_bufg_gt_1_inst,{x_ipProduct=Vivado 2026.1,x_ipVendor=xilinx.com,x_ipLibrary=ip,x_ipName=bufg_gt,x_ipVersion=1.0,x_ipCoreRevision=11,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "yes";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix;

architecture stub of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  attribute syn_black_box : boolean;
  attribute black_box_pad_pin : string;
  attribute syn_black_box of stub : architecture is true;
  attribute black_box_pad_pin of stub : architecture is "outclk,gt_bufgtce,gt_bufgtcemask,gt_bufgtclr,gt_bufgtclrmask,gt_bufgtdiv[2:0],usrclk";
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of outclk : signal is "xilinx.com:signal:clock:1.0 outclk CLK";
  attribute X_INTERFACE_MODE : string;
  attribute X_INTERFACE_MODE of outclk : signal is "slave";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of outclk : signal is "XIL_INTERFACENAME outclk, FREQ_HZ 322266000.0, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_system_gt_quad_base_0_1_ch0_txoutclk, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of usrclk : signal is "xilinx.com:signal:gt_usrclk:1.0 usrclk CLK";
  attribute X_INTERFACE_MODE of usrclk : signal is "master";
  attribute X_INTERFACE_PARAMETER of usrclk : signal is "XIL_INTERFACENAME usrclk, FREQ_HZ 322266000.0, PARENT_ID undef, PHASE 0.0, CLK_DOMAIN bd_system_gt_quad_base_0_1_ch0_txoutclk";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of stub : architecture is "bd_system_bank106_tx_bufg_gt_1_inst,Vivado 2026.1";
begin
end;
