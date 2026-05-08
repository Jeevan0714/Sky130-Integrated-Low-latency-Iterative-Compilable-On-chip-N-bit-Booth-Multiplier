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
