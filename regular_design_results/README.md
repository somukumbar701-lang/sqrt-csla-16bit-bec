# sqrt_csla_regular : RTL to GDSII (SkyWater sky130A, open-source flow)

Top module: sqrt_csla_16bit_regular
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
| Cell instances | 374 |
| Cell area (um^2) | 2498.65 |
| Setup worst slack (ns) | 3.249645533533788 |
| Hold worst slack (ns) | 0.1154799621946845 |
| Total power (W) | 0.00050679303240031 |
| Magic DRC errors | 0 |
| Routing DRC errors | 0 |
| LVS errors | 0 |
| Antenna violating nets | 0 |

Synthesis:    Number of cells:                233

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

    ~/bin/newproj sqrt_csla_regular sqrt_csla_16bit_regular clk 10
    (copy rtl/ into src/ and tb/ into tb/)
    ~/bin/allproject
