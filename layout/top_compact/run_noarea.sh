#!/bin/sh
# control: both netlists with the diffusion area/perimeter parameters (ad pd as ps) removed from every transistor
cd "$(dirname "$0")"
while pgrep -f "tb_top_sndr.py rcs" >/dev/null; do sleep 20; done
for k in pexn rcsn; do python3 tb_top_sndr.py $k tt 27 3.3 4096 > noarea_${k}.log 2>&1; done
echo DONE > run_noarea.done
