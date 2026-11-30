"""Spread of the single-run SNDR of an ideal first-order delta-sigma loop under tiny perturbations (initial state, comparator offset, noise), same stimulus and analysis as tb_top_sndr.py."""
import numpy as np
def sndr(bits, fin_bin=7, osr=128):
    N=len(bits); x=np.asarray(bits,float)*2-1; w=np.hanning(N); X=np.abs(np.fft.rfft((x-x.mean())*w))**2
    band=N//(2*osr); k0=fin_bin; sig=X[k0-2:k0+3].sum(); m=np.ones(band+1,bool); m[:2]=False; m[k0-2:k0+3]=False
    return 10*np.log10(sig/X[:band+1][m].sum())
def run(y0,off,noise,rng,N=4096,start=64,A=0.4,vref=0.8,fb=7):
    n=np.arange(N+start); x=A*np.sin(2*np.pi*fb*n/N)/vref; y=y0; b=np.empty(N+start,bool)
    nz=rng.normal(0,noise,N+start) if noise>0 else np.zeros(N+start)
    for i in range(N+start):
        d=1.0 if y>off else -1.0; b[i]=d>0; y=y+x[i]-d+nz[i]
    return sndr(b[start:])
rng=np.random.default_rng(1)
for label,(oy,off,noise) in {'y0 only':(1,0,0),'y0 + offset 5 mV':(1,0.00625,0),'y0 + noise 1e-4':(1,0,1e-4),'y0 + offset + noise':(1,0.00625,1e-4),'fixed y0, noise 1e-4 only':(0,0,1e-4),'fixed y0, noise 1e-6':(0,0,1e-6)}.items():
    s=np.array([run(rng.uniform(-1,1)*oy, rng.normal(0,off) if off else 0, noise, rng) for _ in range(300)])
    print('%-28s n=%d mean %.1f sd %.1f min %.1f max %.1f  p5 %.1f p95 %.1f'%(label,len(s),s.mean(),s.std(),s.min(),s.max(),*np.percentile(s,[5,95])))
