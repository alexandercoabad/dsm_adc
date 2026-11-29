#!/bin/bash
# sequential, restartable: skips finished cases.  ~50 min per case, ~6 h in total
cd "$(dirname "$0")"; export HOME=/home/claude PATH=/home/claude/openeda/magicinst/bin:$PATH PDK_ROOT=/home/claude/openeda/pdk/share/pdk SKY130PR=/home/claude/openeda/skywater-pdk-libs-sky130_fd_pr
for c in psrr lvl_m60 idle_dc lvl_m40 lvl_m20 lvl_m3; do [ -f results/quality_$c.json ] || python3 tb_top_quality.py $c >> quality.log 2>&1; done
for k in "ss 125 3.0" "ff -40 3.6"; do set -- $k; [ -f results/top_sndr_pexp_$1.json ] || python3 tb_top_sndr.py pexp $1 $2 $3 4096 >> quality.log 2>&1; done
echo done > quality_done
