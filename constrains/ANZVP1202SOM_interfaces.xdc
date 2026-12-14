create_clock -name QSFP3_REFCLK -period 6.400 [get_ports {Bank106_GT_REFCLK_clk_p[0]}]
create_clock -name QSFP1_REFCLK -period 6.400 [get_ports {Bank200_GT_REFCLK_clk_p[0]}]
create_clock -name QSFP2_REFCLK -period 6.400 [get_ports {Bank206_GT_REFCLK_clk_p[0]}]

# The DIP switches and UART pins are asynchronous to clk_pl_0. GPIO outputs
# are not used; exclude their unused timing paths rather than inventing delays.
set_false_path -from [get_ports {PL_GPIO_tri_io[*]}]
set_false_path -to [get_ports {PL_GPIO_tri_io[*]}]
set_false_path -from [get_ports PL_UART_rxd]
set_false_path -to [get_ports PL_UART_txd]

set_property PACKAGE_PIN Y9 [get_ports {Bank106_GT_REFCLK_clk_p[0]}]
set_property PACKAGE_PIN Y8 [get_ports {Bank106_GT_REFCLK_clk_n[0]}]
set_property PACKAGE_PIN AW47 [get_ports {Bank200_GT_REFCLK_clk_p[0]}]
set_property PACKAGE_PIN AW48 [get_ports {Bank200_GT_REFCLK_clk_n[0]}]
set_property PACKAGE_PIN V45 [get_ports {Bank206_GT_REFCLK_clk_p[0]}]
set_property PACKAGE_PIN V46 [get_ports {Bank206_GT_REFCLK_clk_n[0]}]
# Bank 106, QSFP3: 4 GTYP lanes
set_property PACKAGE_PIN AB4 [get_ports {bank106_GT_Serial_grx_p[0]}]
set_property PACKAGE_PIN AB3 [get_ports {bank106_GT_Serial_grx_n[0]}]
set_property PACKAGE_PIN AA2 [get_ports {bank106_GT_Serial_grx_p[1]}]
set_property PACKAGE_PIN AA1 [get_ports {bank106_GT_Serial_grx_n[1]}]
set_property PACKAGE_PIN W2 [get_ports {bank106_GT_Serial_grx_p[2]}]
set_property PACKAGE_PIN W1 [get_ports {bank106_GT_Serial_grx_n[2]}]
set_property PACKAGE_PIN V4 [get_ports {bank106_GT_Serial_grx_p[3]}]
set_property PACKAGE_PIN V3 [get_ports {bank106_GT_Serial_grx_n[3]}]
set_property PACKAGE_PIN AH5 [get_ports {bank106_GT_Serial_gtx_p[0]}]
set_property PACKAGE_PIN AH4 [get_ports {bank106_GT_Serial_gtx_n[0]}]
set_property PACKAGE_PIN AG7 [get_ports {bank106_GT_Serial_gtx_p[1]}]
set_property PACKAGE_PIN AG6 [get_ports {bank106_GT_Serial_gtx_n[1]}]
set_property PACKAGE_PIN AF5 [get_ports {bank106_GT_Serial_gtx_p[2]}]
set_property PACKAGE_PIN AF4 [get_ports {bank106_GT_Serial_gtx_n[2]}]
set_property PACKAGE_PIN AE7 [get_ports {bank106_GT_Serial_gtx_p[3]}]
set_property PACKAGE_PIN AE6 [get_ports {bank106_GT_Serial_gtx_n[3]}]

# Bank 200, QSFP1 (BNak200): 4 GTYP lanes.
# The SOM schematic numbers GTYP lanes P0..P3 opposite to the QSFP connector
# net names: GTYP lane0 = GTY_B200_TX3/RX3, lane3 = TX0/RX0.  The gtwiz IP has
# CONFIG.CHANNEL_ORDERING {} set and cannot swap channels, so the indices
# below are reversed relative to the CSV net numbering.  Do not "restore"
# connector order here - that is the bug this fix corrects.
set_property PACKAGE_PIN BM37 [get_ports {bank200_GT_Serial_grx_p[0]}]  ;# GTYP lane0 = GTY_B200_RX3_P
set_property PACKAGE_PIN BN37 [get_ports {bank200_GT_Serial_grx_n[0]}]
set_property PACKAGE_PIN BM39 [get_ports {bank200_GT_Serial_grx_p[1]}]  ;# GTYP lane1 = GTY_B200_RX2_P
set_property PACKAGE_PIN BN39 [get_ports {bank200_GT_Serial_grx_n[1]}]
set_property PACKAGE_PIN BM41 [get_ports {bank200_GT_Serial_grx_p[2]}]  ;# GTYP lane2 = GTY_B200_RX1_P
set_property PACKAGE_PIN BN41 [get_ports {bank200_GT_Serial_grx_n[2]}]
set_property PACKAGE_PIN BM43 [get_ports {bank200_GT_Serial_grx_p[3]}]  ;# GTYP lane3 = GTY_B200_RX0_P
set_property PACKAGE_PIN BN43 [get_ports {bank200_GT_Serial_grx_n[3]}]
set_property PACKAGE_PIN BJ36 [get_ports {bank200_GT_Serial_gtx_p[0]}]  ;# GTYP lane0 = GTY_B200_TX3_P
set_property PACKAGE_PIN BK36 [get_ports {bank200_GT_Serial_gtx_n[0]}]
set_property PACKAGE_PIN BG37 [get_ports {bank200_GT_Serial_gtx_p[1]}]  ;# GTYP lane1 = GTY_B200_TX2_P
set_property PACKAGE_PIN BH37 [get_ports {bank200_GT_Serial_gtx_n[1]}]
set_property PACKAGE_PIN BJ38 [get_ports {bank200_GT_Serial_gtx_p[2]}]  ;# GTYP lane2 = GTY_B200_TX1_P
set_property PACKAGE_PIN BK38 [get_ports {bank200_GT_Serial_gtx_n[2]}]
set_property PACKAGE_PIN BG39 [get_ports {bank200_GT_Serial_gtx_p[3]}]  ;# GTYP lane3 = GTY_B200_TX0_P
set_property PACKAGE_PIN BH39 [get_ports {bank200_GT_Serial_gtx_n[3]}]

# Bank 206, QSFP2: 4 GTM lanes
set_property PACKAGE_PIN AC52 [get_ports {bank206_GT_Serial_grx_p[0]}]
set_property PACKAGE_PIN AC53 [get_ports {bank206_GT_Serial_grx_n[0]}]
set_property PACKAGE_PIN AA52 [get_ports {bank206_GT_Serial_grx_p[1]}]
set_property PACKAGE_PIN AA53 [get_ports {bank206_GT_Serial_grx_n[1]}]
set_property PACKAGE_PIN Y50 [get_ports {bank206_GT_Serial_grx_p[2]}]
set_property PACKAGE_PIN Y51 [get_ports {bank206_GT_Serial_grx_n[2]}]
set_property PACKAGE_PIN W52 [get_ports {bank206_GT_Serial_grx_p[3]}]
set_property PACKAGE_PIN W53 [get_ports {bank206_GT_Serial_grx_n[3]}]
set_property PACKAGE_PIN AF49 [get_ports {bank206_GT_Serial_gtx_p[0]}]
set_property PACKAGE_PIN AF50 [get_ports {bank206_GT_Serial_gtx_n[0]}]
set_property PACKAGE_PIN AE47 [get_ports {bank206_GT_Serial_gtx_p[1]}]
set_property PACKAGE_PIN AE48 [get_ports {bank206_GT_Serial_gtx_n[1]}]
set_property PACKAGE_PIN AD49 [get_ports {bank206_GT_Serial_gtx_p[2]}]
set_property PACKAGE_PIN AD50 [get_ports {bank206_GT_Serial_gtx_n[2]}]
set_property PACKAGE_PIN AC47 [get_ports {bank206_GT_Serial_gtx_p[3]}]
set_property PACKAGE_PIN AC48 [get_ports {bank206_GT_Serial_gtx_n[3]}]

set_property PACKAGE_PIN N35 [get_ports {PL_GPIO_tri_io[0]}]
set_property PACKAGE_PIN P35 [get_ports {PL_GPIO_tri_io[1]}]
set_property PACKAGE_PIN N34 [get_ports {PL_GPIO_tri_io[2]}]
set_property PACKAGE_PIN P34 [get_ports {PL_GPIO_tri_io[3]}]
set_property DELAY_VALUE_XPHY 0 [get_ports {PL_GPIO_tri_io[3]}]
set_property IOSTANDARD LVCMOS15 [get_ports {PL_GPIO_tri_io[3]}]
set_property IOSTANDARD LVCMOS15 [get_ports {PL_GPIO_tri_io[2]}]
set_property IOSTANDARD LVCMOS15 [get_ports {PL_GPIO_tri_io[1]}]
set_property IOSTANDARD LVCMOS15 [get_ports {PL_GPIO_tri_io[0]}]
set_property PACKAGE_PIN U33 [get_ports PL_UART_rxd]
set_property PACKAGE_PIN T33 [get_ports PL_UART_txd]
set_property IOSTANDARD LVCMOS15 [get_ports PL_UART_rxd]
set_property IOSTANDARD LVCMOS15 [get_ports PL_UART_txd]
