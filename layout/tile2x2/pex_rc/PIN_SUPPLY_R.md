# Pin-to-terminal and supply resistance on the tile (3 Dec 2026)
Flow (same netlist as `rc.tcl`): `mkmod.py` -> `tile_mod.gds`; `magic -dnull -noconsole -rcfile sky130A.magicrc rc.tcl` (flat `extresist`, tolerance 10 ohm; tolerance 0 gives the same 34 of 80 nets) -> `tile_flat.res.ext`; then `python3 pin_res.py` and `python3 supply_ir.py` in that directory. Both read the extracted resistor network, which has a node for each pin label (`rnode "ua[3]"`, `VAPWR`, `VGND`).

**Pin to device terminals** (`pin_res.py`; includes metal inside the blocks, unlike `pex/PIN_LIMITS.md`, which bounds only the met3/met4 routing):
| pin | terminals | pin -> terminal |
|---|---|---|
| ua[2] vrn | 4 | 118 - 219 ohm |
| ua[3] vcm | 12 | 18 - 1062 ohm |
| ua[4] clk | 4 | 335 - 825 ohm |
| ua[5] out | 45 | 67 - 687 ohm |
ua[0], ua[1] (one transmission-gate terminal each) and ua[6], ua[7] are not output by `extresist`. So the routing is under 75 ohm for ua[0..4] (PIN_LIMITS) while the farthest terminal of ua[3], ua[4], ua[5] is above the template's 500 ohm; with 30 - 130 fF behind a pin the RC is about 0.1 ns.

**Supply stripe to block** (`supply_ir.py`): each block's supply terminals are shorted and the effective resistance from the stripe node is solved on the network; the drop uses the schematic block current (an estimate, equal current per terminal).
| block | VAPWR | VGND | current | drop (VAPWR + VGND) |
|---|---|---|---|---|
| ota_core | 133 ohm | 54 ohm | 487 uA | 65 + 26 mV |
| vcm_replica | 114 | 127 | 61 uA | 7 + 8 mV |
| clkgen | 81 | 78 | 51 uA (average; its supply current is pulsed) | 4 + 4 mV |
| comp_compact | 85 | 86 | 6 uA | 0.5 + 0.5 mV |
**No SNDR run includes this**: `make_tile_rc.py` lumps the supplies. It also means the 2.5 mV input offset of the 200-clock paired run (README of this directory) cannot come from supply drop in that netlist; it is a signal-path effect. DC only; the clock generator's pulsed currents are not covered.
