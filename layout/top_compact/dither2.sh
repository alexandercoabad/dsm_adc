#!/bin/bash
cd "$(dirname "$0")"; export HOME=/home/claude SKY130PR=/home/claude/entry/pdk/skywater-pdk-libs-sky130_fd_pr NB=2048
for c in idle_dc6_d12 idle_dc6_d20; do [ -f results/quality_$c.json ] || python3 tb_top_quality.py $c >> dither2.log 2>&1; done
echo done > dither2.done
