#!/bin/bash
# Gate-level replay of a saved tile bitstream through the hardened decimator netlist.
# usage: SC_HD_CELLS=<.../skywater-pdk-libs-sky130_fd_sc_hd/cells> bash run_gl.sh [bits.txt]   (default: ../pex/results/top_bits_pexp_tt_noleak_gear.txt)
# needs iverilog; writes gl_code.txt and result.txt next to this script.
set -e; cd "$(dirname "$0")"; R=../../..; N=$R/reports/cic2_tiny_tapeout/openlane_final/tt_um_cic2_decimator.nl.v
B=${1:-../pex/results/top_bits_pexp_tt_noleak_gear.txt}; : "${SC_HD_CELLS:?set SC_HD_CELLS to the sky130_fd_sc_hd cells/ directory}"
python3 -c "import sys;print('\n'.join(open(sys.argv[1]).read().strip()))" $B > stim.txt
: > cells.f; : > stubs.v; INC=""
for c in $(grep -o "sky130_fd_sc_hd__[a-z0-9_]*" $N | sort -u); do b=${c#sky130_fd_sc_hd__}; b=${b%_[0-9]*}
  case $b in decap|fill|tapvpwrvgnd) echo "module $c(); endmodule" >> stubs.v;; *) echo $SC_HD_CELLS/$b/$c.v >> cells.f; INC="$INC -I $SC_HD_CELLS/$b";; esac; done
iverilog -g2012 -DFUNCTIONAL -DUNIT_DELAY= $INC -o gl.vvp tb_gl.v $N $R/rtl/cic2.v $R/rtl/cic_adc_out.v -f cells.f stubs.v
vvp gl.vvp | grep "cycles compared" | tee result.txt
python3 -I - $B <<'P' | tee -a result.txt
import sys; sys.path.insert(0,'../../../model'); sys.path.insert(0,'../../../tools')
from cic_model import cic2, code10
from decimated_sndr import dec_sndr
b=[int(c) for c in open(sys.argv[1]).read().strip()]; m=[code10(w) for w in cic2(b)]; g=[int(x) for x in open('gl_code.txt').read().split()]
print('Python CIC2 model: %d codes; gate-level: %d codes; identical: %s'%(len(m),len(g),m==g))
print('decimated SNDR of these codes: %.1f dB (%d codes after start-up, rough, see tools/decimated_sndr.py)'%dec_sndr(b)[:2])
P
rm -f gl.vvp cells.f stubs.v stim.txt
