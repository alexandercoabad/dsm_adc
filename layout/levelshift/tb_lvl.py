"""Level-shifter test bench: 1.024 MHz 0..vddh square wave in, delay/levels/current at corners.  usage: tb_lvl.py [netlist.spice] ; corners are swept in main.
Load: 20 fF (wire) + one hd-inverter-ish gate 5 fF.  Hold/setup interaction with the decimator is NOT covered here."""
import sys, os, json, numpy as np
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, os.path.join(HERE, '..', '..', 'common'))
import simlib
def run(netlist, corner, temp, vh, vl, f=1.024e6, cl=25e-15, tr=2e-9):
    T = 1/f
    body = f".include {netlist}\nVh vh 0 {vh}\nVl vl 0 {vl}\nVin in 0 PULSE(0 {vh} 20n {tr} {tr} {T/2-tr} {T})\nXd in out vl 0 lvl_dn\nCl out 0 {cl}\n"
    body += f".options reltol=1e-4 vntol=1e-7\n.control\ntran 0.1n {3*T:.6g}\nwrdata OUT v(in) v(out) i(Vl) i(Vh)\n.endc\n"
    a, _ = simlib.run(body, corner, temp, tag='lvl'); t = a[:, 0]; vi = a[:, 1]; vo = a[:, 3]; il = a[:, 5]
    def edges(x, th, tmin):
        s = x > th; r = np.where(~s[:-1] & s[1:])[0]; fl = np.where(s[:-1] & ~s[1:])[0]
        ip = lambda i: t[i] + (th - x[i])*(t[i+1]-t[i])/(x[i+1]-x[i])
        return [ip(i) for i in r if t[i] > tmin], [ip(i) for i in fl if t[i] > tmin]
    ri, fi = edges(vi, vh/2, T); ro, fo = edges(vo, vl/2, T)
    near = lambda l, x: min(l, key=lambda y: abs(y - x))
    tr_ = near(ro, ri[0]) - ri[0]; tf_ = near(fo, fi[0]) - fi[0]          # signed: negative = output edge before the input reaches vh/2 (trip point is below vh/2)
    m = t > T
    # static current with input low / high (settled part of the cycle)
    ihi = float(-il[(t > T + 0.40*T) & (t < T + 0.50*T)].mean()); ilo = float(-il[(t > T + 0.85*T) & (t < T + 0.98*T)].mean())   # input high / low, settled
    return dict(corner=corner, temp=temp, vh=vh, vl=vl, delay_rise_ns=round(tr_*1e9, 2), delay_fall_ns=round(tf_*1e9, 2),
                vout_hi=round(float(vo[m].max()), 3), vout_lo=round(float(vo[m].min()), 3), vout_max_over_vl=round(float(vo[m].max()) - vl, 3),
                i_vl_inhigh_pA=round(ihi*1e12, 1), i_vl_inlow_pA=round(ilo*1e12, 1), i_peak_uA=round(float(-il[m].min()*1e6), 1) if False else round(float(abs(il[m]).max()*1e6), 2))
if __name__ == '__main__':
    nl = os.path.abspath(sys.argv[1] if len(sys.argv) > 1 else os.path.join(HERE, 'levelshift_sch.spice'))
    out = []
    for c, T_, vh, vl in [('tt', 27, 3.3, 1.8), ('ss', 125, 3.0, 1.62), ('ff', -40, 3.6, 1.98), ('ss', 125, 3.6, 1.62), ('ff', -40, 3.0, 1.98), ('ss', -40, 3.0, 1.62), ('ff', 125, 3.6, 1.98), ('sf', 27, 3.3, 1.8), ('fs', 27, 3.3, 1.8)]:
        r = run(nl, c, T_, vh, vl); out.append(r); print(json.dumps(r))
    if len(sys.argv) <= 1: open(os.path.join(HERE, 'lvl_corners.jsonl'), 'w').write('\n'.join(json.dumps(r) for r in out) + '\n')
