"""Generate xschem schematics (.sch/.sym) of the tile from the verified SPICE netlists.
Connectivity is by net labels (lab_pin) on every device pin, so it is exactly the netlist; placement is a plain grid.
usage: python3 gen_xschem.py BLOCKS_DIR TILE_SCH_SPICE OUT_DIR"""
import os, re, sys, math, shutil
BLK, TOPSP, OUT = sys.argv[1:4]
os.makedirs(OUT, exist_ok=True)
HDR = 'v {xschem version=3.4.8RC file_version=1.3}\nG {}\nK {}\nV {}\nS {}\nE {}\n'
NEXPR = ('ad="expr(\'int((@nf + 1)/2) * @W / @nf * 0.29\')" pd="expr(\'2*int((@nf + 1)/2) * (@W / @nf + 0.29)\')" '
         'as="expr(\'int((@nf + 2)/2) * @W / @nf * 0.29\')" ps="expr(\'2*int((@nf + 2)/2) * (@W / @nf + 0.29)\')" '
         'nrd="expr(\'0.29 / @W \')" nrs="expr(\'0.29 / @W \')"')

def parse_subckts(path):
    """-> {name: (ports, [lines])} for every .subckt in the file (continuation lines not used in these netlists)"""
    d = {}; cur = None
    for ln in open(path):
        ln = ln.rstrip('\n')
        if ln.startswith('.subckt'):
            t = ln.split(); cur = (t[1], t[2:], []); d[t[1]] = cur
        elif ln.startswith('.ends'): cur = None
        elif cur is not None and ln.strip() and not ln.startswith('*'): cur[2].append(ln)
    return {k: (v[1], v[2]) for k, v in d.items()}

def sym_text(name, ports, extra=''):
    L = math.ceil(len(ports) / 2); R = len(ports) - L; rows = max(L, 1)
    W = 160; top = -(rows - 1) * 10; H = (rows - 1) * 10 + 40
    pos = {}
    for i, p in enumerate(ports):
        if i < L: pos[p] = (-W - 20, top + 20 * i, 'l')
        else: pos[p] = (W + 20, top + 20 * (i - L), 'r')
    s = HDR.replace('K {}', 'K {type=subcircuit\nformat="@name @pinlist @symname"\ntemplate="name=x1"' + extra + '\n}')
    s += f'L 4 {-W} {-H} {W} {-H} {{}}\nL 4 {-W} {H} {W} {H} {{}}\nL 4 {-W} {-H} {-W} {H} {{}}\nL 4 {W} {-H} {W} {H} {{}}\n'
    for p in ports:
        x, y, side = pos[p]; x0 = -W if side == 'l' else W
        s += f'L 4 {min(x, x0)} {y} {max(x, x0)} {y} {{}}\n'
    for p in ports:
        x, y, side = pos[p]; s += f'B 5 {x-2.5} {y-2.5} {x+2.5} {y+2.5} {{name={p} dir=inout}}\n'
    for p in ports:
        x, y, side = pos[p]
        s += f'T {{{p}}} {x+25 if side=="l" else x-25} {y-4} 0 {0 if side=="l" else 1} 0.2 0.2 {{}}\n'
    s += f'T {{{name}}} 0 {-H-10} 0 2 0.3 0.3 {{}}\nT {{@name}} {W} {-H-30} 0 1 0.2 0.2 {{}}\n'
    return s, pos, (W, H)

class Sch:
    def __init__(self): self.b = []; self.n = 0; self.items = []
    def pin(self, x, y, side, net):          # wire stub + label flag; side 'l' = flag points left
        dx = -30 if side == 'l' else 30
        self.b.append(f'N {x} {y} {x+dx} {y} {{lab={net}}}\n')
        self.n += 1
        self.b.append('C {devices/lab_pin.sym} %g %g 0 %d {name=p%d sig_type=std_logic lab=%s}\n' % (x + dx, y, 0 if side == 'l' else 1, self.n, net))
        self.items.append((x, y, net))
    def port(self, x, y, net, d='iopin'):
        self.n += 1
        self.b.append('C {devices/%s.sym} %g %g 0 0 {name=p%d lab=%s}\n' % (d, x, y, self.n, net))
    def text(self): return HDR + ''.join(self.b)

def num(t): return t.split('=')[1]

def block_sch(name, ports, lines):
    sc = Sch(); sc.b.append('T {%s - generated from %s_sch.spice (nets connected by labels)} -300 -150 0 0 0.4 0.4 {}\n' % (name, name))
    for i, p in enumerate(ports): sc.port(-300, i * 30, p)
    nd = [l for l in lines]; col = 0; row = 0; X0, DX, DY, PER = 0, 300, 140, 7
    devs = []
    for i, ln in enumerate(nd):
        t = ln.split(); inst = t[0]; assert inst[0] == 'X', ln
        k = [j for j, w in enumerate(t) if w.startswith('sky130_fd_pr__')][0]; model = t[k][len('sky130_fd_pr__'):]
        nodes = t[1:k]; par = dict(w.split('=') for w in t[k + 1:])
        x = X0 + (i // PER) * DX; y = (i % PER) * DY
        if model.startswith('cap_mim'):
            assert len(nodes) == 2
            sc.b.append('C {sky130_fd_pr/%s.sym} %g %g 0 0 {name=%s model=%s W=%s L=%s MF=1 spiceprefix=X}\n' % (model, x, y, inst[1:], model, par['w'], par['l']))
            sc.pin(x, y - 30, 'l', nodes[0]); sc.pin(x, y + 30, 'l', nodes[1])
        else:
            assert len(nodes) == 4 and model in ('nfet_g5v0d10v5', 'pfet_g5v0d10v5'), ln
            nf = par.get('nf', '1')
            sc.b.append('C {sky130_fd_pr/%s.sym} %g %g 0 0 {name=%s L=%s W=%s nf=%s mult=1 %s sa=0 sb=0 sd=0 model=%s spiceprefix=X}\n'
                        % (model, x, y, inst[1:], par['l'], par['w'], nf, NEXPR, model))
            D, G, S, B = nodes                                # spice order D G S B; nfet: D top, pfet: D bottom
            top, bot = (D, S) if model.startswith('nfet') else (S, D)
            sc.pin(x + 20, y - 30, 'r', top); sc.pin(x + 20, y + 30, 'r', bot); sc.pin(x - 20, y, 'l', G); sc.pin(x + 20, y, 'r', B)
        devs.append((inst, model, tuple(nodes), tuple(sorted(par.items()))))
    return sc, devs

def write(fn, txt): open(os.path.join(OUT, fn), 'w').write(txt)

blocks = {}
for f in ['cap_array', 'levelshift', 'ota_core', 'tg_x0p5_mf', 'vcm_replica', 'comp', 'clkgen']:
    for n, v in parse_subckts(os.path.join(BLK, f + '_sch.spice')).items(): blocks[n] = (f, v)
for name, (f, (ports, lines)) in blocks.items():
    sc, _ = block_sch(name, ports, lines)
    write(name + '.sch', sc.text()); write(name + '.sym', sym_text(name, ports)[0])

# ---- decimator symbol (gate level netlist not drawn: it is the 50-subckt, 4296-line standard-cell netlist in dec_stdcells.spice)
dec = parse_subckts(os.path.join(BLK, 'dec_stdcells.spice')); dports = dec['tt_um_cic2_decimator'][0]
shutil.copy(os.path.join(BLK, 'dec_stdcells.spice'), os.path.join(OUT, 'dec_stdcells.spice'))
write('tt_um_cic2_decimator.sym', sym_text('tt_um_cic2_decimator', dports, '\nspice_sym_def=".include dec_stdcells.spice"')[0])

# ---- top
top = parse_subckts(TOPSP)['tt_um_alexandercoabad_dsm_adc']; tports, tlines = top
syms = {n: sym_text(n, blocks[n][1][0])[1:] if n in blocks else sym_text(n, dports)[1:] for n in list(blocks) + ['tt_um_cic2_decimator']}
sc = Sch(); sc.b.append('T {tt_um_alexandercoabad_dsm_adc - top level (generated from tile_sch.spice, nets connected by labels)} -400 -300 0 0 0.5 0.5 {}\n')
tdirs = {}
for p in tports:
    tdirs[p] = 'ipin' if re.match(r'(ena|rst_n)$', p) else 'opin' if re.match(r'(uo_out|uio_out|uio_oe)', p) else 'iopin'
for i, p in enumerate(tports): sc.port(-400, i * 30, p, tdirs[p])
col = 0; y = -100; X = 600; insts = []
for ln in tlines:
    t = ln.split(); inst, sub = t[0], t[-1]; conn = t[1:-1]
    sub_ports = dports if sub == 'tt_um_cic2_decimator' else blocks[sub][1][0]
    assert len(conn) == len(sub_ports), (inst, len(conn), len(sub_ports))
    pos, (W, H) = syms[sub]
    if y + 2 * H > 1600 and y > -100: col += 1; y = -100
    cy = y + H; x = X + col * 1100
    sc.b.append('C {%s.sym} %g %g 0 0 {name=%s}\n' % (sub, x, cy, inst[1:]))
    for p, net in zip(sub_ports, conn):
        px, py, side = pos[p]; sc.pin(x + px, cy + py, side, net)
    insts.append((inst, sub, tuple(conn))); y = cy + H + 120
write('tt_um_alexandercoabad_dsm_adc.sch', sc.text())
write('tt_um_alexandercoabad_dsm_adc.sym', sym_text('tt_um_alexandercoabad_dsm_adc', tports)[0])
print('blocks', list(blocks), 'top instances', len(insts), 'top ports', len(tports))
