# Booth Multiplier

This repository contains the Verilog implementation and testbench for a parameterized Booth Multiplier.

## About Booth's Multiplication Algorithm

**Booth's Multiplication Algorithm** is an efficient method for multiplying two signed binary numbers in two's complement representation. 

Unlike standard shift-and-add multiplication, which generates a partial product for every single multiplier bit, Booth's algorithm utilizes **bit recoding** to reduce the number of partial products.

### How It Works:
1. **Recoding**: It examines adjacent bits of the multiplier (including an implicit 0 to the right of the LSB) to decide the operation for each step:
   * `00` or `11`: No operation (just shift).
   * `01`: Add the multiplicand to the partial product, then shift.
   * `10`: Subtract the multiplicand from the partial product, then shift.
2. **Shifting**: Performs an **Arithmetic Shift Right (ASR)** at each step to preserve the sign bit.

### Advantages:
* **Speed**: By grouping consecutive `1`s or `0`s, it minimizes the number of additions and subtractions required.
* **Signed Numbers**: Naturally handles both positive and negative signed numbers in two's complement without requiring extra conversion logic.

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

### 3. Physical Layout Preview
Below is the physical layout showing the placed standard cells, power rails, and routing connections inside OpenROAD:

![Booth Multiplier Physical Layout in OpenROAD](booth_multiplier_layout.png)


