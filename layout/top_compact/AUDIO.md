# Audio-oriented checks on the extracted modulator, tight floorplan (23 Nov 2026)

Extracted, pruned netlist of `dsm_top` (tight floorplan, 41,410 um2, wiring capacitance only, no wire R), tt / 27 C / 3.3 V, real clock generator and comparator, 1.024 MHz, N = 4096 (+64 start-up), Hann window, band 0..4 kHz (16 bins), 1.75 kHz sine (bin 7), full scale = vref 0.8 V peak.
Scripts: `tb_top_quality.py` (cases), `run_quality.sh` (sequential, restartable), `ideal_first_order_ref.py` (ideal-loop reference), `plot_quality.py`; results `results/quality_*.json`, `results/quality_*_bits.txt`, `results/quality_sndr_vs_level.png`. About 60 min per case.
**Status (23 Nov):** all cases below re-run on the tight floorplan, **except supply ripple**, which did not converge (see below). The same cases on the previous 51,256 um2 floorplan are in `../top_compact_verified/AUDIO.md`.

| Case | Result (tight floorplan) | Previous floorplan | Ideal first-order loop (12 runs, same bench) |
|---|---|---|---|
| -60 dBFS sine (0.8 mV) | **SNDR -4.6 dB**; signal bin at -55 dBFS, equal to the noise: not resolved | -6.87 dB | -8.0 to -0.3 dB (median -3.8) |
| -40 dBFS sine | **SNDR 14.70 dB** (signal -40.47 dBFS, in-band noise -55.18 dBFS) | 8.43 dB | 11.3 to 25.5 dB (median 13.4) |
| -20 dBFS sine | **SNDR 44.61 dB** | 41.71 dB | 37.0 to 52.7 dB (median 43.1) |
| -6 dBFS sine (`results/top_sndr_pexp_tt.json`) | **SNDR 60.19 dB** | 58.37 dB | 51.4 to 63.9 dB (median 58.2) |
| -3 dBFS sine | **SNDR 61.37 dB** (one run) | 67.82 dB | 59.1 to 66.2 dB (median 63.2) |
| -6 dBFS sine, **ss / 125 C / 3.0 V** | **SNDR 51.76 dB** (density 0.498) | 49.18 dB | 51.4 to 63.9 dB |
| -6 dBFS sine, **ff / -40 C / 3.6 V** | **SNDR 58.61 dB** (density 0.5002); converged on this netlist, whereas the previous floorplan's netlist stopped converging | not obtained | - |
| -6 dBFS sine, 50 mV ripple at 2.75 kHz on vdda (supply rejection) | **not obtained**: ngspice stopped converging at 0.77 ms of 4.06 ms (default), 1.04 ms (`method=gear`) and 2.40 ms (`itl4=200 gmin=1e-11 abstol=1e-13 cshunt=1e-17`); a fourth attempt with a finer maximum time step (`DIV=200`) was started and had not finished when this was written | 39.2 dB | - |
| DC +3.2 mV (idle) | density 0.5000; the bit stream is a pure 0101... pattern (in-band floor -223 dBFS), **no in-band tone and no tone at 5 kHz** | density 0.5024, tone near 5 kHz at -42 dBFS | - |

## Reading

- **Dynamic range is the limit of a first-order single-bit loop at OSR 128, not of the layout.** The extracted layout follows the ideal model within its single-run spread (all points are inside the ideal spread; on the previous floorplan -40 dBFS was 3 dB below its minimum). SNDR falls about 1 dB per dB below about -6 dBFS and reaches 0 dB near -58 dBFS. Speech at -30 dBFS rms is therefore about 30 dB SNDR; usable for intelligibility, not for quality audio.
- **Supply rejection is not re-measured on this floorplan** (the run does not converge). The previous floorplan gave about 39 dB at 2.75 kHz for a single-ended input and a vcm that follows the supply (inputs and references held fixed); nothing in the layout change is expected to alter this strongly, but it is not shown.
- **Idle tone.** On the previous floorplan, with +3.2 mV DC the loop produced a tone near 5 kHz at about -42 dBFS. On this floorplan the same +3.2 mV gives a pure 0101... pattern with no tone: the tone frequency depends on the DC input relative to the circuit's own offset (INL sweep offset now -1.06 LSB10, +0.59 before), so this is one different point on the same behaviour, not a removal of the tone. The earlier text follows for reference, from the previous floorplan. A 2nd-order CIC (R = 128) attenuates 5 kHz by only about 13 dB, and after decimation to 8 kS/s it **aliases to 3 kHz at about -55 dBFS**. A -55 dBFS tone in silence is audible with headphones; for telephone speech it is masked by the signal. A dither input or a higher-order loop removes it. Only this one DC value was run; other small DC inputs produce tones at other frequencies (they move with the offset from mid-scale).
- **-60 dBFS.** The 0.8 mV sine is invisible in the bit stream (no bit slips in 4096 samples); the ideal loop shows 2 to 6 slips and also cannot resolve the signal. Below about -50 dBFS the converter has no signal response in a 4096-sample window.

Honest limitation: every SNDR here is a single 4096-sample run with 16 in-band bins, so differences of a few dB between the two floorplans (e.g. -3 dBFS: 61.4 against 67.8 dB; ss: 51.8 against 49.2 dB) are inside the spread and are not layout effects. The supply-ripple case is missing.

Not covered: the decimated output (these are modulator bits), THD beyond what SNDR includes, the real 1/f noise of the devices, SNDR over the whole PVT grid (tt, ss and ff at -6 dBFS).
