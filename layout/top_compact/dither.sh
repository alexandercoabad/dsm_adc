#!/bin/bash
cd "$(dirname "$0")"; export HOME=/home/claude SKY130PR=/home/claude/entry/pdk/skywater-pdk-libs-sky130_fd_pr
for c in idle_dith4 lvl_m40_dith4; do [ -f results/quality_$c.json ] || python3 tb_top_quality.py $c >> dither.log 2>&1; done
echo done > dither.done
