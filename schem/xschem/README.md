# xschem schematics of tt_um_alexandercoabad_dsm_adc

Open with the sky130 xschem setup (so `sky130_fd_pr/*.sym` and `devices/*.sym` resolve):

    cd xschem
    xschem --rcfile $PDK_ROOT/sky130A/libs.tech/xschem/xschemrc tt_um_alexandercoabad_dsm_adc.sch

Descend into a block with `e` on the selected instance.

| File | Content |
|---|---|
| `tt_um_alexandercoabad_dsm_adc.sch/.sym` | top level, 14 instances, 23 ports (same netlist as `layout/tile2x2/lvs/tile_sch.spice`) |
| `cap_array`, `lvl_dn`, `ota_core`, `tg_x0p5_mf`, `vcm_replica`, `comp`, `clkgen` (`.sch/.sym`) | analog blocks at transistor level (119 devices, g5v0d10v5 FETs and cap_mim_m3_1) |
| `tt_um_cic2_decimator.sym` | CIC2 decimator as a symbol only; its gate-level netlist (50 subckts, sky130_fd_sc_hd cells) is `dec_stdcells.spice`, pulled in through `spice_sym_def` |

Notes
* The schematics are generated (`../gen_xschem.py`) from the verified block netlists: every device pin carries a net label, so connectivity is exact but the placement is a plain grid, not hand-arranged.
* `check_xschem.py` re-reads the generated `.sch` files and compares every device, size and net against the SPICE sources (119 devices and the 14 top-level instances all match). It does not run xschem itself.
* To netlist, set the netlist directory to this folder (or copy `dec_stdcells.spice` into it) so the `.include dec_stdcells.spice` is found. The sky130 device models are not included here; add them in a testbench, as in `layout/tile2x2/pex/tb_top_sndr.py`.
* The extra instance parameters (ad/as/pd/ps) come from the sky130 symbol templates, so a netlist from xschem is the "junction areas" variant, not the bare netlist in `tile_sch.spice`.
