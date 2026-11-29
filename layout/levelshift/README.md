# levelshift/ : 3.3 V to 1.8 V level shifter (Magic), 19 Nov 2026

One cell, `levelshift` (schematic subckt `lvl_dn in out vddl gnd`), 12.29 x 16.93 um. It takes a 0..3.3 V signal from the modulator and gives a 0..1.8 V signal for the 1.8 V
`sky130_fd_sc_hd` decimator. Non-inverting, no 3.3 V supply connection: two inverters of 5 V thick-oxide `g5v0d10v5` devices powered from the **1.8 V rail** (`vddl`).
A 3.3 V input puts the pfet at Vgs = +1.5 V (off) and the nfet gate at 3.3 V, both far inside the thick-oxide limit; the 1.8 V domain never sees more than 1.8 V (+0.05 V coupling overshoot).
Sizes (um, L = 0.5): stage 1 nfet 1.0 / pfet 2.0, stage 2 nfet 2.0 / pfet 4.0. Why not the hvl library or a cross-coupled shifter: this direction only needs a thick-oxide gate on the 1.8 V rail.

**Signals that need it** (decimator `tt_um_cic2_decimator`, 1.8 V): `din` = `ui_in[0]` (comparator `q`, 3.3 V) and `clk` (the modulator clock, 3.3 V). Two instances. `rst_n`, `ena` and the
outputs (`uo_out`, `uio_*`) are in the 1.8 V domain already (Tiny Tapeout pins), so no shifter is needed, and nothing goes from the decimator back to the 3.3 V modulator.

| Check | Result |
|---|---|
| Magic DRC `drc(full)` | 0 errors (Magic prints an empty `DRC_COUNT:` plus "No errors found" when clean; a deliberately injected 0.05 um metal2 sliver is reported as met2.1, so the check does run) |
| KLayout `sky130A_mr.drc` (feol, beol, offgrid) | 0 items |
| Netgen LVS vs `levelshift_sch.spice` | match uniquely (4 devices) |
| Negative tests (`ref/`, `make_neg.py`), each must fail LVS | stage-1 gate swap, stage-2 pfet on gnd, stage-1 nfet width 1 -> 2, pfet bulk on gnd, stage 2 bypassed: all detected (net mismatch, or property error for the width) |
| Simulation (`tb_lvl.py`, PDK models, 1.024 MHz, 25 fF load) | schematic: `lvl_corners.jsonl`; extracted layout (capacitance only, no wire R): `pex_corners.txt` |

Simulated, 9 conditions (tt/ss/ff/sf/fs, -40..125 C, vddh 3.0..3.6 V, vddl 1.62..1.98 V): propagation delay 0.1 to 0.8 ns rising and 1.0 to 1.9 ns falling (extracted, 50 % points; against a 488 ns half period),
settled static current 3 pA to 1.7 nA (no shoot-through), output high 1.68 to 2.02 V and low -0.09 to -0.02 V. Worst high-side overshoot above vddl: +0.06 V (ff, vddl 1.98 V: 2.02 V peak).
Extracted layout adds about 0.1 to 0.2 ns.

Reproduce: `PATH=$HOME/openeda/magicinst/bin:$PATH PDK_ROOT=$HOME/openeda/pdk/share/pdk SKY130PR=<model clone> layout/levelshift/build.sh && drc.sh && lvs.sh && python3 tb_lvl.py`.

**What this does not show / open.**
- Placed and wired with the decimator and `dsm_top` in `layout/adc_top/` (20 Nov: KLayout DRC 0, interface connectivity checked); there is still no flat LVS of the combined chip.
- (20 Nov: now tested against a real `dfxtp_2` in `layout/adc_top/tb_interface.py`: sampling aperture -0.5 to +0.25 ns, margin at least about 11 ns.) Earlier note: the shifter's timing was not tied to the decimator's hold/setup: `q` changes up to ~2 ns after the comparator edge plus the shifter and wire delay, and `clk` passes through an identical shifter (same delay, to first order), but the SDC of the decimator run was 50 MHz and generic (see `reports/cic2_tiny_tapeout/README.md`).
- Input protection (ESD) and behaviour with vddl up and vdda down, or the reverse, are not simulated or laid out.
- The ff corner overshoot (2.02 V at vddl 1.98 V) is above the 1.95 V that the `sky130_fd_sc_hd` library is rated for. Re-run 20 Nov on the extracted layout: the spike is +0.03 to +0.04 V, peak 1.921 V at vddl 1.89 V, 1.989 V at 1.95 V; so the supply must be specified as 1.62 to 1.89 V (see `layout/adc_top/README.md`).
- Same generator caveat as `clkgen/`: DRC does not see same-layer shorts, so LVS is the sign-off here.
- Max slew of the output was not characterised against the hd input limits.
