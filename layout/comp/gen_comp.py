"""Comparator (StrongARM + isolating inverters + NOR SR latch + output buffers) layout from analog/cells.py, via autolay.py.
Writes build/comp.mag and the reference netlist comp_sch.spice (same devices and sizes as the simulated schematic, the 50 fF placeholder loads removed)."""
import os, sys
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE); sys.path.insert(0, os.path.join(HERE, '..', '..', 'analog'))
import cells, autolay
B = os.path.join(HERE, 'build')
net = cells.strongarm('c', 'inp', 'inn', 'clk', 'q', 'qb', c_out=0)
devs = autolay.parse_netlist(net)
PORTS = ('inp', 'inn', 'clk', 'q', 'qb', 'vdda', 'gnd')
sch = ['* Comparator reference: analog/cells.py strongarm() as simulated (isolated NOR latch variant), 50 fF placeholder loads removed', f'.subckt comp {" ".join(PORTS)}']
for ln in net.splitlines():
    if ln.startswith('X'):
        p = ln.split(); p[1:5] = [{'0': 'gnd'}.get(t, t) for t in p[1:5]]; sch.append(' '.join(p))
sch.append('.ends'); open(os.path.join(HERE, 'comp_sch.spice'), 'w').write('\n'.join(sch) + '\n')
env = dict(os.environ); magic = f"magic -dnull -noconsole -rcfile {env['PDK_ROOT']}/sky130A/libs.tech/magic/sky130A.magicrc"
env['PDK'] = 'sky130A'
order_n = [d['name'] for d in devs if d['kind'] == 'n']; order_p = [d['name'] for d in devs if d['kind'] == 'p']
res = autolay.build(devs, order_n, order_p, B, magic, env, 'comp', ports=PORTS)
bad = autolay.check(res)
print('devices', len(devs), 'nets', len(res['ytr']), 'generation-time overlaps', len(bad))
for b in bad[:10]: print(b)
autolay.write_mag(res, os.path.join(B, 'comp.mag'))
