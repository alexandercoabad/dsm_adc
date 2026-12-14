![](../../workflows/gds/badge.svg) ![](../../workflows/docs/badge.svg) ![](../../workflows/ci/badge.svg)

# Delta-sigma ADC with CIC decimator on Sky130, built with open tools

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25172428.svg)](https://doi.org/10.5281/zenodo.25172428)

Entry to the SMACD 2027 Open-Source Design Challenge. Tiny Tapeout design `tt_um_alexandercoabad_dsm_adc` (2x2 analog tile, 3.3 V, Sky130A).

> **Status (28 Nov 2026): the submitted design is the routed Tiny Tapeout 2x2 tile** (`gds/tt_um_alexandercoabad_dsm_adc.gds`, 319.24 x 225.76 um): 1st-order switched-capacitor delta-sigma modulator (3.3 V), two 3.3 V to 1.8 V level shifters and the hardened CIC2 decimator macro (1.8 V) in one GDS, routed on met3/met4 only. Nothing here is silicon-proven, and the design is **not** sent to the Tiny Tapeout shuttle of 30 Nov 2026.
> What is checked on the tile: official Tiny Tapeout precheck (GitHub Actions `gds` run #102, commit c33dbed, 19 of 19 tests; the saved report in `reports/tt_precheck/` is from the earlier run #4, 17 of 17); KLayout `sky130A_mr` deck 0 items and Magic top-level DRC clean; flat Netgen LVS "Circuits match uniquely" (5577 devices, 2802 nets) with six fault-injected references rejected (`layout/tile2x2/lvs/`); the same checks rerun on a clean GitHub runner by `make tile-check` (GitHub Actions `ci` run #39, commit c33dbed: reproduce, layout-signoff, tile and container jobs all green); post-layout extraction of the modulator in the tile (wiring C only) with closed-loop checks at tt, ss and ff and a sine SNDR run (`layout/tile2x2/pex/`).
> **Not done:** thermal noise of the whole loop at transistor level (the integrator OTA alone was run as a small-signal `.noise`: 6.1 uV rms over 1 Hz-4 kHz input-referred, about 18 uV at the modulator input, a 84 dB limit; `layout/ota/noise/`), supply-wire drop beyond a fixed offset (VDD -65 mV, VGND +26 mV on the whole tile: 59.37 dB, `layout/tile2x2/pex/SUPPLY_DROP.md`; the current-dependent part and the clock generator's pulsed current are not simulated), mismatch beyond what two sets of 8 whole-loop runs of the extracted tile resolve (PDK per-device model: 52.8 to 60.9 dB, mean 57.5, SD 2.5; assumed 20 mV um gate offsets: 54.9 to 60.2 dB, mean 58.3; no-mismatch run 59.5; `layout/tile2x2/pex/MISMATCH_MC.md`; no global process variation, one corner), the decimator's own wiring and clock tree beyond the assumed 5 fF / 30 fF on the level-shifter outputs (the extracted shifters are included, `layout/tile2x2/pex/gate_loads/`), ESD, decimator power-up sequencing with the real supplies (a zero-delay gate-level replay of the tile bitstream through the hardened decimator netlist matches the RTL and the Python model on all 4098 clocks and starts from unknown flip-flop states, `layout/tile2x2/gl/`), and any silicon measurement. Done on the tile in simulation (single runs, several dB of spread): no-resistor SNDR 59.5 dB with the Gear solver, supply rejection 40.5 dB at 2.75 kHz, SNDR at -3/-6/-20/-40 dBFS 62.6/56.4/39.4/8.5 dB, 17-point INL (gain error -0.66 %, max 2.3 LSB10 at a 2-LSB resolution), idle-tone check, matched junction-area controls at SS/FF, sf/fs/110 C, 1 and 10 kohm source resistance, and a paired wire-resistance statistic (8 tones: mean +1.6 dB, 95 % interval -1.6 to +4.8 dB, so no degradation above about 1.6 dB; a 2.5 mV input offset is the only identified effect). Details: `layout/tile2x2/pex/SNDR_NOTES.md`, `layout/tile2x2/pex/CORNERS_SOURCE_Z.md`, `layout/tile2x2/pex_rc/wr_stat/README.md`.
> Sections below the line are the SMACD README of the earlier floorplans (modulator-only and adc_top versions): their layout numbers (modulator 320.4 x 129.2 um, `adc_top` 532.9 x 172.8 um, SNDR 60.2 dB, 1599 fF) describe those floorplans, not the tile.

## Layout
Link to 3D viewer: https://gds-viewer.tinytapeout.com/?model=https://alexandercoabad.github.io/dsm_adc/tinytapeout.oas&pdk=sky130A

![Tile layout in the Tiny Tapeout 3D viewer](figures/tt_viewer_layout.png)



## Claims and where to check them

| Claim | Command or file | Expected result |
|---|---|---|
| Tile is DRC clean (Magic and the official KLayout deck), no met5, flat LVS matches, 6 injected faults are detected | `make tile-check` (about 3 min); `layout/tile2x2/check/README.md` | `TILE CHECK: PASS`, 5577 devices, 2802 nets |
| Tiny Tapeout precheck | GitHub Actions `gds` run #102; `reports/tt_precheck/results_run102.md` | 19 of 19 tests |
| Extracted modulator closes the loop at three corners | `make tile-loop` (about 3 min) | bit density 0.50 / 0.688 / 0.25 at tt, ss, ff |
| SNDR of the extracted modulator (single runs, several dB of run-to-run spread) | `make tile-sndr` (about 70 min); `layout/tile2x2/pex/results/top_sndr_pexp_tt_r1e10.json`, `top_sndr_pexp_tt_noleak_gear.json`, `SNDR_NOTES.md` | 56.4 dB (10 GOhm on the input), 59.5 dB (no resistor, Gear) |
| Wire resistance does not degrade the SNDR by more than about 1.6 dB | `layout/tile2x2/pex_rc/wr_stat/`, `layout/tile2x2/pex_rc/README.md` | mean +1.6 dB, 95 % interval -1.6 to +4.8 dB (8 paired tones) |
| Mismatch (two sets of 8 whole-loop runs) | `layout/tile2x2/pex/MISMATCH_MC.md`, `run_mm_pdk_queue.sh`, `results/mmpdk_summary.json` | PDK model: 52.8 to 60.9 dB, mean 57.5; no-mismatch run 59.5 |
| Supply-wire drop (fixed offsets) | `layout/tile2x2/pex/SUPPLY_DROP.md`, `run_ir.sh` | 59.37 dB |
| Integrator OTA open loop: gain, GBW, phase margin, current (unity-feedback bench, 4 pF load, five corners) | `python3 analog/ota_ac_inverter.py` (about 15 s); `results/ota_ac_inverter.txt` | gain 42.5 to 43.2 dB, phase margin 86.5 to 86.8 deg, GBW 59 to 159 MHz, 276 to 896 uA (the paper's 151 to 409 MHz unity-gain frequency is from the earlier sub-block bench with a different load, not from this one) |
| Integrator OTA noise (small signal) | `make ota-noise` (about 2 min); `layout/ota/noise/README.md` | 6.1 uV rms, 1 Hz to 4 kHz |
| Decimator is bit exact against the Python model, and the hardened netlist matches the RTL on a tile bitstream | `make reproduce`; `make tile-gl` (needs the sky130_fd_sc_hd cells and `iverilog`, not in CI) | 0 mismatches, 4098 clocks |
| Everything above except the long runs reproduces on a clean machine | `.github/workflows/ci.yml` (latest run #39, commit c33dbed) | four jobs green |
| What is not covered | status block above; paper section "Limitations and Conclusion" | no silicon, no whole-loop transistor-level noise, no ESD |

How to test the tile on a bench: `docs/BRINGUP.md`.

## The tile

| Item | Value |
|---|---|
| Tile | Tiny Tapeout 2x2 with VAPWR (`tt_analog_2x2_3v3`, 319.24 x 225.76 um = 0.0721 mm2, blocks use 57 %) |
| Contents | modulator blocks (clkgen, vcm replica, 6 transmission gates, Cs/Ci array, inverter OTA, StrongARM comparator), 2 level shifters, CIC2 decimator macro |
| Routing | own grid router `layout/tile2x2/top_route.py` (met3/met4 only, no met5), power stripes VGND/VDPWR/VAPWR on met4 at x = 296-310 um |
| Analog pins | ua[0] vin, ua[1] vrp, ua[2] vrn, ua[3] vcm (made on the chip by the replica, about 1.63 V; read it, do not drive it), ua[4] 3.3 V clock (1.024 MHz), ua[5] probe of the integrator output (`out`; connecting an instrument loads the node) |
| Digital pins | uo_out[7:0] and uio_out[1:0]: 10-bit code at 8 kS/s (code = 512 + 640 x vin); unused uio_out/uio_oe tied to VGND |
| Supplies | VAPWR 3.3 V (modulator), VDPWR 1.8 V (decimator), VGND |
| Bias | no bias resistor and no `g` pin: the integrator input node `g` is internal and floating. 24-clock power-up runs recover from g = 0 V and 3.3 V. With the default solver ngspice stops at 80.6 us ("timestep too small"), so most SNDR figures below hold `g` with 10 Gohm to `out`; with `method=gear` the full 4160-clock tile run completes with no resistor (59.5 dB, bit density 0.498) and leaks of 1 and 100 Tohm leave the first 400 bits identical, so the stall is numerical. Leakage that sets `g` on silicon is not modelled (`layout/tile2x2/pex/SNDR_NOTES.md`) |

### Checks (tile)

| Check | Result | Where |
|---|---|---|
| Tiny Tapeout precheck (Magic DRC, KLayout FEOL/BEOL/offgrid/pin-label/zero-area, pin, boundary, power-pin, layer, cell-name, nwell checks, analog pin, Verilog) | 19 / 19 passed (`gds` run #102, commit c33dbed; run #4 had 17 / 17) | `reports/tt_precheck/` (run #4), Actions run #102 |
| KLayout official deck, Magic DRC (top cell) | 0 items / no error | `layout/tile2x2/reports/` |
| Netgen flat LVS vs the composed schematic | match, 5577 devices, 2802 nets; 6 fault-injected references fail as they must | `layout/tile2x2/lvs/` |
| Closed loop, extracted modulator, 3 DC levels, 16 counted bits | density 0.500 / 0.688 / 0.250 = ideal at tt (vcm 1.631 V), ss 125 C 3.0 V (1.512 V), ff -40 C 3.6 V (1.767 V) | `layout/tile2x2/pex/loop_tile_*.json` |
| Power-up without bias element, g = 0 V and 3.3 V at t = 0 | recovers; g range 1.51-1.75 V in both | `layout/tile2x2/pex/psr_tile_*.json` |
| Sine SNDR, extracted tile modulator, 4096 samples, 0.4 V (-6 dBFS) at 1.75 kHz, 4 kHz band | tt 56.39 dB with junction areas / 58.84 dB without (areas alone move it by about 2 dB); ss 125 C 3.0 V 51.68 dB; ff -40 C 3.6 V 58.60 dB (with areas; no matched control without areas at ss/ff). Testbench adds a 10 Gohm out-g path (`SNDR_NOTES.md`). Matched pair without junction areas: ss 56.25 dB, ff 55.23 dB (the area assignment moves it 3-5 dB at ss/ff). No-resistor Gear run 59.51 dB; with the level shifters added on q and clk, all 4096 bits identical. sf 50.08, fs 51.73, tt 110 C 47.77 dB (46.53 dB without junction areas, Gear; 9-12 dB below tt 27 C, cause not isolated); 1 and 10 kohm source resistance 55.73 and 61.09 dB against 59.00 dB for ideal sources with the same Gear solver. Levels (no resistor, Gear): -3 dBFS 62.55, -20 dBFS 39.41, -40 dBFS 8.47 dB. Supply rejection 40.5 dB (50 mV, 2.75 kHz). Idle tone at 3.2 mV DC: locks into 0101, nothing in band | `layout/tile2x2/pex/results/`, `SNDR_NOTES.md` |
| xschem schematics | top + 7 analog blocks at transistor level, decimator as a symbol; generated from the verified netlists, 119 devices and 14 top-level instances re-checked against the SPICE (xschem itself not run) | `schem/xschem/` |

Method and limits of the tile extraction (`layout/tile2x2/pex/README.md`): Magic flat extraction of `tile.gds` with the decimator and level shifters removed, coupling and substrate capacitance, no wire resistance in the headline netlists (`layout/tile2x2/pex_rc/`: 604 R, worst paths 0.2-1.8 kohm, about 0.1 ns RC; paired statistic with 8 tones: mean +1.6 dB with R vs shorted, 95 % interval -1.6 to +4.8 dB), 297 fF of Cs/Ci plate overlap removed (it is inside the MIM device models), 417 couplings < 1 fF lumped to ground, 1843 fF total (earlier floorplan: 1599 fF). It is not a sign-off RC extraction. Single-run SNDR varies by several dB with junction-area handling and start phase (the earlier-floorplan study moved it 56.7 to 60.2 dB), so do not rank results that differ by a few dB. The thesis INL/DNL are not compared.

### Reproduce the tile
```
cd layout/tile2x2 && klayout -b -r top_route.py   # router (needs layout/blocks/*.gds, included)
# post-route repair: fix_slits_tile.py, patch_tile.py; LVS: gen_tile_sch.py then lvs/; negative tests: make_neg_tile.py
make tile-check    # Magic + KLayout DRC, flat LVS, 6 fault-injection negatives -> "TILE CHECK: PASS" (about 3 min)
make tile-loop     # extracted-netlist closed loop at tt/ss/ff (about 3 min)
make tile-gl       # tile bitstream through the decimator gate-level netlist (needs SC_HD_CELLS, iverilog; not in CI)
make ota-noise     # OTA small-signal noise, tt/ss/110 C (about 2 min)
make tile-sndr     # 4096-point SNDR of the extracted tile, about 70 min, writes results/top_sndr_pexp_tt_remake.json
# CI: .github/workflows/ci.yml runs reproduce, layout-signoff, tile and container jobs (run #39 on GitHub, commit c33dbed: all four jobs passed, 8 min 50 s; earlier runs #5 and #3 also passed)
# TT flow: push to GitHub, workflow .github/workflows/gds.yaml (tt-gds-action@ttsky26d)
```

---

## Earlier README (modulator-only and adc_top floorplans)


Entry to the SMACD 2027 Open-Source Design Challenge.

> **Status (29 Nov 2026): entry candidate, public at https://github.com/alexandercoabad/dsm_adc, not yet submitted.** A complete ADC exists as layout: the 1st-order switched-capacitor
> modulator `dsm_top` (320.4 x 129.2 um = 41,410 um2) and the hardened CIC2 decimator are joined through two 3.3 V to 1.8 V level shifters in
> `layout/adc_top/` (`adc_top.gds`, 532.9 x 172.8 um = 92,083 um2). Every cell and both integration levels are DRC-clean in Magic and in the official
> KLayout deck and match their schematics in Netgen, with deliberately wrong layouts and netlists rejected (`reports/layout_signoff/SUMMARY.md`).
> The modulator is extracted (wiring capacitance only) and simulated post-layout at tt, ss and ff; the whole chip is verified by flat LVS and an interface timing test.
> **Earlier-floorplan status (superseded for the tile by the status block at the top).** **Not done:** wire resistance in the headline netlists (an RC run exists, see `layout/top_compact/pex/README.md`: with identical junction parameters the tt SNDR is 56.71 dB without and 56.78 dB with wire R, so the effect is below 0.1 dB at tt; the single-run SNDR itself moves by several dB with junction-area details), thermal noise at transistor level, mismatch of anything but the comparator (capacitor ratio is a calculation from the PDK model), the extracted-layout SNDR at sf/fs, 110 C and 3.0 V (a transistor-level corner screen without layout exists in `dsm1/README.md` and shows 49 dB at sf and fs, 48 dB at tt/110 C and 41 dB at ss/110 C/3.0 V, against 54.7 dB at tt for the same configuration), the supply-ripple case on the final floorplan (it did not converge in ngspice),
> the bias resistor and input/reference sources as real circuits (ideal here), place-and-route of the decimator beyond the hardened Tiny Tapeout macro, and the IHP port. Nothing here is silicon-proven.
> The checklist at the bottom is kept current; nothing below claims more than it lists as done.

## The design

| Block | What | State |
|---|---|---|
| Modulator | Single-ended 1st-order switched-capacitor delta-sigma, 1 bit, OSR 128, fclk 1.024 MHz, 4 kHz band, Cs/Ci = 2 pF/4 pF, 3.3 V. Integrator OTA is a self-biased CMOS inverter (Sky130 `g5v0d10v5`, L = 2 um, WN = 32 um, WP = 128 um) | Pre-layout transistor simulation, TT/27 C/3.3 V only (`dsm1/`). Laid out and extracted (`layout/top_compact/`); post-layout SNDR 60.2 dB at tt, 51.8 dB at ss, 58.6 dB at ff (single runs, capacitance only, `layout/top_compact/AUDIO.md`) |
| Decimator | 2nd-order CIC, R = 128, 1-bit input, 15-bit word, 10-bit output code (`rtl/`). Ideal resolution of this architecture is about 9.2 ENOB at -6 dBFS (57.3 dB), so the 10-bit word is a format, not a resolution claim | RTL bit-exact against `model/cic_model.py`. Hardened in a separate Tiny Tapeout repo (`alexandercoabad/CIC2` @ `89669b1`, LibreLane 3.0.14, `sky130_fd_sc_hd`, 1.8 V): 450 cells, 90 flip-flops, 6510 um2 placed, Magic DRC 0, Netgen LVS match, gate-level cocotb 3/3, setup/hold met at 9 corners (constrained at 50 MHz, not 1.024 MHz; the flow's power figure is not representative). Integrated with the modulator in `layout/adc_top/` through level shifters (the macro uses only rst_n, the data input and clk; its other inputs are tied). Evidence and caveats: `reports/cic2_tiny_tapeout/README.md` |
| Comparator, clock generator | StrongARM + isolated NOR SR latch; cross-coupled-NOR two-phase generator with delay chains (`analog/`) | Block-level corner runs at 5 corners (`analog/README.md`); laid out (`layout/comp_compact/`, `layout/clkgen/`) and run inside the extracted modulator at tt, ss and ff; comparator offset Monte Carlo at transistor level (sigma 13.0 mV, 78 runs, `dsm1/README.md`); no thermal noise at transistor level |
| Bias, input and reference sources | `vcm` replica bias and the Cs/Ci capacitors are laid out (`layout/vcm/`, `layout/mim/`); `Vin` and `+/-Vref` are ideal (external). The 10 Gohm bias resistor is not needed: extracted closed-loop runs without it recover from power-up with `g` at 0 V or 3.3 V (`layout/top_compact/tb_psr_loop.py`, `results/psr_*.json`; short 24-clock runs, typical corner, no SNDR claim) | Sources and resistor not designed |

Target: a complete ADC (modulator + decimator) from a 2011 0.35 um thesis design, rebuilt and verified with open tools.

## Prior work, disclosed

The architecture and the parameters (OSR 128, 4 kHz, 1.024 MHz clock, Cs/Cf ratio 0.5, 2nd-order CIC with a 15-bit word) come
from A. C. Abad, *A 0.35 um Low Voltage ADC using Delta-Sigma Modulator with CIC Decimation Filter*, M.Sc. thesis, De La Salle
University, Manila, 2011 (simulated only, not fabricated, proprietary tools). The integrator OTA is the self-biased inverter amplifier of the Tiny Tapeout SKY 25a project `tt_um_alexandercoabad_mixedsignal` (A. C. Abad and I. R. Sta Rita, selectable-gain amplifier, referred to as v1 [2]), modified by scripts for Chipalooza Challenge 4 (device sizes, enable header/footer, switched banks); only the core and the transmission gate are reused here (`common/`). The v1 amplifier (1.8 V devices) was fabricated on two Tiny Tapeout Sky130 shuttles (SKY 25a and CAD 25a) and checked on the bench with a Digilent Analog Discovery 3 (video `AD3_tests.mp4` in the v1 repository). Per the Chipalooza #4 project documentation, the silicon result is a 100 kHz functional check, about 18 to 30 dB closed-loop gain over its four gain settings, not a characterization; open-loop gain, supply current and noise were not measured. The core used here is the 3.3 V thick-oxide version with new sizes (the Chipalooza version), which has not been fabricated, so the silicon result supports the topology, not this entry's numbers. What this entry adds: the open-tool flow, the
transistor-level FFT verification, the decimator in open RTL, and (planned) layout, DRC/LVS and post-layout results.

## Related submission, disclosed

The modulator alone (without the decimator and level shifters) was submitted as a block proposal to the Chipalooza Challenge #4 (separate public repository `chipalooza4-dsm-modulator`, closed on 23 Nov 2026); it was not selected to continue. That entry describes the first floorplan (`layout/top/`, 0.061 mm2); this repository contains the later tight floorplan and the integrated chip, which are not part of that entry. `docs/chipalooza4_modulator_proposal/` holds the proposal as submitted.

A second Chipalooza #4 entry, a programmable-gain inverter amplifier co-authored with I. R. Sta Rita (who also co-authored v1) (public repository `Chipalooza4`, 3.3 V thick-oxide, 8 gain codes), was selected to continue. It is a different design with a different purpose, not a converter. It shares the self-biased inverter core with this entry (same topology), and both descend from the v1 Tiny Tapeout amplifier, which is joint work. The 3.3 V device sizes and the other modifications of the core used here were made by A. C. Abad. Nothing else is shared: the modulator, decimator, level shifters, tile and all results of this entry are not part of that project, and none of the amplifier's results are used here.

What this entry adds to the Chipalooza one: the decimator and level shifters, the Tiny Tapeout 2x2 tile (319.24 x 225.76 um) with its extracted-tile checks, the whole-loop mismatch runs, the OTA noise run, the gate-level replay of the tile bitstream, the CI workflow and the paper.

## Acknowledgment

Thanks to I. R. Sta Rita, co-author of the v1 amplifier and of the Chipalooza #4 amplifier entry.

## Use of AI tools, disclosed

Claude Sonnet 5.5 (Anthropic, free account) was used in this project and in the paper for the scripts, simulation runs, analysis and drafting of the repository and the text. The author is responsible for the content.

## Open tools and PDK

| | Version |
|---|---|
| PDK | Sky130; device models `google/skywater-pdk-libs-sky130_fd_pr` @ `f62031a1be9aefe902d6d54cddd6f59b57627436` |
| Simulation | ngspice 42, Python 3 + numpy/scipy/matplotlib |
| RTL | Icarus Verilog 12, Yosys 0.33 (Ubuntu 24.04 packages) |
| Layout / DRC / LVS | Magic 8.3.704 @ 4205ad2, open_pdks @ 0c1f823, KLayout 0.28.16 with the official `sky130A_mr.drc` deck, Netgen 1.5.133 (apt `netgen-lvs`); build script `tools/setup_open_pdks.sh`; a tagged IIC-OSIC-TOOLS image is not used |
| Proprietary tools | None used |

## Reproduce what exists today

```
make reproduce      # a few minutes: fetches the pinned PDK, runs the decimator check, synthesis, smoke test, ideal reference
make stepcheck      # about 4 minutes: per-step accuracy of the modulator
make comparator     # about 15 s: StrongARM offset, hysteresis, delay, current (TT)
make analog-corners # about 4 min: comparator and clock generator at five corners
```

Expected: decimator "bit-exact: True", smoke test 25.50 dB, ideal reference 57.3 dB (N = 8192) and 55.2 dB (N = 4096).
Modulator SNDR runs (`dsm1/README.md`, about 3.5 min each) are documented there.

Layout: `tools/setup_open_pdks.sh` builds Magic, open_pdks and Netgen; then `make layout-tg-mf layout-ota layout-mim layout-comp layout-comp-compact layout-vcm layout-top-compact layout-adc-top` (the last needs the `sky130_fd_sc_hd` cell library, see `layout/adc_top/README.md`). `python3 tools/collect_signoff.py` gathers the logs into `reports/layout_signoff/`. The clock generator and level shifter are built with `build.sh`, `lvs.sh`, `drc.sh` in their directories.

## Results (pre-layout rows: `dsm1/README.md`; post-layout rows: `layout/top_compact/`)

| Case (TT, 27 C, 3.3 V, OSR 128, -6 dBFS) | SNDR |
|---|---|
| Ideal 1st-order model | 55.2 dB (N = 4096) / 57.3 dB (N = 8192) |
| Transistor level, original switch sizes (baseline) | 45.9 dB |
| Transistor level, all transmission gates x0.5 | 54.7 dB |
| Transistor level incl. **real comparator and clock generator**, all transmission gates x0.5 | 56.9 dB (SFDR 61.0 dB) |
| **Extracted layout** (wiring C, no wire R in the headline netlist; see the wire-R rows below), tt/27 C/3.3 V, 0.4 V sine, N = 4096 | 60.2 dB |
| Extracted layout, tt, junction areas (ad/as/pd/ps) removed (control) | 56.7 dB |
| Same, with wire R (553 R, supply nets lumped) | 56.8 dB (wire R effect < 0.1 dB; 52.8 dB with the areas as extracted by the RC flow, 47.6 dB with R = 1 mohm: junction-area assignment, not R) |
| Extracted layout, ss / 125 C / 3.0 V | 51.8 dB |
| Extracted layout, ff / -40 C / 3.6 V | 58.6 dB |

Post-layout rows are single 4096-sample runs with 16 in-band bins; INL is 1.96 LSB10 max at a 2 LSB10 measurement resolution. Run-to-run pattern variation is a few dB; do not rank results that differ by 2-3 dB (56.9 dB with the real blocks is **not** evidence of beating the ideal reference). The real-block runs need `reltol=1e-4` and take about 35 min each; at default tolerances ngspice gave wrong decisions (`dsm1/README.md`). No noise (thermal, kT/C, jitter) is included.

## Layout of this repository

| Path | Contents |
|---|---|
| `dsm1/` | Modulator netlist generator, FFT/SNDR scripts, results |
| `layout/` | Scripted Magic layout with DRC, extraction and LVS per cell: transmission gate, OTA core, Cs/Ci capacitors, comparators, vcm replica, clock generator, level shifter, modulator top `top_compact/` (submitted) and the whole chip `adc_top/` (submitted); `*_verified/` and `top/` are earlier floorplans kept as fallbacks, `adc_top_below/` is an unused placement experiment |
| `reports/layout_signoff/` | DRC/LVS evidence of every cell and of both integration levels, `SUMMARY.md` (generated by `tools/collect_signoff.py`) |
| `analog/` | Transistor-level comparator and clock generator, testbenches (`analog/README.md`) |
| `common/` | Device and netlist helpers (`amp_core.py`, `simlib.py`, `mylib.py`) for the inverter amplifier core of [2], which the modulator reuses |
| `rtl/`, `tb/`, `model/` | CIC decimator RTL, testbench, bit-accurate model and check |
| `reports/cic2_tiny_tapeout/` | Decimator hardening run (GDS, LEF, netlist, metrics, DRC/LVS, gate-level results, precheck) with caveats |
| `results/` | Summary plots and result files |
| `docs/` | `PLAN.md` (gaps and schedule), Chipalooza proposal, earlier README |
| `paper/` | SMACD paper source (IEEE format) |

## Plans (24 Nov 2026)

Deadlines from the call: submit by **19 Feb 2027**; camera-ready and DOI by **30 Apr 2027**. Items are in the order they should be done; each one that changes a number also changes the paper.

| # | Plan | Why | Effort | State |
|---|---|---|---|---|
| 1 | Fill the paper placeholder (repository URL; affiliation and email are filled) and rebuild `paper/paper_main.pdf` | The paper cannot be submitted with TODO text | 15 min | done 29 Nov: URL in the paper (rebuild once more before submitting) |
| 2 | Push this repository public; clean-clone test (`make reproduce`, `make layout-*`, `tools/collect_signoff.py`) from the public URL | A repository without a public URL cannot win; judges score reproducibility | 1 h | done: public at https://github.com/alexandercoabad/dsm_adc (opens logged out); the CI jobs run on a clean checkout of it: `make reproduce`, `make layout-*` + `tools/collect_signoff.py`, the tile checks and the container build all passed in run #5 (commit 9c43f99, 3 Dec 2026) |
| 3 | CI workflow that runs `make reproduce` and the DRC/LVS summary; pin the tool versions in a container recipe | Checklist items still unchecked; judges score pinned versions | 2-3 h | done: `.github/workflows/ci.yml` and `Dockerfile` ran on GitHub (run #39, commit c33dbed, reproduce / layout-signoff / tile / container all green); omits adc_top (needs the sky130_fd_sc_hd cell library); base image digest not pinned |
| 4 | Post-layout simulation with wire resistance (RC extraction of the modulator) at tt/ss/ff | Today only wiring capacitance is simulated; this is the largest honest gap in "post-layout" | about 1 day (extraction) + about 3 h per corner for the 4096-sample SNDR | tt done 24-25 Nov: matched pair 56.71 dB (C only) vs 56.78 dB (with wire R), effect < 0.1 dB; ss/ff and the full 7170-R netlist open |
| 5 | Supply-ripple case | Only a gap in the audio-use checks | 2-3 h | done on the tile (30 Nov): 40.5 dB at 2.75 kHz, no resistor, Gear solver (`layout/tile2x2/pex/results/tilequality_psrr.json`) |
| 6 | Noise (kT/C, comparator) and mismatch (small Monte Carlo of the capacitors and comparator offset), sf/fs corners, 110 C | Without them the 60 dB SNDR is a noiseless number | 1-2 days | partly done 24 Nov (`dsm1/README.md`: comparator offset Monte Carlo at tt, MIM ratio from the PDK model, behavioural study with those sigmas, sf/fs/110 C/3.0 V screen at transistor level without layout); open: thermal noise at transistor level, offset Monte Carlo at the extremes, extracted-layout corners |
| 7 | Compare the thesis design on the same input (thesis behavioural 57.9 dB vs the extracted circuit) and tidy the comparison table | Already in the README and paper; keep the caveats | 1 h | done once, recheck against item 4 |
| 8 | Port sketch for the IHP SG13G2 run: devices, supplies, MIM, padframe, DRC/LVS decks (a written plan, not a port): `docs/IHP_PORT_PLAN.md`, written 24 Nov 2026, SG13G2 facts marked "check" | The call fabricates winners only after a port to IHP | half a day for the plan | plan written, no port |
| 9 | Freeze the repository, archive with a DOI (Zenodo), put the DOI in the paper | Camera-ready requirement | 1 h | after acceptance |

Order of work and what each step must not break:
- Items 1-3 are the submission minimum and should be finished by mid-January 2027.
- Items 4-6 change the post-layout numbers; if any SNDR, INL or audio result moves, update `layout/top_compact/AUDIO.md`, this README and the paper together, keep the old results in a dated subfolder, and report both.
- The earlier floorplans (`layout/top/`, `layout/top_compact_verified/`, `layout/adc_top_verified/`, `layout/adc_top_below/`) are **not included in this repository** (they are in the author's archive); numbers quoted for them in this README and in `layout/README.md` are history, not reproducible from here.
- Nothing in this list is silicon-proven; the README must keep saying so.

## Checklist against the challenge requirements

- [x] Open tools only / open PDK, named with commit
- [x] GDS of the whole design: `layout/adc_top/adc_top.gds` (modulator `layout/top_compact/dsm_top.gds`, decimator macro `reports/cic2_tiny_tapeout/openlane_final/`)
- [x] Clean DRC reports (open tools) in `reports/layout_signoff/`: Magic and the official KLayout deck, 0 for every cell, the modulator and the chip (standard-cell Magic noise explained in `layout/adc_top/README.md`; DRC is not a foundry sign-off)
- [x] Clean LVS reports (open tool) in `reports/layout_signoff/`: Netgen match for every cell, flat match for the modulator and the whole chip, wrong layouts rejected (LVS cannot see pins without devices; those were checked by KLayout connectivity probes)
- [x] One command reproduces the pre-layout results (`make reproduce`); [x] layout checks per cell and per level (`make layout-*`, `python3 tools/collect_signoff.py`); [ ] post-layout simulations have scripts (`layout/top_compact/run_all.sh`, `run_quality.sh`) but no single make target (about 8 h)
- [x] CI workflow `.github/workflows/ci.yml` has jobs for `make reproduce`, the DRC/LVS flow, the tile (`make tile-check tile-loop`) and the container; ran on GitHub, latest run #39 (11 Dec 2026, commit c33dbed), all four jobs passed. Netgen prints `NODE elements not supported` for the PDK's RF cells while reading the library; the design uses none of them
- [x] `Dockerfile` pins Magic/open_pdks/PDK commits via `tools/setup_open_pdks.sh`; the base image is pinned by digest (`ubuntu:24.04@sha256:168a88cc...`, 14 Dec 2026), but the Ubuntu apt packages installed on top are not version-pinned, and the image was built and `make reproduce` ran inside it in the CI `container` job (run #3); the `adc_top` flow is not in CI
- [x] Comparator and clock generator at transistor level, laid out, and simulated in the extracted loop at tt, ss and ff
- [x] Tile: wire resistance (paired 8-tone statistic, no degradation above about 1.6 dB), sf/fs/110 C, source resistance, level sweep, INL, supply rejection, no-resistor run (single runs; `layout/tile2x2/pex/SNDR_NOTES.md`); [ ] whole-loop transistor-level noise and mismatch (not done; OTA small-signal noise done, `layout/ota/noise/`; comparator-offset Monte Carlo, behavioural noise study and a layout-free corner screen are done, see `dsm1/README.md`); [x] post-layout SNDR, INL, closed loop at tt/ss/ff
- [x] Sources Apache-2.0 (`LICENSE`); [x] documentation CC-BY-4.0 (License section)
- [ ] Repository public, paper submitted (EasyChair, "Open-source Design Challenge"), DOI archive at camera-ready

## Fabrication route

The design is in Sky130A. For the IHP open-source MPW run it would have to be ported to SG13G2 or SG13CMOS5L: device sizes and thick-oxide supplies (3.3 V analog, 1.8 V digital here), MIM capacitors, DRC/LVS decks and the IHP padframe. This port is not done. The chip is 0.092 mm2 (532.9 x 172.8 um), well below the 5 mm2 limit. The Tiny Tapeout tile is 0.072 mm2 (319.24 x 225.76 um), before any IHP padframe, which is the part of the 5 mm2 that this design does not yet account for.

Conditions on the Open Silicon Award (call page updated 10 Dec 2026): 5 packaged chips and 5 bare dies, delivered only to a legal entity the team is affiliated with (never a private person), subject to export-control and sanctions checks; the receiving team publishes measurements within 12 months and presents them at a later SMACD. One presenter must attend SMACD 2027 in Seville in person (14 to 17 June 2027). The IHP port steps and what is unchecked are in `docs/IHP_PORT_PLAN.md`.

## License

Sources: Apache-2.0 (`LICENSE`). Documentation (this README, `docs/`, the paper source): CC-BY-4.0.


**Pre-layout INL/DNL** (DC sweep, ideal comparator/clock, TT): INL about +/-1.1 LSB10 at the 1-LSB measurement floor, gain error -0.66 %; see `dsm1/README.md` (INL / DNL) and `dsm1/results/inl_dnl.png`.

**Layout so far** (`layout/README.md`): transmission gate (single and multifinger), OTA core, the Cs/Ci capacitor array, the vcm replica, the comparator (a scripted large version and a compact multifinger version, 2701 um2, see below) and the analog top level `dsm_top` (all blocks placed and routed, flat LVS match) are DRC-clean in Magic and the official KLayout deck and match their schematics in Netgen (with negative tests). Cs/Ci = 2.0006/4.0013 pF extracted, ratio 0.5000 in all cap corners; the INL/DNL was re-run with the capacitor array's extracted substrate parasitics and did not change within its 1-LSB floor (`dsm1/README.md`).


## Where it could be used, and what is missing first

This is a 10-bit-class, 4 kHz-band, 8 kS/s converter (1.024 MHz clock, OSR 128). Measured pre-layout: 56.9 dB SNDR (about 9.2 ENOB), TT, no noise or mismatch; 60.2 dB on the extracted layout (single run, capacitance only; 56.7 dB without junction areas, so several dB of uncertainty; wire R changes it by < 0.1 dB at tt). Nothing here is silicon-proven.

**Voice band.** Telephone-grade speech (4 kHz) is the intended use and fits the SNDR. It is not suitable for music or hi-fi audio: the band stops at 4 kHz and 57 dB is far below the 90-100 dB expected of audio converters.

**Sensor ADC (best fit).** A first-order delta-sigma loop is inherently linear and accurate at DC, and the 8 kS/s output rate is far more than most sensors need, so the design suits slowly varying signals:

| Application | Why it fits | What the system needs around it |
|---|---|---|
| Temperature (thermistor, RTD, PTAT or bandgap sensor) | DC-accurate, kS/s is plenty | Bridge or bias, scaling to the +/-0.4 V input range, gain and offset calibration |
| Battery or supply monitor, potentiometer position | Low-rate DC measurement | Resistive divider to the input range |
| Light, gas, humidity and soil-moisture sensors | Slow signals; averaging over several outputs lowers noise | Transimpedance or other front end; sensor-specific biasing |
| Strain gauge, pressure bridge | Bridge output is differential and small | Instrumentation amplifier with gain (the ADC alone cannot resolve microvolts) |
| Vibration and condition monitoring | 4 kHz bandwidth covers low-frequency machine vibration | Anti-alias filter, accelerometer interface |
| Low-rate biosignals (ECG, EMG, EEG) | Band is well inside 4 kHz | 9 ENOB is marginal for ECG and low for EEG; high-gain low-noise preamp and DC blocking needed |

**What is missing before any of these (these are open items, not guarantees):**
- **Antialiasing.** The CIC2 gives about 26 dB at the first alias lobe, so a real input needs an analog low-pass filter in front; none is included.
- **Passband droop.** The CIC2 rolls off across the band and there is no compensation filter (acceptable for DC sensors, a mild effect on speech).
- **Noise.** Thermal (kT/C) and amplifier noise were only simulated in a behavioural loop (no effect on SNDR there; comparator noise and reference asymmetry are assumed values) and not at transistor level (`dsm1/README.md`). 1/f noise and drift matter for sensors and were not studied.
- **Mismatch, parasitics and corners.** The laid-out modulator `dsm_top` is extracted (capacitance only, no wire R, not a signoff RC deck) and passes a short closed-loop DC check at tt, ss/125 C/3.0 V and ff/-40 C/3.6 V (`layout/top_compact/pex/README.md` for the tight floorplan that is submitted (the two earlier floorplans, `layout/top_compact_verified/` and `layout/top/`, are not part of this repository); no mismatch on the extracted netlist and no sf/fs corners on it (a transistor-level screen without layout gives lower SNDR at sf, fs, hot and 3.0 V: `dsm1/README.md`). A sine-input run on the extracted netlist (tt, 4096 samples, 0.4 V at 1.75 kHz) gives 60.2 dB SNDR in the 4 kHz band for the tight floorplan (58.4 dB for the previous one, 59.3 dB for the first; INL, the audio levels and the ss/ff corners were re-run on it, the supply-ripple case did not converge there; see `layout/top_compact/AUDIO.md`), one run with 16 in-band bins and no noise sources.
- **Input range and calibration.** The input must be biased at `vcm` with about +/-0.4 V swing. The pre-layout sweep shows about +1 LSB offset and -0.66 % gain error, which a sensor system must calibrate out.
- **Known loop issue.** The `vcm` replica node is kicked by the switches (see `dsm1/README.md`) and is a likely source of comparator decision errors; the fix is not built.
- **Integration.** A 3.3 V to 1.8 V level shifter is laid out (`layout/levelshift/`: DRC 0, KLayout 0, LVS match, 5 negative tests, 9-condition sim); it is placed with the decimator in a combined `adc_top` (`layout/adc_top/`, 23 Nov: KLayout DRC 0, Magic DRC 0, flat LVS of the whole chip matches with 5 fault injections detected, shifter-to-flop timing margin about 11 ns), the supply of the decimator side must stay within 1.62 to 1.89 V, and the Tiny Tapeout 3.3 V template changes are not done; the clock generator is laid out but the bias is not.

## Comparison with the 0.35 um thesis design

Same architecture (1st-order SC delta-sigma, 2nd-order CIC, OSR 128, 4 kHz band, 1.024 MHz clock). Different process and supply, and different simulation levels, so this is context, not a ranking.

| | Thesis (0.35 um, 1.5 V) | This design (Sky130, 3.3 V) |
|---|---|---|
| SNR / SNDR | 57.9 dB (MATLAB Delta-Sigma Toolbox model, 1024 samples) | 56.9 dB (transistor-level ngspice, N=4096, real comparator and clock, TT) |
| ENOB | 9.33 bits | about 9.2 bits |
| Dynamic range | 59.8 dB | not measured |
| INL | not compared (the thesis figures may contain typing errors) | about +/-1.1 LSB10, at a 1-LSB measurement floor (33 DC levels, ideal comparator and clock) |
| DNL | not compared (same reason) | step DNL 0.03 LSB (a slope check, not code-width DNL) |
| Power | 2.7 mW average, 29.4 mW peak | not measured |
| Integrator op-amp | folded cascode with an inverting second stage, 1.5 pF compensation (after Yap), gain at least 60 dB, UGBW 22 MHz (thesis Ch. 6.15) | self-biased inverter OTA, 42 dB, UGBW 151 to 409 MHz (a different amplifier) |

The thesis INL/DNL values are deliberately not compared; no noise, mismatch or parasitics are included in the numbers here. The other thesis numbers are from its Chapter 6.

**Compact comparator layout** (`layout/comp_compact/`): 69.9 x 38.6 um = 2701 um2 versus 5033 um2 for the first scripted layout; Magic DRC 0, official KLayout deck 0, Netgen LVS match (27 devices) with three fault injections detected. Extracted-capacitance simulation (TT, wire capacitance to substrate only, no wire resistance): offset -1.25 mV, no hysteresis, decision delay 2.8 ns, versus -3.25 mV and 2.9 ns for the first layout and +/-0.25 mV and 2.2-2.7 ns for the schematic (`results/analog/comp_postlayout.jsonl`, `layout/README.md`).

## References

[1] A. C. Abad, *A 0.35 um Low Voltage ADC using Delta-Sigma Modulator with CIC Decimation Filter*, M.Sc. thesis, De La Salle University, Manila, 2011.

[2] A. C. Abad and I. R. Sta Rita, selectable-gain inverter amplifier `tt_um_alexandercoabad_mixedsignal`, Tiny Tapeout SKY 25a (2025). The selectable-gain network is not used in this entry; only the inverter core is reused.


## Integrator bias
The 10 Gohm resistor between `out` and `g` used in the earlier results is not required. `layout/top_compact/tb_psr_loop.py` runs the extracted modulator (`pex/dsm_top_pex_pruned.spice`) with the element removed (`none`) or replaced by an anti-parallel pFET pair (`pair`), starting from a DC solution or from a power-up (Vdda ramp 0 to 3.3 V in 2 us, clock from 4 us, `g` initially 0 V or 3.3 V). 24 clocks per input level, typical corner, 27 C:

| case | density at vin = 0 / +0.3 / -0.4 V (ideal 0.50 / 0.69 / 0.25) | g range |
|---|---|---|
| none, power-up, g0 = 0 V | 0.50 / 0.75 / 0.25 | 1.51-1.75 V |
| none, power-up, g0 = 3.3 V | 0.50 / 0.75 / 0.25 | 1.51-1.75 V |
| **tile** (`layout/tile2x2/pex/`), none, power-up, g0 = 0 V | 0.50 / 0.75 / 0.25 | 1.51-1.75 V |
| **tile**, none, power-up, g0 = 3.3 V | 0.50 / 0.625 / 0.25 | 1.51-1.75 V |
| pFET pair, DC start | 0.50 / 0.625 / 0.25 | 1.51-1.75 V |
| pFET pair, power-up, g0 = 0 V | 0.50 / 0.75 / 0.25 | 1.51-1.75 V |

Limits: counts from 24 clocks are coarse; only the typical corner; leakage on `g` is whatever the PDK models give; most SNDR figures elsewhere in this README were taken with the 10 Gohm resistor (the tile has a no-resistor Gear run, 59.5 dB). The two **tile** rows use the extraction of the Tiny Tapeout tile (decimator and level shifters removed, wiring C only, 1843 fF; `layout/tile2x2/pex/`); the other rows are the earlier floorplan.
