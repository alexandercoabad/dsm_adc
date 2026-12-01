# Source impedance and extra corners on the tile (1-2 Dec 2026)
Netlist `tile_pex_pruned.spice` (wiring C, junction areas), 4096 samples, 0.4 V at 1.75 kHz, 16-bin band, 10 GOhm out-g path. Baseline: tt 27 C 3.3 V, ideal source, 56.39 dB.
`RSRC` in `tb_top_sndr_RSRC.py` puts a series resistor between each of the three sources (vin, vrp, vrn) and the tile pins.

| Test | SNDR | Solver | bit density |
|---|---|---|---|
| tt, 1 kOhm source impedance | 55.73 dB | Gear (default stopped at 129 us) | 0.4973 |
| tt, 10 kOhm source impedance | 61.09 dB | Gear (default stopped early) | 0.4961 |
| sf, 27 C, 3.3 V | 50.08 dB | default | 0.4998 |
| fs, 27 C, 3.3 V | 51.73 dB | default | 0.4971 |
| tt, 110 C, 3.3 V | 47.77 dB | default | 0.4963 |

Reading (single runs, no noise or mismatch; the ideal first-order loop alone spans 52-66 dB, SD 2.7 dB, from the start state):
* Source impedance: 1 and 10 kOhm are inside the run-to-run spread on both sides of the baseline (55.7, 61.1 vs 56.4); no degradation seen. The RC settling (10 kOhm x 2 pF = 20 ns of a 488 ns half period) is small, as expected. The Gear runs are not matched to the trapezoidal baseline; a Gear run at an ideal source was not made.
* sf, fs: 4.5-6 dB below tt, like ss (51.7 dB); not a resolved effect on its own.
* 110 C: 47.8 dB, below the ideal-loop range and the lowest value of all tile runs; consistent with leakage/threshold offset growing with temperature, but one run with no control, so only a likely degradation.
