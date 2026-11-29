"""Post-layout waveforms: laid-out modulator (extracted, pruned wiring C, no wire R; real clock generator and comparator inside dsm_top), 2 kHz / 0.4 V sine, 1800 clocks; bits go through the bit-exact CIC2 model (model/cic_model.py, verified against the gate-level decimator).
usage: tb_top_wave.py [corner temp vdd] -> results/wave_top_pexp_<corner>.npz"""
import sys, os, numpy as np
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, os.path.join(HERE, '..', '..', 'common')); import simlib
corner = sys.argv[1] if len(sys.argv) > 1 else 'tt'; temp = float(sys.argv[2]) if len(sys.argv) > 2 else 27; vdd = float(sys.argv[3]) if len(sys.argv) > 3 else 3.3
f = 1.024e6; T = 1/f; ncyc = int(os.environ.get('NCYC', '1800')); fin = float(os.environ.get('FIN', '2000')); A = 0.4; vref = 0.8
b = f".include {os.path.join(HERE, 'pex', 'dsm_top_pex_pruned.spice')}\nVdda vdda 0 {vdd}\nVclk clk 0 PULSE(0 {vdd} 0 {T/400:.3g} {T/400:.3g} {T/2 - T/400:.6g} {T:.6g})\n"
b += f"Bvin vin 0 V = v(vcm) + {A}*sin(2*3.14159265358979*{fin}*time)\nBvrp vrp 0 V = v(vcm) + {vref}\nBvrn vrn 0 V = v(vcm) - {vref}\nRleak out g 1e10\nXd vdda 0 clk vin vrp vrn vcm q qb g out dsm_top_pex\n"
b += f".options reltol=1e-4 vntol=1e-7 {os.environ.get('SOLVEROPT', '')}\n.control\nsave v(q) v(out) v(vcm) v(g)\ntran {T/100:.6g} {ncyc*T:.6g} 0 {T/100:.6g}\nwrdata OUT v(q) v(out) v(vcm) v(g)\n.endc\n"
a, so = simlib.run(b, corner, temp, tag='wave', timeout=20000)
if a[-1, 0] < ncyc*T*0.999: print('WARNING: ngspice stopped early at', a[-1, 0], 'of', ncyc*T); print('\n'.join(l for l in so.splitlines() if 'Reference value' not in l and 'ce value' not in l)[-2500:])
np.savez_compressed(os.path.join(HERE, 'results', f'wave_top_pexp_{corner}' + ('' if fin == 2000.0 else f'_fin{int(fin)}') + '.npz'), t=a[:, 0], q=a[:, 1], out=a[:, 3], vcm=a[:, 5], g=a[:, 7], T=T, vdd=vdd)
print('done', len(a))
