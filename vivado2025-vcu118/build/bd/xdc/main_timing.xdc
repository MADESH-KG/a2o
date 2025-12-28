# Vivado 2025 VCU-118 Timing Constraints
# A2O POWER Processor Core - Single Clock Design

# Input clock from VCU-118 SYSCLK (125 MHz differential)
create_clock -period 8.000 -name sysclk_125mhz [get_ports sysclk_125mhz_p]

# Generated clock from Clock Wizard
# Initial target: 50 MHz (period 20.000 ns)
# This will be optimized upward to 75/100/125 MHz after initial success
create_generated_clock -name clk_core \
    -source [get_pins clk_wiz_0/clk_in1] \
    -multiply_by 2 \
    -divide_by 5 \
    [get_pins clk_wiz_0/clk_out1]

# Timing exceptions between clock domains
set_false_path -from [get_clocks sysclk_125mhz] -to [get_clocks clk_core]
set_false_path -from [get_clocks clk_core] -to [get_clocks sysclk_125mhz]

# Note: Removed clk2x and clk4x from original design
# The /dev RTL refactoring simplified arrays to use clk1x only
# This significantly improves timing closure for FPGA implementation
