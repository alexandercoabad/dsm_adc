"""Reference: ideal first-order single-bit loop (v[n+1] = v[n] + 0.5 (vin - b vref), b = sign(v)), same bench as tb_top_quality.py: N = 4096, 1.75 kHz sine (bin 7), Hann, band 16 bins, signal = peak +-2 bins.
12 runs per level (input offsets 0, +0.3, -0.7, +1.1 mV x integrator start states 0, +0.21, -0.33 V) to show the spread of a single N = 4096 estimate.  -> results/ideal_first_order_ref.json"""
import numpy as np, json, os
H = os.path.dirname(os.path.abspath(__file__))
def run(A, off=0.0, N=4096, start=64, fin_bin=7, vref=0.8, g=0.5, v0=0.0):
    f = fin_bin/4096; v = v0; bits = []
    for n in range(N + start):
        vin = A*np.sin(2*np.pi*f*n) + off; b = 1 if v > 0 else -1; bits.append(b); v += g*(vin - b*vref)
    return np.array(bits[start:])
def an(x, fb=7):
    w = np.hanning(len(x)); X = np.abs(np.fft.rfft((x - x.mean())*w))**2; pfs = (w.sum()/2)**2*1.5
    m = np.ones(17, bool); m[:2] = False; m[fb-2:fb+3] = False; s = X[fb-2:fb+3].sum(); n = X[:17][m].sum(); return 10*np.log10(s/n), 10*np.log10(n/pfs)
out = {}
for dB in (-60, -40, -20, -6, -3):
    A = 0.8*10**(dB/20); r = [an(run(A, o, v0=v0)) for o in (0, 0.3e-3, -0.7e-3, 1.1e-3) for v0 in (0.0, 0.21, -0.33)]; s = np.array([x[0] for x in r]); n = np.array([x[1] for x in r])
    out[str(dB)] = dict(sndr_min=round(float(s.min()), 1), sndr_median=round(float(np.median(s)), 1), sndr_max=round(float(s.max()), 1), noise_dBFS_median=round(float(np.median(n)), 1))
json.dump(out, open(os.path.join(H, 'results', 'ideal_first_order_ref.json'), 'w'), indent=1); print(json.dumps(out))
