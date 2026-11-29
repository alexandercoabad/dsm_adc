# Input-dither test on the tight floorplan (23-24 Nov 2026)

Testbench-only: a seeded uniform random voltage (one value per clock, held, +-amplitude) in series with `vin`; modulator layout and netlist unchanged (`tb_top_quality.py` cases `idle_dc6*`, `idle_dith40`; `dither.sh`, `dither2.sh`). Extracted pruned netlist, tt/27 C/3.3 V, Hann window, band 0..4 kHz. One run per row.

## Focused test: +6.4 mV DC (an input that produces a tone on this netlist), N = 2048 (`results/quality_idle_dc6*.json`)

| Dither | density | in-band noise (dBFS) | strongest bin 0..10 kHz | peak above median floor |
|---|---|---|---|---|
| none | 0.5029 | -79.3 | **-38.7 dBFS at 6.0 kHz** | 39.1 dB |
| +-4 mV | 0.5029 | -68.1 | -38.9 dBFS at 6.0 kHz | 27.2 dB |
| +-12 mV | 0.5029 | -65.9 | -39.6 dBFS at 5.5 kHz | 20.2 dB |
| +-20 mV | 0.5029 | -50.5 | -41.3 dBFS at 5.5 kHz | 9.2 dB |

## Earlier idle point, +3.2 mV DC, N = 4096
Undithered: pure 0101... pattern, no tone (in-band floor -223 dBFS). +-40 mV dither: in-band noise -44.8 dBFS (`quality_idle_dith40.json`). The +-4 mV runs at this DC value were interrupted and are not available.

## Reading
- **Input dither of this kind does not remove the tone.** The 6 kHz tone stays at about -39 to -41 dBFS for dither up to +-20 mV. The "peak above floor" falls only because the noise floor rises towards the tone (in-band noise worsens by 11 dB at +-4 mV and by 29 dB at +-20 mV).
- So on this modulator, as set up here, dither costs noise and buys no tone suppression. Raising the amplitude further would trade the tone for noise that is worse than the aliased tone it replaces (the tone after the CIC2 and decimation to 8 kS/s is about -60 dBFS, estimated from the CIC2 response at 6 kHz of about -21 dB).
- Possible reasons, not tested: dither added only at the input of a first-order loop shapes with the signal transfer, so it is not high-pass shaped like the quantisation error; the tone is a deterministic limit cycle set by the DC level. A dither injected at the quantiser (comparator) input, or a second-order loop, are the usual remedies; both change the netlist and were not tried.
- Caveats: single runs, one seed, one DC level, N = 2048, no decimated output measured. The paper makes no dither claim.
