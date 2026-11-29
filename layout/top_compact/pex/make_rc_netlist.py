"""Wire-resistance (RC) simulation netlist of the laid-out modulator.
Input : ../pex_rc/dsm_top_rc3.spice  (Magic 8.3.704, flat dsm_top, `extresist` + `ext2spice extresist on`, rthresh 0, cthresh 0; the 11 pads are made ports first,
        see ../pex_rc/rc3.tcl, so every pad is a node of the resistor network).
Output: dsm_top_rc_pruned.spice (all resistors) or, with --lump, dsm_top_rcs_pruned.spice (supply and device-bulk nets lumped to one node each, ~10x fewer resistors), .subckt dsm_top_pex (same ports as the C-only netlist, so the testbenches run unchanged with NETLIST=...).
Corrections, identical in intent to the C-only flow:
  1. cap_array plate overlap (the extractor reports it on top of the cap_mim_m3_1 device, which already contains it): the pair totals of ca/cap_array_pex.spice are
     removed from the capacitors between the two nets (spread proportionally over that pair's sub-node capacitors).
  2. couplings < 1 fF between two non-ground nodes are lumped to ground on both nodes; ground capacitors are summed per node.
Substrate: the extractor's substrate node is the bare node `gnd` (the gnd pad).  Substrate resistance is not modelled."""
import re, os, sys, collections
H = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, os.path.join(H, '..')); import topdef
SC = {'f': 1e-15, 'p': 1e-12, 'a': 1e-18, 'n': 1e-9, '': 1}
def val(s): m = re.match(r'([\d.eE+-]+)([a-z]?)$', s); return float(m.group(1)) * SC[m.group(2)]
sub = {}; amap = {'cs_t': 't', 'cs_b': 'b', 'g': 'g', 'ci_b': 'out'}
for ln in open(os.path.join(H, 'ca', 'cap_array_pex.spice')):
    t = ln.split()
    if t and t[0][0] == 'C' and 'VSUBS' not in t[1:3] and t[1] in amap and t[2] in amap: sub[frozenset((amap[t[1]], amap[t[2]]))] = val(t[3])
exec(open(os.path.join(H, 'net_caps.py')).read().split("res = {}")[0].replace("print(", "(lambda *a: None)("))
name2net = {n.replace('/', '.'): net for net, f in node_of.items() for n in set(f)}
def base(n): return re.sub(r'\.(t|n)\d+$', '', n)
def net(n): b = base(n); return name2net.get(b, b)
LUMP = {'gnd', 'vdda', 'ota_core_0.hp.D30', 'vcm_replica_0.hp.D0'} if '--lump' in sys.argv else set()   # supply nets and two wide-device diffusion nets: wire R shorted (6300 of 7170 resistors)
SUF = 'rcs' if LUMP else 'rc'
def lumpn(n): return base(n) if base(n) in LUMP else n
src = [l.split() for l in open(os.path.join(H, '..', 'pex_rc', 'dsm_top_rc3.spice')) if l.strip() and not l.startswith(('*', '.'))]
for t in src:
    if t[0][0] == 'X': ne = next(i for i, w in enumerate(t) if w.startswith('sky130_fd_pr__'))
    else: ne = 3
    for i in range(1, ne): t[i] = lumpn(t[i])
if LUMP: src = [t for t in src if not (t[0][0] in 'RC' and t[1] == t[2])]
dev = [t for t in src if t[0][0] in 'XRM']; caps = [t for t in src if t[0][0] == 'C']
tot = collections.defaultdict(float)
for t in caps:
    a, b = net(t[1]), net(t[2])
    if a != b and frozenset((a, b)) in sub: tot[frozenset((a, b))] += val(t[3])
fac = {k: max(0.0, (tot[k] - sub[k]) / tot[k]) for k in tot}
removed = sum(min(tot[k], sub[k]) for k in tot)
coup = []; gnd = collections.defaultdict(float); n_small = 0; v_small = 0.0; neg = 0
for t in caps:
    a, b, v = t[1], t[2], val(t[3]); na, nb = net(a), net(b)
    if na != nb and frozenset((na, nb)) in fac: v *= fac[frozenset((na, nb))]
    if v == 0: continue
    if v < 0: neg += 1
    if b == 'gnd': gnd[a] += v
    elif a == 'gnd': gnd[b] += v
    elif abs(v) < 1e-15: n_small += 1; v_small += v; gnd[a] += v; gnd[b] += v
    else: coup.append((a, b, v))
L = [' '.join(t) for t in dev]
L += [f'Cc{i} {a} {b} {v*1e15:.5g}f' for i, (a, b, v) in enumerate(coup)]
L += [f'Cg{i} {n} gnd {v*1e15:.5g}f' for i, (n, v) in enumerate(sorted(gnd.items())) if n != 'gnd' and v > 0]
ports = ' '.join(topdef.TOP_PORTS)
open(os.path.join(H, f'dsm_top_{SUF}_pruned.spice'), 'w').write(f"* dsm_top with wire resistance: Magic extresist RC netlist, cap_array plate overlap removed ({removed*1e15:.1f} fF), couplings < 1 fF lumped to ground; see make_rc_netlist.py\n.subckt dsm_top_pex {ports}\n" + '\n'.join(L) + "\n.ends\n")
print(f'R {sum(1 for t in dev if t[0][0]=="R")}, devices {sum(1 for t in dev if t[0][0]!="R")}, plate overlap removed {removed*1e15:.1f} fF, small couplings {n_small} ({v_small*1e15:.0f} fF), couplings kept {len(coup)}, ground lumps {len(gnd)}, negative caps {neg}, total C {(sum(v for _,_,v in coup)+sum(gnd.values()))*1e15:.0f} fF')
