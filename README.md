# Booth Multiplier

This repository contains the Verilog implementation and testbench for a parameterized Booth Multiplier.

## Project Structure
- `booth_multiplier.v`: The RTL Verilog implementation of the Booth Multiplier.
- `tb_booth_multiplier.v`: The testbench used to verify the design against multiple test cases.
- `vlsi_tools_commands.md`: A reference guide containing common terminal commands for open-source VLSI tools (Icarus Verilog, Yosys, OpenLane, OpenROAD, Magic, etc).

## Requirements
- **Icarus Verilog** (`iverilog`) for compilation.
- **GTKWave** (`gtkwave`) for waveform viewing.

## Running the Simulation

Compile the design and testbench:
```bash
iverilog -o booth_sim booth_multiplier.v tb_booth_multiplier.v
```

Run the simulation:
```bash
vvp booth_sim
```

View the generated waveforms:
```bash
gtkwave booth.vcd
```

## OpenLane RTL-to-GDSII Physical Design

The design is configured for physical implementation using the **OpenLane** flow with the **SkyWater 130nm (sky130A)** PDK.

### 1. Running the Automated Flow
To run the full synthesis, placement, routing, and signoff flow for the Booth Multiplier:
```bash
cd OpenLane
./flow.tcl -design booth_multiplier
```

### 2. Viewing the Layout in OpenROAD
After a successful run, you can view the physical layout (placement, routing, power grid, and standard cells) in the **OpenROAD GUI**:

1. Start OpenROAD:
   ```bash
   openroad -gui
   ```
2. Inside OpenROAD, open the generated `.odb` file:
   * **Path:** `OpenLane/designs/booth_multiplier/runs/<run_tag>/results/routing/booth_multiplier.odb`

