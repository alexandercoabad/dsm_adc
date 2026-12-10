# Whole-loop mismatch Monte Carlo of the extracted tile (assumed mismatch)

8 runs (`run_mm_queue.sh`, seeds 1-8; netlist built by `mm_netlist.py`), extracted tile `tile_pex_pruned.spice`, tt, 27 C, 3.3 V, 4096 points, 0.4 V peak at bin 7, no resistor, `method=gear` (same setup as the 59.51 dB run, `results/top_sndr_pexp_tt_noleak_gear.json`).

**Mismatch used (an assumption, not PDK data).** Every one of the 253 thick-oxide transistors gets a series DC source at its gate, drawn from N(0, (20 mV um / sqrt(W L))^2) with W, L as written in the netlist (rms 11.2 mV over the tile, worst about 37 mV, small comparator devices the largest); every one of the 16 MIM unit caps gets a width scaled by N(1, 0.01^2). The PDK models give this device type no usable per-instance mismatch in ngspice (the sample is a single global parameter); the earlier comparator study (`dsm1/README.md`, 78 runs, PDK per-device model through model copies) gave sigma 13.0 mV for the comparator offset, the same size as the assumed offsets here.

| seed | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
|---|---|---|---|---|---|---|---|---|
| SNDR (dB) | 57.03 | 58.84 | 57.46 | 59.28 | 59.11 | 59.77 | 60.23 | 54.94 |

Mean 58.33 dB, standard deviation 1.75 dB, range 54.94 to 60.23; no-mismatch run 59.51 dB. All runs completed, mean bit density 0.494 to 0.499. For comparison the ideal loop alone varies with a standard deviation of 2.7 dB from run to run (52 to 66 dB, `tools/mc_ideal.py`), so these eight runs show no mismatch-induced loss that this sample size can resolve. They do not exclude a loss of a few dB.

**Limits.** 8 samples; assumed Pelgrom coefficient and capacitor sigma; gate offsets only (no current-factor or oxide-thickness variation, no resistor mismatch, no systematic gradients); one corner. Not a measurement.
