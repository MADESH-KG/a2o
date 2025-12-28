# A2O POWER Processor - Vivado 2025 / VCU-118 Build

This branch contains the A2O POWER processor core upgraded for **Vivado 2025** targeting the **Xilinx VCU-118 evaluation board** (xcvu9p-flga2104-2-i).

## Overview

- **Target FPGA**: Virtex UltraScale+ xcvu9p-flga2104-2-i (VCU-118)
- **Vivado Version**: 2025.x
- **Clock**: 125 MHz SYSCLK input, 50 MHz core (initial target, can be optimized to 100-150 MHz)
- **Architecture**: Single-thread configuration (SMT support available)
- **RTL Source**: Improved RTL from `/dev` branch with clock refactoring and bug fixes

## Key Changes from Original `/rel` Build

1. **Clock Simplification**: Single-clock design (clk only) vs. original multi-clock (clk/clk2x/clk4x)
   - Simplified arrays to use clk1x only
   - Better FPGA timing closure
   - Refactored nclk[] vector to separate clk/rst signals

2. **RTL Improvements** (ported from `/dev`):
   - Critical syntax fixes
   - Yosys compatibility improvements
   - Store queue workaround (STORE_CREDITS=4)
   - Parameter updates for completion control

3. **FPGA Upgrade**:
   - VU3P (395K LUTs) → VU9P (1.1M LUTs)
   - Plenty of resource headroom for the A2O core (~300-500K LUTs expected)

## Directory Structure

```
vivado2025-vcu118/
├── rtl/
│   ├── trilib/          # Technology-independent library (from /dev)
│   ├── work/            # Core RTL modules (from /dev)
│   └── vhdl/            # AXI interface wrappers (from /rel)
│
├── build/
│   ├── bd/              # Block Design build
│   │   ├── create_project.tcl    # Main project creation script
│   │   ├── impl.tcl              # Implementation script
│   │   ├── ila.tcl               # ILA debug configuration
│   │   └── xdc/                  # Constraints
│   │       ├── main_timing.xdc   # Clock constraints (single clock)
│   │       ├── main_pinout.xdc   # VCU-118 pinout
│   │       ├── main_extras.xdc   # ILA probes
│   │       └── main_spi.xdc      # SPI (optional)
│   │
│   ├── tcl/             # IP creation scripts
│   │   ├── create_ip_a2o_core.tcl
│   │   ├── create_ip_a2l2_axi.tcl
│   │   ├── create_ip_a2o_axi_reg.tcl
│   │   └── create_ip_a2o_dbug.tcl
│   │
│   └── ip_user/         # Custom IP definitions
│
├── sim/                 # Simulation infrastructure (optional)
├── doc/                 # Documentation
└── README.md            # This file
```

## Prerequisites

- **Vivado 2025.x** installed and licensed
- **VCU-118 evaluation board** (for hardware testing)
- Linux or Windows build environment
- Minimum 32GB RAM recommended for implementation

## Build Instructions

### Option 1: Script-Based Build (Initial Setup)

Use this for the first build or when making major changes:

```bash
cd vivado2025-vcu118/build/bd
vivado -mode tcl
```

In Vivado TCL console:
```tcl
source create_project.tcl
# Accept IP core upgrade prompts if any
```

This creates the project in `build/bd/a2o_bd/a2o_bd.xpr`.

### Option 2: Project File (After Initial Build)

After the first successful build, the `.xpr` file can be checked into git for faster access:

```bash
cd vivado2025-vcu118/build/bd
vivado a2o_bd/a2o_bd.xpr
```

Much faster - just opens the project directly.

### Synthesis

In Vivado GUI or TCL:
```tcl
launch_runs synth_1 -jobs 8
wait_on_run synth_1
open_run synth_1

# Check resource utilization
report_utilization -file util_synth.rpt

# Check timing estimate
report_timing_summary -file timing_synth.rpt
```

**Expected Results**:
- LUT utilization: ~300-500K (< 50% of xcvu9p's 1.1M LUTs)
- No critical warnings about inferred latches or combinational loops
- Timing may show violations at this stage - normal

### Implementation

```tcl
# Use the automated implementation script
source impl.tcl
```

This runs:
- opt_design (optimize)
- place_design (placement)
- phys_opt_design (physical optimization)
- route_design (routing)
- phys_opt_design (post-route optimization)
- write_bitstream (generate .bit file)

**Outputs** (with version suffix, e.g., v0):
- `a2o_routed_v0.dcp` - Routed design checkpoint
- `a2o_v0.bit` - Bitstream file
- `a2o_v0.ltx` - ILA debug probes
- `*_v0.rpt` - Various reports (utilization, timing, etc.)

**Target Timing**:
- Initial: 50 MHz (conservative, should meet easily)
- Optimization: Increase to 75 MHz, then 100 MHz, then 125 MHz
- Stop at highest frequency that meets timing

### Programming the FPGA

1. Connect VCU-118 via JTAG
2. Power on board
3. In Vivado: **Tools → Program Device**
4. Select `a2o_v0.bit`
5. Program

### Hardware Validation with ILA

1. After programming, open Hardware Manager
2. Add debug probes: `a2o_v0.ltx`
3. Create trigger conditions
4. Run and capture waveforms
5. Verify:
   - Clock is toggling (stable frequency)
   - Reset sequence completes
   - Core begins instruction fetch

## Configuration Options

### Single-Thread vs SMT

**Default**: Single-thread (THREADS1 defined)

Edit `rtl/trilib/tri_a2o.vh` line 35:
```verilog
// Single-thread (default):
`define THREADS1

// SMT (2 threads) - comment out THREADS1:
// `define THREADS1
```

Rebuild project after changing this.

### Clock Frequency Optimization

Edit `build/bd/xdc/main_timing.xdc` line 10:

```tcl
# 50 MHz (multiply_by 2, divide_by 5):
create_generated_clock -name clk_core \
    -source [get_pins clk_wiz_0/clk_in1] \
    -multiply_by 2 \
    -divide_by 5 \
    [get_pins clk_wiz_0/clk_out1]

# 100 MHz (multiply_by 4, divide_by 5):
create_generated_clock -name clk_core \
    -source [get_pins clk_wiz_0/clk_in1] \
    -multiply_by 4 \
    -divide_by 5 \
    [get_pins clk_wiz_0/clk_out1]
```

Re-run implementation and check timing.

## Known Issues

1. **Store Queue Bug**: Workaround active (STORE_CREDITS=4, DFWD=1)
   - Root cause not yet determined
   - Symptoms: L1 DC returns 0's instead of data during forwarding
   - Workaround is effective for FPGA builds

2. **Printf Issues**: Known problems with `%d` formatting in software builds

3. **IP Core Warnings**: May see version upgrade warnings on first build - accept upgrades

## Troubleshooting

### Elaboration Fails
- Check RTL paths in create_project.tcl
- Verify all RTL files copied correctly (`ls rtl/trilib rtl/work rtl/vhdl`)
- Check Vivado version (must be 2025.x)

### Synthesis Errors
- Check for critical warnings about inferred latches → RTL issue
- Combinational loops → RTL issue
- Multi-driven nets → Serious RTL issue, should not occur

### Timing Violations
- If failing at 50 MHz: Review critical paths, check for false path constraints
- If failing at higher frequencies: Lower clock frequency or add pipeline stages
- Use timing reports to identify bottlenecks: `report_timing -max_paths 10 -nworst 1`

### Bitstream Won't Configure
- Verify VCU-118 pinout in main_pinout.xdc
- Check IOSTANDARD matches board (LVDS for SYSCLK)
- Ensure FPGA part matches: xcvu9p-flga2104-2-i

## Validation Checkpoints

- [ ] **Checkpoint 1**: Elaboration completes without errors
- [ ] **Checkpoint 2**: Synthesis completes, LUTs < 70% of device
- [ ] **Checkpoint 3**: Implementation completes, timing met at 50 MHz
- [ ] **Checkpoint 4**: Bitstream generates successfully
- [ ] **Checkpoint 5**: FPGA programs, ILA shows clock toggling

## Resources

- **A2O Documentation**: `doc/A2O_UM.pdf`
- **Power ISA Spec**: `doc/PowerISA_V2.07B.pdf`
- **VCU-118 User Guide**: Xilinx UG1224
- **Implementation Plan**: `/home/powercommons/.claude/plans/glimmering-frolicking-scone.md`

## Next Steps (Post-MVP)

See implementation plan for future enhancements:
- Phase 8: Repository consolidation
- Phase 9: Debug LEDs and enhanced ILA
- Phase 10: Build system modernization (FuseSoc/LiteX)
- Phase 11: CI/CD integration (Codeberg)

## Support

For issues or questions:
- Check implementation plan for detailed troubleshooting
- Review `/dev/readme.md` for RTL notes
- OpenPOWER Foundation: https://openpowerfoundation.org

---

**License**: Apache 2.0 with Power ISA implementation rights

**Generated**: 2025-12-28 as part of Vivado 2025 upgrade project
