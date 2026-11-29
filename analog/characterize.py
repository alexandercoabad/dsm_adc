"""Block-level characterisation of the modulator sub-blocks (schematic level, ngspice, Sky130 g5v0d10v5, 3.3 V).  usage: python3 characterize.py ota|integrator|comparator|vcm [tt|ss|ff]
 ota        : inverter OTA core (layout/ota/ota_core_sch.spice): bias point, open-loop DC gain, GBW / phase margin with the SC feedback factor, input noise, output swing, current
 integrator : SC integrator (Cs 2 pF / Ci 4 pF, real TGs and OTA, ideal non-overlapping phases): per-cycle step vs ideal Cs/Ci, settling of phase 2
 comparator : StrongARM + SR latch: transient waveform, decision delay vs overdrive, kickback on the inputs
 vcm        : self-biased replica (layout/vcm): vcm vs supply and corner
Results: ../results/analog/block_<name>.json (+ png)."""
import sys, os, json, re, numpy as np
H = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, H); sys.path.insert(0, os.path.join(H, '..', 'common'))
import simlib, cells, amp_core
OUT = os.path.join(H, '..', 'results', 'analog'); os.makedirs(OUT, exist_ok=True)
CORN = {'tt': (27, 3.3), 'ss': (125, 3.0), 'ff': (-40, 3.6)}
OTA_F = os.path.join(OUT, '_ota_core.spice')
open(OTA_F, 'w').write(".subckt ota_core vdda gnd g out en enb\n" + amp_core.mos('hp', 'p', 'vcp', 'enb', 'vdda', 'vdda', amp_core.HDR_W, 0.5) + amp_core.mos('p', 'p', 'out', 'g', 'vcp', 'vcp', amp_core.WP, amp_core.L) + amp_core.mos('n', 'n', 'out', 'g', 'vcn', 'gnd', amp_core.WN, amp_core.L) + amp_core.mos('hn', 'n', 'vcn', 'en', 'gnd', 'gnd', amp_core.FTR_W, 0.5) + ".ends\n")   # same generator as common/amp_core.py netlist (devices split to <= 16 um fingers)
OTA = os.path.abspath(OTA_F); VCM = os.path.abspath(os.path.join(H, '..', 'layout', 'vcm', 'vcm_replica_sch.spice'))
if not os.path.exists(VCM):
    import glob; VCM = glob.glob(os.path.abspath(os.path.join(H, '..', 'layout', 'vcm', '*sch*.spice')))[0]
def ota_bias(corner, temp, vdd):
    """DC sweep of vg: returns vg where out = vdd/2... the loop sets out near vcm (replica); use the replica value: vg = out (self-biased)."""
    b = f".include {OTA}\nVdda vdda 0 {vdd}\nVen en 0 {vdd}\nVenb enb 0 0\nVg g 0 0\nXo vdda 0 g out en enb ota_core\n.control\ndc Vg 0 {vdd} 0.002\nwrdata OUT v(out) i(Vdda)\n.endc\n"
    a, _ = simlib.run(b, corner, temp, tag='otadc'); vg = a[:, 0]; vo = a[:, 1]; idd = -a[:, 3]
    k = np.argmin(np.abs(vo - vg)); gain = np.gradient(vo, vg)
    return vg, vo, idd, gain, k
def ota(corner):
    temp, vdd = CORN[corner]; vg, vo, idd, gain, k = ota_bias(corner, temp, vdd)
    # self-biased point: out == g (the replica / leak sets this)
    vb = float(vg[k]); r = dict(corner=corner, temp=temp, vdd=vdd, vg_bias_V=round(vb, 3), idd_bias_uA=round(float(idd[k]) * 1e6, 1), dc_gain_VV=round(float(gain[k]), 1), dc_gain_dB=round(20 * np.log10(abs(float(gain[k]))), 1))
    hi = np.where(np.abs(gain) > abs(gain[k]) / 2)[0]; r['linear_input_range_V'] = [round(float(vg[hi[0]]), 3), round(float(vg[hi[-1]]), 3)]
    r['out_at_half_gain_V'] = [round(float(vo[hi[-1]]), 3), round(float(vo[hi[0]]), 3)]
    CL = 1.5e-12; beta = 4 / 6                                            # SC integrator phase 2: Cs in series with Ci -> load; feedback factor Ci/(Ci+Cs)
    # fine bias for AC: out = vcm_target (vb is where out=g); bias g at vb with high resolution then ac
    b = f".include {OTA}\nVdda vdda 0 {vdd}\nVen en 0 {vdd}\nVenb enb 0 0\nVg g 0 dc {vb:.5f} ac 1\nXo vdda 0 g out en enb ota_core\nCL out 0 {CL}\n.control\nac dec 30 10 3e9\nwrdata OUT v(out)\nnoise v(out) Vg dec 20 1 1e8\nsetplot noise1\nwrdata OUTN inoise_spectrum onoise_spectrum\n.endc\n"
    # run AC and noise separately (one wrdata file per call)
    ba = b.split('noise v(out)')[0] + '.endc\n'; a, _ = simlib.run(ba, corner, temp, tag='otaac'); f = a[:, 0]; H_ = a[:, 1] + 1j * a[:, 2]
    mag = np.abs(H_); ph = np.unwrap(np.angle(H_)) * 180 / np.pi
    r['ac_dc_gain_dB'] = round(float(20 * np.log10(mag[0])), 1)
    f3 = f[np.where(mag < mag[0] / np.sqrt(2))[0][0]]; r['f3dB_kHz'] = round(float(f3 / 1e3), 1)
    def ugf(m): i = np.where(m < 1)[0]; return None if not len(i) else float(np.exp(np.interp(0, [np.log(m[i[0]]), np.log(m[i[0] - 1])], [np.log(f[i[0]]), np.log(f[i[0] - 1])])))
    fu = ugf(mag); r['open_loop_unity_gain_MHz'] = round(fu / 1e6, 2); pm_ol = 180 - (ph[0] - float(np.interp(np.log(fu), np.log(f), ph)))
    r['phase_margin_beta1_deg'] = round(pm_ol, 1)
    fl = ugf(mag * beta); r['loop_unity_gain_MHz_beta0.667'] = round(fl / 1e6, 2); r['phase_margin_beta0.667_deg'] = round(180 - (ph[0] - float(np.interp(np.log(fl), np.log(f), ph))), 1)
    r['CL_F'] = CL
    bn = f".include {OTA}\nVdda vdda 0 {vdd}\nVen en 0 {vdd}\nVenb enb 0 0\nVg g 0 dc {vb:.5f} ac 1\nXo vdda 0 g out en enb ota_core\nCL out 0 {CL}\n.control\nnoise v(out) Vg dec 20 1 1e8\nsetplot noise1\nwrdata OUT inoise_spectrum\n.endc\n"
    try:
        n, _ = simlib.run(bn, corner, temp, tag='otanoise'); fn = n[:, 0]; inn = n[:, 1]
        r['input_noise_nV_rtHz'] = {f'{x:g}Hz': round(float(np.interp(x, fn, inn)) * 1e9, 1) for x in (100, 1e3, 1e4, 1e5)}
        m = fn <= 4e3; r['input_noise_4kHz_band_uVrms'] = round(float(np.sqrt(np.trapezoid(inn[m] ** 2, fn[m]))) * 1e6, 2)
    except Exception as e: r['noise_error'] = str(e)[-200:]
    # DC transfer + AC plot
    import matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
    fig, ax = plt.subplots(1, 3, figsize=(15, 4))
    ax[0].plot(vg, vo); ax[0].plot(vg, vg, 'k:', lw=.7); ax[0].set(xlabel='vg (V)', ylabel='out (V)', title=f'OTA DC transfer {corner}'); ax[0].grid(alpha=.3)
    ax[1].semilogx(f, 20 * np.log10(mag)); ax[1].semilogx(f, 20 * np.log10(mag * beta), '--'); ax[1].axhline(0, color='k', lw=.5); ax[1].set(xlabel='f (Hz)', ylabel='dB', title='open loop gain (solid), x beta=2/3 (dashed)'); ax[1].grid(alpha=.3, which='both')
    ax[2].semilogx(f, ph); ax[2].set(xlabel='f (Hz)', ylabel='deg', title='phase'); ax[2].grid(alpha=.3, which='both')
    fig.tight_layout(); fig.savefig(os.path.join(OUT, f'block_ota_{corner}.png'), dpi=120); return r
def integrator(corner):
    temp, vdd = CORN[corner]; T = 1 / 1.024e6; vcm = None
    vg, vo, idd, gain, k = ota_bias(corner, temp, vdd); vcm = float(vg[k])
    res = dict(corner=corner, temp=temp, vdd=vdd, vcm_V=round(vcm, 3), steps=[])
    for d in (-0.4, -0.2, -0.05, 0.05, 0.2, 0.4):
        # phases (fractions of T): phi1a 0.02-0.44 (top plate to vcm), phi1 0.02-0.47 (bottom plate to vin), phi2 0.52-0.97 (top plate to g, bottom plate to vcm)
        def ph(a, b): return f"PULSE(0 {vdd} {a*T:.6g} 1n 1n {(b-a)*T-1e-9:.6g} {T:.6g})"
        def phb(a, b): return f"PULSE({vdd} 0 {a*T:.6g} 1n 1n {(b-a)*T-1e-9:.6g} {T:.6g})"
        n = f".include {OTA}\nVdda vdda 0 {vdd}\nVen en 0 {vdd}\nVenb enb 0 0\nVvcm vcm 0 {vcm}\nVin vin 0 {vcm + d}\n"
        n += f"Vp1 p1 0 {ph(.02, .47)}\nVp1b p1b 0 {phb(.02, .47)}\nVp1a p1a 0 {ph(.02, .44)}\nVp1ab p1ab 0 {phb(.02, .44)}\nVp2 p2 0 {ph(.52, .97)}\nVp2b p2b 0 {phb(.52, .97)}\n"
        amp_core.TG_WN, amp_core.TG_WP = 8.0, 24.0
        n += amp_core.tg('s1', 'vin', 'cb', 'p1', 'p1b') + amp_core.tg('s2', 'cb', 'vcm', 'p2', 'p2b') + amp_core.tg('t1', 'ct', 'vcm', 'p1a', 'p1ab') + amp_core.tg('t2', 'ct', 'g', 'p2', 'p2b')
        n += "Cs ct cb 2p\nCi g out 4p\nXo vdda 0 g out en enb ota_core\nRleak out g 1e10\nCpar ct 0 30f\nCl out 0 100f\n"
        n += f".ic v(out)={vcm} v(g)={vcm}\n.options reltol=1e-4 vntol=1e-7\n.control\ntran {T/100:.6g} {6*T:.6g} uic\nwrdata OUT v(out) v(g)\n.endc\n"
        a, _ = simlib.run(n, corner, temp, tag='integ'); t = a[:, 0]; o = a[:, 1]
        end = [float(np.interp((c + 1.0 - 0.02) * T, t, o)) for c in range(5)]; steps = np.diff([float(np.interp(0.5 * T, t, o))] + end[:-1])
        ideal = (2 / 4) * d                                                                    # non-inverting per cycle: top plate sampled at vcm, bottom plate vin -> vcm
        sw = [float(np.interp((c + 0.97) * T, t, o)) - float(np.interp((c + 0.53) * T, t, o)) for c in range(1, 4)]
        # settling: error between value at 1/2 and end of phi2
        tau_ok = []
        for c in range(1, 4):
            m = (t > (c + 0.52) * T) & (t < (c + 0.97) * T); y = o[m]; yf = y[-1]; y0 = y[0]
            if abs(yf - y0) > 1e-4:
                ts = t[m]; e = np.abs(y - yf) / abs(yf - y0); i = np.where(e < 0.01)[0]; tau_ok.append(float(ts[i[0]] - ts[0]) if len(i) else float('nan'))
        res['steps'].append(dict(d_V=d, ideal_step_mV=round(ideal * 1e3, 2), measured_step_mV=round(float(np.mean(steps[1:4])) * 1e3, 2), gain_error_pct=round(100 * (float(np.mean(steps[1:4])) / ideal - 1), 2), settle_1pct_ns=round(float(np.nanmean(tau_ok)) * 1e9, 1) if tau_ok else None))
        if d == 0.2:
            import matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
            fig, ax = plt.subplots(2, 1, figsize=(10, 6), sharex=True); ax[0].plot(t * 1e6, o); ax[0].set(ylabel='out (V)', title=f'SC integrator, d = +0.2 V per cycle, {corner}'); ax[1].plot(t * 1e6, a[:, 3]); ax[1].set(ylabel='g (V)', xlabel='time (us)')
            for x in ax: x.grid(alpha=.3)
            fig.tight_layout(); fig.savefig(os.path.join(OUT, f'block_integrator_{corner}.png'), dpi=120)
    S = {x['d_V']: x['measured_step_mV'] for x in res['steps']}
    res['summary'] = [dict(d_V=a, gain_error_pct=round(100 * ((S[a] - S[-a]) / (2 * 0.5 * a * 1e3) - 1), 2), offset_per_cycle_mV=round((S[a] + S[-a]) / 2, 2)) for a in (0.05, 0.2, 0.4)]
    return res
def comparator(corner, RS=1e-3):
    temp, vdd = CORN[corner]; T = 1 / 1.024e6; vcm = 1.624 * vdd / 3.3; res = dict(corner=corner, temp=temp, vdd=vdd, delay=[]); import matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
    fig, ax = plt.subplots(1, 2, figsize=(13, 4.5))
    for dv in (0.001, 0.003, 0.01, 0.03, 0.1, 0.3):
        dvs = [dv, -dv, dv, -dv]; pw = "PWL(" + " ".join(f"{k*T:.6g} {vcm+d:.6f} {(k+1)*T-1e-9:.6g} {vcm+d:.6f}" for k, d in enumerate(dvs)) + ")"
        net = f"Vdda vdda 0 {vdd}\nVclk clk 0 PULSE(0 {vdd} {0.10*T:.6g} 2n 2n {0.40*T:.6g} {T:.6g})\nVinp inpx 0 {pw}\nRs inpx inp {RS}\nVinn inn 0 {vcm}\n"
        net += cells.strongarm('c', 'inp', 'inn', 'clk', 'q', 'qb') + "Cq q 0 50f\nCqb qb 0 50f\n"
        net += f".options reltol=1e-4 vntol=1e-7\n.control\ntran 0.2n {5*T:.6g}\nwrdata OUT v(q) v(qb) v(inp) i(Vdda)\n.endc\n"
        a, _ = simlib.run(net, corner, temp, tag='compd'); t, q, qb, inp, idd = a[:, 0], a[:, 1], a[:, 3], a[:, 5], -a[:, 7]
        dl = []
        for k in (1, 2, 3):
            tc = (k + 0.10) * T; m = (t > tc) & (t < tc + 0.4 * T); tgt = dvs[k] > 0; hit = np.where((q[m] > vdd / 2) == tgt)[0]; dl.append(float(t[m][hit[0]] - tc) if len(hit) else float('nan'))
        # kickback: deviation of the input node from its DC value during evaluation (1 kohm source)
        kb = max(float(np.max(np.abs(inp[(t > (k + 0.10) * T) & (t < (k + 0.5) * T)] - (vcm + dvs[k])))) for k in (1, 2, 3))
        res['delay'].append(dict(overdrive_mV=dv * 1e3, decision_delay_ns=round(float(np.nanmax(dl)) * 1e9, 2), kickback_peak_mV=round(kb * 1e3, 2), iavg_uA=round(float(idd[t > T].mean()) * 1e6, 1)))
        if dv in (0.003, 0.03):
            m = (t > 1.0 * T) & (t < 3.0 * T); ax[0].plot((t[m] - T) * 1e6, q[m] + (0 if dv == 0.003 else 3.6), label=f'q, overdrive {dv*1e3:g} mV (offset)')
    m = (t > 1.0 * T) & (t < 3.0 * T); ax[0].plot((t[m] - T) * 1e6, np.interp(t[m], t, a[:, 0] * 0) + 0, alpha=0)
    ax[0].set(xlabel='time (us)', ylabel='V', title=f'comparator q, alternating sign, {corner}'); ax[0].legend(fontsize=8); ax[0].grid(alpha=.3)
    ax[1].loglog([x['overdrive_mV'] for x in res['delay']], [x['decision_delay_ns'] for x in res['delay']], 'o-'); ax[1].set(xlabel='overdrive (mV)', ylabel='decision delay (ns)', title='delay vs overdrive'); ax[1].grid(alpha=.3, which='both')
    fig.tight_layout(); fig.savefig(os.path.join(OUT, f'block_comparator_{corner}.png'), dpi=120)
    # source-impedance sensitivity: are four alternating decisions of +/-dv correct?  (Rs on the + input only, kick-back of the input pair's drain edges through Rs)
    res['source_resistance_test'] = {}
    for rs in (1e-3, 100, 300, 1e3, 3e3):
        row = {}
        for dv in (0.003, 0.01, 0.03):
            dvs = [dv, -dv, dv, -dv, dv, -dv]; pw = "PWL(" + " ".join(f"{k*T:.6g} {vcm+d:.6f} {(k+1)*T-1e-9:.6g} {vcm+d:.6f}" for k, d in enumerate(dvs)) + ")"
            net = f"Vdda vdda 0 {vdd}\nVclk clk 0 PULSE(0 {vdd} {0.10*T:.6g} 2n 2n {0.40*T:.6g} {T:.6g})\nVinp inpx 0 {pw}\nRs inpx inp {rs}\nVinn inn 0 {vcm}\n"
            net += cells.strongarm('c', 'inp', 'inn', 'clk', 'q', 'qb') + "Cq q 0 50f\nCqb qb 0 50f\n.options reltol=1e-4 vntol=1e-7\n.control\ntran 0.5n %g\nwrdata OUT v(q)\n.endc\n" % (7 * T)
            a, _ = simlib.run(net, corner, temp, tag='compr'); bits = [float(np.interp((k + 0.45) * T, a[:, 0], a[:, 1])) > vdd / 2 for k in range(6)]
            row[f'{dv*1e3:g}mV'] = f"{sum(b == (d > 0) for b, d in zip(bits, dvs))}/6 correct"
        res['source_resistance_test'][f'{rs:g} ohm' if rs > 1 else '0 ohm'] = row
    return res
def vcm(corner):
    temp, vdd0 = CORN[corner]; res = dict(corner=corner, temp=temp, points=[])
    for vdd in (3.0, 3.3, 3.6):
        b = f".include {VCM}\nVdda vdda 0 {vdd}\nVen en 0 {vdd}\nVenb enb 0 0\nXv vcm vdda 0 en enb vcm_replica\n.control\nop\nwrdata OUT v(vcm) i(Vdda)\n.endc\n"
        a, _ = simlib.run(b, corner, temp, tag='vcm'); a = np.atleast_2d(a); res['points'].append(dict(vdd=vdd, vcm_V=round(float(a[0, 1]), 4), ratio=round(float(a[0, 1]) / vdd, 4), idd_uA=round(-float(a[0, 3]) * 1e6, 1)))
    p = res['points']; res['line_regulation_mV_per_V'] = round((p[-1]['vcm_V'] - p[0]['vcm_V']) / (p[-1]['vdd'] - p[0]['vdd']) * 1e3, 1); return res
if __name__ == '__main__':
    blk = sys.argv[1]; cs = sys.argv[2:] or ['tt', 'ss', 'ff']; fn = dict(ota=ota, integrator=integrator, comparator=comparator, vcm=vcm)[blk]; rs = []
    for c in cs:
        r = fn(c); rs.append(r); print(json.dumps(r)); sys.stdout.flush()
    open(os.path.join(OUT, f'block_{blk}.json'), 'w').write(json.dumps(rs, indent=1))
