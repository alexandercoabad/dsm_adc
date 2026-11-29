"""Post-layout INL sweep: 17 DC levels (the even levels of the pre-layout 33-point sweep, -0.78..+0.78 V around vcm) through the extracted, pruned laid-out modulator.  One simulation per level (SETTLE + MEAS clocks, ones density of the last MEAS); skips finished levels.
Measurement resolution with MEAS = 512 clocks is 2 LSB10 (the pre-layout sweep used 1024 clocks = 1 LSB10).  usage: tb_top_inl.py [corner temp vdd]"""
import sys, os, json, numpy as np
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, os.path.join(HERE, '..', '..', 'common')); import simlib
def check_complete(a, so, ncyc, T):
    if a[-1, 0] < ncyc*T*0.999: raise RuntimeError('ngspice stopped early at %.4g of %.4g s:\n%s' % (a[-1, 0], ncyc*T, so[-600:]))
corner = sys.argv[1] if len(sys.argv) > 1 else 'tt'; temp = float(sys.argv[2]) if len(sys.argv) > 2 else 27; vdd = float(sys.argv[3]) if len(sys.argv) > 3 else 3.3
f = 1.024e6; T = 1/f; SETTLE, MEAS = 64, 512; n = SETTLE + MEAS; vref = 0.8; levels = np.linspace(-0.78, 0.78, 33)
for k in range(0, 33, 2):
    fn = os.path.join(HERE, 'results', f'inl_top_pexp_{corner}_level_{k:02d}.json')
    if os.path.exists(fn): continue
    v = float(levels[k])
    b = f".include {os.path.join(HERE, 'pex', 'dsm_top_pex_pruned.spice')}\nVdda vdda 0 {vdd}\nVclk clk 0 PULSE(0 {vdd} 0 {T/400:.3g} {T/400:.3g} {T/2 - T/400:.6g} {T:.6g})\n"
    b += f"Bvin vin 0 V = v(vcm) + ({v})\nBvrp vrp 0 V = v(vcm) + {vref}\nBvrn vrn 0 V = v(vcm) - {vref}\nRleak out g 1e10\nXd vdda 0 clk vin vrp vrn vcm q qb g out dsm_top_pex\n"
    b += f".options reltol=1e-4 vntol=1e-7\n.control\nsave v(q) v(out)\ntran {T/50:.6g} {n*T:.6g} 0 {T/50:.6g}\nwrdata OUT v(q) v(out)\n.endc\n"
    a, so = simlib.run(b, corner, temp, tag='inl', timeout=20000); check_complete(a, so, n, T); t = a[:, 0]
    bits = np.array([float(np.interp((c + 0.4)*T, t, a[:, 1])) > vdd/2 for c in range(SETTLE, n)]); o = np.array([float(np.interp((c + 0.3)*T, t, a[:, 3])) for c in range(SETTLE, n)])
    json.dump({'k': k, 'vin': v, 'ones_density': float(bits.mean()), 'meas_cycles': MEAS, 'out_min': float(o.min()), 'out_max': float(o.max())}, open(fn, 'w')); print('level', k, round(v, 4), round(float(bits.mean()), 4), flush=True)
