# Porting the SMACD ADC to Tiny Tapeout: status and open items (27 Nov 2026)

Update (27 Nov, 19:55): the `ttsky-analog-template` you sent (workflows `@ttsky26d`) says `tiles` may be 1x2 or 2x2 only, so **3x2 is not an option**, and the 3.3 V flag is now `uses_vapwr` (not `uses_3v3`). `info.yaml` and `.github/workflows` are updated to that template. The template zip has no DEF/LEF (the action fetches them); the DEF is now in `def/` (see the 27 Nov 2026 template section below).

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

## Template DEF obtained (27 Nov 2026, 20:10)
Cloned `TinyTapeout/tt-support-tools` (main, commit 21568ef, 16 Nov 2026). The analog templates are in `tech/sky130A/def/analog/` (not `def/analog/` as the notes above guessed). Copied here: `def/tt_analog_2x2_3v3.def` and `def/magic_init_project.tcl`. Pin table: `docs/TT_PINS_2x2_3v3.txt` (made by `docs/def_pins.py`).
* **Which file:** `uses_vapwr: true` corresponds to the `_3v3` DEF (the precheck pin rectangles for sky130A are `136.17 - 19.32*n` um with VAPWR, matching this DEF). Die is **319.24 x 225.76 um**, not 334.88 (that is the plain 2x2 without VAPWR) and not the 322 x 222 assumed in the first study.
* **Pins:** ua[0..7] on the bottom edge, met4, 0.9 x 1.0 um, centres x = 136.62, 117.30, 97.98, 78.66, 59.34, 40.02, 20.70, 1.38 (y = 0.5). Every digital pin (ui_in, uo_out, uio_in/out/oe, clk, ena, rst_n) is on the **top** edge, met4, 0.3 x 1.0 um at x = 15.18 .. 131.10 (pitch 2.76). Nothing right of x = 131. uo_out[7:0] at x = 59.34 .. 78.66; uio_out[0], [1] at x = 56.58, 53.82; rst_n 125.58; clk 128.34; ena 131.10.
* **Decimator macro:** it is a 161 x 111.52 um macro whose pins use the *plain* 2x2 pitch (clk local x 143.98 = plain template clk). The 3v3 template pins are 15.64 um further left, so no placement lines them up; a met4/met3 jog of about 15.6 um per signal is needed.
* **Floorplan study redone** on the real die (`docs/floorplan_study.py`): decimator top-right at x = 157.24, y = 114.24 (top edge 0.5 um below the die top), comparator, vcm replica, TGs and level shifters each moved 4 to 6 um left to keep a gap. 41,062 of 72,072 um2 (57 %). Still block level only: no routing, no DRC.
* **New constraint found:** the template stripes must run from the bottom 10 um to the top 10 um (y = 5 .. 220.76 in `magic_init_project.tcl`), and the decimator macro uses met4 for its internal signals, so **no full-height stripe can cross the decimator column (x > 157)**. All three stripes (VGND, VDPWR, VAPWR) must sit in x < 157, crossing the left blocks only where those blocks have no met4. The old study put one at x = 300, which was wrong. The decimator's own VPWR/VGND met4 stripes (local x 18-23, 57-62) must be tied to the tile VDPWR/VGND by met3/met4 outside it.
* **Not verified:** `tt-support-tools` has no `ttsky26d` branch (only main and ttsky25a), so I could not confirm this DEF is byte-identical to what `tt-gds-action@ttsky26d` uses. Re-run the action's precheck before trusting pin positions.
