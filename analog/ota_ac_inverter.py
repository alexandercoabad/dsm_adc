"""Open-loop gain / GBW / phase margin / supply current of the tile's self-biased inverter OTA (same devices as the tile: enable header and footer plus the core inverter, 32/128 um, L 2 um, 3.3 V).
Unity-feedback bench (1 GOhm + 1 F), 4 pF load. usage: SKY130PR=<skywater-pdk-libs-sky130_fd_pr> python3 analog/ota_ac_inverter.py   (about 15 s; result saved in results/ota_ac_inverter.txt)"""
import os, sys, numpy as np
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'common')); import simlib, amp_core
def core(inn, out, vdd='vdda'):
    s = amp_core.mos("hp", 'p', 'vcp', '0', vdd, vdd, amp_core.HDR_W, 0.5)
    s += amp_core.mos("p", 'p', out, inn, 'vcp', 'vcp', amp_core.WP, amp_core.L)
    s += amp_core.mos("n", 'n', out, inn, 'vcn', '0', amp_core.WN, amp_core.L)
    s += amp_core.mos("hn", 'n', 'vcn', vdd, '0', '0', amp_core.FTR_W, 0.5)
    return s
def run(corner='tt', temp=27, vdd=3.3, cl=4e-12):
    b = f"Vdda vdda 0 {vdd}\n" + core('inn', 'out') + f"Rfb out inn 1e9\nCfb inn gin 1\nVin gin 0 dc 0 ac 1\nCl out 0 {cl}\n.control\nop\nprint i(Vdda)\nac dec 60 10 2G\nwrdata OUT vdb(out) vp(out)\n.endc\n"
    a, so = simlib.run(b, corner, temp, tag='ota'); p = simlib.parse(so)
    f = a[:, 0]; g = a[:, 1]; ph = np.unwrap(a[:, 3])*180/np.pi; i = np.argmax(g < 0) if (g < 0).any() else len(g)-1
    return dict(gain_dB=round(float(g[0]), 1), gbw_MHz=round(float(f[i]/1e6), 2), pm_deg=round(float(180-abs(ph[0]-ph[i])), 1), Idd_uA=round(-p.get('i(vdda)', 0)*1e6, 1))
if __name__ == '__main__':
    out = []
    for corner, temp, vdd in (('tt', 27, 3.3), ('ss', 125, 3.0), ('ff', -40, 3.6), ('sf', 27, 3.3), ('fs', 27, 3.3)):
        line = f"inverter {corner} {temp} {vdd} {run(corner, temp, vdd)}"; print(line); out.append(line)
    open(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'results', 'ota_ac_inverter.txt'), 'w').write('\n'.join(out) + '\n')
