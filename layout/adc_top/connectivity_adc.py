"""Chip-level connectivity of adc_top.gds: probe the interface pins, group them by metal cluster, compare with the intended nets.
Layers li1-mcon-met1-via1-met2-via2-met3-via3-met4-via4-met5.  run: klayout -b -r conn_adc.py"""
import pya, os, collections
H = os.path.dirname(os.path.abspath(__file__))
GL = {'li1': (67, 20), 'mcon': (67, 44), 'met1': (68, 20), 'via1': (68, 44), 'met2': (69, 20), 'via2': (69, 44), 'met3': (70, 20), 'via3': (70, 44), 'met4': (71, 20), 'via4': (71, 44), 'met5': (72, 20), 'capm': (89, 44)}
ly = pya.Layout(); ly.read(os.path.join(H, 'adc_top.gds')); top = ly.cell('adc_top')
l2n = pya.LayoutToNetlist(pya.RecursiveShapeIterator(ly, top, []))
R = {n: l2n.make_layer(ly.layer(*d), n) for n, d in GL.items()}
V3 = l2n.make_layer('via3_real'); V3.insert(R['via3'] - R['via3'].interacting(R['capm']))
for a, c, b in (('li1', 'mcon', 'met1'), ('met1', 'via1', 'met2'), ('met2', 'via2', 'met3'), ('met3', 'via3_real', 'met4'), ('met4', 'via4', 'met5')):
    cut = V3 if c == 'via3_real' else R[c]
    l2n.connect(R[a]); l2n.connect(R[b]); l2n.connect(cut); l2n.connect(R[a], cut); l2n.connect(cut, R[b])
l2n.extract_netlist()
LSQ = (345.0, 62.0); LSC = (353.5, 125.0); DEC = (374.5, 0.0); LSPIN = {'gnd': 3.3, 'in': 4.0, 'out': 5.4, 'vddl': 6.1}
import os
QX = 321.3
P = {'dsm.q': ('met4', QX, 115.5), 'dsm.qb': ('met4', QX, 105.7), 'dsm.clk': ('met4', 5.25, 137.9), 'dsm.gnd': ('met4', 5.25, 90.3), 'dsm.vdda': ('met4', 5.25, 100.1),
     'dsm.vin': ('met4', 5.25, 70.0), 'dsm.vrp': ('met4', 5.25, 60.2), 'dsm.vrn': ('met4', 5.25, 50.4), 'dsm.vcm': ('met4', 5.25, 40.25), 'dsm.g': ('met4', 160.3, 15.05), 'dsm.out': ('met4', 200.2, 15.05),
     'vddl.pad': ('met4', 436.5, 162.0)}
for tag, o in (('LSq', LSQ), ('LSclk', LSC)):
    for p, dy in LSPIN.items(): P[f'{tag}.{p}'] = ('met2', o[0] - 3.25, o[1] + dy)
for p, x in (('din', 138.46), ('clk', 143.98), ('rst_n', 141.22), ('ena', 146.74)): P[f'dec.{p}'] = ('met4', DEC[0] + x, 111.2)
for i in range(1, 8): P[f'dec.ui_in[{i}]'] = ('met4', DEC[0] + 135.70 - 2.76 * (i - 1), 111.2)
for i in range(8): P[f'dec.uio_in[{i}]'] = ('met4', DEC[0] + 116.38 - 2.76 * i, 111.2)
P['rst_n.pad'] = ('met4', 515.72, 154.0)
for i, (nm, x) in enumerate(sorted({**{f'uo_out[{k}]': 94.30 - 2.76 * k for k in range(8)}, **{f'uio_out[{k}]': 72.22 - 2.76 * k for k in range(3)}}.items(), key=lambda kv: kv[1])):
    P[f'{nm}.pad'] = ('met4', 454.5 + 4.5 * i, (142.0 if i % 2 == 0 else 154.0) - 2.0); P[f'{nm}.pin'] = ('met4', 374.5 + x, 111.2)
P['dec.VPWR'] = ('met4', DEC[0] + 19.08, 80.0); P['dec.VGND'] = ('met4', DEC[0] + 22.38, 80.0)
cl = collections.defaultdict(list)
for name, (ly_, x, y) in P.items():
    n = l2n.probe_net(R[ly_], pya.Point(int(round(x * 1000)), int(round(y * 1000))))
    cl[n.cluster_id if n is not None else f'NONE:{name}'].append(name)
for k, v in sorted(cl.items(), key=lambda kv: -len(kv[1])): print(len(v), sorted(v))
