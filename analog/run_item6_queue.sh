#!/usr/bin/env bash
# Item 6 runs, strictly one after another (single/2-core machine: parallel ngspice jobs are about 10x slower each).  Logs in results/mismatch_noise/.
cd "$(dirname "$0")/.."; R=$PWD; L=$R/results/mismatch_noise
export MM_PR=${MM_PR:-/home/claude/pr_mm}; PR0=${PR0:-/home/claude/openeda/skywater-pdk-libs-sky130_fd_pr}
export PATH=$PATH
echo "start $(date)" > $L/queue.log
( cd $R/analog && python3 mc_comp_offset.py 80 tt 27 3.3 1000 > $L/comp_tt27.log 2>&1 ); echo "comp tt done $(date)" >> $L/queue.log
export SKY130PR=$PR0
cd $R/dsm1/sim
for c in "sf 27 3.3" "fs 27 3.3" "tt 110 3.3" "ss 110 3.0"; do set -- $c
  python3 run_sndr.py $1 $2 $3 4096 $L/sndr_${1}_${2}C_${3}V_tg0p5.json M=5 tg_scale=0.5 > $L/sndr_$1_$2.log 2>&1; echo "sndr $c done $(date)" >> $L/queue.log
done
export SKY130PR=$MM_PR; cd $R/analog
python3 mc_comp_offset.py 30 ss 110 3.0 2000 > $L/comp_ss110.log 2>&1; echo "comp ss110 done $(date)" >> $L/queue.log
python3 mc_comp_offset.py 30 ff -40 3.6 3000 > $L/comp_ff-40.log 2>&1; echo "comp ff-40 done $(date)" >> $L/queue.log
echo "ALL DONE $(date)" >> $L/queue.log
