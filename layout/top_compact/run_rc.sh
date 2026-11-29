#!/bin/sh
# Wire-resistance post-layout SNDR (netlist pex/dsm_top_rcs_pruned.spice, supply nets lumped). One ngspice job at a time (2-core machine).
cd "$(dirname "$0")"
python3 tb_top_sndr.py rcs tt 27 3.3 4096 > sndr_rcs_tt.log 2>&1
python3 tb_top_sndr.py rcs ss 125 3.0 4096 > sndr_rcs_ss.log 2>&1
python3 tb_top_sndr.py rcs ff -40 3.6 4096 > sndr_rcs_ff.log 2>&1
echo DONE > run_rc.done
