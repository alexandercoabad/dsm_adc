#!/usr/bin/env bash
# Magic drc(full) (standard cells flattened at read, see drc_adc.tcl), the official sky130A KLayout deck, the explanation run (standard cells hierarchical)
# and a sanity run on a copy with an injected violation.  usage: drc.sh   (run build_adc_top.py first)
cd "$(dirname "$0")"; : ${PDK_ROOT:=$HOME/openeda/pdk/share/pdk}; export PDK_ROOT PDK=sky130A
export PATH=${MAGICBIN:-$HOME/openeda/magicinst/bin}:$PATH
M="magic -dnull -noconsole -rcfile $PDK_ROOT/sky130A/libs.tech/magic/sky130A.magicrc"
$M drc_adc.tcl < /dev/null > drc_magic.log 2>&1;            grep -E "DRC_CELLS_WITH_ERRORS|DRC_TOTAL_TOP" drc_magic.log
klayout -b -r $PDK_ROOT/sky130A/libs.tech/klayout/drc/sky130A_mr.drc -rd input=adc_top.gds -rd topcell=adc_top -rd report=klayout_adc.lyrdb -rd feol=true -rd beol=true -rd offgrid=true -rd thr=2 > klayout.log 2>&1
echo "KLayout items: $(grep -c '<item>' klayout_adc.lyrdb)"
$M drc_std_explain.tcl < /dev/null > drc_std_explain.log 2>&1
echo "stand-alone standard cells (not flattened): $(grep -c '^PLAIN_RULE' drc_std_explain.log) rule hits in $(grep PLAIN_CELLS drc_std_explain.log | cut -d' ' -f2) cell types; rules:"
grep '^PLAIN_RULE' drc_std_explain.log | sed 's/.*| //' | sort | uniq -c
klayout -b -r drc_sanity.py > /dev/null 2>&1 && sed 's/adc_top.gds/adc_top_bad.gds/' drc_adc.tcl > drc_bad.tcl && $M drc_bad.tcl < /dev/null > drc_bad.log 2>&1
echo "sanity (injected met1 slivers) -> $(grep DRC_TOTAL_TOP drc_bad.log), cells with errors: $(grep DRC_CELLS_WITH_ERRORS drc_bad.log | cut -d' ' -f2)  (must be > 0)"
rm -f adc_top_bad.gds drc_bad.tcl
