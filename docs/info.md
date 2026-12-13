## How it works

A first-order, single-bit switched-capacitor delta-sigma modulator (3.3 V, self-biased inverter integrator, StrongARM comparator, 1.024 MHz clock, OSR 128) feeds a 2nd-order CIC decimator (R = 128, 1.8 V) through thick-oxide level shifters. The output is a 10-bit code at 8 kS/s in a 4 kHz band.

## How to test

Apply 3.3 V to VAPWR and 1.8 V to VDPWR. Drive ua[4] with a 1.024 MHz, 3.3 V clock. ua[3] is the common-mode voltage made on the chip (a self-biased replica, about 1.63 V in simulation): measure it, do not drive it. Set ua[1] to vcm + 0.8 V and ua[2] to vcm - 0.8 V, and drive ua[0] with the input around vcm. Read the code on uo_out[7:0] and uio_out[1:0].

## Checks

DRC (Magic and the official KLayout deck), flat LVS with fault-injected negatives and a closed-loop run of the extracted modulator are scripted: `make tile-check tile-loop` (about 6 minutes), also run by the GitHub Actions workflow `ci`. Details in the README.

## External hardware

A bench supply or source for each analog pin (vin, vrp, vrn, a 3.3 V 1.024 MHz clock; vcm is made on the chip and only measured). No bias resistor is used: the integrator input node is internal and floating; in simulation it settles to the same range from both start states and a full-length no-resistor run works with the Gear solver, but its leakage on silicon is not modelled (see docs/TT_PORT_NOTES.md).
