# Open Source VLSI Tools Commands

Here are the common terminal commands used to execute open-source VLSI tools in an Ubuntu terminal:

## 1. Icarus Verilog (Simulation & Compilation)
Icarus Verilog uses `iverilog` to compile Verilog code and `vvp` to execute the compiled simulation.
*   **Compile Verilog files:**
    ```bash
    iverilog -o booth_sim booth_multiplier.v tb_booth_multiplier.v
    ```
*   **Run the simulation:**
    ```bash
    vvp booth_sim
    ```
*   **View waveforms (using GTKWave):**
    ```bash
    gtkwave booth.vcd
    ```

## 2. Yosys (Logic Synthesis)
Yosys can be run interactively, with a script, or via a single command string.
*   **Launch interactive shell:**
    ```bash
    yosys
    ```
*   **Run a synthesis script:**
    ```bash
    yosys -s synth_script.ys
    ```
*   **Run a command directly (e.g., read, synthesize, and output):**
    ```bash
    yosys -p "read_verilog design.v; synth -top top_module; write_verilog synth.v"
    ```

## 3. OpenSTA (Static Timing Analysis)
OpenSTA is used to analyze the timing of a design.
*   **Launch interactive shell:**
    ```bash
    sta
    ```
*   **Run an OpenSTA script (Tcl):**
    ```bash
    sta timing_script.tcl
    ```

## 4. Docker
Docker is often used to run complex toolchains (like OpenLane) in isolated containers.
*   **Check if Docker is running:**
    ```bash
    sudo docker ps
    ```
*   **Run an Ubuntu container interactively:**
    ```bash
    sudo docker run -it ubuntu /bin/bash
    ```

## 5. OpenLane (Automated RTL-to-GDSII Flow)
OpenLane is usually executed from within its cloned repository, often utilizing Docker under the hood.
*   **Start the OpenLane Docker container:**
    ```bash
    make mount
    ```
*   **Run the full automated flow for a specific design:**
    ```bash
    ./flow.tcl -design <design_name>
    ```
*   **Run OpenLane interactively:**
    ```bash
    ./flow.tcl -interactive
    ```

## 6. OpenROAD (Physical Design)
OpenROAD handles placement, routing, and other physical design steps.
*   **Run an OpenROAD Tcl script:**
    ```bash
    openroad script.tcl
    ```
*   **Open the OpenROAD GUI:**
    ```bash
    openroad -gui
    ```

## 7. Magic (Layout Viewer and Editor)
Magic is used for creating, viewing, and checking (DRC) physical layouts.
*   **Open Magic (default technology):**
    ```bash
    magic
    ```
*   **Open a specific layout file:**
    ```bash
    magic my_layout.mag
    ```
*   **Open Magic with a specific technology file:**
    ```bash
    magic -T sky130A.tech my_layout.mag
    ```

## 8. Netgen (Layout vs. Schematic - LVS)
Netgen compares the netlist extracted from the layout against the original synthesized netlist.
*   **Run LVS in batch mode:**
    ```bash
    netgen -batch lvs "layout.spice top_module" "schematic.spice top_module" setup.tcl lvs_report.log
    ```
*   **Launch interactive shell:**
    ```bash
    netgen
    ```
