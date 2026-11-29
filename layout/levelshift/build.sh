#!/usr/bin/env bash
# Clock generator layout from scratch: PDK multifinger pcells (Magic) -> placement and routing (gen_ls.py + autolay3.py) -> DRC -> GDS -> extraction.
set -e; cd "$(dirname "$0")"
export PDK=sky130A; : ${PDK_ROOT:=$HOME/openeda/pdk/share/pdk}; export PDK_ROOT
MAGIC="magic -dnull -noconsole -rcfile $PDK_ROOT/sky130A/libs.tech/magic/sky130A.magicrc"
rm -rf build; mkdir build
python3 gen_ls.py > gen_ls.log; tail -4 gen_ls.log
for s in drc_ls ext_ls gds_ls; do cp $s.tcl build/; (cd build && timeout 900 $MAGIC $s.tcl < /dev/null > $s.log 2>&1); done
cp build/levelshift.mag build/levelshift.gds ./; cp build/levelshift_layout.spice levelshift_ext.spice
grep -h "DRC_COUNT\|RULE" build/drc_ls.log
