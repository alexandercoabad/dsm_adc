# Tile SNDR on the extracted netlist (28 Nov 2026, in progress)
Netlist `tile_pex_pruned.spice` (modulator only, wiring C, no wire R, 1843 fF). Testbench `tb_top_sndr.py`: A = 0.4 V, vref 0.8 V, 1.024 MHz, N = 4096 + 64 start-up clocks, fin = 7 bins = 1.75 kHz, Hann window, band 0..4 kHz (OSR 128).

## Why the first attempt stopped at 80 us
Reproduced with `diag_stall.py`: with no resistive path on the integrator input node `g`, ngspice stops at 80.5689 us (clock fall of cycle 82, "Timestep too small", about 30 min of wall time spent before it gives up).
With `Rleak out g 1e10` (the 10 Gohm of the SMACD testbench) the same run passes (90 us in 68 s). Two simulations at once were about 5x slower than one each on the 2-vCPU machine, so the runs go one at a time.
This is a testbench choice, not a layout change: the tile has no bias element. 10 Gohm x 0.9 pF is a 9 ms time constant, far longer than the 1 us clock, so it does not load the loop. A fully floating `g` is physically a node set by leakage and charge injection; ngspice cannot integrate it over thousands of clocks, so the SNDR number is for "g held by a 10 Gohm leak", the same condition as the SMACD figures.

## Results
tt, 27 C, 3.3 V, `pexp` (with junction areas): **56.39 dB** (Hann, +-2 bins, band 16 bins = 4 kHz), 57.41 dB with +-3 bins, 56.89 dB with Blackman +-3; bit density 0.4976; peak at bin 7. Files `results/top_sndr_pexp_tt_r1e10.json`, `results/top_bits_pexp_tt_r1e10.txt` (4096 bits), `results/spectrum_pexp_tt.png`. Ran 22:26 to 23:17 (51 min).
tt, `pexn` (without junction areas): running since 05:31 (the first attempt died when the session paused)
ss, 125 C, 3.0 V: pending
ff, -40 C, 3.6 V (time step T/100): pending
Reminder from the earlier work (layout/top_compact/pex/README.md): the loop SNDR depends on the junction-area assignment of the extraction by about +-2 dB, so `pexp` and `pexn` are reported together.
