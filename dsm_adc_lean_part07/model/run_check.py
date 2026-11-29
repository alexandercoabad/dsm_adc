"""RTL-vs-model check and decimated-output SNDR.
Generates an ideal 1st-order bitstream (same model as dsm1/sim/ideal_model.py), runs rtl/cic2.v under Icarus Verilog,
compares every output word with the bit-accurate model, and reports the SNDR of the decimated 10-bit code.
usage: python3 model/run_check.py [outdir]"""
import sys, os, subprocess, json, numpy as np
HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.dirname(HERE)
sys.path.insert(0, HERE); import cic_model as m
out = sys.argv[1] if len(sys.argv) > 1 else os.path.join(ROOT, 'results', 'cic'); os.makedirs(out, exist_ok=True)

def modulator_bits(N, M, amp=0.4, vref=0.8, g=0.5):
    n = np.arange(N); x = amp * np.sin(2 * np.pi * M * n / N); y = 0.0; q = 1.0; b = np.zeros(N)
    for i in range(N):
        b[i] = q; y += g * (x[i] - q * vref); q = 1.0 if y > 0 else -1.0
    return ((b + 1) / 2).astype(int)

R = 128; K = 128                      # K decimated samples
N = R * K; M = 5                      # tone at M cycles per K output samples -> fin = M*fs/K = 5*8 kHz/128 = 312.5 Hz
bits = modulator_bits(N, M)
open(os.path.join(out, 'stim.txt'), 'w').write('\n'.join(map(str, bits)) + '\n')
subprocess.run(['iverilog', '-g2005', '-o', os.path.join(out, 'sim.vvp'), f'-Ptb_cic.NBITS={N}',
                os.path.join(ROOT, 'tb', 'tb_cic.v'), os.path.join(ROOT, 'rtl', 'cic2.v'), os.path.join(ROOT, 'rtl', 'cic_adc_out.v')], check=True)
subprocess.run(['vvp', 'sim.vvp'], cwd=out, check=True, stdout=subprocess.DEVNULL)
rtl = [int(l) for l in open(os.path.join(out, 'out_word.txt'))]
code = [int(l) for l in open(os.path.join(out, 'out_code.txt'))]
ref = m.cic2(bits)
ok_word = rtl == ref[:len(rtl)] and len(rtl) >= K - 1
ok_code = code == [m.code10(w) for w in ref[:len(code)]]
print(f'RTL words: {len(rtl)}  model words: {len(ref)}  bit-exact: {ok_word}   10-bit code bit-exact: {ok_code}')
# SNDR of the decimated code (skip first 4 words = filter flush), coherent over K-4 samples is not integer -> use a Hann window and a wide tone mask
y = np.array(code[4:4 + 120], float); y -= y.mean(); Nd = len(y)
w = np.hanning(Nd); P = np.abs(np.fft.rfft(y * w)) ** 2
k0 = int(round(M * Nd / K)); sig = P[max(k0 - 3, 1):k0 + 4].sum(); noise = P[1:].sum() - sig
sndr = 10 * np.log10(sig / noise)
res = dict(R=R, words=len(rtl), rtl_bit_exact=bool(ok_word), code_bit_exact=bool(ok_code), decimated_sndr_dB_hann=round(float(sndr), 1),
           note='SNDR over the full 0-4 kHz output band of 120 decimated samples; includes CIC aliasing and droop. Pre-layout, ideal modulator.')
json.dump(res, open(os.path.join(out, 'cic_check.json'), 'w'), indent=1); print(json.dumps(res))
sys.exit(0 if ok_word and ok_code else 1)
