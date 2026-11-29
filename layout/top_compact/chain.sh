#!/bin/bash
# waits for run_all.sh, then the remaining post-layout runs, strictly sequential
cd "$(dirname "$0")"; export HOME=/home/claude SKY130PR=/home/claude/entry/pdk/skywater-pdk-libs-sky130_fd_pr
bash run_quality.sh
python3 tb_top_inl.py tt 27 3.3 >> inl.log 2>&1
echo done > chain.done
