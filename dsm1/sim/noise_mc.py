"""Behavioural noise and mismatch study of the first-order loop (NOT a circuit simulation).
Vo[n+1] = (1-leak) Vo[n] + g (Vin[n] + n_in[n] - Vdac[n]),  g = (Cs/Ci)(1+eps_c),  Vdac = q (Vref + dvref), bit q = sign(Vo - Vos + n_cmp).
Same stimulus and SNDR measure as layout/top/tb_top_sndr.py: A = 0.4 V sine, bin 7 of N = 4096, Hann window, band 0..4 kHz (16 bins), signal = peak bin +-2, bins 0-1 excluded.
Noise sources (white, per clock sample, input referred):
  kT/C: variance 2 kT/Cs  (input sampling on Cs in phi1 and the reference charge in phi2; a deliberately pessimistic factor 2)
  amplifier: the .noise value quoted in the paper, 5 to 7 uV rms in the 4 kHz band, taken as white over fclk/2 (sigma = 7 uV * sqrt(OSR)); this is the integrated amplifier noise, applied here as if it were sampled white noise (pessimistic)
  comparator: sigma_cmp (input referred), default 0.5 mV, swept
Static (per-run Monte Carlo) parameters: capacitor ratio error eps_c (sigma 0.5 %, ASSUMED, not a Sky130 MIM matching number), reference asymmetry dvref (sigma 2 mV, ASSUMED), comparator offset Vos (sigma 5 mV, ASSUMED from an assumed Avt of 7 mV um on a 4 um2 pair), integrator leak (finite amplifier gain), start phase.
Every assumed sigma is a parameter; the question answered is how much margin the noiseless SNDR has, not what the silicon will measure."""
import numpy as np, json, os, sys
kB = 1.380649e-23
def sndr(bits, fin_bin=7, osr=128):
    N = len(bits); x = np.asarray(bits, float); w = np.hanning(N); X = np.abs(np.fft.rfft((x - x.mean())*w))**2
    band = N//(2*osr); k0 = fin_bin; sig = X[k0-2:k0+3].sum(); mask = np.ones(band+1, bool); mask[:2] = False; mask[k0-2:k0+3] = False
    return 10*np.log10(sig/X[:band+1][mask].sum())
def run(rng, N=4096, start=64, A=0.4, vref=0.8, cs=2e-12, ci=4e-12, T=300.0, osr=128, fin_bin=7, kTC=True, amp_uV=7.0, sig_cmp=0.0, sig_eps=0.0, sig_dvref=0.0, sig_vos=0.0, leak=0.0, rand_phase=True):
    n = np.arange(N+start); ph = rng.uniform(0, 2*np.pi) if rand_phase else 0.0
    x = A*np.sin(2*np.pi*fin_bin*n/N + ph)
    g = cs/ci*(1 + rng.normal(0, sig_eps)); dv = rng.normal(0, sig_dvref); vos = rng.normal(0, sig_vos)
    s_in = np.sqrt(2*kB*T/cs) if kTC else 0.0; s_in = np.hypot(s_in, amp_uV*1e-6*np.sqrt(osr)) if amp_uV else s_in
    nin = rng.normal(0, s_in, len(n)) if s_in else np.zeros(len(n)); nc = rng.normal(0, sig_cmp, len(n)) if sig_cmp else np.zeros(len(n))
    y = rng.uniform(-0.1, 0.1); q = 1.0; bits = np.empty(len(n))
    for i in range(len(n)):
        bits[i] = q; y = (1 - leak)*y + g*(x[i] + nin[i] - q*(vref + dv)); q = 1.0 if (y - vos + nc[i]) > 0 else -1.0
    return sndr(bits[start:], fin_bin, osr)
def mc(label, runs=100, seed=1, **kw):
    rng = np.random.default_rng(seed); s = np.array([run(rng, **kw) for _ in range(runs)])
    return dict(label=label, runs=runs, mean=round(float(s.mean()), 2), std=round(float(s.std()), 2), min=round(float(s.min()), 2), max=round(float(s.max()), 2), p5=round(float(np.percentile(s, 5)), 2), params={k: v for k, v in kw.items()})
if __name__ == '__main__':
    R = int(sys.argv[1]) if len(sys.argv) > 1 else 100
    kt = np.sqrt(2*kB*300/2e-12)*1e6
    out = dict(note='behavioural model, assumed sigmas; see the docstring', ktc_input_rms_uV_27C=round(float(kt), 1), ktc_input_rms_uV_110C=round(float(np.sqrt(2*kB*383/2e-12)*1e6), 1), cases=[])
    C = out['cases']
    C.append(mc('noiseless reference (random start phase only)', R, kTC=False, amp_uV=0))
    C.append(mc('kT/C + amplifier noise (27 C)', R, T=300.0))
    C.append(mc('kT/C + amplifier noise (110 C)', R, T=383.0))
    C.append(mc('+ comparator noise 0.5 mV', R, sig_cmp=0.5e-3))
    C.append(mc('+ comparator noise 5 mV', R, sig_cmp=5e-3))
    C.append(mc('+ capacitor ratio sigma 0.5 %', R, sig_eps=0.005))
    C.append(mc('+ reference asymmetry sigma 2 mV', R, sig_dvref=2e-3))
    C.append(mc('+ comparator offset sigma 5 mV', R, sig_vos=5e-3))
    C.append(mc('+ comparator offset sigma 50 mV', R, sig_vos=50e-3))
    C.append(mc('+ integrator leak 1e-2 (amplifier gain about 40 dB)', R, leak=1e-2))
    C.append(mc('all together (noise, 0.5 mV cmp noise, mismatch sigmas above, leak 1e-3)', R, sig_cmp=0.5e-3, sig_eps=0.005, sig_dvref=2e-3, sig_vos=5e-3, leak=1e-3))
    C.append(mc('all together, 110 C, comparator noise 5 mV, offset 50 mV, ratio 2 %, leak 1e-2', R, T=383.0, sig_cmp=5e-3, sig_eps=0.02, sig_dvref=10e-3, sig_vos=50e-3, leak=1e-2))
    s_in = np.hypot(np.sqrt(2*kB*300/2e-12), 7e-6*np.sqrt(128)); snr = 10*np.log10((0.4**2/2)/(s_in**2/128)); out['analytic_noise_limited_snr_dB_27C'] = round(float(snr), 1)
    print('analytic in-band SNR limit of kT/C + amplifier noise (A = 0.4 V, OSR 128): %.1f dB' % snr)
    os.makedirs('../results', exist_ok=True); json.dump(out, open('../results/noise_mc.json', 'w'), indent=1)
    print('kT/C input-referred rms (2kT/Cs): %.1f uV at 27 C' % kt)
    for c in C: print('%-85s mean %.2f  std %.2f  min %.2f  p5 %.2f dB' % (c['label'], c['mean'], c['std'], c['min'], c['p5']))
