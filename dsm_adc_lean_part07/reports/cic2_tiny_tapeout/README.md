# CIC2 decimator: Tiny Tapeout hardening run (19 Nov 2026)

Evidence for the **decimator block only**. Not the modulator, not the full ADC.

Source: https://github.com/alexandercoabad/CIC2, commit `89669b1848e6f68da8d60f74101de3176ca35f22`
(Tiny Tapeout main 8f7b5060, LibreLane 3.0.14, sky130A / sky130_fd_sc_hd, PDK build `ciel` 8afc8346...).
Workflow run: https://github.com/alexandercoabad/CIC2/actions/runs/44440581581
Top module `tt_um_cic2_decimator` (wrapper `project.v` + `cic2.v` + `cic_adc_out.v`).

## Results (from `openlane_final/metrics.json`)

| Item | Result |
|---|---|
| Yosys cells / area | 450 cells, 5257.5 um2, 90 DFFs (36 % of area) (`openlane_steps/yosys_stat.rpt`) |
| Placed standard-cell area | 6510 um2 (includes 225 tap cells, 23 clock buffers, 68 timing-repair buffers incl. 51 hold buffers) |
| Tile (die) | 161 x 111.52 um = 17955 um2; core utilisation 39 %. Die size is the Tiny Tapeout tile, not what the design needs |
| Magic DRC | 0 errors (`openlane_steps/drc.magic.rpt`) |
| Netgen LVS | "Circuits match uniquely", 545 devices, 559 nets (`openlane_steps/netgen_lvs.log`) |
| Antenna | 0 violating nets |
| Tiny Tapeout precheck | all 15 checks pass (`precheck/`) |
| Gate-level simulation | cocotb on the post-layout netlist: 3 of 3 tests pass (`test_pins`, `test_against_model`, `test_dc_levels`) (`gatelevel/results.xml`, waveform `tb.fst`) |
| Setup / hold | 0 violations at all 9 corners; worst setup slack +5.06 ns (SS, 100 C, 1.60 V), worst hold +0.12 ns (FF) |
| Power | 0.595 mW total (TT, 1.8 V), see caveat 2 |

## Caveats: what this does not show

1. **Clock.** The run constrains a 50 MHz clock (period 20 ns, generic fallback SDC, no user SDC). The ADC runs the decimator at the modulator clock (1.024 MHz). Timing slack at 1.024 MHz is therefore large, but it was not run at that period.
2. **Power is not an ADC power figure.** It comes from the generic flow's default switching activity at 50 MHz, not from simulated activity of this design at 1.024 MHz. Do not quote it as the decimator's power in the ADC.
3. **Slew.** 44 max-slew violations are reported at the SS/100 C corners (22 to 44 depending on the min/nom/max setting), none at TT or FF. The flow's own pass/fail checks still passed (`design__violations` = 0). The Tiny Tapeout flow does not treat this as a failure; say so if you quote corner results.
4. **KLayout DRC was not run inside the flow** (`klayout__drc_error__count not reported`); KLayout checks come from the separate precheck.
5. **Supply.** The decimator is 1.8 V `sky130_fd_sc_hd`; the modulator is 3.3 V. A level shifter cell now exists in `layout/levelshift/` (placed with the decimator in `layout/adc_top/`, 20 Nov).
6. **Equivalence to this repo's RTL** (`rtl/`) is not checked here: the run used the CIC2 repo's own copy of the sources. Diff the two before claiming they are the same (the 90 flip-flops match the README's count).
7. `test.py` (the cocotb tests) was not among the supplied files, so what `test_against_model` compares against is not verified here.
