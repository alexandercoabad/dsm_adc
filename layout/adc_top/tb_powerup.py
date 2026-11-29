"""Power-up order of the two supplies of the level shifter (extracted, lvl_dn): vdda(3.3 V, input swing) and vddl (1.8 V rail) ramped 1 us each, in both orders and
simultaneously, with a 1 MHz input that follows vdda.  Reports the peak output voltage, the peak supply currents, and the output after both rails are up.
Pass: output never above vddl + 0.1 V (nor above 1.98 V), no supply current beyond 5 mA, final level right.   usage: SKY130PR=<model clone> python3 tb_powerup.py"""
import os, sys, json, numpy as np
H = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, os.path.join(H, '..', '..', 'common'))
import simlib
LS = os.path.abspath(os.path.join(H, '..', 'levelshift', 'pex', 'lvl_pex_wrap.spice'))
def run(corner, temp, vh, vl, order):
    th = {'vdda_first': 1e-6, 'vddl_first': 6e-6, 'together': 1e-6}[order]; tl = {'vdda_first': 6e-6, 'vddl_first': 1e-6, 'together': 1e-6}[order]
    body = f""".include "{os.environ["SKY130PR"]}/cells/pfet_01v8_hvt/sky130_fd_pr__pfet_01v8_hvt__{corner}.corner.spice"
.include "{os.environ["SKY130PR"]}/cells/pfet_01v8_hvt/sky130_fd_pr__pfet_01v8_hvt__mismatch.corner.spice"
.include {LS}
Vh vh 0 PWL(0 0 {th} 0 {th+1e-6} {vh})
Vl vl 0 PWL(0 0 {tl} 0 {tl+1e-6} {vl})
Bin in 0 V=v(vh)*(0.5+0.5*tanh(20*sin(6.2832e6*time)))
Xls in o vl 0 lvl_dn
Cl o 0 50f
.options reltol=1e-4 vntol=1e-7
.control
tran 5n 14u
wrdata OUT v(o) v(vh) v(vl) i(Vh) i(Vl)
.endc
"""
    a, _ = simlib.run(body, corner, temp, tag='pwr'); t = a[:, 0]; o = a[:, 1]; vhh = a[:, 3]; vll = a[:, 5]; ih = -a[:, 7]; il = -a[:, 9]
    over = float(np.max(o - vll)); late = t > 9e-6
    return dict(corner=corner, temp=temp, order=order, peak_out=round(float(o.max()), 3), max_out_minus_vddl=round(over, 3), peak_I_vdda_mA=round(float(np.abs(ih).max() * 1e3), 3),
                peak_I_vddl_mA=round(float(np.abs(il).max() * 1e3), 3), final_high=round(float(o[late].max()), 3), final_low=round(float(o[late].min()), 3))
if __name__ == '__main__':
    res = []
    for corner, temp, vh, vl in [('tt', 27, 3.3, 1.8), ('ss', 125, 3.0, 1.62), ('ff', -40, 3.6, 1.89)]:
        for order in ('vdda_first', 'vddl_first', 'together'):
            r = run(corner, temp, vh, vl, order); res.append(r); print(json.dumps(r)); sys.stdout.flush()
    open(os.path.join(H, 'tb_powerup.jsonl'), 'w').write('\n'.join(json.dumps(r) for r in res) + '\n')
