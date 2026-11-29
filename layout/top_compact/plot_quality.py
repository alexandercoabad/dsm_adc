"""Plots/summary of the audio-oriented checks: SNDR vs input level (extracted layout vs ideal first-order spread) and spectra.  usage: plot_quality.py"""
import os, json, numpy as np, matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
H = os.path.dirname(os.path.abspath(__file__)); R = lambda f: os.path.join(H, 'results', f)
ref = json.load(open(R('ideal_first_order_ref.json'))); lv = sorted(int(k) for k in ref)
pts = []
for case, dB in (('lvl_m60', -60), ('lvl_m40', -40), ('lvl_m20', -20), ('lvl_m3', -3)):
    if os.path.exists(R(f'quality_{case}.json')): pts.append((dB, json.load(open(R(f'quality_{case}.json')))['sndr_dB']))
if os.path.exists(R('top_sndr_pexp_tt.json')): pts.append((-6, json.load(open(R('top_sndr_pexp_tt.json')))['sndr_dB']))
pts.sort(); fig, ax = plt.subplots(1, 2, figsize=(13, 4.8))
ax[0].fill_between(lv, [ref[str(l)]['sndr_min'] for l in lv], [ref[str(l)]['sndr_max'] for l in lv], color='0.85', label='ideal first-order loop, 12 runs (min to max)')
ax[0].plot(lv, [ref[str(l)]['sndr_median'] for l in lv], 'k--', lw=1, label='ideal, median'); ax[0].plot([p[0] for p in pts], [p[1] for p in pts], 'o-', color='C0', label='extracted layout, tt (one run each)')
ax[0].set(xlabel='input level (dBFS, full scale = 0.8 V peak)', ylabel='SNDR in 4 kHz band (dB)', title='SNDR vs input level'); ax[0].grid(alpha=.3); ax[0].legend(fontsize=8)
def spec(bits):
    x = np.array([1 if c == '1' else -1 for c in bits], float); w = np.hanning(len(x)); X = np.abs(np.fft.rfft((x - x.mean())*w))**2; return 10*np.log10(X/((w.sum()/2)**2*1.5) + 1e-30)
f = np.arange(2049)*1.024e6/4096
for case, lab in (('lvl_m40', '-40 dBFS sine'), ('lvl_m20', '-20 dBFS sine'), ('idle_dc', '+3.2 mV DC (idle)'), ('psrr', '-6 dBFS + 50 mV supply ripple at 2.75 kHz')):
    if os.path.exists(R(f'quality_{case}_bits.txt')): ax[1].plot(f[:40], spec(open(R(f'quality_{case}_bits.txt')).read().strip())[:40], lw=1, label=lab)
ax[1].axvline(4000, color='k', lw=.5, ls=':'); ax[1].set(xlabel='frequency (Hz)', ylabel='dBFS per bin (Hann)', title='In-band spectra (0 to 10 kHz), extracted layout'); ax[1].grid(alpha=.3); ax[1].legend(fontsize=7)
fig.tight_layout(); fig.savefig(R('quality_sndr_vs_level.png'), dpi=120)
