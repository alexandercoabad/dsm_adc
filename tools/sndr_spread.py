"""SNDR spread from the saved post-layout bitstreams (no new simulation).
For each layout/top_compact/results/top_bits_*.txt (4096 bits, 1.024 MHz, coherent 1.75 kHz tone = bin 7): the reported SNDR definition (Hann, signal bin 7 +-2),
and the same with +-3 signal bins and with a Blackman window. (Circular shifts of the record were tried and rejected: the join of the end to the start adds a glitch
and biases the SNDR down by up to 15 dB.) Independent noise realisations need new simulations; this only measures the analysis-choice spread.
Band 0..4 kHz (OSR 128), DC and bin 1 excluded from the noise. usage: python3 tools/sndr_spread.py"""
import os, glob, json, numpy as np
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
def sndr(b, win, osr=128, half=2, k0=7):
    N = len(b); x = np.asarray(b, float)*2 - 1; w = win(N); X = np.abs(np.fft.rfft((x - x.mean())*w))**2
    band = N//(2*osr); sig = X[k0-half:k0+half+1].sum(); m = np.ones(band+1, bool); m[:2] = False; m[k0-half:k0+half+1] = False
    return 10*np.log10(sig/X[:band+1][m].sum())
out = {}
for f in sorted(glob.glob(os.path.join(ROOT, 'layout/top_compact/results/top_bits_*.txt'))):
    b = np.array([int(c) for c in open(f).read().strip()])
    if len(b) != 4096 or f.endswith('_dt40.txt'): continue
    name = os.path.basename(f)[9:-4]
    out[name] = dict(hann_pm2_as_reported=round(float(sndr(b, np.hanning)), 2), hann_pm3=round(float(sndr(b, np.hanning, half=3)), 2),
                     blackman_pm3=round(float(sndr(b, np.blackman, half=3)), 2))
    print(name.ljust(10), out[name])
json.dump(out, open(os.path.join(ROOT, 'layout/top_compact/results/sndr_spread.json'), 'w'), indent=1)
