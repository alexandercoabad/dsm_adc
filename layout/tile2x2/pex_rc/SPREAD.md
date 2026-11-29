# Single-run spread of the tile SNDR (TT, 27 C, 3.3 V, 4096 samples, 0.4 V, 10 GOhm out-g path)
Same netlist (`tile_pex_pruned.spice`, wiring C, junction areas) at other coherent input bins (`run_spread.sh`):
| input | SNDR |
|---|---|
| bin 7, 1.75 kHz (repo run) | 56.39 dB |
| bin 9, 2.25 kHz | 57.34 dB |
| bin 11, 2.75 kHz | 57.47 dB |
| bin 5, 1.25 kHz | FAILED: ngspice stopped at 0.97 ms of 4.06 ms (timestep too small) |
| bin 13, 3.25 kHz | FAILED: ngspice stopped at 47 us of 4.06 ms (timestep too small) |
One netlist varies by about 1 dB across tones, so the 48.5 to 58.8 dB spread between the five TT netlist variants (pexp 56.4, pexn 58.8, rcs 51.8, rcsn 54.4, rcs0 48.5) is not an input-tone effect. Analysis choice alone (Hann/Blackman, +-2/+-3 signal bins) moves the saved bitstreams by under 1 dB.
