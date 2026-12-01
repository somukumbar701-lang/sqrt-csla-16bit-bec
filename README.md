# sqrt_csla_bec : RTL to GDSII (SkyWater sky130A, open-source flow)

Top module: sqrt_csla_16bit_bec
Clock port: clk
Clock period: 10 ns (target)
Process: SkyWater sky130A 130 nm, standard cell library sky130_fd_sc_hd

## Flow

1. RTL design and testbench in Verilog
2. Simulation: Icarus Verilog, waveform viewed in GTKWave
3. Synthesis: Yosys, mapped to sky130 cells
4. Physical design: OpenLane 2 (OpenROAD placement, CTS, PDN; TritonRoute routing; OpenSTA timing)
5. Signoff: Magic (GDSII and DRC), Netgen (LVS), antenna check
6. Layout viewing: KLayout

## Results

| Metric | Value |
|---|---|
| Cell instances | 364 |
| Cell area (um^2) | 2517.41 |
| Setup worst slack (ns) | 4.8627663272455734 |
| Hold worst slack (ns) | 0.12065504492573108 |
| Total power (W) | 0.0005146400653757155 |
| Magic DRC errors | 0 |
| Routing DRC errors | 0 |
| LVS errors | 0 |
| Antenna violating nets | 0 |

Synthesis:    Number of cells:                206

## Pictures

Waveform: images/waveform.png
Synthesis schematic: images/schematic.png
Final layout: images/layout.png

## Folder contents

rtl/        design source files
tb/         testbench
waveform.vcd   simulation waveform (open with GTKWave)
synthesis/  Yosys report, log and gate-level netlist
gds/        final GDSII layout, netlist, SDC and DEF
reports/    metrics, summary, simulation log, signoff reports
images/     waveform, schematic and layout pictures
config.json OpenLane configuration

## Tools and versions

Icarus Verilog 12.0, GTKWave 3.3.126, Yosys 0.52, OpenLane 2.3.10, OpenROAD, OpenSTA 3.2.0, Magic 8.3.706, Netgen 6.2.2601, KLayout 0.30.0, SkyWater sky130A PDK (Volare)

## How to reproduce

    ~/bin/newproj sqrt_csla_bec sqrt_csla_16bit_bec clk 10
    (copy rtl/ into src/ and tb/ into tb/)
    ~/bin/allproject

## BEC-1 vs Regular comparison (sky130A, 10 ns clock, OpenLane 2)

| Metric | BEC-1 | Regular |
|---|---|---|
| Cell instances | 364 | 374 |
| Cell area (um^2) | 2517.4 | 2498.7 |
| Setup slack (ns) | 4.86 | 3.25 |
| Hold slack (ns) | 0.121 | 0.115 |
| Total power (mW) | 0.5146 | 0.5068 |
| DRC / LVS / antenna errors | 0 / 0 / 0 | 0 / 0 / 0 |

In this open-source flow the BEC-1 design uses fewer cells and has better setup timing,
while its post-layout area and power are about 1% higher than the regular design.
The difference is small because synthesis optimizes both architectures and the
registers and clock tree are identical in both.

## BEC-1 vs Regular comparison (sky130A, 10 ns clock, OpenLane 2)

| Metric | BEC-1 | Regular |
|---|---|---|
| Cell instances | 364 | 374 |
| Cell area (um^2) | 2517.4 | 2498.7 |
| Setup slack (ns) | 4.86 | 3.25 |
| Hold slack (ns) | 0.121 | 0.115 |
| Total power (mW) | 0.5146 | 0.5068 |
| DRC / LVS / antenna errors | 0 / 0 / 0 | 0 / 0 / 0 |

In this open-source flow the BEC-1 design uses fewer cells and has better setup timing,
while its post-layout area and power are about 1% higher than the regular design.
The difference is small because synthesis optimizes both architectures and the
registers and clock tree are identical in both.

## BEC-1 vs Regular comparison (sky130A, 10 ns clock, OpenLane 2)

| Metric | BEC-1 | Regular |
|---|---|---|
| Cell instances | 364 | 374 |
| Cell area (um^2) | 2517.4 | 2498.7 |
| Setup slack (ns) | 4.86 | 3.25 |
| Hold slack (ns) | 0.121 | 0.115 |
| Total power (mW) | 0.5146 | 0.5068 |
| DRC / LVS / antenna errors | 0 / 0 / 0 | 0 / 0 / 0 |

In this open-source flow the BEC-1 design uses fewer cells and has better setup timing,
while its post-layout area and power are about 1% higher than the regular design.
The difference is small because synthesis optimizes both architectures and the
registers and clock tree are identical in both.
