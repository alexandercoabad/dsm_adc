"""Ideal first-order 1-bit loop with a finite-gain integrator (Cs/Cf = 0.5), 300 random phases,
-6 dBFS sine at 1.75 kHz, N=4096, Hann, 4 kHz band. Run: python3 dsm1/finite_gain_check.py
Result (13 Dec 2026): mean SNDR ideal 56.4, A=126 (42 dB) 59.4, A=40 57.9, A=1000 56.7 dB; SD about 2 dB.
Leakage does not cost SNDR in this model; it is a behavioural check, not the extracted loop."""
import numpy as np
def run(A,seed,N=4096,g=0.5):
    r=np.random.default_rng(seed); fs=1.024e6
    k=7; ph=r.uniform(0,2*np.pi)  # 7 cycles in 4096 => 1.75 kHz
    n=np.arange(N); x=0.5*np.sin(2*np.pi*k*n/N+ph)  # -6 dBFS
    p=1-g/A if A else 1; b=g*(1-(1+g)/A) if A else g
    y=r.uniform(-.1,.1); q=np.zeros(N)
    for i in range(N):
        q[i]=1 if y>=0 else -1
        y=p*y+b*(x[i]-q[i])
    w=np.hanning(N); S=np.abs(np.fft.rfft(q*w))**2
    sig=S[k-1:k+2].sum(); noise=S[1:17].sum()-sig  # up to 4 kHz = bin 16
    return 10*np.log10(sig/noise)
for A in [None,126,40,1000]:
    v=[run(A,s) for s in range(300)]
    print(A,round(np.mean(v),2),round(np.std(v),2),np.round(np.percentile(v,[5,95]),1))
