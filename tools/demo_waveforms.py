"""Teaching figure: sine input -> bitstream of the extracted modulator -> decimated code of the CIC2 RTL.
The bitstream is the real result of the extracted-layout run (default layout/tile2x2/pex/results/top_bits_pexp_tt_r1e10.txt, tile netlist, 10 GOhm leak; BITS=<file> overrides: tt, 27 C, 3.3 V,
0.4 V peak sine, fin = 1.75 kHz, 4096 clocks at 1.024 MHz). It is fed to rtl/cic2.v and rtl/cic_adc_out.v under Icarus Verilog.
usage: python3 tools/demo_waveforms.py   -> figures/demo/demo_waveforms.png, figures/demo/demo_data.csv"""
import os, subprocess, tempfile, numpy as np
import matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
bits = np.array([int(c) for c in open(os.environ.get('BITS', os.path.join(ROOT, 'layout/tile2x2/pex/results/top_bits_pexp_tt_r1e10.txt'))).read().strip()])
N = len(bits); f = 1.024e6; T = 1/f; R = 128; A = 0.4; Vref = 0.8; M = 7; start = 64
fin = M*f/N
d = tempfile.mkdtemp()
open(os.path.join(d, 'stim.txt'), 'w').write('\n'.join(map(str, bits)) + '\n')
subprocess.run(['iverilog', '-g2005', '-o', os.path.join(d, 's.vvp'), f'-Ptb_cic.NBITS={N}', os.path.join(ROOT, 'tb/tb_cic.v'),
                os.path.join(ROOT, 'rtl/cic2.v'), os.path.join(ROOT, 'rtl/cic_adc_out.v')], check=True)
subprocess.run(['vvp', 's.vvp'], cwd=d, check=True, stdout=subprocess.DEVNULL)
code = np.array([int(l) for l in open(os.path.join(d, 'out_code.txt'))])
K = len(code)
# the input at each bit instant (bit k was taken at cycle start+k, 0.4 clock periods in)
tt = (start + np.arange(N) + 0.4)*T; x = A*np.sin(2*np.pi*fin*tt)
# ideal code for the input, with the CIC2 amplitude droop at fin and its group delay (127.5 input clocks)
droop = (np.sin(np.pi*fin*R*T)/(R*np.sin(np.pi*fin*T)))**2   # CIC2 amplitude response at fin
kk = np.arange(K); tin = (start + (kk+1)*R - 1 - 127.5 + 0.4)*T; expect = 512 + droop*640*A*np.sin(2*np.pi*fin*tin)
err = code[2:] - expect[2:]
np.savetxt(os.path.join(ROOT, 'figures/demo/demo_data.csv'), np.c_[kk, code, expect], delimiter=',', header='output_index,rtl_code10,ideal_code_for_input', fmt=['%d','%d','%.2f'], comments='')
dens = np.convolve(bits, np.ones(R)/R, mode='full')[:N]
fig, ax = plt.subplots(5, 1, figsize=(10, 15), constrained_layout=True, gridspec_kw=dict(height_ratios=[0.8, 1.7, 0.9, 1.1, 0.9]))
t_us = (np.arange(N))*T*1e3
tc = np.linspace(0, N*T, 4000)
ax[0].plot(tc*1e3, A*np.sin(2*np.pi*fin*(start*T+tc)), 'C0', lw=1.5); ax[0].set_ylabel('input - Vcm (V)')
ax[0].set_title('1. Input: 0.4 V peak sine, 1.75 kHz (analog, continuous)', loc='left'); ax[0].set_xlim(0, N*T*1e3)
# panel 2: one full steady-state period of the real bitstream (bit -> +1/-1) with the input sine normalised to full scale (x / Vref)
P = int(round(1/fin/T)); n0 = P; n1 = n0 + P          # second period, after the start-up
kb = np.arange(n0, n1); tb = (kb - n0)*T*1e6
ax[1].step(tb, 2*bits[n0:n1] - 1, where='post', color='C0', lw=0.7, label='output bitstream (q), extracted layout')
ax[1].plot(tb, x[n0:n1]/Vref, color='C3', lw=2.2, label='input sine (ideal source), normalised to full scale')
ax[1].set_ylim(-1.15, 1.15); ax[1].set_yticks([-1, -0.5, 0, 0.5, 1]); ax[1].set_xlim(0, P*T*1e6); ax[1].grid(True, ls=':', alpha=0.5)
ax[1].set_ylabel('normalised to full scale'); ax[1].set_xlabel('time (us), one input period = %d clocks' % P)
ax[1].legend(loc='upper center', bbox_to_anchor=(0.5, -0.17), ncol=2, fontsize=8, framealpha=0.95)
ax[1].set_title('2. Bitstream of the extracted layout over one input period: mostly +1 near the sine peak, mostly -1 near the trough', loc='left')
ax[2].plot(t_us, dens, 'C3', lw=1.2); ax[2].set_xlim(0, N*T*1e3); ax[2].set_ylim(0, 1)
ax[2].plot(t_us, 0.5 + 0.5*x/Vref, 'C0', lw=0.8, alpha=0.6, label='ideal density for the input')
ax[2].set_ylabel('density of ones'); ax[2].set_xlabel('time (ms)'); ax[2].legend(loc='lower right', fontsize=8)
ax[2].set_title('3. Same bitstream averaged over 128 clocks: the average looks like the sine (lags about 64 clocks)', loc='left')
ax[3].plot(tc*1e3, 512 + droop*640*A*np.sin(2*np.pi*fin*(start*T+tc - 127.5*T)), 'C0', lw=0.8, alpha=0.5, label='ideal code (input delayed and attenuated by the CIC2: %.2f at 1.75 kHz)' % droop)
ax[3].stem(kk*R*T*1e3 + R*T*1e3, code, linefmt='C2-', markerfmt='C2o', basefmt=' ', label='decimated 10-bit code (RTL of the CIC2), 8 kS/s')
ax[3].set_xlim(0, N*T*1e3); ax[3].set_ylabel('output code (0..1023)'); ax[3].set_xlabel('time (ms)'); ax[3].set_ylim(0, 1100); ax[3].legend(loc='upper center', ncol=1, fontsize=8, framealpha=0.95)
ax[3].set_title('4. Decimated output: 32 codes, one per 128 clocks; rms difference from the ideal code %.1f codes' % np.sqrt(np.mean(err**2)), loc='left')
t_out = (kk + 1)*R*T*1e3
ax[4].step(t_out, code, where='post', color='C0', lw=1.5); ax[4].plot(t_out, code, 'C0o', ms=4)
ax[4].set_ylabel('10-bit code (decimal)'); ax[4].set_xlabel('time (ms)'); ax[4].grid(True, alpha=0.4); ax[4].set_xlim(0, N*T*1e3)
ax[4].set_title('5. Decimated output code (decimal) vs time: what the ADC hands to the next stage, one value per 125 us', loc='left')
fig.suptitle('Delta-sigma ADC, extracted-layout simulation (tt, 27 C, 3.3 V) followed by the CIC2 decimator RTL', fontsize=11)
fig.savefig(os.path.join(ROOT, 'figures/demo/demo_waveforms.png'), dpi=170)
f2, a2 = plt.subplots(figsize=(10, 3.4), constrained_layout=True)
a2.step(t_out, code, where='post', color='C0', lw=1.5); a2.plot(t_out, code, 'C0o', ms=4); a2.grid(True, alpha=0.4)
a2.set_title('Decimated output code (decimal) vs time'); a2.set_xlabel('time (ms)'); a2.set_ylabel('10-bit code')
f2.savefig(os.path.join(ROOT, 'figures/demo/demo_decimated_code.png'), dpi=170)
print('codes', K, 'rms error vs ideal (codes):', round(float(np.sqrt(np.mean(err**2))), 2), 'max', round(float(np.abs(err).max()), 1), 'code range', code.min(), code.max())

# compact two-panel version for the paper (single column)
fp, (p1, p2) = plt.subplots(2, 1, figsize=(3.45, 3.3), constrained_layout=True)
nz = P//2 + 100   # show one period of the bitstream, thin lines
w0, w1 = 0, P   # one full input period (585 clocks), as in panel 2 of the teaching figure
p1.step(tb[w0:w1], 2*bits[n0+w0:n0+w1] - 1, where='post', color='C0', lw=0.4, label='bitstream $q$')
p1.plot(tb[w0:w1], x[n0+w0:n0+w1]/Vref, color='C3', lw=1.4, label='input / $V_{ref}$')
p1.set_ylim(-1.2, 1.2); p1.set_yticks([-1, 0, 1]); p1.set_xlim(tb[w0], tb[w1-1]); p1.set_xlabel('time ($\\mu$s), one full input period (%d clocks)' % P, fontsize=7)
p1.legend(loc='lower center', ncol=2, fontsize=6, framealpha=0.95, handlelength=1.2, columnspacing=0.8); p1.tick_params(labelsize=7)
p1.text(0.012, 0.95, '(a)', transform=p1.transAxes, fontsize=10, fontweight='bold', va='top', bbox=dict(fc='white', ec='none', pad=1.5), zorder=10)
p2.plot(tc*1e3, 512 + droop*640*A*np.sin(2*np.pi*fin*(start*T+tc - 127.5*T)), 'C3', lw=0.7, alpha=0.7, label='ideal code (CIC2 delay and droop)')
p2.step(t_out, code, where='post', color='C0', lw=0.6, alpha=0.45)
p2.vlines(t_out, 200, code, colors='C2', lw=1.0); p2.plot(t_out, code, 'C2o', ms=2.8, label='RTL output code (stems)')
p2.set_xlim(0, N*T*1e3); p2.set_ylim(200, 1000); p2.set_xlabel('time (ms)', fontsize=7); p2.set_ylabel('10-bit code', fontsize=7)
p2.legend(loc='upper right', ncol=1, fontsize=6, framealpha=0.95, handlelength=1.2, columnspacing=0.8); p2.tick_params(labelsize=7)
p2.text(0.012, 0.97, '(b)', transform=p2.transAxes, fontsize=10, fontweight='bold', va='top', bbox=dict(fc='white', ec='none', pad=1.5), zorder=10)
fp.savefig(os.path.join(ROOT, 'figures/paper_waveforms.pdf'))
