"""Waveform plot (same layout as dsm1/sim/plot_waves.py) from tb_top_wave.py.  usage: plot_top_wave.py [corner]"""
import sys, os, numpy as np, matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
H = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, os.path.join(H, '..', '..', 'model')); import cic_model
corner = sys.argv[1] if len(sys.argv) > 1 else 'tt'
d = np.load(os.path.join(H, 'results', f'wave_top_pexp_{corner}.npz')); t, q, out, vcm, T, vdd = d['t'], d['q'], d['out'], d['vcm'], float(d['T']), float(d['vdd'])
n = int(t[-1]/T); skip0 = 128*2
bits = (np.interp((np.arange(n)+0.4)*T, t, q) > vdd/2).astype(int)
words = cic_model.cic2(bits[skip0:]); codes = np.array([cic_model.code10(w) for w in words]); tw = (skip0+128*(np.arange(len(codes))+1))*T
fin = 2000.0; t0 = skip0*T; m = t >= t0; tt = (t[m]-t0)*1e3
fig, ax = plt.subplots(14, 1, figsize=(11, 15), sharex=True, gridspec_kw=dict(height_ratios=[2, 2, 1.3]+[0.8]*10+[0.6]))
ax[0].plot(tt, 0.4*np.sin(2*np.pi*fin*t[m]), 'k', lw=.8); ax[0].set_ylabel('vin-vcm\n(ideal src) V')
vc0 = np.median(vcm[m]); ax[1].plot(tt, out[m]-vc0, 'C0', lw=.6); ax[1].set_ylabel(f'integrator\nout-{vc0:.3f} V')
ax[2].step((np.arange(skip0, n)+0.4)*T*1e3-t0*1e3, bits[skip0:], 'k', lw=.5, where='post'); ax[2].set_ylabel('q (bit)'); ax[2].set_yticks([0, 1])
for i, b in enumerate(range(9, -1, -1)):
    a = ax[3+i]; bit = (codes >> b) & 1; a.step((tw-t0)*1e3, bit, where='post', lw=.9, color='C3' if b == 9 else 'C2'); a.set_ylabel(f'b{b}', rotation=0, labelpad=14); a.set_yticks([])
ax[13].vlines((tw-t0)*1e3, 0, 1, 'C1', lw=.9); ax[13].set_ylabel('t128', rotation=0, labelpad=14); ax[13].set_yticks([]); ax[13].set_xlabel('time (ms)')
for a in ax: a.grid(alpha=.2); a.set_xlim(0, (t[-1]-t0)*1e3)
fig.suptitle(f'Post-layout modulator (extracted, pruned wiring C; real comparator + clock generator, {corner}) and bit-exact CIC2 output code\nraw bits b9..b0 of the 10-bit code, one word per 128 clocks (8 kHz); 2 kHz input', fontsize=10)
plt.tight_layout(rect=(0, 0, 1, 0.97)); plt.savefig(os.path.join(H, 'results', f'waveforms_top_pexp_{corner}.png'), dpi=110)
print('words', len(codes), 'code min/max', codes.min(), codes.max(), 'ones density', bits[skip0:].mean().round(3), 'out swing', out[m].min().round(3), out[m].max().round(3))
