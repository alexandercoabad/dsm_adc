# SD ADC for Tiny Tapeout: 1-bit delta-sigma modulator (Sky130, 3.3 V) + CIC2 decimator (1.8 V)

Work in progress. This repository is the Tiny Tapeout packaging of the SMACD 2027 open-source design-contest entry. `gds/` and `lef/` now hold the **routed 2x2 tile** (modulator, level shifters and the decimator macro, met3/met4 routing only, no met5, the 12 unused digital outputs tied to VGND), built by `layout/tile2x2/`. Checked locally (28 Nov 2026): KLayout `sky130A_mr` deck 0 items, Magic `drc(full)` no error in the top cell, flat Netgen LVS against the schematic composed from the block netlists "Circuits match uniquely" (5577 devices, 2802 nets, six fault-injected references all detected), pin positions against the template DEF. **Not yet run:** the Tiny Tapeout GDS action and its precheck on this tile, extraction of the tile's parasitics and any post-layout simulation (the 60.2 dB and 56.7 dB figures of the SMACD entry are for the earlier layout). Open items and design risks: `docs/TT_PORT_NOTES.md`.

| Folder | Content |
|---|---|
| `layout/modulator/` | met5-free modulator GDS (DRC/LVS re-checked) and its schematic netlist |
| `layout/levelshift/` | 3.3 V to 1.8 V level shifter |
| `layout/decimator/` | hardened CIC2 decimator macro (GDS, LEF, gate netlist) from the Tiny Tapeout flow |
| `layout/tools/strip_met5.py` | removes met5 and via4 shapes |
| `layout/tile2x2/` | the tile: `topdef.py` (floorplan and nets), `top_route.py` (router), `fix_slits_tile.py` and `patch_tile.py` (post-route DRC repair), `gen_tile_sch.py` and `make_neg_tile.py` (LVS reference and fault injections), `ext_tile.tcl`, `lvs/` (netgen output), `reports/` |
| `reports/` | LVS and DRC logs of the met5-free modulator |
| `def/` | official `tt_analog_2x2_3v3.def` (319.24 x 225.76 um) and `magic_init_project.tcl` from tt-support-tools |
| `info.yaml`, `src/project.v` | Tiny Tapeout metadata and stub (2x2 with VAPWR) |

License: Apache-2.0 (code), see `LICENSE`.
