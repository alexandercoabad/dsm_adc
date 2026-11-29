#!/usr/bin/env bash
# LVS (Netgen, official sky130A setup) of the extracted clock generator against levelshift_sch.spice, plus six negative tests that must FAIL
# (see make_neg.py).  Verdict looks for property errors and pin mismatches explicitly, as layout/tg_mf/lvs_mf.sh does.  usage: lvs.sh   (run build.sh first)
cd "$(dirname "$0")"; : ${PDK_ROOT:=$HOME/openeda/pdk/share/pdk}
S=$PDK_ROOT/sky130A/libs.tech/netgen/sky130A_setup.tcl
run() { netgen-lvs -batch lvs "levelshift_ext.spice levelshift" "$1 lvl_dn" $S $2 > /dev/null 2>&1
        if [ ! -s $2 ]; then echo "NETGEN DID NOT RUN ($2 missing)"; exit 2; fi   # no output file = netgen did not run: never count that as a detection
        if grep -qiE "mismatch|property error|do not match|Netlists do not|no matching" $2 || ! grep -q "Circuits match uniquely" $2; then return 1; else return 0; fi; }
python3 make_neg.py
rc=0
if run levelshift_sch.spice lvs.out; then echo "lvs.out: MATCH"; else echo "lvs.out: FAIL"; rc=1; fi
for n in stage1_swap p2_rail n1_width bulk_gnd out_short; do
  if run ref/neg_$n.spice lvs_neg_$n.out; then echo "negative test $n NOT detected"; rc=1; else echo "negative test $n detected"; fi
done
exit $rc
