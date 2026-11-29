"""Row-based generator for small analog/digital cells made of Sky130 g5v0d10v5 transistors (nf=1, guard ring on).  Units: 1 = 5 nm.
NMOS devices sit in a bottom row, PMOS in a top row, with a routing channel between them: every net with 2+ pins gets one metal2 track in the channel,
each pin (S/D strip, gate pad, guard-ring tie) is brought to its track with a metal3 strap.  No maze routing, so it is simple and the area is not minimal.
Pin geometry is read from the PDK generator's own cells (so it follows the PDK), pins sit on stacks li/mcon/M1/via1/M2/via2/M3 like layout/ota."""
import os, re, subprocess, collections, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__))); import magparse as mp

def parse_netlist(text, subst={'0': 'gnd'}):
    devs = []
    for ln in text.splitlines():
        p = ln.split()
        if not p or not p[0].startswith('X'): continue
        d, g, s, b, model = p[1:6]; kv = dict(x.split('=') for x in p[6:])
        kind = 'n' if 'nfet' in model else 'p'
        devs.append(dict(name=p[0], kind=kind, d=subst.get(d, d), g=subst.get(g, g), s=subst.get(s, s), b=subst.get(b, b), w=float(kv['w']), l=float(kv['l'])))
    return devs

def gen_cells(devs, build, magic, env):
    """one PDK pcell per distinct (kind, w, l); returns {(kind,w,l): cell name}"""
    keys = sorted({(d['kind'], d['w'], d['l']) for d in devs})
    tcl = ['proc mk {tag fet args} {', '  cellname create top_$tag; load top_$tag; box 0 0 0 0', '  eval magic::gencell sky130::$fet inst_$tag $args', '  save top_$tag',
           '  set child [lindex [cellname list children top_$tag] 0]', '  if {$child ne ""} { load $child; save $child }', '  puts "PCELL $tag $child"', '}',
           'mk warm sky130_fd_pr__nfet_g5v0d10v5 w 2.0 l 0.5 nf 1 guard 1']
    for i, (k, w, l) in enumerate(keys):
        tcl.append(f'mk k{i} sky130_fd_pr__{"nfet" if k=="n" else "pfet"}_g5v0d10v5 w {w} l {l} nf 1 guard 1')
    tcl.append('quit -noprompt')
    open(f'{build}/gen.tcl', 'w').write('\n'.join(tcl) + '\n')
    r = subprocess.run(f'cd {build} && timeout 300 {magic} gen.tcl < /dev/null', shell=True, capture_output=True, text=True, env=env).stdout
    names = dict(re.findall(r'PCELL (k\d+) (\S+)', r))
    return {k: names[f'k{i}'] for i, k in enumerate(keys)}

def pin_info(build, cell, kind):
    d = mp.parse(f'{build}/{cell}.mag'); L = d['layers']
    dc = [k for k in L if k.endswith('diffc') and 'subdiff' not in k][0]
    xs = sorted((r[0] + r[2]) // 2 for r in L[dc]); ys = (min(r[1] for r in L[dc]), max(r[3] for r in L[dc]))
    ring = [k for k in L if 'subdiffcont' in k][0]; rr = mp.bbox({ring: L[ring]})
    pc = L['polycont']; yg = max((r[1] + r[3]) // 2 for r in pc)
    bb = mp.bbox({k: v for k, v in L.items() if k != 'checkpaint'})
    # the cell bbox record ('<< checkpaint >>' rect) is the box used for the 'use' line
    cp = d['layers'].get('checkpaint', [None])[0]
    return dict(xd=xs[0], xs=xs[-1], ys=ys, rr=rr, yg=yg, cp=cp)

def build(devs, order_n, order_p, build_dir, magic, env, cellname, gap=300, gap_p=760, trk_pitch=140, ports=()):
    """tries x offsets of the PMOS row so that no metal3 strap of the NMOS row lines up with one of the PMOS row (they share the channel); keeps the best"""
    cells = gen_cells(devs, build_dir, magic, env)
    info = {k: pin_info(build_dir, c, k[0]) for k, c in cells.items()}
    import random; random.seed(1)
    extra = [0] * (len(order_n) + len(order_p))
    torder = None
    def go(): r = _build(devs, order_n, order_p, cells, info, gap, gap_p, trk_pitch, ports, extra, torder); return len(check(r, sp=60)), r
    nb, r = go(); it = 0
    while nb > 0 and it < 12000:                  # hill climb: move the extra gap in front of one device, keep if the channel gets no worse
        it += 1
        if it % 7 == 0:                           # now and then swap two tracks
            cur = list(torder or sorted(r['ytr'], key=lambda n: r['ytr'][n])); i, j = random.sample(range(len(cur)), 2); new = cur[:]; new[i], new[j] = new[j], new[i]
            keep = torder; torder = new; n2, r2 = go()
            if n2 <= nb: nb, r = n2, r2
            else: torder = keep
            continue
        k = random.randrange(len(extra)); old = extra[k]; extra[k] = random.randrange(0, 800, 10)
        n2, r2 = go()
        if n2 <= nb: nb, r = n2, r2
        else: extra[k] = old
    print('extra gaps (N row, P row)', extra, 'channel conflicts', nb)
    return r

def _build(devs, order_n, order_p, cells, info, gap, gap_p, trk_pitch, ports, extra, torder=None):
    R, LAB, uses = [], [], ''
    byname = {d['name']: d for d in devs}
    def rect(l, x1, y1, x2, y2, net=None): R.append((l, int(x1), int(y1), int(x2), int(y2), net))
    # ---- placement
    def place(order, y, x0=0, gap=gap, extra=None):
        x = x0; out = {}
        for k, n in enumerate(order):
            if extra: x += extra[k]
            d = byname[n]; i = info[(d['kind'], d['w'], d['l'])]; hw = max(abs(i['rr'][0]), abs(i['rr'][2]))
            out[n] = (x + hw, y); x += 2 * hw + gap
        return out, x
    nn = len(order_n)
    posn, wn_ = place(order_n, 0, 0, gap, extra[:nn])
    ntop = max(info[(byname[n]['kind'], byname[n]['w'], byname[n]['l'])]['rr'][3] for n in order_n)
    # tracks
    pins = collections.defaultdict(list)      # net -> list of (x, y, dir, kind)
    for d in devs:
        for t in ('d', 'g', 's', 'b'): pass
    nets = collections.Counter()
    for d in devs:
        for t in ('d', 'g', 's', 'b'): nets[d[t]] += 1
    npin = collections.Counter(); 
    for d in devs:
        for t in ('d', 'g', 's', 'b'): npin[(d[t], d['kind'])] += 1
    # tracks: nets with only NMOS pins at the bottom, mostly-PMOS nets on top, so a PMOS metal3 pad meets few NMOS straps (those running to tracks above it)
    tracknets = sorted(nets, key=lambda n: (npin[(n, 'p')] / nets[n], n))
    y0 = ntop + 250
    if torder: tracknets = torder
    ytr = {n: y0 + i * trk_pitch for i, n in enumerate(tracknets)}
    ytop = y0 + len(tracknets) * trk_pitch
    pbot = max(-info[(byname[n]['kind'], byname[n]['w'], byname[n]['l'])]['rr'][1] for n in order_p)
    ypc = ytop + 250 + pbot
    posp, wp_ = place(order_p, ypc, 0, gap_p, extra[nn:])
    pos = {**posn, **posp}
    for n, (x, y) in pos.items():
        d = byname[n]; i = info[(d['kind'], d['w'], d['l'])]; cp = i['cp']; cell = cells[(d['kind'], d['w'], d['l'])]
        uses += f"use {cell}  {n.replace('.', '_')}\ntimestamp 0\ntransform 1 0 {x} 0 1 {y}\nbox {cp[0]} {cp[1]} {cp[2]} {cp[3]}\n"
    def stack(x, y, net, up):
        """pin stack at a point already carrying M1: M1 pad, via1, M2 pad, via2, M3 pad"""
        rect('metal1', x-40, y-40, x+40, y+40, net); rect('via1', x-26, y-26, x+26, y+26, net); rect('metal2', x-50, y-50, x+50, y+50, net)
    def to_track(x, y, net, ytk, up=True):
        """NMOS pins (up=True) are brought to the track on metal3, PMOS pins on metal4 (via3 on top of the metal3 pads), so the two rows' straps never meet"""
        rect('via2', x-28, y-28, x+28, y+28, net); rect('metal3', x-36, y-40, x+36, y+40, net)
        rect('via2', x-28, ytk-28, x+28, ytk+28, net); rect('metal3', x-36, ytk-40, x+36, ytk+40, net); rect('metal2', x-50, ytk-50, x+50, ytk+50, net)
        if up: rect('metal3', x-30, min(y, ytk), x+30, max(y, ytk), net)
        else:
            for yy in (y, ytk): rect('via3', x-32, yy-32, x+32, yy+32, net); rect('metal3', x-36, yy-80, x+36, yy+80, net); rect('metal4', x-36, yy-36, x+36, yy+36, net)
            rect('metal4', x-30, min(y, ytk), x+30, max(y, ytk), net)
        xs_.setdefault(net, []).append(x)
    xs_ = {}
    for n, (x, y) in pos.items():
        d = byname[n]; i = info[(d['kind'], d['w'], d['l'])]; sgn = 1 if d['kind'] == 'n' else -1
        ys_ = sgn * (i['ys'][1] - 110)
        for term, xx in (('d', x + i['xd']), ('s', x + i['xs'])):
            net = d[term]; py = y + ys_
            rect('metal1', xx-40, py-40, xx+40, py+40, net); rect('via1', xx-26, py-26, xx+26, py+26, net); rect('metal2', xx-50, py-50, xx+50, py+50, net)
            to_track(xx, py, net, ytr[net], sgn == 1)
        # gate: pad at (x, y+-yg); M2 jog to x+199, strap there
        gy = y + sgn * i['yg']; net = d['g']
        gv = gy + sgn * 12          # via centre moved away from the strips: the pad must stay >= 0.14 um from the strip's metal1 frame
        rect('metal1', x-40, min(gy-sgn*23, gy+sgn*50), x+40, max(gy-sgn*23, gy+sgn*50), net); rect('via1', x-26, gv-26, x+26, gv+26, net)
        rect('metal2', x-50, gv-50, x+229+50, gv+50, net)
        to_track(x + 229, gv, net, ytr[net], sgn == 1)
        # bulk ring tie (left side of the ring, end facing the channel)
        net = d['b']; cx = x + i["rr"][0] + 22; yc = y + (i['rr'][3] - 20 if sgn == 1 else i['rr'][1] + 20)
        rect('locali', cx-70, yc-70, cx+70, yc+70, net); rect('viali', cx-29, yc-29, cx+29, yc+29, net)
        rect('metal1', cx-60, yc-60, cx+60, yc+60, net); rect('via1', cx-26, yc-26, cx+26, yc+26, net); rect('metal2', cx-60, yc-60, cx+60, yc+60, net)
        to_track(cx, yc, net, ytr[net], sgn == 1)
    XL = -400; XR = max(wn_, wp_) + 200
    for net, yt in ytr.items():
        xs = xs_.get(net, [0]); a = min(xs) - 50; b = max(xs) + 50
        if net in ports: a, b = XL, max(b, XR) if False else b
        rect('metal2', a, yt-30, b, yt+30, net)
        if net in ports: LAB.append(('metal2', a + 60, yt, net))
    return dict(R=R, LAB=LAB, uses=uses, cells=cells, info=info, pos=pos, ytr=ytr)

def write_mag(res, path):
    out = ['magic', 'tech sky130A', 'magscale 1 2', 'timestamp 0', '<< checkpaint >>', 'rect -2000 -2000 2000 2000']
    by = {}
    for l, a, b, c, d, net in res['R']: by.setdefault(l, []).append((a, b, c, d))
    for l, rs in by.items(): out.append(f'<< {l} >>'); out += [f'rect {a} {b} {c} {d}' for a, b, c, d in rs]
    out.append('<< labels >>')
    for i, (l, x, y, t) in enumerate(res['LAB']):
        out.append(f'flabel {l} {x} {y} {x} {y} 0 FreeSans 120 0 0 0 {t}'); out.append(f'port {i+1} nsew')
    out.append('<< end >>')
    head, rest = ('\n'.join(out) + '\n').split('<< checkpaint >>', 1)
    open(path, 'w').write(head + res['uses'] + '<< checkpaint >>' + rest)

def check(res, sp=0):
    SP = {'metal2': 30, 'metal3': 60, 'metal4': 60} if sp else {}
    """generation-time sanity: different nets must not overlap (or come closer than sp) in the same layer; sweep over x so it is fast"""
    bad = []
    by = collections.defaultdict(list)
    for l, a, b, c, d, net in res['R']:
        if net is not None and (not sp or l in ('metal2', 'metal3', 'metal4')): by[l].append((a, b, c, d, net))
    for l, rs in by.items():
        rs.sort()
        for i in range(len(rs)):
            A = rs[i]
            for j in range(i + 1, len(rs)):
                B = rs[j]
                q = SP.get(l, 0)
                if B[0] >= A[2] + q: break
                if A[4] != B[4] and A[1] < B[3] + q and B[1] < A[3] + q: bad.append((l, A, B))
    return bad
