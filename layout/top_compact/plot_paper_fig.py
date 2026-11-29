"""Paper results figure (3 panels, final floorplan, tt): INL, SNDR spectrum, SNDR vs level.  usage: plot_paper_fig.py -> ../../figures/paper_results.pdf"""
import os, glob, json, numpy as np, matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
H = os.path.dirname(os.path.abspath(__file__)); R = lambda f: os.path.join(H, 'results', f)
plt.rcParams.update({'font.size': 7, 'axes.titlesize': 7.5, 'legend.fontsize': 6, 'font.family': 'serif'})
fig, ax = plt.subplots(1, 3, figsize=(7.2, 2.25))
# (a) INL
d = sorted([json.load(open(f)) for f in glob.glob(R('inl_top_pexp_tt_level_*.json'))], key=lambda r: r['k'])
x = np.array([r['vin'] for r in d]); code = 1024*np.array([r['ones_density'] for r in d]); b, a = np.polyfit(x, code, 1); inl = code - (a + b*x)
ep = code[0] + (code[-1]-code[0])*(x-x[0])/(x[-1]-x[0]); res = 1024/d[0]['meas_cycles']
ax[0].axhspan(-res/2, res/2, color='0.88', label=r'$\pm$1 LSB$_{10}$: sweep resolution'); ax[0].plot(x, inl, 'o-', ms=2.5, lw=.8, label='INL vs least-squares line')
ax[0].set(xlabel='DC input relative to vcm (V)', ylabel='INL (LSB$_{10}$)', title='(a) INL, 17 DC levels'); ax[0].set_ylim(-3, 3.6); ax[0].legend(loc='upper left'); ax[0].grid(alpha=.3)
# (b) spectrum
bits = open(R('top_bits_pexp_tt.txt')).read().strip(); xs = np.array([int(c) for c in bits if c in '01'])*2.0-1; n = len(xs); F = 1.024e6
w = np.hanning(n); X = np.abs(np.fft.rfft((xs-xs.mean())*w))**2; f = np.fft.rfftfreq(n, 1/F)/1e3; k = np.argmax(X[2:int(5000*n/F)])+2; sig = X[k-1:k+2].sum()
ax[1].semilogx(f[1:], 10*np.log10(np.maximum(X[1:], 1e-30)/sig), lw=.5); ax[1].axvline(4, color='k', ls='--', lw=.6); ax[1].set(xlabel='frequency (kHz)', ylabel='dB rel. tone', title='(b) spectrum, $-$6 dBFS, N = 4096', ylim=(-110, 5)); ax[1].grid(alpha=.3)
ax[1].text(4.6, -100, 'band edge 4 kHz', fontsize=6)
# (c) SNDR vs level
ref = json.load(open(R('ideal_first_order_ref.json'))); lv = sorted(int(k) for k in ref); pts = []
for case, dB in (('lvl_m60', -60), ('lvl_m40', -40), ('lvl_m20', -20), ('lvl_m3', -3)): pts.append((dB, json.load(open(R(f'quality_{case}.json')))['sndr_dB']))
pts.append((-6, json.load(open(R('top_sndr_pexp_tt.json')))['sndr_dB'])); pts.sort()
ax[2].fill_between(lv, [ref[str(l)]['sndr_min'] for l in lv], [ref[str(l)]['sndr_max'] for l in lv], color='0.85', label='ideal 1st-order, 12 runs'); ax[2].plot(lv, [ref[str(l)]['sndr_median'] for l in lv], 'k--', lw=.7, label='ideal, median')
ax[2].plot(*zip(*pts), 'o-', ms=3, lw=.9, label='extracted layout (1 run each)'); ax[2].set(xlabel='input level (dBFS)', ylabel='SNDR, 4 kHz band (dB)', title='(c) SNDR versus level'); ax[2].legend(loc='upper left'); ax[2].grid(alpha=.3)
fig.tight_layout(pad=0.4, w_pad=0.8); out = os.path.join(H, '..', '..', 'figures', 'paper_results.pdf'); fig.savefig(out); fig.savefig(R('paper_results.png'), dpi=200, facecolor='white'); print(out)
