"""Direct effect of wire resistance on the tile modulator: same stimulus (0.4 V, 1.75 kHz sine, 10 Gohm out-g), 200 clocks, netlist kinds rcs (wire R), rcs0 (R shorted), pexp (no R extraction). Compares v(out) sampled 0.9 T after each clock edge and the bits, before the bit streams diverge."""
import sys, os, json, numpy as np
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), 'common')); import simlib
HERE = os.path.dirname(os.path.abspath(__file__)); f = 1.024e6; T = 1/f; A = 0.4; vref = 0.8; N = 4096; fin = 7*f/N; ncyc = 200; vdd = 3.3
def run(kind):
    inc = os.path.join(HERE, 'rc', {'pexp': 'tile_pex_pruned.spice', 'rcs': 'tile_rcs_pruned.spice', 'rcs0': 'tile_rcs0_pruned.spice'}[kind])
    b = f".include {inc}\nVdda vdda 0 {vdd}\nVclk clk 0 PULSE(0 {vdd} 0 {T/400:.3g} {T/400:.3g} {T/2 - T/400:.6g} {T:.6g})\nBvin vin 0 V = v(vcm) + {A}*sin(2*3.14159265358979*{fin:.9g}*time)\nBvrp vrp 0 V = v(vcm) + {vref}\nBvrn vrn 0 V = v(vcm) - {vref}\nRleak out g 1e10\n"
    b += f"Xd vdda 0 clk vin vrp vrn vcm q qb g out dsm_top_pex\n.options reltol=1e-4 vntol=1e-7\n.control\nsave v(q) v(out) v(g)\ntran {T/50:.6g} {ncyc*T:.6g} 0 {T/50:.6g}\nwrdata OUT v(q) v(out) v(g)\n.endc\n"
    a, so = simlib.run(b, 'tt', 27, tag='wr', timeout=3000)
    assert a[-1, 0] > ncyc*T*0.999, so[-400:]
    t = a[:, 0]; I = lambda col, ph: np.array([np.interp((c + ph)*T, t, a[:, col]) for c in range(ncyc)])
    return dict(bits=(I(1, 0.4) > vdd/2).astype(int).tolist(), out=I(3, 0.9).tolist(), g=I(5, 0.9).tolist())
res = {k: run(k) for k in sys.argv[1:]}
json.dump(res, open(os.path.join(HERE, 'wr_delta.json'), 'w'))
