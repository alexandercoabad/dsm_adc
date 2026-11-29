"""Level shifter layout (same circuit and sizes as levelshift_sch.spice) from multifinger PDK cells, with the row/channel engine of ../clkgen/autolay3.py.
Two inverters: nfets in the bottom row, pfets (n-well at vddl = 1.8 V) in the top row.  Writes build/levelshift.mag."""
import os, sys, re
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
import autolay3 as A
B = os.path.join(HERE, 'build')
dev = {}
for ln in open(os.path.join(HERE, 'levelshift_sch.spice')):
    t = ln.split()
    if not t or t[0].startswith(('*', '.')): continue
    dev[t[0][1:]] = dict(d=t[1], g=t[2], s=t[3], b=t[4], k='n' if 'nfet' in t[5] else 'p', w=float(re.search(r' w=(\S+)', ln).group(1)), l=float(re.search(r' l=(\S+)', ln).group(1)))
specs = []
for nm, d in dev.items():
    # one finger per device; strips = [drain, source] (source on the supply or ground rail), gate = input of the stage
    specs.append(dict(name=f'{d["k"]}_{nm}', kind=d['k'], w=d['w'], l=d['l'], nf=1, strips=[d['d'], d['s']], gates=[d['g']], bulk=d['b']))
PORTS = ('in', 'out', 'vddl', 'gnd')
env = dict(os.environ); env['PDK'] = 'sky130A'
magic = f"magic -dnull -noconsole -rcfile {env['PDK_ROOT']}/sky130A/libs.tech/magic/sky130A.magicrc"
plan = A.Plan(specs, B, magic, env)
on = [s['name'] for s in specs if s['kind'] == 'n']; op = [s['name'] for s in specs if s['kind'] == 'p']
c, on, op = A.anneal(plan, on, op, 300, 760, iters=4000, power=('vddl', 'gnd'))
print('order N', on, 'order P', op, 'cost', c)
SEED = int(os.environ.get('SEED', 1)); ITERS = int(os.environ.get('ITERS', 4000))
res, nb = A.optimise(plan, on, op, 300, 760, PORTS, seed=SEED, iters=ITERS)
print('seed', SEED, 'conflicts', nb, 'tracks', len(res['ytr']), 'width um', res['width'] * 0.005)
for bad in A.check(res): print('CONFLICT', bad)
A.write_mag(res, os.path.join(B, 'levelshift.mag'))
