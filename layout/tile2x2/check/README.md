# Re-check of the submitted tile (29 Nov 2026)
Input: `gds/tt_um_alexandercoabad_dsm_adc.gds` (byte-identical to `layout/tile2x2/tile.gds`). Script: `layout/tile2x2/check_tile.sh` (Magic 8.3.704, KLayout 0.29 deck `sky130A_mr.drc`, Netgen 1.5).
| check | result |
|---|---|
| met5 (72/20, 72/16, 72/5) and via4 (71/44) shapes | 0 |
| KLayout official `sky130A_mr.drc` (feol, beol, offgrid) | 0 items |
| Magic `drc(full)`, whole tile | 0 errors ("No errors found") |
| Flat LVS (Magic `extract unique`, Netgen) vs `lvs/tile_sch.spice` | match uniquely: 5577 devices, 2802 nets |
| Six fault-injected references (`lvs/ref/neg_*.spice`) | all six fail LVS, as they must |
Note: Magic extracts the latch nfets of the 360 `dfxtp_2` flip-flops as `special_nfet_01v8`; the script renames them to `nfet_01v8` before LVS (same normalisation as `layout/adc_top/lvs.sh`). Without it Netgen reports 360 devices unmatched, and the fault tests then pass for the wrong reason, so the baseline must be checked first.
Limits: this re-runs checks that were already in the repo; it is not new function. Passing DRC/LVS/precheck says nothing about SNDR or silicon behaviour.
