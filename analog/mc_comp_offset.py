"""Comparator input-referred offset, Monte Carlo with the Sky130 local-mismatch parameters of the thick-oxide models (mismatch.py: every transistor draws its own toxe, vth0, voff, nfactor samples).
Same circuit as the modulator uses (cells.strongarm, default sizes, outputs loaded as in tb_comp.py); input ramped up in 1 mV steps (one per clock) from -lim to +lim around vcm, the offset is the
input at which q first goes high (step/2 resolution).  usage: python3 mc_comp_offset.py RUNS [corner] [temp] [vdd] [seed0]    -> ../results/comp_offset_mc_<corner>_<temp>.jsonl (one line per run)"""
import sys, os
os.environ['SKY130PR'] = os.environ.get('MM_PR', '/home/claude/pr_mm')
H = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, os.path.join(H, '..', 'common')); sys.path.insert(0, H)
import json, numpy as np, cells, simlib, mismatch
runs = int(sys.argv[1]) if len(sys.argv) > 1 else 10; corner = sys.argv[2] if len(sys.argv) > 2 else 'tt'; temp = float(sys.argv[3]) if len(sys.argv) > 3 else 27
vdd = float(sys.argv[4]) if len(sys.argv) > 4 else 3.3; seed0 = int(sys.argv[5]) if len(sys.argv) > 5 else 1000
vcm = 1.624*vdd/3.3; T = 1/1.024e6; step = 1e-3; lim = 80e-3; dvs = np.arange(-lim, lim + step/2, step)
def one(seed):
    rng = np.random.default_rng(seed)
    pw = "PWL(" + " ".join(f"{k*T:.6g} {vcm+d:.6f} {(k+1)*T-1e-9:.6g} {vcm+d:.6f}" for k, d in enumerate(dvs)) + ")"
    net = f"Vdda vdda 0 {vdd}\nVclk clk 0 PULSE(0 {vdd} {0.10*T:.6g} 2n 2n {0.40*T:.6g} {T:.6g})\nVinp inp 0 {pw}\nVinn inn 0 {vcm}\n"
    net += mismatch.inject(cells.strongarm('c', 'inp', 'inn', 'clk', 'q', 'qb'), rng) + "Cq q 0 50f\nCqb qb 0 50f\n"
    net += f".options reltol=1e-4 vntol=1e-7\n.control\ntran 1n {(len(dvs)+1)*T:.6g}\nwrdata OUT v(q)\n.endc\n"
    a, so = simlib.run(net, corner, temp, tag='compmc')
    if a[-1, 0] < len(dvs)*T: return None
    q = np.array([np.interp((k+0.45)*T, a[:, 0], a[:, 1]) for k in range(len(dvs))]) > vdd/2
    f = np.where(q[1:] != q[:-1])[0]
    return dict(seed=seed, offset_mV=round(float((dvs[f[0]] + step/2)*1e3), 2) if len(f) >= 1 else None, transitions=int(len(f)), always_high=bool(q.all()), always_low=bool((~q).all()))
out = os.path.join(H, '..', 'results', f"comp_offset_mc_{corner}_{int(temp)}.jsonl"); os.makedirs(os.path.dirname(out), exist_ok=True)
for i in range(runs):
    r = one(seed0 + i)
    if r is None: print('seed', seed0+i, 'simulation ended early'); continue
    r.update(corner=corner, temp=temp, vdd=vdd); open(out, 'a').write(json.dumps(r) + '\n'); print(r, flush=True)
