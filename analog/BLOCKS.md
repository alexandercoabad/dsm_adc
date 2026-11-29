# Sub-block characterisation (21 Nov 2026)

`analog/characterize.py ota|integrator|comparator|vcm [tt|ss|ff]` (ngspice, Sky130 `g5v0d10v5`, **schematic level, ideal wiring, no mismatch**). Corners: tt 27 C 3.3 V, ss 125 C 3.0 V, ff -40 C 3.6 V. Raw results `results/analog/block_*.json`, plots `results/analog/block_*_<corner>.png`.

## OTA (inverter core, header/footer on, self-biased point out = g, load 1.5 pF)

| | tt | ss | ff |
|---|---|---|---|
| bias vg = out (V) | 1.626 | 1.506 | 1.764 |
| supply current (uA) | 486.5 | 276.4 | 896.5 |
| DC gain (V/V, dB) | -137.0, 42.7 | -130.6, 42.3 | -132.7, 42.5 |
| -3 dB (MHz) | 1.88 | 1.18 | 3.21 |
| unity-gain freq (MHz) | 250.74 | 151.08 | 408.89 |
| phase margin, beta = 1 (deg) | 80.6 | 81.1 | 80.3 |
| loop UGF, beta = 2/3 (MHz) | 165.92 | 100.04 | 270.48 |
| phase margin, beta = 2/3 (deg) | 84.1 | 84.4 | 83.9 |
| input noise 1 kHz / 100 kHz (nV/rtHz) | 77.3 / 10.3 | 88.0 / 11.9 | 63.3 / 8.3 |
| input noise, 0-4 kHz (uV rms) | 6.15 | 7.0 | 5.04 |
| output range at half gain (V) | [0.947, 2.387] | [0.854, 2.19] | [1.038, 2.633] |

Single-pole-like response (phase margin about 80 deg) because the simulation has no wiring and no switch parasitics. DC gain is only about 42.5 dB (inverter with L = 2 um), so the integrator gain error is dominated by it (see below). Noise is the OTA alone (resistors/switches not included).

## SC integrator (Cs 2 pF / Ci 4 pF, real TGs and OTA, ideal non-overlapping phases at 1.024 MHz; per-cycle output step for a constant input difference d)

| | tt | ss | ff |
|---|---|---|---|
| gain error, abs(d) = 0.05 V | -2.92 % | -3.16 % | -2.84 % |
| gain error, abs(d) = 0.2 V | -3.06 % | -3.34 % | -2.96 % |
| gain error, abs(d) = 0.4 V | -4.21 % | -5.29 % | -3.77 % |
| offset per cycle, abs(d) = 0.05 V | 0.95 mV | 0.86 mV | 0.76 mV |
| offset per cycle, abs(d) = 0.2 V | 1.15 mV | 1.11 mV | 0.95 mV |
| offset per cycle, abs(d) = 0.4 V | 3.55 mV | 5.02 mV | 2.68 mV |
| phase 2 settling to 1 % (ns) | 16.9 | 31.7 | 9.8 |

Gain error is the odd part of the step (-2.8 to -5.3 %: finite OTA gain and its fall-off with output swing); offset is the even part (switch charge injection and leakage, 0.8-5 mV per cycle at the output, which acts as a DC input offset). A first-order loop tolerates both: it shifts the input-referred offset and the gain by the same few percent. Settling takes 10-33 ns of the 450 ns available.

Plot `block_integrator_<corner>.png` shows 6 cycles at a constant d = +0.2 V, so the output ramps 0.1 V per cycle (1.36 to 1.95 V); it is a step test, not the loop's output swing. The spike at t = 0 is the `.ic`/`uic` start-up, not a circuit effect. In the closed loop (post-layout runs `layout/top_compact/loop_pexp_*.json`) the integrator output swings 1.07-2.12 V (tt), 0.84-1.98 V (ss), 1.08-2.26 V (ff), against an OTA half-gain range of 0.95-2.39 / 0.85-2.19 / 1.04-2.63 V: the margin is thin at the low end (about 0.1 V at tt, none at ss, 0.04 V at ff), which is where the larger gain error at |d| = 0.4 V comes from.

## Comparator (StrongARM + isolating inverters + NOR SR latch, 50 fF loads)

| overdrive | tt delay | ss delay | ff delay |
|---|---|---|---|
| 1 mV | 2.97 ns | 4.44 ns | 2.28 ns |
| 3 mV | 2.88 ns | 4.24 ns | 2.2 ns |
| 10 mV | 2.73 ns | 4.02 ns | 2.1 ns |
| 30 mV | 2.62 ns | 3.85 ns | 2.04 ns |
| 100 mV | 2.55 ns | 3.72 ns | 1.99 ns |
| 300 mV | 2.47 ns | 3.59 ns | 1.92 ns |
| supply current (avg, uA) | 6.0 | 3.1 | 9.4 |

Decision delay is 2-4 ns and almost independent of overdrive down to 1 mV (strong regeneration); no wrong decisions were seen with an ideal source.

**Source-impedance sensitivity** (6 alternating decisions, resistor in series with the + input only; 3 / 10 / 30 mV overdrive, tt): 
- 0 ohm: 3mV 6/6 correct, 10mV 6/6 correct, 30mV 6/6 correct
- 100 ohm: 3mV 6/6 correct, 10mV 6/6 correct, 30mV 6/6 correct
- 300 ohm: 3mV 3/6 correct, 10mV 6/6 correct, 30mV 6/6 correct
- 1000 ohm: 3mV 3/6 correct, 10mV 3/6 correct, 30mV 6/6 correct
- 3000 ohm: 3mV 3/6 correct, 10mV 3/6 correct, 30mV 3/6 correct

Finding: the comparator is accurate for source resistances up to about 100 ohm; from 300 ohm the input-pair drain edges kick the input and decisions below 10 mV overdrive fail (the output sticks at one value), from 1 kohm below 30 mV. In the modulator it is fed by the OTA output, whose closed-loop output impedance at the evaluation instant was not extracted here; the closed-loop checks (bit density, SNDR) pass, but this is the first thing to check if the comparator or its wiring is changed.

## vcm replica (inverter core at 1/8 width, self-biased)

| | 3.0 V | 3.3 V | 3.6 V | line regulation |
|---|---|---|---|---|
| tt 27 C | 1.4576 V (40.4 uA) | 1.6242 V (61.2 uA) | 1.7908 V (85.8 uA) | 555.3 mV/V |
| ss 125 C | 1.5065 V (34.5 uA) | 1.6768 V (49.4 uA) | 1.8468 V (66.6 uA) | 567.2 mV/V |
| ff -40 C | 1.4303 V (49.9 uA) | 1.5947 V (78.8 uA) | 1.7595 V (113.2 uA) | 548.7 mV/V |

vcm tracks the supply (about 0.49-0.51 x Vdd): it is a ratiometric reference, not a regulated one. In the test benches vrp and vrn are set as vcm +/- 0.8 V, and the OTA bias point follows vcm because it is the same circuit scaled.

## Not covered

Mismatch / Monte Carlo (comparator offset, vcm replica offset), comparator thermal noise, OTA with real layout parasitics (extracted layout results exist only for the whole modulator), switch noise (kT/C), supply rejection.
