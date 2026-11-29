#!/usr/bin/env bash
# comparator offset Monte Carlo at the two supply/temperature extremes, strictly sequential
cd "$(dirname "$0")"; export MM_PR=${MM_PR:-/home/claude/pr_mm}; L=../results/mismatch_noise
echo "start $(date)" > $L/extremes.log
python3 mc_comp_offset.py 30 ss 110 3.0 2000 > $L/comp_ss110.log 2>&1; echo "ss110 done $(date)" >> $L/extremes.log
python3 mc_comp_offset.py 30 ff -40 3.6 3000 > $L/comp_ff-40.log 2>&1; echo "ff-40 done $(date)" >> $L/extremes.log
echo "ALL DONE $(date)" >> $L/extremes.log
