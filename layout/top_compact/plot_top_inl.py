"""INL/DNL plot + summary from tb_top_inl.py results (same analysis as dsm1/sim/inl_analyze.py).  usage: plot_top_inl.py [corner]"""
import sys, os, json, glob, numpy as np, matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
H = os.path.dirname(os.path.abspath(__file__)); corner = sys.argv[1] if len(sys.argv) > 1 else 'tt'
d = sorted([json.load(open(f)) for f in glob.glob(os.path.join(H, 'results', f'inl_top_pexp_{corner}_level_*.json'))], key=lambda r: r['k'])
x = np.array([r['vin'] for r in d]); MEAS = d[0]['meas_cycles']; code = 1024*np.array([r['ones_density'] for r in d]); LSB = 1.6/1024; res_lsb = 1024 / MEAS
b, a = np.polyfit(x, code, 1); fit = a + b*x; inl = code - fit; ep = code[0] + (code[-1]-code[0])*(x-x[0])/(x[-1]-x[0]); inl_ep = code - ep
mean_step = (code[-1]-code[0])/(len(x)-1); dnl = np.diff(code)/mean_step - 1; ideal = 1024/1.6
res = dict(points=len(x), meas_cycles=MEAS, vin_range_V=[float(x[0]), float(x[-1])], slope_codes_per_V=float(b), ideal_slope=ideal, gain_error_pct=float(100*(abs(b)/ideal-1)), offset_LSB10=float(a-512),
           inl_lsq_max_LSB=float(np.abs(inl).max()), inl_lsq_pp_LSB=float(inl.max()-inl.min()), inl_endpoint_max_LSB=float(np.abs(inl_ep).max()), dnl_step_max_LSB=float(np.abs(dnl).max()), dnl_step_size_LSB=float(mean_step), measurement_resolution_LSB=res_lsb,
           integrator_out_V=[min(r['out_min'] for r in d), max(r['out_max'] for r in d)])
json.dump(res, open(os.path.join(H, 'results', f'inl_top_pexp_{corner}_summary.json'), 'w'), indent=1); print(json.dumps(res))
fig, ax = plt.subplots(3, 1, figsize=(9, 9), sharex=True)
ax[0].plot(x, code, 'o-', ms=3); ax[0].plot(x, fit, 'k--', lw=.8, label='least-squares line'); ax[0].set_ylabel('output code (10-bit scale)'); ax[0].legend(); ax[0].set_title(f'DC transfer, post-layout modulator (extracted, pruned wiring C; real clock generator and comparator; {corner})', fontsize=9)
ax[1].axhspan(-res_lsb/2, res_lsb/2, color='0.9', label=f'about +/-{res_lsb/2:g} LSB measurement resolution'); ax[1].plot(x, inl, 'o-', ms=3, label='vs least-squares line'); ax[1].plot(x, inl_ep, 's--', ms=3, lw=.7, label='vs end-point line'); ax[1].set_ylabel('INL (LSB10)'); ax[1].legend(fontsize=8, loc='lower left')
ax[2].axhspan(-1/mean_step, 1/mean_step, color='0.9'); ax[2].bar((x[:-1]+x[1:])/2, dnl, width=0.06, color='C2'); ax[2].set_ylabel('step DNL (LSB, %.0f-LSB steps)' % mean_step); ax[2].set_xlabel('DC input relative to vcm (V)')
for a_ in ax: a_.grid(alpha=.3)
fig.tight_layout(); fig.savefig(os.path.join(H, 'results', f'inl_dnl_top_pexp_{corner}.png'), dpi=120)
