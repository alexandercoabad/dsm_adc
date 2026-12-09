# OTA noise (transistor level, small signal)

`ota_noise.py` (ngspice 42, Sky130A models, `SKY130PR` set as for the other scripts) sets the self-biased inverter OTA (`../ota_core_sch.spice`, WN 32 / WP 128 um, L 2 um, 3.3 V) to its trip point (output 1.65 V, found by bisection) and runs `.noise` from 1 Hz to 500 kHz. The Sky130 g5v0d10v5 models include thermal and flicker noise. Results are the input-referred noise of the amplifier alone:

| Corner | DC gain at trip | 1 kHz (nV/rtHz) | 100 kHz (nV/rtHz) | rms 1 Hz - 4 kHz (uV) | rms 1 Hz - 512 kHz (uV) |
|---|---|---|---|---|---|
| tt, 27 C | 139 | 77.1 | 10.2 | 6.13 | 9.12 |
| ss, 27 C | 149 | 81.3 | 10.8 | 6.47 | |
| tt, 110 C | 115 | 84.2 | 11.3 | 6.70 | |

A 0.4 V peak sine is 283 mV rms, so 6.1 uV over the whole 4 kHz band is a 93 dB limit. Referred to the modulator input, the switched-capacitor integrator multiplies the OTA input noise by (Cs + Ci + Cp)/Cs, about 3 (Cs 2 pF, Ci 4 pF), which gives about 18 uV or 84 dB. The sampling noise of Cs (kT/C, 64 uV rms per sample, about 5.7 uV in band after the OSR 128 averaging) is the other large term and is analytic (`dsm1/README.md`, noise Monte Carlo, about 89.9 dB). Both are far above the quantisation limit of a first-order loop (57 to 60 dB), so the amplifier noise does not set the SNDR.

**Limits.** Small-signal, open loop, at the trip point, one amplifier; no switch noise, no comparator noise, no folding of the sampled wideband noise (the in-band part of the 1 Hz-512 kHz integral is already counted above), nothing below 1 Hz, and no transient noise of the whole loop (ngspice has no usable transient device noise for these models; the `noisy=1` resistor flag gives no noise in ngspice 42). Not a measurement.
Reproduce: `make ota-noise` (about 2 minutes).
