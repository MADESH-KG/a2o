# Vivado 2025 VCU-118 Pinout Constraints
# A2O POWER Processor Core

# VCU-118 System Clock (125 MHz LVDS differential)
# Reference: VCU-118 User Guide (UG1224), 125 MHz SYSCLK
set_property PACKAGE_PIN E12 [get_ports sysclk_125mhz_p]
set_property PACKAGE_PIN D12 [get_ports sysclk_125mhz_n]
set_property IOSTANDARD LVDS [get_ports sysclk_125mhz_p]
set_property IOSTANDARD LVDS [get_ports sysclk_125mhz_n]

# TODO: Add other I/O constraints as needed:
# - GPIO LEDs for debug (8 LEDs available, see Phase 9 of plan)
# - UART for debug console (USB-UART bridge available)
# - Any other board-specific I/O
