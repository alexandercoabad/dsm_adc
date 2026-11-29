#!/bin/sh
# SNDR spread study at tt: same netlists, different ngspice time step (T/40, T/60); one job at a time.
cd "$(dirname "$0")"
for d in 40 60; do for k in pexp rcs; do
  TSTEP_DIV=$d python3 tb_top_sndr.py $k tt 27 3.3 4096 > spread_${k}_d$d.log 2>&1
done; done
echo DONE > run_spread.done
