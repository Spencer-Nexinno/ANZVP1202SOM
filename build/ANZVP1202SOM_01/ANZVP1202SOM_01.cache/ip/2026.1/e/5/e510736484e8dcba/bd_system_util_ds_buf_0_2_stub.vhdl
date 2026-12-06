-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2026.1 (lin64) Build 6511674 Tue Jun 16 11:01:26 MDT 2026
-- Date        : Sun Dec  6 11:50:43 2026
-- Host        : eelab02-cto running 64-bit Ubuntu 26.04.1 LTS
-- Command     : write_vhdl -force -mode synth_stub -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
--               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ bd_system_util_ds_buf_0_2_stub.vhdl
-- Design      : bd_system_util_ds_buf_0_2
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xcvp1202-vsva2785-1MP-i-S
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  Port ( 
    IBUFDS_GTME5_I : in STD_LOGIC_VECTOR ( 0 to 0 );
    IBUFDS_GTME5_IB : in STD_LOGIC_VECTOR ( 0 to 0 );
    IBUFDS_GTME5_CEB : in STD_LOGIC_VECTOR ( 0 to 0 );
    IBUFDS_GTME5_O : out STD_LOGIC_VECTOR ( 0 to 0 );
    IBUFDS_GTME5_ODIV2 : out STD_LOGIC_VECTOR ( 0 to 0 )
  );

  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "bd_system_util_ds_buf_0_2,util_ds_buf,{}";
  attribute core_generation_info : string;
  attribute core_generation_info of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "bd_system_util_ds_buf_0_2,util_ds_buf,{x_ipProduct=Vivado 2026.1,x_ipVendor=xilinx.com,x_ipLibrary=ip,x_ipName=util_ds_buf,x_ipVersion=2.2,x_ipCoreRevision=10,x_ipLanguage=VERILOG,x_ipSimLanguage=MIXED,C_SIZE=1,C_BUF_TYPE=ibufds_gtme5,C_BUFGCE_DIV=1,C_BUFG_GT_SYNC=0,C_OBUFDS_GTE5_ADV=00,C_REFCLK_ICNTL_TX=00000,C_SIM_DEVICE=VERSAL_AI_CORE_ES1,C_DIVBY2=0}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "yes";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix;

architecture stub of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  attribute syn_black_box : boolean;
  attribute black_box_pad_pin : string;
  attribute syn_black_box of stub : architecture is true;
  attribute black_box_pad_pin of stub : architecture is "IBUFDS_GTME5_I[0:0],IBUFDS_GTME5_IB[0:0],IBUFDS_GTME5_CEB[0:0],IBUFDS_GTME5_O[0:0],IBUFDS_GTME5_ODIV2[0:0]";
  attribute x_interface_info : string;
  attribute x_interface_info of IBUFDS_GTME5_I : signal is "xilinx.com:interface:diff_clock:1.0 CLK_IN_D1 CLK_P";
  attribute x_interface_mode : string;
  attribute x_interface_mode of IBUFDS_GTME5_I : signal is "slave CLK_IN_D1";
  attribute x_interface_parameter : string;
  attribute x_interface_parameter of IBUFDS_GTME5_I : signal is "XIL_INTERFACENAME CLK_IN_D1, BOARD.ASSOCIATED_PARAM DIFF_CLK_IN_BOARD_INTERFACE, CAN_DEBUG false, FREQ_HZ 156250000";
  attribute x_interface_info of IBUFDS_GTME5_IB : signal is "xilinx.com:interface:diff_clock:1.0 CLK_IN_D1 CLK_N";
  attribute x_interface_info of IBUFDS_GTME5_O : signal is "xilinx.com:signal:clock:1.0 IBUFDS_GTME5_O CLK";
  attribute x_interface_mode of IBUFDS_GTME5_O : signal is "slave IBUFDS_GTME5_O";
  attribute x_interface_parameter of IBUFDS_GTME5_O : signal is "XIL_INTERFACENAME IBUFDS_GTME5_O, FREQ_HZ 156250000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_system_util_ds_buf_0_2_IBUFDS_GTME5_O, INSERT_VIP 0";
  attribute x_interface_info of IBUFDS_GTME5_ODIV2 : signal is "xilinx.com:signal:clock:1.0 IBUFDS_GTME5_ODIV2 CLK";
  attribute x_interface_mode of IBUFDS_GTME5_ODIV2 : signal is "slave IBUFDS_GTME5_ODIV2";
  attribute x_interface_parameter of IBUFDS_GTME5_ODIV2 : signal is "XIL_INTERFACENAME IBUFDS_GTME5_ODIV2, FREQ_HZ 156250000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_system_util_ds_buf_0_2_IBUFDS_GTME5_ODIV2, INSERT_VIP 0";
  attribute x_core_info : string;
  attribute x_core_info of stub : architecture is "util_ds_buf,Vivado 2026.1";
begin
end;
