"""dsm_top_pex_sim.spice -> dsm_top_pex_pruned.spice: every coupling capacitor between two non-ground nodes that is below 1 fF is removed and its value added to the
ground capacitance of both nodes (charge stays on the node, the small coupling partner is lumped to ground).  Capacitors to gnd are summed per node."""
import re, os, collections
H = os.path.dirname(os.path.abspath(__file__)); SC = {'f': 1e-15, 'p': 1e-12, 'a': 1e-18, 'n': 1e-9, '': 1}
def val(s): m = re.match(r'([\d.eE+-]+)([a-z]?)$', s); return float(m.group(1)) * SC[m.group(2)]
out = []; coup = []; gnd = collections.defaultdict(float); n_small = 0; v_small = 0.0
for ln in open(os.path.join(H, 'dsm_top_pex_sim.spice')):
    t = ln.split()
    if t and t[0][0] == 'C':
        a, b, v = t[1], t[2], val(t[3])
        if 'gnd' in (a, b): gnd[a if b == 'gnd' else b] += v
        elif v < 1e-15: n_small += 1; v_small += v; gnd[a] += v; gnd[b] += v
        else: coup.append((a, b, v))
    else: out.append(ln.rstrip('\n'))
end = out.index('.ends'); body = out[:end]
body += [f'Cc{i} {a} {b} {v*1e15:.5g}f' for i, (a, b, v) in enumerate(coup)] + [f'Cg{i} {n} gnd {v*1e15:.5g}f' for i, (n, v) in enumerate(sorted(gnd.items()))]
open(os.path.join(H, 'dsm_top_pex_pruned.spice'), 'w').write('\n'.join(body).replace('see make_pex_netlist.py', 'couplings < 1 fF lumped to ground by prune_pex.py') + '\n.ends\n')
print(f'{n_small} couplings < 1 fF ({v_small*1e15:.0f} fF) lumped to ground; {len(coup)} couplings + {len(gnd)} ground lumps')
