"""Self-checks of the per-instance mismatch models (mismatch.py) for the Sky130 thick-oxide devices.  Needs ngspice and a Sky130 PDK clone ($SKY130PR).
usage: python3 mismatch_check.py            -> ../results/mismatch_noise/mismatch_selfcheck.json
  A  nominal   : with all samples at their default 0 the patched tree gives the same drain current as the original PDK tree (so the patch does not change the nominal model)
  B  per-instance: N devices of one size in one circuit, each with its own draws -> the drain currents differ from device to device (a global sample would give one value)
  C  size scaling: sigma of the drain current at fixed bias, converted to an equivalent gate-voltage mismatch (sigma_Id / gm); times sqrt(W L) it is an equivalent Pelgrom
                   coefficient A_VT for that device.  It must shrink with area as 1/sqrt(W L).
  D  seeds     : the same seed gives identical samples, different seeds do not.
The PDK models express thick-oxide mismatch through toxe, voff and nfactor (the vth0 slope is 0 in the PDK files), so the 'equivalent A_VT' below is the effect of those, not a Vth parameter."""
import os, sys, json, numpy as np
H = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, os.path.join(H, '..', 'common')); sys.path.insert(0, H)
SRC = os.environ.get('SKY130PR', '/home/claude/skywater-pdk-libs-sky130_fd_pr'); MM = os.environ.get('MM_PR', '/home/claude/pr_mm')
os.environ['SKY130PR'] = SRC
import mylib, simlib, mismatch
mismatch.make_pr_mm(SRC, MM)
def idrain(kind, devs, tree, mm=None, vg=None, vd=1.65, temp=27):
    """one ngspice run with len(devs) independent devices (w, l, sample-tuple or None); returns the drain currents (A, magnitude)"""
    mylib.R = tree; n = len(devs); nf = kind == 'nfet'
    vgs = 1.2 if vg is None else vg
    vgv = vgs if nf else 3.3 - vgs
    s = f"Vdd vdd 0 3.3\nVg g 0 {vgv}\n"
    for i, (w, l, smp) in enumerate(devs):
        sm = '' if smp is None else ' s_toxe=%.6f s_vth0=%.6f s_voff=%.6f s_nf=%.6f' % tuple(smp)
        if nf: s += f"Vd{i} d{i} 0 {vd}\nX{i} d{i} g 0 0 sky130_fd_pr__nfet_g5v0d10v5 w={w} l={l}{sm}\n"
        else:  s += f"Vd{i} d{i} 0 {3.3 - vd}\nX{i} d{i} g vdd vdd sky130_fd_pr__pfet_g5v0d10v5 w={w} l={l}{sm}\n"
    cur = ' '.join(f'i(Vd{i})' for i in range(n))
    s += f".control\ndc Vg {vgv} {vgv} 1\nwrdata OUT {cur}\n.endc\n"
    a, _ = simlib.run(s, 'tt', temp, tag='mmchk')
    return np.abs(a[1::2]) if a.ndim == 1 else np.abs(a[0, 1::2])
res = dict(note='see the module docstring')
# A. nominal reproducibility
A = {}
for kind in ('nfet', 'pfet'):
    for (w, l) in ((8, 0.5), (4, 2), (16, 2)):
        i0 = idrain(kind, [(w, l, None)], SRC)[0]; i1 = idrain(kind, [(w, l, None)], MM)[0]
        A[f'{kind} w={w} l={l}'] = dict(Id_original_uA=round(i0*1e6, 4), Id_patched_zero_uA=round(i1*1e6, 4), rel_diff=float(abs(i1/i0 - 1)))
res['A_nominal'] = A
# B + C. per-instance draws and area scaling
rng = np.random.default_rng(2024); N = 400; B = {}
for kind in ('nfet', 'pfet'):
    for (w, l) in ((8, 0.5), (4, 2), (16, 2), (64, 2)):
        samp = rng.normal(0, 1, (N, 4)); devs = [(w, l, samp[i]) for i in range(N)]
        ids = idrain(kind, devs, MM)
        gm = (idrain(kind, [(w, l, None)], MM, vg=1.2 + 0.005)[0] - idrain(kind, [(w, l, None)], MM, vg=1.2 - 0.005)[0]) / 0.010
        i0 = idrain(kind, [(w, l, None)], MM)[0]
        s_rel = float(ids.std()/ids.mean()); s_v = float(ids.std()/abs(gm))      # equivalent gate-voltage sigma of ONE device
        B[f'{kind} w={w} l={l}'] = dict(devices=N, distinct_values=int(len(np.unique(np.round(ids, 15)))), Id_nominal_uA=round(i0*1e6, 3), sigma_Id_over_Id_percent=round(100*s_rel, 3),
                                         sigma_Vgs_equiv_mV=round(1e3*s_v, 3), A_VT_equiv_mV_um=round(1e3*s_v*np.sqrt(w*l), 2),
                                         pair_offset_sigma_mV=round(1e3*s_v*np.sqrt(2), 3))
res['BC_per_instance_and_scaling'] = B
# D. seeds
d = lambda seed: mismatch.inject('Xa a b c d sky130_fd_pr__nfet_g5v0d10v5 w=1 l=1\nXb a b c d sky130_fd_pr__nfet_g5v0d10v5 w=1 l=1', np.random.default_rng(seed))
res['D_seeds'] = dict(same_seed_identical=d(5) == d(5), different_seed_differs=d(5) != d(6), two_devices_in_one_netlist_differ=len(set(l.split('s_toxe=')[1] for l in d(5).split('\n'))) == 2)
out = os.path.join(H, '..', 'results', 'mismatch_noise'); os.makedirs(out, exist_ok=True)
json.dump(res, open(os.path.join(out, 'mismatch_selfcheck.json'), 'w'), indent=1)
print('A nominal (max relative difference):', max(v['rel_diff'] for v in A.values()))
for k, v in B.items(): print('%-18s %s' % (k, {x: v[x] for x in ('distinct_values', 'sigma_Id_over_Id_percent', 'sigma_Vgs_equiv_mV', 'A_VT_equiv_mV_um', 'pair_offset_sigma_mV')}))
print('D', res['D_seeds'])
