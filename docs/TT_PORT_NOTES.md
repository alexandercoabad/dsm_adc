# Porting the SMACD ADC to Tiny Tapeout: status and open items (27 Nov 2026)

Update (27 Nov, 19:55): the `ttsky-analog-template` you sent (workflows `@ttsky26d`) says `tiles` may be 1x2 or 2x2 only, so **3x2 is not an option**, and the 3.3 V flag is now `uses_vapwr` (not `uses_3v3`). `info.yaml` and `.github/workflows` are updated to that template. The template zip has no DEF/LEF (the action fetches them), so the pin positions are still missing.

Source design: `smacd2027_entry_wip90` (Sky130, modulator 41,410 um2, decimator tile 17,955 um2, level shifters). This repository holds the pieces that are already checked and what is still missing.

## Done and checked here
* **No met5 in the modulator.** The only met5 (2 stripes, 1.6 x 31 um) and via4 (2) shapes of `dsm_top` were in the Cs/Ci capacitor array (`gen_mim.py`, nets cs_b and cs_t). Removing them (`layout/tools/strip_met5.py`) gives `layout/modulator/dsm_top_nomet5.gds`, which still passes: Magic DRC "No errors found", official KLayout deck 0 items, Netgen LVS "Circuits match uniquely", and the four negative LVS tests are still detected (`reports/`). The two stripes were electrically redundant for LVS.
  Not redone: parasitic extraction and the post-layout simulations. The stripes carried a little wiring capacitance, so the extracted numbers of the SMACD entry (1599 fF, 60.2 dB) are for the layout *with* them; re-extract before quoting numbers for this version.
* **The decimator macro is met4-only** (`PDN_MULTILAYER False`, `RT_MAX_LAYER met4`; no met5 or via4 in its GDS).
* **Level shifter** (`layout/levelshift/levelshift.gds`): no met5, no via4.

## Not done: the tile top level
The old `adc_top` (chip-level wiring) uses met5 for 39 shapes: three supply/clock verticals above the modulator, via4 stacks onto the decimator's met4 stripes and the tie bus. It cannot simply be reused: a Tiny Tapeout top level needs a different frame anyway. Needed, in this order:
1. **The official template for the tile size.** I could not download it. Needed: the DEF/LEF of the analog template (`tt_analog_<size>_3v3`) from `TinyTapeout/tt-support-tools` (`def/analog/`), for the size you really want. The analog specs page (tinytapeout.com/specs/analog/, read 27 Nov 2026) lists only **1x2 (about 160x225 um) and 2x2 (about 334x225 um)**; 3x2 is not listed, so confirm that 3x2 exists for your shuttle. `info.yaml` currently says 3x2 as an assumption.
2. Floorplan in the tile: modulator 320.4 x 129.2 um and decimator 161 x 111.5 um fit side by side only if the tile is at least about 500 um wide (3x2); they do not fit 2x2 as is (see the area argument in the chat: 92,083 um2 chip vs about 75,000 um2).
3. Power: three **met4 vertical stripes** (VGND, VDPWR 1.8 V, VAPWR 3.3 V), at least 1.2 um wide, starting in the bottom 10 um and reaching the top 10 um of the tile, connected to the modulator (vdda, gnd), the shifters and the decimator by met3/met4 only.
4. Pins: the ui/uo/uio/clk/ena/rst_n pins on met4 at the template positions; analog pins ua[0..5] on met4 (path < 500 ohm, < 5 pF, < 4 mA). Planned map in `info.yaml`.
5. Chip-level wiring rebuilt without met5 (met3 verticals and met4 lanes or met4 verticals with met3 jumpers, whichever the free space allows), tie-offs of the unused decimator inputs and of `uo_out`/`uio_*` pins that are unused, and the TT rule "connect unused uo_out, uio_out and uio_oe pins to GND".
6. Run the TT flow (`gds.yaml`): the workflow in `.github/workflows` is copied from your `ttsky-analog-template` (`tt-gds-action@ttsky26d`, `pdk: sky130A`).

## Design risks to settle before tape-out
* **External bias resistor.** The SMACD README says `Vin`, `+/-Vref` and "the 10 Gohm bias resistor" are ideal/external. A 10 Gohm resistor cannot go on a Tiny Tapeout analog pin reliably (leakage, 500 ohm / 5 pF path limits); it needs an on-chip implementation (for example a MOS pseudo-resistor), which is a new design and new simulations.
* **3.3 V clock.** The modulator runs from a 3.3 V clock; the Tiny Tapeout `clk` pin is 1.8 V. The plan above takes the modulator clock on `ua[4]` (a 3.3 V source on the bench) and keeps the existing 3.3 V to 1.8 V shifter for the decimator clock.
* **ua pin budget.** Only ua[0..5] exist: vin, vrp, vrn, vcm, clk3v3 and one probe use all six.
* The SMACD numbers (60.2 dB, 56.7 dB without junction areas) are simulations of the earlier layout; nothing here is silicon-proven.

## 2x2 decision (27 Nov 2026, 19:58): go for the 2x2 tile
`docs/floorplan_study.py` / `floorplan_study.png`: all blocks at their real GDS sizes fit a 322 x 222 um tile with the decimator top right (blocks 41,059 um2 of 71,484 um2, 57 %); the clock generator (226 x 46 um) sits in the bottom band, the rest in the top-left region, and the middle band is left free for channels. **This is a block-level study only: no routing, no DRC, no stripes crossing checked, the tile size is assumed, the pin positions are unknown.**
Next stages: (1) new `topdef` floorplan with the tile frame and keep-outs for the three met4 stripes, one router run for the whole tile (blocks, shifters, decimator as an obstruction block); (2) DRC/LVS/no-met5 check; (3) extraction and the post-layout sims again; (4) the TT action. Stage 1 needs the template DEF for the pins.
