#!/bin/bash
export HOME=/home/claude PATH=/home/claude/openeda/magicinst/bin:$PATH PDK_ROOT=/home/claude/openeda/pdk/share/pdk
cd "$(dirname "$0")"
klayout -b -r top_route.py > route.log 2>&1; klayout -b -r fix_slits.py > fix.log 2>&1; python3 gen_top_sch.py >/dev/null 2>&1; python3 make_neg.py >/dev/null 2>&1
./drc.sh > drc.out 2>&1; ./lvs.sh > lvs.sh.out 2>&1; klayout -b -r render.py >/dev/null 2>&1; echo done > go.done
