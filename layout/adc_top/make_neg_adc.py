"""Fault-injected copies of adc_top_sch.spice (each must fail the flat LVS): clock shifter input on q, decimator din taken from the unshifted q (shifter bypassed),
level shifter on vdda instead of vddl, rst_n tied to gnd, and one decimator flip-flop D input swapped with another's."""
import re
s = open('adc_top_sch.spice').read()
def put(n, new): assert new != s, n; open(f'ref/neg_{n}.spice', 'w').write(new)
top = s.index('.subckt adc_top ')
head, chip = s[:top], s[top:]
put('clk_shifter_on_q', head + chip.replace('Xls_clk clk clk_l', 'Xls_clk q clk_l'))
put('din_unshifted', head + re.sub(r'(Xdec clk_l gnd rst_n gnd gnd gnd gnd gnd gnd gnd) q_l', r'\1 q', chip))
put('shifter_on_vdda', head + chip.replace('Xls_q q q_l vddl gnd', 'Xls_q q q_l vdda gnd'))
put('rst_n_gnd', head + chip.replace('Xdec clk_l gnd rst_n', 'Xdec clk_l gnd gnd'))
ff = [m for m in re.finditer(r'^(Xi?\S* )(\S+) (\S+)( \S+)* sky130_fd_sc_hd__dfxtp_2$', s, re.M)]
lines = s.split('\n'); idx = [i for i, l in enumerate(lines) if l.endswith('sky130_fd_sc_hd__dfxtp_2') and l.startswith('X')]
a, b = idx[3], idx[11]; la, lb = lines[a].split(), lines[b].split()
hdr = re.search(r'^\.subckt sky130_fd_sc_hd__dfxtp_2 (.*)$', s, re.M).group(1).split(); k = hdr.index('D') + 1     # +1: the instance name comes first
la[k], lb[k] = lb[k], la[k]; lines[a], lines[b] = ' '.join(la), ' '.join(lb)
put('ff_d_swapped', '\n'.join(lines))
