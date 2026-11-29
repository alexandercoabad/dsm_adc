"""Behavioural noise/mismatch study with the sigmas taken from the PDK models and from the transistor-level comparator Monte Carlo instead of assumed ones.
Uses run()/mc() of noise_mc.py (same loop, same stimulus, same SNDR measure).  Inputs:
  capacitor ratio:  Cs = 2 and Ci = 4 unit MIM capacitors of 22.2 x 22.2 um (layout/mim/cap_array_sch.spice); the PDK model sky130_fd_pr__cap_mim_m3_1 gives
                    sigma(C)/C = 0.028/sqrt(area in um2) per capacitor, so sigma_unit = 0.126 %, Cs 0.089 %, Ci 0.063 %, ratio sqrt(sum of squares) = 0.109 %
  comparator offset: standard deviation (and worst case) of results/comp_offset_mc_*.jsonl (analog/mc_comp_offset.py, per-device local mismatch of the thick-oxide models)
Still assumed: comparator noise (0.5 mV rms), reference asymmetry (2 mV), amplifier noise (7 uV in band) and the integrator leak.  usage: python3 noise_mc_measured.py [runs]"""
import json, glob, os, sys, numpy as np
import noise_mc as N
R = int(sys.argv[1]) if len(sys.argv) > 1 else 300
res = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', 'results')
unit = 0.028/22.2; eps = float(np.hypot(unit/np.sqrt(2), unit/np.sqrt(4)))
off = {}
for f in sorted(glob.glob(os.path.join(res, 'comp_offset_mc_*.jsonl'))):
    v = np.array([json.loads(l)['offset_mV'] for l in open(f) if l.strip() and json.loads(l).get('offset_mV') is not None], float)
    if len(v): off[os.path.basename(f)[15:-6]] = dict(n=int(len(v)), mean_mV=round(float(v.mean()), 2), std_mV=round(float(v.std(ddof=1)), 2), max_abs_mV=round(float(np.abs(v).max()), 2))
sig_tt = off.get('tt_27', {}).get('std_mV', 10.0)*1e-3; worst = max([d['std_mV'] for d in off.values()] + [sig_tt*1e3])*1e-3; maxabs = max([d['max_abs_mV'] for d in off.values()] + [0])*1e-3
out = dict(note='behavioural model; capacitor ratio and comparator offset from PDK models / transistor-level Monte Carlo, other sigmas assumed', cap_ratio_sigma=eps, comp_offset=off, cases=[])
C = out['cases']
C.append(N.mc('noiseless reference', R, kTC=False, amp_uV=0))
C.append(N.mc('kT/C + amplifier noise, 27 C', R, T=300.0))
C.append(N.mc('kT/C + amplifier noise, 110 C', R, T=383.0))
C.append(N.mc('capacitor ratio sigma %.3f %% (PDK MIM model)' % (eps*100), R, sig_eps=eps))
C.append(N.mc('comparator offset sigma %.1f mV (measured, tt 27 C)' % (sig_tt*1e3), R, sig_vos=sig_tt))
C.append(N.mc('comparator offset sigma %.1f mV (largest of the corners)' % (worst*1e3), R, sig_vos=worst))
C.append(N.mc('comparator offset sigma %.1f mV (3 x worst sigma)' % (3*worst*1e3), R, sig_vos=3*worst))
C.append(N.mc('all measured sigmas together, 27 C (comparator noise 0.5 mV, reference asymmetry 2 mV assumed, leak 1e-3)', R, T=300.0, sig_cmp=0.5e-3, sig_eps=eps, sig_dvref=2e-3, sig_vos=sig_tt, leak=1e-3))
C.append(N.mc('all measured sigmas together, 110 C, worst-corner offset sigma', R, T=383.0, sig_cmp=0.5e-3, sig_eps=eps, sig_dvref=2e-3, sig_vos=worst, leak=1e-3))
json.dump(out, open(os.path.join(res, 'noise_mc_measured.json'), 'w'), indent=1)
print('cap ratio sigma %.3f %%; comparator offset (mV):' % (eps*100), off)
for c in C: print('%-100s mean %.2f  std %.2f  min %.2f  p5 %.2f dB' % (c['label'], c['mean'], c['std'], c['min'], c['p5']))
