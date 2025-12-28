# Vivado 2025 VCU-118 Pinout Constraints
# A2O POWER Processor Core
# Reference: xilinx-vcu-118-reference.xdc (from UG1224 v1.5)

##############################################################################
## System Clock - 125 MHz LVDS (SI5335A U122 -> Bank 64)
## Reference: Section 3.7 Table 3-7
##############################################################################
set_property PACKAGE_PIN AY24 [get_ports sysclk_125mhz_p]
set_property PACKAGE_PIN AY23 [get_ports sysclk_125mhz_n]
set_property IOSTANDARD LVDS [get_ports sysclk_125mhz_p]
set_property IOSTANDARD LVDS [get_ports sysclk_125mhz_n]

##############################################################################
## GPIO LEDs (8 total) - Active-High, LVCMOS12
## See Phase 9 of implementation plan for debug signal mapping
## Reference: Section 3.29 Table 3-29
##############################################################################
# Uncomment when debug LED support is added to c_wrapper.v
# set_property PACKAGE_PIN AT32 [get_ports {led[0]}]  ;# DS7  - Heartbeat
# set_property PACKAGE_PIN AV34 [get_ports {led[1]}]  ;# DS6  - Core reset state
# set_property PACKAGE_PIN AY30 [get_ports {led[2]}]  ;# DS8  - Instruction fetch
# set_property PACKAGE_PIN BB32 [get_ports {led[3]}]  ;# DS9  - Load/Store active
# set_property PACKAGE_PIN BF32 [get_ports {led[4]}]  ;# DS10 - FPU operation
# set_property PACKAGE_PIN AU37 [get_ports {led[5]}]  ;# DS12 - Interrupt pending
# set_property PACKAGE_PIN AV36 [get_ports {led[6]}]  ;# DS13 - MMU TLB miss
# set_property PACKAGE_PIN BA37 [get_ports {led[7]}]  ;# DS18 - Error condition
# set_property IOSTANDARD LVCMOS12 [get_ports {led[*]}]

##############################################################################
## USB UART - Silicon Labs CP2105GM Dual USB-to-UART Bridge (U34)
## Reference: Section 3.26 Table 3-26
##############################################################################
# Uncomment when UART support is added
# set_property PACKAGE_PIN AW25 [get_ports uart_rxd]  ;# FPGA RX (from CP2105 TX)
# set_property PACKAGE_PIN BB21 [get_ports uart_txd]  ;# FPGA TX (to CP2105 RX)
# set_property IOSTANDARD LVCMOS18 [get_ports uart_rxd]
# set_property IOSTANDARD LVCMOS18 [get_ports uart_txd]

##############################################################################
## CPU Reset Pushbutton (SW5) - Active-High, LVCMOS12
## Reference: Section 3.29 Table 3-29
##############################################################################
# Uncomment if external reset button needed
# set_property PACKAGE_PIN L19 [get_ports cpu_reset_btn]
# set_property IOSTANDARD LVCMOS12 [get_ports cpu_reset_btn]

##############################################################################
## Notes:
## - Full VCU-118 pinout available in xilinx-vcu-118-reference.xdc
## - Add additional I/O constraints as needed for your application
## - Directional pushbuttons (5), DIP switches (4), Ethernet PHY all available
##############################################################################
