"""Decimated-output SNDR of the saved tile bitstreams (no new simulation).  Each 4096-bit record (1.024 MHz, 0.4 V sine, bin 7 = 1.75 kHz) goes through the bit-exact CIC2 model
(model/cic_model.py, R = 128, 10-bit code = word >> 4) -> 32 codes at 8 kS/s.  The first 2 codes (filter start-up) are dropped, so 30 codes remain: 7 cycles of the tone are not an integer number of samples,
so the FFT uses a Hann window on the 30 codes with the signal peak (+-1 bin) found by search; noise = all other bins 1..15 (the whole 0..4 kHz Nyquist band at 8 kS/s), DC excluded.
Rough: 30 points, droop of the CIC2 at 1.75 kHz not corrected (it scales the signal and noise alike except for aliasing).  usage: python3 tools/decimated_sndr.py <bits.txt>..."""
import sys, numpy as np
sys.path.insert(0, __import__('os').path.join(__import__('os').path.dirname(__import__('os').path.abspath(__file__)), '..', 'model'))
from cic_model import cic2, code10
def dec_sndr(bits, k_in=7):
    """three-parameter sine fit (known tone: k_in cycles per 4096 clocks, i.e. per 32 codes) to the codes after the 2 start-up codes; SNDR = fitted sine power / residual power.
    The residual holds the 10-bit quantisation (1 LSB code rms 0.29), the shaped modulator noise that aliases into 0..4 kHz, and any distortion."""
    c = np.array([code10(w) for w in cic2(bits)], float); n = np.arange(len(c)); keep = n >= 2
    ph = 2*np.pi*k_in*(n + 0.5)/len(c)          # code j covers clocks 128 j .. 128 j + 127; centre ~ j + 0.5 codes
    M = np.c_[np.sin(ph), np.cos(ph), np.ones(len(c))][keep]; y = c[keep]
    p, *_ = np.linalg.lstsq(M, y, rcond=None); r = y - M@p
    amp = np.hypot(p[0], p[1]); return 10*np.log10((amp**2/2)/np.mean(r**2)), int(keep.sum()), amp
if __name__ == '__main__':
    for f in sys.argv[1:]:
        b = [int(ch) for ch in open(f).read().strip()]; k = 9 if 'bin9' in f else 11 if 'bin11' in f else 7; s, n, amp = dec_sndr(b, k)
        print('%-34s codes %d  amplitude %.0f codes  decimated SNDR %.1f dB' % (f.split('/')[-1], n, amp, s))
