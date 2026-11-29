import sys, re, os
sys.argv = ['x', sys.argv[1], sys.argv[2], sys.argv[3]]
BLK, TOPSP, OUT = sys.argv[1:4]
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import importlib.util
src = open(os.path.join(os.path.dirname(os.path.abspath(__file__)), 'gen_xschem.py')).read().split("blocks = {}")[0]
ns = {}; exec(compile(src.replace('os.makedirs(OUT, exist_ok=True)', ''), 'g', 'exec'), {'__name__': 'g', 'sys': sys, 'os': os, 're': re, 'math': __import__('math'), '__builtins__': __builtins__}, ns) if False else None
from math import ceil
def parse(path):
    d = {}; cur = None
    for ln in open(path):
        ln = ln.rstrip('\n')
        if ln.startswith('.subckt'): t = ln.split(); cur = (t[2:], []); d[t[1]] = cur
        elif ln.startswith('.ends'): cur = None
        elif cur is not None and ln.strip() and not ln.startswith('*'): cur[1].append(ln)
    return d
def read_sch(fn):
    wires = {}; comps = []; ports = []
    for ln in open(fn):
        m = re.match(r'N (\S+) (\S+) (\S+) (\S+) \{lab=(.*)\}', ln)
        if m: wires[(float(m[1]), float(m[2]))] = m[5]
        m = re.match(r'C \{(\S+)\} (\S+) (\S+) (\d) (\d) \{(.*)\}$', ln)
        if m:
            if 'pin.sym' in m[1] and 'lab_pin' not in m[1]: ports.append(re.search(r'lab=(\S+)', m[6])[1])
            elif 'lab_pin' not in m[1]: comps.append((m[1], float(m[2]), float(m[3]), m[6]))
    return wires, comps, ports
bad = 0
files = {}
for f in ['cap_array_sch', 'levelshift_sch', 'ota_core_sch', 'tg_x0p5_mf_sch', 'vcm_replica_sch', 'comp_sch', 'clkgen_sch']: files.update(parse(os.path.join(BLK, f + '.spice')))
tot = 0
for name, (ports, lines) in files.items():
    wires, comps, sp = read_sch(os.path.join(OUT, name + '.sch'))
    assert sp == ports, (name, sp, ports)
    got = []
    for sym, x, y, pr in comps:
        nm = re.search(r'name=(\S+)', pr)[1]; w = lambda dx, dy: wires[(x + dx, y + dy)]
        if 'cap_mim' in sym: nodes = [w(0, -30), w(0, 30)]
        elif 'nfet' in sym: nodes = [w(20, -30), w(-20, 0), w(20, 30), w(20, 0)]
        else: nodes = [w(20, 30), w(-20, 0), w(20, -30), w(20, 0)]
        got.append(('X' + nm, tuple(nodes), re.search(r'W=(\S+)', pr)[1], re.search(r'L=(\S+)', pr)[1]))
    exp = []
    for ln in lines:
        t = ln.split(); k = [j for j, v in enumerate(t) if v.startswith('sky130_fd_pr__')][0]; p = dict(v.split('=') for v in t[k+1:])
        exp.append((t[0], tuple(t[1:k]), p['w'], p['l']))
    if sorted(got) != sorted(exp): bad += 1; print('MISMATCH', name)
    tot += len(exp)
    print(name, len(exp), 'devices ok' if sorted(got) == sorted(exp) else 'BAD')
# top: positions of instance pins from the sym
top = parse(TOPSP)['tt_um_alexandercoabad_dsm_adc']
wires, comps, sp = read_sch(os.path.join(OUT, 'tt_um_alexandercoabad_dsm_adc.sch'))
assert sp == top[0]
dports = parse(os.path.join(BLK, 'dec_stdcells.spice'))['tt_um_cic2_decimator'][0]
allp = {n: v[0] for n, v in files.items()}; allp['tt_um_cic2_decimator'] = dports
def sympos(sub):
    ports = allp[sub]; L = ceil(len(ports) / 2); rows = max(L, 1); W = 160; topy = -(rows - 1) * 10; pos = {}
    for i, p in enumerate(ports): pos[p] = (-W - 20, topy + 20 * i) if i < L else (W + 20, topy + 20 * (i - L))
    return pos
exp = []
for ln in top[1]:
    t = ln.split(); exp.append((t[0][1:], t[-1], tuple(t[1:-1])))
got = []
for sym, x, y, pr in comps:
    sub = sym[:-4]; pos = sympos(sub)
    got.append((re.search(r'name=(\S+)', pr)[1], sub, tuple(wires[(x + pos[p][0], y + pos[p][1])] for p in allp[sub])))
print('top', len(exp), 'instances', 'ok' if sorted(got) == sorted(exp) else 'BAD'); bad += sorted(got) != sorted(exp)
print('TOTAL devices', tot, 'FAIL' if bad else 'ALL MATCH')
