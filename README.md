# 32-bit ALU: RTL to GDSII (Sky130, OpenLane 1.x)

An RV32I ALU (10 operations, default = 0) wrapped in registers: `alu_top` has 100 flip-flops
(input registers for a, b, op and an output register for result). It is taken from RTL through
simulation, Yosys synthesis, gate-level check, OpenLane place-and-route and signoff to a GDSII file.
Tools: iverilog, GTKWave, Yosys 0.52, OpenLane 1.x (Docker), Sky130 `sky130_fd_sc_hd`, Magic, Netgen, KLayout.

## Flow
RTL -> iverilog waveform test (all 10 ops) -> Yosys (`synth/synth.sh`) -> gate-level simulation compared with RTL
-> OpenLane (floorplan, placement, CTS, routing) -> signoff (STA, DRC, LVS, antenna) -> GDSII.

## Pictures
Layout (met1 blue, met2 orange, met3 green), drawn from the shapes in the GDS (`scripts/draw_layout.py`):

![layout](docs/images/layout_full.png)
![layout zoom](docs/images/layout_zoom.png)

RTL waveform (each result appears two clock edges after its inputs change):

![waveform](docs/images/waveform_rtl.png)

![clock sweep](docs/images/clock_sweep.png)
![area breakdown](docs/images/area_breakdown.png)
![original vs shared](docs/images/original_vs_shared.png)

## Results (all measured on one machine, typical corner, one run per point)

**Verification**
- Gate-level simulation of the Yosys netlist matched the RTL on all 10 operations plus the default case (one vector each).
- `alu_shared` vs `alu`: 0 mismatches in 200000 random vectors (`tb/tb_alu_eq.v`).

**Hand Yosys synthesis** (`synth/synth.sh`): 7677 um2 total, 2002 um2 of it the 100 flip-flops. OpenLane synthesis gave 1076 cells (hand run: 1122), so the two recipes differ.

**First OpenLane run, 10 ns:** GDSII produced, DRC 0, LVS clean, antenna 1 pin + 1 net (met1, ratio 1.59, not fixed).

**Clock sweep, original ALU (signoff worst setup slack)**

| Period | Slack | Setup |
|---|---|---|
| 10 ns | +4.76 ns | met |
| 6 ns | +0.87 ns | met |
| 5.5 ns | +0.30 ns | met |
| 5.0 ns | -0.17 ns | violated |

Limit is about 5.2 ns (about 190 MHz), typical corner only; the slow corner was not reviewed. The worst path starts at a bit of the `op` register and ends at the result register (op decode and output select), not in the adder.
Design area after global routing stayed about 12.0 to 12.3k um2 for 10 to 5.0 ns, so the clock had no clear effect on area. Antenna counts changed between runs (1, 0, 1, 2), so they depend on placement.

**Area by part** (standalone Yosys runs, um2): adder 966, sll 1550, srl 1565, sra 1489, the three shifters together 3376, slt+sltu 609. The shifters are the largest block (about 60% of the ALU logic).

**Shared-datapath ALU** (`rtl/alu_shared.v`: one adder/subtractor for add, sub, slt, sltu; one right shifter with bit reversal for sll): hand Yosys 6571 um2 vs 7677 um2.

| At 6.5 ns | Original | Shared |
|---|---|---|
| Worst slack (signoff) | +1.37 ns | +0.58 ns |
| Design area (global routing) | 12235 um2 | 9126 um2 |
| DRC / LVS | 0 / clean | 0 / clean |
| Antenna (pins / nets) | 2 / 2 | 1 / 1 |

Sharing saves about 25% area and costs about 0.8 ns of clock period. The shared version at 6 ns crashed OpenSTA (segmentation fault at step 26, a tool crash, not a timing failure); 6.5 ns completed. The shared version was not swept further.

## Known limits
- Antenna violations are not fixed (diode insertion not yet tried).
- Typical corner only; no slow-corner review.
- One run per period; no repeat to measure run-to-run noise.
- The `config.json` files in this repo have CLOCK_PERIOD 6.5 (the last value set); see `runs/` for each run's period.
- Power numbers from the metrics were not trusted and are not reported.

## Layout
`rtl/` sources, `tb/` testbenches, `synth/` Yosys scripts and reports, `openlane/` configs, `runs/` per-run metrics and reports, `gds/` GDSII files, `scripts/` picture scripts (paths inside are absolute to the author's machine), `docs/images/` pictures.
