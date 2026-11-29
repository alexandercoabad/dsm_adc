#!/usr/bin/env bash
# Flat LVS of the combined chip: Magic extraction of adc_top.gds (extract unique, about 2 min) against adc_top_sch.spice (gen_adc_sch.py: dsm_top + 2 level shifters + the decimator's
# post-layout gate netlist), then five fault-injected references that must FAIL.  Verdicts look for mismatches explicitly and treat a missing output file as "netgen did not run".
# usage: lvs.sh [--no-extract]    needs SC_HD_SPICE / PDK_ROOT / SC_HD_CELLS for the standard-cell SPICE (see gen_adc_sch.py)
cd "$(dirname "$0")"; : ${PDK_ROOT:=$HOME/openeda/pdk/share/pdk}; export PDK_ROOT PDK=sky130A
export PATH=${MAGICBIN:-$HOME/openeda/magicinst/bin}:$PATH
mkdir -p build ref
if [ "$1" != "--no-extract" ]; then
  cp adc_top.gds ext_adc.tcl build/
  (cd build && magic -dnull -noconsole -rcfile $PDK_ROOT/sky130A/libs.tech/magic/sky130A.magicrc ext_adc.tcl < /dev/null > ext.log 2>&1)
fi
python3 gen_adc_sch.py && python3 make_neg_adc.py
# the extracted top has no ports (pads are labels): header in the order of the reference's adc_top.
# Normalisation: Magic extracts the 4 latch nfets of every dfxtp_2 (360 devices) as sky130_fd_pr__special_nfet_01v8, the PDK per-cell SPICE has plain nfet_01v8: renamed in the extracted netlist.
PORTS=$(grep '^\.subckt adc_top ' adc_top_sch.spice | cut -d' ' -f3-)
{ echo "* extracted adc_top, flat"; echo ".subckt adc_top $PORTS"; grep -v -E '^\*|^\.end|^\.subckt' build/adc_top_ext.spice | sed 's/sky130_fd_pr__special_nfet_01v8/sky130_fd_pr__nfet_01v8/'; echo ".ends"; } > build/adc_top_flat.spice
S=$PDK_ROOT/sky130A/libs.tech/netgen/sky130A_setup.tcl
run() { rm -f $2; netgen-lvs -batch lvs "build/adc_top_flat.spice adc_top" "$1 adc_top" $S $2 > /dev/null 2>&1
        if [ ! -s $2 ]; then echo "NETGEN DID NOT RUN ($2 missing)"; exit 2; fi
        if grep -qiE "mismatch|property error|do not match|Netlists do not|no matching" $2 || ! grep -q "Circuits match uniquely" $2; then return 1; else return 0; fi; }
rc=0
if run adc_top_sch.spice lvs.out; then echo "lvs.out: MATCH"; grep -E "Number of (devices|nets)" lvs.out | head -2; else echo "lvs.out: FAIL"; rc=1; fi
for n in clk_shifter_on_q din_unshifted shifter_on_vdda rst_n_gnd ff_d_swapped; do
  if run ref/neg_$n.spice lvs_neg_$n.out; then echo "negative test $n NOT detected"; rc=1; else echo "negative test $n detected"; fi
done
exit $rc
