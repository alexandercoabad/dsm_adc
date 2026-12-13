# Bench bring-up plan for the tile (nothing here has been measured)

This is the test plan for the Tiny Tapeout board; no silicon exists for this design yet, so every number below is a simulation value from the extracted netlist (tt, 27 C), not a measurement.

**Supplies.** VAPWR 3.3 V (modulator), VDPWR 1.8 V (decimator), VGND. Power the 1.8 V rail and the 3.3 V rail from separate, current-limited supplies; the analog pins are limited to 4 mA by the Tiny Tapeout template. Keep `ena` high and pulse `rst_n` low for at least 3 clocks of the ua[4] clock after power-up (the gate-level decimator starts correctly from unknown flip-flop states, `layout/tile2x2/gl/`).

**Clock.** One 1.024 MHz square wave, 0 to 3.3 V, on ua[4]. A level shifter on the chip makes the 1.8 V clock for the decimator from it, so the Tiny Tapeout `clk` pin is not used. The code rate is 8 kS/s (clock / 128).

**Common mode.** ua[3] is the replica output, not an input. Measure it with a high-impedance meter first (about 1.63 V in simulation at tt). Every other level is set relative to the measured value.

**Reference and input.** ua[1] = vcm + 0.8 V, ua[2] = vcm - 0.8 V (differential reference 1.6 V). ua[0] = vcm + vin, with vin up to +/-0.4 V (-6 dBFS) for the SNDR tests. Code = 512 + 640 x vin (10 bits on uo_out[7:0] and uio_out[1:0]).

| Step | Stimulus on ua[0] | Expected code (simulation) |
|---|---|---|
| 1 DC low | vcm - 0.4 V | about 256 |
| 2 DC mid | vcm | about 512 |
| 3 DC high | vcm + 0.4 V | about 768 |
| 4 Bit density (ua[5] probe off) | the three DC levels | modulator bit density 0.25 / 0.50 / 0.75 (visible as the code average) |
| 5 SNDR | 1.75 kHz sine, 0.4 V peak, coherent with 4096 modulator clocks | 56 to 59 dB single runs, several dB of run-to-run spread (`layout/tile2x2/pex/SNDR_NOTES.md`) |

**What to record.** The supply currents, the measured vcm, the code at the three DC levels (average of at least 4096 codes), and the SNDR from a coherent record. Do not load ua[5] (the integrator output probe) with an instrument during the SNDR test; it adds capacitance to a sensitive node.

**What would be a failure.** vcm far from 1.6 V (replica not started), a code stuck at 0 or 1023 (comparator or level shifter), or a code range far narrower than 640 per volt (reference mismatch). A single low SNDR run is not a failure on its own: use several records.
