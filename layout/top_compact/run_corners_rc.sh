#!/bin/sh
# wire-R control at ss and ff: pexn (C only, no junction areas) vs rcsn (RC, supply lumped, no junction areas), N = 4096, one job at a time
cd "$(dirname "$0")"; . ~/openeda/env.sh; export SKY130PR=$HOME/openeda/skywater-pdk-libs-sky130_fd_pr
for k in pexn rcsn; do python3 tb_top_sndr.py $k ss 125 3.0 4096 > corner_${k}_ss.log 2>&1; done
for k in pexn rcsn; do TSTEP_DIV=100 python3 tb_top_sndr.py $k ff -40 3.6 4096 > corner_${k}_ff.log 2>&1; done
echo DONE > run_corners_rc.done
