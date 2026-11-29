# dsm_top parasitic extraction, tight floorplan (Magic, 23 Nov 2026; the previous floorplan is in ../../top_compact_verified/pex/)

Layout: `../dsm_top.gds` (tight floorplan, 320.4 x 129.2 um, all 21 nets routed). Tool: Magic 8.3.704, flat extraction, `extract do capacitance/coupling`, no thresholds.

| File | Content |
|---|---|
| `pex_top.tcl` -> `dsm_top_pex.spice` | raw extraction: 1898 fF raw |
| `ca/cap_array_pex.spice` | `cap_array` extracted alone, to measure the extractor's plate-overlap capacitance |
| `make_pex_netlist.py` -> `dsm_top_pex_sim.spice`, `dsm_top_nopar_sim.spice` | corrected netlist (1599 fF) and control (devices only); subckt `dsm_top_pex` with the TOP_PORTS |
| `prune_pex.py` -> `dsm_top_pex_pruned.spice` | 388 couplings < 1 fF (82 fF) lumped to ground; 151 couplings + 55 ground lumps remain (the script was rewritten on 21 Nov; run on the earlier netlist it gives the same 86 fF and 55 lumps, but counts 361/158 where the earlier ad hoc pruning reported 328/208) |
| `net_caps.py`, `net_caps_corrected.json` | per-net C table (21 nets, all mapped to extracted nodes) |
| `pex_res.tcl`, `net_res.py`, `net_res.json` | `extresist` (10 ohm tolerance): worst terminal-to-terminal wire resistance |
| `../tb_top_loop.py`, `../loop_*.json` | closed-loop DC test (below) |

## Per-net capacitance, overlap removed (fF; total / to gnd), `net_caps_corrected.txt`
out 116/57, g 97/21, p1a 74/16, q 65/15, p1 63/11, qb 57/15, vcm 52/12, p1b 52/6, p2 51/10, p1ab 45/6, b 44/25, cc 43/9, p2b 36/6, clk 27/4, t 23/7, dac 16/3, vrn 16/2, vrp 14/1, vin 10/2. Strongest couplings: q-qb 21.6, g-out 25.6, out-vcm 10.3. vdda-gnd 343 fF (supply decoupling).
The "total" includes capacitance to unnamed internal block nodes (g 43 fF, out 18 fF).

## Corrections made, and why
- Magic reports m3/m4 plate overlap inside `cap_array` (g-out 192.8 fF, t-b 96.8 fF, plus about 10 fF between the other plate pairs) **on top of** the `cap_mim_m3_1` devices, whose model already contains the plate capacitance. 299 fF removed pair by pair, measured on the standalone array. Raw numbers (g-out 214, t-b 97) are in `net_caps.json`.
- Plate-to-substrate capacitance (b 26.5 fF, out 57.9 fF) is kept; whether the PDK model for `cap_mim_m3_1` already includes a bottom-plate parasitic was not checked, so b and out may be slightly double-counted.

## Closed-loop check (`tb_top_loop.py`; vref 0.8 V, 1.024 MHz, 16 counted bits per level after 16 start-up cycles unless stated)
Bit density at vin = vcm + 0 / +0.3 / -0.4 V; ideal 0.500 / 0.688 / 0.250.

| Netlist | Corner | Density | out swing |
|---|---|---|---|
| devices only (control, 32 bits/level) | tt 27 C 3.3 V | 0.500 / 0.688 / 0.250 | 0.95-2.07 V |
| extracted, pruned | tt 27 C 3.3 V | 0.500 / 0.688 / 0.250 | 0.99-2.14 V |
| extracted, unpruned | tt 27 C 3.3 V | 0.500 / 0.688 / 0.250 | 0.96-2.12 V |
| extracted, pruned | ss 125 C 3.0 V | 0.500 / **0.625** / 0.250 | 0.95-2.04 V (vcm 1.512 V) |
| extracted, pruned, 80 bits/level | ss 125 C 3.0 V | 0.500 / 0.688 / 0.263 | 0.85-2.01 V |
| extracted, pruned | ff -40 C 3.6 V | 0.500 / 0.688 / 0.250 | 1.19-2.26 V (vcm 1.767 V) |

The 0.625 at ss is one bit of 16 (the stated resolution of this test is about 0.06); the repeat with 80 counted bits per level removes it, and its -0.4 V level shows one extra bit (0.263). The previous floorplan gave 0.688 at ss with 16 bits; with one run per case this is within the counting noise, not a layout effect that was identified.

## Not covered
- Wire resistance: see "Wire resistance (24 Nov 2026)" below; the `pexp` netlists used for the headline numbers have none. `extresist` on this layout: worst paths found were q 828 ohm, qb 829 ohm, vcm 818 ohm, g 383 ohm, vrn 192 ohm on the top nets (the larger values on clkgen and OTA-header nodes are inside blocks), so RC is well below 1 ns against a 488 ns half period; order of magnitude only (paths may run through diffusion/contact stubs).
- Only 16 bits per level at three DC inputs, so a density shift below about 0.06 would not show, and this is not an SNDR measurement. 
- Corners: tt, ss/125C/3.0 V, ff/-40C/3.6 V only; no sf/fs, no supply variation separately.
- `dsm_top_sch.spice` cannot be simulated in this ngspice (the OTA header is one 300 um device outside the model bins), so the control is the extracted layout devices, not the schematic. The `dsm1` schematic-level model gives the same densities.
- Magic extraction has no vertical/lateral fringe field solver accuracy claim; it is not a signoff RC extraction (no foundry PEX deck).
- Running two ngspice jobs at once on this 2-core machine made each 10x slower or not finish; the results above were run one at a time.

## Sine-input SNDR (23 Nov, `../tb_top_sndr.py`, `../results/top_sndr_pexp_tt.json`)
Extracted pruned netlist (wiring C, no wire R), tt/27 C/3.3 V, vin = vcm + 0.4 V sine at 1.75 kHz (bin 7 of 4096, coherent), vref 0.8 V, 1.024 MHz, Hann window, band 0..4 kHz (16 bins), 4096 samples after 64 start-up cycles: **SNDR 60.19 dB**, mean bit density 0.499. Previous floorplan 58.4 dB, first floorplan 59.3 dB; the ideal first-order references (52.6 dB behavioural, 56.9 dB `dsm1`) show the spread of a 16-bin, single-run estimate is several dB, so the three layouts are indistinguishable by this measurement. SNDR at ss and ff and the other levels are not re-run on this floorplan.

Spectrum of this run (bit stream `../results/top_bits_pexp_tt.txt`, Hann, 0 dB = signal tone): `../results/sndr_spectrum_pexp_tt.png`.

## Wire resistance (24 Nov 2026)
Files: `../pex_rc/rc3.tcl` (flat Magic RC extraction, `extresist`, 11 pads made ports first so each pad is a node), `make_rc_netlist.py` (plate-overlap removal 299 fF, couplings < 1 fF lumped; `--lump` also shorts the nets gnd, vdda, ota_core_0.hp.D30, vcm_replica_0.hp.D0), `dsm_top_rc_pruned.spice` (7170 R), `dsm_top_rcs_pruned.spice` (553 R), `dsm_top_rcz_pruned.spice` (control: the 553 R set to 1 mohm), `../run_rc.sh`.
The full 7170-R netlist did not finish a 72-cycle closed-loop run in 14 min (about 10x slower), so it was not used; the substrate is the ideal `gnd` pad node (no substrate resistance).
| netlist (tt, 27 C, 3.3 V) | closed loop density (0 / +0.3 / -0.4 V) | SNDR, 4096 samples |
|---|---|---|
| C only, pruned (`pexp`, headline) | 0.500 / 0.688 / 0.250 | 60.19 dB |
| RC, supply lumped (`rcs`) | 0.500 / 0.688 / 0.250 | 52.78 dB |
| `rcs` with all R = 1 mohm (`rcz`, control) | not run | 47.57 dB |
Reading: the control, which has no wire resistance, is 12.6 dB below the C-only run, so the differences are not caused by the wire resistance. The device lines of the two extractions differ in how shared diffusion area (ad/as/pd/ps) is assigned to each transistor (fF-level junction capacitance), and the loop's single-run SNDR responds with several dB. The effect of wire R on SNDR is therefore NOT resolved; the density test and the worst-path R (about 0.8 kohm on q/qb/vcm, RC < 1 ns) show no first-order problem. ss and ff were not run on the RC netlist. A proper answer needs several runs per netlist (different start phase or step) and a mean with spread; each run takes about 75 min.

### Time-step check and junction-area control (25 Nov 2026)
`run_spread.sh`: the same netlists at T/40 instead of T/50: `pexp` 60.19 dB (T/50: 60.19), `rcs` 52.78 dB (T/50: 52.78). So the SNDR of each netlist does not depend on the ngspice time step; the 60.2 / 52.8 / 47.6 dB differences come from the netlists.
`run_noarea.sh`: both netlists with ad/pd/as/ps removed from every transistor (`pexn`, `rcsn`), tt, N = 4096:
| netlist | SNDR |
|---|---|
| C only, no junction areas (`pexn`) | 56.71 dB |
| RC, supply lumped, no junction areas (`rcsn`) | 56.78 dB |
**Result: with the same junction parameters, wire resistance changes the tt SNDR by +0.07 dB, i.e. nothing measurable.** The 60.19 / 52.78 / 47.57 dB differences are caused by how the two extractions assign shared diffusion area (fF-level junction capacitance) to each transistor: removing the areas alone moves the C-only result from 60.19 to 56.71 dB. This also means the single-run SNDR of this loop carries an uncertainty of several dB from capacitance details, so 60.2 dB is one sample, not a precise value. Not done: ss and ff with RC (same comparison would need the pair per corner), full 7170-R netlist (too slow), substrate resistance, supply IR drop (supply nets lumped).

### Analysis-choice spread (26 Nov 2026, `tools/sndr_spread.py`, `results/sndr_spread.json`)
Same saved bitstreams, other analysis choices (signal bin 7 +-2 as reported / +-3 / Blackman window +-3), dB: `pexp` tt 60.19 / 61.07 / 60.55; `pexn` tt 56.71 / 57.42 / 57.24; `rcsn` tt 56.78 / 57.85 / 58.22; `rcs` tt 52.78 / 52.81 / 53.74; `rcz` tt 47.57 / 47.62 / 47.50; `pexp` ss 51.76 / 51.79 / 51.95; `pexp` ff 58.61 / 59.06 / 58.29.
The analysis choice moves a result by up to about 1.4 dB (`rcsn`), so the 0.07 dB wire-R difference is below it; it is not a noise-realisation spread (that needs new simulations; the behavioural model gives about 2.2 dB standard deviation). Circular shifts of the record were tried and rejected (the join biases SNDR down by up to 15 dB).
