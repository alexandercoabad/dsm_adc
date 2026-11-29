import sys, numpy as np, matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
sys.path.insert(0,'../../model'); import cic_model
d=np.load('../results/wave_realblocks_allTGx0p5.npz'); t,q,out,vcm,T=d['t'],d['q'],d['out'],d['vcm'],float(d['T'])
n=int(t[-1]/T); skip0=128*2                                   # bits from cycle 256 on feed the CIC (settled)
bits=(np.interp((np.arange(n)+0.4)*T,t,q)>1.65).astype(int)
words=cic_model.cic2(bits[skip0:]); codes=np.array([cic_model.code10(w) for w in words])
tw=(skip0+128*(np.arange(len(codes))+1))*T                    # time each word is produced (end of its 128-cycle block)
fin=2000.0; t0=skip0*T; m=t>=t0; tt=(t[m]-t0)*1e3
fig,ax=plt.subplots(14,1,figsize=(11,15),sharex=True,gridspec_kw=dict(height_ratios=[2,2,1.3]+[0.8]*10+[0.6]))
ax[0].plot(tt,0.4*np.sin(2*np.pi*fin*t[m]),'k',lw=.8); ax[0].set_ylabel('vin-vcm\n(ideal src) V')
vc0=np.median(vcm[m]); ax[1].plot(tt,out[m]-vc0,'C0',lw=.6); ax[1].set_ylabel('integrator\nout-1.624 V')
ax[2].step((np.arange(skip0,n)+0.4)*T*1e3-t0*1e3,bits[skip0:],'k',lw=.5,where='post'); ax[2].set_ylabel('q (bit)'); ax[2].set_yticks([0,1])
for i,b in enumerate(range(9,-1,-1)):
    a=ax[3+i]; bit=(codes>>b)&1; a.step((tw-t0)*1e3,bit,where='post',lw=.9,color='C3' if b==9 else 'C2'); a.set_ylabel(f'b{b}',rotation=0,labelpad=14); a.set_yticks([])
ax[13].vlines((tw-t0)*1e3,0,1,'C1',lw=.9); ax[13].set_ylabel('t128',rotation=0,labelpad=14); ax[13].set_yticks([]); ax[13].set_xlabel('time (ms)')
for a in ax: a.grid(alpha=.2); a.set_xlim(0,(t[-1]-t0)*1e3)
fig.suptitle('Modulator with transistor-level comparator + clock generator (all TGs x0.5, TT/27 C/3.3 V) and bit-exact CIC2 output code\nraw bits b9..b0 of the 10-bit code, one word per 128 clocks (8 kHz); 2 kHz input',fontsize=10)
plt.tight_layout(rect=(0,0,1,0.97)); plt.savefig('../results/waveforms_realblocks_allTGx0p5.png',dpi=110)
f2,a2=plt.subplots(figsize=(10,3.5)); a2.step((tw-t0)*1e3,codes,where='post',marker='.'); a2.set_xlabel('time (ms)'); a2.set_ylabel('10-bit code'); a2.set_title('Decimated output code (decimal) vs time'); a2.grid(alpha=.3); f2.tight_layout(); f2.savefig('../results/decimated_code_realblocks.png',dpi=110)
print('words',len(codes),'code min/max',codes.min(),codes.max(),'ones density',bits[skip0:].mean().round(3))

k=700; mm=(t>k*T)&(t<(k+2)*T); f3,a3=plt.subplots(2,1,figsize=(10,5),sharex=True)
a3[0].plot((t[mm]-k*T)*1e6,vcm[mm],lw=.8); a3[0].axhline(vc0,c='gray',ls='--',lw=.6); a3[0].set_ylabel('vcm node (V)'); a3[0].set_title('vcm replica node over 2 clock cycles: switch kicks (peak %.2f / %.2f V)'%(vcm[m].min(),vcm[m].max()))
a3[1].plot((t[mm]-k*T)*1e6,out[mm],'C0',lw=.8); a3[1].set_ylabel('integrator out (V)'); a3[1].set_xlabel('time (us)')
for a in a3: a.grid(alpha=.3)
f3.tight_layout(); f3.savefig('../results/vcm_node_kicks.png',dpi=110)
