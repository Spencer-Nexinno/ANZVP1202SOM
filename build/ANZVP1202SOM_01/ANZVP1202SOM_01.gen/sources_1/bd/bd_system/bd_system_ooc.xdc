################################################################################

# This XDC is used only for OOC mode of synthesis, implementation
# This constraints file contains default clock frequencies to be used during
# out-of-context flows such as OOC Synthesis and Hierarchical Designs.
# This constraints file is not used in normal top-down synthesis (default flow
# of Vivado)
################################################################################
create_clock -name LPDDR4_CLK1_clk_p -period 5 [get_ports LPDDR4_CLK1_clk_p]
create_clock -name LPDDR4_CLK2_clk_p -period 5 [get_ports LPDDR4_CLK2_clk_p]
create_clock -name LPDDR4_CLK3_clk_p -period 4.995 [get_ports LPDDR4_CLK3_clk_p]
create_clock -name Bank106_GT_REFCLK_clk_p -period 6.400 [get_ports Bank106_GT_REFCLK_clk_p]
create_clock -name Bank200_GT_REFCLK_clk_p -period 6.400 [get_ports Bank200_GT_REFCLK_clk_p]
create_clock -name Bank206_GT_REFCLK_clk_p -period 6.400 [get_ports Bank206_GT_REFCLK_clk_p]

################################################################################