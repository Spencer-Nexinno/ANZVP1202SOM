-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
-- Date        : Sun Dec  6 11:50:20 2026
-- Host        : eelab02-cto running 64-bit Ubuntu 26.04.1 LTS
-- Command     : write_vhdl -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
--               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ bd_system_cips_noc_0_sim_netlist.vhdl
-- Design      : bd_system_cips_noc_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xcvp1202-vsva2785-1MP-i-S
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top is
  port (
    IF_NOC_AXI_WVALID : in STD_LOGIC;
    IF_NOC_AXI_WREADY : out STD_LOGIC;
    IF_NOC_AXI_WLAST : in STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_AWID : in STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_WDATA : in STD_LOGIC_VECTOR ( 127 downto 0 );
    IF_NOC_AXI_WSTRB : in STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_ARREADY : out STD_LOGIC;
    IF_NOC_AXI_AWREADY : out STD_LOGIC;
    IF_NOC_AXI_BID : out STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_BRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_BVALID : out STD_LOGIC;
    IF_NOC_AXI_RDATA : out STD_LOGIC_VECTOR ( 127 downto 0 );
    IF_NOC_AXI_RID : out STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_RLAST : out STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_RRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_RUSER : out STD_LOGIC_VECTOR ( 16 downto 0 );
    IF_NOC_AXI_RVALID : out STD_LOGIC;
    IF_NOC_NPP_IN_NOC_CREDIT_RETURN : out STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_NPP_OUT_NOC_CREDIT_RDY : out STD_LOGIC;
    IF_NOC_NPP_OUT_NOC_FLIT : out STD_LOGIC_VECTOR ( 181 downto 0 );
    IF_NOC_NPP_OUT_NOC_VALID : out STD_LOGIC_VECTOR ( 7 downto 0 );
    aclk : in STD_LOGIC;
    IF_NOC_AXI_ARADDR : in STD_LOGIC_VECTOR ( 63 downto 0 );
    IF_NOC_AXI_ARBURST : in STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_ARCACHE : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_ARID : in STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_ARLEN : in STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_AXI_ARLOCK : in STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_ARPROT : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_ARQOS : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_ARREGION : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_ARSIZE : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_ARUSER : in STD_LOGIC_VECTOR ( 17 downto 0 );
    NMU_RD_DEST_MODE : in STD_LOGIC;
    NMU_WR_DEST_MODE : in STD_LOGIC;
    IF_NOC_AXI_ARVALID : in STD_LOGIC;
    IF_NOC_AXI_AWADDR : in STD_LOGIC_VECTOR ( 63 downto 0 );
    IF_NOC_AXI_AWBURST : in STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_AWCACHE : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_AWLEN : in STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_AXI_AWLOCK : in STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_AWPROT : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_AWQOS : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_AWREGION : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_AWSIZE : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_AWUSER : in STD_LOGIC_VECTOR ( 17 downto 0 );
    IF_NOC_AXI_AWVALID : in STD_LOGIC;
    IF_NOC_AXI_BREADY : in STD_LOGIC;
    IF_NOC_AXI_RREADY : in STD_LOGIC;
    IF_NOC_AXI_WUSER : in STD_LOGIC_VECTOR ( 16 downto 0 );
    IF_NOC_NPP_IN_NOC_CREDIT_RDY : in STD_LOGIC;
    IF_NOC_NPP_IN_NOC_FLIT : in STD_LOGIC_VECTOR ( 181 downto 0 );
    IF_NOC_NPP_IN_NOC_VALID : in STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_NPP_OUT_NOC_CREDIT_RETURN : in STD_LOGIC_VECTOR ( 7 downto 0 );
    NMU : out STD_LOGIC;
    AXI_IN : in STD_LOGIC;
    NMU_WR_USR_DST : in STD_LOGIC_VECTOR ( 11 downto 0 );
    NMU_RD_USR_DST : in STD_LOGIC_VECTOR ( 11 downto 0 )
  );
  attribute REG_ADDR_DST0 : string;
  attribute REG_ADDR_DST0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST1 : string;
  attribute REG_ADDR_DST1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST10 : string;
  attribute REG_ADDR_DST10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST11 : string;
  attribute REG_ADDR_DST11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST12 : string;
  attribute REG_ADDR_DST12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST13 : string;
  attribute REG_ADDR_DST13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST14 : string;
  attribute REG_ADDR_DST14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST15 : string;
  attribute REG_ADDR_DST15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST2 : string;
  attribute REG_ADDR_DST2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST3 : string;
  attribute REG_ADDR_DST3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST4 : string;
  attribute REG_ADDR_DST4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST5 : string;
  attribute REG_ADDR_DST5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST6 : string;
  attribute REG_ADDR_DST6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST7 : string;
  attribute REG_ADDR_DST7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST8 : string;
  attribute REG_ADDR_DST8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST9 : string;
  attribute REG_ADDR_DST9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_ENABLE : string;
  attribute REG_ADDR_ENABLE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_MADDR0 : string;
  attribute REG_ADDR_MADDR0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR1 : string;
  attribute REG_ADDR_MADDR1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR10 : string;
  attribute REG_ADDR_MADDR10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR11 : string;
  attribute REG_ADDR_MADDR11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR12 : string;
  attribute REG_ADDR_MADDR12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR13 : string;
  attribute REG_ADDR_MADDR13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR14 : string;
  attribute REG_ADDR_MADDR14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR15 : string;
  attribute REG_ADDR_MADDR15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR2 : string;
  attribute REG_ADDR_MADDR2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR3 : string;
  attribute REG_ADDR_MADDR3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR4 : string;
  attribute REG_ADDR_MADDR4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR5 : string;
  attribute REG_ADDR_MADDR5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR6 : string;
  attribute REG_ADDR_MADDR6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR7 : string;
  attribute REG_ADDR_MADDR7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR8 : string;
  attribute REG_ADDR_MADDR8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR9 : string;
  attribute REG_ADDR_MADDR9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK0 : string;
  attribute REG_ADDR_MASK0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK1 : string;
  attribute REG_ADDR_MASK1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK10 : string;
  attribute REG_ADDR_MASK10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK11 : string;
  attribute REG_ADDR_MASK11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK12 : string;
  attribute REG_ADDR_MASK12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK13 : string;
  attribute REG_ADDR_MASK13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK14 : string;
  attribute REG_ADDR_MASK14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK15 : string;
  attribute REG_ADDR_MASK15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK2 : string;
  attribute REG_ADDR_MASK2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK3 : string;
  attribute REG_ADDR_MASK3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK4 : string;
  attribute REG_ADDR_MASK4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK5 : string;
  attribute REG_ADDR_MASK5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK6 : string;
  attribute REG_ADDR_MASK6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK7 : string;
  attribute REG_ADDR_MASK7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK8 : string;
  attribute REG_ADDR_MASK8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK9 : string;
  attribute REG_ADDR_MASK9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_REMAP : string;
  attribute REG_ADDR_REMAP of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_RPADDR0 : string;
  attribute REG_ADDR_RPADDR0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR1 : string;
  attribute REG_ADDR_RPADDR1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR10 : string;
  attribute REG_ADDR_RPADDR10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR11 : string;
  attribute REG_ADDR_RPADDR11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR12 : string;
  attribute REG_ADDR_RPADDR12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR13 : string;
  attribute REG_ADDR_RPADDR13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR14 : string;
  attribute REG_ADDR_RPADDR14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR15 : string;
  attribute REG_ADDR_RPADDR15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR2 : string;
  attribute REG_ADDR_RPADDR2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR3 : string;
  attribute REG_ADDR_RPADDR3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR4 : string;
  attribute REG_ADDR_RPADDR4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR5 : string;
  attribute REG_ADDR_RPADDR5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR6 : string;
  attribute REG_ADDR_RPADDR6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR7 : string;
  attribute REG_ADDR_RPADDR7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR8 : string;
  attribute REG_ADDR_RPADDR8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR9 : string;
  attribute REG_ADDR_RPADDR9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADR_MAP_CPM : string;
  attribute REG_ADR_MAP_CPM of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_FPD_AFI_0 : string;
  attribute REG_ADR_MAP_FPD_AFI_0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_FPD_AFI_1 : string;
  attribute REG_ADR_MAP_FPD_AFI_1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_LPD_AFI_FS : string;
  attribute REG_ADR_MAP_LPD_AFI_FS of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_0 : string;
  attribute REG_ADR_MAP_ME_ARRAY_0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_1 : string;
  attribute REG_ADR_MAP_ME_ARRAY_1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_2 : string;
  attribute REG_ADR_MAP_ME_ARRAY_2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_3 : string;
  attribute REG_ADR_MAP_ME_ARRAY_3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_PCIE : string;
  attribute REG_ADR_MAP_PCIE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_PMC : string;
  attribute REG_ADR_MAP_PMC of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_0 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_1 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_2 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_3 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_QSPI : string;
  attribute REG_ADR_MAP_QSPI of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_STM_GIC : string;
  attribute REG_ADR_MAP_STM_GIC of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_XPDS : string;
  attribute REG_ADR_MAP_XPDS of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_AXI_NON_MOD_DISABLE : string;
  attribute REG_AXI_NON_MOD_DISABLE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "1'b0";
  attribute REG_AXI_PAR_CHK : string;
  attribute REG_AXI_PAR_CHK of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "2'b00";
  attribute REG_CHOPSIZE : string;
  attribute REG_CHOPSIZE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "4'b1010";
  attribute REG_DDR_ADR_MAP0 : string;
  attribute REG_DDR_ADR_MAP0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "15'b110010010010010";
  attribute REG_DDR_ADR_MAP1 : string;
  attribute REG_DDR_ADR_MAP1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "15'b010001000001000";
  attribute REG_DDR_ADR_MAP2 : string;
  attribute REG_DDR_ADR_MAP2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "15'b001111111111111";
  attribute REG_DDR_ADR_MAP3 : string;
  attribute REG_DDR_ADR_MAP3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "15'b010001000001000";
  attribute REG_DDR_ADR_MAP4 : string;
  attribute REG_DDR_ADR_MAP4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "15'b001111111111111";
  attribute REG_DDR_ADR_MAP5 : string;
  attribute REG_DDR_ADR_MAP5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "15'b001111111111111";
  attribute REG_DDR_ADR_MAP6 : string;
  attribute REG_DDR_ADR_MAP6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "15'b001111111111111";
  attribute REG_DDR_DST_MAP0 : string;
  attribute REG_DDR_DST_MAP0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b001000000000";
  attribute REG_DDR_DST_MAP1 : string;
  attribute REG_DDR_DST_MAP1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b001001000000";
  attribute REG_DDR_DST_MAP2 : string;
  attribute REG_DDR_DST_MAP2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b001010000000";
  attribute REG_DDR_DST_MAP3 : string;
  attribute REG_DDR_DST_MAP3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_DDR_DST_MAP4 : string;
  attribute REG_DDR_DST_MAP4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_DDR_DST_MAP5 : string;
  attribute REG_DDR_DST_MAP5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_DDR_DST_MAP6 : string;
  attribute REG_DDR_DST_MAP6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_DDR_DST_MAP7 : string;
  attribute REG_DDR_DST_MAP7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_DWIDTH : string;
  attribute REG_DWIDTH of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "3'b100";
  attribute REG_ECC_CHK_EN : string;
  attribute REG_ECC_CHK_EN of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "1'b1";
  attribute REG_HBM_MAP_T0_CH0 : string;
  attribute REG_HBM_MAP_T0_CH0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH1 : string;
  attribute REG_HBM_MAP_T0_CH1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH10 : string;
  attribute REG_HBM_MAP_T0_CH10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH11 : string;
  attribute REG_HBM_MAP_T0_CH11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH12 : string;
  attribute REG_HBM_MAP_T0_CH12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH13 : string;
  attribute REG_HBM_MAP_T0_CH13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH14 : string;
  attribute REG_HBM_MAP_T0_CH14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH15 : string;
  attribute REG_HBM_MAP_T0_CH15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH2 : string;
  attribute REG_HBM_MAP_T0_CH2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH3 : string;
  attribute REG_HBM_MAP_T0_CH3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH4 : string;
  attribute REG_HBM_MAP_T0_CH4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH5 : string;
  attribute REG_HBM_MAP_T0_CH5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH6 : string;
  attribute REG_HBM_MAP_T0_CH6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH7 : string;
  attribute REG_HBM_MAP_T0_CH7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH8 : string;
  attribute REG_HBM_MAP_T0_CH8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH9 : string;
  attribute REG_HBM_MAP_T0_CH9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH0 : string;
  attribute REG_HBM_MAP_T1_CH0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH1 : string;
  attribute REG_HBM_MAP_T1_CH1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH10 : string;
  attribute REG_HBM_MAP_T1_CH10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH11 : string;
  attribute REG_HBM_MAP_T1_CH11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH12 : string;
  attribute REG_HBM_MAP_T1_CH12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH13 : string;
  attribute REG_HBM_MAP_T1_CH13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH14 : string;
  attribute REG_HBM_MAP_T1_CH14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH15 : string;
  attribute REG_HBM_MAP_T1_CH15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH2 : string;
  attribute REG_HBM_MAP_T1_CH2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH3 : string;
  attribute REG_HBM_MAP_T1_CH3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH4 : string;
  attribute REG_HBM_MAP_T1_CH4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH5 : string;
  attribute REG_HBM_MAP_T1_CH5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH6 : string;
  attribute REG_HBM_MAP_T1_CH6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH7 : string;
  attribute REG_HBM_MAP_T1_CH7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH8 : string;
  attribute REG_HBM_MAP_T1_CH8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH9 : string;
  attribute REG_HBM_MAP_T1_CH9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH0 : string;
  attribute REG_HBM_MAP_T2_CH0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH1 : string;
  attribute REG_HBM_MAP_T2_CH1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH10 : string;
  attribute REG_HBM_MAP_T2_CH10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH11 : string;
  attribute REG_HBM_MAP_T2_CH11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH12 : string;
  attribute REG_HBM_MAP_T2_CH12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH13 : string;
  attribute REG_HBM_MAP_T2_CH13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH14 : string;
  attribute REG_HBM_MAP_T2_CH14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH15 : string;
  attribute REG_HBM_MAP_T2_CH15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH2 : string;
  attribute REG_HBM_MAP_T2_CH2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH3 : string;
  attribute REG_HBM_MAP_T2_CH3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH4 : string;
  attribute REG_HBM_MAP_T2_CH4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH5 : string;
  attribute REG_HBM_MAP_T2_CH5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH6 : string;
  attribute REG_HBM_MAP_T2_CH6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH7 : string;
  attribute REG_HBM_MAP_T2_CH7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH8 : string;
  attribute REG_HBM_MAP_T2_CH8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH9 : string;
  attribute REG_HBM_MAP_T2_CH9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH0 : string;
  attribute REG_HBM_MAP_T3_CH0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH1 : string;
  attribute REG_HBM_MAP_T3_CH1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH10 : string;
  attribute REG_HBM_MAP_T3_CH10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH11 : string;
  attribute REG_HBM_MAP_T3_CH11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH12 : string;
  attribute REG_HBM_MAP_T3_CH12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH13 : string;
  attribute REG_HBM_MAP_T3_CH13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH14 : string;
  attribute REG_HBM_MAP_T3_CH14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH15 : string;
  attribute REG_HBM_MAP_T3_CH15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH2 : string;
  attribute REG_HBM_MAP_T3_CH2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH3 : string;
  attribute REG_HBM_MAP_T3_CH3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH4 : string;
  attribute REG_HBM_MAP_T3_CH4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH5 : string;
  attribute REG_HBM_MAP_T3_CH5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH6 : string;
  attribute REG_HBM_MAP_T3_CH6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH7 : string;
  attribute REG_HBM_MAP_T3_CH7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH8 : string;
  attribute REG_HBM_MAP_T3_CH8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH9 : string;
  attribute REG_HBM_MAP_T3_CH9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_MODE_SELECT : string;
  attribute REG_MODE_SELECT of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_OUTSTANDING_RD_TXN : string;
  attribute REG_OUTSTANDING_RD_TXN of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "7'b1000000";
  attribute REG_OUTSTANDING_WR_TXN : string;
  attribute REG_OUTSTANDING_WR_TXN of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "7'b1000000";
  attribute REG_PRIORITY : string;
  attribute REG_PRIORITY of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "2'b00";
  attribute REG_RD_AXPROT_SEL : string;
  attribute REG_RD_AXPROT_SEL of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "6'b000000";
  attribute REG_RD_RATE_CREDIT_DROP : string;
  attribute REG_RD_RATE_CREDIT_DROP of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "10'b0000000100";
  attribute REG_RD_RATE_CREDIT_LIMIT : string;
  attribute REG_RD_RATE_CREDIT_LIMIT of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "13'b0000100000000";
  attribute REG_RD_VCA_TOKEN0 : string;
  attribute REG_RD_VCA_TOKEN0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "8'b00110011";
  attribute REG_RPOISON_TO_SLVERR : string;
  attribute REG_RPOISON_TO_SLVERR of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "1'b0";
  attribute REG_RROB_RAM_SETTING : string;
  attribute REG_RROB_RAM_SETTING of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "9'b000010010";
  attribute REG_SMID_SEL : string;
  attribute REG_SMID_SEL of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "20'b00000000000000000000";
  attribute REG_SRC : string;
  attribute REG_SRC of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b000100000000";
  attribute REG_TBASE_AXI_TIMEOUT : string;
  attribute REG_TBASE_AXI_TIMEOUT of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "3'b001";
  attribute REG_TBASE_MODE_RLIMIT_RD : string;
  attribute REG_TBASE_MODE_RLIMIT_RD of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "3'b010";
  attribute REG_TBASE_MODE_RLIMIT_WR : string;
  attribute REG_TBASE_MODE_RLIMIT_WR of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "3'b010";
  attribute REG_TBASE_TRK_TIMEOUT : string;
  attribute REG_TBASE_TRK_TIMEOUT of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "3'b001";
  attribute REG_VC_MAP : string;
  attribute REG_VC_MAP of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "12'b111110101000";
  attribute REG_WBUF_LAUNCH_SIZE : string;
  attribute REG_WBUF_LAUNCH_SIZE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "6'b010000";
  attribute REG_WBUF_RAM_SETTING : string;
  attribute REG_WBUF_RAM_SETTING of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "9'b000010010";
  attribute REG_WR_AXPROT_SEL : string;
  attribute REG_WR_AXPROT_SEL of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "6'b000000";
  attribute REG_WR_RATE_CREDIT_DROP : string;
  attribute REG_WR_RATE_CREDIT_DROP of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "10'b0000000100";
  attribute REG_WR_RATE_CREDIT_LIMIT : string;
  attribute REG_WR_RATE_CREDIT_LIMIT of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "13'b0000100000000";
  attribute REG_WR_VCA_TOKEN0 : string;
  attribute REG_WR_VCA_TOKEN0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top : entity is "8'b00010000";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top is
  signal NLW_NOC_NMU128_INST_IF_NOC_NPP_IN_NOC_CREDIT_RETURN_EN_UNCONNECTED : STD_LOGIC;
  signal NLW_NOC_NMU128_INST_IF_NOC_NPP_OUT_NOC_FLIT_EN_UNCONNECTED : STD_LOGIC;
  signal NLW_NOC_NMU128_INST_IF_NOC_NPP_OUT_NOC_VALID_EN_UNCONNECTED : STD_LOGIC;
  signal NLW_NOC_NMU128_INST_IF_NOC_AXI_BUSER_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_NOC_NMU128_INST_IF_NOC_AXI_RUSER_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_NOC_NMU128_INST_IF_NOC_AXI_TDEST_UNCONNECTED : STD_LOGIC_VECTOR ( 9 downto 0 );
  attribute BOX_TYPE : string;
  attribute BOX_TYPE of NOC_NMU128_INST : label is "PRIMITIVE";
  attribute DONT_TOUCH : boolean;
  attribute DONT_TOUCH of NOC_NMU128_INST : label is std.standard.true;
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARID";
begin
NOC_NMU128_INST: unisim.vcomponents.NOC_NMU128
    generic map(
      REG_ADDR_DST0 => X"0000",
      REG_ADDR_DST1 => X"0000",
      REG_ADDR_DST10 => X"0000",
      REG_ADDR_DST11 => X"0000",
      REG_ADDR_DST12 => X"0000",
      REG_ADDR_DST13 => X"0000",
      REG_ADDR_DST14 => X"0000",
      REG_ADDR_DST15 => X"0000",
      REG_ADDR_DST2 => X"0000",
      REG_ADDR_DST3 => X"0000",
      REG_ADDR_DST4 => X"0000",
      REG_ADDR_DST5 => X"0000",
      REG_ADDR_DST6 => X"0000",
      REG_ADDR_DST7 => X"0000",
      REG_ADDR_DST8 => X"0000",
      REG_ADDR_DST9 => X"0000",
      REG_ADDR_ENABLE => X"0000",
      REG_ADDR_MADDR0 => X"00000000",
      REG_ADDR_MADDR1 => X"00000000",
      REG_ADDR_MADDR10 => X"00000000",
      REG_ADDR_MADDR11 => X"00000000",
      REG_ADDR_MADDR12 => X"00000000",
      REG_ADDR_MADDR13 => X"00000000",
      REG_ADDR_MADDR14 => X"00000000",
      REG_ADDR_MADDR15 => X"00000000",
      REG_ADDR_MADDR2 => X"00000000",
      REG_ADDR_MADDR3 => X"00000000",
      REG_ADDR_MADDR4 => X"00000000",
      REG_ADDR_MADDR5 => X"00000000",
      REG_ADDR_MADDR6 => X"00000000",
      REG_ADDR_MADDR7 => X"00000000",
      REG_ADDR_MADDR8 => X"00000000",
      REG_ADDR_MADDR9 => X"00000000",
      REG_ADDR_MASK0 => X"00000000",
      REG_ADDR_MASK1 => X"00000000",
      REG_ADDR_MASK10 => X"00000000",
      REG_ADDR_MASK11 => X"00000000",
      REG_ADDR_MASK12 => X"00000000",
      REG_ADDR_MASK13 => X"00000000",
      REG_ADDR_MASK14 => X"00000000",
      REG_ADDR_MASK15 => X"00000000",
      REG_ADDR_MASK2 => X"00000000",
      REG_ADDR_MASK3 => X"00000000",
      REG_ADDR_MASK4 => X"00000000",
      REG_ADDR_MASK5 => X"00000000",
      REG_ADDR_MASK6 => X"00000000",
      REG_ADDR_MASK7 => X"00000000",
      REG_ADDR_MASK8 => X"00000000",
      REG_ADDR_MASK9 => X"00000000",
      REG_ADDR_REMAP => X"0000",
      REG_ADDR_RPADDR0 => X"00000000",
      REG_ADDR_RPADDR1 => X"00000000",
      REG_ADDR_RPADDR10 => X"00000000",
      REG_ADDR_RPADDR11 => X"00000000",
      REG_ADDR_RPADDR12 => X"00000000",
      REG_ADDR_RPADDR13 => X"00000000",
      REG_ADDR_RPADDR14 => X"00000000",
      REG_ADDR_RPADDR15 => X"00000000",
      REG_ADDR_RPADDR2 => X"00000000",
      REG_ADDR_RPADDR3 => X"00000000",
      REG_ADDR_RPADDR4 => X"00000000",
      REG_ADDR_RPADDR5 => X"00000000",
      REG_ADDR_RPADDR6 => X"00000000",
      REG_ADDR_RPADDR7 => X"00000000",
      REG_ADDR_RPADDR8 => X"00000000",
      REG_ADDR_RPADDR9 => X"00000000",
      REG_ADR_MAP_CPM => X"FC0",
      REG_ADR_MAP_FPD_AFI_0 => X"FC0",
      REG_ADR_MAP_FPD_AFI_1 => X"FC0",
      REG_ADR_MAP_LPD_AFI_FS => X"FC0",
      REG_ADR_MAP_ME_ARRAY_0 => X"FC0",
      REG_ADR_MAP_ME_ARRAY_1 => X"FC0",
      REG_ADR_MAP_ME_ARRAY_2 => X"FC0",
      REG_ADR_MAP_ME_ARRAY_3 => X"FC0",
      REG_ADR_MAP_PCIE => X"FC0",
      REG_ADR_MAP_PMC => X"FC0",
      REG_ADR_MAP_PMC_ALIAS_0 => X"FC0",
      REG_ADR_MAP_PMC_ALIAS_1 => X"FC0",
      REG_ADR_MAP_PMC_ALIAS_2 => X"FC0",
      REG_ADR_MAP_PMC_ALIAS_3 => X"FC0",
      REG_ADR_MAP_QSPI => X"FC0",
      REG_ADR_MAP_STM_GIC => X"FC0",
      REG_ADR_MAP_XPDS => X"FC0",
      REG_AXI_NON_MOD_DISABLE => '0',
      REG_AXI_PAR_CHK => B"00",
      REG_CHOPSIZE => X"A",
      REG_DDR_ADR_MAP0 => B"110" & X"492",
      REG_DDR_ADR_MAP1 => B"010" & X"208",
      REG_DDR_ADR_MAP2 => B"001" & X"FFF",
      REG_DDR_ADR_MAP3 => B"010" & X"208",
      REG_DDR_ADR_MAP4 => B"001" & X"FFF",
      REG_DDR_ADR_MAP5 => B"001" & X"FFF",
      REG_DDR_ADR_MAP6 => B"001" & X"FFF",
      REG_DDR_DST_MAP0 => X"200",
      REG_DDR_DST_MAP1 => X"240",
      REG_DDR_DST_MAP2 => X"280",
      REG_DDR_DST_MAP3 => X"FC0",
      REG_DDR_DST_MAP4 => X"FC0",
      REG_DDR_DST_MAP5 => X"FC0",
      REG_DDR_DST_MAP6 => X"FC0",
      REG_DDR_DST_MAP7 => X"FC0",
      REG_DWIDTH => B"100",
      REG_ECC_CHK_EN => '1',
      REG_HBM_MAP_T0_CH0 => X"FC0",
      REG_HBM_MAP_T0_CH1 => X"FC0",
      REG_HBM_MAP_T0_CH10 => X"FC0",
      REG_HBM_MAP_T0_CH11 => X"FC0",
      REG_HBM_MAP_T0_CH12 => X"FC0",
      REG_HBM_MAP_T0_CH13 => X"FC0",
      REG_HBM_MAP_T0_CH14 => X"FC0",
      REG_HBM_MAP_T0_CH15 => X"FC0",
      REG_HBM_MAP_T0_CH2 => X"FC0",
      REG_HBM_MAP_T0_CH3 => X"FC0",
      REG_HBM_MAP_T0_CH4 => X"FC0",
      REG_HBM_MAP_T0_CH5 => X"FC0",
      REG_HBM_MAP_T0_CH6 => X"FC0",
      REG_HBM_MAP_T0_CH7 => X"FC0",
      REG_HBM_MAP_T0_CH8 => X"FC0",
      REG_HBM_MAP_T0_CH9 => X"FC0",
      REG_HBM_MAP_T1_CH0 => X"FC0",
      REG_HBM_MAP_T1_CH1 => X"FC0",
      REG_HBM_MAP_T1_CH10 => X"FC0",
      REG_HBM_MAP_T1_CH11 => X"FC0",
      REG_HBM_MAP_T1_CH12 => X"FC0",
      REG_HBM_MAP_T1_CH13 => X"FC0",
      REG_HBM_MAP_T1_CH14 => X"FC0",
      REG_HBM_MAP_T1_CH15 => X"FC0",
      REG_HBM_MAP_T1_CH2 => X"FC0",
      REG_HBM_MAP_T1_CH3 => X"FC0",
      REG_HBM_MAP_T1_CH4 => X"FC0",
      REG_HBM_MAP_T1_CH5 => X"FC0",
      REG_HBM_MAP_T1_CH6 => X"FC0",
      REG_HBM_MAP_T1_CH7 => X"FC0",
      REG_HBM_MAP_T1_CH8 => X"FC0",
      REG_HBM_MAP_T1_CH9 => X"FC0",
      REG_HBM_MAP_T2_CH0 => X"FC0",
      REG_HBM_MAP_T2_CH1 => X"FC0",
      REG_HBM_MAP_T2_CH10 => X"FC0",
      REG_HBM_MAP_T2_CH11 => X"FC0",
      REG_HBM_MAP_T2_CH12 => X"FC0",
      REG_HBM_MAP_T2_CH13 => X"FC0",
      REG_HBM_MAP_T2_CH14 => X"FC0",
      REG_HBM_MAP_T2_CH15 => X"FC0",
      REG_HBM_MAP_T2_CH2 => X"FC0",
      REG_HBM_MAP_T2_CH3 => X"FC0",
      REG_HBM_MAP_T2_CH4 => X"FC0",
      REG_HBM_MAP_T2_CH5 => X"FC0",
      REG_HBM_MAP_T2_CH6 => X"FC0",
      REG_HBM_MAP_T2_CH7 => X"FC0",
      REG_HBM_MAP_T2_CH8 => X"FC0",
      REG_HBM_MAP_T2_CH9 => X"FC0",
      REG_HBM_MAP_T3_CH0 => X"FC0",
      REG_HBM_MAP_T3_CH1 => X"FC0",
      REG_HBM_MAP_T3_CH10 => X"FC0",
      REG_HBM_MAP_T3_CH11 => X"FC0",
      REG_HBM_MAP_T3_CH12 => X"FC0",
      REG_HBM_MAP_T3_CH13 => X"FC0",
      REG_HBM_MAP_T3_CH14 => X"FC0",
      REG_HBM_MAP_T3_CH15 => X"FC0",
      REG_HBM_MAP_T3_CH2 => X"FC0",
      REG_HBM_MAP_T3_CH3 => X"FC0",
      REG_HBM_MAP_T3_CH4 => X"FC0",
      REG_HBM_MAP_T3_CH5 => X"FC0",
      REG_HBM_MAP_T3_CH6 => X"FC0",
      REG_HBM_MAP_T3_CH7 => X"FC0",
      REG_HBM_MAP_T3_CH8 => X"FC0",
      REG_HBM_MAP_T3_CH9 => X"FC0",
      REG_MODE_SELECT => X"0000",
      REG_OUTSTANDING_RD_TXN => B"100" & X"0",
      REG_OUTSTANDING_WR_TXN => B"100" & X"0",
      REG_PRIORITY => B"00",
      REG_RD_AXPROT_SEL => B"00" & X"0",
      REG_RD_RATE_CREDIT_DROP => B"00" & X"04",
      REG_RD_RATE_CREDIT_LIMIT => B"0" & X"100",
      REG_RD_VCA_TOKEN0 => X"33",
      REG_RPOISON_TO_SLVERR => '0',
      REG_RROB_RAM_SETTING => B"0" & X"12",
      REG_SMID_SEL => X"00000",
      REG_SRC => X"100",
      REG_TBASE_AXI_TIMEOUT => X"1",
      REG_TBASE_MODE_RLIMIT_RD => B"010",
      REG_TBASE_MODE_RLIMIT_WR => B"010",
      REG_TBASE_TRK_TIMEOUT => X"1",
      REG_VC_MAP => X"FA8",
      REG_WBUF_LAUNCH_SIZE => B"01" & X"0",
      REG_WBUF_RAM_SETTING => B"0" & X"12",
      REG_WR_AXPROT_SEL => B"00" & X"0",
      REG_WR_RATE_CREDIT_DROP => B"00" & X"04",
      REG_WR_RATE_CREDIT_LIMIT => B"0" & X"100",
      REG_WR_VCA_TOKEN0 => X"10"
    )
        port map (
      AXI_IN => AXI_IN,
      CLK => aclk,
      IF_NOC_AXI_ARADDR(63 downto 0) => IF_NOC_AXI_ARADDR(63 downto 0),
      IF_NOC_AXI_ARADDR_PAR(7 downto 0) => IF_NOC_AXI_ARUSER(17 downto 10),
      IF_NOC_AXI_ARBURST(1 downto 0) => IF_NOC_AXI_ARBURST(1 downto 0),
      IF_NOC_AXI_ARCACHE(3 downto 0) => IF_NOC_AXI_ARCACHE(3 downto 0),
      IF_NOC_AXI_ARID(15 downto 0) => IF_NOC_AXI_ARID(15 downto 0),
      IF_NOC_AXI_ARLEN(7 downto 0) => IF_NOC_AXI_ARLEN(7 downto 0),
      IF_NOC_AXI_ARLOCK(0) => IF_NOC_AXI_ARLOCK(0),
      IF_NOC_AXI_ARPROT(2 downto 0) => IF_NOC_AXI_ARPROT(2 downto 0),
      IF_NOC_AXI_ARQOS(3 downto 0) => IF_NOC_AXI_ARQOS(3 downto 0),
      IF_NOC_AXI_ARREADY => IF_NOC_AXI_ARREADY,
      IF_NOC_AXI_ARREGION(3 downto 0) => IF_NOC_AXI_ARREGION(3 downto 0),
      IF_NOC_AXI_ARSIZE(2 downto 0) => IF_NOC_AXI_ARSIZE(2 downto 0),
      IF_NOC_AXI_ARUSER(15 downto 10) => B"000000",
      IF_NOC_AXI_ARUSER(9 downto 0) => IF_NOC_AXI_ARUSER(9 downto 0),
      IF_NOC_AXI_ARVALID => IF_NOC_AXI_ARVALID,
      IF_NOC_AXI_AWADDR(63 downto 0) => IF_NOC_AXI_AWADDR(63 downto 0),
      IF_NOC_AXI_AWADDR_PAR(7 downto 0) => IF_NOC_AXI_AWUSER(17 downto 10),
      IF_NOC_AXI_AWBURST(1 downto 0) => IF_NOC_AXI_AWBURST(1 downto 0),
      IF_NOC_AXI_AWCACHE(3 downto 0) => IF_NOC_AXI_AWCACHE(3 downto 0),
      IF_NOC_AXI_AWID(15 downto 0) => IF_NOC_AXI_AWID(15 downto 0),
      IF_NOC_AXI_AWLEN(7 downto 0) => IF_NOC_AXI_AWLEN(7 downto 0),
      IF_NOC_AXI_AWLOCK(0) => IF_NOC_AXI_AWLOCK(0),
      IF_NOC_AXI_AWPROT(2 downto 0) => IF_NOC_AXI_AWPROT(2 downto 0),
      IF_NOC_AXI_AWQOS(3 downto 0) => IF_NOC_AXI_AWQOS(3 downto 0),
      IF_NOC_AXI_AWREADY => IF_NOC_AXI_AWREADY,
      IF_NOC_AXI_AWREGION(3 downto 0) => IF_NOC_AXI_AWREGION(3 downto 0),
      IF_NOC_AXI_AWSIZE(2 downto 0) => IF_NOC_AXI_AWSIZE(2 downto 0),
      IF_NOC_AXI_AWUSER(15 downto 10) => B"000000",
      IF_NOC_AXI_AWUSER(9 downto 0) => IF_NOC_AXI_AWUSER(9 downto 0),
      IF_NOC_AXI_AWVALID => IF_NOC_AXI_AWVALID,
      IF_NOC_AXI_BID(15 downto 0) => IF_NOC_AXI_BID(15 downto 0),
      IF_NOC_AXI_BREADY => IF_NOC_AXI_BREADY,
      IF_NOC_AXI_BRESP(1 downto 0) => IF_NOC_AXI_BRESP(1 downto 0),
      IF_NOC_AXI_BUSER(15 downto 0) => NLW_NOC_NMU128_INST_IF_NOC_AXI_BUSER_UNCONNECTED(15 downto 0),
      IF_NOC_AXI_BVALID => IF_NOC_AXI_BVALID,
      IF_NOC_AXI_RDATA(127 downto 0) => IF_NOC_AXI_RDATA(127 downto 0),
      IF_NOC_AXI_RDATA_PAR(15 downto 0) => IF_NOC_AXI_RUSER(16 downto 1),
      IF_NOC_AXI_RID(15 downto 0) => IF_NOC_AXI_RID(15 downto 0),
      IF_NOC_AXI_RLAST(0) => IF_NOC_AXI_RLAST(0),
      IF_NOC_AXI_RPOISON => IF_NOC_AXI_RUSER(0),
      IF_NOC_AXI_RREADY => IF_NOC_AXI_RREADY,
      IF_NOC_AXI_RRESP(1 downto 0) => IF_NOC_AXI_RRESP(1 downto 0),
      IF_NOC_AXI_RUSER(15 downto 0) => NLW_NOC_NMU128_INST_IF_NOC_AXI_RUSER_UNCONNECTED(15 downto 0),
      IF_NOC_AXI_RVALID => IF_NOC_AXI_RVALID,
      IF_NOC_AXI_TDEST(9 downto 0) => NLW_NOC_NMU128_INST_IF_NOC_AXI_TDEST_UNCONNECTED(9 downto 0),
      IF_NOC_AXI_WDATA(127 downto 0) => IF_NOC_AXI_WDATA(127 downto 0),
      IF_NOC_AXI_WDATA_PAR(15 downto 0) => IF_NOC_AXI_WUSER(16 downto 1),
      IF_NOC_AXI_WID(15 downto 0) => B"0000000000000000",
      IF_NOC_AXI_WLAST(0) => IF_NOC_AXI_WLAST(0),
      IF_NOC_AXI_WPOISON => IF_NOC_AXI_WUSER(0),
      IF_NOC_AXI_WREADY => IF_NOC_AXI_WREADY,
      IF_NOC_AXI_WSTRB(15 downto 0) => IF_NOC_AXI_WSTRB(15 downto 0),
      IF_NOC_AXI_WUSER(15 downto 0) => B"0000000000000000",
      IF_NOC_AXI_WVALID => IF_NOC_AXI_WVALID,
      IF_NOC_NPP_IN_NOC_CREDIT_RDY => IF_NOC_NPP_IN_NOC_CREDIT_RDY,
      IF_NOC_NPP_IN_NOC_CREDIT_RETURN(7 downto 0) => IF_NOC_NPP_IN_NOC_CREDIT_RETURN(7 downto 0),
      IF_NOC_NPP_IN_NOC_CREDIT_RETURN_EN => NLW_NOC_NMU128_INST_IF_NOC_NPP_IN_NOC_CREDIT_RETURN_EN_UNCONNECTED,
      IF_NOC_NPP_IN_NOC_FLIT(181 downto 0) => IF_NOC_NPP_IN_NOC_FLIT(181 downto 0),
      IF_NOC_NPP_IN_NOC_FLIT_EN => '1',
      IF_NOC_NPP_IN_NOC_VALID(7 downto 0) => IF_NOC_NPP_IN_NOC_VALID(7 downto 0),
      IF_NOC_NPP_IN_NOC_VALID_EN => '1',
      IF_NOC_NPP_OUT_NOC_CREDIT_RDY => IF_NOC_NPP_OUT_NOC_CREDIT_RDY,
      IF_NOC_NPP_OUT_NOC_CREDIT_RETURN(7 downto 0) => IF_NOC_NPP_OUT_NOC_CREDIT_RETURN(7 downto 0),
      IF_NOC_NPP_OUT_NOC_CREDIT_RETURN_EN => '1',
      IF_NOC_NPP_OUT_NOC_FLIT(181 downto 0) => IF_NOC_NPP_OUT_NOC_FLIT(181 downto 0),
      IF_NOC_NPP_OUT_NOC_FLIT_EN => NLW_NOC_NMU128_INST_IF_NOC_NPP_OUT_NOC_FLIT_EN_UNCONNECTED,
      IF_NOC_NPP_OUT_NOC_VALID(7 downto 0) => IF_NOC_NPP_OUT_NOC_VALID(7 downto 0),
      IF_NOC_NPP_OUT_NOC_VALID_EN => NLW_NOC_NMU128_INST_IF_NOC_NPP_OUT_NOC_VALID_EN_UNCONNECTED,
      NMU => NMU,
      NMU_RD_DEST_MODE => NMU_RD_DEST_MODE,
      NMU_RD_USR_DST(11 downto 0) => NMU_RD_USR_DST(11 downto 0),
      NMU_USR_INTERRUPT_IN(3 downto 0) => B"0000",
      NMU_WR_DEST_MODE => NMU_WR_DEST_MODE,
      NMU_WR_USR_DST(11 downto 0) => NMU_WR_USR_DST(11 downto 0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top is
  port (
    IF_NOC_AXI_WVALID : in STD_LOGIC;
    IF_NOC_AXI_WREADY : out STD_LOGIC;
    IF_NOC_AXI_WLAST : in STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_AWID : in STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_WDATA : in STD_LOGIC_VECTOR ( 127 downto 0 );
    IF_NOC_AXI_WSTRB : in STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_ARREADY : out STD_LOGIC;
    IF_NOC_AXI_AWREADY : out STD_LOGIC;
    IF_NOC_AXI_BID : out STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_BRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_BVALID : out STD_LOGIC;
    IF_NOC_AXI_RDATA : out STD_LOGIC_VECTOR ( 127 downto 0 );
    IF_NOC_AXI_RID : out STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_RLAST : out STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_RRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_RUSER : out STD_LOGIC_VECTOR ( 16 downto 0 );
    IF_NOC_AXI_RVALID : out STD_LOGIC;
    IF_NOC_NPP_IN_NOC_CREDIT_RETURN : out STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_NPP_OUT_NOC_CREDIT_RDY : out STD_LOGIC;
    IF_NOC_NPP_OUT_NOC_FLIT : out STD_LOGIC_VECTOR ( 181 downto 0 );
    IF_NOC_NPP_OUT_NOC_VALID : out STD_LOGIC_VECTOR ( 7 downto 0 );
    aclk : in STD_LOGIC;
    IF_NOC_AXI_ARADDR : in STD_LOGIC_VECTOR ( 63 downto 0 );
    IF_NOC_AXI_ARBURST : in STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_ARCACHE : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_ARID : in STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_ARLEN : in STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_AXI_ARLOCK : in STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_ARPROT : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_ARQOS : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_ARREGION : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_ARSIZE : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_ARUSER : in STD_LOGIC_VECTOR ( 17 downto 0 );
    NMU_RD_DEST_MODE : in STD_LOGIC;
    NMU_WR_DEST_MODE : in STD_LOGIC;
    IF_NOC_AXI_ARVALID : in STD_LOGIC;
    IF_NOC_AXI_AWADDR : in STD_LOGIC_VECTOR ( 63 downto 0 );
    IF_NOC_AXI_AWBURST : in STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_AWCACHE : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_AWLEN : in STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_AXI_AWLOCK : in STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_AWPROT : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_AWQOS : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_AWREGION : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_AWSIZE : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_AWUSER : in STD_LOGIC_VECTOR ( 17 downto 0 );
    IF_NOC_AXI_AWVALID : in STD_LOGIC;
    IF_NOC_AXI_BREADY : in STD_LOGIC;
    IF_NOC_AXI_RREADY : in STD_LOGIC;
    IF_NOC_AXI_WUSER : in STD_LOGIC_VECTOR ( 16 downto 0 );
    IF_NOC_NPP_IN_NOC_CREDIT_RDY : in STD_LOGIC;
    IF_NOC_NPP_IN_NOC_FLIT : in STD_LOGIC_VECTOR ( 181 downto 0 );
    IF_NOC_NPP_IN_NOC_VALID : in STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_NPP_OUT_NOC_CREDIT_RETURN : in STD_LOGIC_VECTOR ( 7 downto 0 );
    NMU : out STD_LOGIC;
    AXI_IN : in STD_LOGIC;
    NMU_WR_USR_DST : in STD_LOGIC_VECTOR ( 11 downto 0 );
    NMU_RD_USR_DST : in STD_LOGIC_VECTOR ( 11 downto 0 )
  );
  attribute REG_ADDR_DST0 : string;
  attribute REG_ADDR_DST0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST1 : string;
  attribute REG_ADDR_DST1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST10 : string;
  attribute REG_ADDR_DST10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST11 : string;
  attribute REG_ADDR_DST11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST12 : string;
  attribute REG_ADDR_DST12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST13 : string;
  attribute REG_ADDR_DST13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST14 : string;
  attribute REG_ADDR_DST14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST15 : string;
  attribute REG_ADDR_DST15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST2 : string;
  attribute REG_ADDR_DST2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST3 : string;
  attribute REG_ADDR_DST3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST4 : string;
  attribute REG_ADDR_DST4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST5 : string;
  attribute REG_ADDR_DST5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST6 : string;
  attribute REG_ADDR_DST6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST7 : string;
  attribute REG_ADDR_DST7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST8 : string;
  attribute REG_ADDR_DST8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST9 : string;
  attribute REG_ADDR_DST9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_ENABLE : string;
  attribute REG_ADDR_ENABLE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_MADDR0 : string;
  attribute REG_ADDR_MADDR0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR1 : string;
  attribute REG_ADDR_MADDR1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR10 : string;
  attribute REG_ADDR_MADDR10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR11 : string;
  attribute REG_ADDR_MADDR11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR12 : string;
  attribute REG_ADDR_MADDR12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR13 : string;
  attribute REG_ADDR_MADDR13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR14 : string;
  attribute REG_ADDR_MADDR14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR15 : string;
  attribute REG_ADDR_MADDR15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR2 : string;
  attribute REG_ADDR_MADDR2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR3 : string;
  attribute REG_ADDR_MADDR3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR4 : string;
  attribute REG_ADDR_MADDR4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR5 : string;
  attribute REG_ADDR_MADDR5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR6 : string;
  attribute REG_ADDR_MADDR6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR7 : string;
  attribute REG_ADDR_MADDR7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR8 : string;
  attribute REG_ADDR_MADDR8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR9 : string;
  attribute REG_ADDR_MADDR9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK0 : string;
  attribute REG_ADDR_MASK0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK1 : string;
  attribute REG_ADDR_MASK1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK10 : string;
  attribute REG_ADDR_MASK10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK11 : string;
  attribute REG_ADDR_MASK11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK12 : string;
  attribute REG_ADDR_MASK12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK13 : string;
  attribute REG_ADDR_MASK13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK14 : string;
  attribute REG_ADDR_MASK14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK15 : string;
  attribute REG_ADDR_MASK15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK2 : string;
  attribute REG_ADDR_MASK2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK3 : string;
  attribute REG_ADDR_MASK3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK4 : string;
  attribute REG_ADDR_MASK4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK5 : string;
  attribute REG_ADDR_MASK5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK6 : string;
  attribute REG_ADDR_MASK6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK7 : string;
  attribute REG_ADDR_MASK7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK8 : string;
  attribute REG_ADDR_MASK8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK9 : string;
  attribute REG_ADDR_MASK9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_REMAP : string;
  attribute REG_ADDR_REMAP of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_RPADDR0 : string;
  attribute REG_ADDR_RPADDR0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR1 : string;
  attribute REG_ADDR_RPADDR1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR10 : string;
  attribute REG_ADDR_RPADDR10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR11 : string;
  attribute REG_ADDR_RPADDR11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR12 : string;
  attribute REG_ADDR_RPADDR12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR13 : string;
  attribute REG_ADDR_RPADDR13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR14 : string;
  attribute REG_ADDR_RPADDR14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR15 : string;
  attribute REG_ADDR_RPADDR15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR2 : string;
  attribute REG_ADDR_RPADDR2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR3 : string;
  attribute REG_ADDR_RPADDR3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR4 : string;
  attribute REG_ADDR_RPADDR4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR5 : string;
  attribute REG_ADDR_RPADDR5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR6 : string;
  attribute REG_ADDR_RPADDR6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR7 : string;
  attribute REG_ADDR_RPADDR7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR8 : string;
  attribute REG_ADDR_RPADDR8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR9 : string;
  attribute REG_ADDR_RPADDR9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADR_MAP_CPM : string;
  attribute REG_ADR_MAP_CPM of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_FPD_AFI_0 : string;
  attribute REG_ADR_MAP_FPD_AFI_0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_FPD_AFI_1 : string;
  attribute REG_ADR_MAP_FPD_AFI_1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_LPD_AFI_FS : string;
  attribute REG_ADR_MAP_LPD_AFI_FS of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_0 : string;
  attribute REG_ADR_MAP_ME_ARRAY_0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_1 : string;
  attribute REG_ADR_MAP_ME_ARRAY_1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_2 : string;
  attribute REG_ADR_MAP_ME_ARRAY_2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_3 : string;
  attribute REG_ADR_MAP_ME_ARRAY_3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_PCIE : string;
  attribute REG_ADR_MAP_PCIE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_PMC : string;
  attribute REG_ADR_MAP_PMC of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_0 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_1 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_2 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_3 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_QSPI : string;
  attribute REG_ADR_MAP_QSPI of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_STM_GIC : string;
  attribute REG_ADR_MAP_STM_GIC of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_XPDS : string;
  attribute REG_ADR_MAP_XPDS of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_AXI_NON_MOD_DISABLE : string;
  attribute REG_AXI_NON_MOD_DISABLE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "1'b0";
  attribute REG_AXI_PAR_CHK : string;
  attribute REG_AXI_PAR_CHK of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "2'b00";
  attribute REG_CHOPSIZE : string;
  attribute REG_CHOPSIZE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "4'b1010";
  attribute REG_DDR_ADR_MAP0 : string;
  attribute REG_DDR_ADR_MAP0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "15'b110010010010010";
  attribute REG_DDR_ADR_MAP1 : string;
  attribute REG_DDR_ADR_MAP1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "15'b010001000001000";
  attribute REG_DDR_ADR_MAP2 : string;
  attribute REG_DDR_ADR_MAP2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "15'b001111111111111";
  attribute REG_DDR_ADR_MAP3 : string;
  attribute REG_DDR_ADR_MAP3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "15'b010001000001000";
  attribute REG_DDR_ADR_MAP4 : string;
  attribute REG_DDR_ADR_MAP4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "15'b001111111111111";
  attribute REG_DDR_ADR_MAP5 : string;
  attribute REG_DDR_ADR_MAP5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "15'b001111111111111";
  attribute REG_DDR_ADR_MAP6 : string;
  attribute REG_DDR_ADR_MAP6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "15'b001111111111111";
  attribute REG_DDR_DST_MAP0 : string;
  attribute REG_DDR_DST_MAP0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b001000000000";
  attribute REG_DDR_DST_MAP1 : string;
  attribute REG_DDR_DST_MAP1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b001001000000";
  attribute REG_DDR_DST_MAP2 : string;
  attribute REG_DDR_DST_MAP2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b001010000000";
  attribute REG_DDR_DST_MAP3 : string;
  attribute REG_DDR_DST_MAP3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_DDR_DST_MAP4 : string;
  attribute REG_DDR_DST_MAP4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_DDR_DST_MAP5 : string;
  attribute REG_DDR_DST_MAP5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_DDR_DST_MAP6 : string;
  attribute REG_DDR_DST_MAP6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_DDR_DST_MAP7 : string;
  attribute REG_DDR_DST_MAP7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_DWIDTH : string;
  attribute REG_DWIDTH of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "3'b100";
  attribute REG_ECC_CHK_EN : string;
  attribute REG_ECC_CHK_EN of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "1'b1";
  attribute REG_HBM_MAP_T0_CH0 : string;
  attribute REG_HBM_MAP_T0_CH0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH1 : string;
  attribute REG_HBM_MAP_T0_CH1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH10 : string;
  attribute REG_HBM_MAP_T0_CH10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH11 : string;
  attribute REG_HBM_MAP_T0_CH11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH12 : string;
  attribute REG_HBM_MAP_T0_CH12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH13 : string;
  attribute REG_HBM_MAP_T0_CH13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH14 : string;
  attribute REG_HBM_MAP_T0_CH14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH15 : string;
  attribute REG_HBM_MAP_T0_CH15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH2 : string;
  attribute REG_HBM_MAP_T0_CH2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH3 : string;
  attribute REG_HBM_MAP_T0_CH3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH4 : string;
  attribute REG_HBM_MAP_T0_CH4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH5 : string;
  attribute REG_HBM_MAP_T0_CH5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH6 : string;
  attribute REG_HBM_MAP_T0_CH6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH7 : string;
  attribute REG_HBM_MAP_T0_CH7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH8 : string;
  attribute REG_HBM_MAP_T0_CH8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH9 : string;
  attribute REG_HBM_MAP_T0_CH9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH0 : string;
  attribute REG_HBM_MAP_T1_CH0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH1 : string;
  attribute REG_HBM_MAP_T1_CH1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH10 : string;
  attribute REG_HBM_MAP_T1_CH10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH11 : string;
  attribute REG_HBM_MAP_T1_CH11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH12 : string;
  attribute REG_HBM_MAP_T1_CH12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH13 : string;
  attribute REG_HBM_MAP_T1_CH13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH14 : string;
  attribute REG_HBM_MAP_T1_CH14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH15 : string;
  attribute REG_HBM_MAP_T1_CH15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH2 : string;
  attribute REG_HBM_MAP_T1_CH2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH3 : string;
  attribute REG_HBM_MAP_T1_CH3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH4 : string;
  attribute REG_HBM_MAP_T1_CH4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH5 : string;
  attribute REG_HBM_MAP_T1_CH5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH6 : string;
  attribute REG_HBM_MAP_T1_CH6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH7 : string;
  attribute REG_HBM_MAP_T1_CH7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH8 : string;
  attribute REG_HBM_MAP_T1_CH8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH9 : string;
  attribute REG_HBM_MAP_T1_CH9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH0 : string;
  attribute REG_HBM_MAP_T2_CH0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH1 : string;
  attribute REG_HBM_MAP_T2_CH1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH10 : string;
  attribute REG_HBM_MAP_T2_CH10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH11 : string;
  attribute REG_HBM_MAP_T2_CH11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH12 : string;
  attribute REG_HBM_MAP_T2_CH12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH13 : string;
  attribute REG_HBM_MAP_T2_CH13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH14 : string;
  attribute REG_HBM_MAP_T2_CH14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH15 : string;
  attribute REG_HBM_MAP_T2_CH15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH2 : string;
  attribute REG_HBM_MAP_T2_CH2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH3 : string;
  attribute REG_HBM_MAP_T2_CH3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH4 : string;
  attribute REG_HBM_MAP_T2_CH4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH5 : string;
  attribute REG_HBM_MAP_T2_CH5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH6 : string;
  attribute REG_HBM_MAP_T2_CH6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH7 : string;
  attribute REG_HBM_MAP_T2_CH7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH8 : string;
  attribute REG_HBM_MAP_T2_CH8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH9 : string;
  attribute REG_HBM_MAP_T2_CH9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH0 : string;
  attribute REG_HBM_MAP_T3_CH0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH1 : string;
  attribute REG_HBM_MAP_T3_CH1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH10 : string;
  attribute REG_HBM_MAP_T3_CH10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH11 : string;
  attribute REG_HBM_MAP_T3_CH11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH12 : string;
  attribute REG_HBM_MAP_T3_CH12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH13 : string;
  attribute REG_HBM_MAP_T3_CH13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH14 : string;
  attribute REG_HBM_MAP_T3_CH14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH15 : string;
  attribute REG_HBM_MAP_T3_CH15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH2 : string;
  attribute REG_HBM_MAP_T3_CH2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH3 : string;
  attribute REG_HBM_MAP_T3_CH3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH4 : string;
  attribute REG_HBM_MAP_T3_CH4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH5 : string;
  attribute REG_HBM_MAP_T3_CH5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH6 : string;
  attribute REG_HBM_MAP_T3_CH6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH7 : string;
  attribute REG_HBM_MAP_T3_CH7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH8 : string;
  attribute REG_HBM_MAP_T3_CH8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH9 : string;
  attribute REG_HBM_MAP_T3_CH9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_MODE_SELECT : string;
  attribute REG_MODE_SELECT of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_OUTSTANDING_RD_TXN : string;
  attribute REG_OUTSTANDING_RD_TXN of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "7'b1000000";
  attribute REG_OUTSTANDING_WR_TXN : string;
  attribute REG_OUTSTANDING_WR_TXN of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "7'b1000000";
  attribute REG_PRIORITY : string;
  attribute REG_PRIORITY of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "2'b00";
  attribute REG_RD_AXPROT_SEL : string;
  attribute REG_RD_AXPROT_SEL of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "6'b000000";
  attribute REG_RD_RATE_CREDIT_DROP : string;
  attribute REG_RD_RATE_CREDIT_DROP of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "10'b0000000100";
  attribute REG_RD_RATE_CREDIT_LIMIT : string;
  attribute REG_RD_RATE_CREDIT_LIMIT of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "13'b0000100000000";
  attribute REG_RD_VCA_TOKEN0 : string;
  attribute REG_RD_VCA_TOKEN0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "8'b00110011";
  attribute REG_RPOISON_TO_SLVERR : string;
  attribute REG_RPOISON_TO_SLVERR of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "1'b0";
  attribute REG_RROB_RAM_SETTING : string;
  attribute REG_RROB_RAM_SETTING of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "9'b000010010";
  attribute REG_SMID_SEL : string;
  attribute REG_SMID_SEL of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "20'b00000000000000000000";
  attribute REG_SRC : string;
  attribute REG_SRC of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b000101000000";
  attribute REG_TBASE_AXI_TIMEOUT : string;
  attribute REG_TBASE_AXI_TIMEOUT of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "3'b001";
  attribute REG_TBASE_MODE_RLIMIT_RD : string;
  attribute REG_TBASE_MODE_RLIMIT_RD of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "3'b010";
  attribute REG_TBASE_MODE_RLIMIT_WR : string;
  attribute REG_TBASE_MODE_RLIMIT_WR of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "3'b010";
  attribute REG_TBASE_TRK_TIMEOUT : string;
  attribute REG_TBASE_TRK_TIMEOUT of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "3'b001";
  attribute REG_VC_MAP : string;
  attribute REG_VC_MAP of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "12'b111110101000";
  attribute REG_WBUF_LAUNCH_SIZE : string;
  attribute REG_WBUF_LAUNCH_SIZE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "6'b010000";
  attribute REG_WBUF_RAM_SETTING : string;
  attribute REG_WBUF_RAM_SETTING of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "9'b000010010";
  attribute REG_WR_AXPROT_SEL : string;
  attribute REG_WR_AXPROT_SEL of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "6'b000000";
  attribute REG_WR_RATE_CREDIT_DROP : string;
  attribute REG_WR_RATE_CREDIT_DROP of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "10'b0000000100";
  attribute REG_WR_RATE_CREDIT_LIMIT : string;
  attribute REG_WR_RATE_CREDIT_LIMIT of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "13'b0000100000000";
  attribute REG_WR_VCA_TOKEN0 : string;
  attribute REG_WR_VCA_TOKEN0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top : entity is "8'b00010000";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top is
  signal NLW_NOC_NMU128_INST_IF_NOC_NPP_IN_NOC_CREDIT_RETURN_EN_UNCONNECTED : STD_LOGIC;
  signal NLW_NOC_NMU128_INST_IF_NOC_NPP_OUT_NOC_FLIT_EN_UNCONNECTED : STD_LOGIC;
  signal NLW_NOC_NMU128_INST_IF_NOC_NPP_OUT_NOC_VALID_EN_UNCONNECTED : STD_LOGIC;
  signal NLW_NOC_NMU128_INST_IF_NOC_AXI_BUSER_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_NOC_NMU128_INST_IF_NOC_AXI_RUSER_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_NOC_NMU128_INST_IF_NOC_AXI_TDEST_UNCONNECTED : STD_LOGIC_VECTOR ( 9 downto 0 );
  attribute BOX_TYPE : string;
  attribute BOX_TYPE of NOC_NMU128_INST : label is "PRIMITIVE";
  attribute DONT_TOUCH : boolean;
  attribute DONT_TOUCH of NOC_NMU128_INST : label is std.standard.true;
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARID";
begin
NOC_NMU128_INST: unisim.vcomponents.NOC_NMU128
    generic map(
      REG_ADDR_DST0 => X"0000",
      REG_ADDR_DST1 => X"0000",
      REG_ADDR_DST10 => X"0000",
      REG_ADDR_DST11 => X"0000",
      REG_ADDR_DST12 => X"0000",
      REG_ADDR_DST13 => X"0000",
      REG_ADDR_DST14 => X"0000",
      REG_ADDR_DST15 => X"0000",
      REG_ADDR_DST2 => X"0000",
      REG_ADDR_DST3 => X"0000",
      REG_ADDR_DST4 => X"0000",
      REG_ADDR_DST5 => X"0000",
      REG_ADDR_DST6 => X"0000",
      REG_ADDR_DST7 => X"0000",
      REG_ADDR_DST8 => X"0000",
      REG_ADDR_DST9 => X"0000",
      REG_ADDR_ENABLE => X"0000",
      REG_ADDR_MADDR0 => X"00000000",
      REG_ADDR_MADDR1 => X"00000000",
      REG_ADDR_MADDR10 => X"00000000",
      REG_ADDR_MADDR11 => X"00000000",
      REG_ADDR_MADDR12 => X"00000000",
      REG_ADDR_MADDR13 => X"00000000",
      REG_ADDR_MADDR14 => X"00000000",
      REG_ADDR_MADDR15 => X"00000000",
      REG_ADDR_MADDR2 => X"00000000",
      REG_ADDR_MADDR3 => X"00000000",
      REG_ADDR_MADDR4 => X"00000000",
      REG_ADDR_MADDR5 => X"00000000",
      REG_ADDR_MADDR6 => X"00000000",
      REG_ADDR_MADDR7 => X"00000000",
      REG_ADDR_MADDR8 => X"00000000",
      REG_ADDR_MADDR9 => X"00000000",
      REG_ADDR_MASK0 => X"00000000",
      REG_ADDR_MASK1 => X"00000000",
      REG_ADDR_MASK10 => X"00000000",
      REG_ADDR_MASK11 => X"00000000",
      REG_ADDR_MASK12 => X"00000000",
      REG_ADDR_MASK13 => X"00000000",
      REG_ADDR_MASK14 => X"00000000",
      REG_ADDR_MASK15 => X"00000000",
      REG_ADDR_MASK2 => X"00000000",
      REG_ADDR_MASK3 => X"00000000",
      REG_ADDR_MASK4 => X"00000000",
      REG_ADDR_MASK5 => X"00000000",
      REG_ADDR_MASK6 => X"00000000",
      REG_ADDR_MASK7 => X"00000000",
      REG_ADDR_MASK8 => X"00000000",
      REG_ADDR_MASK9 => X"00000000",
      REG_ADDR_REMAP => X"0000",
      REG_ADDR_RPADDR0 => X"00000000",
      REG_ADDR_RPADDR1 => X"00000000",
      REG_ADDR_RPADDR10 => X"00000000",
      REG_ADDR_RPADDR11 => X"00000000",
      REG_ADDR_RPADDR12 => X"00000000",
      REG_ADDR_RPADDR13 => X"00000000",
      REG_ADDR_RPADDR14 => X"00000000",
      REG_ADDR_RPADDR15 => X"00000000",
      REG_ADDR_RPADDR2 => X"00000000",
      REG_ADDR_RPADDR3 => X"00000000",
      REG_ADDR_RPADDR4 => X"00000000",
      REG_ADDR_RPADDR5 => X"00000000",
      REG_ADDR_RPADDR6 => X"00000000",
      REG_ADDR_RPADDR7 => X"00000000",
      REG_ADDR_RPADDR8 => X"00000000",
      REG_ADDR_RPADDR9 => X"00000000",
      REG_ADR_MAP_CPM => X"FC0",
      REG_ADR_MAP_FPD_AFI_0 => X"FC0",
      REG_ADR_MAP_FPD_AFI_1 => X"FC0",
      REG_ADR_MAP_LPD_AFI_FS => X"FC0",
      REG_ADR_MAP_ME_ARRAY_0 => X"FC0",
      REG_ADR_MAP_ME_ARRAY_1 => X"FC0",
      REG_ADR_MAP_ME_ARRAY_2 => X"FC0",
      REG_ADR_MAP_ME_ARRAY_3 => X"FC0",
      REG_ADR_MAP_PCIE => X"FC0",
      REG_ADR_MAP_PMC => X"FC0",
      REG_ADR_MAP_PMC_ALIAS_0 => X"FC0",
      REG_ADR_MAP_PMC_ALIAS_1 => X"FC0",
      REG_ADR_MAP_PMC_ALIAS_2 => X"FC0",
      REG_ADR_MAP_PMC_ALIAS_3 => X"FC0",
      REG_ADR_MAP_QSPI => X"FC0",
      REG_ADR_MAP_STM_GIC => X"FC0",
      REG_ADR_MAP_XPDS => X"FC0",
      REG_AXI_NON_MOD_DISABLE => '0',
      REG_AXI_PAR_CHK => B"00",
      REG_CHOPSIZE => X"A",
      REG_DDR_ADR_MAP0 => B"110" & X"492",
      REG_DDR_ADR_MAP1 => B"010" & X"208",
      REG_DDR_ADR_MAP2 => B"001" & X"FFF",
      REG_DDR_ADR_MAP3 => B"010" & X"208",
      REG_DDR_ADR_MAP4 => B"001" & X"FFF",
      REG_DDR_ADR_MAP5 => B"001" & X"FFF",
      REG_DDR_ADR_MAP6 => B"001" & X"FFF",
      REG_DDR_DST_MAP0 => X"200",
      REG_DDR_DST_MAP1 => X"240",
      REG_DDR_DST_MAP2 => X"280",
      REG_DDR_DST_MAP3 => X"FC0",
      REG_DDR_DST_MAP4 => X"FC0",
      REG_DDR_DST_MAP5 => X"FC0",
      REG_DDR_DST_MAP6 => X"FC0",
      REG_DDR_DST_MAP7 => X"FC0",
      REG_DWIDTH => B"100",
      REG_ECC_CHK_EN => '1',
      REG_HBM_MAP_T0_CH0 => X"FC0",
      REG_HBM_MAP_T0_CH1 => X"FC0",
      REG_HBM_MAP_T0_CH10 => X"FC0",
      REG_HBM_MAP_T0_CH11 => X"FC0",
      REG_HBM_MAP_T0_CH12 => X"FC0",
      REG_HBM_MAP_T0_CH13 => X"FC0",
      REG_HBM_MAP_T0_CH14 => X"FC0",
      REG_HBM_MAP_T0_CH15 => X"FC0",
      REG_HBM_MAP_T0_CH2 => X"FC0",
      REG_HBM_MAP_T0_CH3 => X"FC0",
      REG_HBM_MAP_T0_CH4 => X"FC0",
      REG_HBM_MAP_T0_CH5 => X"FC0",
      REG_HBM_MAP_T0_CH6 => X"FC0",
      REG_HBM_MAP_T0_CH7 => X"FC0",
      REG_HBM_MAP_T0_CH8 => X"FC0",
      REG_HBM_MAP_T0_CH9 => X"FC0",
      REG_HBM_MAP_T1_CH0 => X"FC0",
      REG_HBM_MAP_T1_CH1 => X"FC0",
      REG_HBM_MAP_T1_CH10 => X"FC0",
      REG_HBM_MAP_T1_CH11 => X"FC0",
      REG_HBM_MAP_T1_CH12 => X"FC0",
      REG_HBM_MAP_T1_CH13 => X"FC0",
      REG_HBM_MAP_T1_CH14 => X"FC0",
      REG_HBM_MAP_T1_CH15 => X"FC0",
      REG_HBM_MAP_T1_CH2 => X"FC0",
      REG_HBM_MAP_T1_CH3 => X"FC0",
      REG_HBM_MAP_T1_CH4 => X"FC0",
      REG_HBM_MAP_T1_CH5 => X"FC0",
      REG_HBM_MAP_T1_CH6 => X"FC0",
      REG_HBM_MAP_T1_CH7 => X"FC0",
      REG_HBM_MAP_T1_CH8 => X"FC0",
      REG_HBM_MAP_T1_CH9 => X"FC0",
      REG_HBM_MAP_T2_CH0 => X"FC0",
      REG_HBM_MAP_T2_CH1 => X"FC0",
      REG_HBM_MAP_T2_CH10 => X"FC0",
      REG_HBM_MAP_T2_CH11 => X"FC0",
      REG_HBM_MAP_T2_CH12 => X"FC0",
      REG_HBM_MAP_T2_CH13 => X"FC0",
      REG_HBM_MAP_T2_CH14 => X"FC0",
      REG_HBM_MAP_T2_CH15 => X"FC0",
      REG_HBM_MAP_T2_CH2 => X"FC0",
      REG_HBM_MAP_T2_CH3 => X"FC0",
      REG_HBM_MAP_T2_CH4 => X"FC0",
      REG_HBM_MAP_T2_CH5 => X"FC0",
      REG_HBM_MAP_T2_CH6 => X"FC0",
      REG_HBM_MAP_T2_CH7 => X"FC0",
      REG_HBM_MAP_T2_CH8 => X"FC0",
      REG_HBM_MAP_T2_CH9 => X"FC0",
      REG_HBM_MAP_T3_CH0 => X"FC0",
      REG_HBM_MAP_T3_CH1 => X"FC0",
      REG_HBM_MAP_T3_CH10 => X"FC0",
      REG_HBM_MAP_T3_CH11 => X"FC0",
      REG_HBM_MAP_T3_CH12 => X"FC0",
      REG_HBM_MAP_T3_CH13 => X"FC0",
      REG_HBM_MAP_T3_CH14 => X"FC0",
      REG_HBM_MAP_T3_CH15 => X"FC0",
      REG_HBM_MAP_T3_CH2 => X"FC0",
      REG_HBM_MAP_T3_CH3 => X"FC0",
      REG_HBM_MAP_T3_CH4 => X"FC0",
      REG_HBM_MAP_T3_CH5 => X"FC0",
      REG_HBM_MAP_T3_CH6 => X"FC0",
      REG_HBM_MAP_T3_CH7 => X"FC0",
      REG_HBM_MAP_T3_CH8 => X"FC0",
      REG_HBM_MAP_T3_CH9 => X"FC0",
      REG_MODE_SELECT => X"0000",
      REG_OUTSTANDING_RD_TXN => B"100" & X"0",
      REG_OUTSTANDING_WR_TXN => B"100" & X"0",
      REG_PRIORITY => B"00",
      REG_RD_AXPROT_SEL => B"00" & X"0",
      REG_RD_RATE_CREDIT_DROP => B"00" & X"04",
      REG_RD_RATE_CREDIT_LIMIT => B"0" & X"100",
      REG_RD_VCA_TOKEN0 => X"33",
      REG_RPOISON_TO_SLVERR => '0',
      REG_RROB_RAM_SETTING => B"0" & X"12",
      REG_SMID_SEL => X"00000",
      REG_SRC => X"140",
      REG_TBASE_AXI_TIMEOUT => X"1",
      REG_TBASE_MODE_RLIMIT_RD => B"010",
      REG_TBASE_MODE_RLIMIT_WR => B"010",
      REG_TBASE_TRK_TIMEOUT => X"1",
      REG_VC_MAP => X"FA8",
      REG_WBUF_LAUNCH_SIZE => B"01" & X"0",
      REG_WBUF_RAM_SETTING => B"0" & X"12",
      REG_WR_AXPROT_SEL => B"00" & X"0",
      REG_WR_RATE_CREDIT_DROP => B"00" & X"04",
      REG_WR_RATE_CREDIT_LIMIT => B"0" & X"100",
      REG_WR_VCA_TOKEN0 => X"10"
    )
        port map (
      AXI_IN => AXI_IN,
      CLK => aclk,
      IF_NOC_AXI_ARADDR(63 downto 0) => IF_NOC_AXI_ARADDR(63 downto 0),
      IF_NOC_AXI_ARADDR_PAR(7 downto 0) => IF_NOC_AXI_ARUSER(17 downto 10),
      IF_NOC_AXI_ARBURST(1 downto 0) => IF_NOC_AXI_ARBURST(1 downto 0),
      IF_NOC_AXI_ARCACHE(3 downto 0) => IF_NOC_AXI_ARCACHE(3 downto 0),
      IF_NOC_AXI_ARID(15 downto 0) => IF_NOC_AXI_ARID(15 downto 0),
      IF_NOC_AXI_ARLEN(7 downto 0) => IF_NOC_AXI_ARLEN(7 downto 0),
      IF_NOC_AXI_ARLOCK(0) => IF_NOC_AXI_ARLOCK(0),
      IF_NOC_AXI_ARPROT(2 downto 0) => IF_NOC_AXI_ARPROT(2 downto 0),
      IF_NOC_AXI_ARQOS(3 downto 0) => IF_NOC_AXI_ARQOS(3 downto 0),
      IF_NOC_AXI_ARREADY => IF_NOC_AXI_ARREADY,
      IF_NOC_AXI_ARREGION(3 downto 0) => IF_NOC_AXI_ARREGION(3 downto 0),
      IF_NOC_AXI_ARSIZE(2 downto 0) => IF_NOC_AXI_ARSIZE(2 downto 0),
      IF_NOC_AXI_ARUSER(15 downto 10) => B"000000",
      IF_NOC_AXI_ARUSER(9 downto 0) => IF_NOC_AXI_ARUSER(9 downto 0),
      IF_NOC_AXI_ARVALID => IF_NOC_AXI_ARVALID,
      IF_NOC_AXI_AWADDR(63 downto 0) => IF_NOC_AXI_AWADDR(63 downto 0),
      IF_NOC_AXI_AWADDR_PAR(7 downto 0) => IF_NOC_AXI_AWUSER(17 downto 10),
      IF_NOC_AXI_AWBURST(1 downto 0) => IF_NOC_AXI_AWBURST(1 downto 0),
      IF_NOC_AXI_AWCACHE(3 downto 0) => IF_NOC_AXI_AWCACHE(3 downto 0),
      IF_NOC_AXI_AWID(15 downto 0) => IF_NOC_AXI_AWID(15 downto 0),
      IF_NOC_AXI_AWLEN(7 downto 0) => IF_NOC_AXI_AWLEN(7 downto 0),
      IF_NOC_AXI_AWLOCK(0) => IF_NOC_AXI_AWLOCK(0),
      IF_NOC_AXI_AWPROT(2 downto 0) => IF_NOC_AXI_AWPROT(2 downto 0),
      IF_NOC_AXI_AWQOS(3 downto 0) => IF_NOC_AXI_AWQOS(3 downto 0),
      IF_NOC_AXI_AWREADY => IF_NOC_AXI_AWREADY,
      IF_NOC_AXI_AWREGION(3 downto 0) => IF_NOC_AXI_AWREGION(3 downto 0),
      IF_NOC_AXI_AWSIZE(2 downto 0) => IF_NOC_AXI_AWSIZE(2 downto 0),
      IF_NOC_AXI_AWUSER(15 downto 10) => B"000000",
      IF_NOC_AXI_AWUSER(9 downto 0) => IF_NOC_AXI_AWUSER(9 downto 0),
      IF_NOC_AXI_AWVALID => IF_NOC_AXI_AWVALID,
      IF_NOC_AXI_BID(15 downto 0) => IF_NOC_AXI_BID(15 downto 0),
      IF_NOC_AXI_BREADY => IF_NOC_AXI_BREADY,
      IF_NOC_AXI_BRESP(1 downto 0) => IF_NOC_AXI_BRESP(1 downto 0),
      IF_NOC_AXI_BUSER(15 downto 0) => NLW_NOC_NMU128_INST_IF_NOC_AXI_BUSER_UNCONNECTED(15 downto 0),
      IF_NOC_AXI_BVALID => IF_NOC_AXI_BVALID,
      IF_NOC_AXI_RDATA(127 downto 0) => IF_NOC_AXI_RDATA(127 downto 0),
      IF_NOC_AXI_RDATA_PAR(15 downto 0) => IF_NOC_AXI_RUSER(16 downto 1),
      IF_NOC_AXI_RID(15 downto 0) => IF_NOC_AXI_RID(15 downto 0),
      IF_NOC_AXI_RLAST(0) => IF_NOC_AXI_RLAST(0),
      IF_NOC_AXI_RPOISON => IF_NOC_AXI_RUSER(0),
      IF_NOC_AXI_RREADY => IF_NOC_AXI_RREADY,
      IF_NOC_AXI_RRESP(1 downto 0) => IF_NOC_AXI_RRESP(1 downto 0),
      IF_NOC_AXI_RUSER(15 downto 0) => NLW_NOC_NMU128_INST_IF_NOC_AXI_RUSER_UNCONNECTED(15 downto 0),
      IF_NOC_AXI_RVALID => IF_NOC_AXI_RVALID,
      IF_NOC_AXI_TDEST(9 downto 0) => NLW_NOC_NMU128_INST_IF_NOC_AXI_TDEST_UNCONNECTED(9 downto 0),
      IF_NOC_AXI_WDATA(127 downto 0) => IF_NOC_AXI_WDATA(127 downto 0),
      IF_NOC_AXI_WDATA_PAR(15 downto 0) => IF_NOC_AXI_WUSER(16 downto 1),
      IF_NOC_AXI_WID(15 downto 0) => B"0000000000000000",
      IF_NOC_AXI_WLAST(0) => IF_NOC_AXI_WLAST(0),
      IF_NOC_AXI_WPOISON => IF_NOC_AXI_WUSER(0),
      IF_NOC_AXI_WREADY => IF_NOC_AXI_WREADY,
      IF_NOC_AXI_WSTRB(15 downto 0) => IF_NOC_AXI_WSTRB(15 downto 0),
      IF_NOC_AXI_WUSER(15 downto 0) => B"0000000000000000",
      IF_NOC_AXI_WVALID => IF_NOC_AXI_WVALID,
      IF_NOC_NPP_IN_NOC_CREDIT_RDY => IF_NOC_NPP_IN_NOC_CREDIT_RDY,
      IF_NOC_NPP_IN_NOC_CREDIT_RETURN(7 downto 0) => IF_NOC_NPP_IN_NOC_CREDIT_RETURN(7 downto 0),
      IF_NOC_NPP_IN_NOC_CREDIT_RETURN_EN => NLW_NOC_NMU128_INST_IF_NOC_NPP_IN_NOC_CREDIT_RETURN_EN_UNCONNECTED,
      IF_NOC_NPP_IN_NOC_FLIT(181 downto 0) => IF_NOC_NPP_IN_NOC_FLIT(181 downto 0),
      IF_NOC_NPP_IN_NOC_FLIT_EN => '1',
      IF_NOC_NPP_IN_NOC_VALID(7 downto 0) => IF_NOC_NPP_IN_NOC_VALID(7 downto 0),
      IF_NOC_NPP_IN_NOC_VALID_EN => '1',
      IF_NOC_NPP_OUT_NOC_CREDIT_RDY => IF_NOC_NPP_OUT_NOC_CREDIT_RDY,
      IF_NOC_NPP_OUT_NOC_CREDIT_RETURN(7 downto 0) => IF_NOC_NPP_OUT_NOC_CREDIT_RETURN(7 downto 0),
      IF_NOC_NPP_OUT_NOC_CREDIT_RETURN_EN => '1',
      IF_NOC_NPP_OUT_NOC_FLIT(181 downto 0) => IF_NOC_NPP_OUT_NOC_FLIT(181 downto 0),
      IF_NOC_NPP_OUT_NOC_FLIT_EN => NLW_NOC_NMU128_INST_IF_NOC_NPP_OUT_NOC_FLIT_EN_UNCONNECTED,
      IF_NOC_NPP_OUT_NOC_VALID(7 downto 0) => IF_NOC_NPP_OUT_NOC_VALID(7 downto 0),
      IF_NOC_NPP_OUT_NOC_VALID_EN => NLW_NOC_NMU128_INST_IF_NOC_NPP_OUT_NOC_VALID_EN_UNCONNECTED,
      NMU => NMU,
      NMU_RD_DEST_MODE => NMU_RD_DEST_MODE,
      NMU_RD_USR_DST(11 downto 0) => NMU_RD_USR_DST(11 downto 0),
      NMU_USR_INTERRUPT_IN(3 downto 0) => B"0000",
      NMU_WR_DEST_MODE => NMU_WR_DEST_MODE,
      NMU_WR_USR_DST(11 downto 0) => NMU_WR_USR_DST(11 downto 0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top is
  port (
    IF_NOC_AXI_WVALID : in STD_LOGIC;
    IF_NOC_AXI_WREADY : out STD_LOGIC;
    IF_NOC_AXI_WLAST : in STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_AWID : in STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_WDATA : in STD_LOGIC_VECTOR ( 127 downto 0 );
    IF_NOC_AXI_WSTRB : in STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_ARREADY : out STD_LOGIC;
    IF_NOC_AXI_AWREADY : out STD_LOGIC;
    IF_NOC_AXI_BID : out STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_BRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_BVALID : out STD_LOGIC;
    IF_NOC_AXI_RDATA : out STD_LOGIC_VECTOR ( 127 downto 0 );
    IF_NOC_AXI_RID : out STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_RLAST : out STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_RRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_RUSER : out STD_LOGIC_VECTOR ( 16 downto 0 );
    IF_NOC_AXI_RVALID : out STD_LOGIC;
    IF_NOC_NPP_IN_NOC_CREDIT_RETURN : out STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_NPP_OUT_NOC_CREDIT_RDY : out STD_LOGIC;
    IF_NOC_NPP_OUT_NOC_FLIT : out STD_LOGIC_VECTOR ( 181 downto 0 );
    IF_NOC_NPP_OUT_NOC_VALID : out STD_LOGIC_VECTOR ( 7 downto 0 );
    aclk : in STD_LOGIC;
    IF_NOC_AXI_ARADDR : in STD_LOGIC_VECTOR ( 63 downto 0 );
    IF_NOC_AXI_ARBURST : in STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_ARCACHE : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_ARID : in STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_ARLEN : in STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_AXI_ARLOCK : in STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_ARPROT : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_ARQOS : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_ARREGION : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_ARSIZE : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_ARUSER : in STD_LOGIC_VECTOR ( 17 downto 0 );
    NMU_RD_DEST_MODE : in STD_LOGIC;
    NMU_WR_DEST_MODE : in STD_LOGIC;
    IF_NOC_AXI_ARVALID : in STD_LOGIC;
    IF_NOC_AXI_AWADDR : in STD_LOGIC_VECTOR ( 63 downto 0 );
    IF_NOC_AXI_AWBURST : in STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_AWCACHE : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_AWLEN : in STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_AXI_AWLOCK : in STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_AWPROT : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_AWQOS : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_AWREGION : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_AWSIZE : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_AWUSER : in STD_LOGIC_VECTOR ( 17 downto 0 );
    IF_NOC_AXI_AWVALID : in STD_LOGIC;
    IF_NOC_AXI_BREADY : in STD_LOGIC;
    IF_NOC_AXI_RREADY : in STD_LOGIC;
    IF_NOC_AXI_WUSER : in STD_LOGIC_VECTOR ( 16 downto 0 );
    IF_NOC_NPP_IN_NOC_CREDIT_RDY : in STD_LOGIC;
    IF_NOC_NPP_IN_NOC_FLIT : in STD_LOGIC_VECTOR ( 181 downto 0 );
    IF_NOC_NPP_IN_NOC_VALID : in STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_NPP_OUT_NOC_CREDIT_RETURN : in STD_LOGIC_VECTOR ( 7 downto 0 );
    NMU : out STD_LOGIC;
    AXI_IN : in STD_LOGIC;
    NMU_WR_USR_DST : in STD_LOGIC_VECTOR ( 11 downto 0 );
    NMU_RD_USR_DST : in STD_LOGIC_VECTOR ( 11 downto 0 )
  );
  attribute REG_ADDR_DST0 : string;
  attribute REG_ADDR_DST0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST1 : string;
  attribute REG_ADDR_DST1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST10 : string;
  attribute REG_ADDR_DST10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST11 : string;
  attribute REG_ADDR_DST11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST12 : string;
  attribute REG_ADDR_DST12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST13 : string;
  attribute REG_ADDR_DST13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST14 : string;
  attribute REG_ADDR_DST14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST15 : string;
  attribute REG_ADDR_DST15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST2 : string;
  attribute REG_ADDR_DST2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST3 : string;
  attribute REG_ADDR_DST3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST4 : string;
  attribute REG_ADDR_DST4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST5 : string;
  attribute REG_ADDR_DST5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST6 : string;
  attribute REG_ADDR_DST6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST7 : string;
  attribute REG_ADDR_DST7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST8 : string;
  attribute REG_ADDR_DST8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST9 : string;
  attribute REG_ADDR_DST9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_ENABLE : string;
  attribute REG_ADDR_ENABLE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_MADDR0 : string;
  attribute REG_ADDR_MADDR0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR1 : string;
  attribute REG_ADDR_MADDR1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR10 : string;
  attribute REG_ADDR_MADDR10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR11 : string;
  attribute REG_ADDR_MADDR11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR12 : string;
  attribute REG_ADDR_MADDR12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR13 : string;
  attribute REG_ADDR_MADDR13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR14 : string;
  attribute REG_ADDR_MADDR14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR15 : string;
  attribute REG_ADDR_MADDR15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR2 : string;
  attribute REG_ADDR_MADDR2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR3 : string;
  attribute REG_ADDR_MADDR3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR4 : string;
  attribute REG_ADDR_MADDR4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR5 : string;
  attribute REG_ADDR_MADDR5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR6 : string;
  attribute REG_ADDR_MADDR6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR7 : string;
  attribute REG_ADDR_MADDR7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR8 : string;
  attribute REG_ADDR_MADDR8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR9 : string;
  attribute REG_ADDR_MADDR9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK0 : string;
  attribute REG_ADDR_MASK0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK1 : string;
  attribute REG_ADDR_MASK1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK10 : string;
  attribute REG_ADDR_MASK10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK11 : string;
  attribute REG_ADDR_MASK11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK12 : string;
  attribute REG_ADDR_MASK12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK13 : string;
  attribute REG_ADDR_MASK13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK14 : string;
  attribute REG_ADDR_MASK14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK15 : string;
  attribute REG_ADDR_MASK15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK2 : string;
  attribute REG_ADDR_MASK2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK3 : string;
  attribute REG_ADDR_MASK3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK4 : string;
  attribute REG_ADDR_MASK4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK5 : string;
  attribute REG_ADDR_MASK5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK6 : string;
  attribute REG_ADDR_MASK6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK7 : string;
  attribute REG_ADDR_MASK7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK8 : string;
  attribute REG_ADDR_MASK8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK9 : string;
  attribute REG_ADDR_MASK9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_REMAP : string;
  attribute REG_ADDR_REMAP of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_RPADDR0 : string;
  attribute REG_ADDR_RPADDR0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR1 : string;
  attribute REG_ADDR_RPADDR1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR10 : string;
  attribute REG_ADDR_RPADDR10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR11 : string;
  attribute REG_ADDR_RPADDR11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR12 : string;
  attribute REG_ADDR_RPADDR12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR13 : string;
  attribute REG_ADDR_RPADDR13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR14 : string;
  attribute REG_ADDR_RPADDR14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR15 : string;
  attribute REG_ADDR_RPADDR15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR2 : string;
  attribute REG_ADDR_RPADDR2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR3 : string;
  attribute REG_ADDR_RPADDR3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR4 : string;
  attribute REG_ADDR_RPADDR4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR5 : string;
  attribute REG_ADDR_RPADDR5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR6 : string;
  attribute REG_ADDR_RPADDR6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR7 : string;
  attribute REG_ADDR_RPADDR7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR8 : string;
  attribute REG_ADDR_RPADDR8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR9 : string;
  attribute REG_ADDR_RPADDR9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADR_MAP_CPM : string;
  attribute REG_ADR_MAP_CPM of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_FPD_AFI_0 : string;
  attribute REG_ADR_MAP_FPD_AFI_0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_FPD_AFI_1 : string;
  attribute REG_ADR_MAP_FPD_AFI_1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_LPD_AFI_FS : string;
  attribute REG_ADR_MAP_LPD_AFI_FS of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_0 : string;
  attribute REG_ADR_MAP_ME_ARRAY_0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_1 : string;
  attribute REG_ADR_MAP_ME_ARRAY_1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_2 : string;
  attribute REG_ADR_MAP_ME_ARRAY_2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_3 : string;
  attribute REG_ADR_MAP_ME_ARRAY_3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_PCIE : string;
  attribute REG_ADR_MAP_PCIE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_PMC : string;
  attribute REG_ADR_MAP_PMC of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_0 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_1 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_2 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_3 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_QSPI : string;
  attribute REG_ADR_MAP_QSPI of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_STM_GIC : string;
  attribute REG_ADR_MAP_STM_GIC of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_XPDS : string;
  attribute REG_ADR_MAP_XPDS of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_AXI_NON_MOD_DISABLE : string;
  attribute REG_AXI_NON_MOD_DISABLE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "1'b0";
  attribute REG_AXI_PAR_CHK : string;
  attribute REG_AXI_PAR_CHK of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "2'b00";
  attribute REG_CHOPSIZE : string;
  attribute REG_CHOPSIZE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "4'b1010";
  attribute REG_DDR_ADR_MAP0 : string;
  attribute REG_DDR_ADR_MAP0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "15'b110010010010010";
  attribute REG_DDR_ADR_MAP1 : string;
  attribute REG_DDR_ADR_MAP1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "15'b010001000001000";
  attribute REG_DDR_ADR_MAP2 : string;
  attribute REG_DDR_ADR_MAP2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "15'b001111111111111";
  attribute REG_DDR_ADR_MAP3 : string;
  attribute REG_DDR_ADR_MAP3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "15'b010001000001000";
  attribute REG_DDR_ADR_MAP4 : string;
  attribute REG_DDR_ADR_MAP4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "15'b001111111111111";
  attribute REG_DDR_ADR_MAP5 : string;
  attribute REG_DDR_ADR_MAP5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "15'b001111111111111";
  attribute REG_DDR_ADR_MAP6 : string;
  attribute REG_DDR_ADR_MAP6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "15'b001111111111111";
  attribute REG_DDR_DST_MAP0 : string;
  attribute REG_DDR_DST_MAP0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b001000000000";
  attribute REG_DDR_DST_MAP1 : string;
  attribute REG_DDR_DST_MAP1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b001001000000";
  attribute REG_DDR_DST_MAP2 : string;
  attribute REG_DDR_DST_MAP2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b001010000000";
  attribute REG_DDR_DST_MAP3 : string;
  attribute REG_DDR_DST_MAP3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_DDR_DST_MAP4 : string;
  attribute REG_DDR_DST_MAP4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_DDR_DST_MAP5 : string;
  attribute REG_DDR_DST_MAP5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_DDR_DST_MAP6 : string;
  attribute REG_DDR_DST_MAP6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_DDR_DST_MAP7 : string;
  attribute REG_DDR_DST_MAP7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_DWIDTH : string;
  attribute REG_DWIDTH of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "3'b100";
  attribute REG_ECC_CHK_EN : string;
  attribute REG_ECC_CHK_EN of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "1'b1";
  attribute REG_HBM_MAP_T0_CH0 : string;
  attribute REG_HBM_MAP_T0_CH0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH1 : string;
  attribute REG_HBM_MAP_T0_CH1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH10 : string;
  attribute REG_HBM_MAP_T0_CH10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH11 : string;
  attribute REG_HBM_MAP_T0_CH11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH12 : string;
  attribute REG_HBM_MAP_T0_CH12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH13 : string;
  attribute REG_HBM_MAP_T0_CH13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH14 : string;
  attribute REG_HBM_MAP_T0_CH14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH15 : string;
  attribute REG_HBM_MAP_T0_CH15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH2 : string;
  attribute REG_HBM_MAP_T0_CH2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH3 : string;
  attribute REG_HBM_MAP_T0_CH3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH4 : string;
  attribute REG_HBM_MAP_T0_CH4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH5 : string;
  attribute REG_HBM_MAP_T0_CH5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH6 : string;
  attribute REG_HBM_MAP_T0_CH6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH7 : string;
  attribute REG_HBM_MAP_T0_CH7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH8 : string;
  attribute REG_HBM_MAP_T0_CH8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH9 : string;
  attribute REG_HBM_MAP_T0_CH9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH0 : string;
  attribute REG_HBM_MAP_T1_CH0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH1 : string;
  attribute REG_HBM_MAP_T1_CH1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH10 : string;
  attribute REG_HBM_MAP_T1_CH10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH11 : string;
  attribute REG_HBM_MAP_T1_CH11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH12 : string;
  attribute REG_HBM_MAP_T1_CH12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH13 : string;
  attribute REG_HBM_MAP_T1_CH13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH14 : string;
  attribute REG_HBM_MAP_T1_CH14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH15 : string;
  attribute REG_HBM_MAP_T1_CH15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH2 : string;
  attribute REG_HBM_MAP_T1_CH2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH3 : string;
  attribute REG_HBM_MAP_T1_CH3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH4 : string;
  attribute REG_HBM_MAP_T1_CH4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH5 : string;
  attribute REG_HBM_MAP_T1_CH5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH6 : string;
  attribute REG_HBM_MAP_T1_CH6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH7 : string;
  attribute REG_HBM_MAP_T1_CH7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH8 : string;
  attribute REG_HBM_MAP_T1_CH8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH9 : string;
  attribute REG_HBM_MAP_T1_CH9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH0 : string;
  attribute REG_HBM_MAP_T2_CH0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH1 : string;
  attribute REG_HBM_MAP_T2_CH1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH10 : string;
  attribute REG_HBM_MAP_T2_CH10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH11 : string;
  attribute REG_HBM_MAP_T2_CH11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH12 : string;
  attribute REG_HBM_MAP_T2_CH12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH13 : string;
  attribute REG_HBM_MAP_T2_CH13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH14 : string;
  attribute REG_HBM_MAP_T2_CH14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH15 : string;
  attribute REG_HBM_MAP_T2_CH15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH2 : string;
  attribute REG_HBM_MAP_T2_CH2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH3 : string;
  attribute REG_HBM_MAP_T2_CH3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH4 : string;
  attribute REG_HBM_MAP_T2_CH4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH5 : string;
  attribute REG_HBM_MAP_T2_CH5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH6 : string;
  attribute REG_HBM_MAP_T2_CH6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH7 : string;
  attribute REG_HBM_MAP_T2_CH7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH8 : string;
  attribute REG_HBM_MAP_T2_CH8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH9 : string;
  attribute REG_HBM_MAP_T2_CH9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH0 : string;
  attribute REG_HBM_MAP_T3_CH0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH1 : string;
  attribute REG_HBM_MAP_T3_CH1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH10 : string;
  attribute REG_HBM_MAP_T3_CH10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH11 : string;
  attribute REG_HBM_MAP_T3_CH11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH12 : string;
  attribute REG_HBM_MAP_T3_CH12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH13 : string;
  attribute REG_HBM_MAP_T3_CH13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH14 : string;
  attribute REG_HBM_MAP_T3_CH14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH15 : string;
  attribute REG_HBM_MAP_T3_CH15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH2 : string;
  attribute REG_HBM_MAP_T3_CH2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH3 : string;
  attribute REG_HBM_MAP_T3_CH3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH4 : string;
  attribute REG_HBM_MAP_T3_CH4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH5 : string;
  attribute REG_HBM_MAP_T3_CH5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH6 : string;
  attribute REG_HBM_MAP_T3_CH6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH7 : string;
  attribute REG_HBM_MAP_T3_CH7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH8 : string;
  attribute REG_HBM_MAP_T3_CH8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH9 : string;
  attribute REG_HBM_MAP_T3_CH9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_MODE_SELECT : string;
  attribute REG_MODE_SELECT of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_OUTSTANDING_RD_TXN : string;
  attribute REG_OUTSTANDING_RD_TXN of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "7'b1000000";
  attribute REG_OUTSTANDING_WR_TXN : string;
  attribute REG_OUTSTANDING_WR_TXN of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "7'b1000000";
  attribute REG_PRIORITY : string;
  attribute REG_PRIORITY of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "2'b00";
  attribute REG_RD_AXPROT_SEL : string;
  attribute REG_RD_AXPROT_SEL of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "6'b000000";
  attribute REG_RD_RATE_CREDIT_DROP : string;
  attribute REG_RD_RATE_CREDIT_DROP of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "10'b0000000100";
  attribute REG_RD_RATE_CREDIT_LIMIT : string;
  attribute REG_RD_RATE_CREDIT_LIMIT of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "13'b0000100000000";
  attribute REG_RD_VCA_TOKEN0 : string;
  attribute REG_RD_VCA_TOKEN0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "8'b00110011";
  attribute REG_RPOISON_TO_SLVERR : string;
  attribute REG_RPOISON_TO_SLVERR of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "1'b0";
  attribute REG_RROB_RAM_SETTING : string;
  attribute REG_RROB_RAM_SETTING of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "9'b000010010";
  attribute REG_SMID_SEL : string;
  attribute REG_SMID_SEL of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "20'b00000000000000000000";
  attribute REG_SRC : string;
  attribute REG_SRC of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b000110000000";
  attribute REG_TBASE_AXI_TIMEOUT : string;
  attribute REG_TBASE_AXI_TIMEOUT of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "3'b001";
  attribute REG_TBASE_MODE_RLIMIT_RD : string;
  attribute REG_TBASE_MODE_RLIMIT_RD of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "3'b010";
  attribute REG_TBASE_MODE_RLIMIT_WR : string;
  attribute REG_TBASE_MODE_RLIMIT_WR of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "3'b010";
  attribute REG_TBASE_TRK_TIMEOUT : string;
  attribute REG_TBASE_TRK_TIMEOUT of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "3'b001";
  attribute REG_VC_MAP : string;
  attribute REG_VC_MAP of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "12'b111110101000";
  attribute REG_WBUF_LAUNCH_SIZE : string;
  attribute REG_WBUF_LAUNCH_SIZE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "6'b010000";
  attribute REG_WBUF_RAM_SETTING : string;
  attribute REG_WBUF_RAM_SETTING of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "9'b000010010";
  attribute REG_WR_AXPROT_SEL : string;
  attribute REG_WR_AXPROT_SEL of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "6'b000000";
  attribute REG_WR_RATE_CREDIT_DROP : string;
  attribute REG_WR_RATE_CREDIT_DROP of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "10'b0000000100";
  attribute REG_WR_RATE_CREDIT_LIMIT : string;
  attribute REG_WR_RATE_CREDIT_LIMIT of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "13'b0000100000000";
  attribute REG_WR_VCA_TOKEN0 : string;
  attribute REG_WR_VCA_TOKEN0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top : entity is "8'b00010000";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top is
  signal NLW_NOC_NMU128_INST_IF_NOC_NPP_IN_NOC_CREDIT_RETURN_EN_UNCONNECTED : STD_LOGIC;
  signal NLW_NOC_NMU128_INST_IF_NOC_NPP_OUT_NOC_FLIT_EN_UNCONNECTED : STD_LOGIC;
  signal NLW_NOC_NMU128_INST_IF_NOC_NPP_OUT_NOC_VALID_EN_UNCONNECTED : STD_LOGIC;
  signal NLW_NOC_NMU128_INST_IF_NOC_AXI_BUSER_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_NOC_NMU128_INST_IF_NOC_AXI_RUSER_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_NOC_NMU128_INST_IF_NOC_AXI_TDEST_UNCONNECTED : STD_LOGIC_VECTOR ( 9 downto 0 );
  attribute BOX_TYPE : string;
  attribute BOX_TYPE of NOC_NMU128_INST : label is "PRIMITIVE";
  attribute DONT_TOUCH : boolean;
  attribute DONT_TOUCH of NOC_NMU128_INST : label is std.standard.true;
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARID";
begin
NOC_NMU128_INST: unisim.vcomponents.NOC_NMU128
    generic map(
      REG_ADDR_DST0 => X"0000",
      REG_ADDR_DST1 => X"0000",
      REG_ADDR_DST10 => X"0000",
      REG_ADDR_DST11 => X"0000",
      REG_ADDR_DST12 => X"0000",
      REG_ADDR_DST13 => X"0000",
      REG_ADDR_DST14 => X"0000",
      REG_ADDR_DST15 => X"0000",
      REG_ADDR_DST2 => X"0000",
      REG_ADDR_DST3 => X"0000",
      REG_ADDR_DST4 => X"0000",
      REG_ADDR_DST5 => X"0000",
      REG_ADDR_DST6 => X"0000",
      REG_ADDR_DST7 => X"0000",
      REG_ADDR_DST8 => X"0000",
      REG_ADDR_DST9 => X"0000",
      REG_ADDR_ENABLE => X"0000",
      REG_ADDR_MADDR0 => X"00000000",
      REG_ADDR_MADDR1 => X"00000000",
      REG_ADDR_MADDR10 => X"00000000",
      REG_ADDR_MADDR11 => X"00000000",
      REG_ADDR_MADDR12 => X"00000000",
      REG_ADDR_MADDR13 => X"00000000",
      REG_ADDR_MADDR14 => X"00000000",
      REG_ADDR_MADDR15 => X"00000000",
      REG_ADDR_MADDR2 => X"00000000",
      REG_ADDR_MADDR3 => X"00000000",
      REG_ADDR_MADDR4 => X"00000000",
      REG_ADDR_MADDR5 => X"00000000",
      REG_ADDR_MADDR6 => X"00000000",
      REG_ADDR_MADDR7 => X"00000000",
      REG_ADDR_MADDR8 => X"00000000",
      REG_ADDR_MADDR9 => X"00000000",
      REG_ADDR_MASK0 => X"00000000",
      REG_ADDR_MASK1 => X"00000000",
      REG_ADDR_MASK10 => X"00000000",
      REG_ADDR_MASK11 => X"00000000",
      REG_ADDR_MASK12 => X"00000000",
      REG_ADDR_MASK13 => X"00000000",
      REG_ADDR_MASK14 => X"00000000",
      REG_ADDR_MASK15 => X"00000000",
      REG_ADDR_MASK2 => X"00000000",
      REG_ADDR_MASK3 => X"00000000",
      REG_ADDR_MASK4 => X"00000000",
      REG_ADDR_MASK5 => X"00000000",
      REG_ADDR_MASK6 => X"00000000",
      REG_ADDR_MASK7 => X"00000000",
      REG_ADDR_MASK8 => X"00000000",
      REG_ADDR_MASK9 => X"00000000",
      REG_ADDR_REMAP => X"0000",
      REG_ADDR_RPADDR0 => X"00000000",
      REG_ADDR_RPADDR1 => X"00000000",
      REG_ADDR_RPADDR10 => X"00000000",
      REG_ADDR_RPADDR11 => X"00000000",
      REG_ADDR_RPADDR12 => X"00000000",
      REG_ADDR_RPADDR13 => X"00000000",
      REG_ADDR_RPADDR14 => X"00000000",
      REG_ADDR_RPADDR15 => X"00000000",
      REG_ADDR_RPADDR2 => X"00000000",
      REG_ADDR_RPADDR3 => X"00000000",
      REG_ADDR_RPADDR4 => X"00000000",
      REG_ADDR_RPADDR5 => X"00000000",
      REG_ADDR_RPADDR6 => X"00000000",
      REG_ADDR_RPADDR7 => X"00000000",
      REG_ADDR_RPADDR8 => X"00000000",
      REG_ADDR_RPADDR9 => X"00000000",
      REG_ADR_MAP_CPM => X"FC0",
      REG_ADR_MAP_FPD_AFI_0 => X"FC0",
      REG_ADR_MAP_FPD_AFI_1 => X"FC0",
      REG_ADR_MAP_LPD_AFI_FS => X"FC0",
      REG_ADR_MAP_ME_ARRAY_0 => X"FC0",
      REG_ADR_MAP_ME_ARRAY_1 => X"FC0",
      REG_ADR_MAP_ME_ARRAY_2 => X"FC0",
      REG_ADR_MAP_ME_ARRAY_3 => X"FC0",
      REG_ADR_MAP_PCIE => X"FC0",
      REG_ADR_MAP_PMC => X"FC0",
      REG_ADR_MAP_PMC_ALIAS_0 => X"FC0",
      REG_ADR_MAP_PMC_ALIAS_1 => X"FC0",
      REG_ADR_MAP_PMC_ALIAS_2 => X"FC0",
      REG_ADR_MAP_PMC_ALIAS_3 => X"FC0",
      REG_ADR_MAP_QSPI => X"FC0",
      REG_ADR_MAP_STM_GIC => X"FC0",
      REG_ADR_MAP_XPDS => X"FC0",
      REG_AXI_NON_MOD_DISABLE => '0',
      REG_AXI_PAR_CHK => B"00",
      REG_CHOPSIZE => X"A",
      REG_DDR_ADR_MAP0 => B"110" & X"492",
      REG_DDR_ADR_MAP1 => B"010" & X"208",
      REG_DDR_ADR_MAP2 => B"001" & X"FFF",
      REG_DDR_ADR_MAP3 => B"010" & X"208",
      REG_DDR_ADR_MAP4 => B"001" & X"FFF",
      REG_DDR_ADR_MAP5 => B"001" & X"FFF",
      REG_DDR_ADR_MAP6 => B"001" & X"FFF",
      REG_DDR_DST_MAP0 => X"200",
      REG_DDR_DST_MAP1 => X"240",
      REG_DDR_DST_MAP2 => X"280",
      REG_DDR_DST_MAP3 => X"FC0",
      REG_DDR_DST_MAP4 => X"FC0",
      REG_DDR_DST_MAP5 => X"FC0",
      REG_DDR_DST_MAP6 => X"FC0",
      REG_DDR_DST_MAP7 => X"FC0",
      REG_DWIDTH => B"100",
      REG_ECC_CHK_EN => '1',
      REG_HBM_MAP_T0_CH0 => X"FC0",
      REG_HBM_MAP_T0_CH1 => X"FC0",
      REG_HBM_MAP_T0_CH10 => X"FC0",
      REG_HBM_MAP_T0_CH11 => X"FC0",
      REG_HBM_MAP_T0_CH12 => X"FC0",
      REG_HBM_MAP_T0_CH13 => X"FC0",
      REG_HBM_MAP_T0_CH14 => X"FC0",
      REG_HBM_MAP_T0_CH15 => X"FC0",
      REG_HBM_MAP_T0_CH2 => X"FC0",
      REG_HBM_MAP_T0_CH3 => X"FC0",
      REG_HBM_MAP_T0_CH4 => X"FC0",
      REG_HBM_MAP_T0_CH5 => X"FC0",
      REG_HBM_MAP_T0_CH6 => X"FC0",
      REG_HBM_MAP_T0_CH7 => X"FC0",
      REG_HBM_MAP_T0_CH8 => X"FC0",
      REG_HBM_MAP_T0_CH9 => X"FC0",
      REG_HBM_MAP_T1_CH0 => X"FC0",
      REG_HBM_MAP_T1_CH1 => X"FC0",
      REG_HBM_MAP_T1_CH10 => X"FC0",
      REG_HBM_MAP_T1_CH11 => X"FC0",
      REG_HBM_MAP_T1_CH12 => X"FC0",
      REG_HBM_MAP_T1_CH13 => X"FC0",
      REG_HBM_MAP_T1_CH14 => X"FC0",
      REG_HBM_MAP_T1_CH15 => X"FC0",
      REG_HBM_MAP_T1_CH2 => X"FC0",
      REG_HBM_MAP_T1_CH3 => X"FC0",
      REG_HBM_MAP_T1_CH4 => X"FC0",
      REG_HBM_MAP_T1_CH5 => X"FC0",
      REG_HBM_MAP_T1_CH6 => X"FC0",
      REG_HBM_MAP_T1_CH7 => X"FC0",
      REG_HBM_MAP_T1_CH8 => X"FC0",
      REG_HBM_MAP_T1_CH9 => X"FC0",
      REG_HBM_MAP_T2_CH0 => X"FC0",
      REG_HBM_MAP_T2_CH1 => X"FC0",
      REG_HBM_MAP_T2_CH10 => X"FC0",
      REG_HBM_MAP_T2_CH11 => X"FC0",
      REG_HBM_MAP_T2_CH12 => X"FC0",
      REG_HBM_MAP_T2_CH13 => X"FC0",
      REG_HBM_MAP_T2_CH14 => X"FC0",
      REG_HBM_MAP_T2_CH15 => X"FC0",
      REG_HBM_MAP_T2_CH2 => X"FC0",
      REG_HBM_MAP_T2_CH3 => X"FC0",
      REG_HBM_MAP_T2_CH4 => X"FC0",
      REG_HBM_MAP_T2_CH5 => X"FC0",
      REG_HBM_MAP_T2_CH6 => X"FC0",
      REG_HBM_MAP_T2_CH7 => X"FC0",
      REG_HBM_MAP_T2_CH8 => X"FC0",
      REG_HBM_MAP_T2_CH9 => X"FC0",
      REG_HBM_MAP_T3_CH0 => X"FC0",
      REG_HBM_MAP_T3_CH1 => X"FC0",
      REG_HBM_MAP_T3_CH10 => X"FC0",
      REG_HBM_MAP_T3_CH11 => X"FC0",
      REG_HBM_MAP_T3_CH12 => X"FC0",
      REG_HBM_MAP_T3_CH13 => X"FC0",
      REG_HBM_MAP_T3_CH14 => X"FC0",
      REG_HBM_MAP_T3_CH15 => X"FC0",
      REG_HBM_MAP_T3_CH2 => X"FC0",
      REG_HBM_MAP_T3_CH3 => X"FC0",
      REG_HBM_MAP_T3_CH4 => X"FC0",
      REG_HBM_MAP_T3_CH5 => X"FC0",
      REG_HBM_MAP_T3_CH6 => X"FC0",
      REG_HBM_MAP_T3_CH7 => X"FC0",
      REG_HBM_MAP_T3_CH8 => X"FC0",
      REG_HBM_MAP_T3_CH9 => X"FC0",
      REG_MODE_SELECT => X"0000",
      REG_OUTSTANDING_RD_TXN => B"100" & X"0",
      REG_OUTSTANDING_WR_TXN => B"100" & X"0",
      REG_PRIORITY => B"00",
      REG_RD_AXPROT_SEL => B"00" & X"0",
      REG_RD_RATE_CREDIT_DROP => B"00" & X"04",
      REG_RD_RATE_CREDIT_LIMIT => B"0" & X"100",
      REG_RD_VCA_TOKEN0 => X"33",
      REG_RPOISON_TO_SLVERR => '0',
      REG_RROB_RAM_SETTING => B"0" & X"12",
      REG_SMID_SEL => X"00000",
      REG_SRC => X"180",
      REG_TBASE_AXI_TIMEOUT => X"1",
      REG_TBASE_MODE_RLIMIT_RD => B"010",
      REG_TBASE_MODE_RLIMIT_WR => B"010",
      REG_TBASE_TRK_TIMEOUT => X"1",
      REG_VC_MAP => X"FA8",
      REG_WBUF_LAUNCH_SIZE => B"01" & X"0",
      REG_WBUF_RAM_SETTING => B"0" & X"12",
      REG_WR_AXPROT_SEL => B"00" & X"0",
      REG_WR_RATE_CREDIT_DROP => B"00" & X"04",
      REG_WR_RATE_CREDIT_LIMIT => B"0" & X"100",
      REG_WR_VCA_TOKEN0 => X"10"
    )
        port map (
      AXI_IN => AXI_IN,
      CLK => aclk,
      IF_NOC_AXI_ARADDR(63 downto 0) => IF_NOC_AXI_ARADDR(63 downto 0),
      IF_NOC_AXI_ARADDR_PAR(7 downto 0) => IF_NOC_AXI_ARUSER(17 downto 10),
      IF_NOC_AXI_ARBURST(1 downto 0) => IF_NOC_AXI_ARBURST(1 downto 0),
      IF_NOC_AXI_ARCACHE(3 downto 0) => IF_NOC_AXI_ARCACHE(3 downto 0),
      IF_NOC_AXI_ARID(15 downto 0) => IF_NOC_AXI_ARID(15 downto 0),
      IF_NOC_AXI_ARLEN(7 downto 0) => IF_NOC_AXI_ARLEN(7 downto 0),
      IF_NOC_AXI_ARLOCK(0) => IF_NOC_AXI_ARLOCK(0),
      IF_NOC_AXI_ARPROT(2 downto 0) => IF_NOC_AXI_ARPROT(2 downto 0),
      IF_NOC_AXI_ARQOS(3 downto 0) => IF_NOC_AXI_ARQOS(3 downto 0),
      IF_NOC_AXI_ARREADY => IF_NOC_AXI_ARREADY,
      IF_NOC_AXI_ARREGION(3 downto 0) => IF_NOC_AXI_ARREGION(3 downto 0),
      IF_NOC_AXI_ARSIZE(2 downto 0) => IF_NOC_AXI_ARSIZE(2 downto 0),
      IF_NOC_AXI_ARUSER(15 downto 10) => B"000000",
      IF_NOC_AXI_ARUSER(9 downto 0) => IF_NOC_AXI_ARUSER(9 downto 0),
      IF_NOC_AXI_ARVALID => IF_NOC_AXI_ARVALID,
      IF_NOC_AXI_AWADDR(63 downto 0) => IF_NOC_AXI_AWADDR(63 downto 0),
      IF_NOC_AXI_AWADDR_PAR(7 downto 0) => IF_NOC_AXI_AWUSER(17 downto 10),
      IF_NOC_AXI_AWBURST(1 downto 0) => IF_NOC_AXI_AWBURST(1 downto 0),
      IF_NOC_AXI_AWCACHE(3 downto 0) => IF_NOC_AXI_AWCACHE(3 downto 0),
      IF_NOC_AXI_AWID(15 downto 0) => IF_NOC_AXI_AWID(15 downto 0),
      IF_NOC_AXI_AWLEN(7 downto 0) => IF_NOC_AXI_AWLEN(7 downto 0),
      IF_NOC_AXI_AWLOCK(0) => IF_NOC_AXI_AWLOCK(0),
      IF_NOC_AXI_AWPROT(2 downto 0) => IF_NOC_AXI_AWPROT(2 downto 0),
      IF_NOC_AXI_AWQOS(3 downto 0) => IF_NOC_AXI_AWQOS(3 downto 0),
      IF_NOC_AXI_AWREADY => IF_NOC_AXI_AWREADY,
      IF_NOC_AXI_AWREGION(3 downto 0) => IF_NOC_AXI_AWREGION(3 downto 0),
      IF_NOC_AXI_AWSIZE(2 downto 0) => IF_NOC_AXI_AWSIZE(2 downto 0),
      IF_NOC_AXI_AWUSER(15 downto 10) => B"000000",
      IF_NOC_AXI_AWUSER(9 downto 0) => IF_NOC_AXI_AWUSER(9 downto 0),
      IF_NOC_AXI_AWVALID => IF_NOC_AXI_AWVALID,
      IF_NOC_AXI_BID(15 downto 0) => IF_NOC_AXI_BID(15 downto 0),
      IF_NOC_AXI_BREADY => IF_NOC_AXI_BREADY,
      IF_NOC_AXI_BRESP(1 downto 0) => IF_NOC_AXI_BRESP(1 downto 0),
      IF_NOC_AXI_BUSER(15 downto 0) => NLW_NOC_NMU128_INST_IF_NOC_AXI_BUSER_UNCONNECTED(15 downto 0),
      IF_NOC_AXI_BVALID => IF_NOC_AXI_BVALID,
      IF_NOC_AXI_RDATA(127 downto 0) => IF_NOC_AXI_RDATA(127 downto 0),
      IF_NOC_AXI_RDATA_PAR(15 downto 0) => IF_NOC_AXI_RUSER(16 downto 1),
      IF_NOC_AXI_RID(15 downto 0) => IF_NOC_AXI_RID(15 downto 0),
      IF_NOC_AXI_RLAST(0) => IF_NOC_AXI_RLAST(0),
      IF_NOC_AXI_RPOISON => IF_NOC_AXI_RUSER(0),
      IF_NOC_AXI_RREADY => IF_NOC_AXI_RREADY,
      IF_NOC_AXI_RRESP(1 downto 0) => IF_NOC_AXI_RRESP(1 downto 0),
      IF_NOC_AXI_RUSER(15 downto 0) => NLW_NOC_NMU128_INST_IF_NOC_AXI_RUSER_UNCONNECTED(15 downto 0),
      IF_NOC_AXI_RVALID => IF_NOC_AXI_RVALID,
      IF_NOC_AXI_TDEST(9 downto 0) => NLW_NOC_NMU128_INST_IF_NOC_AXI_TDEST_UNCONNECTED(9 downto 0),
      IF_NOC_AXI_WDATA(127 downto 0) => IF_NOC_AXI_WDATA(127 downto 0),
      IF_NOC_AXI_WDATA_PAR(15 downto 0) => IF_NOC_AXI_WUSER(16 downto 1),
      IF_NOC_AXI_WID(15 downto 0) => B"0000000000000000",
      IF_NOC_AXI_WLAST(0) => IF_NOC_AXI_WLAST(0),
      IF_NOC_AXI_WPOISON => IF_NOC_AXI_WUSER(0),
      IF_NOC_AXI_WREADY => IF_NOC_AXI_WREADY,
      IF_NOC_AXI_WSTRB(15 downto 0) => IF_NOC_AXI_WSTRB(15 downto 0),
      IF_NOC_AXI_WUSER(15 downto 0) => B"0000000000000000",
      IF_NOC_AXI_WVALID => IF_NOC_AXI_WVALID,
      IF_NOC_NPP_IN_NOC_CREDIT_RDY => IF_NOC_NPP_IN_NOC_CREDIT_RDY,
      IF_NOC_NPP_IN_NOC_CREDIT_RETURN(7 downto 0) => IF_NOC_NPP_IN_NOC_CREDIT_RETURN(7 downto 0),
      IF_NOC_NPP_IN_NOC_CREDIT_RETURN_EN => NLW_NOC_NMU128_INST_IF_NOC_NPP_IN_NOC_CREDIT_RETURN_EN_UNCONNECTED,
      IF_NOC_NPP_IN_NOC_FLIT(181 downto 0) => IF_NOC_NPP_IN_NOC_FLIT(181 downto 0),
      IF_NOC_NPP_IN_NOC_FLIT_EN => '1',
      IF_NOC_NPP_IN_NOC_VALID(7 downto 0) => IF_NOC_NPP_IN_NOC_VALID(7 downto 0),
      IF_NOC_NPP_IN_NOC_VALID_EN => '1',
      IF_NOC_NPP_OUT_NOC_CREDIT_RDY => IF_NOC_NPP_OUT_NOC_CREDIT_RDY,
      IF_NOC_NPP_OUT_NOC_CREDIT_RETURN(7 downto 0) => IF_NOC_NPP_OUT_NOC_CREDIT_RETURN(7 downto 0),
      IF_NOC_NPP_OUT_NOC_CREDIT_RETURN_EN => '1',
      IF_NOC_NPP_OUT_NOC_FLIT(181 downto 0) => IF_NOC_NPP_OUT_NOC_FLIT(181 downto 0),
      IF_NOC_NPP_OUT_NOC_FLIT_EN => NLW_NOC_NMU128_INST_IF_NOC_NPP_OUT_NOC_FLIT_EN_UNCONNECTED,
      IF_NOC_NPP_OUT_NOC_VALID(7 downto 0) => IF_NOC_NPP_OUT_NOC_VALID(7 downto 0),
      IF_NOC_NPP_OUT_NOC_VALID_EN => NLW_NOC_NMU128_INST_IF_NOC_NPP_OUT_NOC_VALID_EN_UNCONNECTED,
      NMU => NMU,
      NMU_RD_DEST_MODE => NMU_RD_DEST_MODE,
      NMU_RD_USR_DST(11 downto 0) => NMU_RD_USR_DST(11 downto 0),
      NMU_USR_INTERRUPT_IN(3 downto 0) => B"0000",
      NMU_WR_DEST_MODE => NMU_WR_DEST_MODE,
      NMU_WR_USR_DST(11 downto 0) => NMU_WR_USR_DST(11 downto 0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top is
  port (
    IF_NOC_AXI_WVALID : in STD_LOGIC;
    IF_NOC_AXI_WREADY : out STD_LOGIC;
    IF_NOC_AXI_WLAST : in STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_AWID : in STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_WDATA : in STD_LOGIC_VECTOR ( 127 downto 0 );
    IF_NOC_AXI_WSTRB : in STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_ARREADY : out STD_LOGIC;
    IF_NOC_AXI_AWREADY : out STD_LOGIC;
    IF_NOC_AXI_BID : out STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_BRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_BVALID : out STD_LOGIC;
    IF_NOC_AXI_RDATA : out STD_LOGIC_VECTOR ( 127 downto 0 );
    IF_NOC_AXI_RID : out STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_RLAST : out STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_RRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_RUSER : out STD_LOGIC_VECTOR ( 16 downto 0 );
    IF_NOC_AXI_RVALID : out STD_LOGIC;
    IF_NOC_NPP_IN_NOC_CREDIT_RETURN : out STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_NPP_OUT_NOC_CREDIT_RDY : out STD_LOGIC;
    IF_NOC_NPP_OUT_NOC_FLIT : out STD_LOGIC_VECTOR ( 181 downto 0 );
    IF_NOC_NPP_OUT_NOC_VALID : out STD_LOGIC_VECTOR ( 7 downto 0 );
    aclk : in STD_LOGIC;
    IF_NOC_AXI_ARADDR : in STD_LOGIC_VECTOR ( 63 downto 0 );
    IF_NOC_AXI_ARBURST : in STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_ARCACHE : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_ARID : in STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_ARLEN : in STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_AXI_ARLOCK : in STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_ARPROT : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_ARQOS : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_ARREGION : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_ARSIZE : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_ARUSER : in STD_LOGIC_VECTOR ( 17 downto 0 );
    NMU_RD_DEST_MODE : in STD_LOGIC;
    NMU_WR_DEST_MODE : in STD_LOGIC;
    IF_NOC_AXI_ARVALID : in STD_LOGIC;
    IF_NOC_AXI_AWADDR : in STD_LOGIC_VECTOR ( 63 downto 0 );
    IF_NOC_AXI_AWBURST : in STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_AWCACHE : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_AWLEN : in STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_AXI_AWLOCK : in STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_AWPROT : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_AWQOS : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_AWREGION : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_AWSIZE : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_AWUSER : in STD_LOGIC_VECTOR ( 17 downto 0 );
    IF_NOC_AXI_AWVALID : in STD_LOGIC;
    IF_NOC_AXI_BREADY : in STD_LOGIC;
    IF_NOC_AXI_RREADY : in STD_LOGIC;
    IF_NOC_AXI_WUSER : in STD_LOGIC_VECTOR ( 16 downto 0 );
    IF_NOC_NPP_IN_NOC_CREDIT_RDY : in STD_LOGIC;
    IF_NOC_NPP_IN_NOC_FLIT : in STD_LOGIC_VECTOR ( 181 downto 0 );
    IF_NOC_NPP_IN_NOC_VALID : in STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_NPP_OUT_NOC_CREDIT_RETURN : in STD_LOGIC_VECTOR ( 7 downto 0 );
    NMU : out STD_LOGIC;
    AXI_IN : in STD_LOGIC;
    NMU_WR_USR_DST : in STD_LOGIC_VECTOR ( 11 downto 0 );
    NMU_RD_USR_DST : in STD_LOGIC_VECTOR ( 11 downto 0 )
  );
  attribute REG_ADDR_DST0 : string;
  attribute REG_ADDR_DST0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST1 : string;
  attribute REG_ADDR_DST1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST10 : string;
  attribute REG_ADDR_DST10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST11 : string;
  attribute REG_ADDR_DST11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST12 : string;
  attribute REG_ADDR_DST12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST13 : string;
  attribute REG_ADDR_DST13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST14 : string;
  attribute REG_ADDR_DST14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST15 : string;
  attribute REG_ADDR_DST15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST2 : string;
  attribute REG_ADDR_DST2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST3 : string;
  attribute REG_ADDR_DST3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST4 : string;
  attribute REG_ADDR_DST4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST5 : string;
  attribute REG_ADDR_DST5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST6 : string;
  attribute REG_ADDR_DST6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST7 : string;
  attribute REG_ADDR_DST7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST8 : string;
  attribute REG_ADDR_DST8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST9 : string;
  attribute REG_ADDR_DST9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_ENABLE : string;
  attribute REG_ADDR_ENABLE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_MADDR0 : string;
  attribute REG_ADDR_MADDR0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR1 : string;
  attribute REG_ADDR_MADDR1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR10 : string;
  attribute REG_ADDR_MADDR10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR11 : string;
  attribute REG_ADDR_MADDR11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR12 : string;
  attribute REG_ADDR_MADDR12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR13 : string;
  attribute REG_ADDR_MADDR13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR14 : string;
  attribute REG_ADDR_MADDR14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR15 : string;
  attribute REG_ADDR_MADDR15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR2 : string;
  attribute REG_ADDR_MADDR2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR3 : string;
  attribute REG_ADDR_MADDR3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR4 : string;
  attribute REG_ADDR_MADDR4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR5 : string;
  attribute REG_ADDR_MADDR5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR6 : string;
  attribute REG_ADDR_MADDR6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR7 : string;
  attribute REG_ADDR_MADDR7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR8 : string;
  attribute REG_ADDR_MADDR8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR9 : string;
  attribute REG_ADDR_MADDR9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK0 : string;
  attribute REG_ADDR_MASK0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK1 : string;
  attribute REG_ADDR_MASK1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK10 : string;
  attribute REG_ADDR_MASK10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK11 : string;
  attribute REG_ADDR_MASK11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK12 : string;
  attribute REG_ADDR_MASK12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK13 : string;
  attribute REG_ADDR_MASK13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK14 : string;
  attribute REG_ADDR_MASK14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK15 : string;
  attribute REG_ADDR_MASK15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK2 : string;
  attribute REG_ADDR_MASK2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK3 : string;
  attribute REG_ADDR_MASK3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK4 : string;
  attribute REG_ADDR_MASK4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK5 : string;
  attribute REG_ADDR_MASK5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK6 : string;
  attribute REG_ADDR_MASK6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK7 : string;
  attribute REG_ADDR_MASK7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK8 : string;
  attribute REG_ADDR_MASK8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK9 : string;
  attribute REG_ADDR_MASK9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_REMAP : string;
  attribute REG_ADDR_REMAP of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_RPADDR0 : string;
  attribute REG_ADDR_RPADDR0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR1 : string;
  attribute REG_ADDR_RPADDR1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR10 : string;
  attribute REG_ADDR_RPADDR10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR11 : string;
  attribute REG_ADDR_RPADDR11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR12 : string;
  attribute REG_ADDR_RPADDR12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR13 : string;
  attribute REG_ADDR_RPADDR13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR14 : string;
  attribute REG_ADDR_RPADDR14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR15 : string;
  attribute REG_ADDR_RPADDR15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR2 : string;
  attribute REG_ADDR_RPADDR2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR3 : string;
  attribute REG_ADDR_RPADDR3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR4 : string;
  attribute REG_ADDR_RPADDR4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR5 : string;
  attribute REG_ADDR_RPADDR5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR6 : string;
  attribute REG_ADDR_RPADDR6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR7 : string;
  attribute REG_ADDR_RPADDR7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR8 : string;
  attribute REG_ADDR_RPADDR8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR9 : string;
  attribute REG_ADDR_RPADDR9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADR_MAP_CPM : string;
  attribute REG_ADR_MAP_CPM of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_FPD_AFI_0 : string;
  attribute REG_ADR_MAP_FPD_AFI_0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_FPD_AFI_1 : string;
  attribute REG_ADR_MAP_FPD_AFI_1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_LPD_AFI_FS : string;
  attribute REG_ADR_MAP_LPD_AFI_FS of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_0 : string;
  attribute REG_ADR_MAP_ME_ARRAY_0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_1 : string;
  attribute REG_ADR_MAP_ME_ARRAY_1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_2 : string;
  attribute REG_ADR_MAP_ME_ARRAY_2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_3 : string;
  attribute REG_ADR_MAP_ME_ARRAY_3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_PCIE : string;
  attribute REG_ADR_MAP_PCIE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_PMC : string;
  attribute REG_ADR_MAP_PMC of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_0 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_1 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_2 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_3 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_QSPI : string;
  attribute REG_ADR_MAP_QSPI of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_STM_GIC : string;
  attribute REG_ADR_MAP_STM_GIC of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_XPDS : string;
  attribute REG_ADR_MAP_XPDS of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_AXI_NON_MOD_DISABLE : string;
  attribute REG_AXI_NON_MOD_DISABLE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "1'b0";
  attribute REG_AXI_PAR_CHK : string;
  attribute REG_AXI_PAR_CHK of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "2'b00";
  attribute REG_CHOPSIZE : string;
  attribute REG_CHOPSIZE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "4'b1010";
  attribute REG_DDR_ADR_MAP0 : string;
  attribute REG_DDR_ADR_MAP0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "15'b110010010010010";
  attribute REG_DDR_ADR_MAP1 : string;
  attribute REG_DDR_ADR_MAP1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "15'b010001000001000";
  attribute REG_DDR_ADR_MAP2 : string;
  attribute REG_DDR_ADR_MAP2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "15'b001111111111111";
  attribute REG_DDR_ADR_MAP3 : string;
  attribute REG_DDR_ADR_MAP3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "15'b010001000001000";
  attribute REG_DDR_ADR_MAP4 : string;
  attribute REG_DDR_ADR_MAP4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "15'b001111111111111";
  attribute REG_DDR_ADR_MAP5 : string;
  attribute REG_DDR_ADR_MAP5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "15'b001111111111111";
  attribute REG_DDR_ADR_MAP6 : string;
  attribute REG_DDR_ADR_MAP6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "15'b001111111111111";
  attribute REG_DDR_DST_MAP0 : string;
  attribute REG_DDR_DST_MAP0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b001000000000";
  attribute REG_DDR_DST_MAP1 : string;
  attribute REG_DDR_DST_MAP1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b001001000000";
  attribute REG_DDR_DST_MAP2 : string;
  attribute REG_DDR_DST_MAP2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b001010000000";
  attribute REG_DDR_DST_MAP3 : string;
  attribute REG_DDR_DST_MAP3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_DDR_DST_MAP4 : string;
  attribute REG_DDR_DST_MAP4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_DDR_DST_MAP5 : string;
  attribute REG_DDR_DST_MAP5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_DDR_DST_MAP6 : string;
  attribute REG_DDR_DST_MAP6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_DDR_DST_MAP7 : string;
  attribute REG_DDR_DST_MAP7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_DWIDTH : string;
  attribute REG_DWIDTH of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "3'b100";
  attribute REG_ECC_CHK_EN : string;
  attribute REG_ECC_CHK_EN of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "1'b1";
  attribute REG_HBM_MAP_T0_CH0 : string;
  attribute REG_HBM_MAP_T0_CH0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH1 : string;
  attribute REG_HBM_MAP_T0_CH1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH10 : string;
  attribute REG_HBM_MAP_T0_CH10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH11 : string;
  attribute REG_HBM_MAP_T0_CH11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH12 : string;
  attribute REG_HBM_MAP_T0_CH12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH13 : string;
  attribute REG_HBM_MAP_T0_CH13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH14 : string;
  attribute REG_HBM_MAP_T0_CH14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH15 : string;
  attribute REG_HBM_MAP_T0_CH15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH2 : string;
  attribute REG_HBM_MAP_T0_CH2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH3 : string;
  attribute REG_HBM_MAP_T0_CH3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH4 : string;
  attribute REG_HBM_MAP_T0_CH4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH5 : string;
  attribute REG_HBM_MAP_T0_CH5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH6 : string;
  attribute REG_HBM_MAP_T0_CH6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH7 : string;
  attribute REG_HBM_MAP_T0_CH7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH8 : string;
  attribute REG_HBM_MAP_T0_CH8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH9 : string;
  attribute REG_HBM_MAP_T0_CH9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH0 : string;
  attribute REG_HBM_MAP_T1_CH0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH1 : string;
  attribute REG_HBM_MAP_T1_CH1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH10 : string;
  attribute REG_HBM_MAP_T1_CH10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH11 : string;
  attribute REG_HBM_MAP_T1_CH11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH12 : string;
  attribute REG_HBM_MAP_T1_CH12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH13 : string;
  attribute REG_HBM_MAP_T1_CH13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH14 : string;
  attribute REG_HBM_MAP_T1_CH14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH15 : string;
  attribute REG_HBM_MAP_T1_CH15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH2 : string;
  attribute REG_HBM_MAP_T1_CH2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH3 : string;
  attribute REG_HBM_MAP_T1_CH3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH4 : string;
  attribute REG_HBM_MAP_T1_CH4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH5 : string;
  attribute REG_HBM_MAP_T1_CH5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH6 : string;
  attribute REG_HBM_MAP_T1_CH6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH7 : string;
  attribute REG_HBM_MAP_T1_CH7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH8 : string;
  attribute REG_HBM_MAP_T1_CH8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH9 : string;
  attribute REG_HBM_MAP_T1_CH9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH0 : string;
  attribute REG_HBM_MAP_T2_CH0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH1 : string;
  attribute REG_HBM_MAP_T2_CH1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH10 : string;
  attribute REG_HBM_MAP_T2_CH10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH11 : string;
  attribute REG_HBM_MAP_T2_CH11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH12 : string;
  attribute REG_HBM_MAP_T2_CH12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH13 : string;
  attribute REG_HBM_MAP_T2_CH13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH14 : string;
  attribute REG_HBM_MAP_T2_CH14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH15 : string;
  attribute REG_HBM_MAP_T2_CH15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH2 : string;
  attribute REG_HBM_MAP_T2_CH2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH3 : string;
  attribute REG_HBM_MAP_T2_CH3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH4 : string;
  attribute REG_HBM_MAP_T2_CH4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH5 : string;
  attribute REG_HBM_MAP_T2_CH5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH6 : string;
  attribute REG_HBM_MAP_T2_CH6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH7 : string;
  attribute REG_HBM_MAP_T2_CH7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH8 : string;
  attribute REG_HBM_MAP_T2_CH8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH9 : string;
  attribute REG_HBM_MAP_T2_CH9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH0 : string;
  attribute REG_HBM_MAP_T3_CH0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH1 : string;
  attribute REG_HBM_MAP_T3_CH1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH10 : string;
  attribute REG_HBM_MAP_T3_CH10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH11 : string;
  attribute REG_HBM_MAP_T3_CH11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH12 : string;
  attribute REG_HBM_MAP_T3_CH12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH13 : string;
  attribute REG_HBM_MAP_T3_CH13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH14 : string;
  attribute REG_HBM_MAP_T3_CH14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH15 : string;
  attribute REG_HBM_MAP_T3_CH15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH2 : string;
  attribute REG_HBM_MAP_T3_CH2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH3 : string;
  attribute REG_HBM_MAP_T3_CH3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH4 : string;
  attribute REG_HBM_MAP_T3_CH4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH5 : string;
  attribute REG_HBM_MAP_T3_CH5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH6 : string;
  attribute REG_HBM_MAP_T3_CH6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH7 : string;
  attribute REG_HBM_MAP_T3_CH7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH8 : string;
  attribute REG_HBM_MAP_T3_CH8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH9 : string;
  attribute REG_HBM_MAP_T3_CH9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_MODE_SELECT : string;
  attribute REG_MODE_SELECT of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_OUTSTANDING_RD_TXN : string;
  attribute REG_OUTSTANDING_RD_TXN of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "7'b1000000";
  attribute REG_OUTSTANDING_WR_TXN : string;
  attribute REG_OUTSTANDING_WR_TXN of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "7'b1000000";
  attribute REG_PRIORITY : string;
  attribute REG_PRIORITY of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "2'b00";
  attribute REG_RD_AXPROT_SEL : string;
  attribute REG_RD_AXPROT_SEL of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "6'b000000";
  attribute REG_RD_RATE_CREDIT_DROP : string;
  attribute REG_RD_RATE_CREDIT_DROP of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "10'b0000000100";
  attribute REG_RD_RATE_CREDIT_LIMIT : string;
  attribute REG_RD_RATE_CREDIT_LIMIT of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "13'b0000100000000";
  attribute REG_RD_VCA_TOKEN0 : string;
  attribute REG_RD_VCA_TOKEN0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "8'b00110011";
  attribute REG_RPOISON_TO_SLVERR : string;
  attribute REG_RPOISON_TO_SLVERR of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "1'b0";
  attribute REG_RROB_RAM_SETTING : string;
  attribute REG_RROB_RAM_SETTING of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "9'b000010010";
  attribute REG_SMID_SEL : string;
  attribute REG_SMID_SEL of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "20'b00000000000000000000";
  attribute REG_SRC : string;
  attribute REG_SRC of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b000111000000";
  attribute REG_TBASE_AXI_TIMEOUT : string;
  attribute REG_TBASE_AXI_TIMEOUT of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "3'b001";
  attribute REG_TBASE_MODE_RLIMIT_RD : string;
  attribute REG_TBASE_MODE_RLIMIT_RD of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "3'b010";
  attribute REG_TBASE_MODE_RLIMIT_WR : string;
  attribute REG_TBASE_MODE_RLIMIT_WR of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "3'b010";
  attribute REG_TBASE_TRK_TIMEOUT : string;
  attribute REG_TBASE_TRK_TIMEOUT of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "3'b001";
  attribute REG_VC_MAP : string;
  attribute REG_VC_MAP of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "12'b111110101000";
  attribute REG_WBUF_LAUNCH_SIZE : string;
  attribute REG_WBUF_LAUNCH_SIZE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "6'b010000";
  attribute REG_WBUF_RAM_SETTING : string;
  attribute REG_WBUF_RAM_SETTING of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "9'b000010010";
  attribute REG_WR_AXPROT_SEL : string;
  attribute REG_WR_AXPROT_SEL of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "6'b000000";
  attribute REG_WR_RATE_CREDIT_DROP : string;
  attribute REG_WR_RATE_CREDIT_DROP of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "10'b0000000100";
  attribute REG_WR_RATE_CREDIT_LIMIT : string;
  attribute REG_WR_RATE_CREDIT_LIMIT of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "13'b0000100000000";
  attribute REG_WR_VCA_TOKEN0 : string;
  attribute REG_WR_VCA_TOKEN0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top : entity is "8'b00010000";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top is
  signal NLW_NOC_NMU128_INST_IF_NOC_NPP_IN_NOC_CREDIT_RETURN_EN_UNCONNECTED : STD_LOGIC;
  signal NLW_NOC_NMU128_INST_IF_NOC_NPP_OUT_NOC_FLIT_EN_UNCONNECTED : STD_LOGIC;
  signal NLW_NOC_NMU128_INST_IF_NOC_NPP_OUT_NOC_VALID_EN_UNCONNECTED : STD_LOGIC;
  signal NLW_NOC_NMU128_INST_IF_NOC_AXI_BUSER_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_NOC_NMU128_INST_IF_NOC_AXI_RUSER_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_NOC_NMU128_INST_IF_NOC_AXI_TDEST_UNCONNECTED : STD_LOGIC_VECTOR ( 9 downto 0 );
  attribute BOX_TYPE : string;
  attribute BOX_TYPE of NOC_NMU128_INST : label is "PRIMITIVE";
  attribute DONT_TOUCH : boolean;
  attribute DONT_TOUCH of NOC_NMU128_INST : label is std.standard.true;
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARID";
begin
NOC_NMU128_INST: unisim.vcomponents.NOC_NMU128
    generic map(
      REG_ADDR_DST0 => X"0000",
      REG_ADDR_DST1 => X"0000",
      REG_ADDR_DST10 => X"0000",
      REG_ADDR_DST11 => X"0000",
      REG_ADDR_DST12 => X"0000",
      REG_ADDR_DST13 => X"0000",
      REG_ADDR_DST14 => X"0000",
      REG_ADDR_DST15 => X"0000",
      REG_ADDR_DST2 => X"0000",
      REG_ADDR_DST3 => X"0000",
      REG_ADDR_DST4 => X"0000",
      REG_ADDR_DST5 => X"0000",
      REG_ADDR_DST6 => X"0000",
      REG_ADDR_DST7 => X"0000",
      REG_ADDR_DST8 => X"0000",
      REG_ADDR_DST9 => X"0000",
      REG_ADDR_ENABLE => X"0000",
      REG_ADDR_MADDR0 => X"00000000",
      REG_ADDR_MADDR1 => X"00000000",
      REG_ADDR_MADDR10 => X"00000000",
      REG_ADDR_MADDR11 => X"00000000",
      REG_ADDR_MADDR12 => X"00000000",
      REG_ADDR_MADDR13 => X"00000000",
      REG_ADDR_MADDR14 => X"00000000",
      REG_ADDR_MADDR15 => X"00000000",
      REG_ADDR_MADDR2 => X"00000000",
      REG_ADDR_MADDR3 => X"00000000",
      REG_ADDR_MADDR4 => X"00000000",
      REG_ADDR_MADDR5 => X"00000000",
      REG_ADDR_MADDR6 => X"00000000",
      REG_ADDR_MADDR7 => X"00000000",
      REG_ADDR_MADDR8 => X"00000000",
      REG_ADDR_MADDR9 => X"00000000",
      REG_ADDR_MASK0 => X"00000000",
      REG_ADDR_MASK1 => X"00000000",
      REG_ADDR_MASK10 => X"00000000",
      REG_ADDR_MASK11 => X"00000000",
      REG_ADDR_MASK12 => X"00000000",
      REG_ADDR_MASK13 => X"00000000",
      REG_ADDR_MASK14 => X"00000000",
      REG_ADDR_MASK15 => X"00000000",
      REG_ADDR_MASK2 => X"00000000",
      REG_ADDR_MASK3 => X"00000000",
      REG_ADDR_MASK4 => X"00000000",
      REG_ADDR_MASK5 => X"00000000",
      REG_ADDR_MASK6 => X"00000000",
      REG_ADDR_MASK7 => X"00000000",
      REG_ADDR_MASK8 => X"00000000",
      REG_ADDR_MASK9 => X"00000000",
      REG_ADDR_REMAP => X"0000",
      REG_ADDR_RPADDR0 => X"00000000",
      REG_ADDR_RPADDR1 => X"00000000",
      REG_ADDR_RPADDR10 => X"00000000",
      REG_ADDR_RPADDR11 => X"00000000",
      REG_ADDR_RPADDR12 => X"00000000",
      REG_ADDR_RPADDR13 => X"00000000",
      REG_ADDR_RPADDR14 => X"00000000",
      REG_ADDR_RPADDR15 => X"00000000",
      REG_ADDR_RPADDR2 => X"00000000",
      REG_ADDR_RPADDR3 => X"00000000",
      REG_ADDR_RPADDR4 => X"00000000",
      REG_ADDR_RPADDR5 => X"00000000",
      REG_ADDR_RPADDR6 => X"00000000",
      REG_ADDR_RPADDR7 => X"00000000",
      REG_ADDR_RPADDR8 => X"00000000",
      REG_ADDR_RPADDR9 => X"00000000",
      REG_ADR_MAP_CPM => X"FC0",
      REG_ADR_MAP_FPD_AFI_0 => X"FC0",
      REG_ADR_MAP_FPD_AFI_1 => X"FC0",
      REG_ADR_MAP_LPD_AFI_FS => X"FC0",
      REG_ADR_MAP_ME_ARRAY_0 => X"FC0",
      REG_ADR_MAP_ME_ARRAY_1 => X"FC0",
      REG_ADR_MAP_ME_ARRAY_2 => X"FC0",
      REG_ADR_MAP_ME_ARRAY_3 => X"FC0",
      REG_ADR_MAP_PCIE => X"FC0",
      REG_ADR_MAP_PMC => X"FC0",
      REG_ADR_MAP_PMC_ALIAS_0 => X"FC0",
      REG_ADR_MAP_PMC_ALIAS_1 => X"FC0",
      REG_ADR_MAP_PMC_ALIAS_2 => X"FC0",
      REG_ADR_MAP_PMC_ALIAS_3 => X"FC0",
      REG_ADR_MAP_QSPI => X"FC0",
      REG_ADR_MAP_STM_GIC => X"FC0",
      REG_ADR_MAP_XPDS => X"FC0",
      REG_AXI_NON_MOD_DISABLE => '0',
      REG_AXI_PAR_CHK => B"00",
      REG_CHOPSIZE => X"A",
      REG_DDR_ADR_MAP0 => B"110" & X"492",
      REG_DDR_ADR_MAP1 => B"010" & X"208",
      REG_DDR_ADR_MAP2 => B"001" & X"FFF",
      REG_DDR_ADR_MAP3 => B"010" & X"208",
      REG_DDR_ADR_MAP4 => B"001" & X"FFF",
      REG_DDR_ADR_MAP5 => B"001" & X"FFF",
      REG_DDR_ADR_MAP6 => B"001" & X"FFF",
      REG_DDR_DST_MAP0 => X"200",
      REG_DDR_DST_MAP1 => X"240",
      REG_DDR_DST_MAP2 => X"280",
      REG_DDR_DST_MAP3 => X"FC0",
      REG_DDR_DST_MAP4 => X"FC0",
      REG_DDR_DST_MAP5 => X"FC0",
      REG_DDR_DST_MAP6 => X"FC0",
      REG_DDR_DST_MAP7 => X"FC0",
      REG_DWIDTH => B"100",
      REG_ECC_CHK_EN => '1',
      REG_HBM_MAP_T0_CH0 => X"FC0",
      REG_HBM_MAP_T0_CH1 => X"FC0",
      REG_HBM_MAP_T0_CH10 => X"FC0",
      REG_HBM_MAP_T0_CH11 => X"FC0",
      REG_HBM_MAP_T0_CH12 => X"FC0",
      REG_HBM_MAP_T0_CH13 => X"FC0",
      REG_HBM_MAP_T0_CH14 => X"FC0",
      REG_HBM_MAP_T0_CH15 => X"FC0",
      REG_HBM_MAP_T0_CH2 => X"FC0",
      REG_HBM_MAP_T0_CH3 => X"FC0",
      REG_HBM_MAP_T0_CH4 => X"FC0",
      REG_HBM_MAP_T0_CH5 => X"FC0",
      REG_HBM_MAP_T0_CH6 => X"FC0",
      REG_HBM_MAP_T0_CH7 => X"FC0",
      REG_HBM_MAP_T0_CH8 => X"FC0",
      REG_HBM_MAP_T0_CH9 => X"FC0",
      REG_HBM_MAP_T1_CH0 => X"FC0",
      REG_HBM_MAP_T1_CH1 => X"FC0",
      REG_HBM_MAP_T1_CH10 => X"FC0",
      REG_HBM_MAP_T1_CH11 => X"FC0",
      REG_HBM_MAP_T1_CH12 => X"FC0",
      REG_HBM_MAP_T1_CH13 => X"FC0",
      REG_HBM_MAP_T1_CH14 => X"FC0",
      REG_HBM_MAP_T1_CH15 => X"FC0",
      REG_HBM_MAP_T1_CH2 => X"FC0",
      REG_HBM_MAP_T1_CH3 => X"FC0",
      REG_HBM_MAP_T1_CH4 => X"FC0",
      REG_HBM_MAP_T1_CH5 => X"FC0",
      REG_HBM_MAP_T1_CH6 => X"FC0",
      REG_HBM_MAP_T1_CH7 => X"FC0",
      REG_HBM_MAP_T1_CH8 => X"FC0",
      REG_HBM_MAP_T1_CH9 => X"FC0",
      REG_HBM_MAP_T2_CH0 => X"FC0",
      REG_HBM_MAP_T2_CH1 => X"FC0",
      REG_HBM_MAP_T2_CH10 => X"FC0",
      REG_HBM_MAP_T2_CH11 => X"FC0",
      REG_HBM_MAP_T2_CH12 => X"FC0",
      REG_HBM_MAP_T2_CH13 => X"FC0",
      REG_HBM_MAP_T2_CH14 => X"FC0",
      REG_HBM_MAP_T2_CH15 => X"FC0",
      REG_HBM_MAP_T2_CH2 => X"FC0",
      REG_HBM_MAP_T2_CH3 => X"FC0",
      REG_HBM_MAP_T2_CH4 => X"FC0",
      REG_HBM_MAP_T2_CH5 => X"FC0",
      REG_HBM_MAP_T2_CH6 => X"FC0",
      REG_HBM_MAP_T2_CH7 => X"FC0",
      REG_HBM_MAP_T2_CH8 => X"FC0",
      REG_HBM_MAP_T2_CH9 => X"FC0",
      REG_HBM_MAP_T3_CH0 => X"FC0",
      REG_HBM_MAP_T3_CH1 => X"FC0",
      REG_HBM_MAP_T3_CH10 => X"FC0",
      REG_HBM_MAP_T3_CH11 => X"FC0",
      REG_HBM_MAP_T3_CH12 => X"FC0",
      REG_HBM_MAP_T3_CH13 => X"FC0",
      REG_HBM_MAP_T3_CH14 => X"FC0",
      REG_HBM_MAP_T3_CH15 => X"FC0",
      REG_HBM_MAP_T3_CH2 => X"FC0",
      REG_HBM_MAP_T3_CH3 => X"FC0",
      REG_HBM_MAP_T3_CH4 => X"FC0",
      REG_HBM_MAP_T3_CH5 => X"FC0",
      REG_HBM_MAP_T3_CH6 => X"FC0",
      REG_HBM_MAP_T3_CH7 => X"FC0",
      REG_HBM_MAP_T3_CH8 => X"FC0",
      REG_HBM_MAP_T3_CH9 => X"FC0",
      REG_MODE_SELECT => X"0000",
      REG_OUTSTANDING_RD_TXN => B"100" & X"0",
      REG_OUTSTANDING_WR_TXN => B"100" & X"0",
      REG_PRIORITY => B"00",
      REG_RD_AXPROT_SEL => B"00" & X"0",
      REG_RD_RATE_CREDIT_DROP => B"00" & X"04",
      REG_RD_RATE_CREDIT_LIMIT => B"0" & X"100",
      REG_RD_VCA_TOKEN0 => X"33",
      REG_RPOISON_TO_SLVERR => '0',
      REG_RROB_RAM_SETTING => B"0" & X"12",
      REG_SMID_SEL => X"00000",
      REG_SRC => X"1C0",
      REG_TBASE_AXI_TIMEOUT => X"1",
      REG_TBASE_MODE_RLIMIT_RD => B"010",
      REG_TBASE_MODE_RLIMIT_WR => B"010",
      REG_TBASE_TRK_TIMEOUT => X"1",
      REG_VC_MAP => X"FA8",
      REG_WBUF_LAUNCH_SIZE => B"01" & X"0",
      REG_WBUF_RAM_SETTING => B"0" & X"12",
      REG_WR_AXPROT_SEL => B"00" & X"0",
      REG_WR_RATE_CREDIT_DROP => B"00" & X"04",
      REG_WR_RATE_CREDIT_LIMIT => B"0" & X"100",
      REG_WR_VCA_TOKEN0 => X"10"
    )
        port map (
      AXI_IN => AXI_IN,
      CLK => aclk,
      IF_NOC_AXI_ARADDR(63 downto 0) => IF_NOC_AXI_ARADDR(63 downto 0),
      IF_NOC_AXI_ARADDR_PAR(7 downto 0) => IF_NOC_AXI_ARUSER(17 downto 10),
      IF_NOC_AXI_ARBURST(1 downto 0) => IF_NOC_AXI_ARBURST(1 downto 0),
      IF_NOC_AXI_ARCACHE(3 downto 0) => IF_NOC_AXI_ARCACHE(3 downto 0),
      IF_NOC_AXI_ARID(15 downto 0) => IF_NOC_AXI_ARID(15 downto 0),
      IF_NOC_AXI_ARLEN(7 downto 0) => IF_NOC_AXI_ARLEN(7 downto 0),
      IF_NOC_AXI_ARLOCK(0) => IF_NOC_AXI_ARLOCK(0),
      IF_NOC_AXI_ARPROT(2 downto 0) => IF_NOC_AXI_ARPROT(2 downto 0),
      IF_NOC_AXI_ARQOS(3 downto 0) => IF_NOC_AXI_ARQOS(3 downto 0),
      IF_NOC_AXI_ARREADY => IF_NOC_AXI_ARREADY,
      IF_NOC_AXI_ARREGION(3 downto 0) => IF_NOC_AXI_ARREGION(3 downto 0),
      IF_NOC_AXI_ARSIZE(2 downto 0) => IF_NOC_AXI_ARSIZE(2 downto 0),
      IF_NOC_AXI_ARUSER(15 downto 10) => B"000000",
      IF_NOC_AXI_ARUSER(9 downto 0) => IF_NOC_AXI_ARUSER(9 downto 0),
      IF_NOC_AXI_ARVALID => IF_NOC_AXI_ARVALID,
      IF_NOC_AXI_AWADDR(63 downto 0) => IF_NOC_AXI_AWADDR(63 downto 0),
      IF_NOC_AXI_AWADDR_PAR(7 downto 0) => IF_NOC_AXI_AWUSER(17 downto 10),
      IF_NOC_AXI_AWBURST(1 downto 0) => IF_NOC_AXI_AWBURST(1 downto 0),
      IF_NOC_AXI_AWCACHE(3 downto 0) => IF_NOC_AXI_AWCACHE(3 downto 0),
      IF_NOC_AXI_AWID(15 downto 0) => IF_NOC_AXI_AWID(15 downto 0),
      IF_NOC_AXI_AWLEN(7 downto 0) => IF_NOC_AXI_AWLEN(7 downto 0),
      IF_NOC_AXI_AWLOCK(0) => IF_NOC_AXI_AWLOCK(0),
      IF_NOC_AXI_AWPROT(2 downto 0) => IF_NOC_AXI_AWPROT(2 downto 0),
      IF_NOC_AXI_AWQOS(3 downto 0) => IF_NOC_AXI_AWQOS(3 downto 0),
      IF_NOC_AXI_AWREADY => IF_NOC_AXI_AWREADY,
      IF_NOC_AXI_AWREGION(3 downto 0) => IF_NOC_AXI_AWREGION(3 downto 0),
      IF_NOC_AXI_AWSIZE(2 downto 0) => IF_NOC_AXI_AWSIZE(2 downto 0),
      IF_NOC_AXI_AWUSER(15 downto 10) => B"000000",
      IF_NOC_AXI_AWUSER(9 downto 0) => IF_NOC_AXI_AWUSER(9 downto 0),
      IF_NOC_AXI_AWVALID => IF_NOC_AXI_AWVALID,
      IF_NOC_AXI_BID(15 downto 0) => IF_NOC_AXI_BID(15 downto 0),
      IF_NOC_AXI_BREADY => IF_NOC_AXI_BREADY,
      IF_NOC_AXI_BRESP(1 downto 0) => IF_NOC_AXI_BRESP(1 downto 0),
      IF_NOC_AXI_BUSER(15 downto 0) => NLW_NOC_NMU128_INST_IF_NOC_AXI_BUSER_UNCONNECTED(15 downto 0),
      IF_NOC_AXI_BVALID => IF_NOC_AXI_BVALID,
      IF_NOC_AXI_RDATA(127 downto 0) => IF_NOC_AXI_RDATA(127 downto 0),
      IF_NOC_AXI_RDATA_PAR(15 downto 0) => IF_NOC_AXI_RUSER(16 downto 1),
      IF_NOC_AXI_RID(15 downto 0) => IF_NOC_AXI_RID(15 downto 0),
      IF_NOC_AXI_RLAST(0) => IF_NOC_AXI_RLAST(0),
      IF_NOC_AXI_RPOISON => IF_NOC_AXI_RUSER(0),
      IF_NOC_AXI_RREADY => IF_NOC_AXI_RREADY,
      IF_NOC_AXI_RRESP(1 downto 0) => IF_NOC_AXI_RRESP(1 downto 0),
      IF_NOC_AXI_RUSER(15 downto 0) => NLW_NOC_NMU128_INST_IF_NOC_AXI_RUSER_UNCONNECTED(15 downto 0),
      IF_NOC_AXI_RVALID => IF_NOC_AXI_RVALID,
      IF_NOC_AXI_TDEST(9 downto 0) => NLW_NOC_NMU128_INST_IF_NOC_AXI_TDEST_UNCONNECTED(9 downto 0),
      IF_NOC_AXI_WDATA(127 downto 0) => IF_NOC_AXI_WDATA(127 downto 0),
      IF_NOC_AXI_WDATA_PAR(15 downto 0) => IF_NOC_AXI_WUSER(16 downto 1),
      IF_NOC_AXI_WID(15 downto 0) => B"0000000000000000",
      IF_NOC_AXI_WLAST(0) => IF_NOC_AXI_WLAST(0),
      IF_NOC_AXI_WPOISON => IF_NOC_AXI_WUSER(0),
      IF_NOC_AXI_WREADY => IF_NOC_AXI_WREADY,
      IF_NOC_AXI_WSTRB(15 downto 0) => IF_NOC_AXI_WSTRB(15 downto 0),
      IF_NOC_AXI_WUSER(15 downto 0) => B"0000000000000000",
      IF_NOC_AXI_WVALID => IF_NOC_AXI_WVALID,
      IF_NOC_NPP_IN_NOC_CREDIT_RDY => IF_NOC_NPP_IN_NOC_CREDIT_RDY,
      IF_NOC_NPP_IN_NOC_CREDIT_RETURN(7 downto 0) => IF_NOC_NPP_IN_NOC_CREDIT_RETURN(7 downto 0),
      IF_NOC_NPP_IN_NOC_CREDIT_RETURN_EN => NLW_NOC_NMU128_INST_IF_NOC_NPP_IN_NOC_CREDIT_RETURN_EN_UNCONNECTED,
      IF_NOC_NPP_IN_NOC_FLIT(181 downto 0) => IF_NOC_NPP_IN_NOC_FLIT(181 downto 0),
      IF_NOC_NPP_IN_NOC_FLIT_EN => '1',
      IF_NOC_NPP_IN_NOC_VALID(7 downto 0) => IF_NOC_NPP_IN_NOC_VALID(7 downto 0),
      IF_NOC_NPP_IN_NOC_VALID_EN => '1',
      IF_NOC_NPP_OUT_NOC_CREDIT_RDY => IF_NOC_NPP_OUT_NOC_CREDIT_RDY,
      IF_NOC_NPP_OUT_NOC_CREDIT_RETURN(7 downto 0) => IF_NOC_NPP_OUT_NOC_CREDIT_RETURN(7 downto 0),
      IF_NOC_NPP_OUT_NOC_CREDIT_RETURN_EN => '1',
      IF_NOC_NPP_OUT_NOC_FLIT(181 downto 0) => IF_NOC_NPP_OUT_NOC_FLIT(181 downto 0),
      IF_NOC_NPP_OUT_NOC_FLIT_EN => NLW_NOC_NMU128_INST_IF_NOC_NPP_OUT_NOC_FLIT_EN_UNCONNECTED,
      IF_NOC_NPP_OUT_NOC_VALID(7 downto 0) => IF_NOC_NPP_OUT_NOC_VALID(7 downto 0),
      IF_NOC_NPP_OUT_NOC_VALID_EN => NLW_NOC_NMU128_INST_IF_NOC_NPP_OUT_NOC_VALID_EN_UNCONNECTED,
      NMU => NMU,
      NMU_RD_DEST_MODE => NMU_RD_DEST_MODE,
      NMU_RD_USR_DST(11 downto 0) => NMU_RD_USR_DST(11 downto 0),
      NMU_USR_INTERRUPT_IN(3 downto 0) => B"0000",
      NMU_WR_DEST_MODE => NMU_WR_DEST_MODE,
      NMU_WR_USR_DST(11 downto 0) => NMU_WR_USR_DST(11 downto 0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top is
  port (
    IF_NOC_AXI_WVALID : in STD_LOGIC;
    IF_NOC_AXI_WREADY : out STD_LOGIC;
    IF_NOC_AXI_WLAST : in STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_AWID : in STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_WDATA : in STD_LOGIC_VECTOR ( 127 downto 0 );
    IF_NOC_AXI_WSTRB : in STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_ARREADY : out STD_LOGIC;
    IF_NOC_AXI_AWREADY : out STD_LOGIC;
    IF_NOC_AXI_BID : out STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_BRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_BVALID : out STD_LOGIC;
    IF_NOC_AXI_RDATA : out STD_LOGIC_VECTOR ( 127 downto 0 );
    IF_NOC_AXI_RID : out STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_RLAST : out STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_RRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_RUSER : out STD_LOGIC_VECTOR ( 16 downto 0 );
    IF_NOC_AXI_RVALID : out STD_LOGIC;
    IF_NOC_NPP_IN_NOC_CREDIT_RETURN : out STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_NPP_OUT_NOC_CREDIT_RDY : out STD_LOGIC;
    IF_NOC_NPP_OUT_NOC_FLIT : out STD_LOGIC_VECTOR ( 181 downto 0 );
    IF_NOC_NPP_OUT_NOC_VALID : out STD_LOGIC_VECTOR ( 7 downto 0 );
    aclk : in STD_LOGIC;
    IF_NOC_AXI_ARADDR : in STD_LOGIC_VECTOR ( 63 downto 0 );
    IF_NOC_AXI_ARBURST : in STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_ARCACHE : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_ARID : in STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_ARLEN : in STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_AXI_ARLOCK : in STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_ARPROT : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_ARQOS : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_ARREGION : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_ARSIZE : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_ARUSER : in STD_LOGIC_VECTOR ( 17 downto 0 );
    NMU_RD_DEST_MODE : in STD_LOGIC;
    NMU_WR_DEST_MODE : in STD_LOGIC;
    IF_NOC_AXI_ARVALID : in STD_LOGIC;
    IF_NOC_AXI_AWADDR : in STD_LOGIC_VECTOR ( 63 downto 0 );
    IF_NOC_AXI_AWBURST : in STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_AWCACHE : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_AWLEN : in STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_AXI_AWLOCK : in STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_AWPROT : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_AWQOS : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_AWREGION : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_AWSIZE : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_AWUSER : in STD_LOGIC_VECTOR ( 17 downto 0 );
    IF_NOC_AXI_AWVALID : in STD_LOGIC;
    IF_NOC_AXI_BREADY : in STD_LOGIC;
    IF_NOC_AXI_RREADY : in STD_LOGIC;
    IF_NOC_AXI_WUSER : in STD_LOGIC_VECTOR ( 16 downto 0 );
    IF_NOC_NPP_IN_NOC_CREDIT_RDY : in STD_LOGIC;
    IF_NOC_NPP_IN_NOC_FLIT : in STD_LOGIC_VECTOR ( 181 downto 0 );
    IF_NOC_NPP_IN_NOC_VALID : in STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_NPP_OUT_NOC_CREDIT_RETURN : in STD_LOGIC_VECTOR ( 7 downto 0 );
    NMU : out STD_LOGIC;
    AXI_IN : in STD_LOGIC;
    NMU_WR_USR_DST : in STD_LOGIC_VECTOR ( 11 downto 0 );
    NMU_RD_USR_DST : in STD_LOGIC_VECTOR ( 11 downto 0 )
  );
  attribute REG_ADDR_DST0 : string;
  attribute REG_ADDR_DST0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST1 : string;
  attribute REG_ADDR_DST1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST10 : string;
  attribute REG_ADDR_DST10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST11 : string;
  attribute REG_ADDR_DST11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST12 : string;
  attribute REG_ADDR_DST12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST13 : string;
  attribute REG_ADDR_DST13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST14 : string;
  attribute REG_ADDR_DST14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST15 : string;
  attribute REG_ADDR_DST15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST2 : string;
  attribute REG_ADDR_DST2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST3 : string;
  attribute REG_ADDR_DST3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST4 : string;
  attribute REG_ADDR_DST4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST5 : string;
  attribute REG_ADDR_DST5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST6 : string;
  attribute REG_ADDR_DST6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST7 : string;
  attribute REG_ADDR_DST7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST8 : string;
  attribute REG_ADDR_DST8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST9 : string;
  attribute REG_ADDR_DST9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_ENABLE : string;
  attribute REG_ADDR_ENABLE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_MADDR0 : string;
  attribute REG_ADDR_MADDR0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR1 : string;
  attribute REG_ADDR_MADDR1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR10 : string;
  attribute REG_ADDR_MADDR10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR11 : string;
  attribute REG_ADDR_MADDR11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR12 : string;
  attribute REG_ADDR_MADDR12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR13 : string;
  attribute REG_ADDR_MADDR13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR14 : string;
  attribute REG_ADDR_MADDR14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR15 : string;
  attribute REG_ADDR_MADDR15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR2 : string;
  attribute REG_ADDR_MADDR2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR3 : string;
  attribute REG_ADDR_MADDR3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR4 : string;
  attribute REG_ADDR_MADDR4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR5 : string;
  attribute REG_ADDR_MADDR5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR6 : string;
  attribute REG_ADDR_MADDR6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR7 : string;
  attribute REG_ADDR_MADDR7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR8 : string;
  attribute REG_ADDR_MADDR8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR9 : string;
  attribute REG_ADDR_MADDR9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK0 : string;
  attribute REG_ADDR_MASK0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK1 : string;
  attribute REG_ADDR_MASK1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK10 : string;
  attribute REG_ADDR_MASK10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK11 : string;
  attribute REG_ADDR_MASK11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK12 : string;
  attribute REG_ADDR_MASK12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK13 : string;
  attribute REG_ADDR_MASK13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK14 : string;
  attribute REG_ADDR_MASK14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK15 : string;
  attribute REG_ADDR_MASK15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK2 : string;
  attribute REG_ADDR_MASK2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK3 : string;
  attribute REG_ADDR_MASK3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK4 : string;
  attribute REG_ADDR_MASK4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK5 : string;
  attribute REG_ADDR_MASK5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK6 : string;
  attribute REG_ADDR_MASK6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK7 : string;
  attribute REG_ADDR_MASK7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK8 : string;
  attribute REG_ADDR_MASK8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK9 : string;
  attribute REG_ADDR_MASK9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_REMAP : string;
  attribute REG_ADDR_REMAP of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_RPADDR0 : string;
  attribute REG_ADDR_RPADDR0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR1 : string;
  attribute REG_ADDR_RPADDR1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR10 : string;
  attribute REG_ADDR_RPADDR10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR11 : string;
  attribute REG_ADDR_RPADDR11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR12 : string;
  attribute REG_ADDR_RPADDR12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR13 : string;
  attribute REG_ADDR_RPADDR13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR14 : string;
  attribute REG_ADDR_RPADDR14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR15 : string;
  attribute REG_ADDR_RPADDR15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR2 : string;
  attribute REG_ADDR_RPADDR2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR3 : string;
  attribute REG_ADDR_RPADDR3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR4 : string;
  attribute REG_ADDR_RPADDR4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR5 : string;
  attribute REG_ADDR_RPADDR5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR6 : string;
  attribute REG_ADDR_RPADDR6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR7 : string;
  attribute REG_ADDR_RPADDR7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR8 : string;
  attribute REG_ADDR_RPADDR8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR9 : string;
  attribute REG_ADDR_RPADDR9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADR_MAP_CPM : string;
  attribute REG_ADR_MAP_CPM of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_FPD_AFI_0 : string;
  attribute REG_ADR_MAP_FPD_AFI_0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_FPD_AFI_1 : string;
  attribute REG_ADR_MAP_FPD_AFI_1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_LPD_AFI_FS : string;
  attribute REG_ADR_MAP_LPD_AFI_FS of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_0 : string;
  attribute REG_ADR_MAP_ME_ARRAY_0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_1 : string;
  attribute REG_ADR_MAP_ME_ARRAY_1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_2 : string;
  attribute REG_ADR_MAP_ME_ARRAY_2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_3 : string;
  attribute REG_ADR_MAP_ME_ARRAY_3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_PCIE : string;
  attribute REG_ADR_MAP_PCIE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_PMC : string;
  attribute REG_ADR_MAP_PMC of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_0 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_1 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_2 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_3 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_QSPI : string;
  attribute REG_ADR_MAP_QSPI of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_STM_GIC : string;
  attribute REG_ADR_MAP_STM_GIC of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_XPDS : string;
  attribute REG_ADR_MAP_XPDS of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_AXI_NON_MOD_DISABLE : string;
  attribute REG_AXI_NON_MOD_DISABLE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "1'b0";
  attribute REG_AXI_PAR_CHK : string;
  attribute REG_AXI_PAR_CHK of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "2'b00";
  attribute REG_CHOPSIZE : string;
  attribute REG_CHOPSIZE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "4'b1010";
  attribute REG_DDR_ADR_MAP0 : string;
  attribute REG_DDR_ADR_MAP0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "15'b110010010010010";
  attribute REG_DDR_ADR_MAP1 : string;
  attribute REG_DDR_ADR_MAP1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "15'b010001000001000";
  attribute REG_DDR_ADR_MAP2 : string;
  attribute REG_DDR_ADR_MAP2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "15'b001111111111111";
  attribute REG_DDR_ADR_MAP3 : string;
  attribute REG_DDR_ADR_MAP3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "15'b010001000001000";
  attribute REG_DDR_ADR_MAP4 : string;
  attribute REG_DDR_ADR_MAP4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "15'b001111111111111";
  attribute REG_DDR_ADR_MAP5 : string;
  attribute REG_DDR_ADR_MAP5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "15'b001111111111111";
  attribute REG_DDR_ADR_MAP6 : string;
  attribute REG_DDR_ADR_MAP6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "15'b001111111111111";
  attribute REG_DDR_DST_MAP0 : string;
  attribute REG_DDR_DST_MAP0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b001000000000";
  attribute REG_DDR_DST_MAP1 : string;
  attribute REG_DDR_DST_MAP1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b001001000000";
  attribute REG_DDR_DST_MAP2 : string;
  attribute REG_DDR_DST_MAP2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b001010000000";
  attribute REG_DDR_DST_MAP3 : string;
  attribute REG_DDR_DST_MAP3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_DDR_DST_MAP4 : string;
  attribute REG_DDR_DST_MAP4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_DDR_DST_MAP5 : string;
  attribute REG_DDR_DST_MAP5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_DDR_DST_MAP6 : string;
  attribute REG_DDR_DST_MAP6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_DDR_DST_MAP7 : string;
  attribute REG_DDR_DST_MAP7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_DWIDTH : string;
  attribute REG_DWIDTH of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "3'b100";
  attribute REG_ECC_CHK_EN : string;
  attribute REG_ECC_CHK_EN of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "1'b1";
  attribute REG_HBM_MAP_T0_CH0 : string;
  attribute REG_HBM_MAP_T0_CH0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH1 : string;
  attribute REG_HBM_MAP_T0_CH1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH10 : string;
  attribute REG_HBM_MAP_T0_CH10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH11 : string;
  attribute REG_HBM_MAP_T0_CH11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH12 : string;
  attribute REG_HBM_MAP_T0_CH12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH13 : string;
  attribute REG_HBM_MAP_T0_CH13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH14 : string;
  attribute REG_HBM_MAP_T0_CH14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH15 : string;
  attribute REG_HBM_MAP_T0_CH15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH2 : string;
  attribute REG_HBM_MAP_T0_CH2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH3 : string;
  attribute REG_HBM_MAP_T0_CH3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH4 : string;
  attribute REG_HBM_MAP_T0_CH4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH5 : string;
  attribute REG_HBM_MAP_T0_CH5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH6 : string;
  attribute REG_HBM_MAP_T0_CH6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH7 : string;
  attribute REG_HBM_MAP_T0_CH7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH8 : string;
  attribute REG_HBM_MAP_T0_CH8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH9 : string;
  attribute REG_HBM_MAP_T0_CH9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH0 : string;
  attribute REG_HBM_MAP_T1_CH0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH1 : string;
  attribute REG_HBM_MAP_T1_CH1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH10 : string;
  attribute REG_HBM_MAP_T1_CH10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH11 : string;
  attribute REG_HBM_MAP_T1_CH11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH12 : string;
  attribute REG_HBM_MAP_T1_CH12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH13 : string;
  attribute REG_HBM_MAP_T1_CH13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH14 : string;
  attribute REG_HBM_MAP_T1_CH14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH15 : string;
  attribute REG_HBM_MAP_T1_CH15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH2 : string;
  attribute REG_HBM_MAP_T1_CH2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH3 : string;
  attribute REG_HBM_MAP_T1_CH3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH4 : string;
  attribute REG_HBM_MAP_T1_CH4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH5 : string;
  attribute REG_HBM_MAP_T1_CH5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH6 : string;
  attribute REG_HBM_MAP_T1_CH6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH7 : string;
  attribute REG_HBM_MAP_T1_CH7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH8 : string;
  attribute REG_HBM_MAP_T1_CH8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH9 : string;
  attribute REG_HBM_MAP_T1_CH9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH0 : string;
  attribute REG_HBM_MAP_T2_CH0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH1 : string;
  attribute REG_HBM_MAP_T2_CH1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH10 : string;
  attribute REG_HBM_MAP_T2_CH10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH11 : string;
  attribute REG_HBM_MAP_T2_CH11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH12 : string;
  attribute REG_HBM_MAP_T2_CH12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH13 : string;
  attribute REG_HBM_MAP_T2_CH13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH14 : string;
  attribute REG_HBM_MAP_T2_CH14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH15 : string;
  attribute REG_HBM_MAP_T2_CH15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH2 : string;
  attribute REG_HBM_MAP_T2_CH2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH3 : string;
  attribute REG_HBM_MAP_T2_CH3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH4 : string;
  attribute REG_HBM_MAP_T2_CH4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH5 : string;
  attribute REG_HBM_MAP_T2_CH5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH6 : string;
  attribute REG_HBM_MAP_T2_CH6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH7 : string;
  attribute REG_HBM_MAP_T2_CH7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH8 : string;
  attribute REG_HBM_MAP_T2_CH8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH9 : string;
  attribute REG_HBM_MAP_T2_CH9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH0 : string;
  attribute REG_HBM_MAP_T3_CH0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH1 : string;
  attribute REG_HBM_MAP_T3_CH1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH10 : string;
  attribute REG_HBM_MAP_T3_CH10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH11 : string;
  attribute REG_HBM_MAP_T3_CH11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH12 : string;
  attribute REG_HBM_MAP_T3_CH12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH13 : string;
  attribute REG_HBM_MAP_T3_CH13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH14 : string;
  attribute REG_HBM_MAP_T3_CH14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH15 : string;
  attribute REG_HBM_MAP_T3_CH15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH2 : string;
  attribute REG_HBM_MAP_T3_CH2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH3 : string;
  attribute REG_HBM_MAP_T3_CH3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH4 : string;
  attribute REG_HBM_MAP_T3_CH4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH5 : string;
  attribute REG_HBM_MAP_T3_CH5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH6 : string;
  attribute REG_HBM_MAP_T3_CH6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH7 : string;
  attribute REG_HBM_MAP_T3_CH7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH8 : string;
  attribute REG_HBM_MAP_T3_CH8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH9 : string;
  attribute REG_HBM_MAP_T3_CH9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_MODE_SELECT : string;
  attribute REG_MODE_SELECT of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_OUTSTANDING_RD_TXN : string;
  attribute REG_OUTSTANDING_RD_TXN of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "7'b1000000";
  attribute REG_OUTSTANDING_WR_TXN : string;
  attribute REG_OUTSTANDING_WR_TXN of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "7'b1000000";
  attribute REG_PRIORITY : string;
  attribute REG_PRIORITY of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "2'b00";
  attribute REG_RD_AXPROT_SEL : string;
  attribute REG_RD_AXPROT_SEL of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "6'b000000";
  attribute REG_RD_RATE_CREDIT_DROP : string;
  attribute REG_RD_RATE_CREDIT_DROP of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "10'b0000000100";
  attribute REG_RD_RATE_CREDIT_LIMIT : string;
  attribute REG_RD_RATE_CREDIT_LIMIT of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "13'b0000100000000";
  attribute REG_RD_VCA_TOKEN0 : string;
  attribute REG_RD_VCA_TOKEN0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "8'b00110011";
  attribute REG_RPOISON_TO_SLVERR : string;
  attribute REG_RPOISON_TO_SLVERR of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "1'b0";
  attribute REG_RROB_RAM_SETTING : string;
  attribute REG_RROB_RAM_SETTING of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "9'b000010010";
  attribute REG_SMID_SEL : string;
  attribute REG_SMID_SEL of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "20'b00000000000000000000";
  attribute REG_SRC : string;
  attribute REG_SRC of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b000010000000";
  attribute REG_TBASE_AXI_TIMEOUT : string;
  attribute REG_TBASE_AXI_TIMEOUT of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "3'b001";
  attribute REG_TBASE_MODE_RLIMIT_RD : string;
  attribute REG_TBASE_MODE_RLIMIT_RD of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "3'b010";
  attribute REG_TBASE_MODE_RLIMIT_WR : string;
  attribute REG_TBASE_MODE_RLIMIT_WR of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "3'b010";
  attribute REG_TBASE_TRK_TIMEOUT : string;
  attribute REG_TBASE_TRK_TIMEOUT of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "3'b001";
  attribute REG_VC_MAP : string;
  attribute REG_VC_MAP of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "12'b111110101000";
  attribute REG_WBUF_LAUNCH_SIZE : string;
  attribute REG_WBUF_LAUNCH_SIZE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "6'b010000";
  attribute REG_WBUF_RAM_SETTING : string;
  attribute REG_WBUF_RAM_SETTING of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "9'b000010010";
  attribute REG_WR_AXPROT_SEL : string;
  attribute REG_WR_AXPROT_SEL of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "6'b000000";
  attribute REG_WR_RATE_CREDIT_DROP : string;
  attribute REG_WR_RATE_CREDIT_DROP of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "10'b0000000100";
  attribute REG_WR_RATE_CREDIT_LIMIT : string;
  attribute REG_WR_RATE_CREDIT_LIMIT of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "13'b0000100000000";
  attribute REG_WR_VCA_TOKEN0 : string;
  attribute REG_WR_VCA_TOKEN0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top : entity is "8'b00010000";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top is
  signal NLW_NOC_NMU128_INST_IF_NOC_NPP_IN_NOC_CREDIT_RETURN_EN_UNCONNECTED : STD_LOGIC;
  signal NLW_NOC_NMU128_INST_IF_NOC_NPP_OUT_NOC_FLIT_EN_UNCONNECTED : STD_LOGIC;
  signal NLW_NOC_NMU128_INST_IF_NOC_NPP_OUT_NOC_VALID_EN_UNCONNECTED : STD_LOGIC;
  signal NLW_NOC_NMU128_INST_IF_NOC_AXI_BUSER_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_NOC_NMU128_INST_IF_NOC_AXI_RUSER_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_NOC_NMU128_INST_IF_NOC_AXI_TDEST_UNCONNECTED : STD_LOGIC_VECTOR ( 9 downto 0 );
  attribute BOX_TYPE : string;
  attribute BOX_TYPE of NOC_NMU128_INST : label is "PRIMITIVE";
  attribute DONT_TOUCH : boolean;
  attribute DONT_TOUCH of NOC_NMU128_INST : label is std.standard.true;
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARID";
begin
NOC_NMU128_INST: unisim.vcomponents.NOC_NMU128
    generic map(
      REG_ADDR_DST0 => X"0000",
      REG_ADDR_DST1 => X"0000",
      REG_ADDR_DST10 => X"0000",
      REG_ADDR_DST11 => X"0000",
      REG_ADDR_DST12 => X"0000",
      REG_ADDR_DST13 => X"0000",
      REG_ADDR_DST14 => X"0000",
      REG_ADDR_DST15 => X"0000",
      REG_ADDR_DST2 => X"0000",
      REG_ADDR_DST3 => X"0000",
      REG_ADDR_DST4 => X"0000",
      REG_ADDR_DST5 => X"0000",
      REG_ADDR_DST6 => X"0000",
      REG_ADDR_DST7 => X"0000",
      REG_ADDR_DST8 => X"0000",
      REG_ADDR_DST9 => X"0000",
      REG_ADDR_ENABLE => X"0000",
      REG_ADDR_MADDR0 => X"00000000",
      REG_ADDR_MADDR1 => X"00000000",
      REG_ADDR_MADDR10 => X"00000000",
      REG_ADDR_MADDR11 => X"00000000",
      REG_ADDR_MADDR12 => X"00000000",
      REG_ADDR_MADDR13 => X"00000000",
      REG_ADDR_MADDR14 => X"00000000",
      REG_ADDR_MADDR15 => X"00000000",
      REG_ADDR_MADDR2 => X"00000000",
      REG_ADDR_MADDR3 => X"00000000",
      REG_ADDR_MADDR4 => X"00000000",
      REG_ADDR_MADDR5 => X"00000000",
      REG_ADDR_MADDR6 => X"00000000",
      REG_ADDR_MADDR7 => X"00000000",
      REG_ADDR_MADDR8 => X"00000000",
      REG_ADDR_MADDR9 => X"00000000",
      REG_ADDR_MASK0 => X"00000000",
      REG_ADDR_MASK1 => X"00000000",
      REG_ADDR_MASK10 => X"00000000",
      REG_ADDR_MASK11 => X"00000000",
      REG_ADDR_MASK12 => X"00000000",
      REG_ADDR_MASK13 => X"00000000",
      REG_ADDR_MASK14 => X"00000000",
      REG_ADDR_MASK15 => X"00000000",
      REG_ADDR_MASK2 => X"00000000",
      REG_ADDR_MASK3 => X"00000000",
      REG_ADDR_MASK4 => X"00000000",
      REG_ADDR_MASK5 => X"00000000",
      REG_ADDR_MASK6 => X"00000000",
      REG_ADDR_MASK7 => X"00000000",
      REG_ADDR_MASK8 => X"00000000",
      REG_ADDR_MASK9 => X"00000000",
      REG_ADDR_REMAP => X"0000",
      REG_ADDR_RPADDR0 => X"00000000",
      REG_ADDR_RPADDR1 => X"00000000",
      REG_ADDR_RPADDR10 => X"00000000",
      REG_ADDR_RPADDR11 => X"00000000",
      REG_ADDR_RPADDR12 => X"00000000",
      REG_ADDR_RPADDR13 => X"00000000",
      REG_ADDR_RPADDR14 => X"00000000",
      REG_ADDR_RPADDR15 => X"00000000",
      REG_ADDR_RPADDR2 => X"00000000",
      REG_ADDR_RPADDR3 => X"00000000",
      REG_ADDR_RPADDR4 => X"00000000",
      REG_ADDR_RPADDR5 => X"00000000",
      REG_ADDR_RPADDR6 => X"00000000",
      REG_ADDR_RPADDR7 => X"00000000",
      REG_ADDR_RPADDR8 => X"00000000",
      REG_ADDR_RPADDR9 => X"00000000",
      REG_ADR_MAP_CPM => X"FC0",
      REG_ADR_MAP_FPD_AFI_0 => X"FC0",
      REG_ADR_MAP_FPD_AFI_1 => X"FC0",
      REG_ADR_MAP_LPD_AFI_FS => X"FC0",
      REG_ADR_MAP_ME_ARRAY_0 => X"FC0",
      REG_ADR_MAP_ME_ARRAY_1 => X"FC0",
      REG_ADR_MAP_ME_ARRAY_2 => X"FC0",
      REG_ADR_MAP_ME_ARRAY_3 => X"FC0",
      REG_ADR_MAP_PCIE => X"FC0",
      REG_ADR_MAP_PMC => X"FC0",
      REG_ADR_MAP_PMC_ALIAS_0 => X"FC0",
      REG_ADR_MAP_PMC_ALIAS_1 => X"FC0",
      REG_ADR_MAP_PMC_ALIAS_2 => X"FC0",
      REG_ADR_MAP_PMC_ALIAS_3 => X"FC0",
      REG_ADR_MAP_QSPI => X"FC0",
      REG_ADR_MAP_STM_GIC => X"FC0",
      REG_ADR_MAP_XPDS => X"FC0",
      REG_AXI_NON_MOD_DISABLE => '0',
      REG_AXI_PAR_CHK => B"00",
      REG_CHOPSIZE => X"A",
      REG_DDR_ADR_MAP0 => B"110" & X"492",
      REG_DDR_ADR_MAP1 => B"010" & X"208",
      REG_DDR_ADR_MAP2 => B"001" & X"FFF",
      REG_DDR_ADR_MAP3 => B"010" & X"208",
      REG_DDR_ADR_MAP4 => B"001" & X"FFF",
      REG_DDR_ADR_MAP5 => B"001" & X"FFF",
      REG_DDR_ADR_MAP6 => B"001" & X"FFF",
      REG_DDR_DST_MAP0 => X"200",
      REG_DDR_DST_MAP1 => X"240",
      REG_DDR_DST_MAP2 => X"280",
      REG_DDR_DST_MAP3 => X"FC0",
      REG_DDR_DST_MAP4 => X"FC0",
      REG_DDR_DST_MAP5 => X"FC0",
      REG_DDR_DST_MAP6 => X"FC0",
      REG_DDR_DST_MAP7 => X"FC0",
      REG_DWIDTH => B"100",
      REG_ECC_CHK_EN => '1',
      REG_HBM_MAP_T0_CH0 => X"FC0",
      REG_HBM_MAP_T0_CH1 => X"FC0",
      REG_HBM_MAP_T0_CH10 => X"FC0",
      REG_HBM_MAP_T0_CH11 => X"FC0",
      REG_HBM_MAP_T0_CH12 => X"FC0",
      REG_HBM_MAP_T0_CH13 => X"FC0",
      REG_HBM_MAP_T0_CH14 => X"FC0",
      REG_HBM_MAP_T0_CH15 => X"FC0",
      REG_HBM_MAP_T0_CH2 => X"FC0",
      REG_HBM_MAP_T0_CH3 => X"FC0",
      REG_HBM_MAP_T0_CH4 => X"FC0",
      REG_HBM_MAP_T0_CH5 => X"FC0",
      REG_HBM_MAP_T0_CH6 => X"FC0",
      REG_HBM_MAP_T0_CH7 => X"FC0",
      REG_HBM_MAP_T0_CH8 => X"FC0",
      REG_HBM_MAP_T0_CH9 => X"FC0",
      REG_HBM_MAP_T1_CH0 => X"FC0",
      REG_HBM_MAP_T1_CH1 => X"FC0",
      REG_HBM_MAP_T1_CH10 => X"FC0",
      REG_HBM_MAP_T1_CH11 => X"FC0",
      REG_HBM_MAP_T1_CH12 => X"FC0",
      REG_HBM_MAP_T1_CH13 => X"FC0",
      REG_HBM_MAP_T1_CH14 => X"FC0",
      REG_HBM_MAP_T1_CH15 => X"FC0",
      REG_HBM_MAP_T1_CH2 => X"FC0",
      REG_HBM_MAP_T1_CH3 => X"FC0",
      REG_HBM_MAP_T1_CH4 => X"FC0",
      REG_HBM_MAP_T1_CH5 => X"FC0",
      REG_HBM_MAP_T1_CH6 => X"FC0",
      REG_HBM_MAP_T1_CH7 => X"FC0",
      REG_HBM_MAP_T1_CH8 => X"FC0",
      REG_HBM_MAP_T1_CH9 => X"FC0",
      REG_HBM_MAP_T2_CH0 => X"FC0",
      REG_HBM_MAP_T2_CH1 => X"FC0",
      REG_HBM_MAP_T2_CH10 => X"FC0",
      REG_HBM_MAP_T2_CH11 => X"FC0",
      REG_HBM_MAP_T2_CH12 => X"FC0",
      REG_HBM_MAP_T2_CH13 => X"FC0",
      REG_HBM_MAP_T2_CH14 => X"FC0",
      REG_HBM_MAP_T2_CH15 => X"FC0",
      REG_HBM_MAP_T2_CH2 => X"FC0",
      REG_HBM_MAP_T2_CH3 => X"FC0",
      REG_HBM_MAP_T2_CH4 => X"FC0",
      REG_HBM_MAP_T2_CH5 => X"FC0",
      REG_HBM_MAP_T2_CH6 => X"FC0",
      REG_HBM_MAP_T2_CH7 => X"FC0",
      REG_HBM_MAP_T2_CH8 => X"FC0",
      REG_HBM_MAP_T2_CH9 => X"FC0",
      REG_HBM_MAP_T3_CH0 => X"FC0",
      REG_HBM_MAP_T3_CH1 => X"FC0",
      REG_HBM_MAP_T3_CH10 => X"FC0",
      REG_HBM_MAP_T3_CH11 => X"FC0",
      REG_HBM_MAP_T3_CH12 => X"FC0",
      REG_HBM_MAP_T3_CH13 => X"FC0",
      REG_HBM_MAP_T3_CH14 => X"FC0",
      REG_HBM_MAP_T3_CH15 => X"FC0",
      REG_HBM_MAP_T3_CH2 => X"FC0",
      REG_HBM_MAP_T3_CH3 => X"FC0",
      REG_HBM_MAP_T3_CH4 => X"FC0",
      REG_HBM_MAP_T3_CH5 => X"FC0",
      REG_HBM_MAP_T3_CH6 => X"FC0",
      REG_HBM_MAP_T3_CH7 => X"FC0",
      REG_HBM_MAP_T3_CH8 => X"FC0",
      REG_HBM_MAP_T3_CH9 => X"FC0",
      REG_MODE_SELECT => X"0000",
      REG_OUTSTANDING_RD_TXN => B"100" & X"0",
      REG_OUTSTANDING_WR_TXN => B"100" & X"0",
      REG_PRIORITY => B"00",
      REG_RD_AXPROT_SEL => B"00" & X"0",
      REG_RD_RATE_CREDIT_DROP => B"00" & X"04",
      REG_RD_RATE_CREDIT_LIMIT => B"0" & X"100",
      REG_RD_VCA_TOKEN0 => X"33",
      REG_RPOISON_TO_SLVERR => '0',
      REG_RROB_RAM_SETTING => B"0" & X"12",
      REG_SMID_SEL => X"00000",
      REG_SRC => X"080",
      REG_TBASE_AXI_TIMEOUT => X"1",
      REG_TBASE_MODE_RLIMIT_RD => B"010",
      REG_TBASE_MODE_RLIMIT_WR => B"010",
      REG_TBASE_TRK_TIMEOUT => X"1",
      REG_VC_MAP => X"FA8",
      REG_WBUF_LAUNCH_SIZE => B"01" & X"0",
      REG_WBUF_RAM_SETTING => B"0" & X"12",
      REG_WR_AXPROT_SEL => B"00" & X"0",
      REG_WR_RATE_CREDIT_DROP => B"00" & X"04",
      REG_WR_RATE_CREDIT_LIMIT => B"0" & X"100",
      REG_WR_VCA_TOKEN0 => X"10"
    )
        port map (
      AXI_IN => AXI_IN,
      CLK => aclk,
      IF_NOC_AXI_ARADDR(63 downto 0) => IF_NOC_AXI_ARADDR(63 downto 0),
      IF_NOC_AXI_ARADDR_PAR(7 downto 0) => IF_NOC_AXI_ARUSER(17 downto 10),
      IF_NOC_AXI_ARBURST(1 downto 0) => IF_NOC_AXI_ARBURST(1 downto 0),
      IF_NOC_AXI_ARCACHE(3 downto 0) => IF_NOC_AXI_ARCACHE(3 downto 0),
      IF_NOC_AXI_ARID(15 downto 0) => IF_NOC_AXI_ARID(15 downto 0),
      IF_NOC_AXI_ARLEN(7 downto 0) => IF_NOC_AXI_ARLEN(7 downto 0),
      IF_NOC_AXI_ARLOCK(0) => IF_NOC_AXI_ARLOCK(0),
      IF_NOC_AXI_ARPROT(2 downto 0) => IF_NOC_AXI_ARPROT(2 downto 0),
      IF_NOC_AXI_ARQOS(3 downto 0) => IF_NOC_AXI_ARQOS(3 downto 0),
      IF_NOC_AXI_ARREADY => IF_NOC_AXI_ARREADY,
      IF_NOC_AXI_ARREGION(3 downto 0) => IF_NOC_AXI_ARREGION(3 downto 0),
      IF_NOC_AXI_ARSIZE(2 downto 0) => IF_NOC_AXI_ARSIZE(2 downto 0),
      IF_NOC_AXI_ARUSER(15 downto 10) => B"000000",
      IF_NOC_AXI_ARUSER(9 downto 0) => IF_NOC_AXI_ARUSER(9 downto 0),
      IF_NOC_AXI_ARVALID => IF_NOC_AXI_ARVALID,
      IF_NOC_AXI_AWADDR(63 downto 0) => IF_NOC_AXI_AWADDR(63 downto 0),
      IF_NOC_AXI_AWADDR_PAR(7 downto 0) => IF_NOC_AXI_AWUSER(17 downto 10),
      IF_NOC_AXI_AWBURST(1 downto 0) => IF_NOC_AXI_AWBURST(1 downto 0),
      IF_NOC_AXI_AWCACHE(3 downto 0) => IF_NOC_AXI_AWCACHE(3 downto 0),
      IF_NOC_AXI_AWID(15 downto 0) => IF_NOC_AXI_AWID(15 downto 0),
      IF_NOC_AXI_AWLEN(7 downto 0) => IF_NOC_AXI_AWLEN(7 downto 0),
      IF_NOC_AXI_AWLOCK(0) => IF_NOC_AXI_AWLOCK(0),
      IF_NOC_AXI_AWPROT(2 downto 0) => IF_NOC_AXI_AWPROT(2 downto 0),
      IF_NOC_AXI_AWQOS(3 downto 0) => IF_NOC_AXI_AWQOS(3 downto 0),
      IF_NOC_AXI_AWREADY => IF_NOC_AXI_AWREADY,
      IF_NOC_AXI_AWREGION(3 downto 0) => IF_NOC_AXI_AWREGION(3 downto 0),
      IF_NOC_AXI_AWSIZE(2 downto 0) => IF_NOC_AXI_AWSIZE(2 downto 0),
      IF_NOC_AXI_AWUSER(15 downto 10) => B"000000",
      IF_NOC_AXI_AWUSER(9 downto 0) => IF_NOC_AXI_AWUSER(9 downto 0),
      IF_NOC_AXI_AWVALID => IF_NOC_AXI_AWVALID,
      IF_NOC_AXI_BID(15 downto 0) => IF_NOC_AXI_BID(15 downto 0),
      IF_NOC_AXI_BREADY => IF_NOC_AXI_BREADY,
      IF_NOC_AXI_BRESP(1 downto 0) => IF_NOC_AXI_BRESP(1 downto 0),
      IF_NOC_AXI_BUSER(15 downto 0) => NLW_NOC_NMU128_INST_IF_NOC_AXI_BUSER_UNCONNECTED(15 downto 0),
      IF_NOC_AXI_BVALID => IF_NOC_AXI_BVALID,
      IF_NOC_AXI_RDATA(127 downto 0) => IF_NOC_AXI_RDATA(127 downto 0),
      IF_NOC_AXI_RDATA_PAR(15 downto 0) => IF_NOC_AXI_RUSER(16 downto 1),
      IF_NOC_AXI_RID(15 downto 0) => IF_NOC_AXI_RID(15 downto 0),
      IF_NOC_AXI_RLAST(0) => IF_NOC_AXI_RLAST(0),
      IF_NOC_AXI_RPOISON => IF_NOC_AXI_RUSER(0),
      IF_NOC_AXI_RREADY => IF_NOC_AXI_RREADY,
      IF_NOC_AXI_RRESP(1 downto 0) => IF_NOC_AXI_RRESP(1 downto 0),
      IF_NOC_AXI_RUSER(15 downto 0) => NLW_NOC_NMU128_INST_IF_NOC_AXI_RUSER_UNCONNECTED(15 downto 0),
      IF_NOC_AXI_RVALID => IF_NOC_AXI_RVALID,
      IF_NOC_AXI_TDEST(9 downto 0) => NLW_NOC_NMU128_INST_IF_NOC_AXI_TDEST_UNCONNECTED(9 downto 0),
      IF_NOC_AXI_WDATA(127 downto 0) => IF_NOC_AXI_WDATA(127 downto 0),
      IF_NOC_AXI_WDATA_PAR(15 downto 0) => IF_NOC_AXI_WUSER(16 downto 1),
      IF_NOC_AXI_WID(15 downto 0) => B"0000000000000000",
      IF_NOC_AXI_WLAST(0) => IF_NOC_AXI_WLAST(0),
      IF_NOC_AXI_WPOISON => IF_NOC_AXI_WUSER(0),
      IF_NOC_AXI_WREADY => IF_NOC_AXI_WREADY,
      IF_NOC_AXI_WSTRB(15 downto 0) => IF_NOC_AXI_WSTRB(15 downto 0),
      IF_NOC_AXI_WUSER(15 downto 0) => B"0000000000000000",
      IF_NOC_AXI_WVALID => IF_NOC_AXI_WVALID,
      IF_NOC_NPP_IN_NOC_CREDIT_RDY => IF_NOC_NPP_IN_NOC_CREDIT_RDY,
      IF_NOC_NPP_IN_NOC_CREDIT_RETURN(7 downto 0) => IF_NOC_NPP_IN_NOC_CREDIT_RETURN(7 downto 0),
      IF_NOC_NPP_IN_NOC_CREDIT_RETURN_EN => NLW_NOC_NMU128_INST_IF_NOC_NPP_IN_NOC_CREDIT_RETURN_EN_UNCONNECTED,
      IF_NOC_NPP_IN_NOC_FLIT(181 downto 0) => IF_NOC_NPP_IN_NOC_FLIT(181 downto 0),
      IF_NOC_NPP_IN_NOC_FLIT_EN => '1',
      IF_NOC_NPP_IN_NOC_VALID(7 downto 0) => IF_NOC_NPP_IN_NOC_VALID(7 downto 0),
      IF_NOC_NPP_IN_NOC_VALID_EN => '1',
      IF_NOC_NPP_OUT_NOC_CREDIT_RDY => IF_NOC_NPP_OUT_NOC_CREDIT_RDY,
      IF_NOC_NPP_OUT_NOC_CREDIT_RETURN(7 downto 0) => IF_NOC_NPP_OUT_NOC_CREDIT_RETURN(7 downto 0),
      IF_NOC_NPP_OUT_NOC_CREDIT_RETURN_EN => '1',
      IF_NOC_NPP_OUT_NOC_FLIT(181 downto 0) => IF_NOC_NPP_OUT_NOC_FLIT(181 downto 0),
      IF_NOC_NPP_OUT_NOC_FLIT_EN => NLW_NOC_NMU128_INST_IF_NOC_NPP_OUT_NOC_FLIT_EN_UNCONNECTED,
      IF_NOC_NPP_OUT_NOC_VALID(7 downto 0) => IF_NOC_NPP_OUT_NOC_VALID(7 downto 0),
      IF_NOC_NPP_OUT_NOC_VALID_EN => NLW_NOC_NMU128_INST_IF_NOC_NPP_OUT_NOC_VALID_EN_UNCONNECTED,
      NMU => NMU,
      NMU_RD_DEST_MODE => NMU_RD_DEST_MODE,
      NMU_RD_USR_DST(11 downto 0) => NMU_RD_USR_DST(11 downto 0),
      NMU_USR_INTERRUPT_IN(3 downto 0) => B"0000",
      NMU_WR_DEST_MODE => NMU_WR_DEST_MODE,
      NMU_WR_USR_DST(11 downto 0) => NMU_WR_USR_DST(11 downto 0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top is
  port (
    IF_NOC_AXI_WVALID : in STD_LOGIC;
    IF_NOC_AXI_WREADY : out STD_LOGIC;
    IF_NOC_AXI_WLAST : in STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_AWID : in STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_WDATA : in STD_LOGIC_VECTOR ( 127 downto 0 );
    IF_NOC_AXI_WSTRB : in STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_ARREADY : out STD_LOGIC;
    IF_NOC_AXI_AWREADY : out STD_LOGIC;
    IF_NOC_AXI_BID : out STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_BRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_BVALID : out STD_LOGIC;
    IF_NOC_AXI_RDATA : out STD_LOGIC_VECTOR ( 127 downto 0 );
    IF_NOC_AXI_RID : out STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_RLAST : out STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_RRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_RUSER : out STD_LOGIC_VECTOR ( 16 downto 0 );
    IF_NOC_AXI_RVALID : out STD_LOGIC;
    IF_NOC_NPP_IN_NOC_CREDIT_RETURN : out STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_NPP_OUT_NOC_CREDIT_RDY : out STD_LOGIC;
    IF_NOC_NPP_OUT_NOC_FLIT : out STD_LOGIC_VECTOR ( 181 downto 0 );
    IF_NOC_NPP_OUT_NOC_VALID : out STD_LOGIC_VECTOR ( 7 downto 0 );
    aclk : in STD_LOGIC;
    IF_NOC_AXI_ARADDR : in STD_LOGIC_VECTOR ( 63 downto 0 );
    IF_NOC_AXI_ARBURST : in STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_ARCACHE : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_ARID : in STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_ARLEN : in STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_AXI_ARLOCK : in STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_ARPROT : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_ARQOS : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_ARREGION : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_ARSIZE : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_ARUSER : in STD_LOGIC_VECTOR ( 17 downto 0 );
    NMU_RD_DEST_MODE : in STD_LOGIC;
    NMU_WR_DEST_MODE : in STD_LOGIC;
    IF_NOC_AXI_ARVALID : in STD_LOGIC;
    IF_NOC_AXI_AWADDR : in STD_LOGIC_VECTOR ( 63 downto 0 );
    IF_NOC_AXI_AWBURST : in STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_AWCACHE : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_AWLEN : in STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_AXI_AWLOCK : in STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_AWPROT : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_AWQOS : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_AWREGION : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_AWSIZE : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_AWUSER : in STD_LOGIC_VECTOR ( 17 downto 0 );
    IF_NOC_AXI_AWVALID : in STD_LOGIC;
    IF_NOC_AXI_BREADY : in STD_LOGIC;
    IF_NOC_AXI_RREADY : in STD_LOGIC;
    IF_NOC_AXI_WUSER : in STD_LOGIC_VECTOR ( 16 downto 0 );
    IF_NOC_NPP_IN_NOC_CREDIT_RDY : in STD_LOGIC;
    IF_NOC_NPP_IN_NOC_FLIT : in STD_LOGIC_VECTOR ( 181 downto 0 );
    IF_NOC_NPP_IN_NOC_VALID : in STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_NPP_OUT_NOC_CREDIT_RETURN : in STD_LOGIC_VECTOR ( 7 downto 0 );
    NMU : out STD_LOGIC;
    AXI_IN : in STD_LOGIC;
    NMU_WR_USR_DST : in STD_LOGIC_VECTOR ( 11 downto 0 );
    NMU_RD_USR_DST : in STD_LOGIC_VECTOR ( 11 downto 0 )
  );
  attribute REG_ADDR_DST0 : string;
  attribute REG_ADDR_DST0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST1 : string;
  attribute REG_ADDR_DST1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST10 : string;
  attribute REG_ADDR_DST10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST11 : string;
  attribute REG_ADDR_DST11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST12 : string;
  attribute REG_ADDR_DST12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST13 : string;
  attribute REG_ADDR_DST13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST14 : string;
  attribute REG_ADDR_DST14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST15 : string;
  attribute REG_ADDR_DST15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST2 : string;
  attribute REG_ADDR_DST2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST3 : string;
  attribute REG_ADDR_DST3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST4 : string;
  attribute REG_ADDR_DST4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST5 : string;
  attribute REG_ADDR_DST5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST6 : string;
  attribute REG_ADDR_DST6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST7 : string;
  attribute REG_ADDR_DST7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST8 : string;
  attribute REG_ADDR_DST8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST9 : string;
  attribute REG_ADDR_DST9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_ENABLE : string;
  attribute REG_ADDR_ENABLE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_MADDR0 : string;
  attribute REG_ADDR_MADDR0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR1 : string;
  attribute REG_ADDR_MADDR1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR10 : string;
  attribute REG_ADDR_MADDR10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR11 : string;
  attribute REG_ADDR_MADDR11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR12 : string;
  attribute REG_ADDR_MADDR12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR13 : string;
  attribute REG_ADDR_MADDR13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR14 : string;
  attribute REG_ADDR_MADDR14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR15 : string;
  attribute REG_ADDR_MADDR15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR2 : string;
  attribute REG_ADDR_MADDR2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR3 : string;
  attribute REG_ADDR_MADDR3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR4 : string;
  attribute REG_ADDR_MADDR4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR5 : string;
  attribute REG_ADDR_MADDR5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR6 : string;
  attribute REG_ADDR_MADDR6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR7 : string;
  attribute REG_ADDR_MADDR7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR8 : string;
  attribute REG_ADDR_MADDR8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR9 : string;
  attribute REG_ADDR_MADDR9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK0 : string;
  attribute REG_ADDR_MASK0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK1 : string;
  attribute REG_ADDR_MASK1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK10 : string;
  attribute REG_ADDR_MASK10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK11 : string;
  attribute REG_ADDR_MASK11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK12 : string;
  attribute REG_ADDR_MASK12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK13 : string;
  attribute REG_ADDR_MASK13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK14 : string;
  attribute REG_ADDR_MASK14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK15 : string;
  attribute REG_ADDR_MASK15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK2 : string;
  attribute REG_ADDR_MASK2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK3 : string;
  attribute REG_ADDR_MASK3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK4 : string;
  attribute REG_ADDR_MASK4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK5 : string;
  attribute REG_ADDR_MASK5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK6 : string;
  attribute REG_ADDR_MASK6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK7 : string;
  attribute REG_ADDR_MASK7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK8 : string;
  attribute REG_ADDR_MASK8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK9 : string;
  attribute REG_ADDR_MASK9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_REMAP : string;
  attribute REG_ADDR_REMAP of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_RPADDR0 : string;
  attribute REG_ADDR_RPADDR0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR1 : string;
  attribute REG_ADDR_RPADDR1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR10 : string;
  attribute REG_ADDR_RPADDR10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR11 : string;
  attribute REG_ADDR_RPADDR11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR12 : string;
  attribute REG_ADDR_RPADDR12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR13 : string;
  attribute REG_ADDR_RPADDR13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR14 : string;
  attribute REG_ADDR_RPADDR14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR15 : string;
  attribute REG_ADDR_RPADDR15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR2 : string;
  attribute REG_ADDR_RPADDR2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR3 : string;
  attribute REG_ADDR_RPADDR3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR4 : string;
  attribute REG_ADDR_RPADDR4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR5 : string;
  attribute REG_ADDR_RPADDR5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR6 : string;
  attribute REG_ADDR_RPADDR6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR7 : string;
  attribute REG_ADDR_RPADDR7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR8 : string;
  attribute REG_ADDR_RPADDR8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR9 : string;
  attribute REG_ADDR_RPADDR9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADR_MAP_CPM : string;
  attribute REG_ADR_MAP_CPM of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_FPD_AFI_0 : string;
  attribute REG_ADR_MAP_FPD_AFI_0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_FPD_AFI_1 : string;
  attribute REG_ADR_MAP_FPD_AFI_1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_LPD_AFI_FS : string;
  attribute REG_ADR_MAP_LPD_AFI_FS of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_0 : string;
  attribute REG_ADR_MAP_ME_ARRAY_0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_1 : string;
  attribute REG_ADR_MAP_ME_ARRAY_1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_2 : string;
  attribute REG_ADR_MAP_ME_ARRAY_2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_3 : string;
  attribute REG_ADR_MAP_ME_ARRAY_3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_PCIE : string;
  attribute REG_ADR_MAP_PCIE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_PMC : string;
  attribute REG_ADR_MAP_PMC of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_0 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_1 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_2 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_3 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_QSPI : string;
  attribute REG_ADR_MAP_QSPI of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_STM_GIC : string;
  attribute REG_ADR_MAP_STM_GIC of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_XPDS : string;
  attribute REG_ADR_MAP_XPDS of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_AXI_NON_MOD_DISABLE : string;
  attribute REG_AXI_NON_MOD_DISABLE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "1'b0";
  attribute REG_AXI_PAR_CHK : string;
  attribute REG_AXI_PAR_CHK of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "2'b00";
  attribute REG_CHOPSIZE : string;
  attribute REG_CHOPSIZE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "4'b1010";
  attribute REG_DDR_ADR_MAP0 : string;
  attribute REG_DDR_ADR_MAP0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "15'b110010010010010";
  attribute REG_DDR_ADR_MAP1 : string;
  attribute REG_DDR_ADR_MAP1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "15'b010001000001000";
  attribute REG_DDR_ADR_MAP2 : string;
  attribute REG_DDR_ADR_MAP2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "15'b001111111111111";
  attribute REG_DDR_ADR_MAP3 : string;
  attribute REG_DDR_ADR_MAP3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "15'b010001000001000";
  attribute REG_DDR_ADR_MAP4 : string;
  attribute REG_DDR_ADR_MAP4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "15'b001111111111111";
  attribute REG_DDR_ADR_MAP5 : string;
  attribute REG_DDR_ADR_MAP5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "15'b001111111111111";
  attribute REG_DDR_ADR_MAP6 : string;
  attribute REG_DDR_ADR_MAP6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "15'b001111111111111";
  attribute REG_DDR_DST_MAP0 : string;
  attribute REG_DDR_DST_MAP0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b001000000000";
  attribute REG_DDR_DST_MAP1 : string;
  attribute REG_DDR_DST_MAP1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b001001000000";
  attribute REG_DDR_DST_MAP2 : string;
  attribute REG_DDR_DST_MAP2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b001010000000";
  attribute REG_DDR_DST_MAP3 : string;
  attribute REG_DDR_DST_MAP3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_DDR_DST_MAP4 : string;
  attribute REG_DDR_DST_MAP4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_DDR_DST_MAP5 : string;
  attribute REG_DDR_DST_MAP5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_DDR_DST_MAP6 : string;
  attribute REG_DDR_DST_MAP6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_DDR_DST_MAP7 : string;
  attribute REG_DDR_DST_MAP7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_DWIDTH : string;
  attribute REG_DWIDTH of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "3'b100";
  attribute REG_ECC_CHK_EN : string;
  attribute REG_ECC_CHK_EN of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "1'b1";
  attribute REG_HBM_MAP_T0_CH0 : string;
  attribute REG_HBM_MAP_T0_CH0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH1 : string;
  attribute REG_HBM_MAP_T0_CH1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH10 : string;
  attribute REG_HBM_MAP_T0_CH10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH11 : string;
  attribute REG_HBM_MAP_T0_CH11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH12 : string;
  attribute REG_HBM_MAP_T0_CH12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH13 : string;
  attribute REG_HBM_MAP_T0_CH13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH14 : string;
  attribute REG_HBM_MAP_T0_CH14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH15 : string;
  attribute REG_HBM_MAP_T0_CH15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH2 : string;
  attribute REG_HBM_MAP_T0_CH2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH3 : string;
  attribute REG_HBM_MAP_T0_CH3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH4 : string;
  attribute REG_HBM_MAP_T0_CH4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH5 : string;
  attribute REG_HBM_MAP_T0_CH5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH6 : string;
  attribute REG_HBM_MAP_T0_CH6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH7 : string;
  attribute REG_HBM_MAP_T0_CH7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH8 : string;
  attribute REG_HBM_MAP_T0_CH8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH9 : string;
  attribute REG_HBM_MAP_T0_CH9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH0 : string;
  attribute REG_HBM_MAP_T1_CH0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH1 : string;
  attribute REG_HBM_MAP_T1_CH1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH10 : string;
  attribute REG_HBM_MAP_T1_CH10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH11 : string;
  attribute REG_HBM_MAP_T1_CH11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH12 : string;
  attribute REG_HBM_MAP_T1_CH12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH13 : string;
  attribute REG_HBM_MAP_T1_CH13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH14 : string;
  attribute REG_HBM_MAP_T1_CH14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH15 : string;
  attribute REG_HBM_MAP_T1_CH15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH2 : string;
  attribute REG_HBM_MAP_T1_CH2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH3 : string;
  attribute REG_HBM_MAP_T1_CH3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH4 : string;
  attribute REG_HBM_MAP_T1_CH4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH5 : string;
  attribute REG_HBM_MAP_T1_CH5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH6 : string;
  attribute REG_HBM_MAP_T1_CH6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH7 : string;
  attribute REG_HBM_MAP_T1_CH7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH8 : string;
  attribute REG_HBM_MAP_T1_CH8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH9 : string;
  attribute REG_HBM_MAP_T1_CH9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH0 : string;
  attribute REG_HBM_MAP_T2_CH0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH1 : string;
  attribute REG_HBM_MAP_T2_CH1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH10 : string;
  attribute REG_HBM_MAP_T2_CH10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH11 : string;
  attribute REG_HBM_MAP_T2_CH11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH12 : string;
  attribute REG_HBM_MAP_T2_CH12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH13 : string;
  attribute REG_HBM_MAP_T2_CH13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH14 : string;
  attribute REG_HBM_MAP_T2_CH14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH15 : string;
  attribute REG_HBM_MAP_T2_CH15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH2 : string;
  attribute REG_HBM_MAP_T2_CH2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH3 : string;
  attribute REG_HBM_MAP_T2_CH3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH4 : string;
  attribute REG_HBM_MAP_T2_CH4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH5 : string;
  attribute REG_HBM_MAP_T2_CH5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH6 : string;
  attribute REG_HBM_MAP_T2_CH6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH7 : string;
  attribute REG_HBM_MAP_T2_CH7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH8 : string;
  attribute REG_HBM_MAP_T2_CH8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH9 : string;
  attribute REG_HBM_MAP_T2_CH9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH0 : string;
  attribute REG_HBM_MAP_T3_CH0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH1 : string;
  attribute REG_HBM_MAP_T3_CH1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH10 : string;
  attribute REG_HBM_MAP_T3_CH10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH11 : string;
  attribute REG_HBM_MAP_T3_CH11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH12 : string;
  attribute REG_HBM_MAP_T3_CH12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH13 : string;
  attribute REG_HBM_MAP_T3_CH13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH14 : string;
  attribute REG_HBM_MAP_T3_CH14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH15 : string;
  attribute REG_HBM_MAP_T3_CH15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH2 : string;
  attribute REG_HBM_MAP_T3_CH2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH3 : string;
  attribute REG_HBM_MAP_T3_CH3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH4 : string;
  attribute REG_HBM_MAP_T3_CH4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH5 : string;
  attribute REG_HBM_MAP_T3_CH5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH6 : string;
  attribute REG_HBM_MAP_T3_CH6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH7 : string;
  attribute REG_HBM_MAP_T3_CH7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH8 : string;
  attribute REG_HBM_MAP_T3_CH8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH9 : string;
  attribute REG_HBM_MAP_T3_CH9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_MODE_SELECT : string;
  attribute REG_MODE_SELECT of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_OUTSTANDING_RD_TXN : string;
  attribute REG_OUTSTANDING_RD_TXN of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "7'b1000000";
  attribute REG_OUTSTANDING_WR_TXN : string;
  attribute REG_OUTSTANDING_WR_TXN of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "7'b1000000";
  attribute REG_PRIORITY : string;
  attribute REG_PRIORITY of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "2'b00";
  attribute REG_RD_AXPROT_SEL : string;
  attribute REG_RD_AXPROT_SEL of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "6'b000000";
  attribute REG_RD_RATE_CREDIT_DROP : string;
  attribute REG_RD_RATE_CREDIT_DROP of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "10'b0000000100";
  attribute REG_RD_RATE_CREDIT_LIMIT : string;
  attribute REG_RD_RATE_CREDIT_LIMIT of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "13'b0000100000000";
  attribute REG_RD_VCA_TOKEN0 : string;
  attribute REG_RD_VCA_TOKEN0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "8'b00110011";
  attribute REG_RPOISON_TO_SLVERR : string;
  attribute REG_RPOISON_TO_SLVERR of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "1'b0";
  attribute REG_RROB_RAM_SETTING : string;
  attribute REG_RROB_RAM_SETTING of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "9'b000010010";
  attribute REG_SMID_SEL : string;
  attribute REG_SMID_SEL of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "20'b00000000000000000000";
  attribute REG_SRC : string;
  attribute REG_SRC of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b000011000000";
  attribute REG_TBASE_AXI_TIMEOUT : string;
  attribute REG_TBASE_AXI_TIMEOUT of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "3'b001";
  attribute REG_TBASE_MODE_RLIMIT_RD : string;
  attribute REG_TBASE_MODE_RLIMIT_RD of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "3'b010";
  attribute REG_TBASE_MODE_RLIMIT_WR : string;
  attribute REG_TBASE_MODE_RLIMIT_WR of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "3'b010";
  attribute REG_TBASE_TRK_TIMEOUT : string;
  attribute REG_TBASE_TRK_TIMEOUT of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "3'b001";
  attribute REG_VC_MAP : string;
  attribute REG_VC_MAP of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "12'b111110101000";
  attribute REG_WBUF_LAUNCH_SIZE : string;
  attribute REG_WBUF_LAUNCH_SIZE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "6'b010000";
  attribute REG_WBUF_RAM_SETTING : string;
  attribute REG_WBUF_RAM_SETTING of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "9'b000010010";
  attribute REG_WR_AXPROT_SEL : string;
  attribute REG_WR_AXPROT_SEL of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "6'b000000";
  attribute REG_WR_RATE_CREDIT_DROP : string;
  attribute REG_WR_RATE_CREDIT_DROP of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "10'b0000000100";
  attribute REG_WR_RATE_CREDIT_LIMIT : string;
  attribute REG_WR_RATE_CREDIT_LIMIT of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "13'b0000100000000";
  attribute REG_WR_VCA_TOKEN0 : string;
  attribute REG_WR_VCA_TOKEN0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top : entity is "8'b00010000";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top is
  signal NLW_NOC_NMU128_INST_IF_NOC_NPP_IN_NOC_CREDIT_RETURN_EN_UNCONNECTED : STD_LOGIC;
  signal NLW_NOC_NMU128_INST_IF_NOC_NPP_OUT_NOC_FLIT_EN_UNCONNECTED : STD_LOGIC;
  signal NLW_NOC_NMU128_INST_IF_NOC_NPP_OUT_NOC_VALID_EN_UNCONNECTED : STD_LOGIC;
  signal NLW_NOC_NMU128_INST_IF_NOC_AXI_BUSER_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_NOC_NMU128_INST_IF_NOC_AXI_RUSER_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_NOC_NMU128_INST_IF_NOC_AXI_TDEST_UNCONNECTED : STD_LOGIC_VECTOR ( 9 downto 0 );
  attribute BOX_TYPE : string;
  attribute BOX_TYPE of NOC_NMU128_INST : label is "PRIMITIVE";
  attribute DONT_TOUCH : boolean;
  attribute DONT_TOUCH of NOC_NMU128_INST : label is std.standard.true;
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARID";
begin
NOC_NMU128_INST: unisim.vcomponents.NOC_NMU128
    generic map(
      REG_ADDR_DST0 => X"0000",
      REG_ADDR_DST1 => X"0000",
      REG_ADDR_DST10 => X"0000",
      REG_ADDR_DST11 => X"0000",
      REG_ADDR_DST12 => X"0000",
      REG_ADDR_DST13 => X"0000",
      REG_ADDR_DST14 => X"0000",
      REG_ADDR_DST15 => X"0000",
      REG_ADDR_DST2 => X"0000",
      REG_ADDR_DST3 => X"0000",
      REG_ADDR_DST4 => X"0000",
      REG_ADDR_DST5 => X"0000",
      REG_ADDR_DST6 => X"0000",
      REG_ADDR_DST7 => X"0000",
      REG_ADDR_DST8 => X"0000",
      REG_ADDR_DST9 => X"0000",
      REG_ADDR_ENABLE => X"0000",
      REG_ADDR_MADDR0 => X"00000000",
      REG_ADDR_MADDR1 => X"00000000",
      REG_ADDR_MADDR10 => X"00000000",
      REG_ADDR_MADDR11 => X"00000000",
      REG_ADDR_MADDR12 => X"00000000",
      REG_ADDR_MADDR13 => X"00000000",
      REG_ADDR_MADDR14 => X"00000000",
      REG_ADDR_MADDR15 => X"00000000",
      REG_ADDR_MADDR2 => X"00000000",
      REG_ADDR_MADDR3 => X"00000000",
      REG_ADDR_MADDR4 => X"00000000",
      REG_ADDR_MADDR5 => X"00000000",
      REG_ADDR_MADDR6 => X"00000000",
      REG_ADDR_MADDR7 => X"00000000",
      REG_ADDR_MADDR8 => X"00000000",
      REG_ADDR_MADDR9 => X"00000000",
      REG_ADDR_MASK0 => X"00000000",
      REG_ADDR_MASK1 => X"00000000",
      REG_ADDR_MASK10 => X"00000000",
      REG_ADDR_MASK11 => X"00000000",
      REG_ADDR_MASK12 => X"00000000",
      REG_ADDR_MASK13 => X"00000000",
      REG_ADDR_MASK14 => X"00000000",
      REG_ADDR_MASK15 => X"00000000",
      REG_ADDR_MASK2 => X"00000000",
      REG_ADDR_MASK3 => X"00000000",
      REG_ADDR_MASK4 => X"00000000",
      REG_ADDR_MASK5 => X"00000000",
      REG_ADDR_MASK6 => X"00000000",
      REG_ADDR_MASK7 => X"00000000",
      REG_ADDR_MASK8 => X"00000000",
      REG_ADDR_MASK9 => X"00000000",
      REG_ADDR_REMAP => X"0000",
      REG_ADDR_RPADDR0 => X"00000000",
      REG_ADDR_RPADDR1 => X"00000000",
      REG_ADDR_RPADDR10 => X"00000000",
      REG_ADDR_RPADDR11 => X"00000000",
      REG_ADDR_RPADDR12 => X"00000000",
      REG_ADDR_RPADDR13 => X"00000000",
      REG_ADDR_RPADDR14 => X"00000000",
      REG_ADDR_RPADDR15 => X"00000000",
      REG_ADDR_RPADDR2 => X"00000000",
      REG_ADDR_RPADDR3 => X"00000000",
      REG_ADDR_RPADDR4 => X"00000000",
      REG_ADDR_RPADDR5 => X"00000000",
      REG_ADDR_RPADDR6 => X"00000000",
      REG_ADDR_RPADDR7 => X"00000000",
      REG_ADDR_RPADDR8 => X"00000000",
      REG_ADDR_RPADDR9 => X"00000000",
      REG_ADR_MAP_CPM => X"FC0",
      REG_ADR_MAP_FPD_AFI_0 => X"FC0",
      REG_ADR_MAP_FPD_AFI_1 => X"FC0",
      REG_ADR_MAP_LPD_AFI_FS => X"FC0",
      REG_ADR_MAP_ME_ARRAY_0 => X"FC0",
      REG_ADR_MAP_ME_ARRAY_1 => X"FC0",
      REG_ADR_MAP_ME_ARRAY_2 => X"FC0",
      REG_ADR_MAP_ME_ARRAY_3 => X"FC0",
      REG_ADR_MAP_PCIE => X"FC0",
      REG_ADR_MAP_PMC => X"FC0",
      REG_ADR_MAP_PMC_ALIAS_0 => X"FC0",
      REG_ADR_MAP_PMC_ALIAS_1 => X"FC0",
      REG_ADR_MAP_PMC_ALIAS_2 => X"FC0",
      REG_ADR_MAP_PMC_ALIAS_3 => X"FC0",
      REG_ADR_MAP_QSPI => X"FC0",
      REG_ADR_MAP_STM_GIC => X"FC0",
      REG_ADR_MAP_XPDS => X"FC0",
      REG_AXI_NON_MOD_DISABLE => '0',
      REG_AXI_PAR_CHK => B"00",
      REG_CHOPSIZE => X"A",
      REG_DDR_ADR_MAP0 => B"110" & X"492",
      REG_DDR_ADR_MAP1 => B"010" & X"208",
      REG_DDR_ADR_MAP2 => B"001" & X"FFF",
      REG_DDR_ADR_MAP3 => B"010" & X"208",
      REG_DDR_ADR_MAP4 => B"001" & X"FFF",
      REG_DDR_ADR_MAP5 => B"001" & X"FFF",
      REG_DDR_ADR_MAP6 => B"001" & X"FFF",
      REG_DDR_DST_MAP0 => X"200",
      REG_DDR_DST_MAP1 => X"240",
      REG_DDR_DST_MAP2 => X"280",
      REG_DDR_DST_MAP3 => X"FC0",
      REG_DDR_DST_MAP4 => X"FC0",
      REG_DDR_DST_MAP5 => X"FC0",
      REG_DDR_DST_MAP6 => X"FC0",
      REG_DDR_DST_MAP7 => X"FC0",
      REG_DWIDTH => B"100",
      REG_ECC_CHK_EN => '1',
      REG_HBM_MAP_T0_CH0 => X"FC0",
      REG_HBM_MAP_T0_CH1 => X"FC0",
      REG_HBM_MAP_T0_CH10 => X"FC0",
      REG_HBM_MAP_T0_CH11 => X"FC0",
      REG_HBM_MAP_T0_CH12 => X"FC0",
      REG_HBM_MAP_T0_CH13 => X"FC0",
      REG_HBM_MAP_T0_CH14 => X"FC0",
      REG_HBM_MAP_T0_CH15 => X"FC0",
      REG_HBM_MAP_T0_CH2 => X"FC0",
      REG_HBM_MAP_T0_CH3 => X"FC0",
      REG_HBM_MAP_T0_CH4 => X"FC0",
      REG_HBM_MAP_T0_CH5 => X"FC0",
      REG_HBM_MAP_T0_CH6 => X"FC0",
      REG_HBM_MAP_T0_CH7 => X"FC0",
      REG_HBM_MAP_T0_CH8 => X"FC0",
      REG_HBM_MAP_T0_CH9 => X"FC0",
      REG_HBM_MAP_T1_CH0 => X"FC0",
      REG_HBM_MAP_T1_CH1 => X"FC0",
      REG_HBM_MAP_T1_CH10 => X"FC0",
      REG_HBM_MAP_T1_CH11 => X"FC0",
      REG_HBM_MAP_T1_CH12 => X"FC0",
      REG_HBM_MAP_T1_CH13 => X"FC0",
      REG_HBM_MAP_T1_CH14 => X"FC0",
      REG_HBM_MAP_T1_CH15 => X"FC0",
      REG_HBM_MAP_T1_CH2 => X"FC0",
      REG_HBM_MAP_T1_CH3 => X"FC0",
      REG_HBM_MAP_T1_CH4 => X"FC0",
      REG_HBM_MAP_T1_CH5 => X"FC0",
      REG_HBM_MAP_T1_CH6 => X"FC0",
      REG_HBM_MAP_T1_CH7 => X"FC0",
      REG_HBM_MAP_T1_CH8 => X"FC0",
      REG_HBM_MAP_T1_CH9 => X"FC0",
      REG_HBM_MAP_T2_CH0 => X"FC0",
      REG_HBM_MAP_T2_CH1 => X"FC0",
      REG_HBM_MAP_T2_CH10 => X"FC0",
      REG_HBM_MAP_T2_CH11 => X"FC0",
      REG_HBM_MAP_T2_CH12 => X"FC0",
      REG_HBM_MAP_T2_CH13 => X"FC0",
      REG_HBM_MAP_T2_CH14 => X"FC0",
      REG_HBM_MAP_T2_CH15 => X"FC0",
      REG_HBM_MAP_T2_CH2 => X"FC0",
      REG_HBM_MAP_T2_CH3 => X"FC0",
      REG_HBM_MAP_T2_CH4 => X"FC0",
      REG_HBM_MAP_T2_CH5 => X"FC0",
      REG_HBM_MAP_T2_CH6 => X"FC0",
      REG_HBM_MAP_T2_CH7 => X"FC0",
      REG_HBM_MAP_T2_CH8 => X"FC0",
      REG_HBM_MAP_T2_CH9 => X"FC0",
      REG_HBM_MAP_T3_CH0 => X"FC0",
      REG_HBM_MAP_T3_CH1 => X"FC0",
      REG_HBM_MAP_T3_CH10 => X"FC0",
      REG_HBM_MAP_T3_CH11 => X"FC0",
      REG_HBM_MAP_T3_CH12 => X"FC0",
      REG_HBM_MAP_T3_CH13 => X"FC0",
      REG_HBM_MAP_T3_CH14 => X"FC0",
      REG_HBM_MAP_T3_CH15 => X"FC0",
      REG_HBM_MAP_T3_CH2 => X"FC0",
      REG_HBM_MAP_T3_CH3 => X"FC0",
      REG_HBM_MAP_T3_CH4 => X"FC0",
      REG_HBM_MAP_T3_CH5 => X"FC0",
      REG_HBM_MAP_T3_CH6 => X"FC0",
      REG_HBM_MAP_T3_CH7 => X"FC0",
      REG_HBM_MAP_T3_CH8 => X"FC0",
      REG_HBM_MAP_T3_CH9 => X"FC0",
      REG_MODE_SELECT => X"0000",
      REG_OUTSTANDING_RD_TXN => B"100" & X"0",
      REG_OUTSTANDING_WR_TXN => B"100" & X"0",
      REG_PRIORITY => B"00",
      REG_RD_AXPROT_SEL => B"00" & X"0",
      REG_RD_RATE_CREDIT_DROP => B"00" & X"04",
      REG_RD_RATE_CREDIT_LIMIT => B"0" & X"100",
      REG_RD_VCA_TOKEN0 => X"33",
      REG_RPOISON_TO_SLVERR => '0',
      REG_RROB_RAM_SETTING => B"0" & X"12",
      REG_SMID_SEL => X"00000",
      REG_SRC => X"0C0",
      REG_TBASE_AXI_TIMEOUT => X"1",
      REG_TBASE_MODE_RLIMIT_RD => B"010",
      REG_TBASE_MODE_RLIMIT_WR => B"010",
      REG_TBASE_TRK_TIMEOUT => X"1",
      REG_VC_MAP => X"FA8",
      REG_WBUF_LAUNCH_SIZE => B"01" & X"0",
      REG_WBUF_RAM_SETTING => B"0" & X"12",
      REG_WR_AXPROT_SEL => B"00" & X"0",
      REG_WR_RATE_CREDIT_DROP => B"00" & X"04",
      REG_WR_RATE_CREDIT_LIMIT => B"0" & X"100",
      REG_WR_VCA_TOKEN0 => X"10"
    )
        port map (
      AXI_IN => AXI_IN,
      CLK => aclk,
      IF_NOC_AXI_ARADDR(63 downto 0) => IF_NOC_AXI_ARADDR(63 downto 0),
      IF_NOC_AXI_ARADDR_PAR(7 downto 0) => IF_NOC_AXI_ARUSER(17 downto 10),
      IF_NOC_AXI_ARBURST(1 downto 0) => IF_NOC_AXI_ARBURST(1 downto 0),
      IF_NOC_AXI_ARCACHE(3 downto 0) => IF_NOC_AXI_ARCACHE(3 downto 0),
      IF_NOC_AXI_ARID(15 downto 0) => IF_NOC_AXI_ARID(15 downto 0),
      IF_NOC_AXI_ARLEN(7 downto 0) => IF_NOC_AXI_ARLEN(7 downto 0),
      IF_NOC_AXI_ARLOCK(0) => IF_NOC_AXI_ARLOCK(0),
      IF_NOC_AXI_ARPROT(2 downto 0) => IF_NOC_AXI_ARPROT(2 downto 0),
      IF_NOC_AXI_ARQOS(3 downto 0) => IF_NOC_AXI_ARQOS(3 downto 0),
      IF_NOC_AXI_ARREADY => IF_NOC_AXI_ARREADY,
      IF_NOC_AXI_ARREGION(3 downto 0) => IF_NOC_AXI_ARREGION(3 downto 0),
      IF_NOC_AXI_ARSIZE(2 downto 0) => IF_NOC_AXI_ARSIZE(2 downto 0),
      IF_NOC_AXI_ARUSER(15 downto 10) => B"000000",
      IF_NOC_AXI_ARUSER(9 downto 0) => IF_NOC_AXI_ARUSER(9 downto 0),
      IF_NOC_AXI_ARVALID => IF_NOC_AXI_ARVALID,
      IF_NOC_AXI_AWADDR(63 downto 0) => IF_NOC_AXI_AWADDR(63 downto 0),
      IF_NOC_AXI_AWADDR_PAR(7 downto 0) => IF_NOC_AXI_AWUSER(17 downto 10),
      IF_NOC_AXI_AWBURST(1 downto 0) => IF_NOC_AXI_AWBURST(1 downto 0),
      IF_NOC_AXI_AWCACHE(3 downto 0) => IF_NOC_AXI_AWCACHE(3 downto 0),
      IF_NOC_AXI_AWID(15 downto 0) => IF_NOC_AXI_AWID(15 downto 0),
      IF_NOC_AXI_AWLEN(7 downto 0) => IF_NOC_AXI_AWLEN(7 downto 0),
      IF_NOC_AXI_AWLOCK(0) => IF_NOC_AXI_AWLOCK(0),
      IF_NOC_AXI_AWPROT(2 downto 0) => IF_NOC_AXI_AWPROT(2 downto 0),
      IF_NOC_AXI_AWQOS(3 downto 0) => IF_NOC_AXI_AWQOS(3 downto 0),
      IF_NOC_AXI_AWREADY => IF_NOC_AXI_AWREADY,
      IF_NOC_AXI_AWREGION(3 downto 0) => IF_NOC_AXI_AWREGION(3 downto 0),
      IF_NOC_AXI_AWSIZE(2 downto 0) => IF_NOC_AXI_AWSIZE(2 downto 0),
      IF_NOC_AXI_AWUSER(15 downto 10) => B"000000",
      IF_NOC_AXI_AWUSER(9 downto 0) => IF_NOC_AXI_AWUSER(9 downto 0),
      IF_NOC_AXI_AWVALID => IF_NOC_AXI_AWVALID,
      IF_NOC_AXI_BID(15 downto 0) => IF_NOC_AXI_BID(15 downto 0),
      IF_NOC_AXI_BREADY => IF_NOC_AXI_BREADY,
      IF_NOC_AXI_BRESP(1 downto 0) => IF_NOC_AXI_BRESP(1 downto 0),
      IF_NOC_AXI_BUSER(15 downto 0) => NLW_NOC_NMU128_INST_IF_NOC_AXI_BUSER_UNCONNECTED(15 downto 0),
      IF_NOC_AXI_BVALID => IF_NOC_AXI_BVALID,
      IF_NOC_AXI_RDATA(127 downto 0) => IF_NOC_AXI_RDATA(127 downto 0),
      IF_NOC_AXI_RDATA_PAR(15 downto 0) => IF_NOC_AXI_RUSER(16 downto 1),
      IF_NOC_AXI_RID(15 downto 0) => IF_NOC_AXI_RID(15 downto 0),
      IF_NOC_AXI_RLAST(0) => IF_NOC_AXI_RLAST(0),
      IF_NOC_AXI_RPOISON => IF_NOC_AXI_RUSER(0),
      IF_NOC_AXI_RREADY => IF_NOC_AXI_RREADY,
      IF_NOC_AXI_RRESP(1 downto 0) => IF_NOC_AXI_RRESP(1 downto 0),
      IF_NOC_AXI_RUSER(15 downto 0) => NLW_NOC_NMU128_INST_IF_NOC_AXI_RUSER_UNCONNECTED(15 downto 0),
      IF_NOC_AXI_RVALID => IF_NOC_AXI_RVALID,
      IF_NOC_AXI_TDEST(9 downto 0) => NLW_NOC_NMU128_INST_IF_NOC_AXI_TDEST_UNCONNECTED(9 downto 0),
      IF_NOC_AXI_WDATA(127 downto 0) => IF_NOC_AXI_WDATA(127 downto 0),
      IF_NOC_AXI_WDATA_PAR(15 downto 0) => IF_NOC_AXI_WUSER(16 downto 1),
      IF_NOC_AXI_WID(15 downto 0) => B"0000000000000000",
      IF_NOC_AXI_WLAST(0) => IF_NOC_AXI_WLAST(0),
      IF_NOC_AXI_WPOISON => IF_NOC_AXI_WUSER(0),
      IF_NOC_AXI_WREADY => IF_NOC_AXI_WREADY,
      IF_NOC_AXI_WSTRB(15 downto 0) => IF_NOC_AXI_WSTRB(15 downto 0),
      IF_NOC_AXI_WUSER(15 downto 0) => B"0000000000000000",
      IF_NOC_AXI_WVALID => IF_NOC_AXI_WVALID,
      IF_NOC_NPP_IN_NOC_CREDIT_RDY => IF_NOC_NPP_IN_NOC_CREDIT_RDY,
      IF_NOC_NPP_IN_NOC_CREDIT_RETURN(7 downto 0) => IF_NOC_NPP_IN_NOC_CREDIT_RETURN(7 downto 0),
      IF_NOC_NPP_IN_NOC_CREDIT_RETURN_EN => NLW_NOC_NMU128_INST_IF_NOC_NPP_IN_NOC_CREDIT_RETURN_EN_UNCONNECTED,
      IF_NOC_NPP_IN_NOC_FLIT(181 downto 0) => IF_NOC_NPP_IN_NOC_FLIT(181 downto 0),
      IF_NOC_NPP_IN_NOC_FLIT_EN => '1',
      IF_NOC_NPP_IN_NOC_VALID(7 downto 0) => IF_NOC_NPP_IN_NOC_VALID(7 downto 0),
      IF_NOC_NPP_IN_NOC_VALID_EN => '1',
      IF_NOC_NPP_OUT_NOC_CREDIT_RDY => IF_NOC_NPP_OUT_NOC_CREDIT_RDY,
      IF_NOC_NPP_OUT_NOC_CREDIT_RETURN(7 downto 0) => IF_NOC_NPP_OUT_NOC_CREDIT_RETURN(7 downto 0),
      IF_NOC_NPP_OUT_NOC_CREDIT_RETURN_EN => '1',
      IF_NOC_NPP_OUT_NOC_FLIT(181 downto 0) => IF_NOC_NPP_OUT_NOC_FLIT(181 downto 0),
      IF_NOC_NPP_OUT_NOC_FLIT_EN => NLW_NOC_NMU128_INST_IF_NOC_NPP_OUT_NOC_FLIT_EN_UNCONNECTED,
      IF_NOC_NPP_OUT_NOC_VALID(7 downto 0) => IF_NOC_NPP_OUT_NOC_VALID(7 downto 0),
      IF_NOC_NPP_OUT_NOC_VALID_EN => NLW_NOC_NMU128_INST_IF_NOC_NPP_OUT_NOC_VALID_EN_UNCONNECTED,
      NMU => NMU,
      NMU_RD_DEST_MODE => NMU_RD_DEST_MODE,
      NMU_RD_USR_DST(11 downto 0) => NMU_RD_USR_DST(11 downto 0),
      NMU_USR_INTERRUPT_IN(3 downto 0) => B"0000",
      NMU_WR_DEST_MODE => NMU_WR_DEST_MODE,
      NMU_WR_USR_DST(11 downto 0) => NMU_WR_USR_DST(11 downto 0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top is
  port (
    IF_NOC_AXI_WVALID : in STD_LOGIC;
    IF_NOC_AXI_WREADY : out STD_LOGIC;
    IF_NOC_AXI_WLAST : in STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_AWID : in STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_WDATA : in STD_LOGIC_VECTOR ( 127 downto 0 );
    IF_NOC_AXI_WSTRB : in STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_ARREADY : out STD_LOGIC;
    IF_NOC_AXI_AWREADY : out STD_LOGIC;
    IF_NOC_AXI_BID : out STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_BRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_BVALID : out STD_LOGIC;
    IF_NOC_AXI_RDATA : out STD_LOGIC_VECTOR ( 127 downto 0 );
    IF_NOC_AXI_RID : out STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_RLAST : out STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_RRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_RUSER : out STD_LOGIC_VECTOR ( 16 downto 0 );
    IF_NOC_AXI_RVALID : out STD_LOGIC;
    IF_NOC_NPP_IN_NOC_CREDIT_RETURN : out STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_NPP_OUT_NOC_CREDIT_RDY : out STD_LOGIC;
    IF_NOC_NPP_OUT_NOC_FLIT : out STD_LOGIC_VECTOR ( 181 downto 0 );
    IF_NOC_NPP_OUT_NOC_VALID : out STD_LOGIC_VECTOR ( 7 downto 0 );
    aclk : in STD_LOGIC;
    IF_NOC_AXI_ARADDR : in STD_LOGIC_VECTOR ( 63 downto 0 );
    IF_NOC_AXI_ARBURST : in STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_ARCACHE : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_ARID : in STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_ARLEN : in STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_AXI_ARLOCK : in STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_ARPROT : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_ARQOS : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_ARREGION : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_ARSIZE : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_ARUSER : in STD_LOGIC_VECTOR ( 17 downto 0 );
    NMU_RD_DEST_MODE : in STD_LOGIC;
    NMU_WR_DEST_MODE : in STD_LOGIC;
    IF_NOC_AXI_ARVALID : in STD_LOGIC;
    IF_NOC_AXI_AWADDR : in STD_LOGIC_VECTOR ( 63 downto 0 );
    IF_NOC_AXI_AWBURST : in STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_AWCACHE : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_AWLEN : in STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_AXI_AWLOCK : in STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_AWPROT : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_AWQOS : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_AWREGION : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_AWSIZE : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_AWUSER : in STD_LOGIC_VECTOR ( 17 downto 0 );
    IF_NOC_AXI_AWVALID : in STD_LOGIC;
    IF_NOC_AXI_BREADY : in STD_LOGIC;
    IF_NOC_AXI_RREADY : in STD_LOGIC;
    IF_NOC_AXI_WUSER : in STD_LOGIC_VECTOR ( 16 downto 0 );
    IF_NOC_NPP_IN_NOC_CREDIT_RDY : in STD_LOGIC;
    IF_NOC_NPP_IN_NOC_FLIT : in STD_LOGIC_VECTOR ( 181 downto 0 );
    IF_NOC_NPP_IN_NOC_VALID : in STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_NPP_OUT_NOC_CREDIT_RETURN : in STD_LOGIC_VECTOR ( 7 downto 0 );
    NMU : out STD_LOGIC;
    AXI_IN : in STD_LOGIC;
    NMU_WR_USR_DST : in STD_LOGIC_VECTOR ( 11 downto 0 );
    NMU_RD_USR_DST : in STD_LOGIC_VECTOR ( 11 downto 0 )
  );
  attribute REG_ADDR_DST0 : string;
  attribute REG_ADDR_DST0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST1 : string;
  attribute REG_ADDR_DST1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST10 : string;
  attribute REG_ADDR_DST10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST11 : string;
  attribute REG_ADDR_DST11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST12 : string;
  attribute REG_ADDR_DST12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST13 : string;
  attribute REG_ADDR_DST13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST14 : string;
  attribute REG_ADDR_DST14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST15 : string;
  attribute REG_ADDR_DST15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST2 : string;
  attribute REG_ADDR_DST2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST3 : string;
  attribute REG_ADDR_DST3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST4 : string;
  attribute REG_ADDR_DST4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST5 : string;
  attribute REG_ADDR_DST5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST6 : string;
  attribute REG_ADDR_DST6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST7 : string;
  attribute REG_ADDR_DST7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST8 : string;
  attribute REG_ADDR_DST8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST9 : string;
  attribute REG_ADDR_DST9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_ENABLE : string;
  attribute REG_ADDR_ENABLE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_MADDR0 : string;
  attribute REG_ADDR_MADDR0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR1 : string;
  attribute REG_ADDR_MADDR1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR10 : string;
  attribute REG_ADDR_MADDR10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR11 : string;
  attribute REG_ADDR_MADDR11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR12 : string;
  attribute REG_ADDR_MADDR12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR13 : string;
  attribute REG_ADDR_MADDR13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR14 : string;
  attribute REG_ADDR_MADDR14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR15 : string;
  attribute REG_ADDR_MADDR15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR2 : string;
  attribute REG_ADDR_MADDR2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR3 : string;
  attribute REG_ADDR_MADDR3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR4 : string;
  attribute REG_ADDR_MADDR4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR5 : string;
  attribute REG_ADDR_MADDR5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR6 : string;
  attribute REG_ADDR_MADDR6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR7 : string;
  attribute REG_ADDR_MADDR7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR8 : string;
  attribute REG_ADDR_MADDR8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR9 : string;
  attribute REG_ADDR_MADDR9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK0 : string;
  attribute REG_ADDR_MASK0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK1 : string;
  attribute REG_ADDR_MASK1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK10 : string;
  attribute REG_ADDR_MASK10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK11 : string;
  attribute REG_ADDR_MASK11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK12 : string;
  attribute REG_ADDR_MASK12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK13 : string;
  attribute REG_ADDR_MASK13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK14 : string;
  attribute REG_ADDR_MASK14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK15 : string;
  attribute REG_ADDR_MASK15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK2 : string;
  attribute REG_ADDR_MASK2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK3 : string;
  attribute REG_ADDR_MASK3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK4 : string;
  attribute REG_ADDR_MASK4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK5 : string;
  attribute REG_ADDR_MASK5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK6 : string;
  attribute REG_ADDR_MASK6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK7 : string;
  attribute REG_ADDR_MASK7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK8 : string;
  attribute REG_ADDR_MASK8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK9 : string;
  attribute REG_ADDR_MASK9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_REMAP : string;
  attribute REG_ADDR_REMAP of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_RPADDR0 : string;
  attribute REG_ADDR_RPADDR0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR1 : string;
  attribute REG_ADDR_RPADDR1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR10 : string;
  attribute REG_ADDR_RPADDR10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR11 : string;
  attribute REG_ADDR_RPADDR11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR12 : string;
  attribute REG_ADDR_RPADDR12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR13 : string;
  attribute REG_ADDR_RPADDR13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR14 : string;
  attribute REG_ADDR_RPADDR14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR15 : string;
  attribute REG_ADDR_RPADDR15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR2 : string;
  attribute REG_ADDR_RPADDR2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR3 : string;
  attribute REG_ADDR_RPADDR3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR4 : string;
  attribute REG_ADDR_RPADDR4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR5 : string;
  attribute REG_ADDR_RPADDR5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR6 : string;
  attribute REG_ADDR_RPADDR6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR7 : string;
  attribute REG_ADDR_RPADDR7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR8 : string;
  attribute REG_ADDR_RPADDR8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR9 : string;
  attribute REG_ADDR_RPADDR9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADR_MAP_CPM : string;
  attribute REG_ADR_MAP_CPM of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_FPD_AFI_0 : string;
  attribute REG_ADR_MAP_FPD_AFI_0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_FPD_AFI_1 : string;
  attribute REG_ADR_MAP_FPD_AFI_1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_LPD_AFI_FS : string;
  attribute REG_ADR_MAP_LPD_AFI_FS of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_0 : string;
  attribute REG_ADR_MAP_ME_ARRAY_0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_1 : string;
  attribute REG_ADR_MAP_ME_ARRAY_1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_2 : string;
  attribute REG_ADR_MAP_ME_ARRAY_2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_3 : string;
  attribute REG_ADR_MAP_ME_ARRAY_3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_PCIE : string;
  attribute REG_ADR_MAP_PCIE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_PMC : string;
  attribute REG_ADR_MAP_PMC of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_0 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_1 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_2 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_3 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_QSPI : string;
  attribute REG_ADR_MAP_QSPI of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_STM_GIC : string;
  attribute REG_ADR_MAP_STM_GIC of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_XPDS : string;
  attribute REG_ADR_MAP_XPDS of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_AXI_NON_MOD_DISABLE : string;
  attribute REG_AXI_NON_MOD_DISABLE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "1'b0";
  attribute REG_AXI_PAR_CHK : string;
  attribute REG_AXI_PAR_CHK of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "2'b00";
  attribute REG_CHOPSIZE : string;
  attribute REG_CHOPSIZE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "4'b1010";
  attribute REG_DDR_ADR_MAP0 : string;
  attribute REG_DDR_ADR_MAP0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "15'b110010010010010";
  attribute REG_DDR_ADR_MAP1 : string;
  attribute REG_DDR_ADR_MAP1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "15'b010001000001000";
  attribute REG_DDR_ADR_MAP2 : string;
  attribute REG_DDR_ADR_MAP2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "15'b001111111111111";
  attribute REG_DDR_ADR_MAP3 : string;
  attribute REG_DDR_ADR_MAP3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "15'b010001000001000";
  attribute REG_DDR_ADR_MAP4 : string;
  attribute REG_DDR_ADR_MAP4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "15'b001111111111111";
  attribute REG_DDR_ADR_MAP5 : string;
  attribute REG_DDR_ADR_MAP5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "15'b001111111111111";
  attribute REG_DDR_ADR_MAP6 : string;
  attribute REG_DDR_ADR_MAP6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "15'b001111111111111";
  attribute REG_DDR_DST_MAP0 : string;
  attribute REG_DDR_DST_MAP0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b001000000000";
  attribute REG_DDR_DST_MAP1 : string;
  attribute REG_DDR_DST_MAP1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b001001000000";
  attribute REG_DDR_DST_MAP2 : string;
  attribute REG_DDR_DST_MAP2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b001010000000";
  attribute REG_DDR_DST_MAP3 : string;
  attribute REG_DDR_DST_MAP3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_DDR_DST_MAP4 : string;
  attribute REG_DDR_DST_MAP4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_DDR_DST_MAP5 : string;
  attribute REG_DDR_DST_MAP5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_DDR_DST_MAP6 : string;
  attribute REG_DDR_DST_MAP6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_DDR_DST_MAP7 : string;
  attribute REG_DDR_DST_MAP7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_DWIDTH : string;
  attribute REG_DWIDTH of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "3'b100";
  attribute REG_ECC_CHK_EN : string;
  attribute REG_ECC_CHK_EN of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "1'b1";
  attribute REG_HBM_MAP_T0_CH0 : string;
  attribute REG_HBM_MAP_T0_CH0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH1 : string;
  attribute REG_HBM_MAP_T0_CH1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH10 : string;
  attribute REG_HBM_MAP_T0_CH10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH11 : string;
  attribute REG_HBM_MAP_T0_CH11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH12 : string;
  attribute REG_HBM_MAP_T0_CH12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH13 : string;
  attribute REG_HBM_MAP_T0_CH13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH14 : string;
  attribute REG_HBM_MAP_T0_CH14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH15 : string;
  attribute REG_HBM_MAP_T0_CH15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH2 : string;
  attribute REG_HBM_MAP_T0_CH2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH3 : string;
  attribute REG_HBM_MAP_T0_CH3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH4 : string;
  attribute REG_HBM_MAP_T0_CH4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH5 : string;
  attribute REG_HBM_MAP_T0_CH5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH6 : string;
  attribute REG_HBM_MAP_T0_CH6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH7 : string;
  attribute REG_HBM_MAP_T0_CH7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH8 : string;
  attribute REG_HBM_MAP_T0_CH8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH9 : string;
  attribute REG_HBM_MAP_T0_CH9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH0 : string;
  attribute REG_HBM_MAP_T1_CH0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH1 : string;
  attribute REG_HBM_MAP_T1_CH1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH10 : string;
  attribute REG_HBM_MAP_T1_CH10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH11 : string;
  attribute REG_HBM_MAP_T1_CH11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH12 : string;
  attribute REG_HBM_MAP_T1_CH12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH13 : string;
  attribute REG_HBM_MAP_T1_CH13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH14 : string;
  attribute REG_HBM_MAP_T1_CH14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH15 : string;
  attribute REG_HBM_MAP_T1_CH15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH2 : string;
  attribute REG_HBM_MAP_T1_CH2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH3 : string;
  attribute REG_HBM_MAP_T1_CH3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH4 : string;
  attribute REG_HBM_MAP_T1_CH4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH5 : string;
  attribute REG_HBM_MAP_T1_CH5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH6 : string;
  attribute REG_HBM_MAP_T1_CH6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH7 : string;
  attribute REG_HBM_MAP_T1_CH7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH8 : string;
  attribute REG_HBM_MAP_T1_CH8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH9 : string;
  attribute REG_HBM_MAP_T1_CH9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH0 : string;
  attribute REG_HBM_MAP_T2_CH0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH1 : string;
  attribute REG_HBM_MAP_T2_CH1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH10 : string;
  attribute REG_HBM_MAP_T2_CH10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH11 : string;
  attribute REG_HBM_MAP_T2_CH11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH12 : string;
  attribute REG_HBM_MAP_T2_CH12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH13 : string;
  attribute REG_HBM_MAP_T2_CH13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH14 : string;
  attribute REG_HBM_MAP_T2_CH14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH15 : string;
  attribute REG_HBM_MAP_T2_CH15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH2 : string;
  attribute REG_HBM_MAP_T2_CH2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH3 : string;
  attribute REG_HBM_MAP_T2_CH3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH4 : string;
  attribute REG_HBM_MAP_T2_CH4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH5 : string;
  attribute REG_HBM_MAP_T2_CH5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH6 : string;
  attribute REG_HBM_MAP_T2_CH6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH7 : string;
  attribute REG_HBM_MAP_T2_CH7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH8 : string;
  attribute REG_HBM_MAP_T2_CH8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH9 : string;
  attribute REG_HBM_MAP_T2_CH9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH0 : string;
  attribute REG_HBM_MAP_T3_CH0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH1 : string;
  attribute REG_HBM_MAP_T3_CH1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH10 : string;
  attribute REG_HBM_MAP_T3_CH10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH11 : string;
  attribute REG_HBM_MAP_T3_CH11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH12 : string;
  attribute REG_HBM_MAP_T3_CH12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH13 : string;
  attribute REG_HBM_MAP_T3_CH13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH14 : string;
  attribute REG_HBM_MAP_T3_CH14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH15 : string;
  attribute REG_HBM_MAP_T3_CH15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH2 : string;
  attribute REG_HBM_MAP_T3_CH2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH3 : string;
  attribute REG_HBM_MAP_T3_CH3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH4 : string;
  attribute REG_HBM_MAP_T3_CH4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH5 : string;
  attribute REG_HBM_MAP_T3_CH5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH6 : string;
  attribute REG_HBM_MAP_T3_CH6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH7 : string;
  attribute REG_HBM_MAP_T3_CH7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH8 : string;
  attribute REG_HBM_MAP_T3_CH8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH9 : string;
  attribute REG_HBM_MAP_T3_CH9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111111000000";
  attribute REG_MODE_SELECT : string;
  attribute REG_MODE_SELECT of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "16'b0000000000000000";
  attribute REG_OUTSTANDING_RD_TXN : string;
  attribute REG_OUTSTANDING_RD_TXN of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "7'b1000000";
  attribute REG_OUTSTANDING_WR_TXN : string;
  attribute REG_OUTSTANDING_WR_TXN of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "7'b1000000";
  attribute REG_PRIORITY : string;
  attribute REG_PRIORITY of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "2'b00";
  attribute REG_RD_AXPROT_SEL : string;
  attribute REG_RD_AXPROT_SEL of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "6'b000000";
  attribute REG_RD_RATE_CREDIT_DROP : string;
  attribute REG_RD_RATE_CREDIT_DROP of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "10'b0000000100";
  attribute REG_RD_RATE_CREDIT_LIMIT : string;
  attribute REG_RD_RATE_CREDIT_LIMIT of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "13'b0000100000000";
  attribute REG_RD_VCA_TOKEN0 : string;
  attribute REG_RD_VCA_TOKEN0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "8'b00110011";
  attribute REG_RPOISON_TO_SLVERR : string;
  attribute REG_RPOISON_TO_SLVERR of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "1'b0";
  attribute REG_RROB_RAM_SETTING : string;
  attribute REG_RROB_RAM_SETTING of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "9'b000010010";
  attribute REG_SMID_SEL : string;
  attribute REG_SMID_SEL of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "20'b00000000000000000000";
  attribute REG_SRC : string;
  attribute REG_SRC of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b000001000000";
  attribute REG_TBASE_AXI_TIMEOUT : string;
  attribute REG_TBASE_AXI_TIMEOUT of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "3'b001";
  attribute REG_TBASE_MODE_RLIMIT_RD : string;
  attribute REG_TBASE_MODE_RLIMIT_RD of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "3'b010";
  attribute REG_TBASE_MODE_RLIMIT_WR : string;
  attribute REG_TBASE_MODE_RLIMIT_WR of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "3'b010";
  attribute REG_TBASE_TRK_TIMEOUT : string;
  attribute REG_TBASE_TRK_TIMEOUT of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "3'b001";
  attribute REG_VC_MAP : string;
  attribute REG_VC_MAP of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "12'b111110101000";
  attribute REG_WBUF_LAUNCH_SIZE : string;
  attribute REG_WBUF_LAUNCH_SIZE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "6'b010000";
  attribute REG_WBUF_RAM_SETTING : string;
  attribute REG_WBUF_RAM_SETTING of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "9'b000010010";
  attribute REG_WR_AXPROT_SEL : string;
  attribute REG_WR_AXPROT_SEL of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "6'b000000";
  attribute REG_WR_RATE_CREDIT_DROP : string;
  attribute REG_WR_RATE_CREDIT_DROP of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "10'b0000000100";
  attribute REG_WR_RATE_CREDIT_LIMIT : string;
  attribute REG_WR_RATE_CREDIT_LIMIT of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "13'b0000100000000";
  attribute REG_WR_VCA_TOKEN0 : string;
  attribute REG_WR_VCA_TOKEN0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top : entity is "8'b00010000";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top is
  signal NLW_NOC_NMU128_INST_IF_NOC_NPP_IN_NOC_CREDIT_RETURN_EN_UNCONNECTED : STD_LOGIC;
  signal NLW_NOC_NMU128_INST_IF_NOC_NPP_OUT_NOC_FLIT_EN_UNCONNECTED : STD_LOGIC;
  signal NLW_NOC_NMU128_INST_IF_NOC_NPP_OUT_NOC_VALID_EN_UNCONNECTED : STD_LOGIC;
  signal NLW_NOC_NMU128_INST_IF_NOC_AXI_BUSER_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_NOC_NMU128_INST_IF_NOC_AXI_RUSER_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_NOC_NMU128_INST_IF_NOC_AXI_TDEST_UNCONNECTED : STD_LOGIC_VECTOR ( 9 downto 0 );
  attribute BOX_TYPE : string;
  attribute BOX_TYPE of NOC_NMU128_INST : label is "PRIMITIVE";
  attribute DONT_TOUCH : boolean;
  attribute DONT_TOUCH of NOC_NMU128_INST : label is std.standard.true;
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARID";
begin
NOC_NMU128_INST: unisim.vcomponents.NOC_NMU128
    generic map(
      REG_ADDR_DST0 => X"0000",
      REG_ADDR_DST1 => X"0000",
      REG_ADDR_DST10 => X"0000",
      REG_ADDR_DST11 => X"0000",
      REG_ADDR_DST12 => X"0000",
      REG_ADDR_DST13 => X"0000",
      REG_ADDR_DST14 => X"0000",
      REG_ADDR_DST15 => X"0000",
      REG_ADDR_DST2 => X"0000",
      REG_ADDR_DST3 => X"0000",
      REG_ADDR_DST4 => X"0000",
      REG_ADDR_DST5 => X"0000",
      REG_ADDR_DST6 => X"0000",
      REG_ADDR_DST7 => X"0000",
      REG_ADDR_DST8 => X"0000",
      REG_ADDR_DST9 => X"0000",
      REG_ADDR_ENABLE => X"0000",
      REG_ADDR_MADDR0 => X"00000000",
      REG_ADDR_MADDR1 => X"00000000",
      REG_ADDR_MADDR10 => X"00000000",
      REG_ADDR_MADDR11 => X"00000000",
      REG_ADDR_MADDR12 => X"00000000",
      REG_ADDR_MADDR13 => X"00000000",
      REG_ADDR_MADDR14 => X"00000000",
      REG_ADDR_MADDR15 => X"00000000",
      REG_ADDR_MADDR2 => X"00000000",
      REG_ADDR_MADDR3 => X"00000000",
      REG_ADDR_MADDR4 => X"00000000",
      REG_ADDR_MADDR5 => X"00000000",
      REG_ADDR_MADDR6 => X"00000000",
      REG_ADDR_MADDR7 => X"00000000",
      REG_ADDR_MADDR8 => X"00000000",
      REG_ADDR_MADDR9 => X"00000000",
      REG_ADDR_MASK0 => X"00000000",
      REG_ADDR_MASK1 => X"00000000",
      REG_ADDR_MASK10 => X"00000000",
      REG_ADDR_MASK11 => X"00000000",
      REG_ADDR_MASK12 => X"00000000",
      REG_ADDR_MASK13 => X"00000000",
      REG_ADDR_MASK14 => X"00000000",
      REG_ADDR_MASK15 => X"00000000",
      REG_ADDR_MASK2 => X"00000000",
      REG_ADDR_MASK3 => X"00000000",
      REG_ADDR_MASK4 => X"00000000",
      REG_ADDR_MASK5 => X"00000000",
      REG_ADDR_MASK6 => X"00000000",
      REG_ADDR_MASK7 => X"00000000",
      REG_ADDR_MASK8 => X"00000000",
      REG_ADDR_MASK9 => X"00000000",
      REG_ADDR_REMAP => X"0000",
      REG_ADDR_RPADDR0 => X"00000000",
      REG_ADDR_RPADDR1 => X"00000000",
      REG_ADDR_RPADDR10 => X"00000000",
      REG_ADDR_RPADDR11 => X"00000000",
      REG_ADDR_RPADDR12 => X"00000000",
      REG_ADDR_RPADDR13 => X"00000000",
      REG_ADDR_RPADDR14 => X"00000000",
      REG_ADDR_RPADDR15 => X"00000000",
      REG_ADDR_RPADDR2 => X"00000000",
      REG_ADDR_RPADDR3 => X"00000000",
      REG_ADDR_RPADDR4 => X"00000000",
      REG_ADDR_RPADDR5 => X"00000000",
      REG_ADDR_RPADDR6 => X"00000000",
      REG_ADDR_RPADDR7 => X"00000000",
      REG_ADDR_RPADDR8 => X"00000000",
      REG_ADDR_RPADDR9 => X"00000000",
      REG_ADR_MAP_CPM => X"FC0",
      REG_ADR_MAP_FPD_AFI_0 => X"FC0",
      REG_ADR_MAP_FPD_AFI_1 => X"FC0",
      REG_ADR_MAP_LPD_AFI_FS => X"FC0",
      REG_ADR_MAP_ME_ARRAY_0 => X"FC0",
      REG_ADR_MAP_ME_ARRAY_1 => X"FC0",
      REG_ADR_MAP_ME_ARRAY_2 => X"FC0",
      REG_ADR_MAP_ME_ARRAY_3 => X"FC0",
      REG_ADR_MAP_PCIE => X"FC0",
      REG_ADR_MAP_PMC => X"FC0",
      REG_ADR_MAP_PMC_ALIAS_0 => X"FC0",
      REG_ADR_MAP_PMC_ALIAS_1 => X"FC0",
      REG_ADR_MAP_PMC_ALIAS_2 => X"FC0",
      REG_ADR_MAP_PMC_ALIAS_3 => X"FC0",
      REG_ADR_MAP_QSPI => X"FC0",
      REG_ADR_MAP_STM_GIC => X"FC0",
      REG_ADR_MAP_XPDS => X"FC0",
      REG_AXI_NON_MOD_DISABLE => '0',
      REG_AXI_PAR_CHK => B"00",
      REG_CHOPSIZE => X"A",
      REG_DDR_ADR_MAP0 => B"110" & X"492",
      REG_DDR_ADR_MAP1 => B"010" & X"208",
      REG_DDR_ADR_MAP2 => B"001" & X"FFF",
      REG_DDR_ADR_MAP3 => B"010" & X"208",
      REG_DDR_ADR_MAP4 => B"001" & X"FFF",
      REG_DDR_ADR_MAP5 => B"001" & X"FFF",
      REG_DDR_ADR_MAP6 => B"001" & X"FFF",
      REG_DDR_DST_MAP0 => X"200",
      REG_DDR_DST_MAP1 => X"240",
      REG_DDR_DST_MAP2 => X"280",
      REG_DDR_DST_MAP3 => X"FC0",
      REG_DDR_DST_MAP4 => X"FC0",
      REG_DDR_DST_MAP5 => X"FC0",
      REG_DDR_DST_MAP6 => X"FC0",
      REG_DDR_DST_MAP7 => X"FC0",
      REG_DWIDTH => B"100",
      REG_ECC_CHK_EN => '1',
      REG_HBM_MAP_T0_CH0 => X"FC0",
      REG_HBM_MAP_T0_CH1 => X"FC0",
      REG_HBM_MAP_T0_CH10 => X"FC0",
      REG_HBM_MAP_T0_CH11 => X"FC0",
      REG_HBM_MAP_T0_CH12 => X"FC0",
      REG_HBM_MAP_T0_CH13 => X"FC0",
      REG_HBM_MAP_T0_CH14 => X"FC0",
      REG_HBM_MAP_T0_CH15 => X"FC0",
      REG_HBM_MAP_T0_CH2 => X"FC0",
      REG_HBM_MAP_T0_CH3 => X"FC0",
      REG_HBM_MAP_T0_CH4 => X"FC0",
      REG_HBM_MAP_T0_CH5 => X"FC0",
      REG_HBM_MAP_T0_CH6 => X"FC0",
      REG_HBM_MAP_T0_CH7 => X"FC0",
      REG_HBM_MAP_T0_CH8 => X"FC0",
      REG_HBM_MAP_T0_CH9 => X"FC0",
      REG_HBM_MAP_T1_CH0 => X"FC0",
      REG_HBM_MAP_T1_CH1 => X"FC0",
      REG_HBM_MAP_T1_CH10 => X"FC0",
      REG_HBM_MAP_T1_CH11 => X"FC0",
      REG_HBM_MAP_T1_CH12 => X"FC0",
      REG_HBM_MAP_T1_CH13 => X"FC0",
      REG_HBM_MAP_T1_CH14 => X"FC0",
      REG_HBM_MAP_T1_CH15 => X"FC0",
      REG_HBM_MAP_T1_CH2 => X"FC0",
      REG_HBM_MAP_T1_CH3 => X"FC0",
      REG_HBM_MAP_T1_CH4 => X"FC0",
      REG_HBM_MAP_T1_CH5 => X"FC0",
      REG_HBM_MAP_T1_CH6 => X"FC0",
      REG_HBM_MAP_T1_CH7 => X"FC0",
      REG_HBM_MAP_T1_CH8 => X"FC0",
      REG_HBM_MAP_T1_CH9 => X"FC0",
      REG_HBM_MAP_T2_CH0 => X"FC0",
      REG_HBM_MAP_T2_CH1 => X"FC0",
      REG_HBM_MAP_T2_CH10 => X"FC0",
      REG_HBM_MAP_T2_CH11 => X"FC0",
      REG_HBM_MAP_T2_CH12 => X"FC0",
      REG_HBM_MAP_T2_CH13 => X"FC0",
      REG_HBM_MAP_T2_CH14 => X"FC0",
      REG_HBM_MAP_T2_CH15 => X"FC0",
      REG_HBM_MAP_T2_CH2 => X"FC0",
      REG_HBM_MAP_T2_CH3 => X"FC0",
      REG_HBM_MAP_T2_CH4 => X"FC0",
      REG_HBM_MAP_T2_CH5 => X"FC0",
      REG_HBM_MAP_T2_CH6 => X"FC0",
      REG_HBM_MAP_T2_CH7 => X"FC0",
      REG_HBM_MAP_T2_CH8 => X"FC0",
      REG_HBM_MAP_T2_CH9 => X"FC0",
      REG_HBM_MAP_T3_CH0 => X"FC0",
      REG_HBM_MAP_T3_CH1 => X"FC0",
      REG_HBM_MAP_T3_CH10 => X"FC0",
      REG_HBM_MAP_T3_CH11 => X"FC0",
      REG_HBM_MAP_T3_CH12 => X"FC0",
      REG_HBM_MAP_T3_CH13 => X"FC0",
      REG_HBM_MAP_T3_CH14 => X"FC0",
      REG_HBM_MAP_T3_CH15 => X"FC0",
      REG_HBM_MAP_T3_CH2 => X"FC0",
      REG_HBM_MAP_T3_CH3 => X"FC0",
      REG_HBM_MAP_T3_CH4 => X"FC0",
      REG_HBM_MAP_T3_CH5 => X"FC0",
      REG_HBM_MAP_T3_CH6 => X"FC0",
      REG_HBM_MAP_T3_CH7 => X"FC0",
      REG_HBM_MAP_T3_CH8 => X"FC0",
      REG_HBM_MAP_T3_CH9 => X"FC0",
      REG_MODE_SELECT => X"0000",
      REG_OUTSTANDING_RD_TXN => B"100" & X"0",
      REG_OUTSTANDING_WR_TXN => B"100" & X"0",
      REG_PRIORITY => B"00",
      REG_RD_AXPROT_SEL => B"00" & X"0",
      REG_RD_RATE_CREDIT_DROP => B"00" & X"04",
      REG_RD_RATE_CREDIT_LIMIT => B"0" & X"100",
      REG_RD_VCA_TOKEN0 => X"33",
      REG_RPOISON_TO_SLVERR => '0',
      REG_RROB_RAM_SETTING => B"0" & X"12",
      REG_SMID_SEL => X"00000",
      REG_SRC => X"040",
      REG_TBASE_AXI_TIMEOUT => X"1",
      REG_TBASE_MODE_RLIMIT_RD => B"010",
      REG_TBASE_MODE_RLIMIT_WR => B"010",
      REG_TBASE_TRK_TIMEOUT => X"1",
      REG_VC_MAP => X"FA8",
      REG_WBUF_LAUNCH_SIZE => B"01" & X"0",
      REG_WBUF_RAM_SETTING => B"0" & X"12",
      REG_WR_AXPROT_SEL => B"00" & X"0",
      REG_WR_RATE_CREDIT_DROP => B"00" & X"04",
      REG_WR_RATE_CREDIT_LIMIT => B"0" & X"100",
      REG_WR_VCA_TOKEN0 => X"10"
    )
        port map (
      AXI_IN => AXI_IN,
      CLK => aclk,
      IF_NOC_AXI_ARADDR(63 downto 0) => IF_NOC_AXI_ARADDR(63 downto 0),
      IF_NOC_AXI_ARADDR_PAR(7 downto 0) => IF_NOC_AXI_ARUSER(17 downto 10),
      IF_NOC_AXI_ARBURST(1 downto 0) => IF_NOC_AXI_ARBURST(1 downto 0),
      IF_NOC_AXI_ARCACHE(3 downto 0) => IF_NOC_AXI_ARCACHE(3 downto 0),
      IF_NOC_AXI_ARID(15 downto 0) => IF_NOC_AXI_ARID(15 downto 0),
      IF_NOC_AXI_ARLEN(7 downto 0) => IF_NOC_AXI_ARLEN(7 downto 0),
      IF_NOC_AXI_ARLOCK(0) => IF_NOC_AXI_ARLOCK(0),
      IF_NOC_AXI_ARPROT(2 downto 0) => IF_NOC_AXI_ARPROT(2 downto 0),
      IF_NOC_AXI_ARQOS(3 downto 0) => IF_NOC_AXI_ARQOS(3 downto 0),
      IF_NOC_AXI_ARREADY => IF_NOC_AXI_ARREADY,
      IF_NOC_AXI_ARREGION(3 downto 0) => IF_NOC_AXI_ARREGION(3 downto 0),
      IF_NOC_AXI_ARSIZE(2 downto 0) => IF_NOC_AXI_ARSIZE(2 downto 0),
      IF_NOC_AXI_ARUSER(15 downto 10) => B"000000",
      IF_NOC_AXI_ARUSER(9 downto 0) => IF_NOC_AXI_ARUSER(9 downto 0),
      IF_NOC_AXI_ARVALID => IF_NOC_AXI_ARVALID,
      IF_NOC_AXI_AWADDR(63 downto 0) => IF_NOC_AXI_AWADDR(63 downto 0),
      IF_NOC_AXI_AWADDR_PAR(7 downto 0) => IF_NOC_AXI_AWUSER(17 downto 10),
      IF_NOC_AXI_AWBURST(1 downto 0) => IF_NOC_AXI_AWBURST(1 downto 0),
      IF_NOC_AXI_AWCACHE(3 downto 0) => IF_NOC_AXI_AWCACHE(3 downto 0),
      IF_NOC_AXI_AWID(15 downto 0) => IF_NOC_AXI_AWID(15 downto 0),
      IF_NOC_AXI_AWLEN(7 downto 0) => IF_NOC_AXI_AWLEN(7 downto 0),
      IF_NOC_AXI_AWLOCK(0) => IF_NOC_AXI_AWLOCK(0),
      IF_NOC_AXI_AWPROT(2 downto 0) => IF_NOC_AXI_AWPROT(2 downto 0),
      IF_NOC_AXI_AWQOS(3 downto 0) => IF_NOC_AXI_AWQOS(3 downto 0),
      IF_NOC_AXI_AWREADY => IF_NOC_AXI_AWREADY,
      IF_NOC_AXI_AWREGION(3 downto 0) => IF_NOC_AXI_AWREGION(3 downto 0),
      IF_NOC_AXI_AWSIZE(2 downto 0) => IF_NOC_AXI_AWSIZE(2 downto 0),
      IF_NOC_AXI_AWUSER(15 downto 10) => B"000000",
      IF_NOC_AXI_AWUSER(9 downto 0) => IF_NOC_AXI_AWUSER(9 downto 0),
      IF_NOC_AXI_AWVALID => IF_NOC_AXI_AWVALID,
      IF_NOC_AXI_BID(15 downto 0) => IF_NOC_AXI_BID(15 downto 0),
      IF_NOC_AXI_BREADY => IF_NOC_AXI_BREADY,
      IF_NOC_AXI_BRESP(1 downto 0) => IF_NOC_AXI_BRESP(1 downto 0),
      IF_NOC_AXI_BUSER(15 downto 0) => NLW_NOC_NMU128_INST_IF_NOC_AXI_BUSER_UNCONNECTED(15 downto 0),
      IF_NOC_AXI_BVALID => IF_NOC_AXI_BVALID,
      IF_NOC_AXI_RDATA(127 downto 0) => IF_NOC_AXI_RDATA(127 downto 0),
      IF_NOC_AXI_RDATA_PAR(15 downto 0) => IF_NOC_AXI_RUSER(16 downto 1),
      IF_NOC_AXI_RID(15 downto 0) => IF_NOC_AXI_RID(15 downto 0),
      IF_NOC_AXI_RLAST(0) => IF_NOC_AXI_RLAST(0),
      IF_NOC_AXI_RPOISON => IF_NOC_AXI_RUSER(0),
      IF_NOC_AXI_RREADY => IF_NOC_AXI_RREADY,
      IF_NOC_AXI_RRESP(1 downto 0) => IF_NOC_AXI_RRESP(1 downto 0),
      IF_NOC_AXI_RUSER(15 downto 0) => NLW_NOC_NMU128_INST_IF_NOC_AXI_RUSER_UNCONNECTED(15 downto 0),
      IF_NOC_AXI_RVALID => IF_NOC_AXI_RVALID,
      IF_NOC_AXI_TDEST(9 downto 0) => NLW_NOC_NMU128_INST_IF_NOC_AXI_TDEST_UNCONNECTED(9 downto 0),
      IF_NOC_AXI_WDATA(127 downto 0) => IF_NOC_AXI_WDATA(127 downto 0),
      IF_NOC_AXI_WDATA_PAR(15 downto 0) => IF_NOC_AXI_WUSER(16 downto 1),
      IF_NOC_AXI_WID(15 downto 0) => B"0000000000000000",
      IF_NOC_AXI_WLAST(0) => IF_NOC_AXI_WLAST(0),
      IF_NOC_AXI_WPOISON => IF_NOC_AXI_WUSER(0),
      IF_NOC_AXI_WREADY => IF_NOC_AXI_WREADY,
      IF_NOC_AXI_WSTRB(15 downto 0) => IF_NOC_AXI_WSTRB(15 downto 0),
      IF_NOC_AXI_WUSER(15 downto 0) => B"0000000000000000",
      IF_NOC_AXI_WVALID => IF_NOC_AXI_WVALID,
      IF_NOC_NPP_IN_NOC_CREDIT_RDY => IF_NOC_NPP_IN_NOC_CREDIT_RDY,
      IF_NOC_NPP_IN_NOC_CREDIT_RETURN(7 downto 0) => IF_NOC_NPP_IN_NOC_CREDIT_RETURN(7 downto 0),
      IF_NOC_NPP_IN_NOC_CREDIT_RETURN_EN => NLW_NOC_NMU128_INST_IF_NOC_NPP_IN_NOC_CREDIT_RETURN_EN_UNCONNECTED,
      IF_NOC_NPP_IN_NOC_FLIT(181 downto 0) => IF_NOC_NPP_IN_NOC_FLIT(181 downto 0),
      IF_NOC_NPP_IN_NOC_FLIT_EN => '1',
      IF_NOC_NPP_IN_NOC_VALID(7 downto 0) => IF_NOC_NPP_IN_NOC_VALID(7 downto 0),
      IF_NOC_NPP_IN_NOC_VALID_EN => '1',
      IF_NOC_NPP_OUT_NOC_CREDIT_RDY => IF_NOC_NPP_OUT_NOC_CREDIT_RDY,
      IF_NOC_NPP_OUT_NOC_CREDIT_RETURN(7 downto 0) => IF_NOC_NPP_OUT_NOC_CREDIT_RETURN(7 downto 0),
      IF_NOC_NPP_OUT_NOC_CREDIT_RETURN_EN => '1',
      IF_NOC_NPP_OUT_NOC_FLIT(181 downto 0) => IF_NOC_NPP_OUT_NOC_FLIT(181 downto 0),
      IF_NOC_NPP_OUT_NOC_FLIT_EN => NLW_NOC_NMU128_INST_IF_NOC_NPP_OUT_NOC_FLIT_EN_UNCONNECTED,
      IF_NOC_NPP_OUT_NOC_VALID(7 downto 0) => IF_NOC_NPP_OUT_NOC_VALID(7 downto 0),
      IF_NOC_NPP_OUT_NOC_VALID_EN => NLW_NOC_NMU128_INST_IF_NOC_NPP_OUT_NOC_VALID_EN_UNCONNECTED,
      NMU => NMU,
      NMU_RD_DEST_MODE => NMU_RD_DEST_MODE,
      NMU_RD_USR_DST(11 downto 0) => NMU_RD_USR_DST(11 downto 0),
      NMU_USR_INTERRUPT_IN(3 downto 0) => B"0000",
      NMU_WR_DEST_MODE => NMU_WR_DEST_MODE,
      NMU_WR_USR_DST(11 downto 0) => NMU_WR_USR_DST(11 downto 0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top is
  port (
    IF_NOC_AXI_WVALID : in STD_LOGIC;
    IF_NOC_AXI_WREADY : out STD_LOGIC;
    IF_NOC_AXI_WLAST : in STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_AWID : in STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_WDATA : in STD_LOGIC_VECTOR ( 127 downto 0 );
    IF_NOC_AXI_WSTRB : in STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_ARREADY : out STD_LOGIC;
    IF_NOC_AXI_AWREADY : out STD_LOGIC;
    IF_NOC_AXI_BID : out STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_BRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_BUSER : out STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_BVALID : out STD_LOGIC;
    IF_NOC_AXI_RDATA : out STD_LOGIC_VECTOR ( 127 downto 0 );
    IF_NOC_AXI_RID : out STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_RLAST : out STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_RRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_RUSER : out STD_LOGIC_VECTOR ( 16 downto 0 );
    IF_NOC_AXI_RVALID : out STD_LOGIC;
    IF_NOC_NPP_IN_NOC_CREDIT_RETURN : out STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_NPP_OUT_NOC_CREDIT_RDY : out STD_LOGIC;
    IF_NOC_NPP_OUT_NOC_FLIT : out STD_LOGIC_VECTOR ( 181 downto 0 );
    IF_NOC_NPP_OUT_NOC_VALID : out STD_LOGIC_VECTOR ( 7 downto 0 );
    aclk : in STD_LOGIC;
    IF_NOC_AXI_ARADDR : in STD_LOGIC_VECTOR ( 63 downto 0 );
    IF_NOC_AXI_ARBURST : in STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_ARCACHE : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_ARID : in STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_ARLEN : in STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_AXI_ARLOCK : in STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_ARPROT : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_ARQOS : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_ARREGION : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_ARSIZE : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_ARUSER : in STD_LOGIC_VECTOR ( 17 downto 0 );
    NMU_RD_DEST_MODE : in STD_LOGIC;
    NMU_WR_DEST_MODE : in STD_LOGIC;
    IF_NOC_AXI_ARVALID : in STD_LOGIC;
    IF_NOC_AXI_AWADDR : in STD_LOGIC_VECTOR ( 63 downto 0 );
    IF_NOC_AXI_AWBURST : in STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_AWCACHE : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_AWLEN : in STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_AXI_AWLOCK : in STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_AWPROT : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_AWQOS : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_AWREGION : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_AWSIZE : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_AWUSER : in STD_LOGIC_VECTOR ( 17 downto 0 );
    IF_NOC_AXI_AWVALID : in STD_LOGIC;
    IF_NOC_AXI_BREADY : in STD_LOGIC;
    IF_NOC_AXI_RREADY : in STD_LOGIC;
    IF_NOC_AXI_WUSER : in STD_LOGIC_VECTOR ( 16 downto 0 );
    IF_NOC_NPP_IN_NOC_CREDIT_RDY : in STD_LOGIC;
    IF_NOC_NPP_IN_NOC_FLIT : in STD_LOGIC_VECTOR ( 181 downto 0 );
    IF_NOC_NPP_IN_NOC_VALID : in STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_NPP_OUT_NOC_CREDIT_RETURN : in STD_LOGIC_VECTOR ( 7 downto 0 );
    NMU : out STD_LOGIC;
    AXI_IN : in STD_LOGIC;
    NMU_WR_USR_DST : in STD_LOGIC_VECTOR ( 11 downto 0 );
    NMU_RD_USR_DST : in STD_LOGIC_VECTOR ( 11 downto 0 )
  );
  attribute REG_ADDR_DST0 : string;
  attribute REG_ADDR_DST0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST1 : string;
  attribute REG_ADDR_DST1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST10 : string;
  attribute REG_ADDR_DST10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST11 : string;
  attribute REG_ADDR_DST11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST12 : string;
  attribute REG_ADDR_DST12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST13 : string;
  attribute REG_ADDR_DST13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST14 : string;
  attribute REG_ADDR_DST14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST15 : string;
  attribute REG_ADDR_DST15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST2 : string;
  attribute REG_ADDR_DST2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST3 : string;
  attribute REG_ADDR_DST3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST4 : string;
  attribute REG_ADDR_DST4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST5 : string;
  attribute REG_ADDR_DST5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST6 : string;
  attribute REG_ADDR_DST6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST7 : string;
  attribute REG_ADDR_DST7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST8 : string;
  attribute REG_ADDR_DST8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_DST9 : string;
  attribute REG_ADDR_DST9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_ENABLE : string;
  attribute REG_ADDR_ENABLE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_MADDR0 : string;
  attribute REG_ADDR_MADDR0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR1 : string;
  attribute REG_ADDR_MADDR1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR10 : string;
  attribute REG_ADDR_MADDR10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR11 : string;
  attribute REG_ADDR_MADDR11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR12 : string;
  attribute REG_ADDR_MADDR12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR13 : string;
  attribute REG_ADDR_MADDR13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR14 : string;
  attribute REG_ADDR_MADDR14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR15 : string;
  attribute REG_ADDR_MADDR15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR2 : string;
  attribute REG_ADDR_MADDR2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR3 : string;
  attribute REG_ADDR_MADDR3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR4 : string;
  attribute REG_ADDR_MADDR4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR5 : string;
  attribute REG_ADDR_MADDR5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR6 : string;
  attribute REG_ADDR_MADDR6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR7 : string;
  attribute REG_ADDR_MADDR7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR8 : string;
  attribute REG_ADDR_MADDR8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR9 : string;
  attribute REG_ADDR_MADDR9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK0 : string;
  attribute REG_ADDR_MASK0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK1 : string;
  attribute REG_ADDR_MASK1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK10 : string;
  attribute REG_ADDR_MASK10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK11 : string;
  attribute REG_ADDR_MASK11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK12 : string;
  attribute REG_ADDR_MASK12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK13 : string;
  attribute REG_ADDR_MASK13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK14 : string;
  attribute REG_ADDR_MASK14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK15 : string;
  attribute REG_ADDR_MASK15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK2 : string;
  attribute REG_ADDR_MASK2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK3 : string;
  attribute REG_ADDR_MASK3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK4 : string;
  attribute REG_ADDR_MASK4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK5 : string;
  attribute REG_ADDR_MASK5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK6 : string;
  attribute REG_ADDR_MASK6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK7 : string;
  attribute REG_ADDR_MASK7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK8 : string;
  attribute REG_ADDR_MASK8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK9 : string;
  attribute REG_ADDR_MASK9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_REMAP : string;
  attribute REG_ADDR_REMAP of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_ADDR_RPADDR0 : string;
  attribute REG_ADDR_RPADDR0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR1 : string;
  attribute REG_ADDR_RPADDR1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR10 : string;
  attribute REG_ADDR_RPADDR10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR11 : string;
  attribute REG_ADDR_RPADDR11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR12 : string;
  attribute REG_ADDR_RPADDR12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR13 : string;
  attribute REG_ADDR_RPADDR13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR14 : string;
  attribute REG_ADDR_RPADDR14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR15 : string;
  attribute REG_ADDR_RPADDR15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR2 : string;
  attribute REG_ADDR_RPADDR2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR3 : string;
  attribute REG_ADDR_RPADDR3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR4 : string;
  attribute REG_ADDR_RPADDR4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR5 : string;
  attribute REG_ADDR_RPADDR5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR6 : string;
  attribute REG_ADDR_RPADDR6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR7 : string;
  attribute REG_ADDR_RPADDR7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR8 : string;
  attribute REG_ADDR_RPADDR8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR9 : string;
  attribute REG_ADDR_RPADDR9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "32'b00000000000000000000000000000000";
  attribute REG_ADR_MAP_CPM : string;
  attribute REG_ADR_MAP_CPM of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_FPD_AFI_0 : string;
  attribute REG_ADR_MAP_FPD_AFI_0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_FPD_AFI_1 : string;
  attribute REG_ADR_MAP_FPD_AFI_1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_LPD_AFI_FS : string;
  attribute REG_ADR_MAP_LPD_AFI_FS of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_0 : string;
  attribute REG_ADR_MAP_ME_ARRAY_0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_1 : string;
  attribute REG_ADR_MAP_ME_ARRAY_1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_2 : string;
  attribute REG_ADR_MAP_ME_ARRAY_2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_3 : string;
  attribute REG_ADR_MAP_ME_ARRAY_3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_PCIE : string;
  attribute REG_ADR_MAP_PCIE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_PMC : string;
  attribute REG_ADR_MAP_PMC of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_0 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_1 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_2 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_3 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_QSPI : string;
  attribute REG_ADR_MAP_QSPI of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_STM_GIC : string;
  attribute REG_ADR_MAP_STM_GIC of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_ADR_MAP_XPDS : string;
  attribute REG_ADR_MAP_XPDS of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_AXI_NON_MOD_DISABLE : string;
  attribute REG_AXI_NON_MOD_DISABLE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "1'b0";
  attribute REG_AXI_PAR_CHK : string;
  attribute REG_AXI_PAR_CHK of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "2'b00";
  attribute REG_CHOPSIZE : string;
  attribute REG_CHOPSIZE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "4'b1010";
  attribute REG_DDR_ADR_MAP0 : string;
  attribute REG_DDR_ADR_MAP0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "15'b110010010010010";
  attribute REG_DDR_ADR_MAP1 : string;
  attribute REG_DDR_ADR_MAP1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "15'b010001000001000";
  attribute REG_DDR_ADR_MAP2 : string;
  attribute REG_DDR_ADR_MAP2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "15'b001111111111111";
  attribute REG_DDR_ADR_MAP3 : string;
  attribute REG_DDR_ADR_MAP3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "15'b010001000001000";
  attribute REG_DDR_ADR_MAP4 : string;
  attribute REG_DDR_ADR_MAP4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "15'b001111111111111";
  attribute REG_DDR_ADR_MAP5 : string;
  attribute REG_DDR_ADR_MAP5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "15'b001111111111111";
  attribute REG_DDR_ADR_MAP6 : string;
  attribute REG_DDR_ADR_MAP6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "15'b001111111111111";
  attribute REG_DDR_DST_MAP0 : string;
  attribute REG_DDR_DST_MAP0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b001000000000";
  attribute REG_DDR_DST_MAP1 : string;
  attribute REG_DDR_DST_MAP1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b001001000000";
  attribute REG_DDR_DST_MAP2 : string;
  attribute REG_DDR_DST_MAP2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b001010000000";
  attribute REG_DDR_DST_MAP3 : string;
  attribute REG_DDR_DST_MAP3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_DDR_DST_MAP4 : string;
  attribute REG_DDR_DST_MAP4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_DDR_DST_MAP5 : string;
  attribute REG_DDR_DST_MAP5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_DDR_DST_MAP6 : string;
  attribute REG_DDR_DST_MAP6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_DDR_DST_MAP7 : string;
  attribute REG_DDR_DST_MAP7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_DWIDTH : string;
  attribute REG_DWIDTH of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "3'b100";
  attribute REG_ECC_CHK_EN : string;
  attribute REG_ECC_CHK_EN of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "1'b1";
  attribute REG_HBM_MAP_T0_CH0 : string;
  attribute REG_HBM_MAP_T0_CH0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH1 : string;
  attribute REG_HBM_MAP_T0_CH1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH10 : string;
  attribute REG_HBM_MAP_T0_CH10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH11 : string;
  attribute REG_HBM_MAP_T0_CH11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH12 : string;
  attribute REG_HBM_MAP_T0_CH12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH13 : string;
  attribute REG_HBM_MAP_T0_CH13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH14 : string;
  attribute REG_HBM_MAP_T0_CH14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH15 : string;
  attribute REG_HBM_MAP_T0_CH15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH2 : string;
  attribute REG_HBM_MAP_T0_CH2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH3 : string;
  attribute REG_HBM_MAP_T0_CH3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH4 : string;
  attribute REG_HBM_MAP_T0_CH4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH5 : string;
  attribute REG_HBM_MAP_T0_CH5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH6 : string;
  attribute REG_HBM_MAP_T0_CH6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH7 : string;
  attribute REG_HBM_MAP_T0_CH7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH8 : string;
  attribute REG_HBM_MAP_T0_CH8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH9 : string;
  attribute REG_HBM_MAP_T0_CH9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH0 : string;
  attribute REG_HBM_MAP_T1_CH0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH1 : string;
  attribute REG_HBM_MAP_T1_CH1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH10 : string;
  attribute REG_HBM_MAP_T1_CH10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH11 : string;
  attribute REG_HBM_MAP_T1_CH11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH12 : string;
  attribute REG_HBM_MAP_T1_CH12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH13 : string;
  attribute REG_HBM_MAP_T1_CH13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH14 : string;
  attribute REG_HBM_MAP_T1_CH14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH15 : string;
  attribute REG_HBM_MAP_T1_CH15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH2 : string;
  attribute REG_HBM_MAP_T1_CH2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH3 : string;
  attribute REG_HBM_MAP_T1_CH3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH4 : string;
  attribute REG_HBM_MAP_T1_CH4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH5 : string;
  attribute REG_HBM_MAP_T1_CH5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH6 : string;
  attribute REG_HBM_MAP_T1_CH6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH7 : string;
  attribute REG_HBM_MAP_T1_CH7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH8 : string;
  attribute REG_HBM_MAP_T1_CH8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH9 : string;
  attribute REG_HBM_MAP_T1_CH9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH0 : string;
  attribute REG_HBM_MAP_T2_CH0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH1 : string;
  attribute REG_HBM_MAP_T2_CH1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH10 : string;
  attribute REG_HBM_MAP_T2_CH10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH11 : string;
  attribute REG_HBM_MAP_T2_CH11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH12 : string;
  attribute REG_HBM_MAP_T2_CH12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH13 : string;
  attribute REG_HBM_MAP_T2_CH13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH14 : string;
  attribute REG_HBM_MAP_T2_CH14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH15 : string;
  attribute REG_HBM_MAP_T2_CH15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH2 : string;
  attribute REG_HBM_MAP_T2_CH2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH3 : string;
  attribute REG_HBM_MAP_T2_CH3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH4 : string;
  attribute REG_HBM_MAP_T2_CH4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH5 : string;
  attribute REG_HBM_MAP_T2_CH5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH6 : string;
  attribute REG_HBM_MAP_T2_CH6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH7 : string;
  attribute REG_HBM_MAP_T2_CH7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH8 : string;
  attribute REG_HBM_MAP_T2_CH8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH9 : string;
  attribute REG_HBM_MAP_T2_CH9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH0 : string;
  attribute REG_HBM_MAP_T3_CH0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH1 : string;
  attribute REG_HBM_MAP_T3_CH1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH10 : string;
  attribute REG_HBM_MAP_T3_CH10 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH11 : string;
  attribute REG_HBM_MAP_T3_CH11 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH12 : string;
  attribute REG_HBM_MAP_T3_CH12 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH13 : string;
  attribute REG_HBM_MAP_T3_CH13 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH14 : string;
  attribute REG_HBM_MAP_T3_CH14 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH15 : string;
  attribute REG_HBM_MAP_T3_CH15 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH2 : string;
  attribute REG_HBM_MAP_T3_CH2 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH3 : string;
  attribute REG_HBM_MAP_T3_CH3 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH4 : string;
  attribute REG_HBM_MAP_T3_CH4 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH5 : string;
  attribute REG_HBM_MAP_T3_CH5 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH6 : string;
  attribute REG_HBM_MAP_T3_CH6 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH7 : string;
  attribute REG_HBM_MAP_T3_CH7 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH8 : string;
  attribute REG_HBM_MAP_T3_CH8 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH9 : string;
  attribute REG_HBM_MAP_T3_CH9 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111111000000";
  attribute REG_MODE_SELECT : string;
  attribute REG_MODE_SELECT of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "16'b0000000000000000";
  attribute REG_OUTSTANDING_RD_TXN : string;
  attribute REG_OUTSTANDING_RD_TXN of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "7'b1000000";
  attribute REG_OUTSTANDING_WR_TXN : string;
  attribute REG_OUTSTANDING_WR_TXN of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "7'b1000000";
  attribute REG_PRIORITY : string;
  attribute REG_PRIORITY of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "2'b00";
  attribute REG_RD_AXPROT_SEL : string;
  attribute REG_RD_AXPROT_SEL of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "6'b000000";
  attribute REG_RD_RATE_CREDIT_DROP : string;
  attribute REG_RD_RATE_CREDIT_DROP of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "10'b0000000100";
  attribute REG_RD_RATE_CREDIT_LIMIT : string;
  attribute REG_RD_RATE_CREDIT_LIMIT of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "13'b0000100000000";
  attribute REG_RD_VCA_TOKEN0 : string;
  attribute REG_RD_VCA_TOKEN0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "8'b00110011";
  attribute REG_RPOISON_TO_SLVERR : string;
  attribute REG_RPOISON_TO_SLVERR of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "1'b0";
  attribute REG_RROB_RAM_SETTING : string;
  attribute REG_RROB_RAM_SETTING of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "9'b000010010";
  attribute REG_SMID_SEL : string;
  attribute REG_SMID_SEL of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "20'b00000000000000000000";
  attribute REG_SRC : string;
  attribute REG_SRC of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b000000000000";
  attribute REG_TBASE_AXI_TIMEOUT : string;
  attribute REG_TBASE_AXI_TIMEOUT of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "3'b001";
  attribute REG_TBASE_MODE_RLIMIT_RD : string;
  attribute REG_TBASE_MODE_RLIMIT_RD of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "3'b010";
  attribute REG_TBASE_MODE_RLIMIT_WR : string;
  attribute REG_TBASE_MODE_RLIMIT_WR of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "3'b010";
  attribute REG_TBASE_TRK_TIMEOUT : string;
  attribute REG_TBASE_TRK_TIMEOUT of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "3'b001";
  attribute REG_VC_MAP : string;
  attribute REG_VC_MAP of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "12'b111110101000";
  attribute REG_WBUF_LAUNCH_SIZE : string;
  attribute REG_WBUF_LAUNCH_SIZE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "6'b010000";
  attribute REG_WBUF_RAM_SETTING : string;
  attribute REG_WBUF_RAM_SETTING of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "9'b000010010";
  attribute REG_WR_AXPROT_SEL : string;
  attribute REG_WR_AXPROT_SEL of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "6'b000000";
  attribute REG_WR_RATE_CREDIT_DROP : string;
  attribute REG_WR_RATE_CREDIT_DROP of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "10'b0000000100";
  attribute REG_WR_RATE_CREDIT_LIMIT : string;
  attribute REG_WR_RATE_CREDIT_LIMIT of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "13'b0000100000000";
  attribute REG_WR_VCA_TOKEN0 : string;
  attribute REG_WR_VCA_TOKEN0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top : entity is "8'b00010000";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top is
  signal NLW_NOC_NMU128_INST_IF_NOC_NPP_IN_NOC_CREDIT_RETURN_EN_UNCONNECTED : STD_LOGIC;
  signal NLW_NOC_NMU128_INST_IF_NOC_NPP_OUT_NOC_FLIT_EN_UNCONNECTED : STD_LOGIC;
  signal NLW_NOC_NMU128_INST_IF_NOC_NPP_OUT_NOC_VALID_EN_UNCONNECTED : STD_LOGIC;
  signal NLW_NOC_NMU128_INST_IF_NOC_AXI_RUSER_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_NOC_NMU128_INST_IF_NOC_AXI_TDEST_UNCONNECTED : STD_LOGIC_VECTOR ( 9 downto 0 );
  attribute BOX_TYPE : string;
  attribute BOX_TYPE of NOC_NMU128_INST : label is "PRIMITIVE";
  attribute DONT_TOUCH : boolean;
  attribute DONT_TOUCH of NOC_NMU128_INST : label is std.standard.true;
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARID";
begin
NOC_NMU128_INST: unisim.vcomponents.NOC_NMU128
    generic map(
      REG_ADDR_DST0 => X"0000",
      REG_ADDR_DST1 => X"0000",
      REG_ADDR_DST10 => X"0000",
      REG_ADDR_DST11 => X"0000",
      REG_ADDR_DST12 => X"0000",
      REG_ADDR_DST13 => X"0000",
      REG_ADDR_DST14 => X"0000",
      REG_ADDR_DST15 => X"0000",
      REG_ADDR_DST2 => X"0000",
      REG_ADDR_DST3 => X"0000",
      REG_ADDR_DST4 => X"0000",
      REG_ADDR_DST5 => X"0000",
      REG_ADDR_DST6 => X"0000",
      REG_ADDR_DST7 => X"0000",
      REG_ADDR_DST8 => X"0000",
      REG_ADDR_DST9 => X"0000",
      REG_ADDR_ENABLE => X"0000",
      REG_ADDR_MADDR0 => X"00000000",
      REG_ADDR_MADDR1 => X"00000000",
      REG_ADDR_MADDR10 => X"00000000",
      REG_ADDR_MADDR11 => X"00000000",
      REG_ADDR_MADDR12 => X"00000000",
      REG_ADDR_MADDR13 => X"00000000",
      REG_ADDR_MADDR14 => X"00000000",
      REG_ADDR_MADDR15 => X"00000000",
      REG_ADDR_MADDR2 => X"00000000",
      REG_ADDR_MADDR3 => X"00000000",
      REG_ADDR_MADDR4 => X"00000000",
      REG_ADDR_MADDR5 => X"00000000",
      REG_ADDR_MADDR6 => X"00000000",
      REG_ADDR_MADDR7 => X"00000000",
      REG_ADDR_MADDR8 => X"00000000",
      REG_ADDR_MADDR9 => X"00000000",
      REG_ADDR_MASK0 => X"00000000",
      REG_ADDR_MASK1 => X"00000000",
      REG_ADDR_MASK10 => X"00000000",
      REG_ADDR_MASK11 => X"00000000",
      REG_ADDR_MASK12 => X"00000000",
      REG_ADDR_MASK13 => X"00000000",
      REG_ADDR_MASK14 => X"00000000",
      REG_ADDR_MASK15 => X"00000000",
      REG_ADDR_MASK2 => X"00000000",
      REG_ADDR_MASK3 => X"00000000",
      REG_ADDR_MASK4 => X"00000000",
      REG_ADDR_MASK5 => X"00000000",
      REG_ADDR_MASK6 => X"00000000",
      REG_ADDR_MASK7 => X"00000000",
      REG_ADDR_MASK8 => X"00000000",
      REG_ADDR_MASK9 => X"00000000",
      REG_ADDR_REMAP => X"0000",
      REG_ADDR_RPADDR0 => X"00000000",
      REG_ADDR_RPADDR1 => X"00000000",
      REG_ADDR_RPADDR10 => X"00000000",
      REG_ADDR_RPADDR11 => X"00000000",
      REG_ADDR_RPADDR12 => X"00000000",
      REG_ADDR_RPADDR13 => X"00000000",
      REG_ADDR_RPADDR14 => X"00000000",
      REG_ADDR_RPADDR15 => X"00000000",
      REG_ADDR_RPADDR2 => X"00000000",
      REG_ADDR_RPADDR3 => X"00000000",
      REG_ADDR_RPADDR4 => X"00000000",
      REG_ADDR_RPADDR5 => X"00000000",
      REG_ADDR_RPADDR6 => X"00000000",
      REG_ADDR_RPADDR7 => X"00000000",
      REG_ADDR_RPADDR8 => X"00000000",
      REG_ADDR_RPADDR9 => X"00000000",
      REG_ADR_MAP_CPM => X"FC0",
      REG_ADR_MAP_FPD_AFI_0 => X"FC0",
      REG_ADR_MAP_FPD_AFI_1 => X"FC0",
      REG_ADR_MAP_LPD_AFI_FS => X"FC0",
      REG_ADR_MAP_ME_ARRAY_0 => X"FC0",
      REG_ADR_MAP_ME_ARRAY_1 => X"FC0",
      REG_ADR_MAP_ME_ARRAY_2 => X"FC0",
      REG_ADR_MAP_ME_ARRAY_3 => X"FC0",
      REG_ADR_MAP_PCIE => X"FC0",
      REG_ADR_MAP_PMC => X"FC0",
      REG_ADR_MAP_PMC_ALIAS_0 => X"FC0",
      REG_ADR_MAP_PMC_ALIAS_1 => X"FC0",
      REG_ADR_MAP_PMC_ALIAS_2 => X"FC0",
      REG_ADR_MAP_PMC_ALIAS_3 => X"FC0",
      REG_ADR_MAP_QSPI => X"FC0",
      REG_ADR_MAP_STM_GIC => X"FC0",
      REG_ADR_MAP_XPDS => X"FC0",
      REG_AXI_NON_MOD_DISABLE => '0',
      REG_AXI_PAR_CHK => B"00",
      REG_CHOPSIZE => X"A",
      REG_DDR_ADR_MAP0 => B"110" & X"492",
      REG_DDR_ADR_MAP1 => B"010" & X"208",
      REG_DDR_ADR_MAP2 => B"001" & X"FFF",
      REG_DDR_ADR_MAP3 => B"010" & X"208",
      REG_DDR_ADR_MAP4 => B"001" & X"FFF",
      REG_DDR_ADR_MAP5 => B"001" & X"FFF",
      REG_DDR_ADR_MAP6 => B"001" & X"FFF",
      REG_DDR_DST_MAP0 => X"200",
      REG_DDR_DST_MAP1 => X"240",
      REG_DDR_DST_MAP2 => X"280",
      REG_DDR_DST_MAP3 => X"FC0",
      REG_DDR_DST_MAP4 => X"FC0",
      REG_DDR_DST_MAP5 => X"FC0",
      REG_DDR_DST_MAP6 => X"FC0",
      REG_DDR_DST_MAP7 => X"FC0",
      REG_DWIDTH => B"100",
      REG_ECC_CHK_EN => '1',
      REG_HBM_MAP_T0_CH0 => X"FC0",
      REG_HBM_MAP_T0_CH1 => X"FC0",
      REG_HBM_MAP_T0_CH10 => X"FC0",
      REG_HBM_MAP_T0_CH11 => X"FC0",
      REG_HBM_MAP_T0_CH12 => X"FC0",
      REG_HBM_MAP_T0_CH13 => X"FC0",
      REG_HBM_MAP_T0_CH14 => X"FC0",
      REG_HBM_MAP_T0_CH15 => X"FC0",
      REG_HBM_MAP_T0_CH2 => X"FC0",
      REG_HBM_MAP_T0_CH3 => X"FC0",
      REG_HBM_MAP_T0_CH4 => X"FC0",
      REG_HBM_MAP_T0_CH5 => X"FC0",
      REG_HBM_MAP_T0_CH6 => X"FC0",
      REG_HBM_MAP_T0_CH7 => X"FC0",
      REG_HBM_MAP_T0_CH8 => X"FC0",
      REG_HBM_MAP_T0_CH9 => X"FC0",
      REG_HBM_MAP_T1_CH0 => X"FC0",
      REG_HBM_MAP_T1_CH1 => X"FC0",
      REG_HBM_MAP_T1_CH10 => X"FC0",
      REG_HBM_MAP_T1_CH11 => X"FC0",
      REG_HBM_MAP_T1_CH12 => X"FC0",
      REG_HBM_MAP_T1_CH13 => X"FC0",
      REG_HBM_MAP_T1_CH14 => X"FC0",
      REG_HBM_MAP_T1_CH15 => X"FC0",
      REG_HBM_MAP_T1_CH2 => X"FC0",
      REG_HBM_MAP_T1_CH3 => X"FC0",
      REG_HBM_MAP_T1_CH4 => X"FC0",
      REG_HBM_MAP_T1_CH5 => X"FC0",
      REG_HBM_MAP_T1_CH6 => X"FC0",
      REG_HBM_MAP_T1_CH7 => X"FC0",
      REG_HBM_MAP_T1_CH8 => X"FC0",
      REG_HBM_MAP_T1_CH9 => X"FC0",
      REG_HBM_MAP_T2_CH0 => X"FC0",
      REG_HBM_MAP_T2_CH1 => X"FC0",
      REG_HBM_MAP_T2_CH10 => X"FC0",
      REG_HBM_MAP_T2_CH11 => X"FC0",
      REG_HBM_MAP_T2_CH12 => X"FC0",
      REG_HBM_MAP_T2_CH13 => X"FC0",
      REG_HBM_MAP_T2_CH14 => X"FC0",
      REG_HBM_MAP_T2_CH15 => X"FC0",
      REG_HBM_MAP_T2_CH2 => X"FC0",
      REG_HBM_MAP_T2_CH3 => X"FC0",
      REG_HBM_MAP_T2_CH4 => X"FC0",
      REG_HBM_MAP_T2_CH5 => X"FC0",
      REG_HBM_MAP_T2_CH6 => X"FC0",
      REG_HBM_MAP_T2_CH7 => X"FC0",
      REG_HBM_MAP_T2_CH8 => X"FC0",
      REG_HBM_MAP_T2_CH9 => X"FC0",
      REG_HBM_MAP_T3_CH0 => X"FC0",
      REG_HBM_MAP_T3_CH1 => X"FC0",
      REG_HBM_MAP_T3_CH10 => X"FC0",
      REG_HBM_MAP_T3_CH11 => X"FC0",
      REG_HBM_MAP_T3_CH12 => X"FC0",
      REG_HBM_MAP_T3_CH13 => X"FC0",
      REG_HBM_MAP_T3_CH14 => X"FC0",
      REG_HBM_MAP_T3_CH15 => X"FC0",
      REG_HBM_MAP_T3_CH2 => X"FC0",
      REG_HBM_MAP_T3_CH3 => X"FC0",
      REG_HBM_MAP_T3_CH4 => X"FC0",
      REG_HBM_MAP_T3_CH5 => X"FC0",
      REG_HBM_MAP_T3_CH6 => X"FC0",
      REG_HBM_MAP_T3_CH7 => X"FC0",
      REG_HBM_MAP_T3_CH8 => X"FC0",
      REG_HBM_MAP_T3_CH9 => X"FC0",
      REG_MODE_SELECT => X"0000",
      REG_OUTSTANDING_RD_TXN => B"100" & X"0",
      REG_OUTSTANDING_WR_TXN => B"100" & X"0",
      REG_PRIORITY => B"00",
      REG_RD_AXPROT_SEL => B"00" & X"0",
      REG_RD_RATE_CREDIT_DROP => B"00" & X"04",
      REG_RD_RATE_CREDIT_LIMIT => B"0" & X"100",
      REG_RD_VCA_TOKEN0 => X"33",
      REG_RPOISON_TO_SLVERR => '0',
      REG_RROB_RAM_SETTING => B"0" & X"12",
      REG_SMID_SEL => X"00000",
      REG_SRC => X"000",
      REG_TBASE_AXI_TIMEOUT => X"1",
      REG_TBASE_MODE_RLIMIT_RD => B"010",
      REG_TBASE_MODE_RLIMIT_WR => B"010",
      REG_TBASE_TRK_TIMEOUT => X"1",
      REG_VC_MAP => X"FA8",
      REG_WBUF_LAUNCH_SIZE => B"01" & X"0",
      REG_WBUF_RAM_SETTING => B"0" & X"12",
      REG_WR_AXPROT_SEL => B"00" & X"0",
      REG_WR_RATE_CREDIT_DROP => B"00" & X"04",
      REG_WR_RATE_CREDIT_LIMIT => B"0" & X"100",
      REG_WR_VCA_TOKEN0 => X"10"
    )
        port map (
      AXI_IN => AXI_IN,
      CLK => aclk,
      IF_NOC_AXI_ARADDR(63 downto 0) => IF_NOC_AXI_ARADDR(63 downto 0),
      IF_NOC_AXI_ARADDR_PAR(7 downto 0) => IF_NOC_AXI_ARUSER(17 downto 10),
      IF_NOC_AXI_ARBURST(1 downto 0) => IF_NOC_AXI_ARBURST(1 downto 0),
      IF_NOC_AXI_ARCACHE(3 downto 0) => IF_NOC_AXI_ARCACHE(3 downto 0),
      IF_NOC_AXI_ARID(15 downto 0) => IF_NOC_AXI_ARID(15 downto 0),
      IF_NOC_AXI_ARLEN(7 downto 0) => IF_NOC_AXI_ARLEN(7 downto 0),
      IF_NOC_AXI_ARLOCK(0) => IF_NOC_AXI_ARLOCK(0),
      IF_NOC_AXI_ARPROT(2 downto 0) => IF_NOC_AXI_ARPROT(2 downto 0),
      IF_NOC_AXI_ARQOS(3 downto 0) => IF_NOC_AXI_ARQOS(3 downto 0),
      IF_NOC_AXI_ARREADY => IF_NOC_AXI_ARREADY,
      IF_NOC_AXI_ARREGION(3 downto 0) => IF_NOC_AXI_ARREGION(3 downto 0),
      IF_NOC_AXI_ARSIZE(2 downto 0) => IF_NOC_AXI_ARSIZE(2 downto 0),
      IF_NOC_AXI_ARUSER(15 downto 10) => B"000000",
      IF_NOC_AXI_ARUSER(9 downto 0) => IF_NOC_AXI_ARUSER(9 downto 0),
      IF_NOC_AXI_ARVALID => IF_NOC_AXI_ARVALID,
      IF_NOC_AXI_AWADDR(63 downto 0) => IF_NOC_AXI_AWADDR(63 downto 0),
      IF_NOC_AXI_AWADDR_PAR(7 downto 0) => IF_NOC_AXI_AWUSER(17 downto 10),
      IF_NOC_AXI_AWBURST(1 downto 0) => IF_NOC_AXI_AWBURST(1 downto 0),
      IF_NOC_AXI_AWCACHE(3 downto 0) => IF_NOC_AXI_AWCACHE(3 downto 0),
      IF_NOC_AXI_AWID(15 downto 0) => IF_NOC_AXI_AWID(15 downto 0),
      IF_NOC_AXI_AWLEN(7 downto 0) => IF_NOC_AXI_AWLEN(7 downto 0),
      IF_NOC_AXI_AWLOCK(0) => IF_NOC_AXI_AWLOCK(0),
      IF_NOC_AXI_AWPROT(2 downto 0) => IF_NOC_AXI_AWPROT(2 downto 0),
      IF_NOC_AXI_AWQOS(3 downto 0) => IF_NOC_AXI_AWQOS(3 downto 0),
      IF_NOC_AXI_AWREADY => IF_NOC_AXI_AWREADY,
      IF_NOC_AXI_AWREGION(3 downto 0) => IF_NOC_AXI_AWREGION(3 downto 0),
      IF_NOC_AXI_AWSIZE(2 downto 0) => IF_NOC_AXI_AWSIZE(2 downto 0),
      IF_NOC_AXI_AWUSER(15 downto 10) => B"000000",
      IF_NOC_AXI_AWUSER(9 downto 0) => IF_NOC_AXI_AWUSER(9 downto 0),
      IF_NOC_AXI_AWVALID => IF_NOC_AXI_AWVALID,
      IF_NOC_AXI_BID(15 downto 0) => IF_NOC_AXI_BID(15 downto 0),
      IF_NOC_AXI_BREADY => IF_NOC_AXI_BREADY,
      IF_NOC_AXI_BRESP(1 downto 0) => IF_NOC_AXI_BRESP(1 downto 0),
      IF_NOC_AXI_BUSER(15 downto 0) => IF_NOC_AXI_BUSER(15 downto 0),
      IF_NOC_AXI_BVALID => IF_NOC_AXI_BVALID,
      IF_NOC_AXI_RDATA(127 downto 0) => IF_NOC_AXI_RDATA(127 downto 0),
      IF_NOC_AXI_RDATA_PAR(15 downto 0) => IF_NOC_AXI_RUSER(16 downto 1),
      IF_NOC_AXI_RID(15 downto 0) => IF_NOC_AXI_RID(15 downto 0),
      IF_NOC_AXI_RLAST(0) => IF_NOC_AXI_RLAST(0),
      IF_NOC_AXI_RPOISON => IF_NOC_AXI_RUSER(0),
      IF_NOC_AXI_RREADY => IF_NOC_AXI_RREADY,
      IF_NOC_AXI_RRESP(1 downto 0) => IF_NOC_AXI_RRESP(1 downto 0),
      IF_NOC_AXI_RUSER(15 downto 0) => NLW_NOC_NMU128_INST_IF_NOC_AXI_RUSER_UNCONNECTED(15 downto 0),
      IF_NOC_AXI_RVALID => IF_NOC_AXI_RVALID,
      IF_NOC_AXI_TDEST(9 downto 0) => NLW_NOC_NMU128_INST_IF_NOC_AXI_TDEST_UNCONNECTED(9 downto 0),
      IF_NOC_AXI_WDATA(127 downto 0) => IF_NOC_AXI_WDATA(127 downto 0),
      IF_NOC_AXI_WDATA_PAR(15 downto 0) => IF_NOC_AXI_WUSER(16 downto 1),
      IF_NOC_AXI_WID(15 downto 0) => B"0000000000000000",
      IF_NOC_AXI_WLAST(0) => IF_NOC_AXI_WLAST(0),
      IF_NOC_AXI_WPOISON => IF_NOC_AXI_WUSER(0),
      IF_NOC_AXI_WREADY => IF_NOC_AXI_WREADY,
      IF_NOC_AXI_WSTRB(15 downto 0) => IF_NOC_AXI_WSTRB(15 downto 0),
      IF_NOC_AXI_WUSER(15 downto 0) => B"0000000000000000",
      IF_NOC_AXI_WVALID => IF_NOC_AXI_WVALID,
      IF_NOC_NPP_IN_NOC_CREDIT_RDY => IF_NOC_NPP_IN_NOC_CREDIT_RDY,
      IF_NOC_NPP_IN_NOC_CREDIT_RETURN(7 downto 0) => IF_NOC_NPP_IN_NOC_CREDIT_RETURN(7 downto 0),
      IF_NOC_NPP_IN_NOC_CREDIT_RETURN_EN => NLW_NOC_NMU128_INST_IF_NOC_NPP_IN_NOC_CREDIT_RETURN_EN_UNCONNECTED,
      IF_NOC_NPP_IN_NOC_FLIT(181 downto 0) => IF_NOC_NPP_IN_NOC_FLIT(181 downto 0),
      IF_NOC_NPP_IN_NOC_FLIT_EN => '1',
      IF_NOC_NPP_IN_NOC_VALID(7 downto 0) => IF_NOC_NPP_IN_NOC_VALID(7 downto 0),
      IF_NOC_NPP_IN_NOC_VALID_EN => '1',
      IF_NOC_NPP_OUT_NOC_CREDIT_RDY => IF_NOC_NPP_OUT_NOC_CREDIT_RDY,
      IF_NOC_NPP_OUT_NOC_CREDIT_RETURN(7 downto 0) => IF_NOC_NPP_OUT_NOC_CREDIT_RETURN(7 downto 0),
      IF_NOC_NPP_OUT_NOC_CREDIT_RETURN_EN => '1',
      IF_NOC_NPP_OUT_NOC_FLIT(181 downto 0) => IF_NOC_NPP_OUT_NOC_FLIT(181 downto 0),
      IF_NOC_NPP_OUT_NOC_FLIT_EN => NLW_NOC_NMU128_INST_IF_NOC_NPP_OUT_NOC_FLIT_EN_UNCONNECTED,
      IF_NOC_NPP_OUT_NOC_VALID(7 downto 0) => IF_NOC_NPP_OUT_NOC_VALID(7 downto 0),
      IF_NOC_NPP_OUT_NOC_VALID_EN => NLW_NOC_NMU128_INST_IF_NOC_NPP_OUT_NOC_VALID_EN_UNCONNECTED,
      NMU => NMU,
      NMU_RD_DEST_MODE => NMU_RD_DEST_MODE,
      NMU_RD_USR_DST(11 downto 0) => NMU_RD_USR_DST(11 downto 0),
      NMU_USR_INTERRUPT_IN(3 downto 0) => B"0000",
      NMU_WR_DEST_MODE => NMU_WR_DEST_MODE,
      NMU_WR_USR_DST(11 downto 0) => NMU_WR_USR_DST(11 downto 0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_const_0_0 is
  port (
    dout : out STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_const_0_0 : entity is "bd_d758_const_0_0,noc_constant_v1_0_0,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_const_0_0 : entity is "yes";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_const_0_0 : entity is "noc_constant_v1_0_0,Vivado 2026.1";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_const_0_0;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_const_0_0 is
  signal \<const0>\ : STD_LOGIC;
begin
  dout(0) <= \<const0>\;
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0 is
  port (
    IF_NOC_AXI_WVALID : in STD_LOGIC;
    IF_NOC_AXI_WREADY : out STD_LOGIC;
    IF_NOC_AXI_WLAST : in STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_AWID : in STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_WDATA : in STD_LOGIC_VECTOR ( 127 downto 0 );
    IF_NOC_AXI_WSTRB : in STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_ARREADY : out STD_LOGIC;
    IF_NOC_AXI_AWREADY : out STD_LOGIC;
    IF_NOC_AXI_BID : out STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_BRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_BVALID : out STD_LOGIC;
    IF_NOC_AXI_RDATA : out STD_LOGIC_VECTOR ( 127 downto 0 );
    IF_NOC_AXI_RID : out STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_RLAST : out STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_RRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_RUSER : out STD_LOGIC_VECTOR ( 16 downto 0 );
    IF_NOC_AXI_RVALID : out STD_LOGIC;
    IF_NOC_AXI_ARADDR : in STD_LOGIC_VECTOR ( 63 downto 0 );
    IF_NOC_AXI_ARBURST : in STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_ARCACHE : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_ARID : in STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_ARLEN : in STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_AXI_ARLOCK : in STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_ARPROT : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_ARQOS : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_ARREGION : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_ARSIZE : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_ARUSER : in STD_LOGIC_VECTOR ( 17 downto 0 );
    IF_NOC_AXI_ARVALID : in STD_LOGIC;
    IF_NOC_AXI_AWADDR : in STD_LOGIC_VECTOR ( 63 downto 0 );
    IF_NOC_AXI_AWBURST : in STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_AWCACHE : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_AWLEN : in STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_AXI_AWLOCK : in STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_AWPROT : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_AWQOS : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_AWREGION : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_AWSIZE : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_AWUSER : in STD_LOGIC_VECTOR ( 17 downto 0 );
    IF_NOC_AXI_AWVALID : in STD_LOGIC;
    IF_NOC_AXI_BREADY : in STD_LOGIC;
    IF_NOC_AXI_RREADY : in STD_LOGIC;
    IF_NOC_AXI_WUSER : in STD_LOGIC_VECTOR ( 16 downto 0 );
    NMU_RD_DEST_MODE : in STD_LOGIC;
    NMU_WR_DEST_MODE : in STD_LOGIC;
    IF_NOC_NPP_IN_NOC_CREDIT_RETURN : out STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_NPP_OUT_NOC_CREDIT_RDY : out STD_LOGIC;
    IF_NOC_NPP_OUT_NOC_FLIT : out STD_LOGIC_VECTOR ( 181 downto 0 );
    IF_NOC_NPP_OUT_NOC_VALID : out STD_LOGIC_VECTOR ( 7 downto 0 );
    aclk : in STD_LOGIC;
    IF_NOC_NPP_IN_NOC_CREDIT_RDY : in STD_LOGIC;
    IF_NOC_NPP_IN_NOC_FLIT : in STD_LOGIC_VECTOR ( 181 downto 0 );
    IF_NOC_NPP_IN_NOC_VALID : in STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_NPP_OUT_NOC_CREDIT_RETURN : in STD_LOGIC_VECTOR ( 7 downto 0 );
    NMU : out STD_LOGIC;
    AXI_IN : in STD_LOGIC;
    NMU_WR_USR_DST : in STD_LOGIC_VECTOR ( 11 downto 0 );
    NMU_RD_USR_DST : in STD_LOGIC_VECTOR ( 11 downto 0 )
  );
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0 : entity is "noc_nmu_0,noc_nmu_v1_0_4_0,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0 : entity is "yes";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0 : entity is "noc_nmu_v1_0_4_0,Vivado 2018.1.0";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0 is
  attribute REG_ADDR_DST0 : string;
  attribute REG_ADDR_DST0 of bd_d758_S00_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST1 : string;
  attribute REG_ADDR_DST1 of bd_d758_S00_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST10 : string;
  attribute REG_ADDR_DST10 of bd_d758_S00_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST11 : string;
  attribute REG_ADDR_DST11 of bd_d758_S00_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST12 : string;
  attribute REG_ADDR_DST12 of bd_d758_S00_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST13 : string;
  attribute REG_ADDR_DST13 of bd_d758_S00_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST14 : string;
  attribute REG_ADDR_DST14 of bd_d758_S00_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST15 : string;
  attribute REG_ADDR_DST15 of bd_d758_S00_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST2 : string;
  attribute REG_ADDR_DST2 of bd_d758_S00_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST3 : string;
  attribute REG_ADDR_DST3 of bd_d758_S00_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST4 : string;
  attribute REG_ADDR_DST4 of bd_d758_S00_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST5 : string;
  attribute REG_ADDR_DST5 of bd_d758_S00_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST6 : string;
  attribute REG_ADDR_DST6 of bd_d758_S00_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST7 : string;
  attribute REG_ADDR_DST7 of bd_d758_S00_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST8 : string;
  attribute REG_ADDR_DST8 of bd_d758_S00_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST9 : string;
  attribute REG_ADDR_DST9 of bd_d758_S00_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_ENABLE : string;
  attribute REG_ADDR_ENABLE of bd_d758_S00_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_MADDR0 : string;
  attribute REG_ADDR_MADDR0 of bd_d758_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR1 : string;
  attribute REG_ADDR_MADDR1 of bd_d758_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR10 : string;
  attribute REG_ADDR_MADDR10 of bd_d758_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR11 : string;
  attribute REG_ADDR_MADDR11 of bd_d758_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR12 : string;
  attribute REG_ADDR_MADDR12 of bd_d758_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR13 : string;
  attribute REG_ADDR_MADDR13 of bd_d758_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR14 : string;
  attribute REG_ADDR_MADDR14 of bd_d758_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR15 : string;
  attribute REG_ADDR_MADDR15 of bd_d758_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR2 : string;
  attribute REG_ADDR_MADDR2 of bd_d758_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR3 : string;
  attribute REG_ADDR_MADDR3 of bd_d758_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR4 : string;
  attribute REG_ADDR_MADDR4 of bd_d758_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR5 : string;
  attribute REG_ADDR_MADDR5 of bd_d758_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR6 : string;
  attribute REG_ADDR_MADDR6 of bd_d758_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR7 : string;
  attribute REG_ADDR_MADDR7 of bd_d758_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR8 : string;
  attribute REG_ADDR_MADDR8 of bd_d758_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR9 : string;
  attribute REG_ADDR_MADDR9 of bd_d758_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK0 : string;
  attribute REG_ADDR_MASK0 of bd_d758_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK1 : string;
  attribute REG_ADDR_MASK1 of bd_d758_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK10 : string;
  attribute REG_ADDR_MASK10 of bd_d758_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK11 : string;
  attribute REG_ADDR_MASK11 of bd_d758_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK12 : string;
  attribute REG_ADDR_MASK12 of bd_d758_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK13 : string;
  attribute REG_ADDR_MASK13 of bd_d758_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK14 : string;
  attribute REG_ADDR_MASK14 of bd_d758_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK15 : string;
  attribute REG_ADDR_MASK15 of bd_d758_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK2 : string;
  attribute REG_ADDR_MASK2 of bd_d758_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK3 : string;
  attribute REG_ADDR_MASK3 of bd_d758_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK4 : string;
  attribute REG_ADDR_MASK4 of bd_d758_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK5 : string;
  attribute REG_ADDR_MASK5 of bd_d758_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK6 : string;
  attribute REG_ADDR_MASK6 of bd_d758_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK7 : string;
  attribute REG_ADDR_MASK7 of bd_d758_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK8 : string;
  attribute REG_ADDR_MASK8 of bd_d758_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK9 : string;
  attribute REG_ADDR_MASK9 of bd_d758_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_REMAP : string;
  attribute REG_ADDR_REMAP of bd_d758_S00_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_RPADDR0 : string;
  attribute REG_ADDR_RPADDR0 of bd_d758_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR1 : string;
  attribute REG_ADDR_RPADDR1 of bd_d758_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR10 : string;
  attribute REG_ADDR_RPADDR10 of bd_d758_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR11 : string;
  attribute REG_ADDR_RPADDR11 of bd_d758_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR12 : string;
  attribute REG_ADDR_RPADDR12 of bd_d758_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR13 : string;
  attribute REG_ADDR_RPADDR13 of bd_d758_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR14 : string;
  attribute REG_ADDR_RPADDR14 of bd_d758_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR15 : string;
  attribute REG_ADDR_RPADDR15 of bd_d758_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR2 : string;
  attribute REG_ADDR_RPADDR2 of bd_d758_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR3 : string;
  attribute REG_ADDR_RPADDR3 of bd_d758_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR4 : string;
  attribute REG_ADDR_RPADDR4 of bd_d758_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR5 : string;
  attribute REG_ADDR_RPADDR5 of bd_d758_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR6 : string;
  attribute REG_ADDR_RPADDR6 of bd_d758_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR7 : string;
  attribute REG_ADDR_RPADDR7 of bd_d758_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR8 : string;
  attribute REG_ADDR_RPADDR8 of bd_d758_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR9 : string;
  attribute REG_ADDR_RPADDR9 of bd_d758_S00_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADR_MAP_CPM : string;
  attribute REG_ADR_MAP_CPM of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_FPD_AFI_0 : string;
  attribute REG_ADR_MAP_FPD_AFI_0 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_FPD_AFI_1 : string;
  attribute REG_ADR_MAP_FPD_AFI_1 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_LPD_AFI_FS : string;
  attribute REG_ADR_MAP_LPD_AFI_FS of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_0 : string;
  attribute REG_ADR_MAP_ME_ARRAY_0 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_1 : string;
  attribute REG_ADR_MAP_ME_ARRAY_1 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_2 : string;
  attribute REG_ADR_MAP_ME_ARRAY_2 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_3 : string;
  attribute REG_ADR_MAP_ME_ARRAY_3 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_PCIE : string;
  attribute REG_ADR_MAP_PCIE of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_PMC : string;
  attribute REG_ADR_MAP_PMC of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_0 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_0 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_1 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_1 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_2 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_2 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_3 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_3 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_QSPI : string;
  attribute REG_ADR_MAP_QSPI of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_STM_GIC : string;
  attribute REG_ADR_MAP_STM_GIC of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_XPDS : string;
  attribute REG_ADR_MAP_XPDS of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_AXI_NON_MOD_DISABLE : string;
  attribute REG_AXI_NON_MOD_DISABLE of bd_d758_S00_AXI_nmu_0_top_INST : label is "1'b0";
  attribute REG_AXI_PAR_CHK : string;
  attribute REG_AXI_PAR_CHK of bd_d758_S00_AXI_nmu_0_top_INST : label is "2'b00";
  attribute REG_CHOPSIZE : string;
  attribute REG_CHOPSIZE of bd_d758_S00_AXI_nmu_0_top_INST : label is "4'b1010";
  attribute REG_DDR_ADR_MAP0 : string;
  attribute REG_DDR_ADR_MAP0 of bd_d758_S00_AXI_nmu_0_top_INST : label is "15'b110010010010010";
  attribute REG_DDR_ADR_MAP1 : string;
  attribute REG_DDR_ADR_MAP1 of bd_d758_S00_AXI_nmu_0_top_INST : label is "15'b010001000001000";
  attribute REG_DDR_ADR_MAP2 : string;
  attribute REG_DDR_ADR_MAP2 of bd_d758_S00_AXI_nmu_0_top_INST : label is "15'b001111111111111";
  attribute REG_DDR_ADR_MAP3 : string;
  attribute REG_DDR_ADR_MAP3 of bd_d758_S00_AXI_nmu_0_top_INST : label is "15'b010001000001000";
  attribute REG_DDR_ADR_MAP4 : string;
  attribute REG_DDR_ADR_MAP4 of bd_d758_S00_AXI_nmu_0_top_INST : label is "15'b001111111111111";
  attribute REG_DDR_ADR_MAP5 : string;
  attribute REG_DDR_ADR_MAP5 of bd_d758_S00_AXI_nmu_0_top_INST : label is "15'b001111111111111";
  attribute REG_DDR_ADR_MAP6 : string;
  attribute REG_DDR_ADR_MAP6 of bd_d758_S00_AXI_nmu_0_top_INST : label is "15'b001111111111111";
  attribute REG_DDR_DST_MAP0 : string;
  attribute REG_DDR_DST_MAP0 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b001000000000";
  attribute REG_DDR_DST_MAP1 : string;
  attribute REG_DDR_DST_MAP1 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b001001000000";
  attribute REG_DDR_DST_MAP2 : string;
  attribute REG_DDR_DST_MAP2 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b001010000000";
  attribute REG_DDR_DST_MAP3 : string;
  attribute REG_DDR_DST_MAP3 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_DDR_DST_MAP4 : string;
  attribute REG_DDR_DST_MAP4 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_DDR_DST_MAP5 : string;
  attribute REG_DDR_DST_MAP5 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_DDR_DST_MAP6 : string;
  attribute REG_DDR_DST_MAP6 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_DDR_DST_MAP7 : string;
  attribute REG_DDR_DST_MAP7 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_DWIDTH : string;
  attribute REG_DWIDTH of bd_d758_S00_AXI_nmu_0_top_INST : label is "3'b100";
  attribute REG_ECC_CHK_EN : string;
  attribute REG_ECC_CHK_EN of bd_d758_S00_AXI_nmu_0_top_INST : label is "1'b1";
  attribute REG_HBM_MAP_T0_CH0 : string;
  attribute REG_HBM_MAP_T0_CH0 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH1 : string;
  attribute REG_HBM_MAP_T0_CH1 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH10 : string;
  attribute REG_HBM_MAP_T0_CH10 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH11 : string;
  attribute REG_HBM_MAP_T0_CH11 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH12 : string;
  attribute REG_HBM_MAP_T0_CH12 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH13 : string;
  attribute REG_HBM_MAP_T0_CH13 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH14 : string;
  attribute REG_HBM_MAP_T0_CH14 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH15 : string;
  attribute REG_HBM_MAP_T0_CH15 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH2 : string;
  attribute REG_HBM_MAP_T0_CH2 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH3 : string;
  attribute REG_HBM_MAP_T0_CH3 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH4 : string;
  attribute REG_HBM_MAP_T0_CH4 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH5 : string;
  attribute REG_HBM_MAP_T0_CH5 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH6 : string;
  attribute REG_HBM_MAP_T0_CH6 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH7 : string;
  attribute REG_HBM_MAP_T0_CH7 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH8 : string;
  attribute REG_HBM_MAP_T0_CH8 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH9 : string;
  attribute REG_HBM_MAP_T0_CH9 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH0 : string;
  attribute REG_HBM_MAP_T1_CH0 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH1 : string;
  attribute REG_HBM_MAP_T1_CH1 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH10 : string;
  attribute REG_HBM_MAP_T1_CH10 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH11 : string;
  attribute REG_HBM_MAP_T1_CH11 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH12 : string;
  attribute REG_HBM_MAP_T1_CH12 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH13 : string;
  attribute REG_HBM_MAP_T1_CH13 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH14 : string;
  attribute REG_HBM_MAP_T1_CH14 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH15 : string;
  attribute REG_HBM_MAP_T1_CH15 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH2 : string;
  attribute REG_HBM_MAP_T1_CH2 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH3 : string;
  attribute REG_HBM_MAP_T1_CH3 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH4 : string;
  attribute REG_HBM_MAP_T1_CH4 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH5 : string;
  attribute REG_HBM_MAP_T1_CH5 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH6 : string;
  attribute REG_HBM_MAP_T1_CH6 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH7 : string;
  attribute REG_HBM_MAP_T1_CH7 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH8 : string;
  attribute REG_HBM_MAP_T1_CH8 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH9 : string;
  attribute REG_HBM_MAP_T1_CH9 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH0 : string;
  attribute REG_HBM_MAP_T2_CH0 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH1 : string;
  attribute REG_HBM_MAP_T2_CH1 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH10 : string;
  attribute REG_HBM_MAP_T2_CH10 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH11 : string;
  attribute REG_HBM_MAP_T2_CH11 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH12 : string;
  attribute REG_HBM_MAP_T2_CH12 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH13 : string;
  attribute REG_HBM_MAP_T2_CH13 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH14 : string;
  attribute REG_HBM_MAP_T2_CH14 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH15 : string;
  attribute REG_HBM_MAP_T2_CH15 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH2 : string;
  attribute REG_HBM_MAP_T2_CH2 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH3 : string;
  attribute REG_HBM_MAP_T2_CH3 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH4 : string;
  attribute REG_HBM_MAP_T2_CH4 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH5 : string;
  attribute REG_HBM_MAP_T2_CH5 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH6 : string;
  attribute REG_HBM_MAP_T2_CH6 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH7 : string;
  attribute REG_HBM_MAP_T2_CH7 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH8 : string;
  attribute REG_HBM_MAP_T2_CH8 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH9 : string;
  attribute REG_HBM_MAP_T2_CH9 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH0 : string;
  attribute REG_HBM_MAP_T3_CH0 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH1 : string;
  attribute REG_HBM_MAP_T3_CH1 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH10 : string;
  attribute REG_HBM_MAP_T3_CH10 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH11 : string;
  attribute REG_HBM_MAP_T3_CH11 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH12 : string;
  attribute REG_HBM_MAP_T3_CH12 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH13 : string;
  attribute REG_HBM_MAP_T3_CH13 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH14 : string;
  attribute REG_HBM_MAP_T3_CH14 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH15 : string;
  attribute REG_HBM_MAP_T3_CH15 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH2 : string;
  attribute REG_HBM_MAP_T3_CH2 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH3 : string;
  attribute REG_HBM_MAP_T3_CH3 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH4 : string;
  attribute REG_HBM_MAP_T3_CH4 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH5 : string;
  attribute REG_HBM_MAP_T3_CH5 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH6 : string;
  attribute REG_HBM_MAP_T3_CH6 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH7 : string;
  attribute REG_HBM_MAP_T3_CH7 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH8 : string;
  attribute REG_HBM_MAP_T3_CH8 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH9 : string;
  attribute REG_HBM_MAP_T3_CH9 of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_MODE_SELECT : string;
  attribute REG_MODE_SELECT of bd_d758_S00_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_OUTSTANDING_RD_TXN : string;
  attribute REG_OUTSTANDING_RD_TXN of bd_d758_S00_AXI_nmu_0_top_INST : label is "7'b1000000";
  attribute REG_OUTSTANDING_WR_TXN : string;
  attribute REG_OUTSTANDING_WR_TXN of bd_d758_S00_AXI_nmu_0_top_INST : label is "7'b1000000";
  attribute REG_PRIORITY : string;
  attribute REG_PRIORITY of bd_d758_S00_AXI_nmu_0_top_INST : label is "2'b00";
  attribute REG_RD_AXPROT_SEL : string;
  attribute REG_RD_AXPROT_SEL of bd_d758_S00_AXI_nmu_0_top_INST : label is "6'b000000";
  attribute REG_RD_RATE_CREDIT_DROP : string;
  attribute REG_RD_RATE_CREDIT_DROP of bd_d758_S00_AXI_nmu_0_top_INST : label is "10'b0000000100";
  attribute REG_RD_RATE_CREDIT_LIMIT : string;
  attribute REG_RD_RATE_CREDIT_LIMIT of bd_d758_S00_AXI_nmu_0_top_INST : label is "13'b0000100000000";
  attribute REG_RD_VCA_TOKEN0 : string;
  attribute REG_RD_VCA_TOKEN0 of bd_d758_S00_AXI_nmu_0_top_INST : label is "8'b00110011";
  attribute REG_RPOISON_TO_SLVERR : string;
  attribute REG_RPOISON_TO_SLVERR of bd_d758_S00_AXI_nmu_0_top_INST : label is "1'b0";
  attribute REG_RROB_RAM_SETTING : string;
  attribute REG_RROB_RAM_SETTING of bd_d758_S00_AXI_nmu_0_top_INST : label is "9'b000010010";
  attribute REG_SMID_SEL : string;
  attribute REG_SMID_SEL of bd_d758_S00_AXI_nmu_0_top_INST : label is "20'b00000000000000000000";
  attribute REG_SRC : string;
  attribute REG_SRC of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b000100000000";
  attribute REG_TBASE_AXI_TIMEOUT : string;
  attribute REG_TBASE_AXI_TIMEOUT of bd_d758_S00_AXI_nmu_0_top_INST : label is "3'b001";
  attribute REG_TBASE_MODE_RLIMIT_RD : string;
  attribute REG_TBASE_MODE_RLIMIT_RD of bd_d758_S00_AXI_nmu_0_top_INST : label is "3'b010";
  attribute REG_TBASE_MODE_RLIMIT_WR : string;
  attribute REG_TBASE_MODE_RLIMIT_WR of bd_d758_S00_AXI_nmu_0_top_INST : label is "3'b010";
  attribute REG_TBASE_TRK_TIMEOUT : string;
  attribute REG_TBASE_TRK_TIMEOUT of bd_d758_S00_AXI_nmu_0_top_INST : label is "3'b001";
  attribute REG_VC_MAP : string;
  attribute REG_VC_MAP of bd_d758_S00_AXI_nmu_0_top_INST : label is "12'b111110101000";
  attribute REG_WBUF_LAUNCH_SIZE : string;
  attribute REG_WBUF_LAUNCH_SIZE of bd_d758_S00_AXI_nmu_0_top_INST : label is "6'b010000";
  attribute REG_WBUF_RAM_SETTING : string;
  attribute REG_WBUF_RAM_SETTING of bd_d758_S00_AXI_nmu_0_top_INST : label is "9'b000010010";
  attribute REG_WR_AXPROT_SEL : string;
  attribute REG_WR_AXPROT_SEL of bd_d758_S00_AXI_nmu_0_top_INST : label is "6'b000000";
  attribute REG_WR_RATE_CREDIT_DROP : string;
  attribute REG_WR_RATE_CREDIT_DROP of bd_d758_S00_AXI_nmu_0_top_INST : label is "10'b0000000100";
  attribute REG_WR_RATE_CREDIT_LIMIT : string;
  attribute REG_WR_RATE_CREDIT_LIMIT of bd_d758_S00_AXI_nmu_0_top_INST : label is "13'b0000100000000";
  attribute REG_WR_VCA_TOKEN0 : string;
  attribute REG_WR_VCA_TOKEN0 of bd_d758_S00_AXI_nmu_0_top_INST : label is "8'b00010000";
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARREADY : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARREADY";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARVALID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARVALID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWREADY : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWREADY";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWVALID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWVALID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_BREADY : signal is "xilinx.com:interface:aximm:1.0 SAXI4 BREADY";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_BVALID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 BVALID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RREADY : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RREADY";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RVALID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RVALID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_WREADY : signal is "xilinx.com:interface:aximm:1.0 SAXI4 WREADY";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_WVALID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 WVALID";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_IN_NOC_CREDIT_RDY : signal is "xilinx.com:interface:npp:1.0 SNPP CREDIT_RDY";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_OUT_NOC_CREDIT_RDY : signal is "xilinx.com:interface:npp:1.0 MNPP CREDIT_RDY";
  attribute dont_touch : string;
  attribute dont_touch of NMU : signal is "true";
  attribute X_INTERFACE_INFO of aclk : signal is "xilinx.com:signal:clock:1.0 aclk aclk";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of aclk : signal is "XIL_INTERFACENAME aclk, ASSOCIATED_BUSIF SAXI4:SAXI_STREAM, FREQ_HZ 100000000, PHASE 0.000";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARADDR : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARADDR";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARBURST : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARBURST";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARCACHE : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARCACHE";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARLEN : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARLEN";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARLOCK : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARLOCK";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARPROT : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARPROT";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARQOS : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARQOS";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARREGION : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARREGION";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARSIZE : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARSIZE";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARUSER : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARUSER";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWADDR : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWADDR";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWBURST : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWBURST";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWCACHE : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWCACHE";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWLEN : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWLEN";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWLOCK : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWLOCK";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWPROT : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWPROT";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWQOS : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWQOS";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWREGION : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWREGION";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWSIZE : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWSIZE";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWUSER : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWUSER";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_BID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 BID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_BRESP : signal is "xilinx.com:interface:aximm:1.0 SAXI4 BRESP";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RDATA : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RDATA";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RLAST : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RLAST";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RRESP : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RRESP";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RUSER : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RUSER";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_WDATA : signal is "xilinx.com:interface:aximm:1.0 SAXI4 WDATA";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_WLAST : signal is "xilinx.com:interface:aximm:1.0 SAXI4 WLAST";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_WSTRB : signal is "xilinx.com:interface:aximm:1.0 SAXI4 WSTRB";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_WUSER : signal is "xilinx.com:interface:aximm:1.0 SAXI4 WUSER";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_IN_NOC_CREDIT_RETURN : signal is "xilinx.com:interface:npp:1.0 SNPP CREDIT_RETURN";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_IN_NOC_FLIT : signal is "xilinx.com:interface:npp:1.0 SNPP FLIT";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_IN_NOC_VALID : signal is "xilinx.com:interface:npp:1.0 SNPP VALID";
  attribute X_INTERFACE_PARAMETER of IF_NOC_NPP_IN_NOC_VALID : signal is "XIL_INTERFACENAME SNPP, IN_SYNTHESIS_HDL NO, CAN_DEBUG false";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_OUT_NOC_CREDIT_RETURN : signal is "xilinx.com:interface:npp:1.0 MNPP CREDIT_RETURN";
  attribute X_INTERFACE_PARAMETER of IF_NOC_NPP_OUT_NOC_CREDIT_RETURN : signal is "XIL_INTERFACENAME MNPP, IN_SYNTHESIS_HDL NO, CAN_DEBUG false";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_OUT_NOC_FLIT : signal is "xilinx.com:interface:npp:1.0 MNPP FLIT";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_OUT_NOC_VALID : signal is "xilinx.com:interface:npp:1.0 MNPP VALID";
begin
bd_d758_S00_AXI_nmu_0_top_INST: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0_top
     port map (
      AXI_IN => AXI_IN,
      IF_NOC_AXI_ARADDR(63 downto 0) => IF_NOC_AXI_ARADDR(63 downto 0),
      IF_NOC_AXI_ARBURST(1 downto 0) => IF_NOC_AXI_ARBURST(1 downto 0),
      IF_NOC_AXI_ARCACHE(3 downto 0) => IF_NOC_AXI_ARCACHE(3 downto 0),
      IF_NOC_AXI_ARID(15 downto 0) => IF_NOC_AXI_ARID(15 downto 0),
      IF_NOC_AXI_ARLEN(7 downto 0) => IF_NOC_AXI_ARLEN(7 downto 0),
      IF_NOC_AXI_ARLOCK(0) => IF_NOC_AXI_ARLOCK(0),
      IF_NOC_AXI_ARPROT(2 downto 0) => IF_NOC_AXI_ARPROT(2 downto 0),
      IF_NOC_AXI_ARQOS(3 downto 0) => IF_NOC_AXI_ARQOS(3 downto 0),
      IF_NOC_AXI_ARREADY => IF_NOC_AXI_ARREADY,
      IF_NOC_AXI_ARREGION(3 downto 0) => IF_NOC_AXI_ARREGION(3 downto 0),
      IF_NOC_AXI_ARSIZE(2 downto 0) => IF_NOC_AXI_ARSIZE(2 downto 0),
      IF_NOC_AXI_ARUSER(17 downto 0) => IF_NOC_AXI_ARUSER(17 downto 0),
      IF_NOC_AXI_ARVALID => IF_NOC_AXI_ARVALID,
      IF_NOC_AXI_AWADDR(63 downto 0) => IF_NOC_AXI_AWADDR(63 downto 0),
      IF_NOC_AXI_AWBURST(1 downto 0) => IF_NOC_AXI_AWBURST(1 downto 0),
      IF_NOC_AXI_AWCACHE(3 downto 0) => IF_NOC_AXI_AWCACHE(3 downto 0),
      IF_NOC_AXI_AWID(15 downto 0) => IF_NOC_AXI_AWID(15 downto 0),
      IF_NOC_AXI_AWLEN(7 downto 0) => IF_NOC_AXI_AWLEN(7 downto 0),
      IF_NOC_AXI_AWLOCK(0) => IF_NOC_AXI_AWLOCK(0),
      IF_NOC_AXI_AWPROT(2 downto 0) => IF_NOC_AXI_AWPROT(2 downto 0),
      IF_NOC_AXI_AWQOS(3 downto 0) => IF_NOC_AXI_AWQOS(3 downto 0),
      IF_NOC_AXI_AWREADY => IF_NOC_AXI_AWREADY,
      IF_NOC_AXI_AWREGION(3 downto 0) => IF_NOC_AXI_AWREGION(3 downto 0),
      IF_NOC_AXI_AWSIZE(2 downto 0) => IF_NOC_AXI_AWSIZE(2 downto 0),
      IF_NOC_AXI_AWUSER(17 downto 0) => IF_NOC_AXI_AWUSER(17 downto 0),
      IF_NOC_AXI_AWVALID => IF_NOC_AXI_AWVALID,
      IF_NOC_AXI_BID(15 downto 0) => IF_NOC_AXI_BID(15 downto 0),
      IF_NOC_AXI_BREADY => IF_NOC_AXI_BREADY,
      IF_NOC_AXI_BRESP(1 downto 0) => IF_NOC_AXI_BRESP(1 downto 0),
      IF_NOC_AXI_BVALID => IF_NOC_AXI_BVALID,
      IF_NOC_AXI_RDATA(127 downto 0) => IF_NOC_AXI_RDATA(127 downto 0),
      IF_NOC_AXI_RID(15 downto 0) => IF_NOC_AXI_RID(15 downto 0),
      IF_NOC_AXI_RLAST(0) => IF_NOC_AXI_RLAST(0),
      IF_NOC_AXI_RREADY => IF_NOC_AXI_RREADY,
      IF_NOC_AXI_RRESP(1 downto 0) => IF_NOC_AXI_RRESP(1 downto 0),
      IF_NOC_AXI_RUSER(16 downto 0) => IF_NOC_AXI_RUSER(16 downto 0),
      IF_NOC_AXI_RVALID => IF_NOC_AXI_RVALID,
      IF_NOC_AXI_WDATA(127 downto 0) => IF_NOC_AXI_WDATA(127 downto 0),
      IF_NOC_AXI_WLAST(0) => IF_NOC_AXI_WLAST(0),
      IF_NOC_AXI_WREADY => IF_NOC_AXI_WREADY,
      IF_NOC_AXI_WSTRB(15 downto 0) => IF_NOC_AXI_WSTRB(15 downto 0),
      IF_NOC_AXI_WUSER(16 downto 0) => IF_NOC_AXI_WUSER(16 downto 0),
      IF_NOC_AXI_WVALID => IF_NOC_AXI_WVALID,
      IF_NOC_NPP_IN_NOC_CREDIT_RDY => IF_NOC_NPP_IN_NOC_CREDIT_RDY,
      IF_NOC_NPP_IN_NOC_CREDIT_RETURN(7 downto 0) => IF_NOC_NPP_IN_NOC_CREDIT_RETURN(7 downto 0),
      IF_NOC_NPP_IN_NOC_FLIT(181 downto 0) => IF_NOC_NPP_IN_NOC_FLIT(181 downto 0),
      IF_NOC_NPP_IN_NOC_VALID(7 downto 0) => IF_NOC_NPP_IN_NOC_VALID(7 downto 0),
      IF_NOC_NPP_OUT_NOC_CREDIT_RDY => IF_NOC_NPP_OUT_NOC_CREDIT_RDY,
      IF_NOC_NPP_OUT_NOC_CREDIT_RETURN(7 downto 0) => IF_NOC_NPP_OUT_NOC_CREDIT_RETURN(7 downto 0),
      IF_NOC_NPP_OUT_NOC_FLIT(181 downto 0) => IF_NOC_NPP_OUT_NOC_FLIT(181 downto 0),
      IF_NOC_NPP_OUT_NOC_VALID(7 downto 0) => IF_NOC_NPP_OUT_NOC_VALID(7 downto 0),
      NMU => NMU,
      NMU_RD_DEST_MODE => NMU_RD_DEST_MODE,
      NMU_RD_USR_DST(11 downto 0) => NMU_RD_USR_DST(11 downto 0),
      NMU_WR_DEST_MODE => NMU_WR_DEST_MODE,
      NMU_WR_USR_DST(11 downto 0) => NMU_WR_USR_DST(11 downto 0),
      aclk => aclk
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0 is
  port (
    IF_NOC_AXI_WVALID : in STD_LOGIC;
    IF_NOC_AXI_WREADY : out STD_LOGIC;
    IF_NOC_AXI_WLAST : in STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_AWID : in STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_WDATA : in STD_LOGIC_VECTOR ( 127 downto 0 );
    IF_NOC_AXI_WSTRB : in STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_ARREADY : out STD_LOGIC;
    IF_NOC_AXI_AWREADY : out STD_LOGIC;
    IF_NOC_AXI_BID : out STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_BRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_BVALID : out STD_LOGIC;
    IF_NOC_AXI_RDATA : out STD_LOGIC_VECTOR ( 127 downto 0 );
    IF_NOC_AXI_RID : out STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_RLAST : out STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_RRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_RUSER : out STD_LOGIC_VECTOR ( 16 downto 0 );
    IF_NOC_AXI_RVALID : out STD_LOGIC;
    IF_NOC_AXI_ARADDR : in STD_LOGIC_VECTOR ( 63 downto 0 );
    IF_NOC_AXI_ARBURST : in STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_ARCACHE : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_ARID : in STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_ARLEN : in STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_AXI_ARLOCK : in STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_ARPROT : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_ARQOS : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_ARREGION : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_ARSIZE : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_ARUSER : in STD_LOGIC_VECTOR ( 17 downto 0 );
    IF_NOC_AXI_ARVALID : in STD_LOGIC;
    IF_NOC_AXI_AWADDR : in STD_LOGIC_VECTOR ( 63 downto 0 );
    IF_NOC_AXI_AWBURST : in STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_AWCACHE : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_AWLEN : in STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_AXI_AWLOCK : in STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_AWPROT : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_AWQOS : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_AWREGION : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_AWSIZE : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_AWUSER : in STD_LOGIC_VECTOR ( 17 downto 0 );
    IF_NOC_AXI_AWVALID : in STD_LOGIC;
    IF_NOC_AXI_BREADY : in STD_LOGIC;
    IF_NOC_AXI_RREADY : in STD_LOGIC;
    IF_NOC_AXI_WUSER : in STD_LOGIC_VECTOR ( 16 downto 0 );
    NMU_RD_DEST_MODE : in STD_LOGIC;
    NMU_WR_DEST_MODE : in STD_LOGIC;
    IF_NOC_NPP_IN_NOC_CREDIT_RETURN : out STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_NPP_OUT_NOC_CREDIT_RDY : out STD_LOGIC;
    IF_NOC_NPP_OUT_NOC_FLIT : out STD_LOGIC_VECTOR ( 181 downto 0 );
    IF_NOC_NPP_OUT_NOC_VALID : out STD_LOGIC_VECTOR ( 7 downto 0 );
    aclk : in STD_LOGIC;
    IF_NOC_NPP_IN_NOC_CREDIT_RDY : in STD_LOGIC;
    IF_NOC_NPP_IN_NOC_FLIT : in STD_LOGIC_VECTOR ( 181 downto 0 );
    IF_NOC_NPP_IN_NOC_VALID : in STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_NPP_OUT_NOC_CREDIT_RETURN : in STD_LOGIC_VECTOR ( 7 downto 0 );
    NMU : out STD_LOGIC;
    AXI_IN : in STD_LOGIC;
    NMU_WR_USR_DST : in STD_LOGIC_VECTOR ( 11 downto 0 );
    NMU_RD_USR_DST : in STD_LOGIC_VECTOR ( 11 downto 0 )
  );
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0 : entity is "noc_nmu_0,noc_nmu_v1_0_4_0,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0 : entity is "yes";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0 : entity is "noc_nmu_v1_0_4_0,Vivado 2018.1.0";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0 is
  attribute REG_ADDR_DST0 : string;
  attribute REG_ADDR_DST0 of bd_d758_S01_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST1 : string;
  attribute REG_ADDR_DST1 of bd_d758_S01_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST10 : string;
  attribute REG_ADDR_DST10 of bd_d758_S01_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST11 : string;
  attribute REG_ADDR_DST11 of bd_d758_S01_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST12 : string;
  attribute REG_ADDR_DST12 of bd_d758_S01_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST13 : string;
  attribute REG_ADDR_DST13 of bd_d758_S01_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST14 : string;
  attribute REG_ADDR_DST14 of bd_d758_S01_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST15 : string;
  attribute REG_ADDR_DST15 of bd_d758_S01_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST2 : string;
  attribute REG_ADDR_DST2 of bd_d758_S01_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST3 : string;
  attribute REG_ADDR_DST3 of bd_d758_S01_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST4 : string;
  attribute REG_ADDR_DST4 of bd_d758_S01_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST5 : string;
  attribute REG_ADDR_DST5 of bd_d758_S01_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST6 : string;
  attribute REG_ADDR_DST6 of bd_d758_S01_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST7 : string;
  attribute REG_ADDR_DST7 of bd_d758_S01_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST8 : string;
  attribute REG_ADDR_DST8 of bd_d758_S01_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST9 : string;
  attribute REG_ADDR_DST9 of bd_d758_S01_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_ENABLE : string;
  attribute REG_ADDR_ENABLE of bd_d758_S01_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_MADDR0 : string;
  attribute REG_ADDR_MADDR0 of bd_d758_S01_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR1 : string;
  attribute REG_ADDR_MADDR1 of bd_d758_S01_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR10 : string;
  attribute REG_ADDR_MADDR10 of bd_d758_S01_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR11 : string;
  attribute REG_ADDR_MADDR11 of bd_d758_S01_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR12 : string;
  attribute REG_ADDR_MADDR12 of bd_d758_S01_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR13 : string;
  attribute REG_ADDR_MADDR13 of bd_d758_S01_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR14 : string;
  attribute REG_ADDR_MADDR14 of bd_d758_S01_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR15 : string;
  attribute REG_ADDR_MADDR15 of bd_d758_S01_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR2 : string;
  attribute REG_ADDR_MADDR2 of bd_d758_S01_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR3 : string;
  attribute REG_ADDR_MADDR3 of bd_d758_S01_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR4 : string;
  attribute REG_ADDR_MADDR4 of bd_d758_S01_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR5 : string;
  attribute REG_ADDR_MADDR5 of bd_d758_S01_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR6 : string;
  attribute REG_ADDR_MADDR6 of bd_d758_S01_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR7 : string;
  attribute REG_ADDR_MADDR7 of bd_d758_S01_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR8 : string;
  attribute REG_ADDR_MADDR8 of bd_d758_S01_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR9 : string;
  attribute REG_ADDR_MADDR9 of bd_d758_S01_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK0 : string;
  attribute REG_ADDR_MASK0 of bd_d758_S01_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK1 : string;
  attribute REG_ADDR_MASK1 of bd_d758_S01_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK10 : string;
  attribute REG_ADDR_MASK10 of bd_d758_S01_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK11 : string;
  attribute REG_ADDR_MASK11 of bd_d758_S01_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK12 : string;
  attribute REG_ADDR_MASK12 of bd_d758_S01_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK13 : string;
  attribute REG_ADDR_MASK13 of bd_d758_S01_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK14 : string;
  attribute REG_ADDR_MASK14 of bd_d758_S01_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK15 : string;
  attribute REG_ADDR_MASK15 of bd_d758_S01_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK2 : string;
  attribute REG_ADDR_MASK2 of bd_d758_S01_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK3 : string;
  attribute REG_ADDR_MASK3 of bd_d758_S01_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK4 : string;
  attribute REG_ADDR_MASK4 of bd_d758_S01_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK5 : string;
  attribute REG_ADDR_MASK5 of bd_d758_S01_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK6 : string;
  attribute REG_ADDR_MASK6 of bd_d758_S01_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK7 : string;
  attribute REG_ADDR_MASK7 of bd_d758_S01_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK8 : string;
  attribute REG_ADDR_MASK8 of bd_d758_S01_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK9 : string;
  attribute REG_ADDR_MASK9 of bd_d758_S01_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_REMAP : string;
  attribute REG_ADDR_REMAP of bd_d758_S01_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_RPADDR0 : string;
  attribute REG_ADDR_RPADDR0 of bd_d758_S01_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR1 : string;
  attribute REG_ADDR_RPADDR1 of bd_d758_S01_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR10 : string;
  attribute REG_ADDR_RPADDR10 of bd_d758_S01_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR11 : string;
  attribute REG_ADDR_RPADDR11 of bd_d758_S01_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR12 : string;
  attribute REG_ADDR_RPADDR12 of bd_d758_S01_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR13 : string;
  attribute REG_ADDR_RPADDR13 of bd_d758_S01_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR14 : string;
  attribute REG_ADDR_RPADDR14 of bd_d758_S01_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR15 : string;
  attribute REG_ADDR_RPADDR15 of bd_d758_S01_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR2 : string;
  attribute REG_ADDR_RPADDR2 of bd_d758_S01_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR3 : string;
  attribute REG_ADDR_RPADDR3 of bd_d758_S01_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR4 : string;
  attribute REG_ADDR_RPADDR4 of bd_d758_S01_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR5 : string;
  attribute REG_ADDR_RPADDR5 of bd_d758_S01_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR6 : string;
  attribute REG_ADDR_RPADDR6 of bd_d758_S01_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR7 : string;
  attribute REG_ADDR_RPADDR7 of bd_d758_S01_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR8 : string;
  attribute REG_ADDR_RPADDR8 of bd_d758_S01_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR9 : string;
  attribute REG_ADDR_RPADDR9 of bd_d758_S01_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADR_MAP_CPM : string;
  attribute REG_ADR_MAP_CPM of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_FPD_AFI_0 : string;
  attribute REG_ADR_MAP_FPD_AFI_0 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_FPD_AFI_1 : string;
  attribute REG_ADR_MAP_FPD_AFI_1 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_LPD_AFI_FS : string;
  attribute REG_ADR_MAP_LPD_AFI_FS of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_0 : string;
  attribute REG_ADR_MAP_ME_ARRAY_0 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_1 : string;
  attribute REG_ADR_MAP_ME_ARRAY_1 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_2 : string;
  attribute REG_ADR_MAP_ME_ARRAY_2 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_3 : string;
  attribute REG_ADR_MAP_ME_ARRAY_3 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_PCIE : string;
  attribute REG_ADR_MAP_PCIE of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_PMC : string;
  attribute REG_ADR_MAP_PMC of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_0 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_0 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_1 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_1 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_2 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_2 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_3 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_3 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_QSPI : string;
  attribute REG_ADR_MAP_QSPI of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_STM_GIC : string;
  attribute REG_ADR_MAP_STM_GIC of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_XPDS : string;
  attribute REG_ADR_MAP_XPDS of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_AXI_NON_MOD_DISABLE : string;
  attribute REG_AXI_NON_MOD_DISABLE of bd_d758_S01_AXI_nmu_0_top_INST : label is "1'b0";
  attribute REG_AXI_PAR_CHK : string;
  attribute REG_AXI_PAR_CHK of bd_d758_S01_AXI_nmu_0_top_INST : label is "2'b00";
  attribute REG_CHOPSIZE : string;
  attribute REG_CHOPSIZE of bd_d758_S01_AXI_nmu_0_top_INST : label is "4'b1010";
  attribute REG_DDR_ADR_MAP0 : string;
  attribute REG_DDR_ADR_MAP0 of bd_d758_S01_AXI_nmu_0_top_INST : label is "15'b110010010010010";
  attribute REG_DDR_ADR_MAP1 : string;
  attribute REG_DDR_ADR_MAP1 of bd_d758_S01_AXI_nmu_0_top_INST : label is "15'b010001000001000";
  attribute REG_DDR_ADR_MAP2 : string;
  attribute REG_DDR_ADR_MAP2 of bd_d758_S01_AXI_nmu_0_top_INST : label is "15'b001111111111111";
  attribute REG_DDR_ADR_MAP3 : string;
  attribute REG_DDR_ADR_MAP3 of bd_d758_S01_AXI_nmu_0_top_INST : label is "15'b010001000001000";
  attribute REG_DDR_ADR_MAP4 : string;
  attribute REG_DDR_ADR_MAP4 of bd_d758_S01_AXI_nmu_0_top_INST : label is "15'b001111111111111";
  attribute REG_DDR_ADR_MAP5 : string;
  attribute REG_DDR_ADR_MAP5 of bd_d758_S01_AXI_nmu_0_top_INST : label is "15'b001111111111111";
  attribute REG_DDR_ADR_MAP6 : string;
  attribute REG_DDR_ADR_MAP6 of bd_d758_S01_AXI_nmu_0_top_INST : label is "15'b001111111111111";
  attribute REG_DDR_DST_MAP0 : string;
  attribute REG_DDR_DST_MAP0 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b001000000000";
  attribute REG_DDR_DST_MAP1 : string;
  attribute REG_DDR_DST_MAP1 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b001001000000";
  attribute REG_DDR_DST_MAP2 : string;
  attribute REG_DDR_DST_MAP2 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b001010000000";
  attribute REG_DDR_DST_MAP3 : string;
  attribute REG_DDR_DST_MAP3 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_DDR_DST_MAP4 : string;
  attribute REG_DDR_DST_MAP4 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_DDR_DST_MAP5 : string;
  attribute REG_DDR_DST_MAP5 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_DDR_DST_MAP6 : string;
  attribute REG_DDR_DST_MAP6 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_DDR_DST_MAP7 : string;
  attribute REG_DDR_DST_MAP7 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_DWIDTH : string;
  attribute REG_DWIDTH of bd_d758_S01_AXI_nmu_0_top_INST : label is "3'b100";
  attribute REG_ECC_CHK_EN : string;
  attribute REG_ECC_CHK_EN of bd_d758_S01_AXI_nmu_0_top_INST : label is "1'b1";
  attribute REG_HBM_MAP_T0_CH0 : string;
  attribute REG_HBM_MAP_T0_CH0 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH1 : string;
  attribute REG_HBM_MAP_T0_CH1 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH10 : string;
  attribute REG_HBM_MAP_T0_CH10 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH11 : string;
  attribute REG_HBM_MAP_T0_CH11 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH12 : string;
  attribute REG_HBM_MAP_T0_CH12 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH13 : string;
  attribute REG_HBM_MAP_T0_CH13 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH14 : string;
  attribute REG_HBM_MAP_T0_CH14 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH15 : string;
  attribute REG_HBM_MAP_T0_CH15 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH2 : string;
  attribute REG_HBM_MAP_T0_CH2 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH3 : string;
  attribute REG_HBM_MAP_T0_CH3 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH4 : string;
  attribute REG_HBM_MAP_T0_CH4 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH5 : string;
  attribute REG_HBM_MAP_T0_CH5 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH6 : string;
  attribute REG_HBM_MAP_T0_CH6 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH7 : string;
  attribute REG_HBM_MAP_T0_CH7 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH8 : string;
  attribute REG_HBM_MAP_T0_CH8 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH9 : string;
  attribute REG_HBM_MAP_T0_CH9 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH0 : string;
  attribute REG_HBM_MAP_T1_CH0 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH1 : string;
  attribute REG_HBM_MAP_T1_CH1 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH10 : string;
  attribute REG_HBM_MAP_T1_CH10 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH11 : string;
  attribute REG_HBM_MAP_T1_CH11 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH12 : string;
  attribute REG_HBM_MAP_T1_CH12 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH13 : string;
  attribute REG_HBM_MAP_T1_CH13 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH14 : string;
  attribute REG_HBM_MAP_T1_CH14 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH15 : string;
  attribute REG_HBM_MAP_T1_CH15 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH2 : string;
  attribute REG_HBM_MAP_T1_CH2 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH3 : string;
  attribute REG_HBM_MAP_T1_CH3 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH4 : string;
  attribute REG_HBM_MAP_T1_CH4 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH5 : string;
  attribute REG_HBM_MAP_T1_CH5 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH6 : string;
  attribute REG_HBM_MAP_T1_CH6 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH7 : string;
  attribute REG_HBM_MAP_T1_CH7 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH8 : string;
  attribute REG_HBM_MAP_T1_CH8 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH9 : string;
  attribute REG_HBM_MAP_T1_CH9 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH0 : string;
  attribute REG_HBM_MAP_T2_CH0 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH1 : string;
  attribute REG_HBM_MAP_T2_CH1 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH10 : string;
  attribute REG_HBM_MAP_T2_CH10 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH11 : string;
  attribute REG_HBM_MAP_T2_CH11 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH12 : string;
  attribute REG_HBM_MAP_T2_CH12 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH13 : string;
  attribute REG_HBM_MAP_T2_CH13 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH14 : string;
  attribute REG_HBM_MAP_T2_CH14 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH15 : string;
  attribute REG_HBM_MAP_T2_CH15 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH2 : string;
  attribute REG_HBM_MAP_T2_CH2 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH3 : string;
  attribute REG_HBM_MAP_T2_CH3 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH4 : string;
  attribute REG_HBM_MAP_T2_CH4 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH5 : string;
  attribute REG_HBM_MAP_T2_CH5 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH6 : string;
  attribute REG_HBM_MAP_T2_CH6 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH7 : string;
  attribute REG_HBM_MAP_T2_CH7 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH8 : string;
  attribute REG_HBM_MAP_T2_CH8 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH9 : string;
  attribute REG_HBM_MAP_T2_CH9 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH0 : string;
  attribute REG_HBM_MAP_T3_CH0 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH1 : string;
  attribute REG_HBM_MAP_T3_CH1 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH10 : string;
  attribute REG_HBM_MAP_T3_CH10 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH11 : string;
  attribute REG_HBM_MAP_T3_CH11 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH12 : string;
  attribute REG_HBM_MAP_T3_CH12 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH13 : string;
  attribute REG_HBM_MAP_T3_CH13 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH14 : string;
  attribute REG_HBM_MAP_T3_CH14 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH15 : string;
  attribute REG_HBM_MAP_T3_CH15 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH2 : string;
  attribute REG_HBM_MAP_T3_CH2 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH3 : string;
  attribute REG_HBM_MAP_T3_CH3 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH4 : string;
  attribute REG_HBM_MAP_T3_CH4 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH5 : string;
  attribute REG_HBM_MAP_T3_CH5 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH6 : string;
  attribute REG_HBM_MAP_T3_CH6 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH7 : string;
  attribute REG_HBM_MAP_T3_CH7 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH8 : string;
  attribute REG_HBM_MAP_T3_CH8 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH9 : string;
  attribute REG_HBM_MAP_T3_CH9 of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_MODE_SELECT : string;
  attribute REG_MODE_SELECT of bd_d758_S01_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_OUTSTANDING_RD_TXN : string;
  attribute REG_OUTSTANDING_RD_TXN of bd_d758_S01_AXI_nmu_0_top_INST : label is "7'b1000000";
  attribute REG_OUTSTANDING_WR_TXN : string;
  attribute REG_OUTSTANDING_WR_TXN of bd_d758_S01_AXI_nmu_0_top_INST : label is "7'b1000000";
  attribute REG_PRIORITY : string;
  attribute REG_PRIORITY of bd_d758_S01_AXI_nmu_0_top_INST : label is "2'b00";
  attribute REG_RD_AXPROT_SEL : string;
  attribute REG_RD_AXPROT_SEL of bd_d758_S01_AXI_nmu_0_top_INST : label is "6'b000000";
  attribute REG_RD_RATE_CREDIT_DROP : string;
  attribute REG_RD_RATE_CREDIT_DROP of bd_d758_S01_AXI_nmu_0_top_INST : label is "10'b0000000100";
  attribute REG_RD_RATE_CREDIT_LIMIT : string;
  attribute REG_RD_RATE_CREDIT_LIMIT of bd_d758_S01_AXI_nmu_0_top_INST : label is "13'b0000100000000";
  attribute REG_RD_VCA_TOKEN0 : string;
  attribute REG_RD_VCA_TOKEN0 of bd_d758_S01_AXI_nmu_0_top_INST : label is "8'b00110011";
  attribute REG_RPOISON_TO_SLVERR : string;
  attribute REG_RPOISON_TO_SLVERR of bd_d758_S01_AXI_nmu_0_top_INST : label is "1'b0";
  attribute REG_RROB_RAM_SETTING : string;
  attribute REG_RROB_RAM_SETTING of bd_d758_S01_AXI_nmu_0_top_INST : label is "9'b000010010";
  attribute REG_SMID_SEL : string;
  attribute REG_SMID_SEL of bd_d758_S01_AXI_nmu_0_top_INST : label is "20'b00000000000000000000";
  attribute REG_SRC : string;
  attribute REG_SRC of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b000101000000";
  attribute REG_TBASE_AXI_TIMEOUT : string;
  attribute REG_TBASE_AXI_TIMEOUT of bd_d758_S01_AXI_nmu_0_top_INST : label is "3'b001";
  attribute REG_TBASE_MODE_RLIMIT_RD : string;
  attribute REG_TBASE_MODE_RLIMIT_RD of bd_d758_S01_AXI_nmu_0_top_INST : label is "3'b010";
  attribute REG_TBASE_MODE_RLIMIT_WR : string;
  attribute REG_TBASE_MODE_RLIMIT_WR of bd_d758_S01_AXI_nmu_0_top_INST : label is "3'b010";
  attribute REG_TBASE_TRK_TIMEOUT : string;
  attribute REG_TBASE_TRK_TIMEOUT of bd_d758_S01_AXI_nmu_0_top_INST : label is "3'b001";
  attribute REG_VC_MAP : string;
  attribute REG_VC_MAP of bd_d758_S01_AXI_nmu_0_top_INST : label is "12'b111110101000";
  attribute REG_WBUF_LAUNCH_SIZE : string;
  attribute REG_WBUF_LAUNCH_SIZE of bd_d758_S01_AXI_nmu_0_top_INST : label is "6'b010000";
  attribute REG_WBUF_RAM_SETTING : string;
  attribute REG_WBUF_RAM_SETTING of bd_d758_S01_AXI_nmu_0_top_INST : label is "9'b000010010";
  attribute REG_WR_AXPROT_SEL : string;
  attribute REG_WR_AXPROT_SEL of bd_d758_S01_AXI_nmu_0_top_INST : label is "6'b000000";
  attribute REG_WR_RATE_CREDIT_DROP : string;
  attribute REG_WR_RATE_CREDIT_DROP of bd_d758_S01_AXI_nmu_0_top_INST : label is "10'b0000000100";
  attribute REG_WR_RATE_CREDIT_LIMIT : string;
  attribute REG_WR_RATE_CREDIT_LIMIT of bd_d758_S01_AXI_nmu_0_top_INST : label is "13'b0000100000000";
  attribute REG_WR_VCA_TOKEN0 : string;
  attribute REG_WR_VCA_TOKEN0 of bd_d758_S01_AXI_nmu_0_top_INST : label is "8'b00010000";
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARREADY : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARREADY";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARVALID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARVALID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWREADY : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWREADY";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWVALID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWVALID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_BREADY : signal is "xilinx.com:interface:aximm:1.0 SAXI4 BREADY";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_BVALID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 BVALID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RREADY : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RREADY";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RVALID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RVALID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_WREADY : signal is "xilinx.com:interface:aximm:1.0 SAXI4 WREADY";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_WVALID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 WVALID";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_IN_NOC_CREDIT_RDY : signal is "xilinx.com:interface:npp:1.0 SNPP CREDIT_RDY";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_OUT_NOC_CREDIT_RDY : signal is "xilinx.com:interface:npp:1.0 MNPP CREDIT_RDY";
  attribute dont_touch : string;
  attribute dont_touch of NMU : signal is "true";
  attribute X_INTERFACE_INFO of aclk : signal is "xilinx.com:signal:clock:1.0 aclk aclk";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of aclk : signal is "XIL_INTERFACENAME aclk, ASSOCIATED_BUSIF SAXI4:SAXI_STREAM, FREQ_HZ 100000000, PHASE 0.000";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARADDR : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARADDR";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARBURST : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARBURST";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARCACHE : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARCACHE";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARLEN : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARLEN";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARLOCK : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARLOCK";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARPROT : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARPROT";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARQOS : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARQOS";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARREGION : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARREGION";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARSIZE : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARSIZE";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARUSER : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARUSER";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWADDR : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWADDR";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWBURST : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWBURST";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWCACHE : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWCACHE";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWLEN : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWLEN";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWLOCK : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWLOCK";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWPROT : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWPROT";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWQOS : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWQOS";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWREGION : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWREGION";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWSIZE : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWSIZE";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWUSER : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWUSER";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_BID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 BID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_BRESP : signal is "xilinx.com:interface:aximm:1.0 SAXI4 BRESP";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RDATA : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RDATA";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RLAST : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RLAST";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RRESP : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RRESP";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RUSER : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RUSER";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_WDATA : signal is "xilinx.com:interface:aximm:1.0 SAXI4 WDATA";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_WLAST : signal is "xilinx.com:interface:aximm:1.0 SAXI4 WLAST";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_WSTRB : signal is "xilinx.com:interface:aximm:1.0 SAXI4 WSTRB";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_WUSER : signal is "xilinx.com:interface:aximm:1.0 SAXI4 WUSER";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_IN_NOC_CREDIT_RETURN : signal is "xilinx.com:interface:npp:1.0 SNPP CREDIT_RETURN";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_IN_NOC_FLIT : signal is "xilinx.com:interface:npp:1.0 SNPP FLIT";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_IN_NOC_VALID : signal is "xilinx.com:interface:npp:1.0 SNPP VALID";
  attribute X_INTERFACE_PARAMETER of IF_NOC_NPP_IN_NOC_VALID : signal is "XIL_INTERFACENAME SNPP, IN_SYNTHESIS_HDL NO, CAN_DEBUG false";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_OUT_NOC_CREDIT_RETURN : signal is "xilinx.com:interface:npp:1.0 MNPP CREDIT_RETURN";
  attribute X_INTERFACE_PARAMETER of IF_NOC_NPP_OUT_NOC_CREDIT_RETURN : signal is "XIL_INTERFACENAME MNPP, IN_SYNTHESIS_HDL NO, CAN_DEBUG false";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_OUT_NOC_FLIT : signal is "xilinx.com:interface:npp:1.0 MNPP FLIT";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_OUT_NOC_VALID : signal is "xilinx.com:interface:npp:1.0 MNPP VALID";
begin
bd_d758_S01_AXI_nmu_0_top_INST: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0_top
     port map (
      AXI_IN => AXI_IN,
      IF_NOC_AXI_ARADDR(63 downto 0) => IF_NOC_AXI_ARADDR(63 downto 0),
      IF_NOC_AXI_ARBURST(1 downto 0) => IF_NOC_AXI_ARBURST(1 downto 0),
      IF_NOC_AXI_ARCACHE(3 downto 0) => IF_NOC_AXI_ARCACHE(3 downto 0),
      IF_NOC_AXI_ARID(15 downto 0) => IF_NOC_AXI_ARID(15 downto 0),
      IF_NOC_AXI_ARLEN(7 downto 0) => IF_NOC_AXI_ARLEN(7 downto 0),
      IF_NOC_AXI_ARLOCK(0) => IF_NOC_AXI_ARLOCK(0),
      IF_NOC_AXI_ARPROT(2 downto 0) => IF_NOC_AXI_ARPROT(2 downto 0),
      IF_NOC_AXI_ARQOS(3 downto 0) => IF_NOC_AXI_ARQOS(3 downto 0),
      IF_NOC_AXI_ARREADY => IF_NOC_AXI_ARREADY,
      IF_NOC_AXI_ARREGION(3 downto 0) => IF_NOC_AXI_ARREGION(3 downto 0),
      IF_NOC_AXI_ARSIZE(2 downto 0) => IF_NOC_AXI_ARSIZE(2 downto 0),
      IF_NOC_AXI_ARUSER(17 downto 0) => IF_NOC_AXI_ARUSER(17 downto 0),
      IF_NOC_AXI_ARVALID => IF_NOC_AXI_ARVALID,
      IF_NOC_AXI_AWADDR(63 downto 0) => IF_NOC_AXI_AWADDR(63 downto 0),
      IF_NOC_AXI_AWBURST(1 downto 0) => IF_NOC_AXI_AWBURST(1 downto 0),
      IF_NOC_AXI_AWCACHE(3 downto 0) => IF_NOC_AXI_AWCACHE(3 downto 0),
      IF_NOC_AXI_AWID(15 downto 0) => IF_NOC_AXI_AWID(15 downto 0),
      IF_NOC_AXI_AWLEN(7 downto 0) => IF_NOC_AXI_AWLEN(7 downto 0),
      IF_NOC_AXI_AWLOCK(0) => IF_NOC_AXI_AWLOCK(0),
      IF_NOC_AXI_AWPROT(2 downto 0) => IF_NOC_AXI_AWPROT(2 downto 0),
      IF_NOC_AXI_AWQOS(3 downto 0) => IF_NOC_AXI_AWQOS(3 downto 0),
      IF_NOC_AXI_AWREADY => IF_NOC_AXI_AWREADY,
      IF_NOC_AXI_AWREGION(3 downto 0) => IF_NOC_AXI_AWREGION(3 downto 0),
      IF_NOC_AXI_AWSIZE(2 downto 0) => IF_NOC_AXI_AWSIZE(2 downto 0),
      IF_NOC_AXI_AWUSER(17 downto 0) => IF_NOC_AXI_AWUSER(17 downto 0),
      IF_NOC_AXI_AWVALID => IF_NOC_AXI_AWVALID,
      IF_NOC_AXI_BID(15 downto 0) => IF_NOC_AXI_BID(15 downto 0),
      IF_NOC_AXI_BREADY => IF_NOC_AXI_BREADY,
      IF_NOC_AXI_BRESP(1 downto 0) => IF_NOC_AXI_BRESP(1 downto 0),
      IF_NOC_AXI_BVALID => IF_NOC_AXI_BVALID,
      IF_NOC_AXI_RDATA(127 downto 0) => IF_NOC_AXI_RDATA(127 downto 0),
      IF_NOC_AXI_RID(15 downto 0) => IF_NOC_AXI_RID(15 downto 0),
      IF_NOC_AXI_RLAST(0) => IF_NOC_AXI_RLAST(0),
      IF_NOC_AXI_RREADY => IF_NOC_AXI_RREADY,
      IF_NOC_AXI_RRESP(1 downto 0) => IF_NOC_AXI_RRESP(1 downto 0),
      IF_NOC_AXI_RUSER(16 downto 0) => IF_NOC_AXI_RUSER(16 downto 0),
      IF_NOC_AXI_RVALID => IF_NOC_AXI_RVALID,
      IF_NOC_AXI_WDATA(127 downto 0) => IF_NOC_AXI_WDATA(127 downto 0),
      IF_NOC_AXI_WLAST(0) => IF_NOC_AXI_WLAST(0),
      IF_NOC_AXI_WREADY => IF_NOC_AXI_WREADY,
      IF_NOC_AXI_WSTRB(15 downto 0) => IF_NOC_AXI_WSTRB(15 downto 0),
      IF_NOC_AXI_WUSER(16 downto 0) => IF_NOC_AXI_WUSER(16 downto 0),
      IF_NOC_AXI_WVALID => IF_NOC_AXI_WVALID,
      IF_NOC_NPP_IN_NOC_CREDIT_RDY => IF_NOC_NPP_IN_NOC_CREDIT_RDY,
      IF_NOC_NPP_IN_NOC_CREDIT_RETURN(7 downto 0) => IF_NOC_NPP_IN_NOC_CREDIT_RETURN(7 downto 0),
      IF_NOC_NPP_IN_NOC_FLIT(181 downto 0) => IF_NOC_NPP_IN_NOC_FLIT(181 downto 0),
      IF_NOC_NPP_IN_NOC_VALID(7 downto 0) => IF_NOC_NPP_IN_NOC_VALID(7 downto 0),
      IF_NOC_NPP_OUT_NOC_CREDIT_RDY => IF_NOC_NPP_OUT_NOC_CREDIT_RDY,
      IF_NOC_NPP_OUT_NOC_CREDIT_RETURN(7 downto 0) => IF_NOC_NPP_OUT_NOC_CREDIT_RETURN(7 downto 0),
      IF_NOC_NPP_OUT_NOC_FLIT(181 downto 0) => IF_NOC_NPP_OUT_NOC_FLIT(181 downto 0),
      IF_NOC_NPP_OUT_NOC_VALID(7 downto 0) => IF_NOC_NPP_OUT_NOC_VALID(7 downto 0),
      NMU => NMU,
      NMU_RD_DEST_MODE => NMU_RD_DEST_MODE,
      NMU_RD_USR_DST(11 downto 0) => NMU_RD_USR_DST(11 downto 0),
      NMU_WR_DEST_MODE => NMU_WR_DEST_MODE,
      NMU_WR_USR_DST(11 downto 0) => NMU_WR_USR_DST(11 downto 0),
      aclk => aclk
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0 is
  port (
    IF_NOC_AXI_WVALID : in STD_LOGIC;
    IF_NOC_AXI_WREADY : out STD_LOGIC;
    IF_NOC_AXI_WLAST : in STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_AWID : in STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_WDATA : in STD_LOGIC_VECTOR ( 127 downto 0 );
    IF_NOC_AXI_WSTRB : in STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_ARREADY : out STD_LOGIC;
    IF_NOC_AXI_AWREADY : out STD_LOGIC;
    IF_NOC_AXI_BID : out STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_BRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_BVALID : out STD_LOGIC;
    IF_NOC_AXI_RDATA : out STD_LOGIC_VECTOR ( 127 downto 0 );
    IF_NOC_AXI_RID : out STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_RLAST : out STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_RRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_RUSER : out STD_LOGIC_VECTOR ( 16 downto 0 );
    IF_NOC_AXI_RVALID : out STD_LOGIC;
    IF_NOC_AXI_ARADDR : in STD_LOGIC_VECTOR ( 63 downto 0 );
    IF_NOC_AXI_ARBURST : in STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_ARCACHE : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_ARID : in STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_ARLEN : in STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_AXI_ARLOCK : in STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_ARPROT : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_ARQOS : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_ARREGION : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_ARSIZE : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_ARUSER : in STD_LOGIC_VECTOR ( 17 downto 0 );
    IF_NOC_AXI_ARVALID : in STD_LOGIC;
    IF_NOC_AXI_AWADDR : in STD_LOGIC_VECTOR ( 63 downto 0 );
    IF_NOC_AXI_AWBURST : in STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_AWCACHE : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_AWLEN : in STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_AXI_AWLOCK : in STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_AWPROT : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_AWQOS : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_AWREGION : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_AWSIZE : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_AWUSER : in STD_LOGIC_VECTOR ( 17 downto 0 );
    IF_NOC_AXI_AWVALID : in STD_LOGIC;
    IF_NOC_AXI_BREADY : in STD_LOGIC;
    IF_NOC_AXI_RREADY : in STD_LOGIC;
    IF_NOC_AXI_WUSER : in STD_LOGIC_VECTOR ( 16 downto 0 );
    NMU_RD_DEST_MODE : in STD_LOGIC;
    NMU_WR_DEST_MODE : in STD_LOGIC;
    IF_NOC_NPP_IN_NOC_CREDIT_RETURN : out STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_NPP_OUT_NOC_CREDIT_RDY : out STD_LOGIC;
    IF_NOC_NPP_OUT_NOC_FLIT : out STD_LOGIC_VECTOR ( 181 downto 0 );
    IF_NOC_NPP_OUT_NOC_VALID : out STD_LOGIC_VECTOR ( 7 downto 0 );
    aclk : in STD_LOGIC;
    IF_NOC_NPP_IN_NOC_CREDIT_RDY : in STD_LOGIC;
    IF_NOC_NPP_IN_NOC_FLIT : in STD_LOGIC_VECTOR ( 181 downto 0 );
    IF_NOC_NPP_IN_NOC_VALID : in STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_NPP_OUT_NOC_CREDIT_RETURN : in STD_LOGIC_VECTOR ( 7 downto 0 );
    NMU : out STD_LOGIC;
    AXI_IN : in STD_LOGIC;
    NMU_WR_USR_DST : in STD_LOGIC_VECTOR ( 11 downto 0 );
    NMU_RD_USR_DST : in STD_LOGIC_VECTOR ( 11 downto 0 )
  );
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0 : entity is "noc_nmu_0,noc_nmu_v1_0_4_0,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0 : entity is "yes";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0 : entity is "noc_nmu_v1_0_4_0,Vivado 2018.1.0";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0 is
  attribute REG_ADDR_DST0 : string;
  attribute REG_ADDR_DST0 of bd_d758_S02_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST1 : string;
  attribute REG_ADDR_DST1 of bd_d758_S02_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST10 : string;
  attribute REG_ADDR_DST10 of bd_d758_S02_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST11 : string;
  attribute REG_ADDR_DST11 of bd_d758_S02_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST12 : string;
  attribute REG_ADDR_DST12 of bd_d758_S02_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST13 : string;
  attribute REG_ADDR_DST13 of bd_d758_S02_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST14 : string;
  attribute REG_ADDR_DST14 of bd_d758_S02_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST15 : string;
  attribute REG_ADDR_DST15 of bd_d758_S02_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST2 : string;
  attribute REG_ADDR_DST2 of bd_d758_S02_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST3 : string;
  attribute REG_ADDR_DST3 of bd_d758_S02_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST4 : string;
  attribute REG_ADDR_DST4 of bd_d758_S02_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST5 : string;
  attribute REG_ADDR_DST5 of bd_d758_S02_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST6 : string;
  attribute REG_ADDR_DST6 of bd_d758_S02_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST7 : string;
  attribute REG_ADDR_DST7 of bd_d758_S02_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST8 : string;
  attribute REG_ADDR_DST8 of bd_d758_S02_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST9 : string;
  attribute REG_ADDR_DST9 of bd_d758_S02_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_ENABLE : string;
  attribute REG_ADDR_ENABLE of bd_d758_S02_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_MADDR0 : string;
  attribute REG_ADDR_MADDR0 of bd_d758_S02_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR1 : string;
  attribute REG_ADDR_MADDR1 of bd_d758_S02_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR10 : string;
  attribute REG_ADDR_MADDR10 of bd_d758_S02_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR11 : string;
  attribute REG_ADDR_MADDR11 of bd_d758_S02_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR12 : string;
  attribute REG_ADDR_MADDR12 of bd_d758_S02_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR13 : string;
  attribute REG_ADDR_MADDR13 of bd_d758_S02_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR14 : string;
  attribute REG_ADDR_MADDR14 of bd_d758_S02_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR15 : string;
  attribute REG_ADDR_MADDR15 of bd_d758_S02_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR2 : string;
  attribute REG_ADDR_MADDR2 of bd_d758_S02_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR3 : string;
  attribute REG_ADDR_MADDR3 of bd_d758_S02_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR4 : string;
  attribute REG_ADDR_MADDR4 of bd_d758_S02_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR5 : string;
  attribute REG_ADDR_MADDR5 of bd_d758_S02_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR6 : string;
  attribute REG_ADDR_MADDR6 of bd_d758_S02_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR7 : string;
  attribute REG_ADDR_MADDR7 of bd_d758_S02_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR8 : string;
  attribute REG_ADDR_MADDR8 of bd_d758_S02_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR9 : string;
  attribute REG_ADDR_MADDR9 of bd_d758_S02_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK0 : string;
  attribute REG_ADDR_MASK0 of bd_d758_S02_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK1 : string;
  attribute REG_ADDR_MASK1 of bd_d758_S02_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK10 : string;
  attribute REG_ADDR_MASK10 of bd_d758_S02_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK11 : string;
  attribute REG_ADDR_MASK11 of bd_d758_S02_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK12 : string;
  attribute REG_ADDR_MASK12 of bd_d758_S02_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK13 : string;
  attribute REG_ADDR_MASK13 of bd_d758_S02_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK14 : string;
  attribute REG_ADDR_MASK14 of bd_d758_S02_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK15 : string;
  attribute REG_ADDR_MASK15 of bd_d758_S02_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK2 : string;
  attribute REG_ADDR_MASK2 of bd_d758_S02_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK3 : string;
  attribute REG_ADDR_MASK3 of bd_d758_S02_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK4 : string;
  attribute REG_ADDR_MASK4 of bd_d758_S02_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK5 : string;
  attribute REG_ADDR_MASK5 of bd_d758_S02_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK6 : string;
  attribute REG_ADDR_MASK6 of bd_d758_S02_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK7 : string;
  attribute REG_ADDR_MASK7 of bd_d758_S02_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK8 : string;
  attribute REG_ADDR_MASK8 of bd_d758_S02_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK9 : string;
  attribute REG_ADDR_MASK9 of bd_d758_S02_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_REMAP : string;
  attribute REG_ADDR_REMAP of bd_d758_S02_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_RPADDR0 : string;
  attribute REG_ADDR_RPADDR0 of bd_d758_S02_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR1 : string;
  attribute REG_ADDR_RPADDR1 of bd_d758_S02_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR10 : string;
  attribute REG_ADDR_RPADDR10 of bd_d758_S02_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR11 : string;
  attribute REG_ADDR_RPADDR11 of bd_d758_S02_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR12 : string;
  attribute REG_ADDR_RPADDR12 of bd_d758_S02_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR13 : string;
  attribute REG_ADDR_RPADDR13 of bd_d758_S02_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR14 : string;
  attribute REG_ADDR_RPADDR14 of bd_d758_S02_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR15 : string;
  attribute REG_ADDR_RPADDR15 of bd_d758_S02_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR2 : string;
  attribute REG_ADDR_RPADDR2 of bd_d758_S02_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR3 : string;
  attribute REG_ADDR_RPADDR3 of bd_d758_S02_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR4 : string;
  attribute REG_ADDR_RPADDR4 of bd_d758_S02_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR5 : string;
  attribute REG_ADDR_RPADDR5 of bd_d758_S02_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR6 : string;
  attribute REG_ADDR_RPADDR6 of bd_d758_S02_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR7 : string;
  attribute REG_ADDR_RPADDR7 of bd_d758_S02_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR8 : string;
  attribute REG_ADDR_RPADDR8 of bd_d758_S02_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR9 : string;
  attribute REG_ADDR_RPADDR9 of bd_d758_S02_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADR_MAP_CPM : string;
  attribute REG_ADR_MAP_CPM of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_FPD_AFI_0 : string;
  attribute REG_ADR_MAP_FPD_AFI_0 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_FPD_AFI_1 : string;
  attribute REG_ADR_MAP_FPD_AFI_1 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_LPD_AFI_FS : string;
  attribute REG_ADR_MAP_LPD_AFI_FS of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_0 : string;
  attribute REG_ADR_MAP_ME_ARRAY_0 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_1 : string;
  attribute REG_ADR_MAP_ME_ARRAY_1 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_2 : string;
  attribute REG_ADR_MAP_ME_ARRAY_2 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_3 : string;
  attribute REG_ADR_MAP_ME_ARRAY_3 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_PCIE : string;
  attribute REG_ADR_MAP_PCIE of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_PMC : string;
  attribute REG_ADR_MAP_PMC of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_0 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_0 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_1 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_1 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_2 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_2 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_3 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_3 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_QSPI : string;
  attribute REG_ADR_MAP_QSPI of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_STM_GIC : string;
  attribute REG_ADR_MAP_STM_GIC of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_XPDS : string;
  attribute REG_ADR_MAP_XPDS of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_AXI_NON_MOD_DISABLE : string;
  attribute REG_AXI_NON_MOD_DISABLE of bd_d758_S02_AXI_nmu_0_top_INST : label is "1'b0";
  attribute REG_AXI_PAR_CHK : string;
  attribute REG_AXI_PAR_CHK of bd_d758_S02_AXI_nmu_0_top_INST : label is "2'b00";
  attribute REG_CHOPSIZE : string;
  attribute REG_CHOPSIZE of bd_d758_S02_AXI_nmu_0_top_INST : label is "4'b1010";
  attribute REG_DDR_ADR_MAP0 : string;
  attribute REG_DDR_ADR_MAP0 of bd_d758_S02_AXI_nmu_0_top_INST : label is "15'b110010010010010";
  attribute REG_DDR_ADR_MAP1 : string;
  attribute REG_DDR_ADR_MAP1 of bd_d758_S02_AXI_nmu_0_top_INST : label is "15'b010001000001000";
  attribute REG_DDR_ADR_MAP2 : string;
  attribute REG_DDR_ADR_MAP2 of bd_d758_S02_AXI_nmu_0_top_INST : label is "15'b001111111111111";
  attribute REG_DDR_ADR_MAP3 : string;
  attribute REG_DDR_ADR_MAP3 of bd_d758_S02_AXI_nmu_0_top_INST : label is "15'b010001000001000";
  attribute REG_DDR_ADR_MAP4 : string;
  attribute REG_DDR_ADR_MAP4 of bd_d758_S02_AXI_nmu_0_top_INST : label is "15'b001111111111111";
  attribute REG_DDR_ADR_MAP5 : string;
  attribute REG_DDR_ADR_MAP5 of bd_d758_S02_AXI_nmu_0_top_INST : label is "15'b001111111111111";
  attribute REG_DDR_ADR_MAP6 : string;
  attribute REG_DDR_ADR_MAP6 of bd_d758_S02_AXI_nmu_0_top_INST : label is "15'b001111111111111";
  attribute REG_DDR_DST_MAP0 : string;
  attribute REG_DDR_DST_MAP0 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b001000000000";
  attribute REG_DDR_DST_MAP1 : string;
  attribute REG_DDR_DST_MAP1 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b001001000000";
  attribute REG_DDR_DST_MAP2 : string;
  attribute REG_DDR_DST_MAP2 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b001010000000";
  attribute REG_DDR_DST_MAP3 : string;
  attribute REG_DDR_DST_MAP3 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_DDR_DST_MAP4 : string;
  attribute REG_DDR_DST_MAP4 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_DDR_DST_MAP5 : string;
  attribute REG_DDR_DST_MAP5 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_DDR_DST_MAP6 : string;
  attribute REG_DDR_DST_MAP6 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_DDR_DST_MAP7 : string;
  attribute REG_DDR_DST_MAP7 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_DWIDTH : string;
  attribute REG_DWIDTH of bd_d758_S02_AXI_nmu_0_top_INST : label is "3'b100";
  attribute REG_ECC_CHK_EN : string;
  attribute REG_ECC_CHK_EN of bd_d758_S02_AXI_nmu_0_top_INST : label is "1'b1";
  attribute REG_HBM_MAP_T0_CH0 : string;
  attribute REG_HBM_MAP_T0_CH0 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH1 : string;
  attribute REG_HBM_MAP_T0_CH1 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH10 : string;
  attribute REG_HBM_MAP_T0_CH10 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH11 : string;
  attribute REG_HBM_MAP_T0_CH11 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH12 : string;
  attribute REG_HBM_MAP_T0_CH12 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH13 : string;
  attribute REG_HBM_MAP_T0_CH13 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH14 : string;
  attribute REG_HBM_MAP_T0_CH14 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH15 : string;
  attribute REG_HBM_MAP_T0_CH15 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH2 : string;
  attribute REG_HBM_MAP_T0_CH2 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH3 : string;
  attribute REG_HBM_MAP_T0_CH3 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH4 : string;
  attribute REG_HBM_MAP_T0_CH4 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH5 : string;
  attribute REG_HBM_MAP_T0_CH5 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH6 : string;
  attribute REG_HBM_MAP_T0_CH6 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH7 : string;
  attribute REG_HBM_MAP_T0_CH7 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH8 : string;
  attribute REG_HBM_MAP_T0_CH8 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH9 : string;
  attribute REG_HBM_MAP_T0_CH9 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH0 : string;
  attribute REG_HBM_MAP_T1_CH0 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH1 : string;
  attribute REG_HBM_MAP_T1_CH1 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH10 : string;
  attribute REG_HBM_MAP_T1_CH10 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH11 : string;
  attribute REG_HBM_MAP_T1_CH11 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH12 : string;
  attribute REG_HBM_MAP_T1_CH12 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH13 : string;
  attribute REG_HBM_MAP_T1_CH13 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH14 : string;
  attribute REG_HBM_MAP_T1_CH14 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH15 : string;
  attribute REG_HBM_MAP_T1_CH15 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH2 : string;
  attribute REG_HBM_MAP_T1_CH2 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH3 : string;
  attribute REG_HBM_MAP_T1_CH3 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH4 : string;
  attribute REG_HBM_MAP_T1_CH4 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH5 : string;
  attribute REG_HBM_MAP_T1_CH5 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH6 : string;
  attribute REG_HBM_MAP_T1_CH6 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH7 : string;
  attribute REG_HBM_MAP_T1_CH7 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH8 : string;
  attribute REG_HBM_MAP_T1_CH8 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH9 : string;
  attribute REG_HBM_MAP_T1_CH9 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH0 : string;
  attribute REG_HBM_MAP_T2_CH0 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH1 : string;
  attribute REG_HBM_MAP_T2_CH1 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH10 : string;
  attribute REG_HBM_MAP_T2_CH10 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH11 : string;
  attribute REG_HBM_MAP_T2_CH11 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH12 : string;
  attribute REG_HBM_MAP_T2_CH12 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH13 : string;
  attribute REG_HBM_MAP_T2_CH13 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH14 : string;
  attribute REG_HBM_MAP_T2_CH14 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH15 : string;
  attribute REG_HBM_MAP_T2_CH15 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH2 : string;
  attribute REG_HBM_MAP_T2_CH2 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH3 : string;
  attribute REG_HBM_MAP_T2_CH3 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH4 : string;
  attribute REG_HBM_MAP_T2_CH4 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH5 : string;
  attribute REG_HBM_MAP_T2_CH5 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH6 : string;
  attribute REG_HBM_MAP_T2_CH6 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH7 : string;
  attribute REG_HBM_MAP_T2_CH7 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH8 : string;
  attribute REG_HBM_MAP_T2_CH8 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH9 : string;
  attribute REG_HBM_MAP_T2_CH9 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH0 : string;
  attribute REG_HBM_MAP_T3_CH0 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH1 : string;
  attribute REG_HBM_MAP_T3_CH1 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH10 : string;
  attribute REG_HBM_MAP_T3_CH10 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH11 : string;
  attribute REG_HBM_MAP_T3_CH11 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH12 : string;
  attribute REG_HBM_MAP_T3_CH12 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH13 : string;
  attribute REG_HBM_MAP_T3_CH13 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH14 : string;
  attribute REG_HBM_MAP_T3_CH14 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH15 : string;
  attribute REG_HBM_MAP_T3_CH15 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH2 : string;
  attribute REG_HBM_MAP_T3_CH2 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH3 : string;
  attribute REG_HBM_MAP_T3_CH3 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH4 : string;
  attribute REG_HBM_MAP_T3_CH4 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH5 : string;
  attribute REG_HBM_MAP_T3_CH5 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH6 : string;
  attribute REG_HBM_MAP_T3_CH6 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH7 : string;
  attribute REG_HBM_MAP_T3_CH7 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH8 : string;
  attribute REG_HBM_MAP_T3_CH8 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH9 : string;
  attribute REG_HBM_MAP_T3_CH9 of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_MODE_SELECT : string;
  attribute REG_MODE_SELECT of bd_d758_S02_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_OUTSTANDING_RD_TXN : string;
  attribute REG_OUTSTANDING_RD_TXN of bd_d758_S02_AXI_nmu_0_top_INST : label is "7'b1000000";
  attribute REG_OUTSTANDING_WR_TXN : string;
  attribute REG_OUTSTANDING_WR_TXN of bd_d758_S02_AXI_nmu_0_top_INST : label is "7'b1000000";
  attribute REG_PRIORITY : string;
  attribute REG_PRIORITY of bd_d758_S02_AXI_nmu_0_top_INST : label is "2'b00";
  attribute REG_RD_AXPROT_SEL : string;
  attribute REG_RD_AXPROT_SEL of bd_d758_S02_AXI_nmu_0_top_INST : label is "6'b000000";
  attribute REG_RD_RATE_CREDIT_DROP : string;
  attribute REG_RD_RATE_CREDIT_DROP of bd_d758_S02_AXI_nmu_0_top_INST : label is "10'b0000000100";
  attribute REG_RD_RATE_CREDIT_LIMIT : string;
  attribute REG_RD_RATE_CREDIT_LIMIT of bd_d758_S02_AXI_nmu_0_top_INST : label is "13'b0000100000000";
  attribute REG_RD_VCA_TOKEN0 : string;
  attribute REG_RD_VCA_TOKEN0 of bd_d758_S02_AXI_nmu_0_top_INST : label is "8'b00110011";
  attribute REG_RPOISON_TO_SLVERR : string;
  attribute REG_RPOISON_TO_SLVERR of bd_d758_S02_AXI_nmu_0_top_INST : label is "1'b0";
  attribute REG_RROB_RAM_SETTING : string;
  attribute REG_RROB_RAM_SETTING of bd_d758_S02_AXI_nmu_0_top_INST : label is "9'b000010010";
  attribute REG_SMID_SEL : string;
  attribute REG_SMID_SEL of bd_d758_S02_AXI_nmu_0_top_INST : label is "20'b00000000000000000000";
  attribute REG_SRC : string;
  attribute REG_SRC of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b000110000000";
  attribute REG_TBASE_AXI_TIMEOUT : string;
  attribute REG_TBASE_AXI_TIMEOUT of bd_d758_S02_AXI_nmu_0_top_INST : label is "3'b001";
  attribute REG_TBASE_MODE_RLIMIT_RD : string;
  attribute REG_TBASE_MODE_RLIMIT_RD of bd_d758_S02_AXI_nmu_0_top_INST : label is "3'b010";
  attribute REG_TBASE_MODE_RLIMIT_WR : string;
  attribute REG_TBASE_MODE_RLIMIT_WR of bd_d758_S02_AXI_nmu_0_top_INST : label is "3'b010";
  attribute REG_TBASE_TRK_TIMEOUT : string;
  attribute REG_TBASE_TRK_TIMEOUT of bd_d758_S02_AXI_nmu_0_top_INST : label is "3'b001";
  attribute REG_VC_MAP : string;
  attribute REG_VC_MAP of bd_d758_S02_AXI_nmu_0_top_INST : label is "12'b111110101000";
  attribute REG_WBUF_LAUNCH_SIZE : string;
  attribute REG_WBUF_LAUNCH_SIZE of bd_d758_S02_AXI_nmu_0_top_INST : label is "6'b010000";
  attribute REG_WBUF_RAM_SETTING : string;
  attribute REG_WBUF_RAM_SETTING of bd_d758_S02_AXI_nmu_0_top_INST : label is "9'b000010010";
  attribute REG_WR_AXPROT_SEL : string;
  attribute REG_WR_AXPROT_SEL of bd_d758_S02_AXI_nmu_0_top_INST : label is "6'b000000";
  attribute REG_WR_RATE_CREDIT_DROP : string;
  attribute REG_WR_RATE_CREDIT_DROP of bd_d758_S02_AXI_nmu_0_top_INST : label is "10'b0000000100";
  attribute REG_WR_RATE_CREDIT_LIMIT : string;
  attribute REG_WR_RATE_CREDIT_LIMIT of bd_d758_S02_AXI_nmu_0_top_INST : label is "13'b0000100000000";
  attribute REG_WR_VCA_TOKEN0 : string;
  attribute REG_WR_VCA_TOKEN0 of bd_d758_S02_AXI_nmu_0_top_INST : label is "8'b00010000";
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARREADY : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARREADY";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARVALID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARVALID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWREADY : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWREADY";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWVALID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWVALID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_BREADY : signal is "xilinx.com:interface:aximm:1.0 SAXI4 BREADY";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_BVALID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 BVALID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RREADY : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RREADY";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RVALID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RVALID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_WREADY : signal is "xilinx.com:interface:aximm:1.0 SAXI4 WREADY";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_WVALID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 WVALID";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_IN_NOC_CREDIT_RDY : signal is "xilinx.com:interface:npp:1.0 SNPP CREDIT_RDY";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_OUT_NOC_CREDIT_RDY : signal is "xilinx.com:interface:npp:1.0 MNPP CREDIT_RDY";
  attribute dont_touch : string;
  attribute dont_touch of NMU : signal is "true";
  attribute X_INTERFACE_INFO of aclk : signal is "xilinx.com:signal:clock:1.0 aclk aclk";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of aclk : signal is "XIL_INTERFACENAME aclk, ASSOCIATED_BUSIF SAXI4:SAXI_STREAM, FREQ_HZ 100000000, PHASE 0.000";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARADDR : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARADDR";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARBURST : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARBURST";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARCACHE : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARCACHE";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARLEN : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARLEN";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARLOCK : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARLOCK";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARPROT : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARPROT";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARQOS : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARQOS";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARREGION : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARREGION";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARSIZE : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARSIZE";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARUSER : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARUSER";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWADDR : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWADDR";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWBURST : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWBURST";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWCACHE : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWCACHE";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWLEN : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWLEN";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWLOCK : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWLOCK";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWPROT : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWPROT";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWQOS : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWQOS";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWREGION : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWREGION";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWSIZE : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWSIZE";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWUSER : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWUSER";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_BID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 BID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_BRESP : signal is "xilinx.com:interface:aximm:1.0 SAXI4 BRESP";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RDATA : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RDATA";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RLAST : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RLAST";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RRESP : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RRESP";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RUSER : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RUSER";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_WDATA : signal is "xilinx.com:interface:aximm:1.0 SAXI4 WDATA";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_WLAST : signal is "xilinx.com:interface:aximm:1.0 SAXI4 WLAST";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_WSTRB : signal is "xilinx.com:interface:aximm:1.0 SAXI4 WSTRB";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_WUSER : signal is "xilinx.com:interface:aximm:1.0 SAXI4 WUSER";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_IN_NOC_CREDIT_RETURN : signal is "xilinx.com:interface:npp:1.0 SNPP CREDIT_RETURN";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_IN_NOC_FLIT : signal is "xilinx.com:interface:npp:1.0 SNPP FLIT";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_IN_NOC_VALID : signal is "xilinx.com:interface:npp:1.0 SNPP VALID";
  attribute X_INTERFACE_PARAMETER of IF_NOC_NPP_IN_NOC_VALID : signal is "XIL_INTERFACENAME SNPP, IN_SYNTHESIS_HDL NO, CAN_DEBUG false";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_OUT_NOC_CREDIT_RETURN : signal is "xilinx.com:interface:npp:1.0 MNPP CREDIT_RETURN";
  attribute X_INTERFACE_PARAMETER of IF_NOC_NPP_OUT_NOC_CREDIT_RETURN : signal is "XIL_INTERFACENAME MNPP, IN_SYNTHESIS_HDL NO, CAN_DEBUG false";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_OUT_NOC_FLIT : signal is "xilinx.com:interface:npp:1.0 MNPP FLIT";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_OUT_NOC_VALID : signal is "xilinx.com:interface:npp:1.0 MNPP VALID";
begin
bd_d758_S02_AXI_nmu_0_top_INST: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0_top
     port map (
      AXI_IN => AXI_IN,
      IF_NOC_AXI_ARADDR(63 downto 0) => IF_NOC_AXI_ARADDR(63 downto 0),
      IF_NOC_AXI_ARBURST(1 downto 0) => IF_NOC_AXI_ARBURST(1 downto 0),
      IF_NOC_AXI_ARCACHE(3 downto 0) => IF_NOC_AXI_ARCACHE(3 downto 0),
      IF_NOC_AXI_ARID(15 downto 0) => IF_NOC_AXI_ARID(15 downto 0),
      IF_NOC_AXI_ARLEN(7 downto 0) => IF_NOC_AXI_ARLEN(7 downto 0),
      IF_NOC_AXI_ARLOCK(0) => IF_NOC_AXI_ARLOCK(0),
      IF_NOC_AXI_ARPROT(2 downto 0) => IF_NOC_AXI_ARPROT(2 downto 0),
      IF_NOC_AXI_ARQOS(3 downto 0) => IF_NOC_AXI_ARQOS(3 downto 0),
      IF_NOC_AXI_ARREADY => IF_NOC_AXI_ARREADY,
      IF_NOC_AXI_ARREGION(3 downto 0) => IF_NOC_AXI_ARREGION(3 downto 0),
      IF_NOC_AXI_ARSIZE(2 downto 0) => IF_NOC_AXI_ARSIZE(2 downto 0),
      IF_NOC_AXI_ARUSER(17 downto 0) => IF_NOC_AXI_ARUSER(17 downto 0),
      IF_NOC_AXI_ARVALID => IF_NOC_AXI_ARVALID,
      IF_NOC_AXI_AWADDR(63 downto 0) => IF_NOC_AXI_AWADDR(63 downto 0),
      IF_NOC_AXI_AWBURST(1 downto 0) => IF_NOC_AXI_AWBURST(1 downto 0),
      IF_NOC_AXI_AWCACHE(3 downto 0) => IF_NOC_AXI_AWCACHE(3 downto 0),
      IF_NOC_AXI_AWID(15 downto 0) => IF_NOC_AXI_AWID(15 downto 0),
      IF_NOC_AXI_AWLEN(7 downto 0) => IF_NOC_AXI_AWLEN(7 downto 0),
      IF_NOC_AXI_AWLOCK(0) => IF_NOC_AXI_AWLOCK(0),
      IF_NOC_AXI_AWPROT(2 downto 0) => IF_NOC_AXI_AWPROT(2 downto 0),
      IF_NOC_AXI_AWQOS(3 downto 0) => IF_NOC_AXI_AWQOS(3 downto 0),
      IF_NOC_AXI_AWREADY => IF_NOC_AXI_AWREADY,
      IF_NOC_AXI_AWREGION(3 downto 0) => IF_NOC_AXI_AWREGION(3 downto 0),
      IF_NOC_AXI_AWSIZE(2 downto 0) => IF_NOC_AXI_AWSIZE(2 downto 0),
      IF_NOC_AXI_AWUSER(17 downto 0) => IF_NOC_AXI_AWUSER(17 downto 0),
      IF_NOC_AXI_AWVALID => IF_NOC_AXI_AWVALID,
      IF_NOC_AXI_BID(15 downto 0) => IF_NOC_AXI_BID(15 downto 0),
      IF_NOC_AXI_BREADY => IF_NOC_AXI_BREADY,
      IF_NOC_AXI_BRESP(1 downto 0) => IF_NOC_AXI_BRESP(1 downto 0),
      IF_NOC_AXI_BVALID => IF_NOC_AXI_BVALID,
      IF_NOC_AXI_RDATA(127 downto 0) => IF_NOC_AXI_RDATA(127 downto 0),
      IF_NOC_AXI_RID(15 downto 0) => IF_NOC_AXI_RID(15 downto 0),
      IF_NOC_AXI_RLAST(0) => IF_NOC_AXI_RLAST(0),
      IF_NOC_AXI_RREADY => IF_NOC_AXI_RREADY,
      IF_NOC_AXI_RRESP(1 downto 0) => IF_NOC_AXI_RRESP(1 downto 0),
      IF_NOC_AXI_RUSER(16 downto 0) => IF_NOC_AXI_RUSER(16 downto 0),
      IF_NOC_AXI_RVALID => IF_NOC_AXI_RVALID,
      IF_NOC_AXI_WDATA(127 downto 0) => IF_NOC_AXI_WDATA(127 downto 0),
      IF_NOC_AXI_WLAST(0) => IF_NOC_AXI_WLAST(0),
      IF_NOC_AXI_WREADY => IF_NOC_AXI_WREADY,
      IF_NOC_AXI_WSTRB(15 downto 0) => IF_NOC_AXI_WSTRB(15 downto 0),
      IF_NOC_AXI_WUSER(16 downto 0) => IF_NOC_AXI_WUSER(16 downto 0),
      IF_NOC_AXI_WVALID => IF_NOC_AXI_WVALID,
      IF_NOC_NPP_IN_NOC_CREDIT_RDY => IF_NOC_NPP_IN_NOC_CREDIT_RDY,
      IF_NOC_NPP_IN_NOC_CREDIT_RETURN(7 downto 0) => IF_NOC_NPP_IN_NOC_CREDIT_RETURN(7 downto 0),
      IF_NOC_NPP_IN_NOC_FLIT(181 downto 0) => IF_NOC_NPP_IN_NOC_FLIT(181 downto 0),
      IF_NOC_NPP_IN_NOC_VALID(7 downto 0) => IF_NOC_NPP_IN_NOC_VALID(7 downto 0),
      IF_NOC_NPP_OUT_NOC_CREDIT_RDY => IF_NOC_NPP_OUT_NOC_CREDIT_RDY,
      IF_NOC_NPP_OUT_NOC_CREDIT_RETURN(7 downto 0) => IF_NOC_NPP_OUT_NOC_CREDIT_RETURN(7 downto 0),
      IF_NOC_NPP_OUT_NOC_FLIT(181 downto 0) => IF_NOC_NPP_OUT_NOC_FLIT(181 downto 0),
      IF_NOC_NPP_OUT_NOC_VALID(7 downto 0) => IF_NOC_NPP_OUT_NOC_VALID(7 downto 0),
      NMU => NMU,
      NMU_RD_DEST_MODE => NMU_RD_DEST_MODE,
      NMU_RD_USR_DST(11 downto 0) => NMU_RD_USR_DST(11 downto 0),
      NMU_WR_DEST_MODE => NMU_WR_DEST_MODE,
      NMU_WR_USR_DST(11 downto 0) => NMU_WR_USR_DST(11 downto 0),
      aclk => aclk
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0 is
  port (
    IF_NOC_AXI_WVALID : in STD_LOGIC;
    IF_NOC_AXI_WREADY : out STD_LOGIC;
    IF_NOC_AXI_WLAST : in STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_AWID : in STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_WDATA : in STD_LOGIC_VECTOR ( 127 downto 0 );
    IF_NOC_AXI_WSTRB : in STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_ARREADY : out STD_LOGIC;
    IF_NOC_AXI_AWREADY : out STD_LOGIC;
    IF_NOC_AXI_BID : out STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_BRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_BVALID : out STD_LOGIC;
    IF_NOC_AXI_RDATA : out STD_LOGIC_VECTOR ( 127 downto 0 );
    IF_NOC_AXI_RID : out STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_RLAST : out STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_RRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_RUSER : out STD_LOGIC_VECTOR ( 16 downto 0 );
    IF_NOC_AXI_RVALID : out STD_LOGIC;
    IF_NOC_AXI_ARADDR : in STD_LOGIC_VECTOR ( 63 downto 0 );
    IF_NOC_AXI_ARBURST : in STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_ARCACHE : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_ARID : in STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_ARLEN : in STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_AXI_ARLOCK : in STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_ARPROT : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_ARQOS : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_ARREGION : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_ARSIZE : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_ARUSER : in STD_LOGIC_VECTOR ( 17 downto 0 );
    IF_NOC_AXI_ARVALID : in STD_LOGIC;
    IF_NOC_AXI_AWADDR : in STD_LOGIC_VECTOR ( 63 downto 0 );
    IF_NOC_AXI_AWBURST : in STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_AWCACHE : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_AWLEN : in STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_AXI_AWLOCK : in STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_AWPROT : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_AWQOS : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_AWREGION : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_AWSIZE : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_AWUSER : in STD_LOGIC_VECTOR ( 17 downto 0 );
    IF_NOC_AXI_AWVALID : in STD_LOGIC;
    IF_NOC_AXI_BREADY : in STD_LOGIC;
    IF_NOC_AXI_RREADY : in STD_LOGIC;
    IF_NOC_AXI_WUSER : in STD_LOGIC_VECTOR ( 16 downto 0 );
    NMU_RD_DEST_MODE : in STD_LOGIC;
    NMU_WR_DEST_MODE : in STD_LOGIC;
    IF_NOC_NPP_IN_NOC_CREDIT_RETURN : out STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_NPP_OUT_NOC_CREDIT_RDY : out STD_LOGIC;
    IF_NOC_NPP_OUT_NOC_FLIT : out STD_LOGIC_VECTOR ( 181 downto 0 );
    IF_NOC_NPP_OUT_NOC_VALID : out STD_LOGIC_VECTOR ( 7 downto 0 );
    aclk : in STD_LOGIC;
    IF_NOC_NPP_IN_NOC_CREDIT_RDY : in STD_LOGIC;
    IF_NOC_NPP_IN_NOC_FLIT : in STD_LOGIC_VECTOR ( 181 downto 0 );
    IF_NOC_NPP_IN_NOC_VALID : in STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_NPP_OUT_NOC_CREDIT_RETURN : in STD_LOGIC_VECTOR ( 7 downto 0 );
    NMU : out STD_LOGIC;
    AXI_IN : in STD_LOGIC;
    NMU_WR_USR_DST : in STD_LOGIC_VECTOR ( 11 downto 0 );
    NMU_RD_USR_DST : in STD_LOGIC_VECTOR ( 11 downto 0 )
  );
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0 : entity is "noc_nmu_0,noc_nmu_v1_0_4_0,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0 : entity is "yes";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0 : entity is "noc_nmu_v1_0_4_0,Vivado 2018.1.0";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0 is
  attribute REG_ADDR_DST0 : string;
  attribute REG_ADDR_DST0 of bd_d758_S03_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST1 : string;
  attribute REG_ADDR_DST1 of bd_d758_S03_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST10 : string;
  attribute REG_ADDR_DST10 of bd_d758_S03_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST11 : string;
  attribute REG_ADDR_DST11 of bd_d758_S03_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST12 : string;
  attribute REG_ADDR_DST12 of bd_d758_S03_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST13 : string;
  attribute REG_ADDR_DST13 of bd_d758_S03_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST14 : string;
  attribute REG_ADDR_DST14 of bd_d758_S03_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST15 : string;
  attribute REG_ADDR_DST15 of bd_d758_S03_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST2 : string;
  attribute REG_ADDR_DST2 of bd_d758_S03_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST3 : string;
  attribute REG_ADDR_DST3 of bd_d758_S03_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST4 : string;
  attribute REG_ADDR_DST4 of bd_d758_S03_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST5 : string;
  attribute REG_ADDR_DST5 of bd_d758_S03_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST6 : string;
  attribute REG_ADDR_DST6 of bd_d758_S03_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST7 : string;
  attribute REG_ADDR_DST7 of bd_d758_S03_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST8 : string;
  attribute REG_ADDR_DST8 of bd_d758_S03_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST9 : string;
  attribute REG_ADDR_DST9 of bd_d758_S03_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_ENABLE : string;
  attribute REG_ADDR_ENABLE of bd_d758_S03_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_MADDR0 : string;
  attribute REG_ADDR_MADDR0 of bd_d758_S03_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR1 : string;
  attribute REG_ADDR_MADDR1 of bd_d758_S03_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR10 : string;
  attribute REG_ADDR_MADDR10 of bd_d758_S03_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR11 : string;
  attribute REG_ADDR_MADDR11 of bd_d758_S03_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR12 : string;
  attribute REG_ADDR_MADDR12 of bd_d758_S03_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR13 : string;
  attribute REG_ADDR_MADDR13 of bd_d758_S03_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR14 : string;
  attribute REG_ADDR_MADDR14 of bd_d758_S03_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR15 : string;
  attribute REG_ADDR_MADDR15 of bd_d758_S03_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR2 : string;
  attribute REG_ADDR_MADDR2 of bd_d758_S03_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR3 : string;
  attribute REG_ADDR_MADDR3 of bd_d758_S03_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR4 : string;
  attribute REG_ADDR_MADDR4 of bd_d758_S03_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR5 : string;
  attribute REG_ADDR_MADDR5 of bd_d758_S03_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR6 : string;
  attribute REG_ADDR_MADDR6 of bd_d758_S03_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR7 : string;
  attribute REG_ADDR_MADDR7 of bd_d758_S03_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR8 : string;
  attribute REG_ADDR_MADDR8 of bd_d758_S03_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR9 : string;
  attribute REG_ADDR_MADDR9 of bd_d758_S03_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK0 : string;
  attribute REG_ADDR_MASK0 of bd_d758_S03_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK1 : string;
  attribute REG_ADDR_MASK1 of bd_d758_S03_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK10 : string;
  attribute REG_ADDR_MASK10 of bd_d758_S03_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK11 : string;
  attribute REG_ADDR_MASK11 of bd_d758_S03_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK12 : string;
  attribute REG_ADDR_MASK12 of bd_d758_S03_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK13 : string;
  attribute REG_ADDR_MASK13 of bd_d758_S03_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK14 : string;
  attribute REG_ADDR_MASK14 of bd_d758_S03_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK15 : string;
  attribute REG_ADDR_MASK15 of bd_d758_S03_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK2 : string;
  attribute REG_ADDR_MASK2 of bd_d758_S03_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK3 : string;
  attribute REG_ADDR_MASK3 of bd_d758_S03_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK4 : string;
  attribute REG_ADDR_MASK4 of bd_d758_S03_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK5 : string;
  attribute REG_ADDR_MASK5 of bd_d758_S03_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK6 : string;
  attribute REG_ADDR_MASK6 of bd_d758_S03_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK7 : string;
  attribute REG_ADDR_MASK7 of bd_d758_S03_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK8 : string;
  attribute REG_ADDR_MASK8 of bd_d758_S03_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK9 : string;
  attribute REG_ADDR_MASK9 of bd_d758_S03_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_REMAP : string;
  attribute REG_ADDR_REMAP of bd_d758_S03_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_RPADDR0 : string;
  attribute REG_ADDR_RPADDR0 of bd_d758_S03_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR1 : string;
  attribute REG_ADDR_RPADDR1 of bd_d758_S03_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR10 : string;
  attribute REG_ADDR_RPADDR10 of bd_d758_S03_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR11 : string;
  attribute REG_ADDR_RPADDR11 of bd_d758_S03_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR12 : string;
  attribute REG_ADDR_RPADDR12 of bd_d758_S03_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR13 : string;
  attribute REG_ADDR_RPADDR13 of bd_d758_S03_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR14 : string;
  attribute REG_ADDR_RPADDR14 of bd_d758_S03_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR15 : string;
  attribute REG_ADDR_RPADDR15 of bd_d758_S03_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR2 : string;
  attribute REG_ADDR_RPADDR2 of bd_d758_S03_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR3 : string;
  attribute REG_ADDR_RPADDR3 of bd_d758_S03_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR4 : string;
  attribute REG_ADDR_RPADDR4 of bd_d758_S03_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR5 : string;
  attribute REG_ADDR_RPADDR5 of bd_d758_S03_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR6 : string;
  attribute REG_ADDR_RPADDR6 of bd_d758_S03_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR7 : string;
  attribute REG_ADDR_RPADDR7 of bd_d758_S03_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR8 : string;
  attribute REG_ADDR_RPADDR8 of bd_d758_S03_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR9 : string;
  attribute REG_ADDR_RPADDR9 of bd_d758_S03_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADR_MAP_CPM : string;
  attribute REG_ADR_MAP_CPM of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_FPD_AFI_0 : string;
  attribute REG_ADR_MAP_FPD_AFI_0 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_FPD_AFI_1 : string;
  attribute REG_ADR_MAP_FPD_AFI_1 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_LPD_AFI_FS : string;
  attribute REG_ADR_MAP_LPD_AFI_FS of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_0 : string;
  attribute REG_ADR_MAP_ME_ARRAY_0 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_1 : string;
  attribute REG_ADR_MAP_ME_ARRAY_1 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_2 : string;
  attribute REG_ADR_MAP_ME_ARRAY_2 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_3 : string;
  attribute REG_ADR_MAP_ME_ARRAY_3 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_PCIE : string;
  attribute REG_ADR_MAP_PCIE of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_PMC : string;
  attribute REG_ADR_MAP_PMC of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_0 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_0 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_1 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_1 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_2 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_2 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_3 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_3 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_QSPI : string;
  attribute REG_ADR_MAP_QSPI of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_STM_GIC : string;
  attribute REG_ADR_MAP_STM_GIC of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_XPDS : string;
  attribute REG_ADR_MAP_XPDS of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_AXI_NON_MOD_DISABLE : string;
  attribute REG_AXI_NON_MOD_DISABLE of bd_d758_S03_AXI_nmu_0_top_INST : label is "1'b0";
  attribute REG_AXI_PAR_CHK : string;
  attribute REG_AXI_PAR_CHK of bd_d758_S03_AXI_nmu_0_top_INST : label is "2'b00";
  attribute REG_CHOPSIZE : string;
  attribute REG_CHOPSIZE of bd_d758_S03_AXI_nmu_0_top_INST : label is "4'b1010";
  attribute REG_DDR_ADR_MAP0 : string;
  attribute REG_DDR_ADR_MAP0 of bd_d758_S03_AXI_nmu_0_top_INST : label is "15'b110010010010010";
  attribute REG_DDR_ADR_MAP1 : string;
  attribute REG_DDR_ADR_MAP1 of bd_d758_S03_AXI_nmu_0_top_INST : label is "15'b010001000001000";
  attribute REG_DDR_ADR_MAP2 : string;
  attribute REG_DDR_ADR_MAP2 of bd_d758_S03_AXI_nmu_0_top_INST : label is "15'b001111111111111";
  attribute REG_DDR_ADR_MAP3 : string;
  attribute REG_DDR_ADR_MAP3 of bd_d758_S03_AXI_nmu_0_top_INST : label is "15'b010001000001000";
  attribute REG_DDR_ADR_MAP4 : string;
  attribute REG_DDR_ADR_MAP4 of bd_d758_S03_AXI_nmu_0_top_INST : label is "15'b001111111111111";
  attribute REG_DDR_ADR_MAP5 : string;
  attribute REG_DDR_ADR_MAP5 of bd_d758_S03_AXI_nmu_0_top_INST : label is "15'b001111111111111";
  attribute REG_DDR_ADR_MAP6 : string;
  attribute REG_DDR_ADR_MAP6 of bd_d758_S03_AXI_nmu_0_top_INST : label is "15'b001111111111111";
  attribute REG_DDR_DST_MAP0 : string;
  attribute REG_DDR_DST_MAP0 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b001000000000";
  attribute REG_DDR_DST_MAP1 : string;
  attribute REG_DDR_DST_MAP1 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b001001000000";
  attribute REG_DDR_DST_MAP2 : string;
  attribute REG_DDR_DST_MAP2 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b001010000000";
  attribute REG_DDR_DST_MAP3 : string;
  attribute REG_DDR_DST_MAP3 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_DDR_DST_MAP4 : string;
  attribute REG_DDR_DST_MAP4 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_DDR_DST_MAP5 : string;
  attribute REG_DDR_DST_MAP5 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_DDR_DST_MAP6 : string;
  attribute REG_DDR_DST_MAP6 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_DDR_DST_MAP7 : string;
  attribute REG_DDR_DST_MAP7 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_DWIDTH : string;
  attribute REG_DWIDTH of bd_d758_S03_AXI_nmu_0_top_INST : label is "3'b100";
  attribute REG_ECC_CHK_EN : string;
  attribute REG_ECC_CHK_EN of bd_d758_S03_AXI_nmu_0_top_INST : label is "1'b1";
  attribute REG_HBM_MAP_T0_CH0 : string;
  attribute REG_HBM_MAP_T0_CH0 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH1 : string;
  attribute REG_HBM_MAP_T0_CH1 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH10 : string;
  attribute REG_HBM_MAP_T0_CH10 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH11 : string;
  attribute REG_HBM_MAP_T0_CH11 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH12 : string;
  attribute REG_HBM_MAP_T0_CH12 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH13 : string;
  attribute REG_HBM_MAP_T0_CH13 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH14 : string;
  attribute REG_HBM_MAP_T0_CH14 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH15 : string;
  attribute REG_HBM_MAP_T0_CH15 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH2 : string;
  attribute REG_HBM_MAP_T0_CH2 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH3 : string;
  attribute REG_HBM_MAP_T0_CH3 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH4 : string;
  attribute REG_HBM_MAP_T0_CH4 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH5 : string;
  attribute REG_HBM_MAP_T0_CH5 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH6 : string;
  attribute REG_HBM_MAP_T0_CH6 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH7 : string;
  attribute REG_HBM_MAP_T0_CH7 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH8 : string;
  attribute REG_HBM_MAP_T0_CH8 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH9 : string;
  attribute REG_HBM_MAP_T0_CH9 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH0 : string;
  attribute REG_HBM_MAP_T1_CH0 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH1 : string;
  attribute REG_HBM_MAP_T1_CH1 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH10 : string;
  attribute REG_HBM_MAP_T1_CH10 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH11 : string;
  attribute REG_HBM_MAP_T1_CH11 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH12 : string;
  attribute REG_HBM_MAP_T1_CH12 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH13 : string;
  attribute REG_HBM_MAP_T1_CH13 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH14 : string;
  attribute REG_HBM_MAP_T1_CH14 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH15 : string;
  attribute REG_HBM_MAP_T1_CH15 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH2 : string;
  attribute REG_HBM_MAP_T1_CH2 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH3 : string;
  attribute REG_HBM_MAP_T1_CH3 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH4 : string;
  attribute REG_HBM_MAP_T1_CH4 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH5 : string;
  attribute REG_HBM_MAP_T1_CH5 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH6 : string;
  attribute REG_HBM_MAP_T1_CH6 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH7 : string;
  attribute REG_HBM_MAP_T1_CH7 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH8 : string;
  attribute REG_HBM_MAP_T1_CH8 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH9 : string;
  attribute REG_HBM_MAP_T1_CH9 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH0 : string;
  attribute REG_HBM_MAP_T2_CH0 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH1 : string;
  attribute REG_HBM_MAP_T2_CH1 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH10 : string;
  attribute REG_HBM_MAP_T2_CH10 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH11 : string;
  attribute REG_HBM_MAP_T2_CH11 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH12 : string;
  attribute REG_HBM_MAP_T2_CH12 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH13 : string;
  attribute REG_HBM_MAP_T2_CH13 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH14 : string;
  attribute REG_HBM_MAP_T2_CH14 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH15 : string;
  attribute REG_HBM_MAP_T2_CH15 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH2 : string;
  attribute REG_HBM_MAP_T2_CH2 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH3 : string;
  attribute REG_HBM_MAP_T2_CH3 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH4 : string;
  attribute REG_HBM_MAP_T2_CH4 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH5 : string;
  attribute REG_HBM_MAP_T2_CH5 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH6 : string;
  attribute REG_HBM_MAP_T2_CH6 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH7 : string;
  attribute REG_HBM_MAP_T2_CH7 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH8 : string;
  attribute REG_HBM_MAP_T2_CH8 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH9 : string;
  attribute REG_HBM_MAP_T2_CH9 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH0 : string;
  attribute REG_HBM_MAP_T3_CH0 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH1 : string;
  attribute REG_HBM_MAP_T3_CH1 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH10 : string;
  attribute REG_HBM_MAP_T3_CH10 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH11 : string;
  attribute REG_HBM_MAP_T3_CH11 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH12 : string;
  attribute REG_HBM_MAP_T3_CH12 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH13 : string;
  attribute REG_HBM_MAP_T3_CH13 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH14 : string;
  attribute REG_HBM_MAP_T3_CH14 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH15 : string;
  attribute REG_HBM_MAP_T3_CH15 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH2 : string;
  attribute REG_HBM_MAP_T3_CH2 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH3 : string;
  attribute REG_HBM_MAP_T3_CH3 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH4 : string;
  attribute REG_HBM_MAP_T3_CH4 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH5 : string;
  attribute REG_HBM_MAP_T3_CH5 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH6 : string;
  attribute REG_HBM_MAP_T3_CH6 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH7 : string;
  attribute REG_HBM_MAP_T3_CH7 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH8 : string;
  attribute REG_HBM_MAP_T3_CH8 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH9 : string;
  attribute REG_HBM_MAP_T3_CH9 of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_MODE_SELECT : string;
  attribute REG_MODE_SELECT of bd_d758_S03_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_OUTSTANDING_RD_TXN : string;
  attribute REG_OUTSTANDING_RD_TXN of bd_d758_S03_AXI_nmu_0_top_INST : label is "7'b1000000";
  attribute REG_OUTSTANDING_WR_TXN : string;
  attribute REG_OUTSTANDING_WR_TXN of bd_d758_S03_AXI_nmu_0_top_INST : label is "7'b1000000";
  attribute REG_PRIORITY : string;
  attribute REG_PRIORITY of bd_d758_S03_AXI_nmu_0_top_INST : label is "2'b00";
  attribute REG_RD_AXPROT_SEL : string;
  attribute REG_RD_AXPROT_SEL of bd_d758_S03_AXI_nmu_0_top_INST : label is "6'b000000";
  attribute REG_RD_RATE_CREDIT_DROP : string;
  attribute REG_RD_RATE_CREDIT_DROP of bd_d758_S03_AXI_nmu_0_top_INST : label is "10'b0000000100";
  attribute REG_RD_RATE_CREDIT_LIMIT : string;
  attribute REG_RD_RATE_CREDIT_LIMIT of bd_d758_S03_AXI_nmu_0_top_INST : label is "13'b0000100000000";
  attribute REG_RD_VCA_TOKEN0 : string;
  attribute REG_RD_VCA_TOKEN0 of bd_d758_S03_AXI_nmu_0_top_INST : label is "8'b00110011";
  attribute REG_RPOISON_TO_SLVERR : string;
  attribute REG_RPOISON_TO_SLVERR of bd_d758_S03_AXI_nmu_0_top_INST : label is "1'b0";
  attribute REG_RROB_RAM_SETTING : string;
  attribute REG_RROB_RAM_SETTING of bd_d758_S03_AXI_nmu_0_top_INST : label is "9'b000010010";
  attribute REG_SMID_SEL : string;
  attribute REG_SMID_SEL of bd_d758_S03_AXI_nmu_0_top_INST : label is "20'b00000000000000000000";
  attribute REG_SRC : string;
  attribute REG_SRC of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b000111000000";
  attribute REG_TBASE_AXI_TIMEOUT : string;
  attribute REG_TBASE_AXI_TIMEOUT of bd_d758_S03_AXI_nmu_0_top_INST : label is "3'b001";
  attribute REG_TBASE_MODE_RLIMIT_RD : string;
  attribute REG_TBASE_MODE_RLIMIT_RD of bd_d758_S03_AXI_nmu_0_top_INST : label is "3'b010";
  attribute REG_TBASE_MODE_RLIMIT_WR : string;
  attribute REG_TBASE_MODE_RLIMIT_WR of bd_d758_S03_AXI_nmu_0_top_INST : label is "3'b010";
  attribute REG_TBASE_TRK_TIMEOUT : string;
  attribute REG_TBASE_TRK_TIMEOUT of bd_d758_S03_AXI_nmu_0_top_INST : label is "3'b001";
  attribute REG_VC_MAP : string;
  attribute REG_VC_MAP of bd_d758_S03_AXI_nmu_0_top_INST : label is "12'b111110101000";
  attribute REG_WBUF_LAUNCH_SIZE : string;
  attribute REG_WBUF_LAUNCH_SIZE of bd_d758_S03_AXI_nmu_0_top_INST : label is "6'b010000";
  attribute REG_WBUF_RAM_SETTING : string;
  attribute REG_WBUF_RAM_SETTING of bd_d758_S03_AXI_nmu_0_top_INST : label is "9'b000010010";
  attribute REG_WR_AXPROT_SEL : string;
  attribute REG_WR_AXPROT_SEL of bd_d758_S03_AXI_nmu_0_top_INST : label is "6'b000000";
  attribute REG_WR_RATE_CREDIT_DROP : string;
  attribute REG_WR_RATE_CREDIT_DROP of bd_d758_S03_AXI_nmu_0_top_INST : label is "10'b0000000100";
  attribute REG_WR_RATE_CREDIT_LIMIT : string;
  attribute REG_WR_RATE_CREDIT_LIMIT of bd_d758_S03_AXI_nmu_0_top_INST : label is "13'b0000100000000";
  attribute REG_WR_VCA_TOKEN0 : string;
  attribute REG_WR_VCA_TOKEN0 of bd_d758_S03_AXI_nmu_0_top_INST : label is "8'b00010000";
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARREADY : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARREADY";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARVALID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARVALID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWREADY : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWREADY";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWVALID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWVALID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_BREADY : signal is "xilinx.com:interface:aximm:1.0 SAXI4 BREADY";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_BVALID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 BVALID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RREADY : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RREADY";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RVALID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RVALID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_WREADY : signal is "xilinx.com:interface:aximm:1.0 SAXI4 WREADY";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_WVALID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 WVALID";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_IN_NOC_CREDIT_RDY : signal is "xilinx.com:interface:npp:1.0 SNPP CREDIT_RDY";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_OUT_NOC_CREDIT_RDY : signal is "xilinx.com:interface:npp:1.0 MNPP CREDIT_RDY";
  attribute dont_touch : string;
  attribute dont_touch of NMU : signal is "true";
  attribute X_INTERFACE_INFO of aclk : signal is "xilinx.com:signal:clock:1.0 aclk aclk";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of aclk : signal is "XIL_INTERFACENAME aclk, ASSOCIATED_BUSIF SAXI4:SAXI_STREAM, FREQ_HZ 100000000, PHASE 0.000";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARADDR : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARADDR";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARBURST : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARBURST";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARCACHE : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARCACHE";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARLEN : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARLEN";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARLOCK : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARLOCK";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARPROT : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARPROT";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARQOS : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARQOS";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARREGION : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARREGION";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARSIZE : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARSIZE";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARUSER : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARUSER";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWADDR : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWADDR";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWBURST : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWBURST";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWCACHE : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWCACHE";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWLEN : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWLEN";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWLOCK : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWLOCK";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWPROT : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWPROT";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWQOS : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWQOS";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWREGION : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWREGION";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWSIZE : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWSIZE";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWUSER : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWUSER";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_BID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 BID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_BRESP : signal is "xilinx.com:interface:aximm:1.0 SAXI4 BRESP";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RDATA : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RDATA";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RLAST : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RLAST";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RRESP : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RRESP";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RUSER : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RUSER";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_WDATA : signal is "xilinx.com:interface:aximm:1.0 SAXI4 WDATA";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_WLAST : signal is "xilinx.com:interface:aximm:1.0 SAXI4 WLAST";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_WSTRB : signal is "xilinx.com:interface:aximm:1.0 SAXI4 WSTRB";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_WUSER : signal is "xilinx.com:interface:aximm:1.0 SAXI4 WUSER";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_IN_NOC_CREDIT_RETURN : signal is "xilinx.com:interface:npp:1.0 SNPP CREDIT_RETURN";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_IN_NOC_FLIT : signal is "xilinx.com:interface:npp:1.0 SNPP FLIT";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_IN_NOC_VALID : signal is "xilinx.com:interface:npp:1.0 SNPP VALID";
  attribute X_INTERFACE_PARAMETER of IF_NOC_NPP_IN_NOC_VALID : signal is "XIL_INTERFACENAME SNPP, IN_SYNTHESIS_HDL NO, CAN_DEBUG false";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_OUT_NOC_CREDIT_RETURN : signal is "xilinx.com:interface:npp:1.0 MNPP CREDIT_RETURN";
  attribute X_INTERFACE_PARAMETER of IF_NOC_NPP_OUT_NOC_CREDIT_RETURN : signal is "XIL_INTERFACENAME MNPP, IN_SYNTHESIS_HDL NO, CAN_DEBUG false";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_OUT_NOC_FLIT : signal is "xilinx.com:interface:npp:1.0 MNPP FLIT";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_OUT_NOC_VALID : signal is "xilinx.com:interface:npp:1.0 MNPP VALID";
begin
bd_d758_S03_AXI_nmu_0_top_INST: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0_top
     port map (
      AXI_IN => AXI_IN,
      IF_NOC_AXI_ARADDR(63 downto 0) => IF_NOC_AXI_ARADDR(63 downto 0),
      IF_NOC_AXI_ARBURST(1 downto 0) => IF_NOC_AXI_ARBURST(1 downto 0),
      IF_NOC_AXI_ARCACHE(3 downto 0) => IF_NOC_AXI_ARCACHE(3 downto 0),
      IF_NOC_AXI_ARID(15 downto 0) => IF_NOC_AXI_ARID(15 downto 0),
      IF_NOC_AXI_ARLEN(7 downto 0) => IF_NOC_AXI_ARLEN(7 downto 0),
      IF_NOC_AXI_ARLOCK(0) => IF_NOC_AXI_ARLOCK(0),
      IF_NOC_AXI_ARPROT(2 downto 0) => IF_NOC_AXI_ARPROT(2 downto 0),
      IF_NOC_AXI_ARQOS(3 downto 0) => IF_NOC_AXI_ARQOS(3 downto 0),
      IF_NOC_AXI_ARREADY => IF_NOC_AXI_ARREADY,
      IF_NOC_AXI_ARREGION(3 downto 0) => IF_NOC_AXI_ARREGION(3 downto 0),
      IF_NOC_AXI_ARSIZE(2 downto 0) => IF_NOC_AXI_ARSIZE(2 downto 0),
      IF_NOC_AXI_ARUSER(17 downto 0) => IF_NOC_AXI_ARUSER(17 downto 0),
      IF_NOC_AXI_ARVALID => IF_NOC_AXI_ARVALID,
      IF_NOC_AXI_AWADDR(63 downto 0) => IF_NOC_AXI_AWADDR(63 downto 0),
      IF_NOC_AXI_AWBURST(1 downto 0) => IF_NOC_AXI_AWBURST(1 downto 0),
      IF_NOC_AXI_AWCACHE(3 downto 0) => IF_NOC_AXI_AWCACHE(3 downto 0),
      IF_NOC_AXI_AWID(15 downto 0) => IF_NOC_AXI_AWID(15 downto 0),
      IF_NOC_AXI_AWLEN(7 downto 0) => IF_NOC_AXI_AWLEN(7 downto 0),
      IF_NOC_AXI_AWLOCK(0) => IF_NOC_AXI_AWLOCK(0),
      IF_NOC_AXI_AWPROT(2 downto 0) => IF_NOC_AXI_AWPROT(2 downto 0),
      IF_NOC_AXI_AWQOS(3 downto 0) => IF_NOC_AXI_AWQOS(3 downto 0),
      IF_NOC_AXI_AWREADY => IF_NOC_AXI_AWREADY,
      IF_NOC_AXI_AWREGION(3 downto 0) => IF_NOC_AXI_AWREGION(3 downto 0),
      IF_NOC_AXI_AWSIZE(2 downto 0) => IF_NOC_AXI_AWSIZE(2 downto 0),
      IF_NOC_AXI_AWUSER(17 downto 0) => IF_NOC_AXI_AWUSER(17 downto 0),
      IF_NOC_AXI_AWVALID => IF_NOC_AXI_AWVALID,
      IF_NOC_AXI_BID(15 downto 0) => IF_NOC_AXI_BID(15 downto 0),
      IF_NOC_AXI_BREADY => IF_NOC_AXI_BREADY,
      IF_NOC_AXI_BRESP(1 downto 0) => IF_NOC_AXI_BRESP(1 downto 0),
      IF_NOC_AXI_BVALID => IF_NOC_AXI_BVALID,
      IF_NOC_AXI_RDATA(127 downto 0) => IF_NOC_AXI_RDATA(127 downto 0),
      IF_NOC_AXI_RID(15 downto 0) => IF_NOC_AXI_RID(15 downto 0),
      IF_NOC_AXI_RLAST(0) => IF_NOC_AXI_RLAST(0),
      IF_NOC_AXI_RREADY => IF_NOC_AXI_RREADY,
      IF_NOC_AXI_RRESP(1 downto 0) => IF_NOC_AXI_RRESP(1 downto 0),
      IF_NOC_AXI_RUSER(16 downto 0) => IF_NOC_AXI_RUSER(16 downto 0),
      IF_NOC_AXI_RVALID => IF_NOC_AXI_RVALID,
      IF_NOC_AXI_WDATA(127 downto 0) => IF_NOC_AXI_WDATA(127 downto 0),
      IF_NOC_AXI_WLAST(0) => IF_NOC_AXI_WLAST(0),
      IF_NOC_AXI_WREADY => IF_NOC_AXI_WREADY,
      IF_NOC_AXI_WSTRB(15 downto 0) => IF_NOC_AXI_WSTRB(15 downto 0),
      IF_NOC_AXI_WUSER(16 downto 0) => IF_NOC_AXI_WUSER(16 downto 0),
      IF_NOC_AXI_WVALID => IF_NOC_AXI_WVALID,
      IF_NOC_NPP_IN_NOC_CREDIT_RDY => IF_NOC_NPP_IN_NOC_CREDIT_RDY,
      IF_NOC_NPP_IN_NOC_CREDIT_RETURN(7 downto 0) => IF_NOC_NPP_IN_NOC_CREDIT_RETURN(7 downto 0),
      IF_NOC_NPP_IN_NOC_FLIT(181 downto 0) => IF_NOC_NPP_IN_NOC_FLIT(181 downto 0),
      IF_NOC_NPP_IN_NOC_VALID(7 downto 0) => IF_NOC_NPP_IN_NOC_VALID(7 downto 0),
      IF_NOC_NPP_OUT_NOC_CREDIT_RDY => IF_NOC_NPP_OUT_NOC_CREDIT_RDY,
      IF_NOC_NPP_OUT_NOC_CREDIT_RETURN(7 downto 0) => IF_NOC_NPP_OUT_NOC_CREDIT_RETURN(7 downto 0),
      IF_NOC_NPP_OUT_NOC_FLIT(181 downto 0) => IF_NOC_NPP_OUT_NOC_FLIT(181 downto 0),
      IF_NOC_NPP_OUT_NOC_VALID(7 downto 0) => IF_NOC_NPP_OUT_NOC_VALID(7 downto 0),
      NMU => NMU,
      NMU_RD_DEST_MODE => NMU_RD_DEST_MODE,
      NMU_RD_USR_DST(11 downto 0) => NMU_RD_USR_DST(11 downto 0),
      NMU_WR_DEST_MODE => NMU_WR_DEST_MODE,
      NMU_WR_USR_DST(11 downto 0) => NMU_WR_USR_DST(11 downto 0),
      aclk => aclk
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0 is
  port (
    IF_NOC_AXI_WVALID : in STD_LOGIC;
    IF_NOC_AXI_WREADY : out STD_LOGIC;
    IF_NOC_AXI_WLAST : in STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_AWID : in STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_WDATA : in STD_LOGIC_VECTOR ( 127 downto 0 );
    IF_NOC_AXI_WSTRB : in STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_ARREADY : out STD_LOGIC;
    IF_NOC_AXI_AWREADY : out STD_LOGIC;
    IF_NOC_AXI_BID : out STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_BRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_BVALID : out STD_LOGIC;
    IF_NOC_AXI_RDATA : out STD_LOGIC_VECTOR ( 127 downto 0 );
    IF_NOC_AXI_RID : out STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_RLAST : out STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_RRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_RUSER : out STD_LOGIC_VECTOR ( 16 downto 0 );
    IF_NOC_AXI_RVALID : out STD_LOGIC;
    IF_NOC_AXI_ARADDR : in STD_LOGIC_VECTOR ( 63 downto 0 );
    IF_NOC_AXI_ARBURST : in STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_ARCACHE : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_ARID : in STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_ARLEN : in STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_AXI_ARLOCK : in STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_ARPROT : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_ARQOS : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_ARREGION : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_ARSIZE : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_ARUSER : in STD_LOGIC_VECTOR ( 17 downto 0 );
    IF_NOC_AXI_ARVALID : in STD_LOGIC;
    IF_NOC_AXI_AWADDR : in STD_LOGIC_VECTOR ( 63 downto 0 );
    IF_NOC_AXI_AWBURST : in STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_AWCACHE : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_AWLEN : in STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_AXI_AWLOCK : in STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_AWPROT : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_AWQOS : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_AWREGION : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_AWSIZE : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_AWUSER : in STD_LOGIC_VECTOR ( 17 downto 0 );
    IF_NOC_AXI_AWVALID : in STD_LOGIC;
    IF_NOC_AXI_BREADY : in STD_LOGIC;
    IF_NOC_AXI_RREADY : in STD_LOGIC;
    IF_NOC_AXI_WUSER : in STD_LOGIC_VECTOR ( 16 downto 0 );
    NMU_RD_DEST_MODE : in STD_LOGIC;
    NMU_WR_DEST_MODE : in STD_LOGIC;
    IF_NOC_NPP_IN_NOC_CREDIT_RETURN : out STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_NPP_OUT_NOC_CREDIT_RDY : out STD_LOGIC;
    IF_NOC_NPP_OUT_NOC_FLIT : out STD_LOGIC_VECTOR ( 181 downto 0 );
    IF_NOC_NPP_OUT_NOC_VALID : out STD_LOGIC_VECTOR ( 7 downto 0 );
    aclk : in STD_LOGIC;
    IF_NOC_NPP_IN_NOC_CREDIT_RDY : in STD_LOGIC;
    IF_NOC_NPP_IN_NOC_FLIT : in STD_LOGIC_VECTOR ( 181 downto 0 );
    IF_NOC_NPP_IN_NOC_VALID : in STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_NPP_OUT_NOC_CREDIT_RETURN : in STD_LOGIC_VECTOR ( 7 downto 0 );
    NMU : out STD_LOGIC;
    AXI_IN : in STD_LOGIC;
    NMU_WR_USR_DST : in STD_LOGIC_VECTOR ( 11 downto 0 );
    NMU_RD_USR_DST : in STD_LOGIC_VECTOR ( 11 downto 0 )
  );
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0 : entity is "noc_nmu_0,noc_nmu_v1_0_4_0,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0 : entity is "yes";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0 : entity is "noc_nmu_v1_0_4_0,Vivado 2018.1.0";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0 is
  attribute REG_ADDR_DST0 : string;
  attribute REG_ADDR_DST0 of bd_d758_S04_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST1 : string;
  attribute REG_ADDR_DST1 of bd_d758_S04_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST10 : string;
  attribute REG_ADDR_DST10 of bd_d758_S04_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST11 : string;
  attribute REG_ADDR_DST11 of bd_d758_S04_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST12 : string;
  attribute REG_ADDR_DST12 of bd_d758_S04_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST13 : string;
  attribute REG_ADDR_DST13 of bd_d758_S04_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST14 : string;
  attribute REG_ADDR_DST14 of bd_d758_S04_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST15 : string;
  attribute REG_ADDR_DST15 of bd_d758_S04_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST2 : string;
  attribute REG_ADDR_DST2 of bd_d758_S04_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST3 : string;
  attribute REG_ADDR_DST3 of bd_d758_S04_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST4 : string;
  attribute REG_ADDR_DST4 of bd_d758_S04_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST5 : string;
  attribute REG_ADDR_DST5 of bd_d758_S04_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST6 : string;
  attribute REG_ADDR_DST6 of bd_d758_S04_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST7 : string;
  attribute REG_ADDR_DST7 of bd_d758_S04_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST8 : string;
  attribute REG_ADDR_DST8 of bd_d758_S04_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST9 : string;
  attribute REG_ADDR_DST9 of bd_d758_S04_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_ENABLE : string;
  attribute REG_ADDR_ENABLE of bd_d758_S04_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_MADDR0 : string;
  attribute REG_ADDR_MADDR0 of bd_d758_S04_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR1 : string;
  attribute REG_ADDR_MADDR1 of bd_d758_S04_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR10 : string;
  attribute REG_ADDR_MADDR10 of bd_d758_S04_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR11 : string;
  attribute REG_ADDR_MADDR11 of bd_d758_S04_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR12 : string;
  attribute REG_ADDR_MADDR12 of bd_d758_S04_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR13 : string;
  attribute REG_ADDR_MADDR13 of bd_d758_S04_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR14 : string;
  attribute REG_ADDR_MADDR14 of bd_d758_S04_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR15 : string;
  attribute REG_ADDR_MADDR15 of bd_d758_S04_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR2 : string;
  attribute REG_ADDR_MADDR2 of bd_d758_S04_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR3 : string;
  attribute REG_ADDR_MADDR3 of bd_d758_S04_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR4 : string;
  attribute REG_ADDR_MADDR4 of bd_d758_S04_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR5 : string;
  attribute REG_ADDR_MADDR5 of bd_d758_S04_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR6 : string;
  attribute REG_ADDR_MADDR6 of bd_d758_S04_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR7 : string;
  attribute REG_ADDR_MADDR7 of bd_d758_S04_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR8 : string;
  attribute REG_ADDR_MADDR8 of bd_d758_S04_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR9 : string;
  attribute REG_ADDR_MADDR9 of bd_d758_S04_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK0 : string;
  attribute REG_ADDR_MASK0 of bd_d758_S04_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK1 : string;
  attribute REG_ADDR_MASK1 of bd_d758_S04_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK10 : string;
  attribute REG_ADDR_MASK10 of bd_d758_S04_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK11 : string;
  attribute REG_ADDR_MASK11 of bd_d758_S04_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK12 : string;
  attribute REG_ADDR_MASK12 of bd_d758_S04_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK13 : string;
  attribute REG_ADDR_MASK13 of bd_d758_S04_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK14 : string;
  attribute REG_ADDR_MASK14 of bd_d758_S04_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK15 : string;
  attribute REG_ADDR_MASK15 of bd_d758_S04_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK2 : string;
  attribute REG_ADDR_MASK2 of bd_d758_S04_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK3 : string;
  attribute REG_ADDR_MASK3 of bd_d758_S04_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK4 : string;
  attribute REG_ADDR_MASK4 of bd_d758_S04_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK5 : string;
  attribute REG_ADDR_MASK5 of bd_d758_S04_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK6 : string;
  attribute REG_ADDR_MASK6 of bd_d758_S04_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK7 : string;
  attribute REG_ADDR_MASK7 of bd_d758_S04_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK8 : string;
  attribute REG_ADDR_MASK8 of bd_d758_S04_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK9 : string;
  attribute REG_ADDR_MASK9 of bd_d758_S04_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_REMAP : string;
  attribute REG_ADDR_REMAP of bd_d758_S04_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_RPADDR0 : string;
  attribute REG_ADDR_RPADDR0 of bd_d758_S04_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR1 : string;
  attribute REG_ADDR_RPADDR1 of bd_d758_S04_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR10 : string;
  attribute REG_ADDR_RPADDR10 of bd_d758_S04_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR11 : string;
  attribute REG_ADDR_RPADDR11 of bd_d758_S04_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR12 : string;
  attribute REG_ADDR_RPADDR12 of bd_d758_S04_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR13 : string;
  attribute REG_ADDR_RPADDR13 of bd_d758_S04_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR14 : string;
  attribute REG_ADDR_RPADDR14 of bd_d758_S04_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR15 : string;
  attribute REG_ADDR_RPADDR15 of bd_d758_S04_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR2 : string;
  attribute REG_ADDR_RPADDR2 of bd_d758_S04_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR3 : string;
  attribute REG_ADDR_RPADDR3 of bd_d758_S04_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR4 : string;
  attribute REG_ADDR_RPADDR4 of bd_d758_S04_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR5 : string;
  attribute REG_ADDR_RPADDR5 of bd_d758_S04_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR6 : string;
  attribute REG_ADDR_RPADDR6 of bd_d758_S04_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR7 : string;
  attribute REG_ADDR_RPADDR7 of bd_d758_S04_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR8 : string;
  attribute REG_ADDR_RPADDR8 of bd_d758_S04_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR9 : string;
  attribute REG_ADDR_RPADDR9 of bd_d758_S04_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADR_MAP_CPM : string;
  attribute REG_ADR_MAP_CPM of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_FPD_AFI_0 : string;
  attribute REG_ADR_MAP_FPD_AFI_0 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_FPD_AFI_1 : string;
  attribute REG_ADR_MAP_FPD_AFI_1 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_LPD_AFI_FS : string;
  attribute REG_ADR_MAP_LPD_AFI_FS of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_0 : string;
  attribute REG_ADR_MAP_ME_ARRAY_0 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_1 : string;
  attribute REG_ADR_MAP_ME_ARRAY_1 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_2 : string;
  attribute REG_ADR_MAP_ME_ARRAY_2 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_3 : string;
  attribute REG_ADR_MAP_ME_ARRAY_3 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_PCIE : string;
  attribute REG_ADR_MAP_PCIE of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_PMC : string;
  attribute REG_ADR_MAP_PMC of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_0 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_0 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_1 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_1 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_2 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_2 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_3 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_3 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_QSPI : string;
  attribute REG_ADR_MAP_QSPI of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_STM_GIC : string;
  attribute REG_ADR_MAP_STM_GIC of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_XPDS : string;
  attribute REG_ADR_MAP_XPDS of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_AXI_NON_MOD_DISABLE : string;
  attribute REG_AXI_NON_MOD_DISABLE of bd_d758_S04_AXI_nmu_0_top_INST : label is "1'b0";
  attribute REG_AXI_PAR_CHK : string;
  attribute REG_AXI_PAR_CHK of bd_d758_S04_AXI_nmu_0_top_INST : label is "2'b00";
  attribute REG_CHOPSIZE : string;
  attribute REG_CHOPSIZE of bd_d758_S04_AXI_nmu_0_top_INST : label is "4'b1010";
  attribute REG_DDR_ADR_MAP0 : string;
  attribute REG_DDR_ADR_MAP0 of bd_d758_S04_AXI_nmu_0_top_INST : label is "15'b110010010010010";
  attribute REG_DDR_ADR_MAP1 : string;
  attribute REG_DDR_ADR_MAP1 of bd_d758_S04_AXI_nmu_0_top_INST : label is "15'b010001000001000";
  attribute REG_DDR_ADR_MAP2 : string;
  attribute REG_DDR_ADR_MAP2 of bd_d758_S04_AXI_nmu_0_top_INST : label is "15'b001111111111111";
  attribute REG_DDR_ADR_MAP3 : string;
  attribute REG_DDR_ADR_MAP3 of bd_d758_S04_AXI_nmu_0_top_INST : label is "15'b010001000001000";
  attribute REG_DDR_ADR_MAP4 : string;
  attribute REG_DDR_ADR_MAP4 of bd_d758_S04_AXI_nmu_0_top_INST : label is "15'b001111111111111";
  attribute REG_DDR_ADR_MAP5 : string;
  attribute REG_DDR_ADR_MAP5 of bd_d758_S04_AXI_nmu_0_top_INST : label is "15'b001111111111111";
  attribute REG_DDR_ADR_MAP6 : string;
  attribute REG_DDR_ADR_MAP6 of bd_d758_S04_AXI_nmu_0_top_INST : label is "15'b001111111111111";
  attribute REG_DDR_DST_MAP0 : string;
  attribute REG_DDR_DST_MAP0 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b001000000000";
  attribute REG_DDR_DST_MAP1 : string;
  attribute REG_DDR_DST_MAP1 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b001001000000";
  attribute REG_DDR_DST_MAP2 : string;
  attribute REG_DDR_DST_MAP2 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b001010000000";
  attribute REG_DDR_DST_MAP3 : string;
  attribute REG_DDR_DST_MAP3 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_DDR_DST_MAP4 : string;
  attribute REG_DDR_DST_MAP4 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_DDR_DST_MAP5 : string;
  attribute REG_DDR_DST_MAP5 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_DDR_DST_MAP6 : string;
  attribute REG_DDR_DST_MAP6 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_DDR_DST_MAP7 : string;
  attribute REG_DDR_DST_MAP7 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_DWIDTH : string;
  attribute REG_DWIDTH of bd_d758_S04_AXI_nmu_0_top_INST : label is "3'b100";
  attribute REG_ECC_CHK_EN : string;
  attribute REG_ECC_CHK_EN of bd_d758_S04_AXI_nmu_0_top_INST : label is "1'b1";
  attribute REG_HBM_MAP_T0_CH0 : string;
  attribute REG_HBM_MAP_T0_CH0 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH1 : string;
  attribute REG_HBM_MAP_T0_CH1 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH10 : string;
  attribute REG_HBM_MAP_T0_CH10 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH11 : string;
  attribute REG_HBM_MAP_T0_CH11 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH12 : string;
  attribute REG_HBM_MAP_T0_CH12 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH13 : string;
  attribute REG_HBM_MAP_T0_CH13 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH14 : string;
  attribute REG_HBM_MAP_T0_CH14 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH15 : string;
  attribute REG_HBM_MAP_T0_CH15 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH2 : string;
  attribute REG_HBM_MAP_T0_CH2 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH3 : string;
  attribute REG_HBM_MAP_T0_CH3 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH4 : string;
  attribute REG_HBM_MAP_T0_CH4 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH5 : string;
  attribute REG_HBM_MAP_T0_CH5 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH6 : string;
  attribute REG_HBM_MAP_T0_CH6 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH7 : string;
  attribute REG_HBM_MAP_T0_CH7 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH8 : string;
  attribute REG_HBM_MAP_T0_CH8 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH9 : string;
  attribute REG_HBM_MAP_T0_CH9 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH0 : string;
  attribute REG_HBM_MAP_T1_CH0 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH1 : string;
  attribute REG_HBM_MAP_T1_CH1 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH10 : string;
  attribute REG_HBM_MAP_T1_CH10 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH11 : string;
  attribute REG_HBM_MAP_T1_CH11 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH12 : string;
  attribute REG_HBM_MAP_T1_CH12 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH13 : string;
  attribute REG_HBM_MAP_T1_CH13 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH14 : string;
  attribute REG_HBM_MAP_T1_CH14 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH15 : string;
  attribute REG_HBM_MAP_T1_CH15 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH2 : string;
  attribute REG_HBM_MAP_T1_CH2 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH3 : string;
  attribute REG_HBM_MAP_T1_CH3 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH4 : string;
  attribute REG_HBM_MAP_T1_CH4 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH5 : string;
  attribute REG_HBM_MAP_T1_CH5 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH6 : string;
  attribute REG_HBM_MAP_T1_CH6 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH7 : string;
  attribute REG_HBM_MAP_T1_CH7 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH8 : string;
  attribute REG_HBM_MAP_T1_CH8 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH9 : string;
  attribute REG_HBM_MAP_T1_CH9 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH0 : string;
  attribute REG_HBM_MAP_T2_CH0 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH1 : string;
  attribute REG_HBM_MAP_T2_CH1 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH10 : string;
  attribute REG_HBM_MAP_T2_CH10 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH11 : string;
  attribute REG_HBM_MAP_T2_CH11 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH12 : string;
  attribute REG_HBM_MAP_T2_CH12 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH13 : string;
  attribute REG_HBM_MAP_T2_CH13 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH14 : string;
  attribute REG_HBM_MAP_T2_CH14 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH15 : string;
  attribute REG_HBM_MAP_T2_CH15 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH2 : string;
  attribute REG_HBM_MAP_T2_CH2 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH3 : string;
  attribute REG_HBM_MAP_T2_CH3 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH4 : string;
  attribute REG_HBM_MAP_T2_CH4 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH5 : string;
  attribute REG_HBM_MAP_T2_CH5 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH6 : string;
  attribute REG_HBM_MAP_T2_CH6 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH7 : string;
  attribute REG_HBM_MAP_T2_CH7 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH8 : string;
  attribute REG_HBM_MAP_T2_CH8 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH9 : string;
  attribute REG_HBM_MAP_T2_CH9 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH0 : string;
  attribute REG_HBM_MAP_T3_CH0 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH1 : string;
  attribute REG_HBM_MAP_T3_CH1 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH10 : string;
  attribute REG_HBM_MAP_T3_CH10 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH11 : string;
  attribute REG_HBM_MAP_T3_CH11 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH12 : string;
  attribute REG_HBM_MAP_T3_CH12 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH13 : string;
  attribute REG_HBM_MAP_T3_CH13 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH14 : string;
  attribute REG_HBM_MAP_T3_CH14 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH15 : string;
  attribute REG_HBM_MAP_T3_CH15 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH2 : string;
  attribute REG_HBM_MAP_T3_CH2 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH3 : string;
  attribute REG_HBM_MAP_T3_CH3 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH4 : string;
  attribute REG_HBM_MAP_T3_CH4 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH5 : string;
  attribute REG_HBM_MAP_T3_CH5 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH6 : string;
  attribute REG_HBM_MAP_T3_CH6 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH7 : string;
  attribute REG_HBM_MAP_T3_CH7 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH8 : string;
  attribute REG_HBM_MAP_T3_CH8 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH9 : string;
  attribute REG_HBM_MAP_T3_CH9 of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_MODE_SELECT : string;
  attribute REG_MODE_SELECT of bd_d758_S04_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_OUTSTANDING_RD_TXN : string;
  attribute REG_OUTSTANDING_RD_TXN of bd_d758_S04_AXI_nmu_0_top_INST : label is "7'b1000000";
  attribute REG_OUTSTANDING_WR_TXN : string;
  attribute REG_OUTSTANDING_WR_TXN of bd_d758_S04_AXI_nmu_0_top_INST : label is "7'b1000000";
  attribute REG_PRIORITY : string;
  attribute REG_PRIORITY of bd_d758_S04_AXI_nmu_0_top_INST : label is "2'b00";
  attribute REG_RD_AXPROT_SEL : string;
  attribute REG_RD_AXPROT_SEL of bd_d758_S04_AXI_nmu_0_top_INST : label is "6'b000000";
  attribute REG_RD_RATE_CREDIT_DROP : string;
  attribute REG_RD_RATE_CREDIT_DROP of bd_d758_S04_AXI_nmu_0_top_INST : label is "10'b0000000100";
  attribute REG_RD_RATE_CREDIT_LIMIT : string;
  attribute REG_RD_RATE_CREDIT_LIMIT of bd_d758_S04_AXI_nmu_0_top_INST : label is "13'b0000100000000";
  attribute REG_RD_VCA_TOKEN0 : string;
  attribute REG_RD_VCA_TOKEN0 of bd_d758_S04_AXI_nmu_0_top_INST : label is "8'b00110011";
  attribute REG_RPOISON_TO_SLVERR : string;
  attribute REG_RPOISON_TO_SLVERR of bd_d758_S04_AXI_nmu_0_top_INST : label is "1'b0";
  attribute REG_RROB_RAM_SETTING : string;
  attribute REG_RROB_RAM_SETTING of bd_d758_S04_AXI_nmu_0_top_INST : label is "9'b000010010";
  attribute REG_SMID_SEL : string;
  attribute REG_SMID_SEL of bd_d758_S04_AXI_nmu_0_top_INST : label is "20'b00000000000000000000";
  attribute REG_SRC : string;
  attribute REG_SRC of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b000010000000";
  attribute REG_TBASE_AXI_TIMEOUT : string;
  attribute REG_TBASE_AXI_TIMEOUT of bd_d758_S04_AXI_nmu_0_top_INST : label is "3'b001";
  attribute REG_TBASE_MODE_RLIMIT_RD : string;
  attribute REG_TBASE_MODE_RLIMIT_RD of bd_d758_S04_AXI_nmu_0_top_INST : label is "3'b010";
  attribute REG_TBASE_MODE_RLIMIT_WR : string;
  attribute REG_TBASE_MODE_RLIMIT_WR of bd_d758_S04_AXI_nmu_0_top_INST : label is "3'b010";
  attribute REG_TBASE_TRK_TIMEOUT : string;
  attribute REG_TBASE_TRK_TIMEOUT of bd_d758_S04_AXI_nmu_0_top_INST : label is "3'b001";
  attribute REG_VC_MAP : string;
  attribute REG_VC_MAP of bd_d758_S04_AXI_nmu_0_top_INST : label is "12'b111110101000";
  attribute REG_WBUF_LAUNCH_SIZE : string;
  attribute REG_WBUF_LAUNCH_SIZE of bd_d758_S04_AXI_nmu_0_top_INST : label is "6'b010000";
  attribute REG_WBUF_RAM_SETTING : string;
  attribute REG_WBUF_RAM_SETTING of bd_d758_S04_AXI_nmu_0_top_INST : label is "9'b000010010";
  attribute REG_WR_AXPROT_SEL : string;
  attribute REG_WR_AXPROT_SEL of bd_d758_S04_AXI_nmu_0_top_INST : label is "6'b000000";
  attribute REG_WR_RATE_CREDIT_DROP : string;
  attribute REG_WR_RATE_CREDIT_DROP of bd_d758_S04_AXI_nmu_0_top_INST : label is "10'b0000000100";
  attribute REG_WR_RATE_CREDIT_LIMIT : string;
  attribute REG_WR_RATE_CREDIT_LIMIT of bd_d758_S04_AXI_nmu_0_top_INST : label is "13'b0000100000000";
  attribute REG_WR_VCA_TOKEN0 : string;
  attribute REG_WR_VCA_TOKEN0 of bd_d758_S04_AXI_nmu_0_top_INST : label is "8'b00010000";
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARREADY : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARREADY";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARVALID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARVALID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWREADY : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWREADY";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWVALID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWVALID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_BREADY : signal is "xilinx.com:interface:aximm:1.0 SAXI4 BREADY";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_BVALID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 BVALID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RREADY : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RREADY";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RVALID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RVALID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_WREADY : signal is "xilinx.com:interface:aximm:1.0 SAXI4 WREADY";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_WVALID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 WVALID";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_IN_NOC_CREDIT_RDY : signal is "xilinx.com:interface:npp:1.0 SNPP CREDIT_RDY";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_OUT_NOC_CREDIT_RDY : signal is "xilinx.com:interface:npp:1.0 MNPP CREDIT_RDY";
  attribute dont_touch : string;
  attribute dont_touch of NMU : signal is "true";
  attribute X_INTERFACE_INFO of aclk : signal is "xilinx.com:signal:clock:1.0 aclk aclk";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of aclk : signal is "XIL_INTERFACENAME aclk, ASSOCIATED_BUSIF SAXI4:SAXI_STREAM, FREQ_HZ 100000000, PHASE 0.000";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARADDR : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARADDR";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARBURST : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARBURST";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARCACHE : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARCACHE";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARLEN : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARLEN";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARLOCK : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARLOCK";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARPROT : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARPROT";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARQOS : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARQOS";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARREGION : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARREGION";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARSIZE : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARSIZE";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARUSER : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARUSER";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWADDR : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWADDR";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWBURST : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWBURST";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWCACHE : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWCACHE";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWLEN : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWLEN";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWLOCK : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWLOCK";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWPROT : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWPROT";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWQOS : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWQOS";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWREGION : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWREGION";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWSIZE : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWSIZE";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWUSER : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWUSER";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_BID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 BID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_BRESP : signal is "xilinx.com:interface:aximm:1.0 SAXI4 BRESP";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RDATA : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RDATA";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RLAST : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RLAST";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RRESP : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RRESP";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RUSER : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RUSER";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_WDATA : signal is "xilinx.com:interface:aximm:1.0 SAXI4 WDATA";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_WLAST : signal is "xilinx.com:interface:aximm:1.0 SAXI4 WLAST";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_WSTRB : signal is "xilinx.com:interface:aximm:1.0 SAXI4 WSTRB";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_WUSER : signal is "xilinx.com:interface:aximm:1.0 SAXI4 WUSER";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_IN_NOC_CREDIT_RETURN : signal is "xilinx.com:interface:npp:1.0 SNPP CREDIT_RETURN";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_IN_NOC_FLIT : signal is "xilinx.com:interface:npp:1.0 SNPP FLIT";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_IN_NOC_VALID : signal is "xilinx.com:interface:npp:1.0 SNPP VALID";
  attribute X_INTERFACE_PARAMETER of IF_NOC_NPP_IN_NOC_VALID : signal is "XIL_INTERFACENAME SNPP, IN_SYNTHESIS_HDL NO, CAN_DEBUG false";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_OUT_NOC_CREDIT_RETURN : signal is "xilinx.com:interface:npp:1.0 MNPP CREDIT_RETURN";
  attribute X_INTERFACE_PARAMETER of IF_NOC_NPP_OUT_NOC_CREDIT_RETURN : signal is "XIL_INTERFACENAME MNPP, IN_SYNTHESIS_HDL NO, CAN_DEBUG false";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_OUT_NOC_FLIT : signal is "xilinx.com:interface:npp:1.0 MNPP FLIT";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_OUT_NOC_VALID : signal is "xilinx.com:interface:npp:1.0 MNPP VALID";
begin
bd_d758_S04_AXI_nmu_0_top_INST: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0_top
     port map (
      AXI_IN => AXI_IN,
      IF_NOC_AXI_ARADDR(63 downto 0) => IF_NOC_AXI_ARADDR(63 downto 0),
      IF_NOC_AXI_ARBURST(1 downto 0) => IF_NOC_AXI_ARBURST(1 downto 0),
      IF_NOC_AXI_ARCACHE(3 downto 0) => IF_NOC_AXI_ARCACHE(3 downto 0),
      IF_NOC_AXI_ARID(15 downto 0) => IF_NOC_AXI_ARID(15 downto 0),
      IF_NOC_AXI_ARLEN(7 downto 0) => IF_NOC_AXI_ARLEN(7 downto 0),
      IF_NOC_AXI_ARLOCK(0) => IF_NOC_AXI_ARLOCK(0),
      IF_NOC_AXI_ARPROT(2 downto 0) => IF_NOC_AXI_ARPROT(2 downto 0),
      IF_NOC_AXI_ARQOS(3 downto 0) => IF_NOC_AXI_ARQOS(3 downto 0),
      IF_NOC_AXI_ARREADY => IF_NOC_AXI_ARREADY,
      IF_NOC_AXI_ARREGION(3 downto 0) => IF_NOC_AXI_ARREGION(3 downto 0),
      IF_NOC_AXI_ARSIZE(2 downto 0) => IF_NOC_AXI_ARSIZE(2 downto 0),
      IF_NOC_AXI_ARUSER(17 downto 0) => IF_NOC_AXI_ARUSER(17 downto 0),
      IF_NOC_AXI_ARVALID => IF_NOC_AXI_ARVALID,
      IF_NOC_AXI_AWADDR(63 downto 0) => IF_NOC_AXI_AWADDR(63 downto 0),
      IF_NOC_AXI_AWBURST(1 downto 0) => IF_NOC_AXI_AWBURST(1 downto 0),
      IF_NOC_AXI_AWCACHE(3 downto 0) => IF_NOC_AXI_AWCACHE(3 downto 0),
      IF_NOC_AXI_AWID(15 downto 0) => IF_NOC_AXI_AWID(15 downto 0),
      IF_NOC_AXI_AWLEN(7 downto 0) => IF_NOC_AXI_AWLEN(7 downto 0),
      IF_NOC_AXI_AWLOCK(0) => IF_NOC_AXI_AWLOCK(0),
      IF_NOC_AXI_AWPROT(2 downto 0) => IF_NOC_AXI_AWPROT(2 downto 0),
      IF_NOC_AXI_AWQOS(3 downto 0) => IF_NOC_AXI_AWQOS(3 downto 0),
      IF_NOC_AXI_AWREADY => IF_NOC_AXI_AWREADY,
      IF_NOC_AXI_AWREGION(3 downto 0) => IF_NOC_AXI_AWREGION(3 downto 0),
      IF_NOC_AXI_AWSIZE(2 downto 0) => IF_NOC_AXI_AWSIZE(2 downto 0),
      IF_NOC_AXI_AWUSER(17 downto 0) => IF_NOC_AXI_AWUSER(17 downto 0),
      IF_NOC_AXI_AWVALID => IF_NOC_AXI_AWVALID,
      IF_NOC_AXI_BID(15 downto 0) => IF_NOC_AXI_BID(15 downto 0),
      IF_NOC_AXI_BREADY => IF_NOC_AXI_BREADY,
      IF_NOC_AXI_BRESP(1 downto 0) => IF_NOC_AXI_BRESP(1 downto 0),
      IF_NOC_AXI_BVALID => IF_NOC_AXI_BVALID,
      IF_NOC_AXI_RDATA(127 downto 0) => IF_NOC_AXI_RDATA(127 downto 0),
      IF_NOC_AXI_RID(15 downto 0) => IF_NOC_AXI_RID(15 downto 0),
      IF_NOC_AXI_RLAST(0) => IF_NOC_AXI_RLAST(0),
      IF_NOC_AXI_RREADY => IF_NOC_AXI_RREADY,
      IF_NOC_AXI_RRESP(1 downto 0) => IF_NOC_AXI_RRESP(1 downto 0),
      IF_NOC_AXI_RUSER(16 downto 0) => IF_NOC_AXI_RUSER(16 downto 0),
      IF_NOC_AXI_RVALID => IF_NOC_AXI_RVALID,
      IF_NOC_AXI_WDATA(127 downto 0) => IF_NOC_AXI_WDATA(127 downto 0),
      IF_NOC_AXI_WLAST(0) => IF_NOC_AXI_WLAST(0),
      IF_NOC_AXI_WREADY => IF_NOC_AXI_WREADY,
      IF_NOC_AXI_WSTRB(15 downto 0) => IF_NOC_AXI_WSTRB(15 downto 0),
      IF_NOC_AXI_WUSER(16 downto 0) => IF_NOC_AXI_WUSER(16 downto 0),
      IF_NOC_AXI_WVALID => IF_NOC_AXI_WVALID,
      IF_NOC_NPP_IN_NOC_CREDIT_RDY => IF_NOC_NPP_IN_NOC_CREDIT_RDY,
      IF_NOC_NPP_IN_NOC_CREDIT_RETURN(7 downto 0) => IF_NOC_NPP_IN_NOC_CREDIT_RETURN(7 downto 0),
      IF_NOC_NPP_IN_NOC_FLIT(181 downto 0) => IF_NOC_NPP_IN_NOC_FLIT(181 downto 0),
      IF_NOC_NPP_IN_NOC_VALID(7 downto 0) => IF_NOC_NPP_IN_NOC_VALID(7 downto 0),
      IF_NOC_NPP_OUT_NOC_CREDIT_RDY => IF_NOC_NPP_OUT_NOC_CREDIT_RDY,
      IF_NOC_NPP_OUT_NOC_CREDIT_RETURN(7 downto 0) => IF_NOC_NPP_OUT_NOC_CREDIT_RETURN(7 downto 0),
      IF_NOC_NPP_OUT_NOC_FLIT(181 downto 0) => IF_NOC_NPP_OUT_NOC_FLIT(181 downto 0),
      IF_NOC_NPP_OUT_NOC_VALID(7 downto 0) => IF_NOC_NPP_OUT_NOC_VALID(7 downto 0),
      NMU => NMU,
      NMU_RD_DEST_MODE => NMU_RD_DEST_MODE,
      NMU_RD_USR_DST(11 downto 0) => NMU_RD_USR_DST(11 downto 0),
      NMU_WR_DEST_MODE => NMU_WR_DEST_MODE,
      NMU_WR_USR_DST(11 downto 0) => NMU_WR_USR_DST(11 downto 0),
      aclk => aclk
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0 is
  port (
    IF_NOC_AXI_WVALID : in STD_LOGIC;
    IF_NOC_AXI_WREADY : out STD_LOGIC;
    IF_NOC_AXI_WLAST : in STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_AWID : in STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_WDATA : in STD_LOGIC_VECTOR ( 127 downto 0 );
    IF_NOC_AXI_WSTRB : in STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_ARREADY : out STD_LOGIC;
    IF_NOC_AXI_AWREADY : out STD_LOGIC;
    IF_NOC_AXI_BID : out STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_BRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_BVALID : out STD_LOGIC;
    IF_NOC_AXI_RDATA : out STD_LOGIC_VECTOR ( 127 downto 0 );
    IF_NOC_AXI_RID : out STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_RLAST : out STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_RRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_RUSER : out STD_LOGIC_VECTOR ( 16 downto 0 );
    IF_NOC_AXI_RVALID : out STD_LOGIC;
    IF_NOC_AXI_ARADDR : in STD_LOGIC_VECTOR ( 63 downto 0 );
    IF_NOC_AXI_ARBURST : in STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_ARCACHE : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_ARID : in STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_ARLEN : in STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_AXI_ARLOCK : in STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_ARPROT : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_ARQOS : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_ARREGION : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_ARSIZE : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_ARUSER : in STD_LOGIC_VECTOR ( 17 downto 0 );
    IF_NOC_AXI_ARVALID : in STD_LOGIC;
    IF_NOC_AXI_AWADDR : in STD_LOGIC_VECTOR ( 63 downto 0 );
    IF_NOC_AXI_AWBURST : in STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_AWCACHE : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_AWLEN : in STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_AXI_AWLOCK : in STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_AWPROT : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_AWQOS : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_AWREGION : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_AWSIZE : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_AWUSER : in STD_LOGIC_VECTOR ( 17 downto 0 );
    IF_NOC_AXI_AWVALID : in STD_LOGIC;
    IF_NOC_AXI_BREADY : in STD_LOGIC;
    IF_NOC_AXI_RREADY : in STD_LOGIC;
    IF_NOC_AXI_WUSER : in STD_LOGIC_VECTOR ( 16 downto 0 );
    NMU_RD_DEST_MODE : in STD_LOGIC;
    NMU_WR_DEST_MODE : in STD_LOGIC;
    IF_NOC_NPP_IN_NOC_CREDIT_RETURN : out STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_NPP_OUT_NOC_CREDIT_RDY : out STD_LOGIC;
    IF_NOC_NPP_OUT_NOC_FLIT : out STD_LOGIC_VECTOR ( 181 downto 0 );
    IF_NOC_NPP_OUT_NOC_VALID : out STD_LOGIC_VECTOR ( 7 downto 0 );
    aclk : in STD_LOGIC;
    IF_NOC_NPP_IN_NOC_CREDIT_RDY : in STD_LOGIC;
    IF_NOC_NPP_IN_NOC_FLIT : in STD_LOGIC_VECTOR ( 181 downto 0 );
    IF_NOC_NPP_IN_NOC_VALID : in STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_NPP_OUT_NOC_CREDIT_RETURN : in STD_LOGIC_VECTOR ( 7 downto 0 );
    NMU : out STD_LOGIC;
    AXI_IN : in STD_LOGIC;
    NMU_WR_USR_DST : in STD_LOGIC_VECTOR ( 11 downto 0 );
    NMU_RD_USR_DST : in STD_LOGIC_VECTOR ( 11 downto 0 )
  );
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0 : entity is "noc_nmu_0,noc_nmu_v1_0_4_0,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0 : entity is "yes";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0 : entity is "noc_nmu_v1_0_4_0,Vivado 2018.1.0";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0 is
  attribute REG_ADDR_DST0 : string;
  attribute REG_ADDR_DST0 of bd_d758_S05_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST1 : string;
  attribute REG_ADDR_DST1 of bd_d758_S05_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST10 : string;
  attribute REG_ADDR_DST10 of bd_d758_S05_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST11 : string;
  attribute REG_ADDR_DST11 of bd_d758_S05_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST12 : string;
  attribute REG_ADDR_DST12 of bd_d758_S05_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST13 : string;
  attribute REG_ADDR_DST13 of bd_d758_S05_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST14 : string;
  attribute REG_ADDR_DST14 of bd_d758_S05_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST15 : string;
  attribute REG_ADDR_DST15 of bd_d758_S05_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST2 : string;
  attribute REG_ADDR_DST2 of bd_d758_S05_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST3 : string;
  attribute REG_ADDR_DST3 of bd_d758_S05_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST4 : string;
  attribute REG_ADDR_DST4 of bd_d758_S05_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST5 : string;
  attribute REG_ADDR_DST5 of bd_d758_S05_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST6 : string;
  attribute REG_ADDR_DST6 of bd_d758_S05_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST7 : string;
  attribute REG_ADDR_DST7 of bd_d758_S05_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST8 : string;
  attribute REG_ADDR_DST8 of bd_d758_S05_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST9 : string;
  attribute REG_ADDR_DST9 of bd_d758_S05_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_ENABLE : string;
  attribute REG_ADDR_ENABLE of bd_d758_S05_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_MADDR0 : string;
  attribute REG_ADDR_MADDR0 of bd_d758_S05_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR1 : string;
  attribute REG_ADDR_MADDR1 of bd_d758_S05_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR10 : string;
  attribute REG_ADDR_MADDR10 of bd_d758_S05_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR11 : string;
  attribute REG_ADDR_MADDR11 of bd_d758_S05_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR12 : string;
  attribute REG_ADDR_MADDR12 of bd_d758_S05_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR13 : string;
  attribute REG_ADDR_MADDR13 of bd_d758_S05_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR14 : string;
  attribute REG_ADDR_MADDR14 of bd_d758_S05_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR15 : string;
  attribute REG_ADDR_MADDR15 of bd_d758_S05_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR2 : string;
  attribute REG_ADDR_MADDR2 of bd_d758_S05_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR3 : string;
  attribute REG_ADDR_MADDR3 of bd_d758_S05_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR4 : string;
  attribute REG_ADDR_MADDR4 of bd_d758_S05_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR5 : string;
  attribute REG_ADDR_MADDR5 of bd_d758_S05_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR6 : string;
  attribute REG_ADDR_MADDR6 of bd_d758_S05_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR7 : string;
  attribute REG_ADDR_MADDR7 of bd_d758_S05_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR8 : string;
  attribute REG_ADDR_MADDR8 of bd_d758_S05_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR9 : string;
  attribute REG_ADDR_MADDR9 of bd_d758_S05_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK0 : string;
  attribute REG_ADDR_MASK0 of bd_d758_S05_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK1 : string;
  attribute REG_ADDR_MASK1 of bd_d758_S05_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK10 : string;
  attribute REG_ADDR_MASK10 of bd_d758_S05_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK11 : string;
  attribute REG_ADDR_MASK11 of bd_d758_S05_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK12 : string;
  attribute REG_ADDR_MASK12 of bd_d758_S05_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK13 : string;
  attribute REG_ADDR_MASK13 of bd_d758_S05_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK14 : string;
  attribute REG_ADDR_MASK14 of bd_d758_S05_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK15 : string;
  attribute REG_ADDR_MASK15 of bd_d758_S05_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK2 : string;
  attribute REG_ADDR_MASK2 of bd_d758_S05_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK3 : string;
  attribute REG_ADDR_MASK3 of bd_d758_S05_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK4 : string;
  attribute REG_ADDR_MASK4 of bd_d758_S05_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK5 : string;
  attribute REG_ADDR_MASK5 of bd_d758_S05_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK6 : string;
  attribute REG_ADDR_MASK6 of bd_d758_S05_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK7 : string;
  attribute REG_ADDR_MASK7 of bd_d758_S05_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK8 : string;
  attribute REG_ADDR_MASK8 of bd_d758_S05_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK9 : string;
  attribute REG_ADDR_MASK9 of bd_d758_S05_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_REMAP : string;
  attribute REG_ADDR_REMAP of bd_d758_S05_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_RPADDR0 : string;
  attribute REG_ADDR_RPADDR0 of bd_d758_S05_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR1 : string;
  attribute REG_ADDR_RPADDR1 of bd_d758_S05_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR10 : string;
  attribute REG_ADDR_RPADDR10 of bd_d758_S05_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR11 : string;
  attribute REG_ADDR_RPADDR11 of bd_d758_S05_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR12 : string;
  attribute REG_ADDR_RPADDR12 of bd_d758_S05_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR13 : string;
  attribute REG_ADDR_RPADDR13 of bd_d758_S05_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR14 : string;
  attribute REG_ADDR_RPADDR14 of bd_d758_S05_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR15 : string;
  attribute REG_ADDR_RPADDR15 of bd_d758_S05_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR2 : string;
  attribute REG_ADDR_RPADDR2 of bd_d758_S05_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR3 : string;
  attribute REG_ADDR_RPADDR3 of bd_d758_S05_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR4 : string;
  attribute REG_ADDR_RPADDR4 of bd_d758_S05_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR5 : string;
  attribute REG_ADDR_RPADDR5 of bd_d758_S05_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR6 : string;
  attribute REG_ADDR_RPADDR6 of bd_d758_S05_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR7 : string;
  attribute REG_ADDR_RPADDR7 of bd_d758_S05_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR8 : string;
  attribute REG_ADDR_RPADDR8 of bd_d758_S05_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR9 : string;
  attribute REG_ADDR_RPADDR9 of bd_d758_S05_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADR_MAP_CPM : string;
  attribute REG_ADR_MAP_CPM of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_FPD_AFI_0 : string;
  attribute REG_ADR_MAP_FPD_AFI_0 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_FPD_AFI_1 : string;
  attribute REG_ADR_MAP_FPD_AFI_1 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_LPD_AFI_FS : string;
  attribute REG_ADR_MAP_LPD_AFI_FS of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_0 : string;
  attribute REG_ADR_MAP_ME_ARRAY_0 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_1 : string;
  attribute REG_ADR_MAP_ME_ARRAY_1 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_2 : string;
  attribute REG_ADR_MAP_ME_ARRAY_2 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_3 : string;
  attribute REG_ADR_MAP_ME_ARRAY_3 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_PCIE : string;
  attribute REG_ADR_MAP_PCIE of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_PMC : string;
  attribute REG_ADR_MAP_PMC of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_0 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_0 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_1 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_1 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_2 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_2 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_3 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_3 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_QSPI : string;
  attribute REG_ADR_MAP_QSPI of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_STM_GIC : string;
  attribute REG_ADR_MAP_STM_GIC of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_XPDS : string;
  attribute REG_ADR_MAP_XPDS of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_AXI_NON_MOD_DISABLE : string;
  attribute REG_AXI_NON_MOD_DISABLE of bd_d758_S05_AXI_nmu_0_top_INST : label is "1'b0";
  attribute REG_AXI_PAR_CHK : string;
  attribute REG_AXI_PAR_CHK of bd_d758_S05_AXI_nmu_0_top_INST : label is "2'b00";
  attribute REG_CHOPSIZE : string;
  attribute REG_CHOPSIZE of bd_d758_S05_AXI_nmu_0_top_INST : label is "4'b1010";
  attribute REG_DDR_ADR_MAP0 : string;
  attribute REG_DDR_ADR_MAP0 of bd_d758_S05_AXI_nmu_0_top_INST : label is "15'b110010010010010";
  attribute REG_DDR_ADR_MAP1 : string;
  attribute REG_DDR_ADR_MAP1 of bd_d758_S05_AXI_nmu_0_top_INST : label is "15'b010001000001000";
  attribute REG_DDR_ADR_MAP2 : string;
  attribute REG_DDR_ADR_MAP2 of bd_d758_S05_AXI_nmu_0_top_INST : label is "15'b001111111111111";
  attribute REG_DDR_ADR_MAP3 : string;
  attribute REG_DDR_ADR_MAP3 of bd_d758_S05_AXI_nmu_0_top_INST : label is "15'b010001000001000";
  attribute REG_DDR_ADR_MAP4 : string;
  attribute REG_DDR_ADR_MAP4 of bd_d758_S05_AXI_nmu_0_top_INST : label is "15'b001111111111111";
  attribute REG_DDR_ADR_MAP5 : string;
  attribute REG_DDR_ADR_MAP5 of bd_d758_S05_AXI_nmu_0_top_INST : label is "15'b001111111111111";
  attribute REG_DDR_ADR_MAP6 : string;
  attribute REG_DDR_ADR_MAP6 of bd_d758_S05_AXI_nmu_0_top_INST : label is "15'b001111111111111";
  attribute REG_DDR_DST_MAP0 : string;
  attribute REG_DDR_DST_MAP0 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b001000000000";
  attribute REG_DDR_DST_MAP1 : string;
  attribute REG_DDR_DST_MAP1 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b001001000000";
  attribute REG_DDR_DST_MAP2 : string;
  attribute REG_DDR_DST_MAP2 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b001010000000";
  attribute REG_DDR_DST_MAP3 : string;
  attribute REG_DDR_DST_MAP3 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_DDR_DST_MAP4 : string;
  attribute REG_DDR_DST_MAP4 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_DDR_DST_MAP5 : string;
  attribute REG_DDR_DST_MAP5 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_DDR_DST_MAP6 : string;
  attribute REG_DDR_DST_MAP6 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_DDR_DST_MAP7 : string;
  attribute REG_DDR_DST_MAP7 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_DWIDTH : string;
  attribute REG_DWIDTH of bd_d758_S05_AXI_nmu_0_top_INST : label is "3'b100";
  attribute REG_ECC_CHK_EN : string;
  attribute REG_ECC_CHK_EN of bd_d758_S05_AXI_nmu_0_top_INST : label is "1'b1";
  attribute REG_HBM_MAP_T0_CH0 : string;
  attribute REG_HBM_MAP_T0_CH0 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH1 : string;
  attribute REG_HBM_MAP_T0_CH1 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH10 : string;
  attribute REG_HBM_MAP_T0_CH10 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH11 : string;
  attribute REG_HBM_MAP_T0_CH11 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH12 : string;
  attribute REG_HBM_MAP_T0_CH12 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH13 : string;
  attribute REG_HBM_MAP_T0_CH13 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH14 : string;
  attribute REG_HBM_MAP_T0_CH14 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH15 : string;
  attribute REG_HBM_MAP_T0_CH15 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH2 : string;
  attribute REG_HBM_MAP_T0_CH2 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH3 : string;
  attribute REG_HBM_MAP_T0_CH3 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH4 : string;
  attribute REG_HBM_MAP_T0_CH4 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH5 : string;
  attribute REG_HBM_MAP_T0_CH5 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH6 : string;
  attribute REG_HBM_MAP_T0_CH6 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH7 : string;
  attribute REG_HBM_MAP_T0_CH7 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH8 : string;
  attribute REG_HBM_MAP_T0_CH8 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH9 : string;
  attribute REG_HBM_MAP_T0_CH9 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH0 : string;
  attribute REG_HBM_MAP_T1_CH0 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH1 : string;
  attribute REG_HBM_MAP_T1_CH1 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH10 : string;
  attribute REG_HBM_MAP_T1_CH10 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH11 : string;
  attribute REG_HBM_MAP_T1_CH11 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH12 : string;
  attribute REG_HBM_MAP_T1_CH12 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH13 : string;
  attribute REG_HBM_MAP_T1_CH13 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH14 : string;
  attribute REG_HBM_MAP_T1_CH14 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH15 : string;
  attribute REG_HBM_MAP_T1_CH15 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH2 : string;
  attribute REG_HBM_MAP_T1_CH2 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH3 : string;
  attribute REG_HBM_MAP_T1_CH3 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH4 : string;
  attribute REG_HBM_MAP_T1_CH4 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH5 : string;
  attribute REG_HBM_MAP_T1_CH5 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH6 : string;
  attribute REG_HBM_MAP_T1_CH6 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH7 : string;
  attribute REG_HBM_MAP_T1_CH7 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH8 : string;
  attribute REG_HBM_MAP_T1_CH8 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH9 : string;
  attribute REG_HBM_MAP_T1_CH9 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH0 : string;
  attribute REG_HBM_MAP_T2_CH0 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH1 : string;
  attribute REG_HBM_MAP_T2_CH1 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH10 : string;
  attribute REG_HBM_MAP_T2_CH10 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH11 : string;
  attribute REG_HBM_MAP_T2_CH11 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH12 : string;
  attribute REG_HBM_MAP_T2_CH12 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH13 : string;
  attribute REG_HBM_MAP_T2_CH13 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH14 : string;
  attribute REG_HBM_MAP_T2_CH14 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH15 : string;
  attribute REG_HBM_MAP_T2_CH15 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH2 : string;
  attribute REG_HBM_MAP_T2_CH2 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH3 : string;
  attribute REG_HBM_MAP_T2_CH3 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH4 : string;
  attribute REG_HBM_MAP_T2_CH4 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH5 : string;
  attribute REG_HBM_MAP_T2_CH5 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH6 : string;
  attribute REG_HBM_MAP_T2_CH6 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH7 : string;
  attribute REG_HBM_MAP_T2_CH7 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH8 : string;
  attribute REG_HBM_MAP_T2_CH8 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH9 : string;
  attribute REG_HBM_MAP_T2_CH9 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH0 : string;
  attribute REG_HBM_MAP_T3_CH0 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH1 : string;
  attribute REG_HBM_MAP_T3_CH1 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH10 : string;
  attribute REG_HBM_MAP_T3_CH10 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH11 : string;
  attribute REG_HBM_MAP_T3_CH11 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH12 : string;
  attribute REG_HBM_MAP_T3_CH12 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH13 : string;
  attribute REG_HBM_MAP_T3_CH13 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH14 : string;
  attribute REG_HBM_MAP_T3_CH14 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH15 : string;
  attribute REG_HBM_MAP_T3_CH15 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH2 : string;
  attribute REG_HBM_MAP_T3_CH2 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH3 : string;
  attribute REG_HBM_MAP_T3_CH3 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH4 : string;
  attribute REG_HBM_MAP_T3_CH4 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH5 : string;
  attribute REG_HBM_MAP_T3_CH5 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH6 : string;
  attribute REG_HBM_MAP_T3_CH6 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH7 : string;
  attribute REG_HBM_MAP_T3_CH7 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH8 : string;
  attribute REG_HBM_MAP_T3_CH8 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH9 : string;
  attribute REG_HBM_MAP_T3_CH9 of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_MODE_SELECT : string;
  attribute REG_MODE_SELECT of bd_d758_S05_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_OUTSTANDING_RD_TXN : string;
  attribute REG_OUTSTANDING_RD_TXN of bd_d758_S05_AXI_nmu_0_top_INST : label is "7'b1000000";
  attribute REG_OUTSTANDING_WR_TXN : string;
  attribute REG_OUTSTANDING_WR_TXN of bd_d758_S05_AXI_nmu_0_top_INST : label is "7'b1000000";
  attribute REG_PRIORITY : string;
  attribute REG_PRIORITY of bd_d758_S05_AXI_nmu_0_top_INST : label is "2'b00";
  attribute REG_RD_AXPROT_SEL : string;
  attribute REG_RD_AXPROT_SEL of bd_d758_S05_AXI_nmu_0_top_INST : label is "6'b000000";
  attribute REG_RD_RATE_CREDIT_DROP : string;
  attribute REG_RD_RATE_CREDIT_DROP of bd_d758_S05_AXI_nmu_0_top_INST : label is "10'b0000000100";
  attribute REG_RD_RATE_CREDIT_LIMIT : string;
  attribute REG_RD_RATE_CREDIT_LIMIT of bd_d758_S05_AXI_nmu_0_top_INST : label is "13'b0000100000000";
  attribute REG_RD_VCA_TOKEN0 : string;
  attribute REG_RD_VCA_TOKEN0 of bd_d758_S05_AXI_nmu_0_top_INST : label is "8'b00110011";
  attribute REG_RPOISON_TO_SLVERR : string;
  attribute REG_RPOISON_TO_SLVERR of bd_d758_S05_AXI_nmu_0_top_INST : label is "1'b0";
  attribute REG_RROB_RAM_SETTING : string;
  attribute REG_RROB_RAM_SETTING of bd_d758_S05_AXI_nmu_0_top_INST : label is "9'b000010010";
  attribute REG_SMID_SEL : string;
  attribute REG_SMID_SEL of bd_d758_S05_AXI_nmu_0_top_INST : label is "20'b00000000000000000000";
  attribute REG_SRC : string;
  attribute REG_SRC of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b000011000000";
  attribute REG_TBASE_AXI_TIMEOUT : string;
  attribute REG_TBASE_AXI_TIMEOUT of bd_d758_S05_AXI_nmu_0_top_INST : label is "3'b001";
  attribute REG_TBASE_MODE_RLIMIT_RD : string;
  attribute REG_TBASE_MODE_RLIMIT_RD of bd_d758_S05_AXI_nmu_0_top_INST : label is "3'b010";
  attribute REG_TBASE_MODE_RLIMIT_WR : string;
  attribute REG_TBASE_MODE_RLIMIT_WR of bd_d758_S05_AXI_nmu_0_top_INST : label is "3'b010";
  attribute REG_TBASE_TRK_TIMEOUT : string;
  attribute REG_TBASE_TRK_TIMEOUT of bd_d758_S05_AXI_nmu_0_top_INST : label is "3'b001";
  attribute REG_VC_MAP : string;
  attribute REG_VC_MAP of bd_d758_S05_AXI_nmu_0_top_INST : label is "12'b111110101000";
  attribute REG_WBUF_LAUNCH_SIZE : string;
  attribute REG_WBUF_LAUNCH_SIZE of bd_d758_S05_AXI_nmu_0_top_INST : label is "6'b010000";
  attribute REG_WBUF_RAM_SETTING : string;
  attribute REG_WBUF_RAM_SETTING of bd_d758_S05_AXI_nmu_0_top_INST : label is "9'b000010010";
  attribute REG_WR_AXPROT_SEL : string;
  attribute REG_WR_AXPROT_SEL of bd_d758_S05_AXI_nmu_0_top_INST : label is "6'b000000";
  attribute REG_WR_RATE_CREDIT_DROP : string;
  attribute REG_WR_RATE_CREDIT_DROP of bd_d758_S05_AXI_nmu_0_top_INST : label is "10'b0000000100";
  attribute REG_WR_RATE_CREDIT_LIMIT : string;
  attribute REG_WR_RATE_CREDIT_LIMIT of bd_d758_S05_AXI_nmu_0_top_INST : label is "13'b0000100000000";
  attribute REG_WR_VCA_TOKEN0 : string;
  attribute REG_WR_VCA_TOKEN0 of bd_d758_S05_AXI_nmu_0_top_INST : label is "8'b00010000";
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARREADY : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARREADY";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARVALID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARVALID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWREADY : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWREADY";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWVALID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWVALID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_BREADY : signal is "xilinx.com:interface:aximm:1.0 SAXI4 BREADY";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_BVALID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 BVALID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RREADY : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RREADY";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RVALID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RVALID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_WREADY : signal is "xilinx.com:interface:aximm:1.0 SAXI4 WREADY";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_WVALID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 WVALID";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_IN_NOC_CREDIT_RDY : signal is "xilinx.com:interface:npp:1.0 SNPP CREDIT_RDY";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_OUT_NOC_CREDIT_RDY : signal is "xilinx.com:interface:npp:1.0 MNPP CREDIT_RDY";
  attribute dont_touch : string;
  attribute dont_touch of NMU : signal is "true";
  attribute X_INTERFACE_INFO of aclk : signal is "xilinx.com:signal:clock:1.0 aclk aclk";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of aclk : signal is "XIL_INTERFACENAME aclk, ASSOCIATED_BUSIF SAXI4:SAXI_STREAM, FREQ_HZ 100000000, PHASE 0.000";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARADDR : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARADDR";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARBURST : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARBURST";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARCACHE : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARCACHE";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARLEN : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARLEN";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARLOCK : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARLOCK";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARPROT : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARPROT";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARQOS : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARQOS";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARREGION : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARREGION";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARSIZE : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARSIZE";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARUSER : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARUSER";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWADDR : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWADDR";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWBURST : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWBURST";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWCACHE : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWCACHE";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWLEN : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWLEN";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWLOCK : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWLOCK";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWPROT : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWPROT";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWQOS : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWQOS";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWREGION : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWREGION";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWSIZE : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWSIZE";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWUSER : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWUSER";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_BID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 BID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_BRESP : signal is "xilinx.com:interface:aximm:1.0 SAXI4 BRESP";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RDATA : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RDATA";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RLAST : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RLAST";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RRESP : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RRESP";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RUSER : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RUSER";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_WDATA : signal is "xilinx.com:interface:aximm:1.0 SAXI4 WDATA";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_WLAST : signal is "xilinx.com:interface:aximm:1.0 SAXI4 WLAST";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_WSTRB : signal is "xilinx.com:interface:aximm:1.0 SAXI4 WSTRB";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_WUSER : signal is "xilinx.com:interface:aximm:1.0 SAXI4 WUSER";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_IN_NOC_CREDIT_RETURN : signal is "xilinx.com:interface:npp:1.0 SNPP CREDIT_RETURN";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_IN_NOC_FLIT : signal is "xilinx.com:interface:npp:1.0 SNPP FLIT";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_IN_NOC_VALID : signal is "xilinx.com:interface:npp:1.0 SNPP VALID";
  attribute X_INTERFACE_PARAMETER of IF_NOC_NPP_IN_NOC_VALID : signal is "XIL_INTERFACENAME SNPP, IN_SYNTHESIS_HDL NO, CAN_DEBUG false";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_OUT_NOC_CREDIT_RETURN : signal is "xilinx.com:interface:npp:1.0 MNPP CREDIT_RETURN";
  attribute X_INTERFACE_PARAMETER of IF_NOC_NPP_OUT_NOC_CREDIT_RETURN : signal is "XIL_INTERFACENAME MNPP, IN_SYNTHESIS_HDL NO, CAN_DEBUG false";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_OUT_NOC_FLIT : signal is "xilinx.com:interface:npp:1.0 MNPP FLIT";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_OUT_NOC_VALID : signal is "xilinx.com:interface:npp:1.0 MNPP VALID";
begin
bd_d758_S05_AXI_nmu_0_top_INST: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0_top
     port map (
      AXI_IN => AXI_IN,
      IF_NOC_AXI_ARADDR(63 downto 0) => IF_NOC_AXI_ARADDR(63 downto 0),
      IF_NOC_AXI_ARBURST(1 downto 0) => IF_NOC_AXI_ARBURST(1 downto 0),
      IF_NOC_AXI_ARCACHE(3 downto 0) => IF_NOC_AXI_ARCACHE(3 downto 0),
      IF_NOC_AXI_ARID(15 downto 0) => IF_NOC_AXI_ARID(15 downto 0),
      IF_NOC_AXI_ARLEN(7 downto 0) => IF_NOC_AXI_ARLEN(7 downto 0),
      IF_NOC_AXI_ARLOCK(0) => IF_NOC_AXI_ARLOCK(0),
      IF_NOC_AXI_ARPROT(2 downto 0) => IF_NOC_AXI_ARPROT(2 downto 0),
      IF_NOC_AXI_ARQOS(3 downto 0) => IF_NOC_AXI_ARQOS(3 downto 0),
      IF_NOC_AXI_ARREADY => IF_NOC_AXI_ARREADY,
      IF_NOC_AXI_ARREGION(3 downto 0) => IF_NOC_AXI_ARREGION(3 downto 0),
      IF_NOC_AXI_ARSIZE(2 downto 0) => IF_NOC_AXI_ARSIZE(2 downto 0),
      IF_NOC_AXI_ARUSER(17 downto 0) => IF_NOC_AXI_ARUSER(17 downto 0),
      IF_NOC_AXI_ARVALID => IF_NOC_AXI_ARVALID,
      IF_NOC_AXI_AWADDR(63 downto 0) => IF_NOC_AXI_AWADDR(63 downto 0),
      IF_NOC_AXI_AWBURST(1 downto 0) => IF_NOC_AXI_AWBURST(1 downto 0),
      IF_NOC_AXI_AWCACHE(3 downto 0) => IF_NOC_AXI_AWCACHE(3 downto 0),
      IF_NOC_AXI_AWID(15 downto 0) => IF_NOC_AXI_AWID(15 downto 0),
      IF_NOC_AXI_AWLEN(7 downto 0) => IF_NOC_AXI_AWLEN(7 downto 0),
      IF_NOC_AXI_AWLOCK(0) => IF_NOC_AXI_AWLOCK(0),
      IF_NOC_AXI_AWPROT(2 downto 0) => IF_NOC_AXI_AWPROT(2 downto 0),
      IF_NOC_AXI_AWQOS(3 downto 0) => IF_NOC_AXI_AWQOS(3 downto 0),
      IF_NOC_AXI_AWREADY => IF_NOC_AXI_AWREADY,
      IF_NOC_AXI_AWREGION(3 downto 0) => IF_NOC_AXI_AWREGION(3 downto 0),
      IF_NOC_AXI_AWSIZE(2 downto 0) => IF_NOC_AXI_AWSIZE(2 downto 0),
      IF_NOC_AXI_AWUSER(17 downto 0) => IF_NOC_AXI_AWUSER(17 downto 0),
      IF_NOC_AXI_AWVALID => IF_NOC_AXI_AWVALID,
      IF_NOC_AXI_BID(15 downto 0) => IF_NOC_AXI_BID(15 downto 0),
      IF_NOC_AXI_BREADY => IF_NOC_AXI_BREADY,
      IF_NOC_AXI_BRESP(1 downto 0) => IF_NOC_AXI_BRESP(1 downto 0),
      IF_NOC_AXI_BVALID => IF_NOC_AXI_BVALID,
      IF_NOC_AXI_RDATA(127 downto 0) => IF_NOC_AXI_RDATA(127 downto 0),
      IF_NOC_AXI_RID(15 downto 0) => IF_NOC_AXI_RID(15 downto 0),
      IF_NOC_AXI_RLAST(0) => IF_NOC_AXI_RLAST(0),
      IF_NOC_AXI_RREADY => IF_NOC_AXI_RREADY,
      IF_NOC_AXI_RRESP(1 downto 0) => IF_NOC_AXI_RRESP(1 downto 0),
      IF_NOC_AXI_RUSER(16 downto 0) => IF_NOC_AXI_RUSER(16 downto 0),
      IF_NOC_AXI_RVALID => IF_NOC_AXI_RVALID,
      IF_NOC_AXI_WDATA(127 downto 0) => IF_NOC_AXI_WDATA(127 downto 0),
      IF_NOC_AXI_WLAST(0) => IF_NOC_AXI_WLAST(0),
      IF_NOC_AXI_WREADY => IF_NOC_AXI_WREADY,
      IF_NOC_AXI_WSTRB(15 downto 0) => IF_NOC_AXI_WSTRB(15 downto 0),
      IF_NOC_AXI_WUSER(16 downto 0) => IF_NOC_AXI_WUSER(16 downto 0),
      IF_NOC_AXI_WVALID => IF_NOC_AXI_WVALID,
      IF_NOC_NPP_IN_NOC_CREDIT_RDY => IF_NOC_NPP_IN_NOC_CREDIT_RDY,
      IF_NOC_NPP_IN_NOC_CREDIT_RETURN(7 downto 0) => IF_NOC_NPP_IN_NOC_CREDIT_RETURN(7 downto 0),
      IF_NOC_NPP_IN_NOC_FLIT(181 downto 0) => IF_NOC_NPP_IN_NOC_FLIT(181 downto 0),
      IF_NOC_NPP_IN_NOC_VALID(7 downto 0) => IF_NOC_NPP_IN_NOC_VALID(7 downto 0),
      IF_NOC_NPP_OUT_NOC_CREDIT_RDY => IF_NOC_NPP_OUT_NOC_CREDIT_RDY,
      IF_NOC_NPP_OUT_NOC_CREDIT_RETURN(7 downto 0) => IF_NOC_NPP_OUT_NOC_CREDIT_RETURN(7 downto 0),
      IF_NOC_NPP_OUT_NOC_FLIT(181 downto 0) => IF_NOC_NPP_OUT_NOC_FLIT(181 downto 0),
      IF_NOC_NPP_OUT_NOC_VALID(7 downto 0) => IF_NOC_NPP_OUT_NOC_VALID(7 downto 0),
      NMU => NMU,
      NMU_RD_DEST_MODE => NMU_RD_DEST_MODE,
      NMU_RD_USR_DST(11 downto 0) => NMU_RD_USR_DST(11 downto 0),
      NMU_WR_DEST_MODE => NMU_WR_DEST_MODE,
      NMU_WR_USR_DST(11 downto 0) => NMU_WR_USR_DST(11 downto 0),
      aclk => aclk
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0 is
  port (
    IF_NOC_AXI_WVALID : in STD_LOGIC;
    IF_NOC_AXI_WREADY : out STD_LOGIC;
    IF_NOC_AXI_WLAST : in STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_AWID : in STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_WDATA : in STD_LOGIC_VECTOR ( 127 downto 0 );
    IF_NOC_AXI_WSTRB : in STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_ARREADY : out STD_LOGIC;
    IF_NOC_AXI_AWREADY : out STD_LOGIC;
    IF_NOC_AXI_BID : out STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_BRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_BVALID : out STD_LOGIC;
    IF_NOC_AXI_RDATA : out STD_LOGIC_VECTOR ( 127 downto 0 );
    IF_NOC_AXI_RID : out STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_RLAST : out STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_RRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_RUSER : out STD_LOGIC_VECTOR ( 16 downto 0 );
    IF_NOC_AXI_RVALID : out STD_LOGIC;
    IF_NOC_AXI_ARADDR : in STD_LOGIC_VECTOR ( 63 downto 0 );
    IF_NOC_AXI_ARBURST : in STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_ARCACHE : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_ARID : in STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_ARLEN : in STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_AXI_ARLOCK : in STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_ARPROT : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_ARQOS : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_ARREGION : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_ARSIZE : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_ARUSER : in STD_LOGIC_VECTOR ( 17 downto 0 );
    IF_NOC_AXI_ARVALID : in STD_LOGIC;
    IF_NOC_AXI_AWADDR : in STD_LOGIC_VECTOR ( 63 downto 0 );
    IF_NOC_AXI_AWBURST : in STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_AWCACHE : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_AWLEN : in STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_AXI_AWLOCK : in STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_AWPROT : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_AWQOS : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_AWREGION : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_AWSIZE : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_AWUSER : in STD_LOGIC_VECTOR ( 17 downto 0 );
    IF_NOC_AXI_AWVALID : in STD_LOGIC;
    IF_NOC_AXI_BREADY : in STD_LOGIC;
    IF_NOC_AXI_RREADY : in STD_LOGIC;
    IF_NOC_AXI_WUSER : in STD_LOGIC_VECTOR ( 16 downto 0 );
    NMU_RD_DEST_MODE : in STD_LOGIC;
    NMU_WR_DEST_MODE : in STD_LOGIC;
    IF_NOC_NPP_IN_NOC_CREDIT_RETURN : out STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_NPP_OUT_NOC_CREDIT_RDY : out STD_LOGIC;
    IF_NOC_NPP_OUT_NOC_FLIT : out STD_LOGIC_VECTOR ( 181 downto 0 );
    IF_NOC_NPP_OUT_NOC_VALID : out STD_LOGIC_VECTOR ( 7 downto 0 );
    aclk : in STD_LOGIC;
    IF_NOC_NPP_IN_NOC_CREDIT_RDY : in STD_LOGIC;
    IF_NOC_NPP_IN_NOC_FLIT : in STD_LOGIC_VECTOR ( 181 downto 0 );
    IF_NOC_NPP_IN_NOC_VALID : in STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_NPP_OUT_NOC_CREDIT_RETURN : in STD_LOGIC_VECTOR ( 7 downto 0 );
    NMU : out STD_LOGIC;
    AXI_IN : in STD_LOGIC;
    NMU_WR_USR_DST : in STD_LOGIC_VECTOR ( 11 downto 0 );
    NMU_RD_USR_DST : in STD_LOGIC_VECTOR ( 11 downto 0 )
  );
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0 : entity is "noc_nmu_0,noc_nmu_v1_0_4_0,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0 : entity is "yes";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0 : entity is "noc_nmu_v1_0_4_0,Vivado 2018.1.0";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0 is
  attribute REG_ADDR_DST0 : string;
  attribute REG_ADDR_DST0 of bd_d758_S06_AXI_rpu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST1 : string;
  attribute REG_ADDR_DST1 of bd_d758_S06_AXI_rpu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST10 : string;
  attribute REG_ADDR_DST10 of bd_d758_S06_AXI_rpu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST11 : string;
  attribute REG_ADDR_DST11 of bd_d758_S06_AXI_rpu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST12 : string;
  attribute REG_ADDR_DST12 of bd_d758_S06_AXI_rpu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST13 : string;
  attribute REG_ADDR_DST13 of bd_d758_S06_AXI_rpu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST14 : string;
  attribute REG_ADDR_DST14 of bd_d758_S06_AXI_rpu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST15 : string;
  attribute REG_ADDR_DST15 of bd_d758_S06_AXI_rpu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST2 : string;
  attribute REG_ADDR_DST2 of bd_d758_S06_AXI_rpu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST3 : string;
  attribute REG_ADDR_DST3 of bd_d758_S06_AXI_rpu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST4 : string;
  attribute REG_ADDR_DST4 of bd_d758_S06_AXI_rpu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST5 : string;
  attribute REG_ADDR_DST5 of bd_d758_S06_AXI_rpu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST6 : string;
  attribute REG_ADDR_DST6 of bd_d758_S06_AXI_rpu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST7 : string;
  attribute REG_ADDR_DST7 of bd_d758_S06_AXI_rpu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST8 : string;
  attribute REG_ADDR_DST8 of bd_d758_S06_AXI_rpu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST9 : string;
  attribute REG_ADDR_DST9 of bd_d758_S06_AXI_rpu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_ENABLE : string;
  attribute REG_ADDR_ENABLE of bd_d758_S06_AXI_rpu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_MADDR0 : string;
  attribute REG_ADDR_MADDR0 of bd_d758_S06_AXI_rpu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR1 : string;
  attribute REG_ADDR_MADDR1 of bd_d758_S06_AXI_rpu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR10 : string;
  attribute REG_ADDR_MADDR10 of bd_d758_S06_AXI_rpu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR11 : string;
  attribute REG_ADDR_MADDR11 of bd_d758_S06_AXI_rpu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR12 : string;
  attribute REG_ADDR_MADDR12 of bd_d758_S06_AXI_rpu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR13 : string;
  attribute REG_ADDR_MADDR13 of bd_d758_S06_AXI_rpu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR14 : string;
  attribute REG_ADDR_MADDR14 of bd_d758_S06_AXI_rpu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR15 : string;
  attribute REG_ADDR_MADDR15 of bd_d758_S06_AXI_rpu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR2 : string;
  attribute REG_ADDR_MADDR2 of bd_d758_S06_AXI_rpu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR3 : string;
  attribute REG_ADDR_MADDR3 of bd_d758_S06_AXI_rpu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR4 : string;
  attribute REG_ADDR_MADDR4 of bd_d758_S06_AXI_rpu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR5 : string;
  attribute REG_ADDR_MADDR5 of bd_d758_S06_AXI_rpu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR6 : string;
  attribute REG_ADDR_MADDR6 of bd_d758_S06_AXI_rpu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR7 : string;
  attribute REG_ADDR_MADDR7 of bd_d758_S06_AXI_rpu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR8 : string;
  attribute REG_ADDR_MADDR8 of bd_d758_S06_AXI_rpu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR9 : string;
  attribute REG_ADDR_MADDR9 of bd_d758_S06_AXI_rpu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK0 : string;
  attribute REG_ADDR_MASK0 of bd_d758_S06_AXI_rpu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK1 : string;
  attribute REG_ADDR_MASK1 of bd_d758_S06_AXI_rpu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK10 : string;
  attribute REG_ADDR_MASK10 of bd_d758_S06_AXI_rpu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK11 : string;
  attribute REG_ADDR_MASK11 of bd_d758_S06_AXI_rpu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK12 : string;
  attribute REG_ADDR_MASK12 of bd_d758_S06_AXI_rpu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK13 : string;
  attribute REG_ADDR_MASK13 of bd_d758_S06_AXI_rpu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK14 : string;
  attribute REG_ADDR_MASK14 of bd_d758_S06_AXI_rpu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK15 : string;
  attribute REG_ADDR_MASK15 of bd_d758_S06_AXI_rpu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK2 : string;
  attribute REG_ADDR_MASK2 of bd_d758_S06_AXI_rpu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK3 : string;
  attribute REG_ADDR_MASK3 of bd_d758_S06_AXI_rpu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK4 : string;
  attribute REG_ADDR_MASK4 of bd_d758_S06_AXI_rpu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK5 : string;
  attribute REG_ADDR_MASK5 of bd_d758_S06_AXI_rpu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK6 : string;
  attribute REG_ADDR_MASK6 of bd_d758_S06_AXI_rpu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK7 : string;
  attribute REG_ADDR_MASK7 of bd_d758_S06_AXI_rpu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK8 : string;
  attribute REG_ADDR_MASK8 of bd_d758_S06_AXI_rpu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK9 : string;
  attribute REG_ADDR_MASK9 of bd_d758_S06_AXI_rpu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_REMAP : string;
  attribute REG_ADDR_REMAP of bd_d758_S06_AXI_rpu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_RPADDR0 : string;
  attribute REG_ADDR_RPADDR0 of bd_d758_S06_AXI_rpu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR1 : string;
  attribute REG_ADDR_RPADDR1 of bd_d758_S06_AXI_rpu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR10 : string;
  attribute REG_ADDR_RPADDR10 of bd_d758_S06_AXI_rpu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR11 : string;
  attribute REG_ADDR_RPADDR11 of bd_d758_S06_AXI_rpu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR12 : string;
  attribute REG_ADDR_RPADDR12 of bd_d758_S06_AXI_rpu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR13 : string;
  attribute REG_ADDR_RPADDR13 of bd_d758_S06_AXI_rpu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR14 : string;
  attribute REG_ADDR_RPADDR14 of bd_d758_S06_AXI_rpu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR15 : string;
  attribute REG_ADDR_RPADDR15 of bd_d758_S06_AXI_rpu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR2 : string;
  attribute REG_ADDR_RPADDR2 of bd_d758_S06_AXI_rpu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR3 : string;
  attribute REG_ADDR_RPADDR3 of bd_d758_S06_AXI_rpu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR4 : string;
  attribute REG_ADDR_RPADDR4 of bd_d758_S06_AXI_rpu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR5 : string;
  attribute REG_ADDR_RPADDR5 of bd_d758_S06_AXI_rpu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR6 : string;
  attribute REG_ADDR_RPADDR6 of bd_d758_S06_AXI_rpu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR7 : string;
  attribute REG_ADDR_RPADDR7 of bd_d758_S06_AXI_rpu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR8 : string;
  attribute REG_ADDR_RPADDR8 of bd_d758_S06_AXI_rpu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR9 : string;
  attribute REG_ADDR_RPADDR9 of bd_d758_S06_AXI_rpu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADR_MAP_CPM : string;
  attribute REG_ADR_MAP_CPM of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_FPD_AFI_0 : string;
  attribute REG_ADR_MAP_FPD_AFI_0 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_FPD_AFI_1 : string;
  attribute REG_ADR_MAP_FPD_AFI_1 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_LPD_AFI_FS : string;
  attribute REG_ADR_MAP_LPD_AFI_FS of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_0 : string;
  attribute REG_ADR_MAP_ME_ARRAY_0 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_1 : string;
  attribute REG_ADR_MAP_ME_ARRAY_1 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_2 : string;
  attribute REG_ADR_MAP_ME_ARRAY_2 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_3 : string;
  attribute REG_ADR_MAP_ME_ARRAY_3 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_PCIE : string;
  attribute REG_ADR_MAP_PCIE of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_PMC : string;
  attribute REG_ADR_MAP_PMC of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_0 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_0 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_1 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_1 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_2 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_2 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_3 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_3 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_QSPI : string;
  attribute REG_ADR_MAP_QSPI of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_STM_GIC : string;
  attribute REG_ADR_MAP_STM_GIC of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_XPDS : string;
  attribute REG_ADR_MAP_XPDS of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_AXI_NON_MOD_DISABLE : string;
  attribute REG_AXI_NON_MOD_DISABLE of bd_d758_S06_AXI_rpu_0_top_INST : label is "1'b0";
  attribute REG_AXI_PAR_CHK : string;
  attribute REG_AXI_PAR_CHK of bd_d758_S06_AXI_rpu_0_top_INST : label is "2'b00";
  attribute REG_CHOPSIZE : string;
  attribute REG_CHOPSIZE of bd_d758_S06_AXI_rpu_0_top_INST : label is "4'b1010";
  attribute REG_DDR_ADR_MAP0 : string;
  attribute REG_DDR_ADR_MAP0 of bd_d758_S06_AXI_rpu_0_top_INST : label is "15'b110010010010010";
  attribute REG_DDR_ADR_MAP1 : string;
  attribute REG_DDR_ADR_MAP1 of bd_d758_S06_AXI_rpu_0_top_INST : label is "15'b010001000001000";
  attribute REG_DDR_ADR_MAP2 : string;
  attribute REG_DDR_ADR_MAP2 of bd_d758_S06_AXI_rpu_0_top_INST : label is "15'b001111111111111";
  attribute REG_DDR_ADR_MAP3 : string;
  attribute REG_DDR_ADR_MAP3 of bd_d758_S06_AXI_rpu_0_top_INST : label is "15'b010001000001000";
  attribute REG_DDR_ADR_MAP4 : string;
  attribute REG_DDR_ADR_MAP4 of bd_d758_S06_AXI_rpu_0_top_INST : label is "15'b001111111111111";
  attribute REG_DDR_ADR_MAP5 : string;
  attribute REG_DDR_ADR_MAP5 of bd_d758_S06_AXI_rpu_0_top_INST : label is "15'b001111111111111";
  attribute REG_DDR_ADR_MAP6 : string;
  attribute REG_DDR_ADR_MAP6 of bd_d758_S06_AXI_rpu_0_top_INST : label is "15'b001111111111111";
  attribute REG_DDR_DST_MAP0 : string;
  attribute REG_DDR_DST_MAP0 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b001000000000";
  attribute REG_DDR_DST_MAP1 : string;
  attribute REG_DDR_DST_MAP1 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b001001000000";
  attribute REG_DDR_DST_MAP2 : string;
  attribute REG_DDR_DST_MAP2 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b001010000000";
  attribute REG_DDR_DST_MAP3 : string;
  attribute REG_DDR_DST_MAP3 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_DDR_DST_MAP4 : string;
  attribute REG_DDR_DST_MAP4 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_DDR_DST_MAP5 : string;
  attribute REG_DDR_DST_MAP5 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_DDR_DST_MAP6 : string;
  attribute REG_DDR_DST_MAP6 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_DDR_DST_MAP7 : string;
  attribute REG_DDR_DST_MAP7 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_DWIDTH : string;
  attribute REG_DWIDTH of bd_d758_S06_AXI_rpu_0_top_INST : label is "3'b100";
  attribute REG_ECC_CHK_EN : string;
  attribute REG_ECC_CHK_EN of bd_d758_S06_AXI_rpu_0_top_INST : label is "1'b1";
  attribute REG_HBM_MAP_T0_CH0 : string;
  attribute REG_HBM_MAP_T0_CH0 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH1 : string;
  attribute REG_HBM_MAP_T0_CH1 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH10 : string;
  attribute REG_HBM_MAP_T0_CH10 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH11 : string;
  attribute REG_HBM_MAP_T0_CH11 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH12 : string;
  attribute REG_HBM_MAP_T0_CH12 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH13 : string;
  attribute REG_HBM_MAP_T0_CH13 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH14 : string;
  attribute REG_HBM_MAP_T0_CH14 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH15 : string;
  attribute REG_HBM_MAP_T0_CH15 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH2 : string;
  attribute REG_HBM_MAP_T0_CH2 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH3 : string;
  attribute REG_HBM_MAP_T0_CH3 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH4 : string;
  attribute REG_HBM_MAP_T0_CH4 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH5 : string;
  attribute REG_HBM_MAP_T0_CH5 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH6 : string;
  attribute REG_HBM_MAP_T0_CH6 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH7 : string;
  attribute REG_HBM_MAP_T0_CH7 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH8 : string;
  attribute REG_HBM_MAP_T0_CH8 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH9 : string;
  attribute REG_HBM_MAP_T0_CH9 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH0 : string;
  attribute REG_HBM_MAP_T1_CH0 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH1 : string;
  attribute REG_HBM_MAP_T1_CH1 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH10 : string;
  attribute REG_HBM_MAP_T1_CH10 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH11 : string;
  attribute REG_HBM_MAP_T1_CH11 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH12 : string;
  attribute REG_HBM_MAP_T1_CH12 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH13 : string;
  attribute REG_HBM_MAP_T1_CH13 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH14 : string;
  attribute REG_HBM_MAP_T1_CH14 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH15 : string;
  attribute REG_HBM_MAP_T1_CH15 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH2 : string;
  attribute REG_HBM_MAP_T1_CH2 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH3 : string;
  attribute REG_HBM_MAP_T1_CH3 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH4 : string;
  attribute REG_HBM_MAP_T1_CH4 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH5 : string;
  attribute REG_HBM_MAP_T1_CH5 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH6 : string;
  attribute REG_HBM_MAP_T1_CH6 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH7 : string;
  attribute REG_HBM_MAP_T1_CH7 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH8 : string;
  attribute REG_HBM_MAP_T1_CH8 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH9 : string;
  attribute REG_HBM_MAP_T1_CH9 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH0 : string;
  attribute REG_HBM_MAP_T2_CH0 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH1 : string;
  attribute REG_HBM_MAP_T2_CH1 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH10 : string;
  attribute REG_HBM_MAP_T2_CH10 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH11 : string;
  attribute REG_HBM_MAP_T2_CH11 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH12 : string;
  attribute REG_HBM_MAP_T2_CH12 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH13 : string;
  attribute REG_HBM_MAP_T2_CH13 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH14 : string;
  attribute REG_HBM_MAP_T2_CH14 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH15 : string;
  attribute REG_HBM_MAP_T2_CH15 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH2 : string;
  attribute REG_HBM_MAP_T2_CH2 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH3 : string;
  attribute REG_HBM_MAP_T2_CH3 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH4 : string;
  attribute REG_HBM_MAP_T2_CH4 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH5 : string;
  attribute REG_HBM_MAP_T2_CH5 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH6 : string;
  attribute REG_HBM_MAP_T2_CH6 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH7 : string;
  attribute REG_HBM_MAP_T2_CH7 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH8 : string;
  attribute REG_HBM_MAP_T2_CH8 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH9 : string;
  attribute REG_HBM_MAP_T2_CH9 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH0 : string;
  attribute REG_HBM_MAP_T3_CH0 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH1 : string;
  attribute REG_HBM_MAP_T3_CH1 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH10 : string;
  attribute REG_HBM_MAP_T3_CH10 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH11 : string;
  attribute REG_HBM_MAP_T3_CH11 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH12 : string;
  attribute REG_HBM_MAP_T3_CH12 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH13 : string;
  attribute REG_HBM_MAP_T3_CH13 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH14 : string;
  attribute REG_HBM_MAP_T3_CH14 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH15 : string;
  attribute REG_HBM_MAP_T3_CH15 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH2 : string;
  attribute REG_HBM_MAP_T3_CH2 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH3 : string;
  attribute REG_HBM_MAP_T3_CH3 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH4 : string;
  attribute REG_HBM_MAP_T3_CH4 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH5 : string;
  attribute REG_HBM_MAP_T3_CH5 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH6 : string;
  attribute REG_HBM_MAP_T3_CH6 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH7 : string;
  attribute REG_HBM_MAP_T3_CH7 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH8 : string;
  attribute REG_HBM_MAP_T3_CH8 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH9 : string;
  attribute REG_HBM_MAP_T3_CH9 of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111111000000";
  attribute REG_MODE_SELECT : string;
  attribute REG_MODE_SELECT of bd_d758_S06_AXI_rpu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_OUTSTANDING_RD_TXN : string;
  attribute REG_OUTSTANDING_RD_TXN of bd_d758_S06_AXI_rpu_0_top_INST : label is "7'b1000000";
  attribute REG_OUTSTANDING_WR_TXN : string;
  attribute REG_OUTSTANDING_WR_TXN of bd_d758_S06_AXI_rpu_0_top_INST : label is "7'b1000000";
  attribute REG_PRIORITY : string;
  attribute REG_PRIORITY of bd_d758_S06_AXI_rpu_0_top_INST : label is "2'b00";
  attribute REG_RD_AXPROT_SEL : string;
  attribute REG_RD_AXPROT_SEL of bd_d758_S06_AXI_rpu_0_top_INST : label is "6'b000000";
  attribute REG_RD_RATE_CREDIT_DROP : string;
  attribute REG_RD_RATE_CREDIT_DROP of bd_d758_S06_AXI_rpu_0_top_INST : label is "10'b0000000100";
  attribute REG_RD_RATE_CREDIT_LIMIT : string;
  attribute REG_RD_RATE_CREDIT_LIMIT of bd_d758_S06_AXI_rpu_0_top_INST : label is "13'b0000100000000";
  attribute REG_RD_VCA_TOKEN0 : string;
  attribute REG_RD_VCA_TOKEN0 of bd_d758_S06_AXI_rpu_0_top_INST : label is "8'b00110011";
  attribute REG_RPOISON_TO_SLVERR : string;
  attribute REG_RPOISON_TO_SLVERR of bd_d758_S06_AXI_rpu_0_top_INST : label is "1'b0";
  attribute REG_RROB_RAM_SETTING : string;
  attribute REG_RROB_RAM_SETTING of bd_d758_S06_AXI_rpu_0_top_INST : label is "9'b000010010";
  attribute REG_SMID_SEL : string;
  attribute REG_SMID_SEL of bd_d758_S06_AXI_rpu_0_top_INST : label is "20'b00000000000000000000";
  attribute REG_SRC : string;
  attribute REG_SRC of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b000001000000";
  attribute REG_TBASE_AXI_TIMEOUT : string;
  attribute REG_TBASE_AXI_TIMEOUT of bd_d758_S06_AXI_rpu_0_top_INST : label is "3'b001";
  attribute REG_TBASE_MODE_RLIMIT_RD : string;
  attribute REG_TBASE_MODE_RLIMIT_RD of bd_d758_S06_AXI_rpu_0_top_INST : label is "3'b010";
  attribute REG_TBASE_MODE_RLIMIT_WR : string;
  attribute REG_TBASE_MODE_RLIMIT_WR of bd_d758_S06_AXI_rpu_0_top_INST : label is "3'b010";
  attribute REG_TBASE_TRK_TIMEOUT : string;
  attribute REG_TBASE_TRK_TIMEOUT of bd_d758_S06_AXI_rpu_0_top_INST : label is "3'b001";
  attribute REG_VC_MAP : string;
  attribute REG_VC_MAP of bd_d758_S06_AXI_rpu_0_top_INST : label is "12'b111110101000";
  attribute REG_WBUF_LAUNCH_SIZE : string;
  attribute REG_WBUF_LAUNCH_SIZE of bd_d758_S06_AXI_rpu_0_top_INST : label is "6'b010000";
  attribute REG_WBUF_RAM_SETTING : string;
  attribute REG_WBUF_RAM_SETTING of bd_d758_S06_AXI_rpu_0_top_INST : label is "9'b000010010";
  attribute REG_WR_AXPROT_SEL : string;
  attribute REG_WR_AXPROT_SEL of bd_d758_S06_AXI_rpu_0_top_INST : label is "6'b000000";
  attribute REG_WR_RATE_CREDIT_DROP : string;
  attribute REG_WR_RATE_CREDIT_DROP of bd_d758_S06_AXI_rpu_0_top_INST : label is "10'b0000000100";
  attribute REG_WR_RATE_CREDIT_LIMIT : string;
  attribute REG_WR_RATE_CREDIT_LIMIT of bd_d758_S06_AXI_rpu_0_top_INST : label is "13'b0000100000000";
  attribute REG_WR_VCA_TOKEN0 : string;
  attribute REG_WR_VCA_TOKEN0 of bd_d758_S06_AXI_rpu_0_top_INST : label is "8'b00010000";
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARREADY : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARREADY";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARVALID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARVALID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWREADY : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWREADY";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWVALID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWVALID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_BREADY : signal is "xilinx.com:interface:aximm:1.0 SAXI4 BREADY";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_BVALID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 BVALID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RREADY : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RREADY";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RVALID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RVALID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_WREADY : signal is "xilinx.com:interface:aximm:1.0 SAXI4 WREADY";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_WVALID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 WVALID";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_IN_NOC_CREDIT_RDY : signal is "xilinx.com:interface:npp:1.0 SNPP CREDIT_RDY";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_OUT_NOC_CREDIT_RDY : signal is "xilinx.com:interface:npp:1.0 MNPP CREDIT_RDY";
  attribute dont_touch : string;
  attribute dont_touch of NMU : signal is "true";
  attribute X_INTERFACE_INFO of aclk : signal is "xilinx.com:signal:clock:1.0 aclk aclk";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of aclk : signal is "XIL_INTERFACENAME aclk, ASSOCIATED_BUSIF SAXI4:SAXI_STREAM, FREQ_HZ 100000000, PHASE 0.000";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARADDR : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARADDR";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARBURST : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARBURST";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARCACHE : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARCACHE";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARLEN : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARLEN";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARLOCK : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARLOCK";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARPROT : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARPROT";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARQOS : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARQOS";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARREGION : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARREGION";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARSIZE : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARSIZE";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARUSER : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARUSER";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWADDR : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWADDR";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWBURST : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWBURST";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWCACHE : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWCACHE";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWLEN : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWLEN";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWLOCK : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWLOCK";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWPROT : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWPROT";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWQOS : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWQOS";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWREGION : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWREGION";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWSIZE : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWSIZE";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWUSER : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWUSER";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_BID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 BID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_BRESP : signal is "xilinx.com:interface:aximm:1.0 SAXI4 BRESP";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RDATA : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RDATA";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RLAST : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RLAST";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RRESP : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RRESP";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RUSER : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RUSER";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_WDATA : signal is "xilinx.com:interface:aximm:1.0 SAXI4 WDATA";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_WLAST : signal is "xilinx.com:interface:aximm:1.0 SAXI4 WLAST";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_WSTRB : signal is "xilinx.com:interface:aximm:1.0 SAXI4 WSTRB";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_WUSER : signal is "xilinx.com:interface:aximm:1.0 SAXI4 WUSER";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_IN_NOC_CREDIT_RETURN : signal is "xilinx.com:interface:npp:1.0 SNPP CREDIT_RETURN";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_IN_NOC_FLIT : signal is "xilinx.com:interface:npp:1.0 SNPP FLIT";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_IN_NOC_VALID : signal is "xilinx.com:interface:npp:1.0 SNPP VALID";
  attribute X_INTERFACE_PARAMETER of IF_NOC_NPP_IN_NOC_VALID : signal is "XIL_INTERFACENAME SNPP, IN_SYNTHESIS_HDL NO, CAN_DEBUG false";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_OUT_NOC_CREDIT_RETURN : signal is "xilinx.com:interface:npp:1.0 MNPP CREDIT_RETURN";
  attribute X_INTERFACE_PARAMETER of IF_NOC_NPP_OUT_NOC_CREDIT_RETURN : signal is "XIL_INTERFACENAME MNPP, IN_SYNTHESIS_HDL NO, CAN_DEBUG false";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_OUT_NOC_FLIT : signal is "xilinx.com:interface:npp:1.0 MNPP FLIT";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_OUT_NOC_VALID : signal is "xilinx.com:interface:npp:1.0 MNPP VALID";
begin
bd_d758_S06_AXI_rpu_0_top_INST: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0_top
     port map (
      AXI_IN => AXI_IN,
      IF_NOC_AXI_ARADDR(63 downto 0) => IF_NOC_AXI_ARADDR(63 downto 0),
      IF_NOC_AXI_ARBURST(1 downto 0) => IF_NOC_AXI_ARBURST(1 downto 0),
      IF_NOC_AXI_ARCACHE(3 downto 0) => IF_NOC_AXI_ARCACHE(3 downto 0),
      IF_NOC_AXI_ARID(15 downto 0) => IF_NOC_AXI_ARID(15 downto 0),
      IF_NOC_AXI_ARLEN(7 downto 0) => IF_NOC_AXI_ARLEN(7 downto 0),
      IF_NOC_AXI_ARLOCK(0) => IF_NOC_AXI_ARLOCK(0),
      IF_NOC_AXI_ARPROT(2 downto 0) => IF_NOC_AXI_ARPROT(2 downto 0),
      IF_NOC_AXI_ARQOS(3 downto 0) => IF_NOC_AXI_ARQOS(3 downto 0),
      IF_NOC_AXI_ARREADY => IF_NOC_AXI_ARREADY,
      IF_NOC_AXI_ARREGION(3 downto 0) => IF_NOC_AXI_ARREGION(3 downto 0),
      IF_NOC_AXI_ARSIZE(2 downto 0) => IF_NOC_AXI_ARSIZE(2 downto 0),
      IF_NOC_AXI_ARUSER(17 downto 0) => IF_NOC_AXI_ARUSER(17 downto 0),
      IF_NOC_AXI_ARVALID => IF_NOC_AXI_ARVALID,
      IF_NOC_AXI_AWADDR(63 downto 0) => IF_NOC_AXI_AWADDR(63 downto 0),
      IF_NOC_AXI_AWBURST(1 downto 0) => IF_NOC_AXI_AWBURST(1 downto 0),
      IF_NOC_AXI_AWCACHE(3 downto 0) => IF_NOC_AXI_AWCACHE(3 downto 0),
      IF_NOC_AXI_AWID(15 downto 0) => IF_NOC_AXI_AWID(15 downto 0),
      IF_NOC_AXI_AWLEN(7 downto 0) => IF_NOC_AXI_AWLEN(7 downto 0),
      IF_NOC_AXI_AWLOCK(0) => IF_NOC_AXI_AWLOCK(0),
      IF_NOC_AXI_AWPROT(2 downto 0) => IF_NOC_AXI_AWPROT(2 downto 0),
      IF_NOC_AXI_AWQOS(3 downto 0) => IF_NOC_AXI_AWQOS(3 downto 0),
      IF_NOC_AXI_AWREADY => IF_NOC_AXI_AWREADY,
      IF_NOC_AXI_AWREGION(3 downto 0) => IF_NOC_AXI_AWREGION(3 downto 0),
      IF_NOC_AXI_AWSIZE(2 downto 0) => IF_NOC_AXI_AWSIZE(2 downto 0),
      IF_NOC_AXI_AWUSER(17 downto 0) => IF_NOC_AXI_AWUSER(17 downto 0),
      IF_NOC_AXI_AWVALID => IF_NOC_AXI_AWVALID,
      IF_NOC_AXI_BID(15 downto 0) => IF_NOC_AXI_BID(15 downto 0),
      IF_NOC_AXI_BREADY => IF_NOC_AXI_BREADY,
      IF_NOC_AXI_BRESP(1 downto 0) => IF_NOC_AXI_BRESP(1 downto 0),
      IF_NOC_AXI_BVALID => IF_NOC_AXI_BVALID,
      IF_NOC_AXI_RDATA(127 downto 0) => IF_NOC_AXI_RDATA(127 downto 0),
      IF_NOC_AXI_RID(15 downto 0) => IF_NOC_AXI_RID(15 downto 0),
      IF_NOC_AXI_RLAST(0) => IF_NOC_AXI_RLAST(0),
      IF_NOC_AXI_RREADY => IF_NOC_AXI_RREADY,
      IF_NOC_AXI_RRESP(1 downto 0) => IF_NOC_AXI_RRESP(1 downto 0),
      IF_NOC_AXI_RUSER(16 downto 0) => IF_NOC_AXI_RUSER(16 downto 0),
      IF_NOC_AXI_RVALID => IF_NOC_AXI_RVALID,
      IF_NOC_AXI_WDATA(127 downto 0) => IF_NOC_AXI_WDATA(127 downto 0),
      IF_NOC_AXI_WLAST(0) => IF_NOC_AXI_WLAST(0),
      IF_NOC_AXI_WREADY => IF_NOC_AXI_WREADY,
      IF_NOC_AXI_WSTRB(15 downto 0) => IF_NOC_AXI_WSTRB(15 downto 0),
      IF_NOC_AXI_WUSER(16 downto 0) => IF_NOC_AXI_WUSER(16 downto 0),
      IF_NOC_AXI_WVALID => IF_NOC_AXI_WVALID,
      IF_NOC_NPP_IN_NOC_CREDIT_RDY => IF_NOC_NPP_IN_NOC_CREDIT_RDY,
      IF_NOC_NPP_IN_NOC_CREDIT_RETURN(7 downto 0) => IF_NOC_NPP_IN_NOC_CREDIT_RETURN(7 downto 0),
      IF_NOC_NPP_IN_NOC_FLIT(181 downto 0) => IF_NOC_NPP_IN_NOC_FLIT(181 downto 0),
      IF_NOC_NPP_IN_NOC_VALID(7 downto 0) => IF_NOC_NPP_IN_NOC_VALID(7 downto 0),
      IF_NOC_NPP_OUT_NOC_CREDIT_RDY => IF_NOC_NPP_OUT_NOC_CREDIT_RDY,
      IF_NOC_NPP_OUT_NOC_CREDIT_RETURN(7 downto 0) => IF_NOC_NPP_OUT_NOC_CREDIT_RETURN(7 downto 0),
      IF_NOC_NPP_OUT_NOC_FLIT(181 downto 0) => IF_NOC_NPP_OUT_NOC_FLIT(181 downto 0),
      IF_NOC_NPP_OUT_NOC_VALID(7 downto 0) => IF_NOC_NPP_OUT_NOC_VALID(7 downto 0),
      NMU => NMU,
      NMU_RD_DEST_MODE => NMU_RD_DEST_MODE,
      NMU_RD_USR_DST(11 downto 0) => NMU_RD_USR_DST(11 downto 0),
      NMU_WR_DEST_MODE => NMU_WR_DEST_MODE,
      NMU_WR_USR_DST(11 downto 0) => NMU_WR_USR_DST(11 downto 0),
      aclk => aclk
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0 is
  port (
    IF_NOC_AXI_WVALID : in STD_LOGIC;
    IF_NOC_AXI_WREADY : out STD_LOGIC;
    IF_NOC_AXI_WLAST : in STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_AWID : in STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_WDATA : in STD_LOGIC_VECTOR ( 127 downto 0 );
    IF_NOC_AXI_WSTRB : in STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_ARREADY : out STD_LOGIC;
    IF_NOC_AXI_AWREADY : out STD_LOGIC;
    IF_NOC_AXI_BID : out STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_BRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_BUSER : out STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_BVALID : out STD_LOGIC;
    IF_NOC_AXI_RDATA : out STD_LOGIC_VECTOR ( 127 downto 0 );
    IF_NOC_AXI_RID : out STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_RLAST : out STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_RRESP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_RUSER : out STD_LOGIC_VECTOR ( 16 downto 0 );
    IF_NOC_AXI_RVALID : out STD_LOGIC;
    IF_NOC_AXI_ARADDR : in STD_LOGIC_VECTOR ( 63 downto 0 );
    IF_NOC_AXI_ARBURST : in STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_ARCACHE : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_ARID : in STD_LOGIC_VECTOR ( 15 downto 0 );
    IF_NOC_AXI_ARLEN : in STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_AXI_ARLOCK : in STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_ARPROT : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_ARQOS : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_ARREGION : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_ARSIZE : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_ARUSER : in STD_LOGIC_VECTOR ( 17 downto 0 );
    IF_NOC_AXI_ARVALID : in STD_LOGIC;
    IF_NOC_AXI_AWADDR : in STD_LOGIC_VECTOR ( 63 downto 0 );
    IF_NOC_AXI_AWBURST : in STD_LOGIC_VECTOR ( 1 downto 0 );
    IF_NOC_AXI_AWCACHE : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_AWLEN : in STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_AXI_AWLOCK : in STD_LOGIC_VECTOR ( 0 to 0 );
    IF_NOC_AXI_AWPROT : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_AWQOS : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_AWREGION : in STD_LOGIC_VECTOR ( 3 downto 0 );
    IF_NOC_AXI_AWSIZE : in STD_LOGIC_VECTOR ( 2 downto 0 );
    IF_NOC_AXI_AWUSER : in STD_LOGIC_VECTOR ( 17 downto 0 );
    IF_NOC_AXI_AWVALID : in STD_LOGIC;
    IF_NOC_AXI_BREADY : in STD_LOGIC;
    IF_NOC_AXI_RREADY : in STD_LOGIC;
    IF_NOC_AXI_WUSER : in STD_LOGIC_VECTOR ( 16 downto 0 );
    NMU_RD_DEST_MODE : in STD_LOGIC;
    NMU_WR_DEST_MODE : in STD_LOGIC;
    IF_NOC_NPP_IN_NOC_CREDIT_RETURN : out STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_NPP_OUT_NOC_CREDIT_RDY : out STD_LOGIC;
    IF_NOC_NPP_OUT_NOC_FLIT : out STD_LOGIC_VECTOR ( 181 downto 0 );
    IF_NOC_NPP_OUT_NOC_VALID : out STD_LOGIC_VECTOR ( 7 downto 0 );
    aclk : in STD_LOGIC;
    IF_NOC_NPP_IN_NOC_CREDIT_RDY : in STD_LOGIC;
    IF_NOC_NPP_IN_NOC_FLIT : in STD_LOGIC_VECTOR ( 181 downto 0 );
    IF_NOC_NPP_IN_NOC_VALID : in STD_LOGIC_VECTOR ( 7 downto 0 );
    IF_NOC_NPP_OUT_NOC_CREDIT_RETURN : in STD_LOGIC_VECTOR ( 7 downto 0 );
    NMU : out STD_LOGIC;
    AXI_IN : in STD_LOGIC;
    NMU_WR_USR_DST : in STD_LOGIC_VECTOR ( 11 downto 0 );
    NMU_RD_USR_DST : in STD_LOGIC_VECTOR ( 11 downto 0 )
  );
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0 : entity is "noc_nmu_0,noc_nmu_v1_0_4_0,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0 : entity is "yes";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0 : entity is "noc_nmu_v1_0_4_0,Vivado 2018.1.0";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0 is
  attribute REG_ADDR_DST0 : string;
  attribute REG_ADDR_DST0 of bd_d758_S07_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST1 : string;
  attribute REG_ADDR_DST1 of bd_d758_S07_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST10 : string;
  attribute REG_ADDR_DST10 of bd_d758_S07_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST11 : string;
  attribute REG_ADDR_DST11 of bd_d758_S07_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST12 : string;
  attribute REG_ADDR_DST12 of bd_d758_S07_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST13 : string;
  attribute REG_ADDR_DST13 of bd_d758_S07_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST14 : string;
  attribute REG_ADDR_DST14 of bd_d758_S07_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST15 : string;
  attribute REG_ADDR_DST15 of bd_d758_S07_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST2 : string;
  attribute REG_ADDR_DST2 of bd_d758_S07_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST3 : string;
  attribute REG_ADDR_DST3 of bd_d758_S07_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST4 : string;
  attribute REG_ADDR_DST4 of bd_d758_S07_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST5 : string;
  attribute REG_ADDR_DST5 of bd_d758_S07_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST6 : string;
  attribute REG_ADDR_DST6 of bd_d758_S07_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST7 : string;
  attribute REG_ADDR_DST7 of bd_d758_S07_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST8 : string;
  attribute REG_ADDR_DST8 of bd_d758_S07_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_DST9 : string;
  attribute REG_ADDR_DST9 of bd_d758_S07_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_ENABLE : string;
  attribute REG_ADDR_ENABLE of bd_d758_S07_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_MADDR0 : string;
  attribute REG_ADDR_MADDR0 of bd_d758_S07_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR1 : string;
  attribute REG_ADDR_MADDR1 of bd_d758_S07_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR10 : string;
  attribute REG_ADDR_MADDR10 of bd_d758_S07_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR11 : string;
  attribute REG_ADDR_MADDR11 of bd_d758_S07_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR12 : string;
  attribute REG_ADDR_MADDR12 of bd_d758_S07_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR13 : string;
  attribute REG_ADDR_MADDR13 of bd_d758_S07_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR14 : string;
  attribute REG_ADDR_MADDR14 of bd_d758_S07_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR15 : string;
  attribute REG_ADDR_MADDR15 of bd_d758_S07_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR2 : string;
  attribute REG_ADDR_MADDR2 of bd_d758_S07_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR3 : string;
  attribute REG_ADDR_MADDR3 of bd_d758_S07_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR4 : string;
  attribute REG_ADDR_MADDR4 of bd_d758_S07_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR5 : string;
  attribute REG_ADDR_MADDR5 of bd_d758_S07_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR6 : string;
  attribute REG_ADDR_MADDR6 of bd_d758_S07_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR7 : string;
  attribute REG_ADDR_MADDR7 of bd_d758_S07_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR8 : string;
  attribute REG_ADDR_MADDR8 of bd_d758_S07_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MADDR9 : string;
  attribute REG_ADDR_MADDR9 of bd_d758_S07_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK0 : string;
  attribute REG_ADDR_MASK0 of bd_d758_S07_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK1 : string;
  attribute REG_ADDR_MASK1 of bd_d758_S07_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK10 : string;
  attribute REG_ADDR_MASK10 of bd_d758_S07_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK11 : string;
  attribute REG_ADDR_MASK11 of bd_d758_S07_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK12 : string;
  attribute REG_ADDR_MASK12 of bd_d758_S07_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK13 : string;
  attribute REG_ADDR_MASK13 of bd_d758_S07_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK14 : string;
  attribute REG_ADDR_MASK14 of bd_d758_S07_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK15 : string;
  attribute REG_ADDR_MASK15 of bd_d758_S07_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK2 : string;
  attribute REG_ADDR_MASK2 of bd_d758_S07_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK3 : string;
  attribute REG_ADDR_MASK3 of bd_d758_S07_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK4 : string;
  attribute REG_ADDR_MASK4 of bd_d758_S07_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK5 : string;
  attribute REG_ADDR_MASK5 of bd_d758_S07_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK6 : string;
  attribute REG_ADDR_MASK6 of bd_d758_S07_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK7 : string;
  attribute REG_ADDR_MASK7 of bd_d758_S07_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK8 : string;
  attribute REG_ADDR_MASK8 of bd_d758_S07_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_MASK9 : string;
  attribute REG_ADDR_MASK9 of bd_d758_S07_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_REMAP : string;
  attribute REG_ADDR_REMAP of bd_d758_S07_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_ADDR_RPADDR0 : string;
  attribute REG_ADDR_RPADDR0 of bd_d758_S07_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR1 : string;
  attribute REG_ADDR_RPADDR1 of bd_d758_S07_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR10 : string;
  attribute REG_ADDR_RPADDR10 of bd_d758_S07_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR11 : string;
  attribute REG_ADDR_RPADDR11 of bd_d758_S07_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR12 : string;
  attribute REG_ADDR_RPADDR12 of bd_d758_S07_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR13 : string;
  attribute REG_ADDR_RPADDR13 of bd_d758_S07_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR14 : string;
  attribute REG_ADDR_RPADDR14 of bd_d758_S07_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR15 : string;
  attribute REG_ADDR_RPADDR15 of bd_d758_S07_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR2 : string;
  attribute REG_ADDR_RPADDR2 of bd_d758_S07_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR3 : string;
  attribute REG_ADDR_RPADDR3 of bd_d758_S07_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR4 : string;
  attribute REG_ADDR_RPADDR4 of bd_d758_S07_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR5 : string;
  attribute REG_ADDR_RPADDR5 of bd_d758_S07_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR6 : string;
  attribute REG_ADDR_RPADDR6 of bd_d758_S07_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR7 : string;
  attribute REG_ADDR_RPADDR7 of bd_d758_S07_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR8 : string;
  attribute REG_ADDR_RPADDR8 of bd_d758_S07_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADDR_RPADDR9 : string;
  attribute REG_ADDR_RPADDR9 of bd_d758_S07_AXI_nmu_0_top_INST : label is "32'b00000000000000000000000000000000";
  attribute REG_ADR_MAP_CPM : string;
  attribute REG_ADR_MAP_CPM of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_FPD_AFI_0 : string;
  attribute REG_ADR_MAP_FPD_AFI_0 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_FPD_AFI_1 : string;
  attribute REG_ADR_MAP_FPD_AFI_1 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_LPD_AFI_FS : string;
  attribute REG_ADR_MAP_LPD_AFI_FS of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_0 : string;
  attribute REG_ADR_MAP_ME_ARRAY_0 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_1 : string;
  attribute REG_ADR_MAP_ME_ARRAY_1 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_2 : string;
  attribute REG_ADR_MAP_ME_ARRAY_2 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_ME_ARRAY_3 : string;
  attribute REG_ADR_MAP_ME_ARRAY_3 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_PCIE : string;
  attribute REG_ADR_MAP_PCIE of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_PMC : string;
  attribute REG_ADR_MAP_PMC of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_0 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_0 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_1 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_1 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_2 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_2 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_PMC_ALIAS_3 : string;
  attribute REG_ADR_MAP_PMC_ALIAS_3 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_QSPI : string;
  attribute REG_ADR_MAP_QSPI of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_STM_GIC : string;
  attribute REG_ADR_MAP_STM_GIC of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_ADR_MAP_XPDS : string;
  attribute REG_ADR_MAP_XPDS of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_AXI_NON_MOD_DISABLE : string;
  attribute REG_AXI_NON_MOD_DISABLE of bd_d758_S07_AXI_nmu_0_top_INST : label is "1'b0";
  attribute REG_AXI_PAR_CHK : string;
  attribute REG_AXI_PAR_CHK of bd_d758_S07_AXI_nmu_0_top_INST : label is "2'b00";
  attribute REG_CHOPSIZE : string;
  attribute REG_CHOPSIZE of bd_d758_S07_AXI_nmu_0_top_INST : label is "4'b1010";
  attribute REG_DDR_ADR_MAP0 : string;
  attribute REG_DDR_ADR_MAP0 of bd_d758_S07_AXI_nmu_0_top_INST : label is "15'b110010010010010";
  attribute REG_DDR_ADR_MAP1 : string;
  attribute REG_DDR_ADR_MAP1 of bd_d758_S07_AXI_nmu_0_top_INST : label is "15'b010001000001000";
  attribute REG_DDR_ADR_MAP2 : string;
  attribute REG_DDR_ADR_MAP2 of bd_d758_S07_AXI_nmu_0_top_INST : label is "15'b001111111111111";
  attribute REG_DDR_ADR_MAP3 : string;
  attribute REG_DDR_ADR_MAP3 of bd_d758_S07_AXI_nmu_0_top_INST : label is "15'b010001000001000";
  attribute REG_DDR_ADR_MAP4 : string;
  attribute REG_DDR_ADR_MAP4 of bd_d758_S07_AXI_nmu_0_top_INST : label is "15'b001111111111111";
  attribute REG_DDR_ADR_MAP5 : string;
  attribute REG_DDR_ADR_MAP5 of bd_d758_S07_AXI_nmu_0_top_INST : label is "15'b001111111111111";
  attribute REG_DDR_ADR_MAP6 : string;
  attribute REG_DDR_ADR_MAP6 of bd_d758_S07_AXI_nmu_0_top_INST : label is "15'b001111111111111";
  attribute REG_DDR_DST_MAP0 : string;
  attribute REG_DDR_DST_MAP0 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b001000000000";
  attribute REG_DDR_DST_MAP1 : string;
  attribute REG_DDR_DST_MAP1 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b001001000000";
  attribute REG_DDR_DST_MAP2 : string;
  attribute REG_DDR_DST_MAP2 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b001010000000";
  attribute REG_DDR_DST_MAP3 : string;
  attribute REG_DDR_DST_MAP3 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_DDR_DST_MAP4 : string;
  attribute REG_DDR_DST_MAP4 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_DDR_DST_MAP5 : string;
  attribute REG_DDR_DST_MAP5 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_DDR_DST_MAP6 : string;
  attribute REG_DDR_DST_MAP6 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_DDR_DST_MAP7 : string;
  attribute REG_DDR_DST_MAP7 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_DWIDTH : string;
  attribute REG_DWIDTH of bd_d758_S07_AXI_nmu_0_top_INST : label is "3'b100";
  attribute REG_ECC_CHK_EN : string;
  attribute REG_ECC_CHK_EN of bd_d758_S07_AXI_nmu_0_top_INST : label is "1'b1";
  attribute REG_HBM_MAP_T0_CH0 : string;
  attribute REG_HBM_MAP_T0_CH0 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH1 : string;
  attribute REG_HBM_MAP_T0_CH1 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH10 : string;
  attribute REG_HBM_MAP_T0_CH10 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH11 : string;
  attribute REG_HBM_MAP_T0_CH11 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH12 : string;
  attribute REG_HBM_MAP_T0_CH12 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH13 : string;
  attribute REG_HBM_MAP_T0_CH13 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH14 : string;
  attribute REG_HBM_MAP_T0_CH14 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH15 : string;
  attribute REG_HBM_MAP_T0_CH15 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH2 : string;
  attribute REG_HBM_MAP_T0_CH2 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH3 : string;
  attribute REG_HBM_MAP_T0_CH3 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH4 : string;
  attribute REG_HBM_MAP_T0_CH4 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH5 : string;
  attribute REG_HBM_MAP_T0_CH5 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH6 : string;
  attribute REG_HBM_MAP_T0_CH6 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH7 : string;
  attribute REG_HBM_MAP_T0_CH7 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH8 : string;
  attribute REG_HBM_MAP_T0_CH8 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T0_CH9 : string;
  attribute REG_HBM_MAP_T0_CH9 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH0 : string;
  attribute REG_HBM_MAP_T1_CH0 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH1 : string;
  attribute REG_HBM_MAP_T1_CH1 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH10 : string;
  attribute REG_HBM_MAP_T1_CH10 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH11 : string;
  attribute REG_HBM_MAP_T1_CH11 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH12 : string;
  attribute REG_HBM_MAP_T1_CH12 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH13 : string;
  attribute REG_HBM_MAP_T1_CH13 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH14 : string;
  attribute REG_HBM_MAP_T1_CH14 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH15 : string;
  attribute REG_HBM_MAP_T1_CH15 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH2 : string;
  attribute REG_HBM_MAP_T1_CH2 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH3 : string;
  attribute REG_HBM_MAP_T1_CH3 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH4 : string;
  attribute REG_HBM_MAP_T1_CH4 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH5 : string;
  attribute REG_HBM_MAP_T1_CH5 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH6 : string;
  attribute REG_HBM_MAP_T1_CH6 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH7 : string;
  attribute REG_HBM_MAP_T1_CH7 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH8 : string;
  attribute REG_HBM_MAP_T1_CH8 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T1_CH9 : string;
  attribute REG_HBM_MAP_T1_CH9 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH0 : string;
  attribute REG_HBM_MAP_T2_CH0 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH1 : string;
  attribute REG_HBM_MAP_T2_CH1 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH10 : string;
  attribute REG_HBM_MAP_T2_CH10 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH11 : string;
  attribute REG_HBM_MAP_T2_CH11 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH12 : string;
  attribute REG_HBM_MAP_T2_CH12 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH13 : string;
  attribute REG_HBM_MAP_T2_CH13 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH14 : string;
  attribute REG_HBM_MAP_T2_CH14 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH15 : string;
  attribute REG_HBM_MAP_T2_CH15 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH2 : string;
  attribute REG_HBM_MAP_T2_CH2 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH3 : string;
  attribute REG_HBM_MAP_T2_CH3 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH4 : string;
  attribute REG_HBM_MAP_T2_CH4 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH5 : string;
  attribute REG_HBM_MAP_T2_CH5 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH6 : string;
  attribute REG_HBM_MAP_T2_CH6 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH7 : string;
  attribute REG_HBM_MAP_T2_CH7 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH8 : string;
  attribute REG_HBM_MAP_T2_CH8 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T2_CH9 : string;
  attribute REG_HBM_MAP_T2_CH9 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH0 : string;
  attribute REG_HBM_MAP_T3_CH0 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH1 : string;
  attribute REG_HBM_MAP_T3_CH1 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH10 : string;
  attribute REG_HBM_MAP_T3_CH10 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH11 : string;
  attribute REG_HBM_MAP_T3_CH11 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH12 : string;
  attribute REG_HBM_MAP_T3_CH12 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH13 : string;
  attribute REG_HBM_MAP_T3_CH13 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH14 : string;
  attribute REG_HBM_MAP_T3_CH14 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH15 : string;
  attribute REG_HBM_MAP_T3_CH15 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH2 : string;
  attribute REG_HBM_MAP_T3_CH2 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH3 : string;
  attribute REG_HBM_MAP_T3_CH3 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH4 : string;
  attribute REG_HBM_MAP_T3_CH4 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH5 : string;
  attribute REG_HBM_MAP_T3_CH5 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH6 : string;
  attribute REG_HBM_MAP_T3_CH6 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH7 : string;
  attribute REG_HBM_MAP_T3_CH7 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH8 : string;
  attribute REG_HBM_MAP_T3_CH8 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_HBM_MAP_T3_CH9 : string;
  attribute REG_HBM_MAP_T3_CH9 of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111111000000";
  attribute REG_MODE_SELECT : string;
  attribute REG_MODE_SELECT of bd_d758_S07_AXI_nmu_0_top_INST : label is "16'b0000000000000000";
  attribute REG_OUTSTANDING_RD_TXN : string;
  attribute REG_OUTSTANDING_RD_TXN of bd_d758_S07_AXI_nmu_0_top_INST : label is "7'b1000000";
  attribute REG_OUTSTANDING_WR_TXN : string;
  attribute REG_OUTSTANDING_WR_TXN of bd_d758_S07_AXI_nmu_0_top_INST : label is "7'b1000000";
  attribute REG_PRIORITY : string;
  attribute REG_PRIORITY of bd_d758_S07_AXI_nmu_0_top_INST : label is "2'b00";
  attribute REG_RD_AXPROT_SEL : string;
  attribute REG_RD_AXPROT_SEL of bd_d758_S07_AXI_nmu_0_top_INST : label is "6'b000000";
  attribute REG_RD_RATE_CREDIT_DROP : string;
  attribute REG_RD_RATE_CREDIT_DROP of bd_d758_S07_AXI_nmu_0_top_INST : label is "10'b0000000100";
  attribute REG_RD_RATE_CREDIT_LIMIT : string;
  attribute REG_RD_RATE_CREDIT_LIMIT of bd_d758_S07_AXI_nmu_0_top_INST : label is "13'b0000100000000";
  attribute REG_RD_VCA_TOKEN0 : string;
  attribute REG_RD_VCA_TOKEN0 of bd_d758_S07_AXI_nmu_0_top_INST : label is "8'b00110011";
  attribute REG_RPOISON_TO_SLVERR : string;
  attribute REG_RPOISON_TO_SLVERR of bd_d758_S07_AXI_nmu_0_top_INST : label is "1'b0";
  attribute REG_RROB_RAM_SETTING : string;
  attribute REG_RROB_RAM_SETTING of bd_d758_S07_AXI_nmu_0_top_INST : label is "9'b000010010";
  attribute REG_SMID_SEL : string;
  attribute REG_SMID_SEL of bd_d758_S07_AXI_nmu_0_top_INST : label is "20'b00000000000000000000";
  attribute REG_SRC : string;
  attribute REG_SRC of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b000000000000";
  attribute REG_TBASE_AXI_TIMEOUT : string;
  attribute REG_TBASE_AXI_TIMEOUT of bd_d758_S07_AXI_nmu_0_top_INST : label is "3'b001";
  attribute REG_TBASE_MODE_RLIMIT_RD : string;
  attribute REG_TBASE_MODE_RLIMIT_RD of bd_d758_S07_AXI_nmu_0_top_INST : label is "3'b010";
  attribute REG_TBASE_MODE_RLIMIT_WR : string;
  attribute REG_TBASE_MODE_RLIMIT_WR of bd_d758_S07_AXI_nmu_0_top_INST : label is "3'b010";
  attribute REG_TBASE_TRK_TIMEOUT : string;
  attribute REG_TBASE_TRK_TIMEOUT of bd_d758_S07_AXI_nmu_0_top_INST : label is "3'b001";
  attribute REG_VC_MAP : string;
  attribute REG_VC_MAP of bd_d758_S07_AXI_nmu_0_top_INST : label is "12'b111110101000";
  attribute REG_WBUF_LAUNCH_SIZE : string;
  attribute REG_WBUF_LAUNCH_SIZE of bd_d758_S07_AXI_nmu_0_top_INST : label is "6'b010000";
  attribute REG_WBUF_RAM_SETTING : string;
  attribute REG_WBUF_RAM_SETTING of bd_d758_S07_AXI_nmu_0_top_INST : label is "9'b000010010";
  attribute REG_WR_AXPROT_SEL : string;
  attribute REG_WR_AXPROT_SEL of bd_d758_S07_AXI_nmu_0_top_INST : label is "6'b000000";
  attribute REG_WR_RATE_CREDIT_DROP : string;
  attribute REG_WR_RATE_CREDIT_DROP of bd_d758_S07_AXI_nmu_0_top_INST : label is "10'b0000000100";
  attribute REG_WR_RATE_CREDIT_LIMIT : string;
  attribute REG_WR_RATE_CREDIT_LIMIT of bd_d758_S07_AXI_nmu_0_top_INST : label is "13'b0000100000000";
  attribute REG_WR_VCA_TOKEN0 : string;
  attribute REG_WR_VCA_TOKEN0 of bd_d758_S07_AXI_nmu_0_top_INST : label is "8'b00010000";
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARREADY : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARREADY";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARVALID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARVALID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWREADY : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWREADY";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWVALID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWVALID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_BREADY : signal is "xilinx.com:interface:aximm:1.0 SAXI4 BREADY";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_BVALID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 BVALID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RREADY : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RREADY";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RVALID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RVALID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_WREADY : signal is "xilinx.com:interface:aximm:1.0 SAXI4 WREADY";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_WVALID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 WVALID";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_IN_NOC_CREDIT_RDY : signal is "xilinx.com:interface:npp:1.0 SNPP CREDIT_RDY";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_OUT_NOC_CREDIT_RDY : signal is "xilinx.com:interface:npp:1.0 MNPP CREDIT_RDY";
  attribute dont_touch : string;
  attribute dont_touch of NMU : signal is "true";
  attribute X_INTERFACE_INFO of aclk : signal is "xilinx.com:signal:clock:1.0 aclk aclk";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of aclk : signal is "XIL_INTERFACENAME aclk, ASSOCIATED_BUSIF SAXI4:SAXI_STREAM, FREQ_HZ 100000000, PHASE 0.000";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARADDR : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARADDR";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARBURST : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARBURST";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARCACHE : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARCACHE";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARLEN : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARLEN";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARLOCK : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARLOCK";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARPROT : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARPROT";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARQOS : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARQOS";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARREGION : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARREGION";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARSIZE : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARSIZE";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_ARUSER : signal is "xilinx.com:interface:aximm:1.0 SAXI4 ARUSER";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWADDR : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWADDR";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWBURST : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWBURST";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWCACHE : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWCACHE";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWLEN : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWLEN";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWLOCK : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWLOCK";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWPROT : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWPROT";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWQOS : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWQOS";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWREGION : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWREGION";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWSIZE : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWSIZE";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_AWUSER : signal is "xilinx.com:interface:aximm:1.0 SAXI4 AWUSER";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_BID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 BID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_BRESP : signal is "xilinx.com:interface:aximm:1.0 SAXI4 BRESP";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_BUSER : signal is "xilinx.com:interface:aximm:1.0 SAXI4 BUSER";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RDATA : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RDATA";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RID : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RID";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RLAST : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RLAST";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RRESP : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RRESP";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_RUSER : signal is "xilinx.com:interface:aximm:1.0 SAXI4 RUSER";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_WDATA : signal is "xilinx.com:interface:aximm:1.0 SAXI4 WDATA";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_WLAST : signal is "xilinx.com:interface:aximm:1.0 SAXI4 WLAST";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_WSTRB : signal is "xilinx.com:interface:aximm:1.0 SAXI4 WSTRB";
  attribute X_INTERFACE_INFO of IF_NOC_AXI_WUSER : signal is "xilinx.com:interface:aximm:1.0 SAXI4 WUSER";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_IN_NOC_CREDIT_RETURN : signal is "xilinx.com:interface:npp:1.0 SNPP CREDIT_RETURN";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_IN_NOC_FLIT : signal is "xilinx.com:interface:npp:1.0 SNPP FLIT";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_IN_NOC_VALID : signal is "xilinx.com:interface:npp:1.0 SNPP VALID";
  attribute X_INTERFACE_PARAMETER of IF_NOC_NPP_IN_NOC_VALID : signal is "XIL_INTERFACENAME SNPP, IN_SYNTHESIS_HDL NO, CAN_DEBUG false";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_OUT_NOC_CREDIT_RETURN : signal is "xilinx.com:interface:npp:1.0 MNPP CREDIT_RETURN";
  attribute X_INTERFACE_PARAMETER of IF_NOC_NPP_OUT_NOC_CREDIT_RETURN : signal is "XIL_INTERFACENAME MNPP, IN_SYNTHESIS_HDL NO, CAN_DEBUG false";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_OUT_NOC_FLIT : signal is "xilinx.com:interface:npp:1.0 MNPP FLIT";
  attribute X_INTERFACE_INFO of IF_NOC_NPP_OUT_NOC_VALID : signal is "xilinx.com:interface:npp:1.0 MNPP VALID";
begin
bd_d758_S07_AXI_nmu_0_top_INST: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0_top
     port map (
      AXI_IN => AXI_IN,
      IF_NOC_AXI_ARADDR(63 downto 0) => IF_NOC_AXI_ARADDR(63 downto 0),
      IF_NOC_AXI_ARBURST(1 downto 0) => IF_NOC_AXI_ARBURST(1 downto 0),
      IF_NOC_AXI_ARCACHE(3 downto 0) => IF_NOC_AXI_ARCACHE(3 downto 0),
      IF_NOC_AXI_ARID(15 downto 0) => IF_NOC_AXI_ARID(15 downto 0),
      IF_NOC_AXI_ARLEN(7 downto 0) => IF_NOC_AXI_ARLEN(7 downto 0),
      IF_NOC_AXI_ARLOCK(0) => IF_NOC_AXI_ARLOCK(0),
      IF_NOC_AXI_ARPROT(2 downto 0) => IF_NOC_AXI_ARPROT(2 downto 0),
      IF_NOC_AXI_ARQOS(3 downto 0) => IF_NOC_AXI_ARQOS(3 downto 0),
      IF_NOC_AXI_ARREADY => IF_NOC_AXI_ARREADY,
      IF_NOC_AXI_ARREGION(3 downto 0) => IF_NOC_AXI_ARREGION(3 downto 0),
      IF_NOC_AXI_ARSIZE(2 downto 0) => IF_NOC_AXI_ARSIZE(2 downto 0),
      IF_NOC_AXI_ARUSER(17 downto 0) => IF_NOC_AXI_ARUSER(17 downto 0),
      IF_NOC_AXI_ARVALID => IF_NOC_AXI_ARVALID,
      IF_NOC_AXI_AWADDR(63 downto 0) => IF_NOC_AXI_AWADDR(63 downto 0),
      IF_NOC_AXI_AWBURST(1 downto 0) => IF_NOC_AXI_AWBURST(1 downto 0),
      IF_NOC_AXI_AWCACHE(3 downto 0) => IF_NOC_AXI_AWCACHE(3 downto 0),
      IF_NOC_AXI_AWID(15 downto 0) => IF_NOC_AXI_AWID(15 downto 0),
      IF_NOC_AXI_AWLEN(7 downto 0) => IF_NOC_AXI_AWLEN(7 downto 0),
      IF_NOC_AXI_AWLOCK(0) => IF_NOC_AXI_AWLOCK(0),
      IF_NOC_AXI_AWPROT(2 downto 0) => IF_NOC_AXI_AWPROT(2 downto 0),
      IF_NOC_AXI_AWQOS(3 downto 0) => IF_NOC_AXI_AWQOS(3 downto 0),
      IF_NOC_AXI_AWREADY => IF_NOC_AXI_AWREADY,
      IF_NOC_AXI_AWREGION(3 downto 0) => IF_NOC_AXI_AWREGION(3 downto 0),
      IF_NOC_AXI_AWSIZE(2 downto 0) => IF_NOC_AXI_AWSIZE(2 downto 0),
      IF_NOC_AXI_AWUSER(17 downto 0) => IF_NOC_AXI_AWUSER(17 downto 0),
      IF_NOC_AXI_AWVALID => IF_NOC_AXI_AWVALID,
      IF_NOC_AXI_BID(15 downto 0) => IF_NOC_AXI_BID(15 downto 0),
      IF_NOC_AXI_BREADY => IF_NOC_AXI_BREADY,
      IF_NOC_AXI_BRESP(1 downto 0) => IF_NOC_AXI_BRESP(1 downto 0),
      IF_NOC_AXI_BUSER(15 downto 0) => IF_NOC_AXI_BUSER(15 downto 0),
      IF_NOC_AXI_BVALID => IF_NOC_AXI_BVALID,
      IF_NOC_AXI_RDATA(127 downto 0) => IF_NOC_AXI_RDATA(127 downto 0),
      IF_NOC_AXI_RID(15 downto 0) => IF_NOC_AXI_RID(15 downto 0),
      IF_NOC_AXI_RLAST(0) => IF_NOC_AXI_RLAST(0),
      IF_NOC_AXI_RREADY => IF_NOC_AXI_RREADY,
      IF_NOC_AXI_RRESP(1 downto 0) => IF_NOC_AXI_RRESP(1 downto 0),
      IF_NOC_AXI_RUSER(16 downto 0) => IF_NOC_AXI_RUSER(16 downto 0),
      IF_NOC_AXI_RVALID => IF_NOC_AXI_RVALID,
      IF_NOC_AXI_WDATA(127 downto 0) => IF_NOC_AXI_WDATA(127 downto 0),
      IF_NOC_AXI_WLAST(0) => IF_NOC_AXI_WLAST(0),
      IF_NOC_AXI_WREADY => IF_NOC_AXI_WREADY,
      IF_NOC_AXI_WSTRB(15 downto 0) => IF_NOC_AXI_WSTRB(15 downto 0),
      IF_NOC_AXI_WUSER(16 downto 0) => IF_NOC_AXI_WUSER(16 downto 0),
      IF_NOC_AXI_WVALID => IF_NOC_AXI_WVALID,
      IF_NOC_NPP_IN_NOC_CREDIT_RDY => IF_NOC_NPP_IN_NOC_CREDIT_RDY,
      IF_NOC_NPP_IN_NOC_CREDIT_RETURN(7 downto 0) => IF_NOC_NPP_IN_NOC_CREDIT_RETURN(7 downto 0),
      IF_NOC_NPP_IN_NOC_FLIT(181 downto 0) => IF_NOC_NPP_IN_NOC_FLIT(181 downto 0),
      IF_NOC_NPP_IN_NOC_VALID(7 downto 0) => IF_NOC_NPP_IN_NOC_VALID(7 downto 0),
      IF_NOC_NPP_OUT_NOC_CREDIT_RDY => IF_NOC_NPP_OUT_NOC_CREDIT_RDY,
      IF_NOC_NPP_OUT_NOC_CREDIT_RETURN(7 downto 0) => IF_NOC_NPP_OUT_NOC_CREDIT_RETURN(7 downto 0),
      IF_NOC_NPP_OUT_NOC_FLIT(181 downto 0) => IF_NOC_NPP_OUT_NOC_FLIT(181 downto 0),
      IF_NOC_NPP_OUT_NOC_VALID(7 downto 0) => IF_NOC_NPP_OUT_NOC_VALID(7 downto 0),
      NMU => NMU,
      NMU_RD_DEST_MODE => NMU_RD_DEST_MODE,
      NMU_RD_USR_DST(11 downto 0) => NMU_RD_USR_DST(11 downto 0),
      NMU_WR_DEST_MODE => NMU_WR_DEST_MODE,
      NMU_WR_USR_DST(11 downto 0) => NMU_WR_USR_DST(11 downto 0),
      aclk => aclk
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758 is
  port (
    M00_INI_internoc : out STD_LOGIC_VECTOR ( 0 to 0 );
    M01_INI_internoc : out STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_araddr : in STD_LOGIC_VECTOR ( 63 downto 0 );
    S00_AXI_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_arid : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S00_AXI_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S00_AXI_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_arready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_arregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_aruser : in STD_LOGIC_VECTOR ( 17 downto 0 );
    S00_AXI_arvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_awaddr : in STD_LOGIC_VECTOR ( 63 downto 0 );
    S00_AXI_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_awid : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S00_AXI_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S00_AXI_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_awready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_awregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_awuser : in STD_LOGIC_VECTOR ( 17 downto 0 );
    S00_AXI_awvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_bid : out STD_LOGIC_VECTOR ( 15 downto 0 );
    S00_AXI_bready : in STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_bvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_rdata : out STD_LOGIC_VECTOR ( 127 downto 0 );
    S00_AXI_rid : out STD_LOGIC_VECTOR ( 15 downto 0 );
    S00_AXI_rlast : out STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_rready : in STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_ruser : out STD_LOGIC_VECTOR ( 16 downto 0 );
    S00_AXI_rvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_wdata : in STD_LOGIC_VECTOR ( 127 downto 0 );
    S00_AXI_wlast : in STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_wready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_wstrb : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S00_AXI_wuser : in STD_LOGIC_VECTOR ( 16 downto 0 );
    S00_AXI_wvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S01_AXI_araddr : in STD_LOGIC_VECTOR ( 63 downto 0 );
    S01_AXI_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S01_AXI_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S01_AXI_arid : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S01_AXI_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S01_AXI_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S01_AXI_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S01_AXI_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S01_AXI_arready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S01_AXI_arregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S01_AXI_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S01_AXI_aruser : in STD_LOGIC_VECTOR ( 17 downto 0 );
    S01_AXI_arvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S01_AXI_awaddr : in STD_LOGIC_VECTOR ( 63 downto 0 );
    S01_AXI_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S01_AXI_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S01_AXI_awid : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S01_AXI_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S01_AXI_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S01_AXI_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S01_AXI_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S01_AXI_awready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S01_AXI_awregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S01_AXI_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S01_AXI_awuser : in STD_LOGIC_VECTOR ( 17 downto 0 );
    S01_AXI_awvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S01_AXI_bid : out STD_LOGIC_VECTOR ( 15 downto 0 );
    S01_AXI_bready : in STD_LOGIC_VECTOR ( 0 to 0 );
    S01_AXI_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S01_AXI_bvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    S01_AXI_rdata : out STD_LOGIC_VECTOR ( 127 downto 0 );
    S01_AXI_rid : out STD_LOGIC_VECTOR ( 15 downto 0 );
    S01_AXI_rlast : out STD_LOGIC_VECTOR ( 0 to 0 );
    S01_AXI_rready : in STD_LOGIC_VECTOR ( 0 to 0 );
    S01_AXI_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S01_AXI_ruser : out STD_LOGIC_VECTOR ( 16 downto 0 );
    S01_AXI_rvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    S01_AXI_wdata : in STD_LOGIC_VECTOR ( 127 downto 0 );
    S01_AXI_wlast : in STD_LOGIC_VECTOR ( 0 to 0 );
    S01_AXI_wready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S01_AXI_wstrb : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S01_AXI_wuser : in STD_LOGIC_VECTOR ( 16 downto 0 );
    S01_AXI_wvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S02_AXI_araddr : in STD_LOGIC_VECTOR ( 63 downto 0 );
    S02_AXI_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S02_AXI_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S02_AXI_arid : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S02_AXI_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S02_AXI_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S02_AXI_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S02_AXI_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S02_AXI_arready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S02_AXI_arregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S02_AXI_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S02_AXI_aruser : in STD_LOGIC_VECTOR ( 17 downto 0 );
    S02_AXI_arvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S02_AXI_awaddr : in STD_LOGIC_VECTOR ( 63 downto 0 );
    S02_AXI_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S02_AXI_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S02_AXI_awid : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S02_AXI_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S02_AXI_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S02_AXI_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S02_AXI_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S02_AXI_awready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S02_AXI_awregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S02_AXI_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S02_AXI_awuser : in STD_LOGIC_VECTOR ( 17 downto 0 );
    S02_AXI_awvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S02_AXI_bid : out STD_LOGIC_VECTOR ( 15 downto 0 );
    S02_AXI_bready : in STD_LOGIC_VECTOR ( 0 to 0 );
    S02_AXI_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S02_AXI_bvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    S02_AXI_rdata : out STD_LOGIC_VECTOR ( 127 downto 0 );
    S02_AXI_rid : out STD_LOGIC_VECTOR ( 15 downto 0 );
    S02_AXI_rlast : out STD_LOGIC_VECTOR ( 0 to 0 );
    S02_AXI_rready : in STD_LOGIC_VECTOR ( 0 to 0 );
    S02_AXI_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S02_AXI_ruser : out STD_LOGIC_VECTOR ( 16 downto 0 );
    S02_AXI_rvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    S02_AXI_wdata : in STD_LOGIC_VECTOR ( 127 downto 0 );
    S02_AXI_wlast : in STD_LOGIC_VECTOR ( 0 to 0 );
    S02_AXI_wready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S02_AXI_wstrb : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S02_AXI_wuser : in STD_LOGIC_VECTOR ( 16 downto 0 );
    S02_AXI_wvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S03_AXI_araddr : in STD_LOGIC_VECTOR ( 63 downto 0 );
    S03_AXI_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S03_AXI_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S03_AXI_arid : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S03_AXI_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S03_AXI_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S03_AXI_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S03_AXI_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S03_AXI_arready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S03_AXI_arregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S03_AXI_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S03_AXI_aruser : in STD_LOGIC_VECTOR ( 17 downto 0 );
    S03_AXI_arvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S03_AXI_awaddr : in STD_LOGIC_VECTOR ( 63 downto 0 );
    S03_AXI_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S03_AXI_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S03_AXI_awid : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S03_AXI_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S03_AXI_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S03_AXI_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S03_AXI_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S03_AXI_awready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S03_AXI_awregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S03_AXI_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S03_AXI_awuser : in STD_LOGIC_VECTOR ( 17 downto 0 );
    S03_AXI_awvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S03_AXI_bid : out STD_LOGIC_VECTOR ( 15 downto 0 );
    S03_AXI_bready : in STD_LOGIC_VECTOR ( 0 to 0 );
    S03_AXI_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S03_AXI_bvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    S03_AXI_rdata : out STD_LOGIC_VECTOR ( 127 downto 0 );
    S03_AXI_rid : out STD_LOGIC_VECTOR ( 15 downto 0 );
    S03_AXI_rlast : out STD_LOGIC_VECTOR ( 0 to 0 );
    S03_AXI_rready : in STD_LOGIC_VECTOR ( 0 to 0 );
    S03_AXI_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S03_AXI_ruser : out STD_LOGIC_VECTOR ( 16 downto 0 );
    S03_AXI_rvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    S03_AXI_wdata : in STD_LOGIC_VECTOR ( 127 downto 0 );
    S03_AXI_wlast : in STD_LOGIC_VECTOR ( 0 to 0 );
    S03_AXI_wready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S03_AXI_wstrb : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S03_AXI_wuser : in STD_LOGIC_VECTOR ( 16 downto 0 );
    S03_AXI_wvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S04_AXI_araddr : in STD_LOGIC_VECTOR ( 63 downto 0 );
    S04_AXI_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S04_AXI_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S04_AXI_arid : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S04_AXI_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S04_AXI_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S04_AXI_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S04_AXI_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S04_AXI_arready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S04_AXI_arregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S04_AXI_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S04_AXI_aruser : in STD_LOGIC_VECTOR ( 17 downto 0 );
    S04_AXI_arvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S04_AXI_awaddr : in STD_LOGIC_VECTOR ( 63 downto 0 );
    S04_AXI_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S04_AXI_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S04_AXI_awid : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S04_AXI_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S04_AXI_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S04_AXI_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S04_AXI_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S04_AXI_awready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S04_AXI_awregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S04_AXI_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S04_AXI_awuser : in STD_LOGIC_VECTOR ( 17 downto 0 );
    S04_AXI_awvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S04_AXI_bid : out STD_LOGIC_VECTOR ( 15 downto 0 );
    S04_AXI_bready : in STD_LOGIC_VECTOR ( 0 to 0 );
    S04_AXI_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S04_AXI_bvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    S04_AXI_rdata : out STD_LOGIC_VECTOR ( 127 downto 0 );
    S04_AXI_rid : out STD_LOGIC_VECTOR ( 15 downto 0 );
    S04_AXI_rlast : out STD_LOGIC_VECTOR ( 0 to 0 );
    S04_AXI_rready : in STD_LOGIC_VECTOR ( 0 to 0 );
    S04_AXI_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S04_AXI_ruser : out STD_LOGIC_VECTOR ( 16 downto 0 );
    S04_AXI_rvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    S04_AXI_wdata : in STD_LOGIC_VECTOR ( 127 downto 0 );
    S04_AXI_wlast : in STD_LOGIC_VECTOR ( 0 to 0 );
    S04_AXI_wready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S04_AXI_wstrb : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S04_AXI_wuser : in STD_LOGIC_VECTOR ( 16 downto 0 );
    S04_AXI_wvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S05_AXI_araddr : in STD_LOGIC_VECTOR ( 63 downto 0 );
    S05_AXI_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S05_AXI_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S05_AXI_arid : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S05_AXI_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S05_AXI_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S05_AXI_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S05_AXI_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S05_AXI_arready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S05_AXI_arregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S05_AXI_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S05_AXI_aruser : in STD_LOGIC_VECTOR ( 17 downto 0 );
    S05_AXI_arvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S05_AXI_awaddr : in STD_LOGIC_VECTOR ( 63 downto 0 );
    S05_AXI_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S05_AXI_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S05_AXI_awid : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S05_AXI_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S05_AXI_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S05_AXI_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S05_AXI_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S05_AXI_awready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S05_AXI_awregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S05_AXI_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S05_AXI_awuser : in STD_LOGIC_VECTOR ( 17 downto 0 );
    S05_AXI_awvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S05_AXI_bid : out STD_LOGIC_VECTOR ( 15 downto 0 );
    S05_AXI_bready : in STD_LOGIC_VECTOR ( 0 to 0 );
    S05_AXI_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S05_AXI_bvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    S05_AXI_rdata : out STD_LOGIC_VECTOR ( 127 downto 0 );
    S05_AXI_rid : out STD_LOGIC_VECTOR ( 15 downto 0 );
    S05_AXI_rlast : out STD_LOGIC_VECTOR ( 0 to 0 );
    S05_AXI_rready : in STD_LOGIC_VECTOR ( 0 to 0 );
    S05_AXI_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S05_AXI_ruser : out STD_LOGIC_VECTOR ( 16 downto 0 );
    S05_AXI_rvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    S05_AXI_wdata : in STD_LOGIC_VECTOR ( 127 downto 0 );
    S05_AXI_wlast : in STD_LOGIC_VECTOR ( 0 to 0 );
    S05_AXI_wready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S05_AXI_wstrb : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S05_AXI_wuser : in STD_LOGIC_VECTOR ( 16 downto 0 );
    S05_AXI_wvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S06_AXI_araddr : in STD_LOGIC_VECTOR ( 63 downto 0 );
    S06_AXI_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S06_AXI_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S06_AXI_arid : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S06_AXI_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S06_AXI_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S06_AXI_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S06_AXI_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S06_AXI_arready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S06_AXI_arregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S06_AXI_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S06_AXI_aruser : in STD_LOGIC_VECTOR ( 17 downto 0 );
    S06_AXI_arvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S06_AXI_awaddr : in STD_LOGIC_VECTOR ( 63 downto 0 );
    S06_AXI_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S06_AXI_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S06_AXI_awid : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S06_AXI_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S06_AXI_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S06_AXI_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S06_AXI_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S06_AXI_awready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S06_AXI_awregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S06_AXI_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S06_AXI_awuser : in STD_LOGIC_VECTOR ( 17 downto 0 );
    S06_AXI_awvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S06_AXI_bid : out STD_LOGIC_VECTOR ( 15 downto 0 );
    S06_AXI_bready : in STD_LOGIC_VECTOR ( 0 to 0 );
    S06_AXI_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S06_AXI_bvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    S06_AXI_rdata : out STD_LOGIC_VECTOR ( 127 downto 0 );
    S06_AXI_rid : out STD_LOGIC_VECTOR ( 15 downto 0 );
    S06_AXI_rlast : out STD_LOGIC_VECTOR ( 0 to 0 );
    S06_AXI_rready : in STD_LOGIC_VECTOR ( 0 to 0 );
    S06_AXI_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S06_AXI_ruser : out STD_LOGIC_VECTOR ( 16 downto 0 );
    S06_AXI_rvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    S06_AXI_wdata : in STD_LOGIC_VECTOR ( 127 downto 0 );
    S06_AXI_wlast : in STD_LOGIC_VECTOR ( 0 to 0 );
    S06_AXI_wready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S06_AXI_wstrb : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S06_AXI_wuser : in STD_LOGIC_VECTOR ( 16 downto 0 );
    S06_AXI_wvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S07_AXI_araddr : in STD_LOGIC_VECTOR ( 63 downto 0 );
    S07_AXI_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S07_AXI_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S07_AXI_arid : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S07_AXI_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S07_AXI_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S07_AXI_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S07_AXI_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S07_AXI_arready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S07_AXI_arregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S07_AXI_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S07_AXI_aruser : in STD_LOGIC_VECTOR ( 17 downto 0 );
    S07_AXI_arvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S07_AXI_awaddr : in STD_LOGIC_VECTOR ( 63 downto 0 );
    S07_AXI_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S07_AXI_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S07_AXI_awid : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S07_AXI_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S07_AXI_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S07_AXI_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S07_AXI_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S07_AXI_awready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S07_AXI_awregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S07_AXI_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S07_AXI_awuser : in STD_LOGIC_VECTOR ( 17 downto 0 );
    S07_AXI_awvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S07_AXI_bid : out STD_LOGIC_VECTOR ( 15 downto 0 );
    S07_AXI_bready : in STD_LOGIC_VECTOR ( 0 to 0 );
    S07_AXI_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S07_AXI_buser : out STD_LOGIC_VECTOR ( 15 downto 0 );
    S07_AXI_bvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    S07_AXI_rdata : out STD_LOGIC_VECTOR ( 127 downto 0 );
    S07_AXI_rid : out STD_LOGIC_VECTOR ( 15 downto 0 );
    S07_AXI_rlast : out STD_LOGIC_VECTOR ( 0 to 0 );
    S07_AXI_rready : in STD_LOGIC_VECTOR ( 0 to 0 );
    S07_AXI_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S07_AXI_ruser : out STD_LOGIC_VECTOR ( 16 downto 0 );
    S07_AXI_rvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    S07_AXI_wdata : in STD_LOGIC_VECTOR ( 127 downto 0 );
    S07_AXI_wlast : in STD_LOGIC_VECTOR ( 0 to 0 );
    S07_AXI_wready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S07_AXI_wstrb : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S07_AXI_wuser : in STD_LOGIC_VECTOR ( 16 downto 0 );
    S07_AXI_wvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    aclk0 : in STD_LOGIC;
    aclk1 : in STD_LOGIC;
    aclk2 : in STD_LOGIC;
    aclk3 : in STD_LOGIC;
    aclk4 : in STD_LOGIC;
    aclk5 : in STD_LOGIC;
    aclk6 : in STD_LOGIC;
    aclk7 : in STD_LOGIC;
    aclk8 : in STD_LOGIC
  );
  attribute HW_HANDOFF : string;
  attribute HW_HANDOFF of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758 : entity is "bd_system_cips_noc_0.hwdef";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758 is
  signal \<const0>\ : STD_LOGIC;
  signal const_0_dout : STD_LOGIC_VECTOR ( 0 to 0 );
  signal NLW_S00_AXI_nmu_IF_NOC_NPP_OUT_NOC_CREDIT_RDY_UNCONNECTED : STD_LOGIC;
  signal NLW_S00_AXI_nmu_NMU_UNCONNECTED : STD_LOGIC;
  signal NLW_S00_AXI_nmu_IF_NOC_NPP_IN_NOC_CREDIT_RETURN_UNCONNECTED : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal NLW_S00_AXI_nmu_IF_NOC_NPP_OUT_NOC_FLIT_UNCONNECTED : STD_LOGIC_VECTOR ( 181 downto 0 );
  signal NLW_S00_AXI_nmu_IF_NOC_NPP_OUT_NOC_VALID_UNCONNECTED : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal NLW_S01_AXI_nmu_IF_NOC_NPP_OUT_NOC_CREDIT_RDY_UNCONNECTED : STD_LOGIC;
  signal NLW_S01_AXI_nmu_NMU_UNCONNECTED : STD_LOGIC;
  signal NLW_S01_AXI_nmu_IF_NOC_NPP_IN_NOC_CREDIT_RETURN_UNCONNECTED : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal NLW_S01_AXI_nmu_IF_NOC_NPP_OUT_NOC_FLIT_UNCONNECTED : STD_LOGIC_VECTOR ( 181 downto 0 );
  signal NLW_S01_AXI_nmu_IF_NOC_NPP_OUT_NOC_VALID_UNCONNECTED : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal NLW_S02_AXI_nmu_IF_NOC_NPP_OUT_NOC_CREDIT_RDY_UNCONNECTED : STD_LOGIC;
  signal NLW_S02_AXI_nmu_NMU_UNCONNECTED : STD_LOGIC;
  signal NLW_S02_AXI_nmu_IF_NOC_NPP_IN_NOC_CREDIT_RETURN_UNCONNECTED : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal NLW_S02_AXI_nmu_IF_NOC_NPP_OUT_NOC_FLIT_UNCONNECTED : STD_LOGIC_VECTOR ( 181 downto 0 );
  signal NLW_S02_AXI_nmu_IF_NOC_NPP_OUT_NOC_VALID_UNCONNECTED : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal NLW_S03_AXI_nmu_IF_NOC_NPP_OUT_NOC_CREDIT_RDY_UNCONNECTED : STD_LOGIC;
  signal NLW_S03_AXI_nmu_NMU_UNCONNECTED : STD_LOGIC;
  signal NLW_S03_AXI_nmu_IF_NOC_NPP_IN_NOC_CREDIT_RETURN_UNCONNECTED : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal NLW_S03_AXI_nmu_IF_NOC_NPP_OUT_NOC_FLIT_UNCONNECTED : STD_LOGIC_VECTOR ( 181 downto 0 );
  signal NLW_S03_AXI_nmu_IF_NOC_NPP_OUT_NOC_VALID_UNCONNECTED : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal NLW_S04_AXI_nmu_IF_NOC_NPP_OUT_NOC_CREDIT_RDY_UNCONNECTED : STD_LOGIC;
  signal NLW_S04_AXI_nmu_NMU_UNCONNECTED : STD_LOGIC;
  signal NLW_S04_AXI_nmu_IF_NOC_NPP_IN_NOC_CREDIT_RETURN_UNCONNECTED : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal NLW_S04_AXI_nmu_IF_NOC_NPP_OUT_NOC_FLIT_UNCONNECTED : STD_LOGIC_VECTOR ( 181 downto 0 );
  signal NLW_S04_AXI_nmu_IF_NOC_NPP_OUT_NOC_VALID_UNCONNECTED : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal NLW_S05_AXI_nmu_IF_NOC_NPP_OUT_NOC_CREDIT_RDY_UNCONNECTED : STD_LOGIC;
  signal NLW_S05_AXI_nmu_NMU_UNCONNECTED : STD_LOGIC;
  signal NLW_S05_AXI_nmu_IF_NOC_NPP_IN_NOC_CREDIT_RETURN_UNCONNECTED : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal NLW_S05_AXI_nmu_IF_NOC_NPP_OUT_NOC_FLIT_UNCONNECTED : STD_LOGIC_VECTOR ( 181 downto 0 );
  signal NLW_S05_AXI_nmu_IF_NOC_NPP_OUT_NOC_VALID_UNCONNECTED : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal NLW_S06_AXI_rpu_IF_NOC_NPP_OUT_NOC_CREDIT_RDY_UNCONNECTED : STD_LOGIC;
  signal NLW_S06_AXI_rpu_NMU_UNCONNECTED : STD_LOGIC;
  signal NLW_S06_AXI_rpu_IF_NOC_NPP_IN_NOC_CREDIT_RETURN_UNCONNECTED : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal NLW_S06_AXI_rpu_IF_NOC_NPP_OUT_NOC_FLIT_UNCONNECTED : STD_LOGIC_VECTOR ( 181 downto 0 );
  signal NLW_S06_AXI_rpu_IF_NOC_NPP_OUT_NOC_VALID_UNCONNECTED : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal NLW_S07_AXI_nmu_IF_NOC_NPP_OUT_NOC_CREDIT_RDY_UNCONNECTED : STD_LOGIC;
  signal NLW_S07_AXI_nmu_NMU_UNCONNECTED : STD_LOGIC;
  signal NLW_S07_AXI_nmu_IF_NOC_NPP_IN_NOC_CREDIT_RETURN_UNCONNECTED : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal NLW_S07_AXI_nmu_IF_NOC_NPP_OUT_NOC_FLIT_UNCONNECTED : STD_LOGIC_VECTOR ( 181 downto 0 );
  signal NLW_S07_AXI_nmu_IF_NOC_NPP_OUT_NOC_VALID_UNCONNECTED : STD_LOGIC_VECTOR ( 7 downto 0 );
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of S00_AXI_nmu : label is "noc_nmu_0,noc_nmu_v1_0_4_0,{}";
  attribute DONT_TOUCH : boolean;
  attribute DONT_TOUCH of S00_AXI_nmu : label is std.standard.true;
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of S00_AXI_nmu : label is "yes";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of S00_AXI_nmu : label is "noc_nmu_v1_0_4_0,Vivado 2018.1.0";
  attribute CHECK_LICENSE_TYPE of S01_AXI_nmu : label is "noc_nmu_0,noc_nmu_v1_0_4_0,{}";
  attribute DONT_TOUCH of S01_AXI_nmu : label is std.standard.true;
  attribute DowngradeIPIdentifiedWarnings of S01_AXI_nmu : label is "yes";
  attribute X_CORE_INFO of S01_AXI_nmu : label is "noc_nmu_v1_0_4_0,Vivado 2018.1.0";
  attribute CHECK_LICENSE_TYPE of S02_AXI_nmu : label is "noc_nmu_0,noc_nmu_v1_0_4_0,{}";
  attribute DONT_TOUCH of S02_AXI_nmu : label is std.standard.true;
  attribute DowngradeIPIdentifiedWarnings of S02_AXI_nmu : label is "yes";
  attribute X_CORE_INFO of S02_AXI_nmu : label is "noc_nmu_v1_0_4_0,Vivado 2018.1.0";
  attribute CHECK_LICENSE_TYPE of S03_AXI_nmu : label is "noc_nmu_0,noc_nmu_v1_0_4_0,{}";
  attribute DONT_TOUCH of S03_AXI_nmu : label is std.standard.true;
  attribute DowngradeIPIdentifiedWarnings of S03_AXI_nmu : label is "yes";
  attribute X_CORE_INFO of S03_AXI_nmu : label is "noc_nmu_v1_0_4_0,Vivado 2018.1.0";
  attribute CHECK_LICENSE_TYPE of S04_AXI_nmu : label is "noc_nmu_0,noc_nmu_v1_0_4_0,{}";
  attribute DONT_TOUCH of S04_AXI_nmu : label is std.standard.true;
  attribute DowngradeIPIdentifiedWarnings of S04_AXI_nmu : label is "yes";
  attribute X_CORE_INFO of S04_AXI_nmu : label is "noc_nmu_v1_0_4_0,Vivado 2018.1.0";
  attribute CHECK_LICENSE_TYPE of S05_AXI_nmu : label is "noc_nmu_0,noc_nmu_v1_0_4_0,{}";
  attribute DONT_TOUCH of S05_AXI_nmu : label is std.standard.true;
  attribute DowngradeIPIdentifiedWarnings of S05_AXI_nmu : label is "yes";
  attribute X_CORE_INFO of S05_AXI_nmu : label is "noc_nmu_v1_0_4_0,Vivado 2018.1.0";
  attribute CHECK_LICENSE_TYPE of S06_AXI_rpu : label is "noc_nmu_0,noc_nmu_v1_0_4_0,{}";
  attribute DONT_TOUCH of S06_AXI_rpu : label is std.standard.true;
  attribute DowngradeIPIdentifiedWarnings of S06_AXI_rpu : label is "yes";
  attribute X_CORE_INFO of S06_AXI_rpu : label is "noc_nmu_v1_0_4_0,Vivado 2018.1.0";
  attribute CHECK_LICENSE_TYPE of S07_AXI_nmu : label is "noc_nmu_0,noc_nmu_v1_0_4_0,{}";
  attribute DONT_TOUCH of S07_AXI_nmu : label is std.standard.true;
  attribute DowngradeIPIdentifiedWarnings of S07_AXI_nmu : label is "yes";
  attribute X_CORE_INFO of S07_AXI_nmu : label is "noc_nmu_v1_0_4_0,Vivado 2018.1.0";
  attribute CHECK_LICENSE_TYPE of const_0 : label is "bd_d758_const_0_0,noc_constant_v1_0_0,{}";
  attribute DONT_TOUCH of const_0 : label is std.standard.true;
  attribute DowngradeIPIdentifiedWarnings of const_0 : label is "yes";
  attribute X_CORE_INFO of const_0 : label is "noc_constant_v1_0_0,Vivado 2026.1";
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of aclk0 : signal is "xilinx.com:signal:clock:1.0 CLK.ACLK0 CLK";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of aclk0 : signal is "XIL_INTERFACENAME CLK.ACLK0, CLK_DOMAIN bd_5612_pspmc_0_0_pl0_ref_clk, FREQ_HZ 99999000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0";
  attribute X_INTERFACE_INFO of aclk1 : signal is "xilinx.com:signal:clock:1.0 CLK.ACLK1 CLK";
  attribute X_INTERFACE_PARAMETER of aclk1 : signal is "XIL_INTERFACENAME CLK.ACLK1, ASSOCIATED_BUSIF S00_AXI, CLK_DOMAIN bd_5612_pspmc_0_0_fpd_cci_noc_axi0_clk, FREQ_HZ 749992493, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0";
  attribute X_INTERFACE_INFO of aclk2 : signal is "xilinx.com:signal:clock:1.0 CLK.ACLK2 CLK";
  attribute X_INTERFACE_PARAMETER of aclk2 : signal is "XIL_INTERFACENAME CLK.ACLK2, ASSOCIATED_BUSIF S01_AXI, CLK_DOMAIN bd_5612_pspmc_0_0_fpd_cci_noc_axi1_clk, FREQ_HZ 749992493, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0";
  attribute X_INTERFACE_INFO of aclk3 : signal is "xilinx.com:signal:clock:1.0 CLK.ACLK3 CLK";
  attribute X_INTERFACE_PARAMETER of aclk3 : signal is "XIL_INTERFACENAME CLK.ACLK3, ASSOCIATED_BUSIF S02_AXI, CLK_DOMAIN bd_5612_pspmc_0_0_fpd_cci_noc_axi2_clk, FREQ_HZ 749992493, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0";
  attribute X_INTERFACE_INFO of aclk4 : signal is "xilinx.com:signal:clock:1.0 CLK.ACLK4 CLK";
  attribute X_INTERFACE_PARAMETER of aclk4 : signal is "XIL_INTERFACENAME CLK.ACLK4, ASSOCIATED_BUSIF S03_AXI, CLK_DOMAIN bd_5612_pspmc_0_0_fpd_cci_noc_axi3_clk, FREQ_HZ 749992493, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0";
  attribute X_INTERFACE_INFO of aclk5 : signal is "xilinx.com:signal:clock:1.0 CLK.ACLK5 CLK";
  attribute X_INTERFACE_PARAMETER of aclk5 : signal is "XIL_INTERFACENAME CLK.ACLK5, ASSOCIATED_BUSIF S04_AXI, CLK_DOMAIN bd_5612_pspmc_0_0_fpd_axi_noc_axi0_clk, FREQ_HZ 749992493, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0";
  attribute X_INTERFACE_INFO of aclk6 : signal is "xilinx.com:signal:clock:1.0 CLK.ACLK6 CLK";
  attribute X_INTERFACE_PARAMETER of aclk6 : signal is "XIL_INTERFACENAME CLK.ACLK6, ASSOCIATED_BUSIF S05_AXI, CLK_DOMAIN bd_5612_pspmc_0_0_fpd_axi_noc_axi1_clk, FREQ_HZ 749992493, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0";
  attribute X_INTERFACE_INFO of aclk7 : signal is "xilinx.com:signal:clock:1.0 CLK.ACLK7 CLK";
  attribute X_INTERFACE_PARAMETER of aclk7 : signal is "XIL_INTERFACENAME CLK.ACLK7, ASSOCIATED_BUSIF S06_AXI, CLK_DOMAIN bd_5612_pspmc_0_0_lpd_axi_noc_clk, FREQ_HZ 599994019, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0";
  attribute X_INTERFACE_INFO of aclk8 : signal is "xilinx.com:signal:clock:1.0 CLK.ACLK8 CLK";
  attribute X_INTERFACE_PARAMETER of aclk8 : signal is "XIL_INTERFACENAME CLK.ACLK8, ASSOCIATED_BUSIF S07_AXI, CLK_DOMAIN bd_5612_pspmc_0_0_pmc_axi_noc_axi0_clk, FREQ_HZ 400000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.0";
  attribute X_INTERFACE_INFO of M00_INI_internoc : signal is "xilinx.com:interface:inimm:1.0 M00_INI INTERNOC";
  attribute X_INTERFACE_MODE : string;
  attribute X_INTERFACE_MODE of M00_INI_internoc : signal is "Master";
  attribute X_INTERFACE_PARAMETER of M00_INI_internoc : signal is "XIL_INTERFACENAME M00_INI, ADDR_WIDTH 64, COMPUTED_STRATEGY load, INI_STRATEGY auto, MY_CATEGORY pl, NOC_ID -1, WRITE_BUFFER_SIZE 80";
  attribute X_INTERFACE_INFO of M01_INI_internoc : signal is "xilinx.com:interface:inimm:1.0 M01_INI INTERNOC";
  attribute X_INTERFACE_MODE of M01_INI_internoc : signal is "Master";
  attribute X_INTERFACE_PARAMETER of M01_INI_internoc : signal is "XIL_INTERFACENAME M01_INI, ADDR_WIDTH 64, COMPUTED_STRATEGY load, INI_STRATEGY auto, MY_CATEGORY pl, NOC_ID -1, WRITE_BUFFER_SIZE 80";
  attribute X_INTERFACE_INFO of S00_AXI_araddr : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARADDR";
  attribute X_INTERFACE_MODE of S00_AXI_araddr : signal is "Slave";
  attribute X_INTERFACE_PARAMETER of S00_AXI_araddr : signal is "XIL_INTERFACENAME S00_AXI, ADDR_WIDTH 64, ARUSER_WIDTH 18, AWUSER_WIDTH 18, BUSER_WIDTH 0, CATEGORY ps_cci, CLK_DOMAIN bd_5612_pspmc_0_0_fpd_cci_noc_axi0_clk, CONNECTIONS M01_INI {read_bw {128} write_bw {128}} M00_INI {read_bw {128} write_bw {128}}, DATA_WIDTH 128, FREQ_HZ 749992493, HAS_BRESP 1, HAS_BURST 1, HAS_CACHE 1, HAS_LOCK 1, HAS_PROT 1, HAS_QOS 1, HAS_REGION 0, HAS_RRESP 1, HAS_WSTRB 1, ID_WIDTH 16, INSERT_VIP 0, MAX_BURST_LENGTH 256, MY_CATEGORY noc, NUM_READ_OUTSTANDING 64, NUM_READ_THREADS 1, NUM_WRITE_OUTSTANDING 64, NUM_WRITE_THREADS 1, PHASE 0.0, PHYSICAL_LOC NOC_NMU128_X0Y6, PROTOCOL AXI4, READ_WRITE_MODE READ_WRITE, RUSER_BITS_PER_BYTE 0, RUSER_WIDTH 17, R_LATENCY 300, R_MAX_BURST_LENGTH 256, R_RATE_LIMITER 10, R_TRAFFIC_CLASS BEST_EFFORT, SUPPORTS_NARROW_BURST 1, WRITE_BUFFER_SIZE 80, WUSER_BITS_PER_BYTE 0, WUSER_WIDTH 17, W_MAX_BURST_LENGTH 256, W_RATE_LIMITER 10, W_TRAFFIC_CLASS BEST_EFFORT";
  attribute X_INTERFACE_INFO of S00_AXI_arburst : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARBURST";
  attribute X_INTERFACE_INFO of S00_AXI_arcache : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARCACHE";
  attribute X_INTERFACE_INFO of S00_AXI_arid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARID";
  attribute X_INTERFACE_INFO of S00_AXI_arlen : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARLEN";
  attribute X_INTERFACE_INFO of S00_AXI_arlock : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARLOCK";
  attribute X_INTERFACE_INFO of S00_AXI_arprot : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARPROT";
  attribute X_INTERFACE_INFO of S00_AXI_arqos : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARQOS";
  attribute X_INTERFACE_INFO of S00_AXI_arready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARREADY";
  attribute X_INTERFACE_INFO of S00_AXI_arregion : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARREGION";
  attribute X_INTERFACE_INFO of S00_AXI_arsize : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARSIZE";
  attribute X_INTERFACE_INFO of S00_AXI_aruser : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARUSER";
  attribute X_INTERFACE_INFO of S00_AXI_arvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARVALID";
  attribute X_INTERFACE_INFO of S00_AXI_awaddr : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWADDR";
  attribute X_INTERFACE_INFO of S00_AXI_awburst : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWBURST";
  attribute X_INTERFACE_INFO of S00_AXI_awcache : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWCACHE";
  attribute X_INTERFACE_INFO of S00_AXI_awid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWID";
  attribute X_INTERFACE_INFO of S00_AXI_awlen : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWLEN";
  attribute X_INTERFACE_INFO of S00_AXI_awlock : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWLOCK";
  attribute X_INTERFACE_INFO of S00_AXI_awprot : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWPROT";
  attribute X_INTERFACE_INFO of S00_AXI_awqos : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWQOS";
  attribute X_INTERFACE_INFO of S00_AXI_awready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWREADY";
  attribute X_INTERFACE_INFO of S00_AXI_awregion : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWREGION";
  attribute X_INTERFACE_INFO of S00_AXI_awsize : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWSIZE";
  attribute X_INTERFACE_INFO of S00_AXI_awuser : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWUSER";
  attribute X_INTERFACE_INFO of S00_AXI_awvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWVALID";
  attribute X_INTERFACE_INFO of S00_AXI_bid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI BID";
  attribute X_INTERFACE_INFO of S00_AXI_bready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI BREADY";
  attribute X_INTERFACE_INFO of S00_AXI_bresp : signal is "xilinx.com:interface:aximm:1.0 S00_AXI BRESP";
  attribute X_INTERFACE_INFO of S00_AXI_bvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI BVALID";
  attribute X_INTERFACE_INFO of S00_AXI_rdata : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RDATA";
  attribute X_INTERFACE_INFO of S00_AXI_rid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RID";
  attribute X_INTERFACE_INFO of S00_AXI_rlast : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RLAST";
  attribute X_INTERFACE_INFO of S00_AXI_rready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RREADY";
  attribute X_INTERFACE_INFO of S00_AXI_rresp : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RRESP";
  attribute X_INTERFACE_INFO of S00_AXI_ruser : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RUSER";
  attribute X_INTERFACE_INFO of S00_AXI_rvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RVALID";
  attribute X_INTERFACE_INFO of S00_AXI_wdata : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WDATA";
  attribute X_INTERFACE_INFO of S00_AXI_wlast : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WLAST";
  attribute X_INTERFACE_INFO of S00_AXI_wready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WREADY";
  attribute X_INTERFACE_INFO of S00_AXI_wstrb : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WSTRB";
  attribute X_INTERFACE_INFO of S00_AXI_wuser : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WUSER";
  attribute X_INTERFACE_INFO of S00_AXI_wvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WVALID";
  attribute X_INTERFACE_INFO of S01_AXI_araddr : signal is "xilinx.com:interface:aximm:1.0 S01_AXI ARADDR";
  attribute X_INTERFACE_MODE of S01_AXI_araddr : signal is "Slave";
  attribute X_INTERFACE_PARAMETER of S01_AXI_araddr : signal is "XIL_INTERFACENAME S01_AXI, ADDR_WIDTH 64, ARUSER_WIDTH 18, AWUSER_WIDTH 18, BUSER_WIDTH 0, CATEGORY ps_cci, CLK_DOMAIN bd_5612_pspmc_0_0_fpd_cci_noc_axi1_clk, CONNECTIONS M01_INI {read_bw {128} write_bw {128}} M00_INI {read_bw {128} write_bw {128}}, DATA_WIDTH 128, FREQ_HZ 749992493, HAS_BRESP 1, HAS_BURST 1, HAS_CACHE 1, HAS_LOCK 1, HAS_PROT 1, HAS_QOS 1, HAS_REGION 0, HAS_RRESP 1, HAS_WSTRB 1, ID_WIDTH 16, INSERT_VIP 0, MAX_BURST_LENGTH 256, MY_CATEGORY noc, NUM_READ_OUTSTANDING 64, NUM_READ_THREADS 1, NUM_WRITE_OUTSTANDING 64, NUM_WRITE_THREADS 1, PHASE 0.0, PHYSICAL_LOC NOC_NMU128_X0Y7, PROTOCOL AXI4, READ_WRITE_MODE READ_WRITE, RUSER_BITS_PER_BYTE 0, RUSER_WIDTH 17, R_LATENCY 300, R_MAX_BURST_LENGTH 256, R_RATE_LIMITER 10, R_TRAFFIC_CLASS BEST_EFFORT, SUPPORTS_NARROW_BURST 1, WRITE_BUFFER_SIZE 80, WUSER_BITS_PER_BYTE 0, WUSER_WIDTH 17, W_MAX_BURST_LENGTH 256, W_RATE_LIMITER 10, W_TRAFFIC_CLASS BEST_EFFORT";
  attribute X_INTERFACE_INFO of S01_AXI_arburst : signal is "xilinx.com:interface:aximm:1.0 S01_AXI ARBURST";
  attribute X_INTERFACE_INFO of S01_AXI_arcache : signal is "xilinx.com:interface:aximm:1.0 S01_AXI ARCACHE";
  attribute X_INTERFACE_INFO of S01_AXI_arid : signal is "xilinx.com:interface:aximm:1.0 S01_AXI ARID";
  attribute X_INTERFACE_INFO of S01_AXI_arlen : signal is "xilinx.com:interface:aximm:1.0 S01_AXI ARLEN";
  attribute X_INTERFACE_INFO of S01_AXI_arlock : signal is "xilinx.com:interface:aximm:1.0 S01_AXI ARLOCK";
  attribute X_INTERFACE_INFO of S01_AXI_arprot : signal is "xilinx.com:interface:aximm:1.0 S01_AXI ARPROT";
  attribute X_INTERFACE_INFO of S01_AXI_arqos : signal is "xilinx.com:interface:aximm:1.0 S01_AXI ARQOS";
  attribute X_INTERFACE_INFO of S01_AXI_arready : signal is "xilinx.com:interface:aximm:1.0 S01_AXI ARREADY";
  attribute X_INTERFACE_INFO of S01_AXI_arregion : signal is "xilinx.com:interface:aximm:1.0 S01_AXI ARREGION";
  attribute X_INTERFACE_INFO of S01_AXI_arsize : signal is "xilinx.com:interface:aximm:1.0 S01_AXI ARSIZE";
  attribute X_INTERFACE_INFO of S01_AXI_aruser : signal is "xilinx.com:interface:aximm:1.0 S01_AXI ARUSER";
  attribute X_INTERFACE_INFO of S01_AXI_arvalid : signal is "xilinx.com:interface:aximm:1.0 S01_AXI ARVALID";
  attribute X_INTERFACE_INFO of S01_AXI_awaddr : signal is "xilinx.com:interface:aximm:1.0 S01_AXI AWADDR";
  attribute X_INTERFACE_INFO of S01_AXI_awburst : signal is "xilinx.com:interface:aximm:1.0 S01_AXI AWBURST";
  attribute X_INTERFACE_INFO of S01_AXI_awcache : signal is "xilinx.com:interface:aximm:1.0 S01_AXI AWCACHE";
  attribute X_INTERFACE_INFO of S01_AXI_awid : signal is "xilinx.com:interface:aximm:1.0 S01_AXI AWID";
  attribute X_INTERFACE_INFO of S01_AXI_awlen : signal is "xilinx.com:interface:aximm:1.0 S01_AXI AWLEN";
  attribute X_INTERFACE_INFO of S01_AXI_awlock : signal is "xilinx.com:interface:aximm:1.0 S01_AXI AWLOCK";
  attribute X_INTERFACE_INFO of S01_AXI_awprot : signal is "xilinx.com:interface:aximm:1.0 S01_AXI AWPROT";
  attribute X_INTERFACE_INFO of S01_AXI_awqos : signal is "xilinx.com:interface:aximm:1.0 S01_AXI AWQOS";
  attribute X_INTERFACE_INFO of S01_AXI_awready : signal is "xilinx.com:interface:aximm:1.0 S01_AXI AWREADY";
  attribute X_INTERFACE_INFO of S01_AXI_awregion : signal is "xilinx.com:interface:aximm:1.0 S01_AXI AWREGION";
  attribute X_INTERFACE_INFO of S01_AXI_awsize : signal is "xilinx.com:interface:aximm:1.0 S01_AXI AWSIZE";
  attribute X_INTERFACE_INFO of S01_AXI_awuser : signal is "xilinx.com:interface:aximm:1.0 S01_AXI AWUSER";
  attribute X_INTERFACE_INFO of S01_AXI_awvalid : signal is "xilinx.com:interface:aximm:1.0 S01_AXI AWVALID";
  attribute X_INTERFACE_INFO of S01_AXI_bid : signal is "xilinx.com:interface:aximm:1.0 S01_AXI BID";
  attribute X_INTERFACE_INFO of S01_AXI_bready : signal is "xilinx.com:interface:aximm:1.0 S01_AXI BREADY";
  attribute X_INTERFACE_INFO of S01_AXI_bresp : signal is "xilinx.com:interface:aximm:1.0 S01_AXI BRESP";
  attribute X_INTERFACE_INFO of S01_AXI_bvalid : signal is "xilinx.com:interface:aximm:1.0 S01_AXI BVALID";
  attribute X_INTERFACE_INFO of S01_AXI_rdata : signal is "xilinx.com:interface:aximm:1.0 S01_AXI RDATA";
  attribute X_INTERFACE_INFO of S01_AXI_rid : signal is "xilinx.com:interface:aximm:1.0 S01_AXI RID";
  attribute X_INTERFACE_INFO of S01_AXI_rlast : signal is "xilinx.com:interface:aximm:1.0 S01_AXI RLAST";
  attribute X_INTERFACE_INFO of S01_AXI_rready : signal is "xilinx.com:interface:aximm:1.0 S01_AXI RREADY";
  attribute X_INTERFACE_INFO of S01_AXI_rresp : signal is "xilinx.com:interface:aximm:1.0 S01_AXI RRESP";
  attribute X_INTERFACE_INFO of S01_AXI_ruser : signal is "xilinx.com:interface:aximm:1.0 S01_AXI RUSER";
  attribute X_INTERFACE_INFO of S01_AXI_rvalid : signal is "xilinx.com:interface:aximm:1.0 S01_AXI RVALID";
  attribute X_INTERFACE_INFO of S01_AXI_wdata : signal is "xilinx.com:interface:aximm:1.0 S01_AXI WDATA";
  attribute X_INTERFACE_INFO of S01_AXI_wlast : signal is "xilinx.com:interface:aximm:1.0 S01_AXI WLAST";
  attribute X_INTERFACE_INFO of S01_AXI_wready : signal is "xilinx.com:interface:aximm:1.0 S01_AXI WREADY";
  attribute X_INTERFACE_INFO of S01_AXI_wstrb : signal is "xilinx.com:interface:aximm:1.0 S01_AXI WSTRB";
  attribute X_INTERFACE_INFO of S01_AXI_wuser : signal is "xilinx.com:interface:aximm:1.0 S01_AXI WUSER";
  attribute X_INTERFACE_INFO of S01_AXI_wvalid : signal is "xilinx.com:interface:aximm:1.0 S01_AXI WVALID";
  attribute X_INTERFACE_INFO of S02_AXI_araddr : signal is "xilinx.com:interface:aximm:1.0 S02_AXI ARADDR";
  attribute X_INTERFACE_MODE of S02_AXI_araddr : signal is "Slave";
  attribute X_INTERFACE_PARAMETER of S02_AXI_araddr : signal is "XIL_INTERFACENAME S02_AXI, ADDR_WIDTH 64, ARUSER_WIDTH 18, AWUSER_WIDTH 18, BUSER_WIDTH 0, CATEGORY ps_cci, CLK_DOMAIN bd_5612_pspmc_0_0_fpd_cci_noc_axi2_clk, CONNECTIONS M01_INI {read_bw {128} write_bw {128}} M00_INI {read_bw {128} write_bw {128}}, DATA_WIDTH 128, FREQ_HZ 749992493, HAS_BRESP 1, HAS_BURST 1, HAS_CACHE 1, HAS_LOCK 1, HAS_PROT 1, HAS_QOS 1, HAS_REGION 0, HAS_RRESP 1, HAS_WSTRB 1, ID_WIDTH 16, INSERT_VIP 0, MAX_BURST_LENGTH 256, MY_CATEGORY noc, NUM_READ_OUTSTANDING 64, NUM_READ_THREADS 1, NUM_WRITE_OUTSTANDING 64, NUM_WRITE_THREADS 1, PHASE 0.0, PHYSICAL_LOC NOC_NMU128_X0Y8, PROTOCOL AXI4, READ_WRITE_MODE READ_WRITE, RUSER_BITS_PER_BYTE 0, RUSER_WIDTH 17, R_LATENCY 300, R_MAX_BURST_LENGTH 256, R_RATE_LIMITER 10, R_TRAFFIC_CLASS BEST_EFFORT, SUPPORTS_NARROW_BURST 1, WRITE_BUFFER_SIZE 80, WUSER_BITS_PER_BYTE 0, WUSER_WIDTH 17, W_MAX_BURST_LENGTH 256, W_RATE_LIMITER 10, W_TRAFFIC_CLASS BEST_EFFORT";
  attribute X_INTERFACE_INFO of S02_AXI_arburst : signal is "xilinx.com:interface:aximm:1.0 S02_AXI ARBURST";
  attribute X_INTERFACE_INFO of S02_AXI_arcache : signal is "xilinx.com:interface:aximm:1.0 S02_AXI ARCACHE";
  attribute X_INTERFACE_INFO of S02_AXI_arid : signal is "xilinx.com:interface:aximm:1.0 S02_AXI ARID";
  attribute X_INTERFACE_INFO of S02_AXI_arlen : signal is "xilinx.com:interface:aximm:1.0 S02_AXI ARLEN";
  attribute X_INTERFACE_INFO of S02_AXI_arlock : signal is "xilinx.com:interface:aximm:1.0 S02_AXI ARLOCK";
  attribute X_INTERFACE_INFO of S02_AXI_arprot : signal is "xilinx.com:interface:aximm:1.0 S02_AXI ARPROT";
  attribute X_INTERFACE_INFO of S02_AXI_arqos : signal is "xilinx.com:interface:aximm:1.0 S02_AXI ARQOS";
  attribute X_INTERFACE_INFO of S02_AXI_arready : signal is "xilinx.com:interface:aximm:1.0 S02_AXI ARREADY";
  attribute X_INTERFACE_INFO of S02_AXI_arregion : signal is "xilinx.com:interface:aximm:1.0 S02_AXI ARREGION";
  attribute X_INTERFACE_INFO of S02_AXI_arsize : signal is "xilinx.com:interface:aximm:1.0 S02_AXI ARSIZE";
  attribute X_INTERFACE_INFO of S02_AXI_aruser : signal is "xilinx.com:interface:aximm:1.0 S02_AXI ARUSER";
  attribute X_INTERFACE_INFO of S02_AXI_arvalid : signal is "xilinx.com:interface:aximm:1.0 S02_AXI ARVALID";
  attribute X_INTERFACE_INFO of S02_AXI_awaddr : signal is "xilinx.com:interface:aximm:1.0 S02_AXI AWADDR";
  attribute X_INTERFACE_INFO of S02_AXI_awburst : signal is "xilinx.com:interface:aximm:1.0 S02_AXI AWBURST";
  attribute X_INTERFACE_INFO of S02_AXI_awcache : signal is "xilinx.com:interface:aximm:1.0 S02_AXI AWCACHE";
  attribute X_INTERFACE_INFO of S02_AXI_awid : signal is "xilinx.com:interface:aximm:1.0 S02_AXI AWID";
  attribute X_INTERFACE_INFO of S02_AXI_awlen : signal is "xilinx.com:interface:aximm:1.0 S02_AXI AWLEN";
  attribute X_INTERFACE_INFO of S02_AXI_awlock : signal is "xilinx.com:interface:aximm:1.0 S02_AXI AWLOCK";
  attribute X_INTERFACE_INFO of S02_AXI_awprot : signal is "xilinx.com:interface:aximm:1.0 S02_AXI AWPROT";
  attribute X_INTERFACE_INFO of S02_AXI_awqos : signal is "xilinx.com:interface:aximm:1.0 S02_AXI AWQOS";
  attribute X_INTERFACE_INFO of S02_AXI_awready : signal is "xilinx.com:interface:aximm:1.0 S02_AXI AWREADY";
  attribute X_INTERFACE_INFO of S02_AXI_awregion : signal is "xilinx.com:interface:aximm:1.0 S02_AXI AWREGION";
  attribute X_INTERFACE_INFO of S02_AXI_awsize : signal is "xilinx.com:interface:aximm:1.0 S02_AXI AWSIZE";
  attribute X_INTERFACE_INFO of S02_AXI_awuser : signal is "xilinx.com:interface:aximm:1.0 S02_AXI AWUSER";
  attribute X_INTERFACE_INFO of S02_AXI_awvalid : signal is "xilinx.com:interface:aximm:1.0 S02_AXI AWVALID";
  attribute X_INTERFACE_INFO of S02_AXI_bid : signal is "xilinx.com:interface:aximm:1.0 S02_AXI BID";
  attribute X_INTERFACE_INFO of S02_AXI_bready : signal is "xilinx.com:interface:aximm:1.0 S02_AXI BREADY";
  attribute X_INTERFACE_INFO of S02_AXI_bresp : signal is "xilinx.com:interface:aximm:1.0 S02_AXI BRESP";
  attribute X_INTERFACE_INFO of S02_AXI_bvalid : signal is "xilinx.com:interface:aximm:1.0 S02_AXI BVALID";
  attribute X_INTERFACE_INFO of S02_AXI_rdata : signal is "xilinx.com:interface:aximm:1.0 S02_AXI RDATA";
  attribute X_INTERFACE_INFO of S02_AXI_rid : signal is "xilinx.com:interface:aximm:1.0 S02_AXI RID";
  attribute X_INTERFACE_INFO of S02_AXI_rlast : signal is "xilinx.com:interface:aximm:1.0 S02_AXI RLAST";
  attribute X_INTERFACE_INFO of S02_AXI_rready : signal is "xilinx.com:interface:aximm:1.0 S02_AXI RREADY";
  attribute X_INTERFACE_INFO of S02_AXI_rresp : signal is "xilinx.com:interface:aximm:1.0 S02_AXI RRESP";
  attribute X_INTERFACE_INFO of S02_AXI_ruser : signal is "xilinx.com:interface:aximm:1.0 S02_AXI RUSER";
  attribute X_INTERFACE_INFO of S02_AXI_rvalid : signal is "xilinx.com:interface:aximm:1.0 S02_AXI RVALID";
  attribute X_INTERFACE_INFO of S02_AXI_wdata : signal is "xilinx.com:interface:aximm:1.0 S02_AXI WDATA";
  attribute X_INTERFACE_INFO of S02_AXI_wlast : signal is "xilinx.com:interface:aximm:1.0 S02_AXI WLAST";
  attribute X_INTERFACE_INFO of S02_AXI_wready : signal is "xilinx.com:interface:aximm:1.0 S02_AXI WREADY";
  attribute X_INTERFACE_INFO of S02_AXI_wstrb : signal is "xilinx.com:interface:aximm:1.0 S02_AXI WSTRB";
  attribute X_INTERFACE_INFO of S02_AXI_wuser : signal is "xilinx.com:interface:aximm:1.0 S02_AXI WUSER";
  attribute X_INTERFACE_INFO of S02_AXI_wvalid : signal is "xilinx.com:interface:aximm:1.0 S02_AXI WVALID";
  attribute X_INTERFACE_INFO of S03_AXI_araddr : signal is "xilinx.com:interface:aximm:1.0 S03_AXI ARADDR";
  attribute X_INTERFACE_MODE of S03_AXI_araddr : signal is "Slave";
  attribute X_INTERFACE_PARAMETER of S03_AXI_araddr : signal is "XIL_INTERFACENAME S03_AXI, ADDR_WIDTH 64, ARUSER_WIDTH 18, AWUSER_WIDTH 18, BUSER_WIDTH 0, CATEGORY ps_cci, CLK_DOMAIN bd_5612_pspmc_0_0_fpd_cci_noc_axi3_clk, CONNECTIONS M01_INI {read_bw {128} write_bw {128}} M00_INI {read_bw {128} write_bw {128}}, DATA_WIDTH 128, FREQ_HZ 749992493, HAS_BRESP 1, HAS_BURST 1, HAS_CACHE 1, HAS_LOCK 1, HAS_PROT 1, HAS_QOS 1, HAS_REGION 0, HAS_RRESP 1, HAS_WSTRB 1, ID_WIDTH 16, INSERT_VIP 0, MAX_BURST_LENGTH 256, MY_CATEGORY noc, NUM_READ_OUTSTANDING 64, NUM_READ_THREADS 1, NUM_WRITE_OUTSTANDING 64, NUM_WRITE_THREADS 1, PHASE 0.0, PHYSICAL_LOC NOC_NMU128_X0Y9, PROTOCOL AXI4, READ_WRITE_MODE READ_WRITE, RUSER_BITS_PER_BYTE 0, RUSER_WIDTH 17, R_LATENCY 300, R_MAX_BURST_LENGTH 256, R_RATE_LIMITER 10, R_TRAFFIC_CLASS BEST_EFFORT, SUPPORTS_NARROW_BURST 1, WRITE_BUFFER_SIZE 80, WUSER_BITS_PER_BYTE 0, WUSER_WIDTH 17, W_MAX_BURST_LENGTH 256, W_RATE_LIMITER 10, W_TRAFFIC_CLASS BEST_EFFORT";
  attribute X_INTERFACE_INFO of S03_AXI_arburst : signal is "xilinx.com:interface:aximm:1.0 S03_AXI ARBURST";
  attribute X_INTERFACE_INFO of S03_AXI_arcache : signal is "xilinx.com:interface:aximm:1.0 S03_AXI ARCACHE";
  attribute X_INTERFACE_INFO of S03_AXI_arid : signal is "xilinx.com:interface:aximm:1.0 S03_AXI ARID";
  attribute X_INTERFACE_INFO of S03_AXI_arlen : signal is "xilinx.com:interface:aximm:1.0 S03_AXI ARLEN";
  attribute X_INTERFACE_INFO of S03_AXI_arlock : signal is "xilinx.com:interface:aximm:1.0 S03_AXI ARLOCK";
  attribute X_INTERFACE_INFO of S03_AXI_arprot : signal is "xilinx.com:interface:aximm:1.0 S03_AXI ARPROT";
  attribute X_INTERFACE_INFO of S03_AXI_arqos : signal is "xilinx.com:interface:aximm:1.0 S03_AXI ARQOS";
  attribute X_INTERFACE_INFO of S03_AXI_arready : signal is "xilinx.com:interface:aximm:1.0 S03_AXI ARREADY";
  attribute X_INTERFACE_INFO of S03_AXI_arregion : signal is "xilinx.com:interface:aximm:1.0 S03_AXI ARREGION";
  attribute X_INTERFACE_INFO of S03_AXI_arsize : signal is "xilinx.com:interface:aximm:1.0 S03_AXI ARSIZE";
  attribute X_INTERFACE_INFO of S03_AXI_aruser : signal is "xilinx.com:interface:aximm:1.0 S03_AXI ARUSER";
  attribute X_INTERFACE_INFO of S03_AXI_arvalid : signal is "xilinx.com:interface:aximm:1.0 S03_AXI ARVALID";
  attribute X_INTERFACE_INFO of S03_AXI_awaddr : signal is "xilinx.com:interface:aximm:1.0 S03_AXI AWADDR";
  attribute X_INTERFACE_INFO of S03_AXI_awburst : signal is "xilinx.com:interface:aximm:1.0 S03_AXI AWBURST";
  attribute X_INTERFACE_INFO of S03_AXI_awcache : signal is "xilinx.com:interface:aximm:1.0 S03_AXI AWCACHE";
  attribute X_INTERFACE_INFO of S03_AXI_awid : signal is "xilinx.com:interface:aximm:1.0 S03_AXI AWID";
  attribute X_INTERFACE_INFO of S03_AXI_awlen : signal is "xilinx.com:interface:aximm:1.0 S03_AXI AWLEN";
  attribute X_INTERFACE_INFO of S03_AXI_awlock : signal is "xilinx.com:interface:aximm:1.0 S03_AXI AWLOCK";
  attribute X_INTERFACE_INFO of S03_AXI_awprot : signal is "xilinx.com:interface:aximm:1.0 S03_AXI AWPROT";
  attribute X_INTERFACE_INFO of S03_AXI_awqos : signal is "xilinx.com:interface:aximm:1.0 S03_AXI AWQOS";
  attribute X_INTERFACE_INFO of S03_AXI_awready : signal is "xilinx.com:interface:aximm:1.0 S03_AXI AWREADY";
  attribute X_INTERFACE_INFO of S03_AXI_awregion : signal is "xilinx.com:interface:aximm:1.0 S03_AXI AWREGION";
  attribute X_INTERFACE_INFO of S03_AXI_awsize : signal is "xilinx.com:interface:aximm:1.0 S03_AXI AWSIZE";
  attribute X_INTERFACE_INFO of S03_AXI_awuser : signal is "xilinx.com:interface:aximm:1.0 S03_AXI AWUSER";
  attribute X_INTERFACE_INFO of S03_AXI_awvalid : signal is "xilinx.com:interface:aximm:1.0 S03_AXI AWVALID";
  attribute X_INTERFACE_INFO of S03_AXI_bid : signal is "xilinx.com:interface:aximm:1.0 S03_AXI BID";
  attribute X_INTERFACE_INFO of S03_AXI_bready : signal is "xilinx.com:interface:aximm:1.0 S03_AXI BREADY";
  attribute X_INTERFACE_INFO of S03_AXI_bresp : signal is "xilinx.com:interface:aximm:1.0 S03_AXI BRESP";
  attribute X_INTERFACE_INFO of S03_AXI_bvalid : signal is "xilinx.com:interface:aximm:1.0 S03_AXI BVALID";
  attribute X_INTERFACE_INFO of S03_AXI_rdata : signal is "xilinx.com:interface:aximm:1.0 S03_AXI RDATA";
  attribute X_INTERFACE_INFO of S03_AXI_rid : signal is "xilinx.com:interface:aximm:1.0 S03_AXI RID";
  attribute X_INTERFACE_INFO of S03_AXI_rlast : signal is "xilinx.com:interface:aximm:1.0 S03_AXI RLAST";
  attribute X_INTERFACE_INFO of S03_AXI_rready : signal is "xilinx.com:interface:aximm:1.0 S03_AXI RREADY";
  attribute X_INTERFACE_INFO of S03_AXI_rresp : signal is "xilinx.com:interface:aximm:1.0 S03_AXI RRESP";
  attribute X_INTERFACE_INFO of S03_AXI_ruser : signal is "xilinx.com:interface:aximm:1.0 S03_AXI RUSER";
  attribute X_INTERFACE_INFO of S03_AXI_rvalid : signal is "xilinx.com:interface:aximm:1.0 S03_AXI RVALID";
  attribute X_INTERFACE_INFO of S03_AXI_wdata : signal is "xilinx.com:interface:aximm:1.0 S03_AXI WDATA";
  attribute X_INTERFACE_INFO of S03_AXI_wlast : signal is "xilinx.com:interface:aximm:1.0 S03_AXI WLAST";
  attribute X_INTERFACE_INFO of S03_AXI_wready : signal is "xilinx.com:interface:aximm:1.0 S03_AXI WREADY";
  attribute X_INTERFACE_INFO of S03_AXI_wstrb : signal is "xilinx.com:interface:aximm:1.0 S03_AXI WSTRB";
  attribute X_INTERFACE_INFO of S03_AXI_wuser : signal is "xilinx.com:interface:aximm:1.0 S03_AXI WUSER";
  attribute X_INTERFACE_INFO of S03_AXI_wvalid : signal is "xilinx.com:interface:aximm:1.0 S03_AXI WVALID";
  attribute X_INTERFACE_INFO of S04_AXI_araddr : signal is "xilinx.com:interface:aximm:1.0 S04_AXI ARADDR";
  attribute X_INTERFACE_MODE of S04_AXI_araddr : signal is "Slave";
  attribute X_INTERFACE_PARAMETER of S04_AXI_araddr : signal is "XIL_INTERFACENAME S04_AXI, ADDR_WIDTH 64, ARUSER_WIDTH 18, AWUSER_WIDTH 18, BUSER_WIDTH 0, CATEGORY ps_nci, CLK_DOMAIN bd_5612_pspmc_0_0_fpd_axi_noc_axi0_clk, CONNECTIONS M01_INI {read_bw {128} write_bw {128}} M00_INI {read_bw {128} write_bw {128}}, DATA_WIDTH 128, FREQ_HZ 749992493, HAS_BRESP 1, HAS_BURST 1, HAS_CACHE 1, HAS_LOCK 1, HAS_PROT 1, HAS_QOS 1, HAS_REGION 0, HAS_RRESP 1, HAS_WSTRB 1, ID_WIDTH 16, INSERT_VIP 0, MAX_BURST_LENGTH 256, MY_CATEGORY noc, NUM_READ_OUTSTANDING 64, NUM_READ_THREADS 1, NUM_WRITE_OUTSTANDING 64, NUM_WRITE_THREADS 1, PHASE 0.0, PHYSICAL_LOC NOC_NMU128_X0Y4, PROTOCOL AXI4, READ_WRITE_MODE READ_WRITE, RUSER_BITS_PER_BYTE 0, RUSER_WIDTH 17, R_LATENCY 300, R_MAX_BURST_LENGTH 256, R_RATE_LIMITER 10, R_TRAFFIC_CLASS BEST_EFFORT, SUPPORTS_NARROW_BURST 1, WRITE_BUFFER_SIZE 80, WUSER_BITS_PER_BYTE 0, WUSER_WIDTH 17, W_MAX_BURST_LENGTH 256, W_RATE_LIMITER 10, W_TRAFFIC_CLASS BEST_EFFORT";
  attribute X_INTERFACE_INFO of S04_AXI_arburst : signal is "xilinx.com:interface:aximm:1.0 S04_AXI ARBURST";
  attribute X_INTERFACE_INFO of S04_AXI_arcache : signal is "xilinx.com:interface:aximm:1.0 S04_AXI ARCACHE";
  attribute X_INTERFACE_INFO of S04_AXI_arid : signal is "xilinx.com:interface:aximm:1.0 S04_AXI ARID";
  attribute X_INTERFACE_INFO of S04_AXI_arlen : signal is "xilinx.com:interface:aximm:1.0 S04_AXI ARLEN";
  attribute X_INTERFACE_INFO of S04_AXI_arlock : signal is "xilinx.com:interface:aximm:1.0 S04_AXI ARLOCK";
  attribute X_INTERFACE_INFO of S04_AXI_arprot : signal is "xilinx.com:interface:aximm:1.0 S04_AXI ARPROT";
  attribute X_INTERFACE_INFO of S04_AXI_arqos : signal is "xilinx.com:interface:aximm:1.0 S04_AXI ARQOS";
  attribute X_INTERFACE_INFO of S04_AXI_arready : signal is "xilinx.com:interface:aximm:1.0 S04_AXI ARREADY";
  attribute X_INTERFACE_INFO of S04_AXI_arregion : signal is "xilinx.com:interface:aximm:1.0 S04_AXI ARREGION";
  attribute X_INTERFACE_INFO of S04_AXI_arsize : signal is "xilinx.com:interface:aximm:1.0 S04_AXI ARSIZE";
  attribute X_INTERFACE_INFO of S04_AXI_aruser : signal is "xilinx.com:interface:aximm:1.0 S04_AXI ARUSER";
  attribute X_INTERFACE_INFO of S04_AXI_arvalid : signal is "xilinx.com:interface:aximm:1.0 S04_AXI ARVALID";
  attribute X_INTERFACE_INFO of S04_AXI_awaddr : signal is "xilinx.com:interface:aximm:1.0 S04_AXI AWADDR";
  attribute X_INTERFACE_INFO of S04_AXI_awburst : signal is "xilinx.com:interface:aximm:1.0 S04_AXI AWBURST";
  attribute X_INTERFACE_INFO of S04_AXI_awcache : signal is "xilinx.com:interface:aximm:1.0 S04_AXI AWCACHE";
  attribute X_INTERFACE_INFO of S04_AXI_awid : signal is "xilinx.com:interface:aximm:1.0 S04_AXI AWID";
  attribute X_INTERFACE_INFO of S04_AXI_awlen : signal is "xilinx.com:interface:aximm:1.0 S04_AXI AWLEN";
  attribute X_INTERFACE_INFO of S04_AXI_awlock : signal is "xilinx.com:interface:aximm:1.0 S04_AXI AWLOCK";
  attribute X_INTERFACE_INFO of S04_AXI_awprot : signal is "xilinx.com:interface:aximm:1.0 S04_AXI AWPROT";
  attribute X_INTERFACE_INFO of S04_AXI_awqos : signal is "xilinx.com:interface:aximm:1.0 S04_AXI AWQOS";
  attribute X_INTERFACE_INFO of S04_AXI_awready : signal is "xilinx.com:interface:aximm:1.0 S04_AXI AWREADY";
  attribute X_INTERFACE_INFO of S04_AXI_awregion : signal is "xilinx.com:interface:aximm:1.0 S04_AXI AWREGION";
  attribute X_INTERFACE_INFO of S04_AXI_awsize : signal is "xilinx.com:interface:aximm:1.0 S04_AXI AWSIZE";
  attribute X_INTERFACE_INFO of S04_AXI_awuser : signal is "xilinx.com:interface:aximm:1.0 S04_AXI AWUSER";
  attribute X_INTERFACE_INFO of S04_AXI_awvalid : signal is "xilinx.com:interface:aximm:1.0 S04_AXI AWVALID";
  attribute X_INTERFACE_INFO of S04_AXI_bid : signal is "xilinx.com:interface:aximm:1.0 S04_AXI BID";
  attribute X_INTERFACE_INFO of S04_AXI_bready : signal is "xilinx.com:interface:aximm:1.0 S04_AXI BREADY";
  attribute X_INTERFACE_INFO of S04_AXI_bresp : signal is "xilinx.com:interface:aximm:1.0 S04_AXI BRESP";
  attribute X_INTERFACE_INFO of S04_AXI_bvalid : signal is "xilinx.com:interface:aximm:1.0 S04_AXI BVALID";
  attribute X_INTERFACE_INFO of S04_AXI_rdata : signal is "xilinx.com:interface:aximm:1.0 S04_AXI RDATA";
  attribute X_INTERFACE_INFO of S04_AXI_rid : signal is "xilinx.com:interface:aximm:1.0 S04_AXI RID";
  attribute X_INTERFACE_INFO of S04_AXI_rlast : signal is "xilinx.com:interface:aximm:1.0 S04_AXI RLAST";
  attribute X_INTERFACE_INFO of S04_AXI_rready : signal is "xilinx.com:interface:aximm:1.0 S04_AXI RREADY";
  attribute X_INTERFACE_INFO of S04_AXI_rresp : signal is "xilinx.com:interface:aximm:1.0 S04_AXI RRESP";
  attribute X_INTERFACE_INFO of S04_AXI_ruser : signal is "xilinx.com:interface:aximm:1.0 S04_AXI RUSER";
  attribute X_INTERFACE_INFO of S04_AXI_rvalid : signal is "xilinx.com:interface:aximm:1.0 S04_AXI RVALID";
  attribute X_INTERFACE_INFO of S04_AXI_wdata : signal is "xilinx.com:interface:aximm:1.0 S04_AXI WDATA";
  attribute X_INTERFACE_INFO of S04_AXI_wlast : signal is "xilinx.com:interface:aximm:1.0 S04_AXI WLAST";
  attribute X_INTERFACE_INFO of S04_AXI_wready : signal is "xilinx.com:interface:aximm:1.0 S04_AXI WREADY";
  attribute X_INTERFACE_INFO of S04_AXI_wstrb : signal is "xilinx.com:interface:aximm:1.0 S04_AXI WSTRB";
  attribute X_INTERFACE_INFO of S04_AXI_wuser : signal is "xilinx.com:interface:aximm:1.0 S04_AXI WUSER";
  attribute X_INTERFACE_INFO of S04_AXI_wvalid : signal is "xilinx.com:interface:aximm:1.0 S04_AXI WVALID";
  attribute X_INTERFACE_INFO of S05_AXI_araddr : signal is "xilinx.com:interface:aximm:1.0 S05_AXI ARADDR";
  attribute X_INTERFACE_MODE of S05_AXI_araddr : signal is "Slave";
  attribute X_INTERFACE_PARAMETER of S05_AXI_araddr : signal is "XIL_INTERFACENAME S05_AXI, ADDR_WIDTH 64, ARUSER_WIDTH 18, AWUSER_WIDTH 18, BUSER_WIDTH 0, CATEGORY ps_nci, CLK_DOMAIN bd_5612_pspmc_0_0_fpd_axi_noc_axi1_clk, CONNECTIONS M01_INI {read_bw {128} write_bw {128}} M00_INI {read_bw {128} write_bw {128}}, DATA_WIDTH 128, FREQ_HZ 749992493, HAS_BRESP 1, HAS_BURST 1, HAS_CACHE 1, HAS_LOCK 1, HAS_PROT 1, HAS_QOS 1, HAS_REGION 0, HAS_RRESP 1, HAS_WSTRB 1, ID_WIDTH 16, INSERT_VIP 0, MAX_BURST_LENGTH 256, MY_CATEGORY noc, NUM_READ_OUTSTANDING 64, NUM_READ_THREADS 1, NUM_WRITE_OUTSTANDING 64, NUM_WRITE_THREADS 1, PHASE 0.0, PHYSICAL_LOC NOC_NMU128_X0Y5, PROTOCOL AXI4, READ_WRITE_MODE READ_WRITE, RUSER_BITS_PER_BYTE 0, RUSER_WIDTH 17, R_LATENCY 300, R_MAX_BURST_LENGTH 256, R_RATE_LIMITER 10, R_TRAFFIC_CLASS BEST_EFFORT, SUPPORTS_NARROW_BURST 1, WRITE_BUFFER_SIZE 80, WUSER_BITS_PER_BYTE 0, WUSER_WIDTH 17, W_MAX_BURST_LENGTH 256, W_RATE_LIMITER 10, W_TRAFFIC_CLASS BEST_EFFORT";
  attribute X_INTERFACE_INFO of S05_AXI_arburst : signal is "xilinx.com:interface:aximm:1.0 S05_AXI ARBURST";
  attribute X_INTERFACE_INFO of S05_AXI_arcache : signal is "xilinx.com:interface:aximm:1.0 S05_AXI ARCACHE";
  attribute X_INTERFACE_INFO of S05_AXI_arid : signal is "xilinx.com:interface:aximm:1.0 S05_AXI ARID";
  attribute X_INTERFACE_INFO of S05_AXI_arlen : signal is "xilinx.com:interface:aximm:1.0 S05_AXI ARLEN";
  attribute X_INTERFACE_INFO of S05_AXI_arlock : signal is "xilinx.com:interface:aximm:1.0 S05_AXI ARLOCK";
  attribute X_INTERFACE_INFO of S05_AXI_arprot : signal is "xilinx.com:interface:aximm:1.0 S05_AXI ARPROT";
  attribute X_INTERFACE_INFO of S05_AXI_arqos : signal is "xilinx.com:interface:aximm:1.0 S05_AXI ARQOS";
  attribute X_INTERFACE_INFO of S05_AXI_arready : signal is "xilinx.com:interface:aximm:1.0 S05_AXI ARREADY";
  attribute X_INTERFACE_INFO of S05_AXI_arregion : signal is "xilinx.com:interface:aximm:1.0 S05_AXI ARREGION";
  attribute X_INTERFACE_INFO of S05_AXI_arsize : signal is "xilinx.com:interface:aximm:1.0 S05_AXI ARSIZE";
  attribute X_INTERFACE_INFO of S05_AXI_aruser : signal is "xilinx.com:interface:aximm:1.0 S05_AXI ARUSER";
  attribute X_INTERFACE_INFO of S05_AXI_arvalid : signal is "xilinx.com:interface:aximm:1.0 S05_AXI ARVALID";
  attribute X_INTERFACE_INFO of S05_AXI_awaddr : signal is "xilinx.com:interface:aximm:1.0 S05_AXI AWADDR";
  attribute X_INTERFACE_INFO of S05_AXI_awburst : signal is "xilinx.com:interface:aximm:1.0 S05_AXI AWBURST";
  attribute X_INTERFACE_INFO of S05_AXI_awcache : signal is "xilinx.com:interface:aximm:1.0 S05_AXI AWCACHE";
  attribute X_INTERFACE_INFO of S05_AXI_awid : signal is "xilinx.com:interface:aximm:1.0 S05_AXI AWID";
  attribute X_INTERFACE_INFO of S05_AXI_awlen : signal is "xilinx.com:interface:aximm:1.0 S05_AXI AWLEN";
  attribute X_INTERFACE_INFO of S05_AXI_awlock : signal is "xilinx.com:interface:aximm:1.0 S05_AXI AWLOCK";
  attribute X_INTERFACE_INFO of S05_AXI_awprot : signal is "xilinx.com:interface:aximm:1.0 S05_AXI AWPROT";
  attribute X_INTERFACE_INFO of S05_AXI_awqos : signal is "xilinx.com:interface:aximm:1.0 S05_AXI AWQOS";
  attribute X_INTERFACE_INFO of S05_AXI_awready : signal is "xilinx.com:interface:aximm:1.0 S05_AXI AWREADY";
  attribute X_INTERFACE_INFO of S05_AXI_awregion : signal is "xilinx.com:interface:aximm:1.0 S05_AXI AWREGION";
  attribute X_INTERFACE_INFO of S05_AXI_awsize : signal is "xilinx.com:interface:aximm:1.0 S05_AXI AWSIZE";
  attribute X_INTERFACE_INFO of S05_AXI_awuser : signal is "xilinx.com:interface:aximm:1.0 S05_AXI AWUSER";
  attribute X_INTERFACE_INFO of S05_AXI_awvalid : signal is "xilinx.com:interface:aximm:1.0 S05_AXI AWVALID";
  attribute X_INTERFACE_INFO of S05_AXI_bid : signal is "xilinx.com:interface:aximm:1.0 S05_AXI BID";
  attribute X_INTERFACE_INFO of S05_AXI_bready : signal is "xilinx.com:interface:aximm:1.0 S05_AXI BREADY";
  attribute X_INTERFACE_INFO of S05_AXI_bresp : signal is "xilinx.com:interface:aximm:1.0 S05_AXI BRESP";
  attribute X_INTERFACE_INFO of S05_AXI_bvalid : signal is "xilinx.com:interface:aximm:1.0 S05_AXI BVALID";
  attribute X_INTERFACE_INFO of S05_AXI_rdata : signal is "xilinx.com:interface:aximm:1.0 S05_AXI RDATA";
  attribute X_INTERFACE_INFO of S05_AXI_rid : signal is "xilinx.com:interface:aximm:1.0 S05_AXI RID";
  attribute X_INTERFACE_INFO of S05_AXI_rlast : signal is "xilinx.com:interface:aximm:1.0 S05_AXI RLAST";
  attribute X_INTERFACE_INFO of S05_AXI_rready : signal is "xilinx.com:interface:aximm:1.0 S05_AXI RREADY";
  attribute X_INTERFACE_INFO of S05_AXI_rresp : signal is "xilinx.com:interface:aximm:1.0 S05_AXI RRESP";
  attribute X_INTERFACE_INFO of S05_AXI_ruser : signal is "xilinx.com:interface:aximm:1.0 S05_AXI RUSER";
  attribute X_INTERFACE_INFO of S05_AXI_rvalid : signal is "xilinx.com:interface:aximm:1.0 S05_AXI RVALID";
  attribute X_INTERFACE_INFO of S05_AXI_wdata : signal is "xilinx.com:interface:aximm:1.0 S05_AXI WDATA";
  attribute X_INTERFACE_INFO of S05_AXI_wlast : signal is "xilinx.com:interface:aximm:1.0 S05_AXI WLAST";
  attribute X_INTERFACE_INFO of S05_AXI_wready : signal is "xilinx.com:interface:aximm:1.0 S05_AXI WREADY";
  attribute X_INTERFACE_INFO of S05_AXI_wstrb : signal is "xilinx.com:interface:aximm:1.0 S05_AXI WSTRB";
  attribute X_INTERFACE_INFO of S05_AXI_wuser : signal is "xilinx.com:interface:aximm:1.0 S05_AXI WUSER";
  attribute X_INTERFACE_INFO of S05_AXI_wvalid : signal is "xilinx.com:interface:aximm:1.0 S05_AXI WVALID";
  attribute X_INTERFACE_INFO of S06_AXI_araddr : signal is "xilinx.com:interface:aximm:1.0 S06_AXI ARADDR";
  attribute X_INTERFACE_MODE of S06_AXI_araddr : signal is "Slave";
  attribute X_INTERFACE_PARAMETER of S06_AXI_araddr : signal is "XIL_INTERFACENAME S06_AXI, ADDR_WIDTH 64, ARUSER_WIDTH 18, AWUSER_WIDTH 18, BUSER_WIDTH 0, CATEGORY ps_rpu, CLK_DOMAIN bd_5612_pspmc_0_0_lpd_axi_noc_clk, CONNECTIONS M01_INI {read_bw {128} write_bw {128}} M00_INI {read_bw {128} write_bw {128}}, DATA_WIDTH 128, FREQ_HZ 599994019, HAS_BRESP 1, HAS_BURST 1, HAS_CACHE 1, HAS_LOCK 1, HAS_PROT 1, HAS_QOS 1, HAS_REGION 0, HAS_RRESP 1, HAS_WSTRB 1, ID_WIDTH 16, INSERT_VIP 0, MAX_BURST_LENGTH 256, MY_CATEGORY noc, NUM_READ_OUTSTANDING 64, NUM_READ_THREADS 1, NUM_WRITE_OUTSTANDING 64, NUM_WRITE_THREADS 1, PHASE 0.0, PHYSICAL_LOC NOC_NMU128_X0Y3, PROTOCOL AXI4, READ_WRITE_MODE READ_WRITE, RUSER_BITS_PER_BYTE 0, RUSER_WIDTH 17, R_LATENCY 300, R_MAX_BURST_LENGTH 256, R_RATE_LIMITER 10, R_TRAFFIC_CLASS BEST_EFFORT, SUPPORTS_NARROW_BURST 1, WRITE_BUFFER_SIZE 80, WUSER_BITS_PER_BYTE 0, WUSER_WIDTH 17, W_MAX_BURST_LENGTH 256, W_RATE_LIMITER 10, W_TRAFFIC_CLASS BEST_EFFORT";
  attribute X_INTERFACE_INFO of S06_AXI_arburst : signal is "xilinx.com:interface:aximm:1.0 S06_AXI ARBURST";
  attribute X_INTERFACE_INFO of S06_AXI_arcache : signal is "xilinx.com:interface:aximm:1.0 S06_AXI ARCACHE";
  attribute X_INTERFACE_INFO of S06_AXI_arid : signal is "xilinx.com:interface:aximm:1.0 S06_AXI ARID";
  attribute X_INTERFACE_INFO of S06_AXI_arlen : signal is "xilinx.com:interface:aximm:1.0 S06_AXI ARLEN";
  attribute X_INTERFACE_INFO of S06_AXI_arlock : signal is "xilinx.com:interface:aximm:1.0 S06_AXI ARLOCK";
  attribute X_INTERFACE_INFO of S06_AXI_arprot : signal is "xilinx.com:interface:aximm:1.0 S06_AXI ARPROT";
  attribute X_INTERFACE_INFO of S06_AXI_arqos : signal is "xilinx.com:interface:aximm:1.0 S06_AXI ARQOS";
  attribute X_INTERFACE_INFO of S06_AXI_arready : signal is "xilinx.com:interface:aximm:1.0 S06_AXI ARREADY";
  attribute X_INTERFACE_INFO of S06_AXI_arregion : signal is "xilinx.com:interface:aximm:1.0 S06_AXI ARREGION";
  attribute X_INTERFACE_INFO of S06_AXI_arsize : signal is "xilinx.com:interface:aximm:1.0 S06_AXI ARSIZE";
  attribute X_INTERFACE_INFO of S06_AXI_aruser : signal is "xilinx.com:interface:aximm:1.0 S06_AXI ARUSER";
  attribute X_INTERFACE_INFO of S06_AXI_arvalid : signal is "xilinx.com:interface:aximm:1.0 S06_AXI ARVALID";
  attribute X_INTERFACE_INFO of S06_AXI_awaddr : signal is "xilinx.com:interface:aximm:1.0 S06_AXI AWADDR";
  attribute X_INTERFACE_INFO of S06_AXI_awburst : signal is "xilinx.com:interface:aximm:1.0 S06_AXI AWBURST";
  attribute X_INTERFACE_INFO of S06_AXI_awcache : signal is "xilinx.com:interface:aximm:1.0 S06_AXI AWCACHE";
  attribute X_INTERFACE_INFO of S06_AXI_awid : signal is "xilinx.com:interface:aximm:1.0 S06_AXI AWID";
  attribute X_INTERFACE_INFO of S06_AXI_awlen : signal is "xilinx.com:interface:aximm:1.0 S06_AXI AWLEN";
  attribute X_INTERFACE_INFO of S06_AXI_awlock : signal is "xilinx.com:interface:aximm:1.0 S06_AXI AWLOCK";
  attribute X_INTERFACE_INFO of S06_AXI_awprot : signal is "xilinx.com:interface:aximm:1.0 S06_AXI AWPROT";
  attribute X_INTERFACE_INFO of S06_AXI_awqos : signal is "xilinx.com:interface:aximm:1.0 S06_AXI AWQOS";
  attribute X_INTERFACE_INFO of S06_AXI_awready : signal is "xilinx.com:interface:aximm:1.0 S06_AXI AWREADY";
  attribute X_INTERFACE_INFO of S06_AXI_awregion : signal is "xilinx.com:interface:aximm:1.0 S06_AXI AWREGION";
  attribute X_INTERFACE_INFO of S06_AXI_awsize : signal is "xilinx.com:interface:aximm:1.0 S06_AXI AWSIZE";
  attribute X_INTERFACE_INFO of S06_AXI_awuser : signal is "xilinx.com:interface:aximm:1.0 S06_AXI AWUSER";
  attribute X_INTERFACE_INFO of S06_AXI_awvalid : signal is "xilinx.com:interface:aximm:1.0 S06_AXI AWVALID";
  attribute X_INTERFACE_INFO of S06_AXI_bid : signal is "xilinx.com:interface:aximm:1.0 S06_AXI BID";
  attribute X_INTERFACE_INFO of S06_AXI_bready : signal is "xilinx.com:interface:aximm:1.0 S06_AXI BREADY";
  attribute X_INTERFACE_INFO of S06_AXI_bresp : signal is "xilinx.com:interface:aximm:1.0 S06_AXI BRESP";
  attribute X_INTERFACE_INFO of S06_AXI_bvalid : signal is "xilinx.com:interface:aximm:1.0 S06_AXI BVALID";
  attribute X_INTERFACE_INFO of S06_AXI_rdata : signal is "xilinx.com:interface:aximm:1.0 S06_AXI RDATA";
  attribute X_INTERFACE_INFO of S06_AXI_rid : signal is "xilinx.com:interface:aximm:1.0 S06_AXI RID";
  attribute X_INTERFACE_INFO of S06_AXI_rlast : signal is "xilinx.com:interface:aximm:1.0 S06_AXI RLAST";
  attribute X_INTERFACE_INFO of S06_AXI_rready : signal is "xilinx.com:interface:aximm:1.0 S06_AXI RREADY";
  attribute X_INTERFACE_INFO of S06_AXI_rresp : signal is "xilinx.com:interface:aximm:1.0 S06_AXI RRESP";
  attribute X_INTERFACE_INFO of S06_AXI_ruser : signal is "xilinx.com:interface:aximm:1.0 S06_AXI RUSER";
  attribute X_INTERFACE_INFO of S06_AXI_rvalid : signal is "xilinx.com:interface:aximm:1.0 S06_AXI RVALID";
  attribute X_INTERFACE_INFO of S06_AXI_wdata : signal is "xilinx.com:interface:aximm:1.0 S06_AXI WDATA";
  attribute X_INTERFACE_INFO of S06_AXI_wlast : signal is "xilinx.com:interface:aximm:1.0 S06_AXI WLAST";
  attribute X_INTERFACE_INFO of S06_AXI_wready : signal is "xilinx.com:interface:aximm:1.0 S06_AXI WREADY";
  attribute X_INTERFACE_INFO of S06_AXI_wstrb : signal is "xilinx.com:interface:aximm:1.0 S06_AXI WSTRB";
  attribute X_INTERFACE_INFO of S06_AXI_wuser : signal is "xilinx.com:interface:aximm:1.0 S06_AXI WUSER";
  attribute X_INTERFACE_INFO of S06_AXI_wvalid : signal is "xilinx.com:interface:aximm:1.0 S06_AXI WVALID";
  attribute X_INTERFACE_INFO of S07_AXI_araddr : signal is "xilinx.com:interface:aximm:1.0 S07_AXI ARADDR";
  attribute X_INTERFACE_MODE of S07_AXI_araddr : signal is "Slave";
  attribute X_INTERFACE_PARAMETER of S07_AXI_araddr : signal is "XIL_INTERFACENAME S07_AXI, ADDR_WIDTH 64, ARUSER_WIDTH 18, AWUSER_WIDTH 18, BUSER_WIDTH 16, CATEGORY ps_pmc, CLK_DOMAIN bd_5612_pspmc_0_0_pmc_axi_noc_axi0_clk, CONNECTIONS M01_INI {read_bw {128} write_bw {128}} M00_INI {read_bw {128} write_bw {128}}, DATA_WIDTH 128, FREQ_HZ 400000000, HAS_BRESP 1, HAS_BURST 1, HAS_CACHE 1, HAS_LOCK 1, HAS_PROT 1, HAS_QOS 1, HAS_REGION 1, HAS_RRESP 1, HAS_WSTRB 1, ID_WIDTH 16, INSERT_VIP 0, MAX_BURST_LENGTH 256, MY_CATEGORY noc, NUM_READ_OUTSTANDING 64, NUM_READ_THREADS 1, NUM_WRITE_OUTSTANDING 64, NUM_WRITE_THREADS 1, PHASE 0.0, PHYSICAL_LOC NOC_NMU128_X0Y2, PROTOCOL AXI4, READ_WRITE_MODE READ_WRITE, RUSER_BITS_PER_BYTE 0, RUSER_WIDTH 17, R_LATENCY 300, R_MAX_BURST_LENGTH 256, R_RATE_LIMITER 10, R_TRAFFIC_CLASS BEST_EFFORT, SUPPORTS_NARROW_BURST 1, WRITE_BUFFER_SIZE 80, WUSER_BITS_PER_BYTE 0, WUSER_WIDTH 17, W_MAX_BURST_LENGTH 256, W_RATE_LIMITER 10, W_TRAFFIC_CLASS BEST_EFFORT";
  attribute X_INTERFACE_INFO of S07_AXI_arburst : signal is "xilinx.com:interface:aximm:1.0 S07_AXI ARBURST";
  attribute X_INTERFACE_INFO of S07_AXI_arcache : signal is "xilinx.com:interface:aximm:1.0 S07_AXI ARCACHE";
  attribute X_INTERFACE_INFO of S07_AXI_arid : signal is "xilinx.com:interface:aximm:1.0 S07_AXI ARID";
  attribute X_INTERFACE_INFO of S07_AXI_arlen : signal is "xilinx.com:interface:aximm:1.0 S07_AXI ARLEN";
  attribute X_INTERFACE_INFO of S07_AXI_arlock : signal is "xilinx.com:interface:aximm:1.0 S07_AXI ARLOCK";
  attribute X_INTERFACE_INFO of S07_AXI_arprot : signal is "xilinx.com:interface:aximm:1.0 S07_AXI ARPROT";
  attribute X_INTERFACE_INFO of S07_AXI_arqos : signal is "xilinx.com:interface:aximm:1.0 S07_AXI ARQOS";
  attribute X_INTERFACE_INFO of S07_AXI_arready : signal is "xilinx.com:interface:aximm:1.0 S07_AXI ARREADY";
  attribute X_INTERFACE_INFO of S07_AXI_arregion : signal is "xilinx.com:interface:aximm:1.0 S07_AXI ARREGION";
  attribute X_INTERFACE_INFO of S07_AXI_arsize : signal is "xilinx.com:interface:aximm:1.0 S07_AXI ARSIZE";
  attribute X_INTERFACE_INFO of S07_AXI_aruser : signal is "xilinx.com:interface:aximm:1.0 S07_AXI ARUSER";
  attribute X_INTERFACE_INFO of S07_AXI_arvalid : signal is "xilinx.com:interface:aximm:1.0 S07_AXI ARVALID";
  attribute X_INTERFACE_INFO of S07_AXI_awaddr : signal is "xilinx.com:interface:aximm:1.0 S07_AXI AWADDR";
  attribute X_INTERFACE_INFO of S07_AXI_awburst : signal is "xilinx.com:interface:aximm:1.0 S07_AXI AWBURST";
  attribute X_INTERFACE_INFO of S07_AXI_awcache : signal is "xilinx.com:interface:aximm:1.0 S07_AXI AWCACHE";
  attribute X_INTERFACE_INFO of S07_AXI_awid : signal is "xilinx.com:interface:aximm:1.0 S07_AXI AWID";
  attribute X_INTERFACE_INFO of S07_AXI_awlen : signal is "xilinx.com:interface:aximm:1.0 S07_AXI AWLEN";
  attribute X_INTERFACE_INFO of S07_AXI_awlock : signal is "xilinx.com:interface:aximm:1.0 S07_AXI AWLOCK";
  attribute X_INTERFACE_INFO of S07_AXI_awprot : signal is "xilinx.com:interface:aximm:1.0 S07_AXI AWPROT";
  attribute X_INTERFACE_INFO of S07_AXI_awqos : signal is "xilinx.com:interface:aximm:1.0 S07_AXI AWQOS";
  attribute X_INTERFACE_INFO of S07_AXI_awready : signal is "xilinx.com:interface:aximm:1.0 S07_AXI AWREADY";
  attribute X_INTERFACE_INFO of S07_AXI_awregion : signal is "xilinx.com:interface:aximm:1.0 S07_AXI AWREGION";
  attribute X_INTERFACE_INFO of S07_AXI_awsize : signal is "xilinx.com:interface:aximm:1.0 S07_AXI AWSIZE";
  attribute X_INTERFACE_INFO of S07_AXI_awuser : signal is "xilinx.com:interface:aximm:1.0 S07_AXI AWUSER";
  attribute X_INTERFACE_INFO of S07_AXI_awvalid : signal is "xilinx.com:interface:aximm:1.0 S07_AXI AWVALID";
  attribute X_INTERFACE_INFO of S07_AXI_bid : signal is "xilinx.com:interface:aximm:1.0 S07_AXI BID";
  attribute X_INTERFACE_INFO of S07_AXI_bready : signal is "xilinx.com:interface:aximm:1.0 S07_AXI BREADY";
  attribute X_INTERFACE_INFO of S07_AXI_bresp : signal is "xilinx.com:interface:aximm:1.0 S07_AXI BRESP";
  attribute X_INTERFACE_INFO of S07_AXI_buser : signal is "xilinx.com:interface:aximm:1.0 S07_AXI BUSER";
  attribute X_INTERFACE_INFO of S07_AXI_bvalid : signal is "xilinx.com:interface:aximm:1.0 S07_AXI BVALID";
  attribute X_INTERFACE_INFO of S07_AXI_rdata : signal is "xilinx.com:interface:aximm:1.0 S07_AXI RDATA";
  attribute X_INTERFACE_INFO of S07_AXI_rid : signal is "xilinx.com:interface:aximm:1.0 S07_AXI RID";
  attribute X_INTERFACE_INFO of S07_AXI_rlast : signal is "xilinx.com:interface:aximm:1.0 S07_AXI RLAST";
  attribute X_INTERFACE_INFO of S07_AXI_rready : signal is "xilinx.com:interface:aximm:1.0 S07_AXI RREADY";
  attribute X_INTERFACE_INFO of S07_AXI_rresp : signal is "xilinx.com:interface:aximm:1.0 S07_AXI RRESP";
  attribute X_INTERFACE_INFO of S07_AXI_ruser : signal is "xilinx.com:interface:aximm:1.0 S07_AXI RUSER";
  attribute X_INTERFACE_INFO of S07_AXI_rvalid : signal is "xilinx.com:interface:aximm:1.0 S07_AXI RVALID";
  attribute X_INTERFACE_INFO of S07_AXI_wdata : signal is "xilinx.com:interface:aximm:1.0 S07_AXI WDATA";
  attribute X_INTERFACE_INFO of S07_AXI_wlast : signal is "xilinx.com:interface:aximm:1.0 S07_AXI WLAST";
  attribute X_INTERFACE_INFO of S07_AXI_wready : signal is "xilinx.com:interface:aximm:1.0 S07_AXI WREADY";
  attribute X_INTERFACE_INFO of S07_AXI_wstrb : signal is "xilinx.com:interface:aximm:1.0 S07_AXI WSTRB";
  attribute X_INTERFACE_INFO of S07_AXI_wuser : signal is "xilinx.com:interface:aximm:1.0 S07_AXI WUSER";
  attribute X_INTERFACE_INFO of S07_AXI_wvalid : signal is "xilinx.com:interface:aximm:1.0 S07_AXI WVALID";
begin
  M00_INI_internoc(0) <= \<const0>\;
  M01_INI_internoc(0) <= \<const0>\;
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
S00_AXI_nmu: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S00_AXI_nmu_0
     port map (
      AXI_IN => '0',
      IF_NOC_AXI_ARADDR(63 downto 0) => S00_AXI_araddr(63 downto 0),
      IF_NOC_AXI_ARBURST(1 downto 0) => S00_AXI_arburst(1 downto 0),
      IF_NOC_AXI_ARCACHE(3 downto 0) => S00_AXI_arcache(3 downto 0),
      IF_NOC_AXI_ARID(15 downto 0) => S00_AXI_arid(15 downto 0),
      IF_NOC_AXI_ARLEN(7 downto 0) => S00_AXI_arlen(7 downto 0),
      IF_NOC_AXI_ARLOCK(0) => S00_AXI_arlock(0),
      IF_NOC_AXI_ARPROT(2 downto 0) => S00_AXI_arprot(2 downto 0),
      IF_NOC_AXI_ARQOS(3 downto 0) => S00_AXI_arqos(3 downto 0),
      IF_NOC_AXI_ARREADY => S00_AXI_arready(0),
      IF_NOC_AXI_ARREGION(3 downto 0) => S00_AXI_arregion(3 downto 0),
      IF_NOC_AXI_ARSIZE(2 downto 0) => S00_AXI_arsize(2 downto 0),
      IF_NOC_AXI_ARUSER(17 downto 0) => S00_AXI_aruser(17 downto 0),
      IF_NOC_AXI_ARVALID => S00_AXI_arvalid(0),
      IF_NOC_AXI_AWADDR(63 downto 0) => S00_AXI_awaddr(63 downto 0),
      IF_NOC_AXI_AWBURST(1 downto 0) => S00_AXI_awburst(1 downto 0),
      IF_NOC_AXI_AWCACHE(3 downto 0) => S00_AXI_awcache(3 downto 0),
      IF_NOC_AXI_AWID(15 downto 0) => S00_AXI_awid(15 downto 0),
      IF_NOC_AXI_AWLEN(7 downto 0) => S00_AXI_awlen(7 downto 0),
      IF_NOC_AXI_AWLOCK(0) => S00_AXI_awlock(0),
      IF_NOC_AXI_AWPROT(2 downto 0) => S00_AXI_awprot(2 downto 0),
      IF_NOC_AXI_AWQOS(3 downto 0) => S00_AXI_awqos(3 downto 0),
      IF_NOC_AXI_AWREADY => S00_AXI_awready(0),
      IF_NOC_AXI_AWREGION(3 downto 0) => S00_AXI_awregion(3 downto 0),
      IF_NOC_AXI_AWSIZE(2 downto 0) => S00_AXI_awsize(2 downto 0),
      IF_NOC_AXI_AWUSER(17 downto 0) => S00_AXI_awuser(17 downto 0),
      IF_NOC_AXI_AWVALID => S00_AXI_awvalid(0),
      IF_NOC_AXI_BID(15 downto 0) => S00_AXI_bid(15 downto 0),
      IF_NOC_AXI_BREADY => S00_AXI_bready(0),
      IF_NOC_AXI_BRESP(1 downto 0) => S00_AXI_bresp(1 downto 0),
      IF_NOC_AXI_BVALID => S00_AXI_bvalid(0),
      IF_NOC_AXI_RDATA(127 downto 0) => S00_AXI_rdata(127 downto 0),
      IF_NOC_AXI_RID(15 downto 0) => S00_AXI_rid(15 downto 0),
      IF_NOC_AXI_RLAST(0) => S00_AXI_rlast(0),
      IF_NOC_AXI_RREADY => S00_AXI_rready(0),
      IF_NOC_AXI_RRESP(1 downto 0) => S00_AXI_rresp(1 downto 0),
      IF_NOC_AXI_RUSER(16 downto 0) => S00_AXI_ruser(16 downto 0),
      IF_NOC_AXI_RVALID => S00_AXI_rvalid(0),
      IF_NOC_AXI_WDATA(127 downto 0) => S00_AXI_wdata(127 downto 0),
      IF_NOC_AXI_WLAST(0) => S00_AXI_wlast(0),
      IF_NOC_AXI_WREADY => S00_AXI_wready(0),
      IF_NOC_AXI_WSTRB(15 downto 0) => S00_AXI_wstrb(15 downto 0),
      IF_NOC_AXI_WUSER(16 downto 0) => S00_AXI_wuser(16 downto 0),
      IF_NOC_AXI_WVALID => S00_AXI_wvalid(0),
      IF_NOC_NPP_IN_NOC_CREDIT_RDY => '0',
      IF_NOC_NPP_IN_NOC_CREDIT_RETURN(7 downto 0) => NLW_S00_AXI_nmu_IF_NOC_NPP_IN_NOC_CREDIT_RETURN_UNCONNECTED(7 downto 0),
      IF_NOC_NPP_IN_NOC_FLIT(181 downto 0) => B"00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000",
      IF_NOC_NPP_IN_NOC_VALID(7 downto 0) => B"00000000",
      IF_NOC_NPP_OUT_NOC_CREDIT_RDY => NLW_S00_AXI_nmu_IF_NOC_NPP_OUT_NOC_CREDIT_RDY_UNCONNECTED,
      IF_NOC_NPP_OUT_NOC_CREDIT_RETURN(7 downto 0) => B"00000000",
      IF_NOC_NPP_OUT_NOC_FLIT(181 downto 0) => NLW_S00_AXI_nmu_IF_NOC_NPP_OUT_NOC_FLIT_UNCONNECTED(181 downto 0),
      IF_NOC_NPP_OUT_NOC_VALID(7 downto 0) => NLW_S00_AXI_nmu_IF_NOC_NPP_OUT_NOC_VALID_UNCONNECTED(7 downto 0),
      NMU => NLW_S00_AXI_nmu_NMU_UNCONNECTED,
      NMU_RD_DEST_MODE => const_0_dout(0),
      NMU_RD_USR_DST(11 downto 0) => B"000000000000",
      NMU_WR_DEST_MODE => const_0_dout(0),
      NMU_WR_USR_DST(11 downto 0) => B"000000000000",
      aclk => aclk1
    );
S01_AXI_nmu: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S01_AXI_nmu_0
     port map (
      AXI_IN => '0',
      IF_NOC_AXI_ARADDR(63 downto 0) => S01_AXI_araddr(63 downto 0),
      IF_NOC_AXI_ARBURST(1 downto 0) => S01_AXI_arburst(1 downto 0),
      IF_NOC_AXI_ARCACHE(3 downto 0) => S01_AXI_arcache(3 downto 0),
      IF_NOC_AXI_ARID(15 downto 0) => S01_AXI_arid(15 downto 0),
      IF_NOC_AXI_ARLEN(7 downto 0) => S01_AXI_arlen(7 downto 0),
      IF_NOC_AXI_ARLOCK(0) => S01_AXI_arlock(0),
      IF_NOC_AXI_ARPROT(2 downto 0) => S01_AXI_arprot(2 downto 0),
      IF_NOC_AXI_ARQOS(3 downto 0) => S01_AXI_arqos(3 downto 0),
      IF_NOC_AXI_ARREADY => S01_AXI_arready(0),
      IF_NOC_AXI_ARREGION(3 downto 0) => S01_AXI_arregion(3 downto 0),
      IF_NOC_AXI_ARSIZE(2 downto 0) => S01_AXI_arsize(2 downto 0),
      IF_NOC_AXI_ARUSER(17 downto 0) => S01_AXI_aruser(17 downto 0),
      IF_NOC_AXI_ARVALID => S01_AXI_arvalid(0),
      IF_NOC_AXI_AWADDR(63 downto 0) => S01_AXI_awaddr(63 downto 0),
      IF_NOC_AXI_AWBURST(1 downto 0) => S01_AXI_awburst(1 downto 0),
      IF_NOC_AXI_AWCACHE(3 downto 0) => S01_AXI_awcache(3 downto 0),
      IF_NOC_AXI_AWID(15 downto 0) => S01_AXI_awid(15 downto 0),
      IF_NOC_AXI_AWLEN(7 downto 0) => S01_AXI_awlen(7 downto 0),
      IF_NOC_AXI_AWLOCK(0) => S01_AXI_awlock(0),
      IF_NOC_AXI_AWPROT(2 downto 0) => S01_AXI_awprot(2 downto 0),
      IF_NOC_AXI_AWQOS(3 downto 0) => S01_AXI_awqos(3 downto 0),
      IF_NOC_AXI_AWREADY => S01_AXI_awready(0),
      IF_NOC_AXI_AWREGION(3 downto 0) => S01_AXI_awregion(3 downto 0),
      IF_NOC_AXI_AWSIZE(2 downto 0) => S01_AXI_awsize(2 downto 0),
      IF_NOC_AXI_AWUSER(17 downto 0) => S01_AXI_awuser(17 downto 0),
      IF_NOC_AXI_AWVALID => S01_AXI_awvalid(0),
      IF_NOC_AXI_BID(15 downto 0) => S01_AXI_bid(15 downto 0),
      IF_NOC_AXI_BREADY => S01_AXI_bready(0),
      IF_NOC_AXI_BRESP(1 downto 0) => S01_AXI_bresp(1 downto 0),
      IF_NOC_AXI_BVALID => S01_AXI_bvalid(0),
      IF_NOC_AXI_RDATA(127 downto 0) => S01_AXI_rdata(127 downto 0),
      IF_NOC_AXI_RID(15 downto 0) => S01_AXI_rid(15 downto 0),
      IF_NOC_AXI_RLAST(0) => S01_AXI_rlast(0),
      IF_NOC_AXI_RREADY => S01_AXI_rready(0),
      IF_NOC_AXI_RRESP(1 downto 0) => S01_AXI_rresp(1 downto 0),
      IF_NOC_AXI_RUSER(16 downto 0) => S01_AXI_ruser(16 downto 0),
      IF_NOC_AXI_RVALID => S01_AXI_rvalid(0),
      IF_NOC_AXI_WDATA(127 downto 0) => S01_AXI_wdata(127 downto 0),
      IF_NOC_AXI_WLAST(0) => S01_AXI_wlast(0),
      IF_NOC_AXI_WREADY => S01_AXI_wready(0),
      IF_NOC_AXI_WSTRB(15 downto 0) => S01_AXI_wstrb(15 downto 0),
      IF_NOC_AXI_WUSER(16 downto 0) => S01_AXI_wuser(16 downto 0),
      IF_NOC_AXI_WVALID => S01_AXI_wvalid(0),
      IF_NOC_NPP_IN_NOC_CREDIT_RDY => '0',
      IF_NOC_NPP_IN_NOC_CREDIT_RETURN(7 downto 0) => NLW_S01_AXI_nmu_IF_NOC_NPP_IN_NOC_CREDIT_RETURN_UNCONNECTED(7 downto 0),
      IF_NOC_NPP_IN_NOC_FLIT(181 downto 0) => B"00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000",
      IF_NOC_NPP_IN_NOC_VALID(7 downto 0) => B"00000000",
      IF_NOC_NPP_OUT_NOC_CREDIT_RDY => NLW_S01_AXI_nmu_IF_NOC_NPP_OUT_NOC_CREDIT_RDY_UNCONNECTED,
      IF_NOC_NPP_OUT_NOC_CREDIT_RETURN(7 downto 0) => B"00000000",
      IF_NOC_NPP_OUT_NOC_FLIT(181 downto 0) => NLW_S01_AXI_nmu_IF_NOC_NPP_OUT_NOC_FLIT_UNCONNECTED(181 downto 0),
      IF_NOC_NPP_OUT_NOC_VALID(7 downto 0) => NLW_S01_AXI_nmu_IF_NOC_NPP_OUT_NOC_VALID_UNCONNECTED(7 downto 0),
      NMU => NLW_S01_AXI_nmu_NMU_UNCONNECTED,
      NMU_RD_DEST_MODE => const_0_dout(0),
      NMU_RD_USR_DST(11 downto 0) => B"000000000000",
      NMU_WR_DEST_MODE => const_0_dout(0),
      NMU_WR_USR_DST(11 downto 0) => B"000000000000",
      aclk => aclk2
    );
S02_AXI_nmu: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S02_AXI_nmu_0
     port map (
      AXI_IN => '0',
      IF_NOC_AXI_ARADDR(63 downto 0) => S02_AXI_araddr(63 downto 0),
      IF_NOC_AXI_ARBURST(1 downto 0) => S02_AXI_arburst(1 downto 0),
      IF_NOC_AXI_ARCACHE(3 downto 0) => S02_AXI_arcache(3 downto 0),
      IF_NOC_AXI_ARID(15 downto 0) => S02_AXI_arid(15 downto 0),
      IF_NOC_AXI_ARLEN(7 downto 0) => S02_AXI_arlen(7 downto 0),
      IF_NOC_AXI_ARLOCK(0) => S02_AXI_arlock(0),
      IF_NOC_AXI_ARPROT(2 downto 0) => S02_AXI_arprot(2 downto 0),
      IF_NOC_AXI_ARQOS(3 downto 0) => S02_AXI_arqos(3 downto 0),
      IF_NOC_AXI_ARREADY => S02_AXI_arready(0),
      IF_NOC_AXI_ARREGION(3 downto 0) => S02_AXI_arregion(3 downto 0),
      IF_NOC_AXI_ARSIZE(2 downto 0) => S02_AXI_arsize(2 downto 0),
      IF_NOC_AXI_ARUSER(17 downto 0) => S02_AXI_aruser(17 downto 0),
      IF_NOC_AXI_ARVALID => S02_AXI_arvalid(0),
      IF_NOC_AXI_AWADDR(63 downto 0) => S02_AXI_awaddr(63 downto 0),
      IF_NOC_AXI_AWBURST(1 downto 0) => S02_AXI_awburst(1 downto 0),
      IF_NOC_AXI_AWCACHE(3 downto 0) => S02_AXI_awcache(3 downto 0),
      IF_NOC_AXI_AWID(15 downto 0) => S02_AXI_awid(15 downto 0),
      IF_NOC_AXI_AWLEN(7 downto 0) => S02_AXI_awlen(7 downto 0),
      IF_NOC_AXI_AWLOCK(0) => S02_AXI_awlock(0),
      IF_NOC_AXI_AWPROT(2 downto 0) => S02_AXI_awprot(2 downto 0),
      IF_NOC_AXI_AWQOS(3 downto 0) => S02_AXI_awqos(3 downto 0),
      IF_NOC_AXI_AWREADY => S02_AXI_awready(0),
      IF_NOC_AXI_AWREGION(3 downto 0) => S02_AXI_awregion(3 downto 0),
      IF_NOC_AXI_AWSIZE(2 downto 0) => S02_AXI_awsize(2 downto 0),
      IF_NOC_AXI_AWUSER(17 downto 0) => S02_AXI_awuser(17 downto 0),
      IF_NOC_AXI_AWVALID => S02_AXI_awvalid(0),
      IF_NOC_AXI_BID(15 downto 0) => S02_AXI_bid(15 downto 0),
      IF_NOC_AXI_BREADY => S02_AXI_bready(0),
      IF_NOC_AXI_BRESP(1 downto 0) => S02_AXI_bresp(1 downto 0),
      IF_NOC_AXI_BVALID => S02_AXI_bvalid(0),
      IF_NOC_AXI_RDATA(127 downto 0) => S02_AXI_rdata(127 downto 0),
      IF_NOC_AXI_RID(15 downto 0) => S02_AXI_rid(15 downto 0),
      IF_NOC_AXI_RLAST(0) => S02_AXI_rlast(0),
      IF_NOC_AXI_RREADY => S02_AXI_rready(0),
      IF_NOC_AXI_RRESP(1 downto 0) => S02_AXI_rresp(1 downto 0),
      IF_NOC_AXI_RUSER(16 downto 0) => S02_AXI_ruser(16 downto 0),
      IF_NOC_AXI_RVALID => S02_AXI_rvalid(0),
      IF_NOC_AXI_WDATA(127 downto 0) => S02_AXI_wdata(127 downto 0),
      IF_NOC_AXI_WLAST(0) => S02_AXI_wlast(0),
      IF_NOC_AXI_WREADY => S02_AXI_wready(0),
      IF_NOC_AXI_WSTRB(15 downto 0) => S02_AXI_wstrb(15 downto 0),
      IF_NOC_AXI_WUSER(16 downto 0) => S02_AXI_wuser(16 downto 0),
      IF_NOC_AXI_WVALID => S02_AXI_wvalid(0),
      IF_NOC_NPP_IN_NOC_CREDIT_RDY => '0',
      IF_NOC_NPP_IN_NOC_CREDIT_RETURN(7 downto 0) => NLW_S02_AXI_nmu_IF_NOC_NPP_IN_NOC_CREDIT_RETURN_UNCONNECTED(7 downto 0),
      IF_NOC_NPP_IN_NOC_FLIT(181 downto 0) => B"00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000",
      IF_NOC_NPP_IN_NOC_VALID(7 downto 0) => B"00000000",
      IF_NOC_NPP_OUT_NOC_CREDIT_RDY => NLW_S02_AXI_nmu_IF_NOC_NPP_OUT_NOC_CREDIT_RDY_UNCONNECTED,
      IF_NOC_NPP_OUT_NOC_CREDIT_RETURN(7 downto 0) => B"00000000",
      IF_NOC_NPP_OUT_NOC_FLIT(181 downto 0) => NLW_S02_AXI_nmu_IF_NOC_NPP_OUT_NOC_FLIT_UNCONNECTED(181 downto 0),
      IF_NOC_NPP_OUT_NOC_VALID(7 downto 0) => NLW_S02_AXI_nmu_IF_NOC_NPP_OUT_NOC_VALID_UNCONNECTED(7 downto 0),
      NMU => NLW_S02_AXI_nmu_NMU_UNCONNECTED,
      NMU_RD_DEST_MODE => const_0_dout(0),
      NMU_RD_USR_DST(11 downto 0) => B"000000000000",
      NMU_WR_DEST_MODE => const_0_dout(0),
      NMU_WR_USR_DST(11 downto 0) => B"000000000000",
      aclk => aclk3
    );
S03_AXI_nmu: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S03_AXI_nmu_0
     port map (
      AXI_IN => '0',
      IF_NOC_AXI_ARADDR(63 downto 0) => S03_AXI_araddr(63 downto 0),
      IF_NOC_AXI_ARBURST(1 downto 0) => S03_AXI_arburst(1 downto 0),
      IF_NOC_AXI_ARCACHE(3 downto 0) => S03_AXI_arcache(3 downto 0),
      IF_NOC_AXI_ARID(15 downto 0) => S03_AXI_arid(15 downto 0),
      IF_NOC_AXI_ARLEN(7 downto 0) => S03_AXI_arlen(7 downto 0),
      IF_NOC_AXI_ARLOCK(0) => S03_AXI_arlock(0),
      IF_NOC_AXI_ARPROT(2 downto 0) => S03_AXI_arprot(2 downto 0),
      IF_NOC_AXI_ARQOS(3 downto 0) => S03_AXI_arqos(3 downto 0),
      IF_NOC_AXI_ARREADY => S03_AXI_arready(0),
      IF_NOC_AXI_ARREGION(3 downto 0) => S03_AXI_arregion(3 downto 0),
      IF_NOC_AXI_ARSIZE(2 downto 0) => S03_AXI_arsize(2 downto 0),
      IF_NOC_AXI_ARUSER(17 downto 0) => S03_AXI_aruser(17 downto 0),
      IF_NOC_AXI_ARVALID => S03_AXI_arvalid(0),
      IF_NOC_AXI_AWADDR(63 downto 0) => S03_AXI_awaddr(63 downto 0),
      IF_NOC_AXI_AWBURST(1 downto 0) => S03_AXI_awburst(1 downto 0),
      IF_NOC_AXI_AWCACHE(3 downto 0) => S03_AXI_awcache(3 downto 0),
      IF_NOC_AXI_AWID(15 downto 0) => S03_AXI_awid(15 downto 0),
      IF_NOC_AXI_AWLEN(7 downto 0) => S03_AXI_awlen(7 downto 0),
      IF_NOC_AXI_AWLOCK(0) => S03_AXI_awlock(0),
      IF_NOC_AXI_AWPROT(2 downto 0) => S03_AXI_awprot(2 downto 0),
      IF_NOC_AXI_AWQOS(3 downto 0) => S03_AXI_awqos(3 downto 0),
      IF_NOC_AXI_AWREADY => S03_AXI_awready(0),
      IF_NOC_AXI_AWREGION(3 downto 0) => S03_AXI_awregion(3 downto 0),
      IF_NOC_AXI_AWSIZE(2 downto 0) => S03_AXI_awsize(2 downto 0),
      IF_NOC_AXI_AWUSER(17 downto 0) => S03_AXI_awuser(17 downto 0),
      IF_NOC_AXI_AWVALID => S03_AXI_awvalid(0),
      IF_NOC_AXI_BID(15 downto 0) => S03_AXI_bid(15 downto 0),
      IF_NOC_AXI_BREADY => S03_AXI_bready(0),
      IF_NOC_AXI_BRESP(1 downto 0) => S03_AXI_bresp(1 downto 0),
      IF_NOC_AXI_BVALID => S03_AXI_bvalid(0),
      IF_NOC_AXI_RDATA(127 downto 0) => S03_AXI_rdata(127 downto 0),
      IF_NOC_AXI_RID(15 downto 0) => S03_AXI_rid(15 downto 0),
      IF_NOC_AXI_RLAST(0) => S03_AXI_rlast(0),
      IF_NOC_AXI_RREADY => S03_AXI_rready(0),
      IF_NOC_AXI_RRESP(1 downto 0) => S03_AXI_rresp(1 downto 0),
      IF_NOC_AXI_RUSER(16 downto 0) => S03_AXI_ruser(16 downto 0),
      IF_NOC_AXI_RVALID => S03_AXI_rvalid(0),
      IF_NOC_AXI_WDATA(127 downto 0) => S03_AXI_wdata(127 downto 0),
      IF_NOC_AXI_WLAST(0) => S03_AXI_wlast(0),
      IF_NOC_AXI_WREADY => S03_AXI_wready(0),
      IF_NOC_AXI_WSTRB(15 downto 0) => S03_AXI_wstrb(15 downto 0),
      IF_NOC_AXI_WUSER(16 downto 0) => S03_AXI_wuser(16 downto 0),
      IF_NOC_AXI_WVALID => S03_AXI_wvalid(0),
      IF_NOC_NPP_IN_NOC_CREDIT_RDY => '0',
      IF_NOC_NPP_IN_NOC_CREDIT_RETURN(7 downto 0) => NLW_S03_AXI_nmu_IF_NOC_NPP_IN_NOC_CREDIT_RETURN_UNCONNECTED(7 downto 0),
      IF_NOC_NPP_IN_NOC_FLIT(181 downto 0) => B"00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000",
      IF_NOC_NPP_IN_NOC_VALID(7 downto 0) => B"00000000",
      IF_NOC_NPP_OUT_NOC_CREDIT_RDY => NLW_S03_AXI_nmu_IF_NOC_NPP_OUT_NOC_CREDIT_RDY_UNCONNECTED,
      IF_NOC_NPP_OUT_NOC_CREDIT_RETURN(7 downto 0) => B"00000000",
      IF_NOC_NPP_OUT_NOC_FLIT(181 downto 0) => NLW_S03_AXI_nmu_IF_NOC_NPP_OUT_NOC_FLIT_UNCONNECTED(181 downto 0),
      IF_NOC_NPP_OUT_NOC_VALID(7 downto 0) => NLW_S03_AXI_nmu_IF_NOC_NPP_OUT_NOC_VALID_UNCONNECTED(7 downto 0),
      NMU => NLW_S03_AXI_nmu_NMU_UNCONNECTED,
      NMU_RD_DEST_MODE => const_0_dout(0),
      NMU_RD_USR_DST(11 downto 0) => B"000000000000",
      NMU_WR_DEST_MODE => const_0_dout(0),
      NMU_WR_USR_DST(11 downto 0) => B"000000000000",
      aclk => aclk4
    );
S04_AXI_nmu: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S04_AXI_nmu_0
     port map (
      AXI_IN => '0',
      IF_NOC_AXI_ARADDR(63 downto 0) => S04_AXI_araddr(63 downto 0),
      IF_NOC_AXI_ARBURST(1 downto 0) => S04_AXI_arburst(1 downto 0),
      IF_NOC_AXI_ARCACHE(3 downto 0) => S04_AXI_arcache(3 downto 0),
      IF_NOC_AXI_ARID(15 downto 0) => S04_AXI_arid(15 downto 0),
      IF_NOC_AXI_ARLEN(7 downto 0) => S04_AXI_arlen(7 downto 0),
      IF_NOC_AXI_ARLOCK(0) => S04_AXI_arlock(0),
      IF_NOC_AXI_ARPROT(2 downto 0) => S04_AXI_arprot(2 downto 0),
      IF_NOC_AXI_ARQOS(3 downto 0) => S04_AXI_arqos(3 downto 0),
      IF_NOC_AXI_ARREADY => S04_AXI_arready(0),
      IF_NOC_AXI_ARREGION(3 downto 0) => S04_AXI_arregion(3 downto 0),
      IF_NOC_AXI_ARSIZE(2 downto 0) => S04_AXI_arsize(2 downto 0),
      IF_NOC_AXI_ARUSER(17 downto 0) => S04_AXI_aruser(17 downto 0),
      IF_NOC_AXI_ARVALID => S04_AXI_arvalid(0),
      IF_NOC_AXI_AWADDR(63 downto 0) => S04_AXI_awaddr(63 downto 0),
      IF_NOC_AXI_AWBURST(1 downto 0) => S04_AXI_awburst(1 downto 0),
      IF_NOC_AXI_AWCACHE(3 downto 0) => S04_AXI_awcache(3 downto 0),
      IF_NOC_AXI_AWID(15 downto 0) => S04_AXI_awid(15 downto 0),
      IF_NOC_AXI_AWLEN(7 downto 0) => S04_AXI_awlen(7 downto 0),
      IF_NOC_AXI_AWLOCK(0) => S04_AXI_awlock(0),
      IF_NOC_AXI_AWPROT(2 downto 0) => S04_AXI_awprot(2 downto 0),
      IF_NOC_AXI_AWQOS(3 downto 0) => S04_AXI_awqos(3 downto 0),
      IF_NOC_AXI_AWREADY => S04_AXI_awready(0),
      IF_NOC_AXI_AWREGION(3 downto 0) => S04_AXI_awregion(3 downto 0),
      IF_NOC_AXI_AWSIZE(2 downto 0) => S04_AXI_awsize(2 downto 0),
      IF_NOC_AXI_AWUSER(17 downto 0) => S04_AXI_awuser(17 downto 0),
      IF_NOC_AXI_AWVALID => S04_AXI_awvalid(0),
      IF_NOC_AXI_BID(15 downto 0) => S04_AXI_bid(15 downto 0),
      IF_NOC_AXI_BREADY => S04_AXI_bready(0),
      IF_NOC_AXI_BRESP(1 downto 0) => S04_AXI_bresp(1 downto 0),
      IF_NOC_AXI_BVALID => S04_AXI_bvalid(0),
      IF_NOC_AXI_RDATA(127 downto 0) => S04_AXI_rdata(127 downto 0),
      IF_NOC_AXI_RID(15 downto 0) => S04_AXI_rid(15 downto 0),
      IF_NOC_AXI_RLAST(0) => S04_AXI_rlast(0),
      IF_NOC_AXI_RREADY => S04_AXI_rready(0),
      IF_NOC_AXI_RRESP(1 downto 0) => S04_AXI_rresp(1 downto 0),
      IF_NOC_AXI_RUSER(16 downto 0) => S04_AXI_ruser(16 downto 0),
      IF_NOC_AXI_RVALID => S04_AXI_rvalid(0),
      IF_NOC_AXI_WDATA(127 downto 0) => S04_AXI_wdata(127 downto 0),
      IF_NOC_AXI_WLAST(0) => S04_AXI_wlast(0),
      IF_NOC_AXI_WREADY => S04_AXI_wready(0),
      IF_NOC_AXI_WSTRB(15 downto 0) => S04_AXI_wstrb(15 downto 0),
      IF_NOC_AXI_WUSER(16 downto 0) => S04_AXI_wuser(16 downto 0),
      IF_NOC_AXI_WVALID => S04_AXI_wvalid(0),
      IF_NOC_NPP_IN_NOC_CREDIT_RDY => '0',
      IF_NOC_NPP_IN_NOC_CREDIT_RETURN(7 downto 0) => NLW_S04_AXI_nmu_IF_NOC_NPP_IN_NOC_CREDIT_RETURN_UNCONNECTED(7 downto 0),
      IF_NOC_NPP_IN_NOC_FLIT(181 downto 0) => B"00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000",
      IF_NOC_NPP_IN_NOC_VALID(7 downto 0) => B"00000000",
      IF_NOC_NPP_OUT_NOC_CREDIT_RDY => NLW_S04_AXI_nmu_IF_NOC_NPP_OUT_NOC_CREDIT_RDY_UNCONNECTED,
      IF_NOC_NPP_OUT_NOC_CREDIT_RETURN(7 downto 0) => B"00000000",
      IF_NOC_NPP_OUT_NOC_FLIT(181 downto 0) => NLW_S04_AXI_nmu_IF_NOC_NPP_OUT_NOC_FLIT_UNCONNECTED(181 downto 0),
      IF_NOC_NPP_OUT_NOC_VALID(7 downto 0) => NLW_S04_AXI_nmu_IF_NOC_NPP_OUT_NOC_VALID_UNCONNECTED(7 downto 0),
      NMU => NLW_S04_AXI_nmu_NMU_UNCONNECTED,
      NMU_RD_DEST_MODE => const_0_dout(0),
      NMU_RD_USR_DST(11 downto 0) => B"000000000000",
      NMU_WR_DEST_MODE => const_0_dout(0),
      NMU_WR_USR_DST(11 downto 0) => B"000000000000",
      aclk => aclk5
    );
S05_AXI_nmu: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S05_AXI_nmu_0
     port map (
      AXI_IN => '0',
      IF_NOC_AXI_ARADDR(63 downto 0) => S05_AXI_araddr(63 downto 0),
      IF_NOC_AXI_ARBURST(1 downto 0) => S05_AXI_arburst(1 downto 0),
      IF_NOC_AXI_ARCACHE(3 downto 0) => S05_AXI_arcache(3 downto 0),
      IF_NOC_AXI_ARID(15 downto 0) => S05_AXI_arid(15 downto 0),
      IF_NOC_AXI_ARLEN(7 downto 0) => S05_AXI_arlen(7 downto 0),
      IF_NOC_AXI_ARLOCK(0) => S05_AXI_arlock(0),
      IF_NOC_AXI_ARPROT(2 downto 0) => S05_AXI_arprot(2 downto 0),
      IF_NOC_AXI_ARQOS(3 downto 0) => S05_AXI_arqos(3 downto 0),
      IF_NOC_AXI_ARREADY => S05_AXI_arready(0),
      IF_NOC_AXI_ARREGION(3 downto 0) => S05_AXI_arregion(3 downto 0),
      IF_NOC_AXI_ARSIZE(2 downto 0) => S05_AXI_arsize(2 downto 0),
      IF_NOC_AXI_ARUSER(17 downto 0) => S05_AXI_aruser(17 downto 0),
      IF_NOC_AXI_ARVALID => S05_AXI_arvalid(0),
      IF_NOC_AXI_AWADDR(63 downto 0) => S05_AXI_awaddr(63 downto 0),
      IF_NOC_AXI_AWBURST(1 downto 0) => S05_AXI_awburst(1 downto 0),
      IF_NOC_AXI_AWCACHE(3 downto 0) => S05_AXI_awcache(3 downto 0),
      IF_NOC_AXI_AWID(15 downto 0) => S05_AXI_awid(15 downto 0),
      IF_NOC_AXI_AWLEN(7 downto 0) => S05_AXI_awlen(7 downto 0),
      IF_NOC_AXI_AWLOCK(0) => S05_AXI_awlock(0),
      IF_NOC_AXI_AWPROT(2 downto 0) => S05_AXI_awprot(2 downto 0),
      IF_NOC_AXI_AWQOS(3 downto 0) => S05_AXI_awqos(3 downto 0),
      IF_NOC_AXI_AWREADY => S05_AXI_awready(0),
      IF_NOC_AXI_AWREGION(3 downto 0) => S05_AXI_awregion(3 downto 0),
      IF_NOC_AXI_AWSIZE(2 downto 0) => S05_AXI_awsize(2 downto 0),
      IF_NOC_AXI_AWUSER(17 downto 0) => S05_AXI_awuser(17 downto 0),
      IF_NOC_AXI_AWVALID => S05_AXI_awvalid(0),
      IF_NOC_AXI_BID(15 downto 0) => S05_AXI_bid(15 downto 0),
      IF_NOC_AXI_BREADY => S05_AXI_bready(0),
      IF_NOC_AXI_BRESP(1 downto 0) => S05_AXI_bresp(1 downto 0),
      IF_NOC_AXI_BVALID => S05_AXI_bvalid(0),
      IF_NOC_AXI_RDATA(127 downto 0) => S05_AXI_rdata(127 downto 0),
      IF_NOC_AXI_RID(15 downto 0) => S05_AXI_rid(15 downto 0),
      IF_NOC_AXI_RLAST(0) => S05_AXI_rlast(0),
      IF_NOC_AXI_RREADY => S05_AXI_rready(0),
      IF_NOC_AXI_RRESP(1 downto 0) => S05_AXI_rresp(1 downto 0),
      IF_NOC_AXI_RUSER(16 downto 0) => S05_AXI_ruser(16 downto 0),
      IF_NOC_AXI_RVALID => S05_AXI_rvalid(0),
      IF_NOC_AXI_WDATA(127 downto 0) => S05_AXI_wdata(127 downto 0),
      IF_NOC_AXI_WLAST(0) => S05_AXI_wlast(0),
      IF_NOC_AXI_WREADY => S05_AXI_wready(0),
      IF_NOC_AXI_WSTRB(15 downto 0) => S05_AXI_wstrb(15 downto 0),
      IF_NOC_AXI_WUSER(16 downto 0) => S05_AXI_wuser(16 downto 0),
      IF_NOC_AXI_WVALID => S05_AXI_wvalid(0),
      IF_NOC_NPP_IN_NOC_CREDIT_RDY => '0',
      IF_NOC_NPP_IN_NOC_CREDIT_RETURN(7 downto 0) => NLW_S05_AXI_nmu_IF_NOC_NPP_IN_NOC_CREDIT_RETURN_UNCONNECTED(7 downto 0),
      IF_NOC_NPP_IN_NOC_FLIT(181 downto 0) => B"00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000",
      IF_NOC_NPP_IN_NOC_VALID(7 downto 0) => B"00000000",
      IF_NOC_NPP_OUT_NOC_CREDIT_RDY => NLW_S05_AXI_nmu_IF_NOC_NPP_OUT_NOC_CREDIT_RDY_UNCONNECTED,
      IF_NOC_NPP_OUT_NOC_CREDIT_RETURN(7 downto 0) => B"00000000",
      IF_NOC_NPP_OUT_NOC_FLIT(181 downto 0) => NLW_S05_AXI_nmu_IF_NOC_NPP_OUT_NOC_FLIT_UNCONNECTED(181 downto 0),
      IF_NOC_NPP_OUT_NOC_VALID(7 downto 0) => NLW_S05_AXI_nmu_IF_NOC_NPP_OUT_NOC_VALID_UNCONNECTED(7 downto 0),
      NMU => NLW_S05_AXI_nmu_NMU_UNCONNECTED,
      NMU_RD_DEST_MODE => const_0_dout(0),
      NMU_RD_USR_DST(11 downto 0) => B"000000000000",
      NMU_WR_DEST_MODE => const_0_dout(0),
      NMU_WR_USR_DST(11 downto 0) => B"000000000000",
      aclk => aclk6
    );
S06_AXI_rpu: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S06_AXI_rpu_0
     port map (
      AXI_IN => '0',
      IF_NOC_AXI_ARADDR(63 downto 0) => S06_AXI_araddr(63 downto 0),
      IF_NOC_AXI_ARBURST(1 downto 0) => S06_AXI_arburst(1 downto 0),
      IF_NOC_AXI_ARCACHE(3 downto 0) => S06_AXI_arcache(3 downto 0),
      IF_NOC_AXI_ARID(15 downto 0) => S06_AXI_arid(15 downto 0),
      IF_NOC_AXI_ARLEN(7 downto 0) => S06_AXI_arlen(7 downto 0),
      IF_NOC_AXI_ARLOCK(0) => S06_AXI_arlock(0),
      IF_NOC_AXI_ARPROT(2 downto 0) => S06_AXI_arprot(2 downto 0),
      IF_NOC_AXI_ARQOS(3 downto 0) => S06_AXI_arqos(3 downto 0),
      IF_NOC_AXI_ARREADY => S06_AXI_arready(0),
      IF_NOC_AXI_ARREGION(3 downto 0) => S06_AXI_arregion(3 downto 0),
      IF_NOC_AXI_ARSIZE(2 downto 0) => S06_AXI_arsize(2 downto 0),
      IF_NOC_AXI_ARUSER(17 downto 0) => S06_AXI_aruser(17 downto 0),
      IF_NOC_AXI_ARVALID => S06_AXI_arvalid(0),
      IF_NOC_AXI_AWADDR(63 downto 0) => S06_AXI_awaddr(63 downto 0),
      IF_NOC_AXI_AWBURST(1 downto 0) => S06_AXI_awburst(1 downto 0),
      IF_NOC_AXI_AWCACHE(3 downto 0) => S06_AXI_awcache(3 downto 0),
      IF_NOC_AXI_AWID(15 downto 0) => S06_AXI_awid(15 downto 0),
      IF_NOC_AXI_AWLEN(7 downto 0) => S06_AXI_awlen(7 downto 0),
      IF_NOC_AXI_AWLOCK(0) => S06_AXI_awlock(0),
      IF_NOC_AXI_AWPROT(2 downto 0) => S06_AXI_awprot(2 downto 0),
      IF_NOC_AXI_AWQOS(3 downto 0) => S06_AXI_awqos(3 downto 0),
      IF_NOC_AXI_AWREADY => S06_AXI_awready(0),
      IF_NOC_AXI_AWREGION(3 downto 0) => S06_AXI_awregion(3 downto 0),
      IF_NOC_AXI_AWSIZE(2 downto 0) => S06_AXI_awsize(2 downto 0),
      IF_NOC_AXI_AWUSER(17 downto 0) => S06_AXI_awuser(17 downto 0),
      IF_NOC_AXI_AWVALID => S06_AXI_awvalid(0),
      IF_NOC_AXI_BID(15 downto 0) => S06_AXI_bid(15 downto 0),
      IF_NOC_AXI_BREADY => S06_AXI_bready(0),
      IF_NOC_AXI_BRESP(1 downto 0) => S06_AXI_bresp(1 downto 0),
      IF_NOC_AXI_BVALID => S06_AXI_bvalid(0),
      IF_NOC_AXI_RDATA(127 downto 0) => S06_AXI_rdata(127 downto 0),
      IF_NOC_AXI_RID(15 downto 0) => S06_AXI_rid(15 downto 0),
      IF_NOC_AXI_RLAST(0) => S06_AXI_rlast(0),
      IF_NOC_AXI_RREADY => S06_AXI_rready(0),
      IF_NOC_AXI_RRESP(1 downto 0) => S06_AXI_rresp(1 downto 0),
      IF_NOC_AXI_RUSER(16 downto 0) => S06_AXI_ruser(16 downto 0),
      IF_NOC_AXI_RVALID => S06_AXI_rvalid(0),
      IF_NOC_AXI_WDATA(127 downto 0) => S06_AXI_wdata(127 downto 0),
      IF_NOC_AXI_WLAST(0) => S06_AXI_wlast(0),
      IF_NOC_AXI_WREADY => S06_AXI_wready(0),
      IF_NOC_AXI_WSTRB(15 downto 0) => S06_AXI_wstrb(15 downto 0),
      IF_NOC_AXI_WUSER(16 downto 0) => S06_AXI_wuser(16 downto 0),
      IF_NOC_AXI_WVALID => S06_AXI_wvalid(0),
      IF_NOC_NPP_IN_NOC_CREDIT_RDY => '0',
      IF_NOC_NPP_IN_NOC_CREDIT_RETURN(7 downto 0) => NLW_S06_AXI_rpu_IF_NOC_NPP_IN_NOC_CREDIT_RETURN_UNCONNECTED(7 downto 0),
      IF_NOC_NPP_IN_NOC_FLIT(181 downto 0) => B"00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000",
      IF_NOC_NPP_IN_NOC_VALID(7 downto 0) => B"00000000",
      IF_NOC_NPP_OUT_NOC_CREDIT_RDY => NLW_S06_AXI_rpu_IF_NOC_NPP_OUT_NOC_CREDIT_RDY_UNCONNECTED,
      IF_NOC_NPP_OUT_NOC_CREDIT_RETURN(7 downto 0) => B"00000000",
      IF_NOC_NPP_OUT_NOC_FLIT(181 downto 0) => NLW_S06_AXI_rpu_IF_NOC_NPP_OUT_NOC_FLIT_UNCONNECTED(181 downto 0),
      IF_NOC_NPP_OUT_NOC_VALID(7 downto 0) => NLW_S06_AXI_rpu_IF_NOC_NPP_OUT_NOC_VALID_UNCONNECTED(7 downto 0),
      NMU => NLW_S06_AXI_rpu_NMU_UNCONNECTED,
      NMU_RD_DEST_MODE => const_0_dout(0),
      NMU_RD_USR_DST(11 downto 0) => B"000000000000",
      NMU_WR_DEST_MODE => const_0_dout(0),
      NMU_WR_USR_DST(11 downto 0) => B"000000000000",
      aclk => aclk7
    );
S07_AXI_nmu: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_S07_AXI_nmu_0
     port map (
      AXI_IN => '0',
      IF_NOC_AXI_ARADDR(63 downto 0) => S07_AXI_araddr(63 downto 0),
      IF_NOC_AXI_ARBURST(1 downto 0) => S07_AXI_arburst(1 downto 0),
      IF_NOC_AXI_ARCACHE(3 downto 0) => S07_AXI_arcache(3 downto 0),
      IF_NOC_AXI_ARID(15 downto 0) => S07_AXI_arid(15 downto 0),
      IF_NOC_AXI_ARLEN(7 downto 0) => S07_AXI_arlen(7 downto 0),
      IF_NOC_AXI_ARLOCK(0) => S07_AXI_arlock(0),
      IF_NOC_AXI_ARPROT(2 downto 0) => S07_AXI_arprot(2 downto 0),
      IF_NOC_AXI_ARQOS(3 downto 0) => S07_AXI_arqos(3 downto 0),
      IF_NOC_AXI_ARREADY => S07_AXI_arready(0),
      IF_NOC_AXI_ARREGION(3 downto 0) => S07_AXI_arregion(3 downto 0),
      IF_NOC_AXI_ARSIZE(2 downto 0) => S07_AXI_arsize(2 downto 0),
      IF_NOC_AXI_ARUSER(17 downto 0) => S07_AXI_aruser(17 downto 0),
      IF_NOC_AXI_ARVALID => S07_AXI_arvalid(0),
      IF_NOC_AXI_AWADDR(63 downto 0) => S07_AXI_awaddr(63 downto 0),
      IF_NOC_AXI_AWBURST(1 downto 0) => S07_AXI_awburst(1 downto 0),
      IF_NOC_AXI_AWCACHE(3 downto 0) => S07_AXI_awcache(3 downto 0),
      IF_NOC_AXI_AWID(15 downto 0) => S07_AXI_awid(15 downto 0),
      IF_NOC_AXI_AWLEN(7 downto 0) => S07_AXI_awlen(7 downto 0),
      IF_NOC_AXI_AWLOCK(0) => S07_AXI_awlock(0),
      IF_NOC_AXI_AWPROT(2 downto 0) => S07_AXI_awprot(2 downto 0),
      IF_NOC_AXI_AWQOS(3 downto 0) => S07_AXI_awqos(3 downto 0),
      IF_NOC_AXI_AWREADY => S07_AXI_awready(0),
      IF_NOC_AXI_AWREGION(3 downto 0) => S07_AXI_awregion(3 downto 0),
      IF_NOC_AXI_AWSIZE(2 downto 0) => S07_AXI_awsize(2 downto 0),
      IF_NOC_AXI_AWUSER(17 downto 0) => S07_AXI_awuser(17 downto 0),
      IF_NOC_AXI_AWVALID => S07_AXI_awvalid(0),
      IF_NOC_AXI_BID(15 downto 0) => S07_AXI_bid(15 downto 0),
      IF_NOC_AXI_BREADY => S07_AXI_bready(0),
      IF_NOC_AXI_BRESP(1 downto 0) => S07_AXI_bresp(1 downto 0),
      IF_NOC_AXI_BUSER(15 downto 0) => S07_AXI_buser(15 downto 0),
      IF_NOC_AXI_BVALID => S07_AXI_bvalid(0),
      IF_NOC_AXI_RDATA(127 downto 0) => S07_AXI_rdata(127 downto 0),
      IF_NOC_AXI_RID(15 downto 0) => S07_AXI_rid(15 downto 0),
      IF_NOC_AXI_RLAST(0) => S07_AXI_rlast(0),
      IF_NOC_AXI_RREADY => S07_AXI_rready(0),
      IF_NOC_AXI_RRESP(1 downto 0) => S07_AXI_rresp(1 downto 0),
      IF_NOC_AXI_RUSER(16 downto 0) => S07_AXI_ruser(16 downto 0),
      IF_NOC_AXI_RVALID => S07_AXI_rvalid(0),
      IF_NOC_AXI_WDATA(127 downto 0) => S07_AXI_wdata(127 downto 0),
      IF_NOC_AXI_WLAST(0) => S07_AXI_wlast(0),
      IF_NOC_AXI_WREADY => S07_AXI_wready(0),
      IF_NOC_AXI_WSTRB(15 downto 0) => S07_AXI_wstrb(15 downto 0),
      IF_NOC_AXI_WUSER(16 downto 0) => S07_AXI_wuser(16 downto 0),
      IF_NOC_AXI_WVALID => S07_AXI_wvalid(0),
      IF_NOC_NPP_IN_NOC_CREDIT_RDY => '0',
      IF_NOC_NPP_IN_NOC_CREDIT_RETURN(7 downto 0) => NLW_S07_AXI_nmu_IF_NOC_NPP_IN_NOC_CREDIT_RETURN_UNCONNECTED(7 downto 0),
      IF_NOC_NPP_IN_NOC_FLIT(181 downto 0) => B"00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000",
      IF_NOC_NPP_IN_NOC_VALID(7 downto 0) => B"00000000",
      IF_NOC_NPP_OUT_NOC_CREDIT_RDY => NLW_S07_AXI_nmu_IF_NOC_NPP_OUT_NOC_CREDIT_RDY_UNCONNECTED,
      IF_NOC_NPP_OUT_NOC_CREDIT_RETURN(7 downto 0) => B"00000000",
      IF_NOC_NPP_OUT_NOC_FLIT(181 downto 0) => NLW_S07_AXI_nmu_IF_NOC_NPP_OUT_NOC_FLIT_UNCONNECTED(181 downto 0),
      IF_NOC_NPP_OUT_NOC_VALID(7 downto 0) => NLW_S07_AXI_nmu_IF_NOC_NPP_OUT_NOC_VALID_UNCONNECTED(7 downto 0),
      NMU => NLW_S07_AXI_nmu_NMU_UNCONNECTED,
      NMU_RD_DEST_MODE => const_0_dout(0),
      NMU_RD_USR_DST(11 downto 0) => B"000000000000",
      NMU_WR_DEST_MODE => const_0_dout(0),
      NMU_WR_USR_DST(11 downto 0) => B"000000000000",
      aclk => aclk8
    );
const_0: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758_const_0_0
     port map (
      dout(0) => const_0_dout(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  port (
    S00_AXI_awaddr : in STD_LOGIC_VECTOR ( 63 downto 0 );
    S00_AXI_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S00_AXI_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_awregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_awvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_awready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_wdata : in STD_LOGIC_VECTOR ( 127 downto 0 );
    S00_AXI_wstrb : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S00_AXI_wlast : in STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_wvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_wready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_bvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_bready : in STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_araddr : in STD_LOGIC_VECTOR ( 63 downto 0 );
    S00_AXI_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S00_AXI_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S00_AXI_arregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S00_AXI_arvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_arready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_rdata : out STD_LOGIC_VECTOR ( 127 downto 0 );
    S00_AXI_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S00_AXI_rlast : out STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_rvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    S00_AXI_rready : in STD_LOGIC_VECTOR ( 0 to 0 );
    S01_AXI_awaddr : in STD_LOGIC_VECTOR ( 63 downto 0 );
    S01_AXI_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S01_AXI_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S01_AXI_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S01_AXI_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S01_AXI_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S01_AXI_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S01_AXI_awregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S01_AXI_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S01_AXI_awvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S01_AXI_awready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S01_AXI_wdata : in STD_LOGIC_VECTOR ( 127 downto 0 );
    S01_AXI_wstrb : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S01_AXI_wlast : in STD_LOGIC_VECTOR ( 0 to 0 );
    S01_AXI_wvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S01_AXI_wready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S01_AXI_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S01_AXI_bvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    S01_AXI_bready : in STD_LOGIC_VECTOR ( 0 to 0 );
    S01_AXI_araddr : in STD_LOGIC_VECTOR ( 63 downto 0 );
    S01_AXI_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S01_AXI_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S01_AXI_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S01_AXI_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S01_AXI_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S01_AXI_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S01_AXI_arregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S01_AXI_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S01_AXI_arvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S01_AXI_arready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S01_AXI_rdata : out STD_LOGIC_VECTOR ( 127 downto 0 );
    S01_AXI_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S01_AXI_rlast : out STD_LOGIC_VECTOR ( 0 to 0 );
    S01_AXI_rvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    S01_AXI_rready : in STD_LOGIC_VECTOR ( 0 to 0 );
    S02_AXI_awaddr : in STD_LOGIC_VECTOR ( 63 downto 0 );
    S02_AXI_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S02_AXI_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S02_AXI_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S02_AXI_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S02_AXI_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S02_AXI_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S02_AXI_awregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S02_AXI_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S02_AXI_awvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S02_AXI_awready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S02_AXI_wdata : in STD_LOGIC_VECTOR ( 127 downto 0 );
    S02_AXI_wstrb : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S02_AXI_wlast : in STD_LOGIC_VECTOR ( 0 to 0 );
    S02_AXI_wvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S02_AXI_wready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S02_AXI_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S02_AXI_bvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    S02_AXI_bready : in STD_LOGIC_VECTOR ( 0 to 0 );
    S02_AXI_araddr : in STD_LOGIC_VECTOR ( 63 downto 0 );
    S02_AXI_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S02_AXI_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S02_AXI_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S02_AXI_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S02_AXI_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S02_AXI_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S02_AXI_arregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S02_AXI_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S02_AXI_arvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S02_AXI_arready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S02_AXI_rdata : out STD_LOGIC_VECTOR ( 127 downto 0 );
    S02_AXI_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S02_AXI_rlast : out STD_LOGIC_VECTOR ( 0 to 0 );
    S02_AXI_rvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    S02_AXI_rready : in STD_LOGIC_VECTOR ( 0 to 0 );
    S03_AXI_awaddr : in STD_LOGIC_VECTOR ( 63 downto 0 );
    S03_AXI_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S03_AXI_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S03_AXI_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S03_AXI_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S03_AXI_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S03_AXI_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S03_AXI_awregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S03_AXI_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S03_AXI_awvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S03_AXI_awready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S03_AXI_wdata : in STD_LOGIC_VECTOR ( 127 downto 0 );
    S03_AXI_wstrb : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S03_AXI_wlast : in STD_LOGIC_VECTOR ( 0 to 0 );
    S03_AXI_wvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S03_AXI_wready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S03_AXI_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S03_AXI_bvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    S03_AXI_bready : in STD_LOGIC_VECTOR ( 0 to 0 );
    S03_AXI_araddr : in STD_LOGIC_VECTOR ( 63 downto 0 );
    S03_AXI_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S03_AXI_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S03_AXI_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S03_AXI_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S03_AXI_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S03_AXI_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S03_AXI_arregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S03_AXI_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S03_AXI_arvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S03_AXI_arready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S03_AXI_rdata : out STD_LOGIC_VECTOR ( 127 downto 0 );
    S03_AXI_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S03_AXI_rlast : out STD_LOGIC_VECTOR ( 0 to 0 );
    S03_AXI_rvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    S03_AXI_rready : in STD_LOGIC_VECTOR ( 0 to 0 );
    S04_AXI_awaddr : in STD_LOGIC_VECTOR ( 63 downto 0 );
    S04_AXI_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S04_AXI_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S04_AXI_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S04_AXI_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S04_AXI_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S04_AXI_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S04_AXI_awregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S04_AXI_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S04_AXI_awvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S04_AXI_awready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S04_AXI_wdata : in STD_LOGIC_VECTOR ( 127 downto 0 );
    S04_AXI_wstrb : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S04_AXI_wlast : in STD_LOGIC_VECTOR ( 0 to 0 );
    S04_AXI_wvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S04_AXI_wready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S04_AXI_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S04_AXI_bvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    S04_AXI_bready : in STD_LOGIC_VECTOR ( 0 to 0 );
    S04_AXI_araddr : in STD_LOGIC_VECTOR ( 63 downto 0 );
    S04_AXI_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S04_AXI_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S04_AXI_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S04_AXI_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S04_AXI_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S04_AXI_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S04_AXI_arregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S04_AXI_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S04_AXI_arvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S04_AXI_arready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S04_AXI_rdata : out STD_LOGIC_VECTOR ( 127 downto 0 );
    S04_AXI_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S04_AXI_rlast : out STD_LOGIC_VECTOR ( 0 to 0 );
    S04_AXI_rvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    S04_AXI_rready : in STD_LOGIC_VECTOR ( 0 to 0 );
    S05_AXI_awaddr : in STD_LOGIC_VECTOR ( 63 downto 0 );
    S05_AXI_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S05_AXI_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S05_AXI_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S05_AXI_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S05_AXI_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S05_AXI_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S05_AXI_awregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S05_AXI_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S05_AXI_awvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S05_AXI_awready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S05_AXI_wdata : in STD_LOGIC_VECTOR ( 127 downto 0 );
    S05_AXI_wstrb : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S05_AXI_wlast : in STD_LOGIC_VECTOR ( 0 to 0 );
    S05_AXI_wvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S05_AXI_wready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S05_AXI_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S05_AXI_bvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    S05_AXI_bready : in STD_LOGIC_VECTOR ( 0 to 0 );
    S05_AXI_araddr : in STD_LOGIC_VECTOR ( 63 downto 0 );
    S05_AXI_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S05_AXI_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S05_AXI_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S05_AXI_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S05_AXI_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S05_AXI_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S05_AXI_arregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S05_AXI_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S05_AXI_arvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S05_AXI_arready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S05_AXI_rdata : out STD_LOGIC_VECTOR ( 127 downto 0 );
    S05_AXI_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S05_AXI_rlast : out STD_LOGIC_VECTOR ( 0 to 0 );
    S05_AXI_rvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    S05_AXI_rready : in STD_LOGIC_VECTOR ( 0 to 0 );
    S06_AXI_awaddr : in STD_LOGIC_VECTOR ( 63 downto 0 );
    S06_AXI_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S06_AXI_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S06_AXI_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S06_AXI_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S06_AXI_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S06_AXI_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S06_AXI_awregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S06_AXI_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S06_AXI_awvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S06_AXI_awready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S06_AXI_wdata : in STD_LOGIC_VECTOR ( 127 downto 0 );
    S06_AXI_wstrb : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S06_AXI_wlast : in STD_LOGIC_VECTOR ( 0 to 0 );
    S06_AXI_wvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S06_AXI_wready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S06_AXI_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S06_AXI_bvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    S06_AXI_bready : in STD_LOGIC_VECTOR ( 0 to 0 );
    S06_AXI_araddr : in STD_LOGIC_VECTOR ( 63 downto 0 );
    S06_AXI_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S06_AXI_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S06_AXI_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S06_AXI_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S06_AXI_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S06_AXI_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S06_AXI_arregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S06_AXI_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S06_AXI_arvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S06_AXI_arready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S06_AXI_rdata : out STD_LOGIC_VECTOR ( 127 downto 0 );
    S06_AXI_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S06_AXI_rlast : out STD_LOGIC_VECTOR ( 0 to 0 );
    S06_AXI_rvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    S06_AXI_rready : in STD_LOGIC_VECTOR ( 0 to 0 );
    S07_AXI_awaddr : in STD_LOGIC_VECTOR ( 63 downto 0 );
    S07_AXI_awlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S07_AXI_awsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S07_AXI_awburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S07_AXI_awlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S07_AXI_awcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S07_AXI_awprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S07_AXI_awregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S07_AXI_awqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S07_AXI_awvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S07_AXI_awready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S07_AXI_wdata : in STD_LOGIC_VECTOR ( 127 downto 0 );
    S07_AXI_wstrb : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S07_AXI_wlast : in STD_LOGIC_VECTOR ( 0 to 0 );
    S07_AXI_wvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S07_AXI_wready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S07_AXI_bresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S07_AXI_bvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    S07_AXI_bready : in STD_LOGIC_VECTOR ( 0 to 0 );
    S07_AXI_araddr : in STD_LOGIC_VECTOR ( 63 downto 0 );
    S07_AXI_arlen : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S07_AXI_arsize : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S07_AXI_arburst : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S07_AXI_arlock : in STD_LOGIC_VECTOR ( 0 to 0 );
    S07_AXI_arcache : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S07_AXI_arprot : in STD_LOGIC_VECTOR ( 2 downto 0 );
    S07_AXI_arregion : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S07_AXI_arqos : in STD_LOGIC_VECTOR ( 3 downto 0 );
    S07_AXI_arvalid : in STD_LOGIC_VECTOR ( 0 to 0 );
    S07_AXI_arready : out STD_LOGIC_VECTOR ( 0 to 0 );
    S07_AXI_rdata : out STD_LOGIC_VECTOR ( 127 downto 0 );
    S07_AXI_rresp : out STD_LOGIC_VECTOR ( 1 downto 0 );
    S07_AXI_rlast : out STD_LOGIC_VECTOR ( 0 to 0 );
    S07_AXI_rvalid : out STD_LOGIC_VECTOR ( 0 to 0 );
    S07_AXI_rready : in STD_LOGIC_VECTOR ( 0 to 0 );
    M00_INI_internoc : out STD_LOGIC_VECTOR ( 0 to 0 );
    M01_INI_internoc : out STD_LOGIC_VECTOR ( 0 to 0 );
    aclk0 : in STD_LOGIC;
    aclk1 : in STD_LOGIC;
    aclk2 : in STD_LOGIC;
    aclk3 : in STD_LOGIC;
    aclk4 : in STD_LOGIC;
    aclk5 : in STD_LOGIC;
    aclk6 : in STD_LOGIC;
    aclk7 : in STD_LOGIC;
    aclk8 : in STD_LOGIC;
    S07_AXI_arid : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S07_AXI_aruser : in STD_LOGIC_VECTOR ( 17 downto 0 );
    S07_AXI_awid : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S07_AXI_awuser : in STD_LOGIC_VECTOR ( 17 downto 0 );
    S07_AXI_bid : out STD_LOGIC_VECTOR ( 15 downto 0 );
    S07_AXI_buser : out STD_LOGIC_VECTOR ( 15 downto 0 );
    S07_AXI_rid : out STD_LOGIC_VECTOR ( 15 downto 0 );
    S07_AXI_ruser : out STD_LOGIC_VECTOR ( 16 downto 0 );
    S07_AXI_wuser : in STD_LOGIC_VECTOR ( 16 downto 0 );
    S06_AXI_arid : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S06_AXI_aruser : in STD_LOGIC_VECTOR ( 17 downto 0 );
    S06_AXI_awid : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S06_AXI_awuser : in STD_LOGIC_VECTOR ( 17 downto 0 );
    S06_AXI_bid : out STD_LOGIC_VECTOR ( 15 downto 0 );
    S06_AXI_rid : out STD_LOGIC_VECTOR ( 15 downto 0 );
    S06_AXI_ruser : out STD_LOGIC_VECTOR ( 16 downto 0 );
    S06_AXI_wuser : in STD_LOGIC_VECTOR ( 16 downto 0 );
    S01_AXI_arid : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S01_AXI_aruser : in STD_LOGIC_VECTOR ( 17 downto 0 );
    S01_AXI_awid : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S01_AXI_awuser : in STD_LOGIC_VECTOR ( 17 downto 0 );
    S01_AXI_bid : out STD_LOGIC_VECTOR ( 15 downto 0 );
    S01_AXI_rid : out STD_LOGIC_VECTOR ( 15 downto 0 );
    S01_AXI_ruser : out STD_LOGIC_VECTOR ( 16 downto 0 );
    S01_AXI_wuser : in STD_LOGIC_VECTOR ( 16 downto 0 );
    S03_AXI_arid : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S03_AXI_aruser : in STD_LOGIC_VECTOR ( 17 downto 0 );
    S03_AXI_awid : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S03_AXI_awuser : in STD_LOGIC_VECTOR ( 17 downto 0 );
    S03_AXI_bid : out STD_LOGIC_VECTOR ( 15 downto 0 );
    S03_AXI_rid : out STD_LOGIC_VECTOR ( 15 downto 0 );
    S03_AXI_ruser : out STD_LOGIC_VECTOR ( 16 downto 0 );
    S03_AXI_wuser : in STD_LOGIC_VECTOR ( 16 downto 0 );
    S05_AXI_arid : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S05_AXI_aruser : in STD_LOGIC_VECTOR ( 17 downto 0 );
    S05_AXI_awid : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S05_AXI_awuser : in STD_LOGIC_VECTOR ( 17 downto 0 );
    S05_AXI_bid : out STD_LOGIC_VECTOR ( 15 downto 0 );
    S05_AXI_rid : out STD_LOGIC_VECTOR ( 15 downto 0 );
    S05_AXI_ruser : out STD_LOGIC_VECTOR ( 16 downto 0 );
    S05_AXI_wuser : in STD_LOGIC_VECTOR ( 16 downto 0 );
    S00_AXI_arid : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S00_AXI_aruser : in STD_LOGIC_VECTOR ( 17 downto 0 );
    S00_AXI_awid : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S00_AXI_awuser : in STD_LOGIC_VECTOR ( 17 downto 0 );
    S00_AXI_bid : out STD_LOGIC_VECTOR ( 15 downto 0 );
    S00_AXI_rid : out STD_LOGIC_VECTOR ( 15 downto 0 );
    S00_AXI_ruser : out STD_LOGIC_VECTOR ( 16 downto 0 );
    S00_AXI_wuser : in STD_LOGIC_VECTOR ( 16 downto 0 );
    S02_AXI_arid : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S02_AXI_aruser : in STD_LOGIC_VECTOR ( 17 downto 0 );
    S02_AXI_awid : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S02_AXI_awuser : in STD_LOGIC_VECTOR ( 17 downto 0 );
    S02_AXI_bid : out STD_LOGIC_VECTOR ( 15 downto 0 );
    S02_AXI_rid : out STD_LOGIC_VECTOR ( 15 downto 0 );
    S02_AXI_ruser : out STD_LOGIC_VECTOR ( 16 downto 0 );
    S02_AXI_wuser : in STD_LOGIC_VECTOR ( 16 downto 0 );
    S04_AXI_arid : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S04_AXI_aruser : in STD_LOGIC_VECTOR ( 17 downto 0 );
    S04_AXI_awid : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S04_AXI_awuser : in STD_LOGIC_VECTOR ( 17 downto 0 );
    S04_AXI_bid : out STD_LOGIC_VECTOR ( 15 downto 0 );
    S04_AXI_rid : out STD_LOGIC_VECTOR ( 15 downto 0 );
    S04_AXI_ruser : out STD_LOGIC_VECTOR ( 16 downto 0 );
    S04_AXI_wuser : in STD_LOGIC_VECTOR ( 16 downto 0 )
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "bd_system_cips_noc_0,bd_d758,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "yes";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "bd_d758,Vivado 2026.1";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  attribute HW_HANDOFF : string;
  attribute HW_HANDOFF of inst : label is "bd_system_cips_noc_0.hwdef";
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of aclk0 : signal is "xilinx.com:signal:clock:1.0 CLK.aclk0 CLK";
  attribute X_INTERFACE_MODE : string;
  attribute X_INTERFACE_MODE of aclk0 : signal is "slave";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of aclk0 : signal is "XIL_INTERFACENAME CLK.aclk0, FREQ_HZ 99999000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_5612_pspmc_0_0_pl0_ref_clk, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of aclk1 : signal is "xilinx.com:signal:clock:1.0 CLK.aclk1 CLK";
  attribute X_INTERFACE_MODE of aclk1 : signal is "slave";
  attribute X_INTERFACE_PARAMETER of aclk1 : signal is "XIL_INTERFACENAME CLK.aclk1, FREQ_HZ 749992493, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_5612_pspmc_0_0_fpd_cci_noc_axi0_clk, ASSOCIATED_BUSIF S00_AXI, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of aclk2 : signal is "xilinx.com:signal:clock:1.0 CLK.aclk2 CLK";
  attribute X_INTERFACE_MODE of aclk2 : signal is "slave";
  attribute X_INTERFACE_PARAMETER of aclk2 : signal is "XIL_INTERFACENAME CLK.aclk2, FREQ_HZ 749992493, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_5612_pspmc_0_0_fpd_cci_noc_axi1_clk, ASSOCIATED_BUSIF S01_AXI, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of aclk3 : signal is "xilinx.com:signal:clock:1.0 CLK.aclk3 CLK";
  attribute X_INTERFACE_MODE of aclk3 : signal is "slave";
  attribute X_INTERFACE_PARAMETER of aclk3 : signal is "XIL_INTERFACENAME CLK.aclk3, FREQ_HZ 749992493, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_5612_pspmc_0_0_fpd_cci_noc_axi2_clk, ASSOCIATED_BUSIF S02_AXI, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of aclk4 : signal is "xilinx.com:signal:clock:1.0 CLK.aclk4 CLK";
  attribute X_INTERFACE_MODE of aclk4 : signal is "slave";
  attribute X_INTERFACE_PARAMETER of aclk4 : signal is "XIL_INTERFACENAME CLK.aclk4, FREQ_HZ 749992493, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_5612_pspmc_0_0_fpd_cci_noc_axi3_clk, ASSOCIATED_BUSIF S03_AXI, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of aclk5 : signal is "xilinx.com:signal:clock:1.0 CLK.aclk5 CLK";
  attribute X_INTERFACE_MODE of aclk5 : signal is "slave";
  attribute X_INTERFACE_PARAMETER of aclk5 : signal is "XIL_INTERFACENAME CLK.aclk5, FREQ_HZ 749992493, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_5612_pspmc_0_0_fpd_axi_noc_axi0_clk, ASSOCIATED_BUSIF S04_AXI, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of aclk6 : signal is "xilinx.com:signal:clock:1.0 CLK.aclk6 CLK";
  attribute X_INTERFACE_MODE of aclk6 : signal is "slave";
  attribute X_INTERFACE_PARAMETER of aclk6 : signal is "XIL_INTERFACENAME CLK.aclk6, FREQ_HZ 749992493, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_5612_pspmc_0_0_fpd_axi_noc_axi1_clk, ASSOCIATED_BUSIF S05_AXI, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of aclk7 : signal is "xilinx.com:signal:clock:1.0 CLK.aclk7 CLK";
  attribute X_INTERFACE_MODE of aclk7 : signal is "slave";
  attribute X_INTERFACE_PARAMETER of aclk7 : signal is "XIL_INTERFACENAME CLK.aclk7, FREQ_HZ 599994019, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_5612_pspmc_0_0_lpd_axi_noc_clk, ASSOCIATED_BUSIF S06_AXI, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of aclk8 : signal is "xilinx.com:signal:clock:1.0 CLK.aclk8 CLK";
  attribute X_INTERFACE_MODE of aclk8 : signal is "slave";
  attribute X_INTERFACE_PARAMETER of aclk8 : signal is "XIL_INTERFACENAME CLK.aclk8, FREQ_HZ 400000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_5612_pspmc_0_0_pmc_axi_noc_axi0_clk, ASSOCIATED_BUSIF S07_AXI, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of M00_INI_internoc : signal is "xilinx.com:interface:inimm:1.0 M00_INI INTERNOC";
  attribute X_INTERFACE_MODE of M00_INI_internoc : signal is "master";
  attribute X_INTERFACE_PARAMETER of M00_INI_internoc : signal is "XIL_INTERFACENAME M00_INI, ADDR_WIDTH 64, INI_STRATEGY auto, COMPUTED_STRATEGY load, WRITE_BUFFER_SIZE 80, NOC_ID -1, MY_CATEGORY pl";
  attribute X_INTERFACE_INFO of M01_INI_internoc : signal is "xilinx.com:interface:inimm:1.0 M01_INI INTERNOC";
  attribute X_INTERFACE_MODE of M01_INI_internoc : signal is "master";
  attribute X_INTERFACE_PARAMETER of M01_INI_internoc : signal is "XIL_INTERFACENAME M01_INI, ADDR_WIDTH 64, INI_STRATEGY auto, COMPUTED_STRATEGY load, WRITE_BUFFER_SIZE 80, NOC_ID -1, MY_CATEGORY pl";
  attribute X_INTERFACE_INFO of S00_AXI_araddr : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARADDR";
  attribute X_INTERFACE_INFO of S00_AXI_arburst : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARBURST";
  attribute X_INTERFACE_INFO of S00_AXI_arcache : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARCACHE";
  attribute X_INTERFACE_INFO of S00_AXI_arid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARID";
  attribute X_INTERFACE_INFO of S00_AXI_arlen : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARLEN";
  attribute X_INTERFACE_INFO of S00_AXI_arlock : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARLOCK";
  attribute X_INTERFACE_INFO of S00_AXI_arprot : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARPROT";
  attribute X_INTERFACE_INFO of S00_AXI_arqos : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARQOS";
  attribute X_INTERFACE_INFO of S00_AXI_arready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARREADY";
  attribute X_INTERFACE_INFO of S00_AXI_arregion : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARREGION";
  attribute X_INTERFACE_INFO of S00_AXI_arsize : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARSIZE";
  attribute X_INTERFACE_INFO of S00_AXI_aruser : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARUSER";
  attribute X_INTERFACE_INFO of S00_AXI_arvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI ARVALID";
  attribute X_INTERFACE_INFO of S00_AXI_awaddr : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWADDR";
  attribute X_INTERFACE_MODE of S00_AXI_awaddr : signal is "slave";
  attribute X_INTERFACE_PARAMETER of S00_AXI_awaddr : signal is "XIL_INTERFACENAME S00_AXI, DATA_WIDTH 128, PROTOCOL AXI4, FREQ_HZ 749992493, ID_WIDTH 16, ADDR_WIDTH 64, AWUSER_WIDTH 18, ARUSER_WIDTH 18, WUSER_WIDTH 17, RUSER_WIDTH 17, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 1, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 1, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 1, NUM_READ_OUTSTANDING 64, NUM_WRITE_OUTSTANDING 64, MAX_BURST_LENGTH 256, PHASE 0.0, CLK_DOMAIN bd_5612_pspmc_0_0_fpd_cci_noc_axi0_clk, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0, R_TRAFFIC_CLASS BEST_EFFORT, W_TRAFFIC_CLASS BEST_EFFORT, R_LATENCY 300, R_RATE_LIMITER 10, W_RATE_LIMITER 10, R_MAX_BURST_LENGTH 256, W_MAX_BURST_LENGTH 256, PHYSICAL_LOC NOC_NMU128_X0Y6, CONNECTIONS M01_INI {read_bw {128} write_bw {128}} M00_INI {read_bw {128} write_bw {128}}, WRITE_BUFFER_SIZE 80, MY_CATEGORY noc, CATEGORY ps_cci";
  attribute X_INTERFACE_INFO of S00_AXI_awburst : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWBURST";
  attribute X_INTERFACE_INFO of S00_AXI_awcache : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWCACHE";
  attribute X_INTERFACE_INFO of S00_AXI_awid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWID";
  attribute X_INTERFACE_INFO of S00_AXI_awlen : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWLEN";
  attribute X_INTERFACE_INFO of S00_AXI_awlock : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWLOCK";
  attribute X_INTERFACE_INFO of S00_AXI_awprot : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWPROT";
  attribute X_INTERFACE_INFO of S00_AXI_awqos : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWQOS";
  attribute X_INTERFACE_INFO of S00_AXI_awready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWREADY";
  attribute X_INTERFACE_INFO of S00_AXI_awregion : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWREGION";
  attribute X_INTERFACE_INFO of S00_AXI_awsize : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWSIZE";
  attribute X_INTERFACE_INFO of S00_AXI_awuser : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWUSER";
  attribute X_INTERFACE_INFO of S00_AXI_awvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI AWVALID";
  attribute X_INTERFACE_INFO of S00_AXI_bid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI BID";
  attribute X_INTERFACE_INFO of S00_AXI_bready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI BREADY";
  attribute X_INTERFACE_INFO of S00_AXI_bresp : signal is "xilinx.com:interface:aximm:1.0 S00_AXI BRESP";
  attribute X_INTERFACE_INFO of S00_AXI_bvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI BVALID";
  attribute X_INTERFACE_INFO of S00_AXI_rdata : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RDATA";
  attribute X_INTERFACE_INFO of S00_AXI_rid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RID";
  attribute X_INTERFACE_INFO of S00_AXI_rlast : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RLAST";
  attribute X_INTERFACE_INFO of S00_AXI_rready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RREADY";
  attribute X_INTERFACE_INFO of S00_AXI_rresp : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RRESP";
  attribute X_INTERFACE_INFO of S00_AXI_ruser : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RUSER";
  attribute X_INTERFACE_INFO of S00_AXI_rvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI RVALID";
  attribute X_INTERFACE_INFO of S00_AXI_wdata : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WDATA";
  attribute X_INTERFACE_INFO of S00_AXI_wlast : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WLAST";
  attribute X_INTERFACE_INFO of S00_AXI_wready : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WREADY";
  attribute X_INTERFACE_INFO of S00_AXI_wstrb : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WSTRB";
  attribute X_INTERFACE_INFO of S00_AXI_wuser : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WUSER";
  attribute X_INTERFACE_INFO of S00_AXI_wvalid : signal is "xilinx.com:interface:aximm:1.0 S00_AXI WVALID";
  attribute X_INTERFACE_INFO of S01_AXI_araddr : signal is "xilinx.com:interface:aximm:1.0 S01_AXI ARADDR";
  attribute X_INTERFACE_INFO of S01_AXI_arburst : signal is "xilinx.com:interface:aximm:1.0 S01_AXI ARBURST";
  attribute X_INTERFACE_INFO of S01_AXI_arcache : signal is "xilinx.com:interface:aximm:1.0 S01_AXI ARCACHE";
  attribute X_INTERFACE_INFO of S01_AXI_arid : signal is "xilinx.com:interface:aximm:1.0 S01_AXI ARID";
  attribute X_INTERFACE_INFO of S01_AXI_arlen : signal is "xilinx.com:interface:aximm:1.0 S01_AXI ARLEN";
  attribute X_INTERFACE_INFO of S01_AXI_arlock : signal is "xilinx.com:interface:aximm:1.0 S01_AXI ARLOCK";
  attribute X_INTERFACE_INFO of S01_AXI_arprot : signal is "xilinx.com:interface:aximm:1.0 S01_AXI ARPROT";
  attribute X_INTERFACE_INFO of S01_AXI_arqos : signal is "xilinx.com:interface:aximm:1.0 S01_AXI ARQOS";
  attribute X_INTERFACE_INFO of S01_AXI_arready : signal is "xilinx.com:interface:aximm:1.0 S01_AXI ARREADY";
  attribute X_INTERFACE_INFO of S01_AXI_arregion : signal is "xilinx.com:interface:aximm:1.0 S01_AXI ARREGION";
  attribute X_INTERFACE_INFO of S01_AXI_arsize : signal is "xilinx.com:interface:aximm:1.0 S01_AXI ARSIZE";
  attribute X_INTERFACE_INFO of S01_AXI_aruser : signal is "xilinx.com:interface:aximm:1.0 S01_AXI ARUSER";
  attribute X_INTERFACE_INFO of S01_AXI_arvalid : signal is "xilinx.com:interface:aximm:1.0 S01_AXI ARVALID";
  attribute X_INTERFACE_INFO of S01_AXI_awaddr : signal is "xilinx.com:interface:aximm:1.0 S01_AXI AWADDR";
  attribute X_INTERFACE_MODE of S01_AXI_awaddr : signal is "slave";
  attribute X_INTERFACE_PARAMETER of S01_AXI_awaddr : signal is "XIL_INTERFACENAME S01_AXI, DATA_WIDTH 128, PROTOCOL AXI4, FREQ_HZ 749992493, ID_WIDTH 16, ADDR_WIDTH 64, AWUSER_WIDTH 18, ARUSER_WIDTH 18, WUSER_WIDTH 17, RUSER_WIDTH 17, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 1, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 1, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 1, NUM_READ_OUTSTANDING 64, NUM_WRITE_OUTSTANDING 64, MAX_BURST_LENGTH 256, PHASE 0.0, CLK_DOMAIN bd_5612_pspmc_0_0_fpd_cci_noc_axi1_clk, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0, R_TRAFFIC_CLASS BEST_EFFORT, W_TRAFFIC_CLASS BEST_EFFORT, R_LATENCY 300, R_RATE_LIMITER 10, W_RATE_LIMITER 10, R_MAX_BURST_LENGTH 256, W_MAX_BURST_LENGTH 256, PHYSICAL_LOC NOC_NMU128_X0Y7, CONNECTIONS M01_INI {read_bw {128} write_bw {128}} M00_INI {read_bw {128} write_bw {128}}, WRITE_BUFFER_SIZE 80, MY_CATEGORY noc, CATEGORY ps_cci";
  attribute X_INTERFACE_INFO of S01_AXI_awburst : signal is "xilinx.com:interface:aximm:1.0 S01_AXI AWBURST";
  attribute X_INTERFACE_INFO of S01_AXI_awcache : signal is "xilinx.com:interface:aximm:1.0 S01_AXI AWCACHE";
  attribute X_INTERFACE_INFO of S01_AXI_awid : signal is "xilinx.com:interface:aximm:1.0 S01_AXI AWID";
  attribute X_INTERFACE_INFO of S01_AXI_awlen : signal is "xilinx.com:interface:aximm:1.0 S01_AXI AWLEN";
  attribute X_INTERFACE_INFO of S01_AXI_awlock : signal is "xilinx.com:interface:aximm:1.0 S01_AXI AWLOCK";
  attribute X_INTERFACE_INFO of S01_AXI_awprot : signal is "xilinx.com:interface:aximm:1.0 S01_AXI AWPROT";
  attribute X_INTERFACE_INFO of S01_AXI_awqos : signal is "xilinx.com:interface:aximm:1.0 S01_AXI AWQOS";
  attribute X_INTERFACE_INFO of S01_AXI_awready : signal is "xilinx.com:interface:aximm:1.0 S01_AXI AWREADY";
  attribute X_INTERFACE_INFO of S01_AXI_awregion : signal is "xilinx.com:interface:aximm:1.0 S01_AXI AWREGION";
  attribute X_INTERFACE_INFO of S01_AXI_awsize : signal is "xilinx.com:interface:aximm:1.0 S01_AXI AWSIZE";
  attribute X_INTERFACE_INFO of S01_AXI_awuser : signal is "xilinx.com:interface:aximm:1.0 S01_AXI AWUSER";
  attribute X_INTERFACE_INFO of S01_AXI_awvalid : signal is "xilinx.com:interface:aximm:1.0 S01_AXI AWVALID";
  attribute X_INTERFACE_INFO of S01_AXI_bid : signal is "xilinx.com:interface:aximm:1.0 S01_AXI BID";
  attribute X_INTERFACE_INFO of S01_AXI_bready : signal is "xilinx.com:interface:aximm:1.0 S01_AXI BREADY";
  attribute X_INTERFACE_INFO of S01_AXI_bresp : signal is "xilinx.com:interface:aximm:1.0 S01_AXI BRESP";
  attribute X_INTERFACE_INFO of S01_AXI_bvalid : signal is "xilinx.com:interface:aximm:1.0 S01_AXI BVALID";
  attribute X_INTERFACE_INFO of S01_AXI_rdata : signal is "xilinx.com:interface:aximm:1.0 S01_AXI RDATA";
  attribute X_INTERFACE_INFO of S01_AXI_rid : signal is "xilinx.com:interface:aximm:1.0 S01_AXI RID";
  attribute X_INTERFACE_INFO of S01_AXI_rlast : signal is "xilinx.com:interface:aximm:1.0 S01_AXI RLAST";
  attribute X_INTERFACE_INFO of S01_AXI_rready : signal is "xilinx.com:interface:aximm:1.0 S01_AXI RREADY";
  attribute X_INTERFACE_INFO of S01_AXI_rresp : signal is "xilinx.com:interface:aximm:1.0 S01_AXI RRESP";
  attribute X_INTERFACE_INFO of S01_AXI_ruser : signal is "xilinx.com:interface:aximm:1.0 S01_AXI RUSER";
  attribute X_INTERFACE_INFO of S01_AXI_rvalid : signal is "xilinx.com:interface:aximm:1.0 S01_AXI RVALID";
  attribute X_INTERFACE_INFO of S01_AXI_wdata : signal is "xilinx.com:interface:aximm:1.0 S01_AXI WDATA";
  attribute X_INTERFACE_INFO of S01_AXI_wlast : signal is "xilinx.com:interface:aximm:1.0 S01_AXI WLAST";
  attribute X_INTERFACE_INFO of S01_AXI_wready : signal is "xilinx.com:interface:aximm:1.0 S01_AXI WREADY";
  attribute X_INTERFACE_INFO of S01_AXI_wstrb : signal is "xilinx.com:interface:aximm:1.0 S01_AXI WSTRB";
  attribute X_INTERFACE_INFO of S01_AXI_wuser : signal is "xilinx.com:interface:aximm:1.0 S01_AXI WUSER";
  attribute X_INTERFACE_INFO of S01_AXI_wvalid : signal is "xilinx.com:interface:aximm:1.0 S01_AXI WVALID";
  attribute X_INTERFACE_INFO of S02_AXI_araddr : signal is "xilinx.com:interface:aximm:1.0 S02_AXI ARADDR";
  attribute X_INTERFACE_INFO of S02_AXI_arburst : signal is "xilinx.com:interface:aximm:1.0 S02_AXI ARBURST";
  attribute X_INTERFACE_INFO of S02_AXI_arcache : signal is "xilinx.com:interface:aximm:1.0 S02_AXI ARCACHE";
  attribute X_INTERFACE_INFO of S02_AXI_arid : signal is "xilinx.com:interface:aximm:1.0 S02_AXI ARID";
  attribute X_INTERFACE_INFO of S02_AXI_arlen : signal is "xilinx.com:interface:aximm:1.0 S02_AXI ARLEN";
  attribute X_INTERFACE_INFO of S02_AXI_arlock : signal is "xilinx.com:interface:aximm:1.0 S02_AXI ARLOCK";
  attribute X_INTERFACE_INFO of S02_AXI_arprot : signal is "xilinx.com:interface:aximm:1.0 S02_AXI ARPROT";
  attribute X_INTERFACE_INFO of S02_AXI_arqos : signal is "xilinx.com:interface:aximm:1.0 S02_AXI ARQOS";
  attribute X_INTERFACE_INFO of S02_AXI_arready : signal is "xilinx.com:interface:aximm:1.0 S02_AXI ARREADY";
  attribute X_INTERFACE_INFO of S02_AXI_arregion : signal is "xilinx.com:interface:aximm:1.0 S02_AXI ARREGION";
  attribute X_INTERFACE_INFO of S02_AXI_arsize : signal is "xilinx.com:interface:aximm:1.0 S02_AXI ARSIZE";
  attribute X_INTERFACE_INFO of S02_AXI_aruser : signal is "xilinx.com:interface:aximm:1.0 S02_AXI ARUSER";
  attribute X_INTERFACE_INFO of S02_AXI_arvalid : signal is "xilinx.com:interface:aximm:1.0 S02_AXI ARVALID";
  attribute X_INTERFACE_INFO of S02_AXI_awaddr : signal is "xilinx.com:interface:aximm:1.0 S02_AXI AWADDR";
  attribute X_INTERFACE_MODE of S02_AXI_awaddr : signal is "slave";
  attribute X_INTERFACE_PARAMETER of S02_AXI_awaddr : signal is "XIL_INTERFACENAME S02_AXI, DATA_WIDTH 128, PROTOCOL AXI4, FREQ_HZ 749992493, ID_WIDTH 16, ADDR_WIDTH 64, AWUSER_WIDTH 18, ARUSER_WIDTH 18, WUSER_WIDTH 17, RUSER_WIDTH 17, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 1, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 1, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 1, NUM_READ_OUTSTANDING 64, NUM_WRITE_OUTSTANDING 64, MAX_BURST_LENGTH 256, PHASE 0.0, CLK_DOMAIN bd_5612_pspmc_0_0_fpd_cci_noc_axi2_clk, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0, R_TRAFFIC_CLASS BEST_EFFORT, W_TRAFFIC_CLASS BEST_EFFORT, R_LATENCY 300, R_RATE_LIMITER 10, W_RATE_LIMITER 10, R_MAX_BURST_LENGTH 256, W_MAX_BURST_LENGTH 256, PHYSICAL_LOC NOC_NMU128_X0Y8, CONNECTIONS M01_INI {read_bw {128} write_bw {128}} M00_INI {read_bw {128} write_bw {128}}, WRITE_BUFFER_SIZE 80, MY_CATEGORY noc, CATEGORY ps_cci";
  attribute X_INTERFACE_INFO of S02_AXI_awburst : signal is "xilinx.com:interface:aximm:1.0 S02_AXI AWBURST";
  attribute X_INTERFACE_INFO of S02_AXI_awcache : signal is "xilinx.com:interface:aximm:1.0 S02_AXI AWCACHE";
  attribute X_INTERFACE_INFO of S02_AXI_awid : signal is "xilinx.com:interface:aximm:1.0 S02_AXI AWID";
  attribute X_INTERFACE_INFO of S02_AXI_awlen : signal is "xilinx.com:interface:aximm:1.0 S02_AXI AWLEN";
  attribute X_INTERFACE_INFO of S02_AXI_awlock : signal is "xilinx.com:interface:aximm:1.0 S02_AXI AWLOCK";
  attribute X_INTERFACE_INFO of S02_AXI_awprot : signal is "xilinx.com:interface:aximm:1.0 S02_AXI AWPROT";
  attribute X_INTERFACE_INFO of S02_AXI_awqos : signal is "xilinx.com:interface:aximm:1.0 S02_AXI AWQOS";
  attribute X_INTERFACE_INFO of S02_AXI_awready : signal is "xilinx.com:interface:aximm:1.0 S02_AXI AWREADY";
  attribute X_INTERFACE_INFO of S02_AXI_awregion : signal is "xilinx.com:interface:aximm:1.0 S02_AXI AWREGION";
  attribute X_INTERFACE_INFO of S02_AXI_awsize : signal is "xilinx.com:interface:aximm:1.0 S02_AXI AWSIZE";
  attribute X_INTERFACE_INFO of S02_AXI_awuser : signal is "xilinx.com:interface:aximm:1.0 S02_AXI AWUSER";
  attribute X_INTERFACE_INFO of S02_AXI_awvalid : signal is "xilinx.com:interface:aximm:1.0 S02_AXI AWVALID";
  attribute X_INTERFACE_INFO of S02_AXI_bid : signal is "xilinx.com:interface:aximm:1.0 S02_AXI BID";
  attribute X_INTERFACE_INFO of S02_AXI_bready : signal is "xilinx.com:interface:aximm:1.0 S02_AXI BREADY";
  attribute X_INTERFACE_INFO of S02_AXI_bresp : signal is "xilinx.com:interface:aximm:1.0 S02_AXI BRESP";
  attribute X_INTERFACE_INFO of S02_AXI_bvalid : signal is "xilinx.com:interface:aximm:1.0 S02_AXI BVALID";
  attribute X_INTERFACE_INFO of S02_AXI_rdata : signal is "xilinx.com:interface:aximm:1.0 S02_AXI RDATA";
  attribute X_INTERFACE_INFO of S02_AXI_rid : signal is "xilinx.com:interface:aximm:1.0 S02_AXI RID";
  attribute X_INTERFACE_INFO of S02_AXI_rlast : signal is "xilinx.com:interface:aximm:1.0 S02_AXI RLAST";
  attribute X_INTERFACE_INFO of S02_AXI_rready : signal is "xilinx.com:interface:aximm:1.0 S02_AXI RREADY";
  attribute X_INTERFACE_INFO of S02_AXI_rresp : signal is "xilinx.com:interface:aximm:1.0 S02_AXI RRESP";
  attribute X_INTERFACE_INFO of S02_AXI_ruser : signal is "xilinx.com:interface:aximm:1.0 S02_AXI RUSER";
  attribute X_INTERFACE_INFO of S02_AXI_rvalid : signal is "xilinx.com:interface:aximm:1.0 S02_AXI RVALID";
  attribute X_INTERFACE_INFO of S02_AXI_wdata : signal is "xilinx.com:interface:aximm:1.0 S02_AXI WDATA";
  attribute X_INTERFACE_INFO of S02_AXI_wlast : signal is "xilinx.com:interface:aximm:1.0 S02_AXI WLAST";
  attribute X_INTERFACE_INFO of S02_AXI_wready : signal is "xilinx.com:interface:aximm:1.0 S02_AXI WREADY";
  attribute X_INTERFACE_INFO of S02_AXI_wstrb : signal is "xilinx.com:interface:aximm:1.0 S02_AXI WSTRB";
  attribute X_INTERFACE_INFO of S02_AXI_wuser : signal is "xilinx.com:interface:aximm:1.0 S02_AXI WUSER";
  attribute X_INTERFACE_INFO of S02_AXI_wvalid : signal is "xilinx.com:interface:aximm:1.0 S02_AXI WVALID";
  attribute X_INTERFACE_INFO of S03_AXI_araddr : signal is "xilinx.com:interface:aximm:1.0 S03_AXI ARADDR";
  attribute X_INTERFACE_INFO of S03_AXI_arburst : signal is "xilinx.com:interface:aximm:1.0 S03_AXI ARBURST";
  attribute X_INTERFACE_INFO of S03_AXI_arcache : signal is "xilinx.com:interface:aximm:1.0 S03_AXI ARCACHE";
  attribute X_INTERFACE_INFO of S03_AXI_arid : signal is "xilinx.com:interface:aximm:1.0 S03_AXI ARID";
  attribute X_INTERFACE_INFO of S03_AXI_arlen : signal is "xilinx.com:interface:aximm:1.0 S03_AXI ARLEN";
  attribute X_INTERFACE_INFO of S03_AXI_arlock : signal is "xilinx.com:interface:aximm:1.0 S03_AXI ARLOCK";
  attribute X_INTERFACE_INFO of S03_AXI_arprot : signal is "xilinx.com:interface:aximm:1.0 S03_AXI ARPROT";
  attribute X_INTERFACE_INFO of S03_AXI_arqos : signal is "xilinx.com:interface:aximm:1.0 S03_AXI ARQOS";
  attribute X_INTERFACE_INFO of S03_AXI_arready : signal is "xilinx.com:interface:aximm:1.0 S03_AXI ARREADY";
  attribute X_INTERFACE_INFO of S03_AXI_arregion : signal is "xilinx.com:interface:aximm:1.0 S03_AXI ARREGION";
  attribute X_INTERFACE_INFO of S03_AXI_arsize : signal is "xilinx.com:interface:aximm:1.0 S03_AXI ARSIZE";
  attribute X_INTERFACE_INFO of S03_AXI_aruser : signal is "xilinx.com:interface:aximm:1.0 S03_AXI ARUSER";
  attribute X_INTERFACE_INFO of S03_AXI_arvalid : signal is "xilinx.com:interface:aximm:1.0 S03_AXI ARVALID";
  attribute X_INTERFACE_INFO of S03_AXI_awaddr : signal is "xilinx.com:interface:aximm:1.0 S03_AXI AWADDR";
  attribute X_INTERFACE_MODE of S03_AXI_awaddr : signal is "slave";
  attribute X_INTERFACE_PARAMETER of S03_AXI_awaddr : signal is "XIL_INTERFACENAME S03_AXI, DATA_WIDTH 128, PROTOCOL AXI4, FREQ_HZ 749992493, ID_WIDTH 16, ADDR_WIDTH 64, AWUSER_WIDTH 18, ARUSER_WIDTH 18, WUSER_WIDTH 17, RUSER_WIDTH 17, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 1, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 1, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 1, NUM_READ_OUTSTANDING 64, NUM_WRITE_OUTSTANDING 64, MAX_BURST_LENGTH 256, PHASE 0.0, CLK_DOMAIN bd_5612_pspmc_0_0_fpd_cci_noc_axi3_clk, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0, R_TRAFFIC_CLASS BEST_EFFORT, W_TRAFFIC_CLASS BEST_EFFORT, R_LATENCY 300, R_RATE_LIMITER 10, W_RATE_LIMITER 10, R_MAX_BURST_LENGTH 256, W_MAX_BURST_LENGTH 256, PHYSICAL_LOC NOC_NMU128_X0Y9, CONNECTIONS M01_INI {read_bw {128} write_bw {128}} M00_INI {read_bw {128} write_bw {128}}, WRITE_BUFFER_SIZE 80, MY_CATEGORY noc, CATEGORY ps_cci";
  attribute X_INTERFACE_INFO of S03_AXI_awburst : signal is "xilinx.com:interface:aximm:1.0 S03_AXI AWBURST";
  attribute X_INTERFACE_INFO of S03_AXI_awcache : signal is "xilinx.com:interface:aximm:1.0 S03_AXI AWCACHE";
  attribute X_INTERFACE_INFO of S03_AXI_awid : signal is "xilinx.com:interface:aximm:1.0 S03_AXI AWID";
  attribute X_INTERFACE_INFO of S03_AXI_awlen : signal is "xilinx.com:interface:aximm:1.0 S03_AXI AWLEN";
  attribute X_INTERFACE_INFO of S03_AXI_awlock : signal is "xilinx.com:interface:aximm:1.0 S03_AXI AWLOCK";
  attribute X_INTERFACE_INFO of S03_AXI_awprot : signal is "xilinx.com:interface:aximm:1.0 S03_AXI AWPROT";
  attribute X_INTERFACE_INFO of S03_AXI_awqos : signal is "xilinx.com:interface:aximm:1.0 S03_AXI AWQOS";
  attribute X_INTERFACE_INFO of S03_AXI_awready : signal is "xilinx.com:interface:aximm:1.0 S03_AXI AWREADY";
  attribute X_INTERFACE_INFO of S03_AXI_awregion : signal is "xilinx.com:interface:aximm:1.0 S03_AXI AWREGION";
  attribute X_INTERFACE_INFO of S03_AXI_awsize : signal is "xilinx.com:interface:aximm:1.0 S03_AXI AWSIZE";
  attribute X_INTERFACE_INFO of S03_AXI_awuser : signal is "xilinx.com:interface:aximm:1.0 S03_AXI AWUSER";
  attribute X_INTERFACE_INFO of S03_AXI_awvalid : signal is "xilinx.com:interface:aximm:1.0 S03_AXI AWVALID";
  attribute X_INTERFACE_INFO of S03_AXI_bid : signal is "xilinx.com:interface:aximm:1.0 S03_AXI BID";
  attribute X_INTERFACE_INFO of S03_AXI_bready : signal is "xilinx.com:interface:aximm:1.0 S03_AXI BREADY";
  attribute X_INTERFACE_INFO of S03_AXI_bresp : signal is "xilinx.com:interface:aximm:1.0 S03_AXI BRESP";
  attribute X_INTERFACE_INFO of S03_AXI_bvalid : signal is "xilinx.com:interface:aximm:1.0 S03_AXI BVALID";
  attribute X_INTERFACE_INFO of S03_AXI_rdata : signal is "xilinx.com:interface:aximm:1.0 S03_AXI RDATA";
  attribute X_INTERFACE_INFO of S03_AXI_rid : signal is "xilinx.com:interface:aximm:1.0 S03_AXI RID";
  attribute X_INTERFACE_INFO of S03_AXI_rlast : signal is "xilinx.com:interface:aximm:1.0 S03_AXI RLAST";
  attribute X_INTERFACE_INFO of S03_AXI_rready : signal is "xilinx.com:interface:aximm:1.0 S03_AXI RREADY";
  attribute X_INTERFACE_INFO of S03_AXI_rresp : signal is "xilinx.com:interface:aximm:1.0 S03_AXI RRESP";
  attribute X_INTERFACE_INFO of S03_AXI_ruser : signal is "xilinx.com:interface:aximm:1.0 S03_AXI RUSER";
  attribute X_INTERFACE_INFO of S03_AXI_rvalid : signal is "xilinx.com:interface:aximm:1.0 S03_AXI RVALID";
  attribute X_INTERFACE_INFO of S03_AXI_wdata : signal is "xilinx.com:interface:aximm:1.0 S03_AXI WDATA";
  attribute X_INTERFACE_INFO of S03_AXI_wlast : signal is "xilinx.com:interface:aximm:1.0 S03_AXI WLAST";
  attribute X_INTERFACE_INFO of S03_AXI_wready : signal is "xilinx.com:interface:aximm:1.0 S03_AXI WREADY";
  attribute X_INTERFACE_INFO of S03_AXI_wstrb : signal is "xilinx.com:interface:aximm:1.0 S03_AXI WSTRB";
  attribute X_INTERFACE_INFO of S03_AXI_wuser : signal is "xilinx.com:interface:aximm:1.0 S03_AXI WUSER";
  attribute X_INTERFACE_INFO of S03_AXI_wvalid : signal is "xilinx.com:interface:aximm:1.0 S03_AXI WVALID";
  attribute X_INTERFACE_INFO of S04_AXI_araddr : signal is "xilinx.com:interface:aximm:1.0 S04_AXI ARADDR";
  attribute X_INTERFACE_INFO of S04_AXI_arburst : signal is "xilinx.com:interface:aximm:1.0 S04_AXI ARBURST";
  attribute X_INTERFACE_INFO of S04_AXI_arcache : signal is "xilinx.com:interface:aximm:1.0 S04_AXI ARCACHE";
  attribute X_INTERFACE_INFO of S04_AXI_arid : signal is "xilinx.com:interface:aximm:1.0 S04_AXI ARID";
  attribute X_INTERFACE_INFO of S04_AXI_arlen : signal is "xilinx.com:interface:aximm:1.0 S04_AXI ARLEN";
  attribute X_INTERFACE_INFO of S04_AXI_arlock : signal is "xilinx.com:interface:aximm:1.0 S04_AXI ARLOCK";
  attribute X_INTERFACE_INFO of S04_AXI_arprot : signal is "xilinx.com:interface:aximm:1.0 S04_AXI ARPROT";
  attribute X_INTERFACE_INFO of S04_AXI_arqos : signal is "xilinx.com:interface:aximm:1.0 S04_AXI ARQOS";
  attribute X_INTERFACE_INFO of S04_AXI_arready : signal is "xilinx.com:interface:aximm:1.0 S04_AXI ARREADY";
  attribute X_INTERFACE_INFO of S04_AXI_arregion : signal is "xilinx.com:interface:aximm:1.0 S04_AXI ARREGION";
  attribute X_INTERFACE_INFO of S04_AXI_arsize : signal is "xilinx.com:interface:aximm:1.0 S04_AXI ARSIZE";
  attribute X_INTERFACE_INFO of S04_AXI_aruser : signal is "xilinx.com:interface:aximm:1.0 S04_AXI ARUSER";
  attribute X_INTERFACE_INFO of S04_AXI_arvalid : signal is "xilinx.com:interface:aximm:1.0 S04_AXI ARVALID";
  attribute X_INTERFACE_INFO of S04_AXI_awaddr : signal is "xilinx.com:interface:aximm:1.0 S04_AXI AWADDR";
  attribute X_INTERFACE_MODE of S04_AXI_awaddr : signal is "slave";
  attribute X_INTERFACE_PARAMETER of S04_AXI_awaddr : signal is "XIL_INTERFACENAME S04_AXI, DATA_WIDTH 128, PROTOCOL AXI4, FREQ_HZ 749992493, ID_WIDTH 16, ADDR_WIDTH 64, AWUSER_WIDTH 18, ARUSER_WIDTH 18, WUSER_WIDTH 17, RUSER_WIDTH 17, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 1, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 1, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 1, NUM_READ_OUTSTANDING 64, NUM_WRITE_OUTSTANDING 64, MAX_BURST_LENGTH 256, PHASE 0.0, CLK_DOMAIN bd_5612_pspmc_0_0_fpd_axi_noc_axi0_clk, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0, R_TRAFFIC_CLASS BEST_EFFORT, W_TRAFFIC_CLASS BEST_EFFORT, R_LATENCY 300, R_RATE_LIMITER 10, W_RATE_LIMITER 10, R_MAX_BURST_LENGTH 256, W_MAX_BURST_LENGTH 256, PHYSICAL_LOC NOC_NMU128_X0Y4, CONNECTIONS M01_INI {read_bw {128} write_bw {128}} M00_INI {read_bw {128} write_bw {128}}, WRITE_BUFFER_SIZE 80, MY_CATEGORY noc, CATEGORY ps_nci";
  attribute X_INTERFACE_INFO of S04_AXI_awburst : signal is "xilinx.com:interface:aximm:1.0 S04_AXI AWBURST";
  attribute X_INTERFACE_INFO of S04_AXI_awcache : signal is "xilinx.com:interface:aximm:1.0 S04_AXI AWCACHE";
  attribute X_INTERFACE_INFO of S04_AXI_awid : signal is "xilinx.com:interface:aximm:1.0 S04_AXI AWID";
  attribute X_INTERFACE_INFO of S04_AXI_awlen : signal is "xilinx.com:interface:aximm:1.0 S04_AXI AWLEN";
  attribute X_INTERFACE_INFO of S04_AXI_awlock : signal is "xilinx.com:interface:aximm:1.0 S04_AXI AWLOCK";
  attribute X_INTERFACE_INFO of S04_AXI_awprot : signal is "xilinx.com:interface:aximm:1.0 S04_AXI AWPROT";
  attribute X_INTERFACE_INFO of S04_AXI_awqos : signal is "xilinx.com:interface:aximm:1.0 S04_AXI AWQOS";
  attribute X_INTERFACE_INFO of S04_AXI_awready : signal is "xilinx.com:interface:aximm:1.0 S04_AXI AWREADY";
  attribute X_INTERFACE_INFO of S04_AXI_awregion : signal is "xilinx.com:interface:aximm:1.0 S04_AXI AWREGION";
  attribute X_INTERFACE_INFO of S04_AXI_awsize : signal is "xilinx.com:interface:aximm:1.0 S04_AXI AWSIZE";
  attribute X_INTERFACE_INFO of S04_AXI_awuser : signal is "xilinx.com:interface:aximm:1.0 S04_AXI AWUSER";
  attribute X_INTERFACE_INFO of S04_AXI_awvalid : signal is "xilinx.com:interface:aximm:1.0 S04_AXI AWVALID";
  attribute X_INTERFACE_INFO of S04_AXI_bid : signal is "xilinx.com:interface:aximm:1.0 S04_AXI BID";
  attribute X_INTERFACE_INFO of S04_AXI_bready : signal is "xilinx.com:interface:aximm:1.0 S04_AXI BREADY";
  attribute X_INTERFACE_INFO of S04_AXI_bresp : signal is "xilinx.com:interface:aximm:1.0 S04_AXI BRESP";
  attribute X_INTERFACE_INFO of S04_AXI_bvalid : signal is "xilinx.com:interface:aximm:1.0 S04_AXI BVALID";
  attribute X_INTERFACE_INFO of S04_AXI_rdata : signal is "xilinx.com:interface:aximm:1.0 S04_AXI RDATA";
  attribute X_INTERFACE_INFO of S04_AXI_rid : signal is "xilinx.com:interface:aximm:1.0 S04_AXI RID";
  attribute X_INTERFACE_INFO of S04_AXI_rlast : signal is "xilinx.com:interface:aximm:1.0 S04_AXI RLAST";
  attribute X_INTERFACE_INFO of S04_AXI_rready : signal is "xilinx.com:interface:aximm:1.0 S04_AXI RREADY";
  attribute X_INTERFACE_INFO of S04_AXI_rresp : signal is "xilinx.com:interface:aximm:1.0 S04_AXI RRESP";
  attribute X_INTERFACE_INFO of S04_AXI_ruser : signal is "xilinx.com:interface:aximm:1.0 S04_AXI RUSER";
  attribute X_INTERFACE_INFO of S04_AXI_rvalid : signal is "xilinx.com:interface:aximm:1.0 S04_AXI RVALID";
  attribute X_INTERFACE_INFO of S04_AXI_wdata : signal is "xilinx.com:interface:aximm:1.0 S04_AXI WDATA";
  attribute X_INTERFACE_INFO of S04_AXI_wlast : signal is "xilinx.com:interface:aximm:1.0 S04_AXI WLAST";
  attribute X_INTERFACE_INFO of S04_AXI_wready : signal is "xilinx.com:interface:aximm:1.0 S04_AXI WREADY";
  attribute X_INTERFACE_INFO of S04_AXI_wstrb : signal is "xilinx.com:interface:aximm:1.0 S04_AXI WSTRB";
  attribute X_INTERFACE_INFO of S04_AXI_wuser : signal is "xilinx.com:interface:aximm:1.0 S04_AXI WUSER";
  attribute X_INTERFACE_INFO of S04_AXI_wvalid : signal is "xilinx.com:interface:aximm:1.0 S04_AXI WVALID";
  attribute X_INTERFACE_INFO of S05_AXI_araddr : signal is "xilinx.com:interface:aximm:1.0 S05_AXI ARADDR";
  attribute X_INTERFACE_INFO of S05_AXI_arburst : signal is "xilinx.com:interface:aximm:1.0 S05_AXI ARBURST";
  attribute X_INTERFACE_INFO of S05_AXI_arcache : signal is "xilinx.com:interface:aximm:1.0 S05_AXI ARCACHE";
  attribute X_INTERFACE_INFO of S05_AXI_arid : signal is "xilinx.com:interface:aximm:1.0 S05_AXI ARID";
  attribute X_INTERFACE_INFO of S05_AXI_arlen : signal is "xilinx.com:interface:aximm:1.0 S05_AXI ARLEN";
  attribute X_INTERFACE_INFO of S05_AXI_arlock : signal is "xilinx.com:interface:aximm:1.0 S05_AXI ARLOCK";
  attribute X_INTERFACE_INFO of S05_AXI_arprot : signal is "xilinx.com:interface:aximm:1.0 S05_AXI ARPROT";
  attribute X_INTERFACE_INFO of S05_AXI_arqos : signal is "xilinx.com:interface:aximm:1.0 S05_AXI ARQOS";
  attribute X_INTERFACE_INFO of S05_AXI_arready : signal is "xilinx.com:interface:aximm:1.0 S05_AXI ARREADY";
  attribute X_INTERFACE_INFO of S05_AXI_arregion : signal is "xilinx.com:interface:aximm:1.0 S05_AXI ARREGION";
  attribute X_INTERFACE_INFO of S05_AXI_arsize : signal is "xilinx.com:interface:aximm:1.0 S05_AXI ARSIZE";
  attribute X_INTERFACE_INFO of S05_AXI_aruser : signal is "xilinx.com:interface:aximm:1.0 S05_AXI ARUSER";
  attribute X_INTERFACE_INFO of S05_AXI_arvalid : signal is "xilinx.com:interface:aximm:1.0 S05_AXI ARVALID";
  attribute X_INTERFACE_INFO of S05_AXI_awaddr : signal is "xilinx.com:interface:aximm:1.0 S05_AXI AWADDR";
  attribute X_INTERFACE_MODE of S05_AXI_awaddr : signal is "slave";
  attribute X_INTERFACE_PARAMETER of S05_AXI_awaddr : signal is "XIL_INTERFACENAME S05_AXI, DATA_WIDTH 128, PROTOCOL AXI4, FREQ_HZ 749992493, ID_WIDTH 16, ADDR_WIDTH 64, AWUSER_WIDTH 18, ARUSER_WIDTH 18, WUSER_WIDTH 17, RUSER_WIDTH 17, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 1, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 1, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 1, NUM_READ_OUTSTANDING 64, NUM_WRITE_OUTSTANDING 64, MAX_BURST_LENGTH 256, PHASE 0.0, CLK_DOMAIN bd_5612_pspmc_0_0_fpd_axi_noc_axi1_clk, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0, R_TRAFFIC_CLASS BEST_EFFORT, W_TRAFFIC_CLASS BEST_EFFORT, R_LATENCY 300, R_RATE_LIMITER 10, W_RATE_LIMITER 10, R_MAX_BURST_LENGTH 256, W_MAX_BURST_LENGTH 256, PHYSICAL_LOC NOC_NMU128_X0Y5, CONNECTIONS M01_INI {read_bw {128} write_bw {128}} M00_INI {read_bw {128} write_bw {128}}, WRITE_BUFFER_SIZE 80, MY_CATEGORY noc, CATEGORY ps_nci";
  attribute X_INTERFACE_INFO of S05_AXI_awburst : signal is "xilinx.com:interface:aximm:1.0 S05_AXI AWBURST";
  attribute X_INTERFACE_INFO of S05_AXI_awcache : signal is "xilinx.com:interface:aximm:1.0 S05_AXI AWCACHE";
  attribute X_INTERFACE_INFO of S05_AXI_awid : signal is "xilinx.com:interface:aximm:1.0 S05_AXI AWID";
  attribute X_INTERFACE_INFO of S05_AXI_awlen : signal is "xilinx.com:interface:aximm:1.0 S05_AXI AWLEN";
  attribute X_INTERFACE_INFO of S05_AXI_awlock : signal is "xilinx.com:interface:aximm:1.0 S05_AXI AWLOCK";
  attribute X_INTERFACE_INFO of S05_AXI_awprot : signal is "xilinx.com:interface:aximm:1.0 S05_AXI AWPROT";
  attribute X_INTERFACE_INFO of S05_AXI_awqos : signal is "xilinx.com:interface:aximm:1.0 S05_AXI AWQOS";
  attribute X_INTERFACE_INFO of S05_AXI_awready : signal is "xilinx.com:interface:aximm:1.0 S05_AXI AWREADY";
  attribute X_INTERFACE_INFO of S05_AXI_awregion : signal is "xilinx.com:interface:aximm:1.0 S05_AXI AWREGION";
  attribute X_INTERFACE_INFO of S05_AXI_awsize : signal is "xilinx.com:interface:aximm:1.0 S05_AXI AWSIZE";
  attribute X_INTERFACE_INFO of S05_AXI_awuser : signal is "xilinx.com:interface:aximm:1.0 S05_AXI AWUSER";
  attribute X_INTERFACE_INFO of S05_AXI_awvalid : signal is "xilinx.com:interface:aximm:1.0 S05_AXI AWVALID";
  attribute X_INTERFACE_INFO of S05_AXI_bid : signal is "xilinx.com:interface:aximm:1.0 S05_AXI BID";
  attribute X_INTERFACE_INFO of S05_AXI_bready : signal is "xilinx.com:interface:aximm:1.0 S05_AXI BREADY";
  attribute X_INTERFACE_INFO of S05_AXI_bresp : signal is "xilinx.com:interface:aximm:1.0 S05_AXI BRESP";
  attribute X_INTERFACE_INFO of S05_AXI_bvalid : signal is "xilinx.com:interface:aximm:1.0 S05_AXI BVALID";
  attribute X_INTERFACE_INFO of S05_AXI_rdata : signal is "xilinx.com:interface:aximm:1.0 S05_AXI RDATA";
  attribute X_INTERFACE_INFO of S05_AXI_rid : signal is "xilinx.com:interface:aximm:1.0 S05_AXI RID";
  attribute X_INTERFACE_INFO of S05_AXI_rlast : signal is "xilinx.com:interface:aximm:1.0 S05_AXI RLAST";
  attribute X_INTERFACE_INFO of S05_AXI_rready : signal is "xilinx.com:interface:aximm:1.0 S05_AXI RREADY";
  attribute X_INTERFACE_INFO of S05_AXI_rresp : signal is "xilinx.com:interface:aximm:1.0 S05_AXI RRESP";
  attribute X_INTERFACE_INFO of S05_AXI_ruser : signal is "xilinx.com:interface:aximm:1.0 S05_AXI RUSER";
  attribute X_INTERFACE_INFO of S05_AXI_rvalid : signal is "xilinx.com:interface:aximm:1.0 S05_AXI RVALID";
  attribute X_INTERFACE_INFO of S05_AXI_wdata : signal is "xilinx.com:interface:aximm:1.0 S05_AXI WDATA";
  attribute X_INTERFACE_INFO of S05_AXI_wlast : signal is "xilinx.com:interface:aximm:1.0 S05_AXI WLAST";
  attribute X_INTERFACE_INFO of S05_AXI_wready : signal is "xilinx.com:interface:aximm:1.0 S05_AXI WREADY";
  attribute X_INTERFACE_INFO of S05_AXI_wstrb : signal is "xilinx.com:interface:aximm:1.0 S05_AXI WSTRB";
  attribute X_INTERFACE_INFO of S05_AXI_wuser : signal is "xilinx.com:interface:aximm:1.0 S05_AXI WUSER";
  attribute X_INTERFACE_INFO of S05_AXI_wvalid : signal is "xilinx.com:interface:aximm:1.0 S05_AXI WVALID";
  attribute X_INTERFACE_INFO of S06_AXI_araddr : signal is "xilinx.com:interface:aximm:1.0 S06_AXI ARADDR";
  attribute X_INTERFACE_INFO of S06_AXI_arburst : signal is "xilinx.com:interface:aximm:1.0 S06_AXI ARBURST";
  attribute X_INTERFACE_INFO of S06_AXI_arcache : signal is "xilinx.com:interface:aximm:1.0 S06_AXI ARCACHE";
  attribute X_INTERFACE_INFO of S06_AXI_arid : signal is "xilinx.com:interface:aximm:1.0 S06_AXI ARID";
  attribute X_INTERFACE_INFO of S06_AXI_arlen : signal is "xilinx.com:interface:aximm:1.0 S06_AXI ARLEN";
  attribute X_INTERFACE_INFO of S06_AXI_arlock : signal is "xilinx.com:interface:aximm:1.0 S06_AXI ARLOCK";
  attribute X_INTERFACE_INFO of S06_AXI_arprot : signal is "xilinx.com:interface:aximm:1.0 S06_AXI ARPROT";
  attribute X_INTERFACE_INFO of S06_AXI_arqos : signal is "xilinx.com:interface:aximm:1.0 S06_AXI ARQOS";
  attribute X_INTERFACE_INFO of S06_AXI_arready : signal is "xilinx.com:interface:aximm:1.0 S06_AXI ARREADY";
  attribute X_INTERFACE_INFO of S06_AXI_arregion : signal is "xilinx.com:interface:aximm:1.0 S06_AXI ARREGION";
  attribute X_INTERFACE_INFO of S06_AXI_arsize : signal is "xilinx.com:interface:aximm:1.0 S06_AXI ARSIZE";
  attribute X_INTERFACE_INFO of S06_AXI_aruser : signal is "xilinx.com:interface:aximm:1.0 S06_AXI ARUSER";
  attribute X_INTERFACE_INFO of S06_AXI_arvalid : signal is "xilinx.com:interface:aximm:1.0 S06_AXI ARVALID";
  attribute X_INTERFACE_INFO of S06_AXI_awaddr : signal is "xilinx.com:interface:aximm:1.0 S06_AXI AWADDR";
  attribute X_INTERFACE_MODE of S06_AXI_awaddr : signal is "slave";
  attribute X_INTERFACE_PARAMETER of S06_AXI_awaddr : signal is "XIL_INTERFACENAME S06_AXI, DATA_WIDTH 128, PROTOCOL AXI4, FREQ_HZ 599994019, ID_WIDTH 16, ADDR_WIDTH 64, AWUSER_WIDTH 18, ARUSER_WIDTH 18, WUSER_WIDTH 17, RUSER_WIDTH 17, BUSER_WIDTH 0, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 1, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 1, HAS_REGION 0, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 1, NUM_READ_OUTSTANDING 64, NUM_WRITE_OUTSTANDING 64, MAX_BURST_LENGTH 256, PHASE 0.0, CLK_DOMAIN bd_5612_pspmc_0_0_lpd_axi_noc_clk, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0, R_TRAFFIC_CLASS BEST_EFFORT, W_TRAFFIC_CLASS BEST_EFFORT, R_LATENCY 300, R_RATE_LIMITER 10, W_RATE_LIMITER 10, R_MAX_BURST_LENGTH 256, W_MAX_BURST_LENGTH 256, PHYSICAL_LOC NOC_NMU128_X0Y3, CONNECTIONS M01_INI {read_bw {128} write_bw {128}} M00_INI {read_bw {128} write_bw {128}}, WRITE_BUFFER_SIZE 80, MY_CATEGORY noc, CATEGORY ps_rpu";
  attribute X_INTERFACE_INFO of S06_AXI_awburst : signal is "xilinx.com:interface:aximm:1.0 S06_AXI AWBURST";
  attribute X_INTERFACE_INFO of S06_AXI_awcache : signal is "xilinx.com:interface:aximm:1.0 S06_AXI AWCACHE";
  attribute X_INTERFACE_INFO of S06_AXI_awid : signal is "xilinx.com:interface:aximm:1.0 S06_AXI AWID";
  attribute X_INTERFACE_INFO of S06_AXI_awlen : signal is "xilinx.com:interface:aximm:1.0 S06_AXI AWLEN";
  attribute X_INTERFACE_INFO of S06_AXI_awlock : signal is "xilinx.com:interface:aximm:1.0 S06_AXI AWLOCK";
  attribute X_INTERFACE_INFO of S06_AXI_awprot : signal is "xilinx.com:interface:aximm:1.0 S06_AXI AWPROT";
  attribute X_INTERFACE_INFO of S06_AXI_awqos : signal is "xilinx.com:interface:aximm:1.0 S06_AXI AWQOS";
  attribute X_INTERFACE_INFO of S06_AXI_awready : signal is "xilinx.com:interface:aximm:1.0 S06_AXI AWREADY";
  attribute X_INTERFACE_INFO of S06_AXI_awregion : signal is "xilinx.com:interface:aximm:1.0 S06_AXI AWREGION";
  attribute X_INTERFACE_INFO of S06_AXI_awsize : signal is "xilinx.com:interface:aximm:1.0 S06_AXI AWSIZE";
  attribute X_INTERFACE_INFO of S06_AXI_awuser : signal is "xilinx.com:interface:aximm:1.0 S06_AXI AWUSER";
  attribute X_INTERFACE_INFO of S06_AXI_awvalid : signal is "xilinx.com:interface:aximm:1.0 S06_AXI AWVALID";
  attribute X_INTERFACE_INFO of S06_AXI_bid : signal is "xilinx.com:interface:aximm:1.0 S06_AXI BID";
  attribute X_INTERFACE_INFO of S06_AXI_bready : signal is "xilinx.com:interface:aximm:1.0 S06_AXI BREADY";
  attribute X_INTERFACE_INFO of S06_AXI_bresp : signal is "xilinx.com:interface:aximm:1.0 S06_AXI BRESP";
  attribute X_INTERFACE_INFO of S06_AXI_bvalid : signal is "xilinx.com:interface:aximm:1.0 S06_AXI BVALID";
  attribute X_INTERFACE_INFO of S06_AXI_rdata : signal is "xilinx.com:interface:aximm:1.0 S06_AXI RDATA";
  attribute X_INTERFACE_INFO of S06_AXI_rid : signal is "xilinx.com:interface:aximm:1.0 S06_AXI RID";
  attribute X_INTERFACE_INFO of S06_AXI_rlast : signal is "xilinx.com:interface:aximm:1.0 S06_AXI RLAST";
  attribute X_INTERFACE_INFO of S06_AXI_rready : signal is "xilinx.com:interface:aximm:1.0 S06_AXI RREADY";
  attribute X_INTERFACE_INFO of S06_AXI_rresp : signal is "xilinx.com:interface:aximm:1.0 S06_AXI RRESP";
  attribute X_INTERFACE_INFO of S06_AXI_ruser : signal is "xilinx.com:interface:aximm:1.0 S06_AXI RUSER";
  attribute X_INTERFACE_INFO of S06_AXI_rvalid : signal is "xilinx.com:interface:aximm:1.0 S06_AXI RVALID";
  attribute X_INTERFACE_INFO of S06_AXI_wdata : signal is "xilinx.com:interface:aximm:1.0 S06_AXI WDATA";
  attribute X_INTERFACE_INFO of S06_AXI_wlast : signal is "xilinx.com:interface:aximm:1.0 S06_AXI WLAST";
  attribute X_INTERFACE_INFO of S06_AXI_wready : signal is "xilinx.com:interface:aximm:1.0 S06_AXI WREADY";
  attribute X_INTERFACE_INFO of S06_AXI_wstrb : signal is "xilinx.com:interface:aximm:1.0 S06_AXI WSTRB";
  attribute X_INTERFACE_INFO of S06_AXI_wuser : signal is "xilinx.com:interface:aximm:1.0 S06_AXI WUSER";
  attribute X_INTERFACE_INFO of S06_AXI_wvalid : signal is "xilinx.com:interface:aximm:1.0 S06_AXI WVALID";
  attribute X_INTERFACE_INFO of S07_AXI_araddr : signal is "xilinx.com:interface:aximm:1.0 S07_AXI ARADDR";
  attribute X_INTERFACE_INFO of S07_AXI_arburst : signal is "xilinx.com:interface:aximm:1.0 S07_AXI ARBURST";
  attribute X_INTERFACE_INFO of S07_AXI_arcache : signal is "xilinx.com:interface:aximm:1.0 S07_AXI ARCACHE";
  attribute X_INTERFACE_INFO of S07_AXI_arid : signal is "xilinx.com:interface:aximm:1.0 S07_AXI ARID";
  attribute X_INTERFACE_INFO of S07_AXI_arlen : signal is "xilinx.com:interface:aximm:1.0 S07_AXI ARLEN";
  attribute X_INTERFACE_INFO of S07_AXI_arlock : signal is "xilinx.com:interface:aximm:1.0 S07_AXI ARLOCK";
  attribute X_INTERFACE_INFO of S07_AXI_arprot : signal is "xilinx.com:interface:aximm:1.0 S07_AXI ARPROT";
  attribute X_INTERFACE_INFO of S07_AXI_arqos : signal is "xilinx.com:interface:aximm:1.0 S07_AXI ARQOS";
  attribute X_INTERFACE_INFO of S07_AXI_arready : signal is "xilinx.com:interface:aximm:1.0 S07_AXI ARREADY";
  attribute X_INTERFACE_INFO of S07_AXI_arregion : signal is "xilinx.com:interface:aximm:1.0 S07_AXI ARREGION";
  attribute X_INTERFACE_INFO of S07_AXI_arsize : signal is "xilinx.com:interface:aximm:1.0 S07_AXI ARSIZE";
  attribute X_INTERFACE_INFO of S07_AXI_aruser : signal is "xilinx.com:interface:aximm:1.0 S07_AXI ARUSER";
  attribute X_INTERFACE_INFO of S07_AXI_arvalid : signal is "xilinx.com:interface:aximm:1.0 S07_AXI ARVALID";
  attribute X_INTERFACE_INFO of S07_AXI_awaddr : signal is "xilinx.com:interface:aximm:1.0 S07_AXI AWADDR";
  attribute X_INTERFACE_MODE of S07_AXI_awaddr : signal is "slave";
  attribute X_INTERFACE_PARAMETER of S07_AXI_awaddr : signal is "XIL_INTERFACENAME S07_AXI, DATA_WIDTH 128, PROTOCOL AXI4, FREQ_HZ 400000000, ID_WIDTH 16, ADDR_WIDTH 64, AWUSER_WIDTH 18, ARUSER_WIDTH 18, WUSER_WIDTH 17, RUSER_WIDTH 17, BUSER_WIDTH 16, READ_WRITE_MODE READ_WRITE, HAS_BURST 1, HAS_LOCK 1, HAS_PROT 1, HAS_CACHE 1, HAS_QOS 1, HAS_REGION 1, HAS_WSTRB 1, HAS_BRESP 1, HAS_RRESP 1, SUPPORTS_NARROW_BURST 1, NUM_READ_OUTSTANDING 64, NUM_WRITE_OUTSTANDING 64, MAX_BURST_LENGTH 256, PHASE 0.0, CLK_DOMAIN bd_5612_pspmc_0_0_pmc_axi_noc_axi0_clk, NUM_READ_THREADS 1, NUM_WRITE_THREADS 1, RUSER_BITS_PER_BYTE 0, WUSER_BITS_PER_BYTE 0, INSERT_VIP 0, R_TRAFFIC_CLASS BEST_EFFORT, W_TRAFFIC_CLASS BEST_EFFORT, R_LATENCY 300, R_RATE_LIMITER 10, W_RATE_LIMITER 10, R_MAX_BURST_LENGTH 256, W_MAX_BURST_LENGTH 256, PHYSICAL_LOC NOC_NMU128_X0Y2, CONNECTIONS M01_INI {read_bw {128} write_bw {128}} M00_INI {read_bw {128} write_bw {128}}, WRITE_BUFFER_SIZE 80, MY_CATEGORY noc, CATEGORY ps_pmc";
  attribute X_INTERFACE_INFO of S07_AXI_awburst : signal is "xilinx.com:interface:aximm:1.0 S07_AXI AWBURST";
  attribute X_INTERFACE_INFO of S07_AXI_awcache : signal is "xilinx.com:interface:aximm:1.0 S07_AXI AWCACHE";
  attribute X_INTERFACE_INFO of S07_AXI_awid : signal is "xilinx.com:interface:aximm:1.0 S07_AXI AWID";
  attribute X_INTERFACE_INFO of S07_AXI_awlen : signal is "xilinx.com:interface:aximm:1.0 S07_AXI AWLEN";
  attribute X_INTERFACE_INFO of S07_AXI_awlock : signal is "xilinx.com:interface:aximm:1.0 S07_AXI AWLOCK";
  attribute X_INTERFACE_INFO of S07_AXI_awprot : signal is "xilinx.com:interface:aximm:1.0 S07_AXI AWPROT";
  attribute X_INTERFACE_INFO of S07_AXI_awqos : signal is "xilinx.com:interface:aximm:1.0 S07_AXI AWQOS";
  attribute X_INTERFACE_INFO of S07_AXI_awready : signal is "xilinx.com:interface:aximm:1.0 S07_AXI AWREADY";
  attribute X_INTERFACE_INFO of S07_AXI_awregion : signal is "xilinx.com:interface:aximm:1.0 S07_AXI AWREGION";
  attribute X_INTERFACE_INFO of S07_AXI_awsize : signal is "xilinx.com:interface:aximm:1.0 S07_AXI AWSIZE";
  attribute X_INTERFACE_INFO of S07_AXI_awuser : signal is "xilinx.com:interface:aximm:1.0 S07_AXI AWUSER";
  attribute X_INTERFACE_INFO of S07_AXI_awvalid : signal is "xilinx.com:interface:aximm:1.0 S07_AXI AWVALID";
  attribute X_INTERFACE_INFO of S07_AXI_bid : signal is "xilinx.com:interface:aximm:1.0 S07_AXI BID";
  attribute X_INTERFACE_INFO of S07_AXI_bready : signal is "xilinx.com:interface:aximm:1.0 S07_AXI BREADY";
  attribute X_INTERFACE_INFO of S07_AXI_bresp : signal is "xilinx.com:interface:aximm:1.0 S07_AXI BRESP";
  attribute X_INTERFACE_INFO of S07_AXI_buser : signal is "xilinx.com:interface:aximm:1.0 S07_AXI BUSER";
  attribute X_INTERFACE_INFO of S07_AXI_bvalid : signal is "xilinx.com:interface:aximm:1.0 S07_AXI BVALID";
  attribute X_INTERFACE_INFO of S07_AXI_rdata : signal is "xilinx.com:interface:aximm:1.0 S07_AXI RDATA";
  attribute X_INTERFACE_INFO of S07_AXI_rid : signal is "xilinx.com:interface:aximm:1.0 S07_AXI RID";
  attribute X_INTERFACE_INFO of S07_AXI_rlast : signal is "xilinx.com:interface:aximm:1.0 S07_AXI RLAST";
  attribute X_INTERFACE_INFO of S07_AXI_rready : signal is "xilinx.com:interface:aximm:1.0 S07_AXI RREADY";
  attribute X_INTERFACE_INFO of S07_AXI_rresp : signal is "xilinx.com:interface:aximm:1.0 S07_AXI RRESP";
  attribute X_INTERFACE_INFO of S07_AXI_ruser : signal is "xilinx.com:interface:aximm:1.0 S07_AXI RUSER";
  attribute X_INTERFACE_INFO of S07_AXI_rvalid : signal is "xilinx.com:interface:aximm:1.0 S07_AXI RVALID";
  attribute X_INTERFACE_INFO of S07_AXI_wdata : signal is "xilinx.com:interface:aximm:1.0 S07_AXI WDATA";
  attribute X_INTERFACE_INFO of S07_AXI_wlast : signal is "xilinx.com:interface:aximm:1.0 S07_AXI WLAST";
  attribute X_INTERFACE_INFO of S07_AXI_wready : signal is "xilinx.com:interface:aximm:1.0 S07_AXI WREADY";
  attribute X_INTERFACE_INFO of S07_AXI_wstrb : signal is "xilinx.com:interface:aximm:1.0 S07_AXI WSTRB";
  attribute X_INTERFACE_INFO of S07_AXI_wuser : signal is "xilinx.com:interface:aximm:1.0 S07_AXI WUSER";
  attribute X_INTERFACE_INFO of S07_AXI_wvalid : signal is "xilinx.com:interface:aximm:1.0 S07_AXI WVALID";
begin
inst: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_bd_d758
     port map (
      M00_INI_internoc(0) => M00_INI_internoc(0),
      M01_INI_internoc(0) => M01_INI_internoc(0),
      S00_AXI_araddr(63 downto 0) => S00_AXI_araddr(63 downto 0),
      S00_AXI_arburst(1 downto 0) => S00_AXI_arburst(1 downto 0),
      S00_AXI_arcache(3 downto 0) => S00_AXI_arcache(3 downto 0),
      S00_AXI_arid(15 downto 0) => S00_AXI_arid(15 downto 0),
      S00_AXI_arlen(7 downto 0) => S00_AXI_arlen(7 downto 0),
      S00_AXI_arlock(0) => S00_AXI_arlock(0),
      S00_AXI_arprot(2 downto 0) => S00_AXI_arprot(2 downto 0),
      S00_AXI_arqos(3 downto 0) => S00_AXI_arqos(3 downto 0),
      S00_AXI_arready(0) => S00_AXI_arready(0),
      S00_AXI_arregion(3 downto 0) => S00_AXI_arregion(3 downto 0),
      S00_AXI_arsize(2 downto 0) => S00_AXI_arsize(2 downto 0),
      S00_AXI_aruser(17 downto 0) => S00_AXI_aruser(17 downto 0),
      S00_AXI_arvalid(0) => S00_AXI_arvalid(0),
      S00_AXI_awaddr(63 downto 0) => S00_AXI_awaddr(63 downto 0),
      S00_AXI_awburst(1 downto 0) => S00_AXI_awburst(1 downto 0),
      S00_AXI_awcache(3 downto 0) => S00_AXI_awcache(3 downto 0),
      S00_AXI_awid(15 downto 0) => S00_AXI_awid(15 downto 0),
      S00_AXI_awlen(7 downto 0) => S00_AXI_awlen(7 downto 0),
      S00_AXI_awlock(0) => S00_AXI_awlock(0),
      S00_AXI_awprot(2 downto 0) => S00_AXI_awprot(2 downto 0),
      S00_AXI_awqos(3 downto 0) => S00_AXI_awqos(3 downto 0),
      S00_AXI_awready(0) => S00_AXI_awready(0),
      S00_AXI_awregion(3 downto 0) => S00_AXI_awregion(3 downto 0),
      S00_AXI_awsize(2 downto 0) => S00_AXI_awsize(2 downto 0),
      S00_AXI_awuser(17 downto 0) => S00_AXI_awuser(17 downto 0),
      S00_AXI_awvalid(0) => S00_AXI_awvalid(0),
      S00_AXI_bid(15 downto 0) => S00_AXI_bid(15 downto 0),
      S00_AXI_bready(0) => S00_AXI_bready(0),
      S00_AXI_bresp(1 downto 0) => S00_AXI_bresp(1 downto 0),
      S00_AXI_bvalid(0) => S00_AXI_bvalid(0),
      S00_AXI_rdata(127 downto 0) => S00_AXI_rdata(127 downto 0),
      S00_AXI_rid(15 downto 0) => S00_AXI_rid(15 downto 0),
      S00_AXI_rlast(0) => S00_AXI_rlast(0),
      S00_AXI_rready(0) => S00_AXI_rready(0),
      S00_AXI_rresp(1 downto 0) => S00_AXI_rresp(1 downto 0),
      S00_AXI_ruser(16 downto 0) => S00_AXI_ruser(16 downto 0),
      S00_AXI_rvalid(0) => S00_AXI_rvalid(0),
      S00_AXI_wdata(127 downto 0) => S00_AXI_wdata(127 downto 0),
      S00_AXI_wlast(0) => S00_AXI_wlast(0),
      S00_AXI_wready(0) => S00_AXI_wready(0),
      S00_AXI_wstrb(15 downto 0) => S00_AXI_wstrb(15 downto 0),
      S00_AXI_wuser(16 downto 0) => S00_AXI_wuser(16 downto 0),
      S00_AXI_wvalid(0) => S00_AXI_wvalid(0),
      S01_AXI_araddr(63 downto 0) => S01_AXI_araddr(63 downto 0),
      S01_AXI_arburst(1 downto 0) => S01_AXI_arburst(1 downto 0),
      S01_AXI_arcache(3 downto 0) => S01_AXI_arcache(3 downto 0),
      S01_AXI_arid(15 downto 0) => S01_AXI_arid(15 downto 0),
      S01_AXI_arlen(7 downto 0) => S01_AXI_arlen(7 downto 0),
      S01_AXI_arlock(0) => S01_AXI_arlock(0),
      S01_AXI_arprot(2 downto 0) => S01_AXI_arprot(2 downto 0),
      S01_AXI_arqos(3 downto 0) => S01_AXI_arqos(3 downto 0),
      S01_AXI_arready(0) => S01_AXI_arready(0),
      S01_AXI_arregion(3 downto 0) => S01_AXI_arregion(3 downto 0),
      S01_AXI_arsize(2 downto 0) => S01_AXI_arsize(2 downto 0),
      S01_AXI_aruser(17 downto 0) => S01_AXI_aruser(17 downto 0),
      S01_AXI_arvalid(0) => S01_AXI_arvalid(0),
      S01_AXI_awaddr(63 downto 0) => S01_AXI_awaddr(63 downto 0),
      S01_AXI_awburst(1 downto 0) => S01_AXI_awburst(1 downto 0),
      S01_AXI_awcache(3 downto 0) => S01_AXI_awcache(3 downto 0),
      S01_AXI_awid(15 downto 0) => S01_AXI_awid(15 downto 0),
      S01_AXI_awlen(7 downto 0) => S01_AXI_awlen(7 downto 0),
      S01_AXI_awlock(0) => S01_AXI_awlock(0),
      S01_AXI_awprot(2 downto 0) => S01_AXI_awprot(2 downto 0),
      S01_AXI_awqos(3 downto 0) => S01_AXI_awqos(3 downto 0),
      S01_AXI_awready(0) => S01_AXI_awready(0),
      S01_AXI_awregion(3 downto 0) => S01_AXI_awregion(3 downto 0),
      S01_AXI_awsize(2 downto 0) => S01_AXI_awsize(2 downto 0),
      S01_AXI_awuser(17 downto 0) => S01_AXI_awuser(17 downto 0),
      S01_AXI_awvalid(0) => S01_AXI_awvalid(0),
      S01_AXI_bid(15 downto 0) => S01_AXI_bid(15 downto 0),
      S01_AXI_bready(0) => S01_AXI_bready(0),
      S01_AXI_bresp(1 downto 0) => S01_AXI_bresp(1 downto 0),
      S01_AXI_bvalid(0) => S01_AXI_bvalid(0),
      S01_AXI_rdata(127 downto 0) => S01_AXI_rdata(127 downto 0),
      S01_AXI_rid(15 downto 0) => S01_AXI_rid(15 downto 0),
      S01_AXI_rlast(0) => S01_AXI_rlast(0),
      S01_AXI_rready(0) => S01_AXI_rready(0),
      S01_AXI_rresp(1 downto 0) => S01_AXI_rresp(1 downto 0),
      S01_AXI_ruser(16 downto 0) => S01_AXI_ruser(16 downto 0),
      S01_AXI_rvalid(0) => S01_AXI_rvalid(0),
      S01_AXI_wdata(127 downto 0) => S01_AXI_wdata(127 downto 0),
      S01_AXI_wlast(0) => S01_AXI_wlast(0),
      S01_AXI_wready(0) => S01_AXI_wready(0),
      S01_AXI_wstrb(15 downto 0) => S01_AXI_wstrb(15 downto 0),
      S01_AXI_wuser(16 downto 0) => S01_AXI_wuser(16 downto 0),
      S01_AXI_wvalid(0) => S01_AXI_wvalid(0),
      S02_AXI_araddr(63 downto 0) => S02_AXI_araddr(63 downto 0),
      S02_AXI_arburst(1 downto 0) => S02_AXI_arburst(1 downto 0),
      S02_AXI_arcache(3 downto 0) => S02_AXI_arcache(3 downto 0),
      S02_AXI_arid(15 downto 0) => S02_AXI_arid(15 downto 0),
      S02_AXI_arlen(7 downto 0) => S02_AXI_arlen(7 downto 0),
      S02_AXI_arlock(0) => S02_AXI_arlock(0),
      S02_AXI_arprot(2 downto 0) => S02_AXI_arprot(2 downto 0),
      S02_AXI_arqos(3 downto 0) => S02_AXI_arqos(3 downto 0),
      S02_AXI_arready(0) => S02_AXI_arready(0),
      S02_AXI_arregion(3 downto 0) => S02_AXI_arregion(3 downto 0),
      S02_AXI_arsize(2 downto 0) => S02_AXI_arsize(2 downto 0),
      S02_AXI_aruser(17 downto 0) => S02_AXI_aruser(17 downto 0),
      S02_AXI_arvalid(0) => S02_AXI_arvalid(0),
      S02_AXI_awaddr(63 downto 0) => S02_AXI_awaddr(63 downto 0),
      S02_AXI_awburst(1 downto 0) => S02_AXI_awburst(1 downto 0),
      S02_AXI_awcache(3 downto 0) => S02_AXI_awcache(3 downto 0),
      S02_AXI_awid(15 downto 0) => S02_AXI_awid(15 downto 0),
      S02_AXI_awlen(7 downto 0) => S02_AXI_awlen(7 downto 0),
      S02_AXI_awlock(0) => S02_AXI_awlock(0),
      S02_AXI_awprot(2 downto 0) => S02_AXI_awprot(2 downto 0),
      S02_AXI_awqos(3 downto 0) => S02_AXI_awqos(3 downto 0),
      S02_AXI_awready(0) => S02_AXI_awready(0),
      S02_AXI_awregion(3 downto 0) => S02_AXI_awregion(3 downto 0),
      S02_AXI_awsize(2 downto 0) => S02_AXI_awsize(2 downto 0),
      S02_AXI_awuser(17 downto 0) => S02_AXI_awuser(17 downto 0),
      S02_AXI_awvalid(0) => S02_AXI_awvalid(0),
      S02_AXI_bid(15 downto 0) => S02_AXI_bid(15 downto 0),
      S02_AXI_bready(0) => S02_AXI_bready(0),
      S02_AXI_bresp(1 downto 0) => S02_AXI_bresp(1 downto 0),
      S02_AXI_bvalid(0) => S02_AXI_bvalid(0),
      S02_AXI_rdata(127 downto 0) => S02_AXI_rdata(127 downto 0),
      S02_AXI_rid(15 downto 0) => S02_AXI_rid(15 downto 0),
      S02_AXI_rlast(0) => S02_AXI_rlast(0),
      S02_AXI_rready(0) => S02_AXI_rready(0),
      S02_AXI_rresp(1 downto 0) => S02_AXI_rresp(1 downto 0),
      S02_AXI_ruser(16 downto 0) => S02_AXI_ruser(16 downto 0),
      S02_AXI_rvalid(0) => S02_AXI_rvalid(0),
      S02_AXI_wdata(127 downto 0) => S02_AXI_wdata(127 downto 0),
      S02_AXI_wlast(0) => S02_AXI_wlast(0),
      S02_AXI_wready(0) => S02_AXI_wready(0),
      S02_AXI_wstrb(15 downto 0) => S02_AXI_wstrb(15 downto 0),
      S02_AXI_wuser(16 downto 0) => S02_AXI_wuser(16 downto 0),
      S02_AXI_wvalid(0) => S02_AXI_wvalid(0),
      S03_AXI_araddr(63 downto 0) => S03_AXI_araddr(63 downto 0),
      S03_AXI_arburst(1 downto 0) => S03_AXI_arburst(1 downto 0),
      S03_AXI_arcache(3 downto 0) => S03_AXI_arcache(3 downto 0),
      S03_AXI_arid(15 downto 0) => S03_AXI_arid(15 downto 0),
      S03_AXI_arlen(7 downto 0) => S03_AXI_arlen(7 downto 0),
      S03_AXI_arlock(0) => S03_AXI_arlock(0),
      S03_AXI_arprot(2 downto 0) => S03_AXI_arprot(2 downto 0),
      S03_AXI_arqos(3 downto 0) => S03_AXI_arqos(3 downto 0),
      S03_AXI_arready(0) => S03_AXI_arready(0),
      S03_AXI_arregion(3 downto 0) => S03_AXI_arregion(3 downto 0),
      S03_AXI_arsize(2 downto 0) => S03_AXI_arsize(2 downto 0),
      S03_AXI_aruser(17 downto 0) => S03_AXI_aruser(17 downto 0),
      S03_AXI_arvalid(0) => S03_AXI_arvalid(0),
      S03_AXI_awaddr(63 downto 0) => S03_AXI_awaddr(63 downto 0),
      S03_AXI_awburst(1 downto 0) => S03_AXI_awburst(1 downto 0),
      S03_AXI_awcache(3 downto 0) => S03_AXI_awcache(3 downto 0),
      S03_AXI_awid(15 downto 0) => S03_AXI_awid(15 downto 0),
      S03_AXI_awlen(7 downto 0) => S03_AXI_awlen(7 downto 0),
      S03_AXI_awlock(0) => S03_AXI_awlock(0),
      S03_AXI_awprot(2 downto 0) => S03_AXI_awprot(2 downto 0),
      S03_AXI_awqos(3 downto 0) => S03_AXI_awqos(3 downto 0),
      S03_AXI_awready(0) => S03_AXI_awready(0),
      S03_AXI_awregion(3 downto 0) => S03_AXI_awregion(3 downto 0),
      S03_AXI_awsize(2 downto 0) => S03_AXI_awsize(2 downto 0),
      S03_AXI_awuser(17 downto 0) => S03_AXI_awuser(17 downto 0),
      S03_AXI_awvalid(0) => S03_AXI_awvalid(0),
      S03_AXI_bid(15 downto 0) => S03_AXI_bid(15 downto 0),
      S03_AXI_bready(0) => S03_AXI_bready(0),
      S03_AXI_bresp(1 downto 0) => S03_AXI_bresp(1 downto 0),
      S03_AXI_bvalid(0) => S03_AXI_bvalid(0),
      S03_AXI_rdata(127 downto 0) => S03_AXI_rdata(127 downto 0),
      S03_AXI_rid(15 downto 0) => S03_AXI_rid(15 downto 0),
      S03_AXI_rlast(0) => S03_AXI_rlast(0),
      S03_AXI_rready(0) => S03_AXI_rready(0),
      S03_AXI_rresp(1 downto 0) => S03_AXI_rresp(1 downto 0),
      S03_AXI_ruser(16 downto 0) => S03_AXI_ruser(16 downto 0),
      S03_AXI_rvalid(0) => S03_AXI_rvalid(0),
      S03_AXI_wdata(127 downto 0) => S03_AXI_wdata(127 downto 0),
      S03_AXI_wlast(0) => S03_AXI_wlast(0),
      S03_AXI_wready(0) => S03_AXI_wready(0),
      S03_AXI_wstrb(15 downto 0) => S03_AXI_wstrb(15 downto 0),
      S03_AXI_wuser(16 downto 0) => S03_AXI_wuser(16 downto 0),
      S03_AXI_wvalid(0) => S03_AXI_wvalid(0),
      S04_AXI_araddr(63 downto 0) => S04_AXI_araddr(63 downto 0),
      S04_AXI_arburst(1 downto 0) => S04_AXI_arburst(1 downto 0),
      S04_AXI_arcache(3 downto 0) => S04_AXI_arcache(3 downto 0),
      S04_AXI_arid(15 downto 0) => S04_AXI_arid(15 downto 0),
      S04_AXI_arlen(7 downto 0) => S04_AXI_arlen(7 downto 0),
      S04_AXI_arlock(0) => S04_AXI_arlock(0),
      S04_AXI_arprot(2 downto 0) => S04_AXI_arprot(2 downto 0),
      S04_AXI_arqos(3 downto 0) => S04_AXI_arqos(3 downto 0),
      S04_AXI_arready(0) => S04_AXI_arready(0),
      S04_AXI_arregion(3 downto 0) => S04_AXI_arregion(3 downto 0),
      S04_AXI_arsize(2 downto 0) => S04_AXI_arsize(2 downto 0),
      S04_AXI_aruser(17 downto 0) => S04_AXI_aruser(17 downto 0),
      S04_AXI_arvalid(0) => S04_AXI_arvalid(0),
      S04_AXI_awaddr(63 downto 0) => S04_AXI_awaddr(63 downto 0),
      S04_AXI_awburst(1 downto 0) => S04_AXI_awburst(1 downto 0),
      S04_AXI_awcache(3 downto 0) => S04_AXI_awcache(3 downto 0),
      S04_AXI_awid(15 downto 0) => S04_AXI_awid(15 downto 0),
      S04_AXI_awlen(7 downto 0) => S04_AXI_awlen(7 downto 0),
      S04_AXI_awlock(0) => S04_AXI_awlock(0),
      S04_AXI_awprot(2 downto 0) => S04_AXI_awprot(2 downto 0),
      S04_AXI_awqos(3 downto 0) => S04_AXI_awqos(3 downto 0),
      S04_AXI_awready(0) => S04_AXI_awready(0),
      S04_AXI_awregion(3 downto 0) => S04_AXI_awregion(3 downto 0),
      S04_AXI_awsize(2 downto 0) => S04_AXI_awsize(2 downto 0),
      S04_AXI_awuser(17 downto 0) => S04_AXI_awuser(17 downto 0),
      S04_AXI_awvalid(0) => S04_AXI_awvalid(0),
      S04_AXI_bid(15 downto 0) => S04_AXI_bid(15 downto 0),
      S04_AXI_bready(0) => S04_AXI_bready(0),
      S04_AXI_bresp(1 downto 0) => S04_AXI_bresp(1 downto 0),
      S04_AXI_bvalid(0) => S04_AXI_bvalid(0),
      S04_AXI_rdata(127 downto 0) => S04_AXI_rdata(127 downto 0),
      S04_AXI_rid(15 downto 0) => S04_AXI_rid(15 downto 0),
      S04_AXI_rlast(0) => S04_AXI_rlast(0),
      S04_AXI_rready(0) => S04_AXI_rready(0),
      S04_AXI_rresp(1 downto 0) => S04_AXI_rresp(1 downto 0),
      S04_AXI_ruser(16 downto 0) => S04_AXI_ruser(16 downto 0),
      S04_AXI_rvalid(0) => S04_AXI_rvalid(0),
      S04_AXI_wdata(127 downto 0) => S04_AXI_wdata(127 downto 0),
      S04_AXI_wlast(0) => S04_AXI_wlast(0),
      S04_AXI_wready(0) => S04_AXI_wready(0),
      S04_AXI_wstrb(15 downto 0) => S04_AXI_wstrb(15 downto 0),
      S04_AXI_wuser(16 downto 0) => S04_AXI_wuser(16 downto 0),
      S04_AXI_wvalid(0) => S04_AXI_wvalid(0),
      S05_AXI_araddr(63 downto 0) => S05_AXI_araddr(63 downto 0),
      S05_AXI_arburst(1 downto 0) => S05_AXI_arburst(1 downto 0),
      S05_AXI_arcache(3 downto 0) => S05_AXI_arcache(3 downto 0),
      S05_AXI_arid(15 downto 0) => S05_AXI_arid(15 downto 0),
      S05_AXI_arlen(7 downto 0) => S05_AXI_arlen(7 downto 0),
      S05_AXI_arlock(0) => S05_AXI_arlock(0),
      S05_AXI_arprot(2 downto 0) => S05_AXI_arprot(2 downto 0),
      S05_AXI_arqos(3 downto 0) => S05_AXI_arqos(3 downto 0),
      S05_AXI_arready(0) => S05_AXI_arready(0),
      S05_AXI_arregion(3 downto 0) => S05_AXI_arregion(3 downto 0),
      S05_AXI_arsize(2 downto 0) => S05_AXI_arsize(2 downto 0),
      S05_AXI_aruser(17 downto 0) => S05_AXI_aruser(17 downto 0),
      S05_AXI_arvalid(0) => S05_AXI_arvalid(0),
      S05_AXI_awaddr(63 downto 0) => S05_AXI_awaddr(63 downto 0),
      S05_AXI_awburst(1 downto 0) => S05_AXI_awburst(1 downto 0),
      S05_AXI_awcache(3 downto 0) => S05_AXI_awcache(3 downto 0),
      S05_AXI_awid(15 downto 0) => S05_AXI_awid(15 downto 0),
      S05_AXI_awlen(7 downto 0) => S05_AXI_awlen(7 downto 0),
      S05_AXI_awlock(0) => S05_AXI_awlock(0),
      S05_AXI_awprot(2 downto 0) => S05_AXI_awprot(2 downto 0),
      S05_AXI_awqos(3 downto 0) => S05_AXI_awqos(3 downto 0),
      S05_AXI_awready(0) => S05_AXI_awready(0),
      S05_AXI_awregion(3 downto 0) => S05_AXI_awregion(3 downto 0),
      S05_AXI_awsize(2 downto 0) => S05_AXI_awsize(2 downto 0),
      S05_AXI_awuser(17 downto 0) => S05_AXI_awuser(17 downto 0),
      S05_AXI_awvalid(0) => S05_AXI_awvalid(0),
      S05_AXI_bid(15 downto 0) => S05_AXI_bid(15 downto 0),
      S05_AXI_bready(0) => S05_AXI_bready(0),
      S05_AXI_bresp(1 downto 0) => S05_AXI_bresp(1 downto 0),
      S05_AXI_bvalid(0) => S05_AXI_bvalid(0),
      S05_AXI_rdata(127 downto 0) => S05_AXI_rdata(127 downto 0),
      S05_AXI_rid(15 downto 0) => S05_AXI_rid(15 downto 0),
      S05_AXI_rlast(0) => S05_AXI_rlast(0),
      S05_AXI_rready(0) => S05_AXI_rready(0),
      S05_AXI_rresp(1 downto 0) => S05_AXI_rresp(1 downto 0),
      S05_AXI_ruser(16 downto 0) => S05_AXI_ruser(16 downto 0),
      S05_AXI_rvalid(0) => S05_AXI_rvalid(0),
      S05_AXI_wdata(127 downto 0) => S05_AXI_wdata(127 downto 0),
      S05_AXI_wlast(0) => S05_AXI_wlast(0),
      S05_AXI_wready(0) => S05_AXI_wready(0),
      S05_AXI_wstrb(15 downto 0) => S05_AXI_wstrb(15 downto 0),
      S05_AXI_wuser(16 downto 0) => S05_AXI_wuser(16 downto 0),
      S05_AXI_wvalid(0) => S05_AXI_wvalid(0),
      S06_AXI_araddr(63 downto 0) => S06_AXI_araddr(63 downto 0),
      S06_AXI_arburst(1 downto 0) => S06_AXI_arburst(1 downto 0),
      S06_AXI_arcache(3 downto 0) => S06_AXI_arcache(3 downto 0),
      S06_AXI_arid(15 downto 0) => S06_AXI_arid(15 downto 0),
      S06_AXI_arlen(7 downto 0) => S06_AXI_arlen(7 downto 0),
      S06_AXI_arlock(0) => S06_AXI_arlock(0),
      S06_AXI_arprot(2 downto 0) => S06_AXI_arprot(2 downto 0),
      S06_AXI_arqos(3 downto 0) => S06_AXI_arqos(3 downto 0),
      S06_AXI_arready(0) => S06_AXI_arready(0),
      S06_AXI_arregion(3 downto 0) => S06_AXI_arregion(3 downto 0),
      S06_AXI_arsize(2 downto 0) => S06_AXI_arsize(2 downto 0),
      S06_AXI_aruser(17 downto 0) => S06_AXI_aruser(17 downto 0),
      S06_AXI_arvalid(0) => S06_AXI_arvalid(0),
      S06_AXI_awaddr(63 downto 0) => S06_AXI_awaddr(63 downto 0),
      S06_AXI_awburst(1 downto 0) => S06_AXI_awburst(1 downto 0),
      S06_AXI_awcache(3 downto 0) => S06_AXI_awcache(3 downto 0),
      S06_AXI_awid(15 downto 0) => S06_AXI_awid(15 downto 0),
      S06_AXI_awlen(7 downto 0) => S06_AXI_awlen(7 downto 0),
      S06_AXI_awlock(0) => S06_AXI_awlock(0),
      S06_AXI_awprot(2 downto 0) => S06_AXI_awprot(2 downto 0),
      S06_AXI_awqos(3 downto 0) => S06_AXI_awqos(3 downto 0),
      S06_AXI_awready(0) => S06_AXI_awready(0),
      S06_AXI_awregion(3 downto 0) => S06_AXI_awregion(3 downto 0),
      S06_AXI_awsize(2 downto 0) => S06_AXI_awsize(2 downto 0),
      S06_AXI_awuser(17 downto 0) => S06_AXI_awuser(17 downto 0),
      S06_AXI_awvalid(0) => S06_AXI_awvalid(0),
      S06_AXI_bid(15 downto 0) => S06_AXI_bid(15 downto 0),
      S06_AXI_bready(0) => S06_AXI_bready(0),
      S06_AXI_bresp(1 downto 0) => S06_AXI_bresp(1 downto 0),
      S06_AXI_bvalid(0) => S06_AXI_bvalid(0),
      S06_AXI_rdata(127 downto 0) => S06_AXI_rdata(127 downto 0),
      S06_AXI_rid(15 downto 0) => S06_AXI_rid(15 downto 0),
      S06_AXI_rlast(0) => S06_AXI_rlast(0),
      S06_AXI_rready(0) => S06_AXI_rready(0),
      S06_AXI_rresp(1 downto 0) => S06_AXI_rresp(1 downto 0),
      S06_AXI_ruser(16 downto 0) => S06_AXI_ruser(16 downto 0),
      S06_AXI_rvalid(0) => S06_AXI_rvalid(0),
      S06_AXI_wdata(127 downto 0) => S06_AXI_wdata(127 downto 0),
      S06_AXI_wlast(0) => S06_AXI_wlast(0),
      S06_AXI_wready(0) => S06_AXI_wready(0),
      S06_AXI_wstrb(15 downto 0) => S06_AXI_wstrb(15 downto 0),
      S06_AXI_wuser(16 downto 0) => S06_AXI_wuser(16 downto 0),
      S06_AXI_wvalid(0) => S06_AXI_wvalid(0),
      S07_AXI_araddr(63 downto 0) => S07_AXI_araddr(63 downto 0),
      S07_AXI_arburst(1 downto 0) => S07_AXI_arburst(1 downto 0),
      S07_AXI_arcache(3 downto 0) => S07_AXI_arcache(3 downto 0),
      S07_AXI_arid(15 downto 0) => S07_AXI_arid(15 downto 0),
      S07_AXI_arlen(7 downto 0) => S07_AXI_arlen(7 downto 0),
      S07_AXI_arlock(0) => S07_AXI_arlock(0),
      S07_AXI_arprot(2 downto 0) => S07_AXI_arprot(2 downto 0),
      S07_AXI_arqos(3 downto 0) => S07_AXI_arqos(3 downto 0),
      S07_AXI_arready(0) => S07_AXI_arready(0),
      S07_AXI_arregion(3 downto 0) => S07_AXI_arregion(3 downto 0),
      S07_AXI_arsize(2 downto 0) => S07_AXI_arsize(2 downto 0),
      S07_AXI_aruser(17 downto 0) => S07_AXI_aruser(17 downto 0),
      S07_AXI_arvalid(0) => S07_AXI_arvalid(0),
      S07_AXI_awaddr(63 downto 0) => S07_AXI_awaddr(63 downto 0),
      S07_AXI_awburst(1 downto 0) => S07_AXI_awburst(1 downto 0),
      S07_AXI_awcache(3 downto 0) => S07_AXI_awcache(3 downto 0),
      S07_AXI_awid(15 downto 0) => S07_AXI_awid(15 downto 0),
      S07_AXI_awlen(7 downto 0) => S07_AXI_awlen(7 downto 0),
      S07_AXI_awlock(0) => S07_AXI_awlock(0),
      S07_AXI_awprot(2 downto 0) => S07_AXI_awprot(2 downto 0),
      S07_AXI_awqos(3 downto 0) => S07_AXI_awqos(3 downto 0),
      S07_AXI_awready(0) => S07_AXI_awready(0),
      S07_AXI_awregion(3 downto 0) => S07_AXI_awregion(3 downto 0),
      S07_AXI_awsize(2 downto 0) => S07_AXI_awsize(2 downto 0),
      S07_AXI_awuser(17 downto 0) => S07_AXI_awuser(17 downto 0),
      S07_AXI_awvalid(0) => S07_AXI_awvalid(0),
      S07_AXI_bid(15 downto 0) => S07_AXI_bid(15 downto 0),
      S07_AXI_bready(0) => S07_AXI_bready(0),
      S07_AXI_bresp(1 downto 0) => S07_AXI_bresp(1 downto 0),
      S07_AXI_buser(15 downto 0) => S07_AXI_buser(15 downto 0),
      S07_AXI_bvalid(0) => S07_AXI_bvalid(0),
      S07_AXI_rdata(127 downto 0) => S07_AXI_rdata(127 downto 0),
      S07_AXI_rid(15 downto 0) => S07_AXI_rid(15 downto 0),
      S07_AXI_rlast(0) => S07_AXI_rlast(0),
      S07_AXI_rready(0) => S07_AXI_rready(0),
      S07_AXI_rresp(1 downto 0) => S07_AXI_rresp(1 downto 0),
      S07_AXI_ruser(16 downto 0) => S07_AXI_ruser(16 downto 0),
      S07_AXI_rvalid(0) => S07_AXI_rvalid(0),
      S07_AXI_wdata(127 downto 0) => S07_AXI_wdata(127 downto 0),
      S07_AXI_wlast(0) => S07_AXI_wlast(0),
      S07_AXI_wready(0) => S07_AXI_wready(0),
      S07_AXI_wstrb(15 downto 0) => S07_AXI_wstrb(15 downto 0),
      S07_AXI_wuser(16 downto 0) => S07_AXI_wuser(16 downto 0),
      S07_AXI_wvalid(0) => S07_AXI_wvalid(0),
      aclk0 => '0',
      aclk1 => aclk1,
      aclk2 => aclk2,
      aclk3 => aclk3,
      aclk4 => aclk4,
      aclk5 => aclk5,
      aclk6 => aclk6,
      aclk7 => aclk7,
      aclk8 => aclk8
    );
end STRUCTURE;
