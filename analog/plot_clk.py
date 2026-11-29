"""Transient response of the two-phase non-overlapping clock generator (same bench as tb_clk.py: modulator switch loads, 1.024 MHz clock).
usage: python3 plot_clk.py KIND corner temp vdd   (KIND = sch_ideal | sch_mim | pex, as in tb_clk_pex.py) -> ../results/analog/clk_tran_<kind>_<corner>.png/.npz
Plots two clock periods (clk, p1a, p1, p2, comparator clock cc) and a zoom on the four non-overlap intervals, with the measured dead times."""
import sys, os, re, json, numpy as np
H = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, H); sys.path.insert(0, os.path.join(H, '..', 'common'))
import cells, simlib, tb_clk
kind = sys.argv[1]; corner = sys.argv[2]; temp = float(sys.argv[3]); vdd = float(sys.argv[4])
F = {'sch_mim': os.path.join(H, '..', 'layout', 'clkgen', 'clkgen_sch.spice'), 'pex': os.path.join(H, '..', 'layout', 'clkgen', 'pex', 'clkgen_pex.spice')}
if kind != 'sch_ideal':
    f = os.path.abspath(F[kind]); txt = open(f).read(); ports = re.search(r'^\.subckt\s+clkgen\s+(.*)$', txt, re.M).group(1).split()
    cells.clockgen = lambda n, clk, vdd='vdda', **dk: f'.include "{f}"\nXdut {" ".join("0" if p == "gnd" else p for p in ports)} clkgen\n'
store = {}; orig = simlib.run
def spy(*a, **k):
    r = orig(*a, **k); store['a'] = r[0]; return r
simlib.run = spy
r = tb_clk.main(corner, temp, vdd, ncyc=4); a = store['a']; T = 1 / 1.024e6
t = a[:, 0]; names = ['clk', 'p1a', 'p1ab', 'p1', 'p1b', 'p2', 'p2b', 'cc']; W = {k: a[:, 2 * i + 1] for i, k in enumerate(names)}
tag = f'{kind}_{corner}'; out = os.path.join(H, '..', 'results', 'analog'); os.makedirs(out, exist_ok=True)
np.savez_compressed(os.path.join(out, f'clk_tran_{tag}.npz'), t=t, **W)
import matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
t0 = 2 * T; sel = (t >= t0) & (t <= t0 + 2 * T); us = (t[sel] - t0) * 1e6
fig, ax = plt.subplots(2, 1, figsize=(11, 7.6), gridspec_kw={'height_ratios': [1.3, 1]})
col = {'clk': '#888888', 'p1a': '#1f77b4', 'p1': '#2ca02c', 'p2': '#d62728', 'cc': '#9467bd'}
off = {'clk': 4.4, 'p1a': 3.3, 'p1': 2.2, 'p2': 1.1, 'cc': 0.0}
for k in ('clk', 'p1a', 'p1', 'p2', 'cc'):
    ax[0].plot(us, W[k][sel] + off[k], color=col[k], lw=1.3); ax[0].text(us[0] - 0.02, off[k] + vdd / 2, k, ha='right', va='center', color=col[k], fontsize=10)
ax[0].set_xlim(us[0], us[-1]); ax[0].set_yticks([]); ax[0].set_xlabel('time (us)'); ax[0].set_title(f'Clock generator, {kind}, {corner} {temp:g} C {vdd:g} V, 1.024 MHz: two periods (traces offset)')
# zoom around p2 fall / p1 rise (one edge pair) and p1 fall / p2 rise
h = vdd / 2
def cross(x, lo, hi, rising):
    m = (t >= lo) & (t <= hi); tt_, xx = t[m], x[m]; s = xx > h
    i = np.where((~s[:-1] & s[1:]) if rising else (s[:-1] & ~s[1:]))[0]; return [tt_[j] + (h - xx[j]) * (tt_[j + 1] - tt_[j]) / (xx[j + 1] - xx[j]) for j in i]
ck_r = [x for x in cross(W['clk'], t0, t0 + 2 * T, True)][0]
p2f = cross(W['p2'], ck_r - 5e-9, ck_r + 0.4 * T, False)[0]; p1ar = cross(W['p1a'], p2f, p2f + 0.4 * T, True)[0]; p1r = cross(W['p1'], p2f, p2f + 0.4 * T, True)[0]
ck_f = cross(W['clk'], ck_r, ck_r + T, False)[0]; p1af = cross(W['p1a'], ck_f - 5e-9, ck_f + 0.4 * T, False)[0]; p1f = cross(W['p1'], ck_f - 5e-9, ck_f + 0.4 * T, False)[0]
p2r = cross(W['p2'], p1f, p1f + 0.4 * T, True)[0]
z0, z1 = ck_r - 5e-9, ck_r + 60e-9; z2, z3 = ck_f - 5e-9, ck_f + 60e-9
ax[1].remove(); g = fig.add_gridspec(2, 2, left=0.07, right=0.97, bottom=0.08, top=0.45, wspace=0.18)
fig.axes[0].set_position([0.07, 0.56, 0.9, 0.38])
for j, (lo, hi, ev) in enumerate(((z0, z1, [(p2f, p1ar, 'dt1')]), (z2, z3, [(p1f, p2r, 'dt2')]))):
    b = fig.add_subplot(g[0, j]); m = (t >= lo) & (t <= hi)
    for k in ('clk', 'p1a', 'p1', 'p2'): b.plot((t[m] - lo) * 1e9, W[k][m], color=col[k], lw=1.5, label=k)
    b.axhline(h, color='k', lw=0.5, ls=':')
    for (x1, x2, nm) in ev:
        b.annotate('', (x1 - lo, 0.35) if False else ((x2 - lo) * 1e9, h), ((x1 - lo) * 1e9, h), arrowprops=dict(arrowstyle='<->', color='k'))
        b.text((x2 - lo) * 1e9 + 2.0, h - 0.9, f'{nm} = {(x2 - x1) * 1e9:.1f} ns', ha='left', fontsize=10)
    b.set_xlabel('time (ns)'); b.set_ylabel('V'); b.set_title('clk rising: p2 falls, then p1a/p1 rise' if j == 0 else 'clk falling: p1a falls, p1 falls, then p2 rises'); b.legend(fontsize=8, ncol=4, loc='upper right'); b.set_ylim(-0.3, 4.4)
fig.savefig(os.path.join(out, f'clk_tran_{tag}.png'), dpi=130)
print(json.dumps(dict(kind=kind, corner=corner, dt1_ns=round((p1ar - p2f) * 1e9, 2), dt2_ns=round((p2r - p1f) * 1e9, 2), early_ns=round((p1f - p1af) * 1e9, 2), **{k: r[k] for k in ('cc_rise_after_p2_fall_ns', 'iavg_uA')})))
