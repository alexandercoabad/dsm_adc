#!/usr/bin/env bash
# Comparator layout from scratch: PDK pcells (Magic) -> placement and routing (gen_comp.py + autolay.py) -> DRC -> GDS -> extraction.
set -e; cd "$(dirname "$0")"
export PDK=sky130A; : ${PDK_ROOT:=$HOME/openeda/pdk/share/pdk}; export PDK_ROOT
MAGIC="magic -dnull -noconsole -rcfile $PDK_ROOT/sky130A/libs.tech/magic/sky130A.magicrc"
rm -rf build; mkdir build
python3 -I gen_comp.py > gen_comp.log
for s in drc_comp ext_comp gds_comp; do cp $s.tcl build/; (cd build && timeout 600 $MAGIC $s.tcl < /dev/null > $s.log 2>&1); done
cp build/comp.mag build/comp.gds ./; cp build/comp_layout.spice comp_ext.spice
grep -h "DRC_COUNT\|RULE" build/drc_comp.log
