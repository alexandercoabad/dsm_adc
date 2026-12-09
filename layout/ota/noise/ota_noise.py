"""Transistor-level small-signal noise of the integrator OTA (ota_core_sch.spice: self-biased inverter, WN 32 / WP 128 um, L 2 um, 3.3 V).
The gate is set to the trip point (out = vcm, found by bisection) and ngspice .noise gives the output noise and gain, so input-referred noise = output / gain,
thermal and flicker (the Sky130 g5v0d10v5 models include flicker noise). Integrated over 1 Hz-4 kHz and over the sampled band up to fclk/2.
usage: SKY130PR=<fd_pr clone> python3 ota_noise.py [corner] [temp]  -> ota_noise_<corner>_<temp>.json"""
import os, sys, json, subprocess, tempfile, re, numpy as np
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, os.path.join(HERE, '..', '..', '..', 'common')); import mylib
corner = sys.argv[1] if len(sys.argv) > 1 else 'tt'; temp = float(sys.argv[2]) if len(sys.argv) > 2 else 27.0
core = open(os.path.join(HERE, '..', 'ota_core_sch.spice')).read()
def _split(m):   # models are binned for w <= 16 um per device: use multiplier m (same as common/amp_core.py)
    import math; w = float(m.group(2)); k = math.ceil(w / 16); return f"{m.group(1)}w={w / k:g} l={m.group(3)} m={k}"
core = re.sub(r'(sky130_fd_pr__\w+ )w=([\d.]+) l=([\d.]+)', _split, core)
def ng(body, tag):
    d = tempfile.mkdtemp(); p = os.path.join(d, 'n.cir')
    open(p, 'w').write(f"* {tag}\n" + mylib.lib(corner) + f".temp {temp}\n" + core + body + "\n.end\n")
    return subprocess.run(['ngspice', '-b', p], capture_output=True, text=True, cwd=d).stdout
def dc(vg):
    o = ng(f"Vdda vdda 0 3.3\nVen en 0 3.3\nVenb enb 0 0\nVg g 0 {vg}\nXo vdda 0 g out en enb ota_core\n.control\nop\nprint v(out)\n.endc", 'dc')
    return float(re.search(r'v\(out\)\s*=\s*([-\d.e+]+)', o).group(1))
lo, hi = 0.5, 2.8; vcm_t = 1.65
for _ in range(60):
    m = (lo + hi) / 2; (lo, hi) = (m, hi) if dc(m) > vcm_t else (lo, m)
vg = (lo + hi) / 2; vo = dc(vg)
d = tempfile.mkdtemp(); p = os.path.join(d, 'n.cir')
open(p, 'w').write("* noise\n" + mylib.lib(corner) + f".temp {temp}\n" + core + f"Vdda vdda 0 3.3\nVen en 0 3.3\nVenb enb 0 0\nVg g 0 {vg} ac 1\nXo vdda 0 g out en enb ota_core\n.control\nnoise v(out) Vg dec 20 1 5e5 1\nsetplot noise1\nwrdata spec.txt inoise_spectrum onoise_spectrum\nac dec 20 1 5e5\nwrdata gain.txt abs(v(out))\n.endc\n.end\n")
subprocess.run(['ngspice', '-b', p], capture_output=True, text=True, cwd=d)
sp = np.loadtxt(os.path.join(d, 'spec.txt')); f = sp[:, 0]; inn = sp[:, 1] ** 2   # ngspice gives V/rtHz; squared = V^2/Hz, input-referred
g = np.loadtxt(os.path.join(d, 'gain.txt'))[:, 1]
def integ(f0, f1):
    m = (f >= f0) & (f <= f1); return float(np.sqrt(np.trapezoid(inn[m], f[m])))
r = {'corner': corner, 'temp': temp, 'vg_trip_V': vg, 'vout_V': vo, 'dc_gain_V_per_V': float(g[0]),
     'in_density_nV_rtHz': {str(k): float(np.sqrt(inn[np.argmin(abs(f - k))]) * 1e9) for k in (1, 10, 100, 1e3, 1e4, 1e5)},
     'vrms_1Hz_4kHz_uV': integ(1, 4e3) * 1e6, 'vrms_1Hz_512kHz_uV': integ(1, 5.12e5) * 1e6,
     'signal_rms_0p4V_sine_uV': 0.4 / 2**.5 * 1e6, 'snr_limit_1Hz_4kHz_dB': 20 * np.log10(0.4 / 2**.5 / integ(1, 4e3))}
print(json.dumps(r, indent=1)); json.dump(r, open(os.path.join(HERE, f'ota_noise_{corner}_{int(temp)}.json'), 'w'), indent=1)
