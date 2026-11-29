"""adc_top: combined floorplan = dsm_top (3.3 V modulator) + 2 x levelshift (3.3 V -> 1.8 V) + tt_um_cic2_decimator (1.8 V Tiny Tapeout macro), with the chip-level wiring.
Run: klayout -b -r build_adc_top.py   -> adc_top.gds, adc_top_plan.txt.   Units: um in this file, 1 nm database unit.
Wiring scheme (see README.md): short local wires on met3/met4; global supplies and the modulator clock on met5 verticals + met4 horizontal lanes above the modulator (y > 162),
decimator power by via4 onto its met4 PDN stripes.  Nothing here edits the blocks."""
import pya, os, sys, json
H = os.path.dirname(os.path.abspath(__file__)); L = os.path.join(H, '..')
NM = lambda u: int(round(u * 1000))
LAY = {'met2': (69, 20), 'via2': (69, 44), 'met3': (70, 20), 'via3': (70, 44), 'met4': (71, 20), 'via4': (71, 44), 'met5': (72, 20)}
DSM_DIR = os.environ.get('DSM_DIR', 'top_compact')      # compact floorplan is the one that is submitted; DSM_DIR=top builds the first (390 x 158 um) floorplan
QX, QY, QBY, CLKY, GOY = (321.3, 115.5, 105.7, 137.9, 15.05) if DSM_DIR == 'top_compact' else ((362.25, 60.2, 50.4, 141.05, 5.25) if DSM_DIR == 'top_compact_verified' else (392.0, 60.2, 50.4, 141.05, 5.25))
SX = -41.0 if DSM_DIR == 'top_compact' else 0.0; XQ = 345.0; DECX = XQ + 29.5       # everything right of the modulator moves left with its right edge       # x of the q / qb pads of dsm_top (topdef.TOP_PINS)
SRC = {'dsm_top': DSM_DIR + '/dsm_top.gds', 'levelshift': 'levelshift/levelshift.gds', 'tt_um_cic2_decimator': '../reports/cic2_tiny_tapeout/openlane_final/tt_um_cic2_decimator.gds'}
# ---------------------------------------------------------------- floorplan (um)
LSQ = (XQ, 62.0) if DSM_DIR == 'top_compact' else (430.0, 62.0)        # level shifter for q  (modulator comparator output -> decimator din)
LSC = (XQ + 8.5, 125.0) if DSM_DIR == 'top_compact' else (545.0, 125.0)      # clock shifter: beside the q shifter, between modulator and decimator       # level shifter for the modulator clock -> decimator clk
DEC = (DECX, 0.0) if DSM_DIR == 'top_compact' else (480.0, 0.0)         # decimator macro, R0: its signal pins are on its top edge (y = 111.52)
LSPIN = {'gnd': 3.3, 'in': 4.0, 'out': 5.4, 'vddl': 6.1}   # met2 track pin centre y in the shifter cell; pins start at x = -3.5
DECPIN = {'din': 138.46, 'clk': 143.98, 'rst_n': 141.22, 'ena': 146.74}   # x of the met4 stubs on the macro top edge (label points)
DEC_UO = {f'uo_out[{i}]': 94.30 - 2.76 * i for i in range(8)}; DEC_UIO = {f'uio_out[{i}]': 72.22 - 2.76 * i for i in range(3)}
VPWR_X, VGND_X = 19.08, 22.38       # centre x of the first macro PDN stripes (met4, 1.6 um wide)

ly = pya.Layout(); ly.dbu = 0.001
opt = pya.LoadLayoutOptions(); opt.cell_conflict_resolution = pya.LoadLayoutOptions.CellConflictResolution.RenameCell
tops = {}
for nm, path in SRC.items():
    before = set(c.name for c in ly.each_cell()); ly.read(os.path.join(L, path), opt)
    tops[nm] = ly.cell(nm)
top = ly.create_cell('adc_top')
def li(layer): return ly.layer(pya.LayerInfo(*LAY[layer]))
def box(layer, x1, y1, x2, y2): top.shapes(li(layer)).insert(pya.Box(NM(x1), NM(y1), NM(x2), NM(y2)))
def sq(layer, x, y, w, h=None):
    h = w if h is None else h; box(layer, x - w / 2, y - h / 2, x + w / 2, y + h / 2)
def hw(layer, x1, x2, y, w): box(layer, min(x1, x2) - w / 2, y - w / 2, max(x1, x2) + w / 2, y + w / 2)
def vw(layer, x, y1, y2, w): box(layer, x - w / 2, min(y1, y2) - w / 2, x + w / 2, max(y1, y2) + w / 2)
def label(layer, text, x, y): top.shapes(ly.layer(pya.LayerInfo(LAY[layer][0], 5))).insert(pya.Text(text, NM(x), NM(y)))
def via(kind, x, y):
    """kind: 'v2' met2-met3, 'v3' met3-met4, 'v4' met4-met5.  Landing pads sized for the sky130 enclosure rules."""
    if kind == 'v2': sq('via2', x, y, 0.2); sq('met2', x, y, 0.4); sq('met3', x, y, 0.4)
    elif kind == 'v3': sq('via3', x, y, 0.2); sq('met3', x, y, 0.4); sq('met4', x, y, 0.5)
    elif kind == 'v4': sq('via4', x, y, 0.8); sq('met4', x, y, 1.2); sq('met5', x, y, 1.6)
top.insert(pya.CellInstArray(tops['dsm_top'].cell_index(), pya.Trans(0, 0)))
top.insert(pya.CellInstArray(tops['levelshift'].cell_index(), pya.Trans(NM(LSQ[0]), NM(LSQ[1]))))
top.insert(pya.CellInstArray(tops['levelshift'].cell_index(), pya.Trans(NM(LSC[0]), NM(LSC[1]))))
top.insert(pya.CellInstArray(tops['tt_um_cic2_decimator'].cell_index(), pya.Trans(NM(DEC[0]), NM(DEC[1]))))
plan = {}
# ---------------------------------------------------------------- dsm_top pads: via4 positions found inside the real met4 polygon
dsm_met4 = pya.Region(tops['dsm_top'].begin_shapes_rec(ly.layer(pya.LayerInfo(71, 20)))).merged()
def pad_via(label_xy, want_x):
    pt = pya.Point(NM(label_xy[0]), NM(label_xy[1])); poly = [p for p in dsm_met4.each() if p.inside(pt)][0]
    reg = pya.Region(poly); best = None
    for dx in range(-300, 301, 5):
        x = NM(want_x) + dx * 10 if False else NM(want_x + dx / 100.0)
        b = pya.Box(x - 590, NM(label_xy[1]) - 590, x + 590, NM(label_xy[1]) + 590)    # via4 0.4 + met4 enclosure 0.19
        if (pya.Region(b) - reg).is_empty() and (best is None or abs(dx) < abs(best[0])): best = (dx, x)
    assert best, f'no room for via4 on pad {label_xy}'
    return best[1] / 1000.0
cx_clk = pad_via((5.25, CLKY), 4.6)
cx_gnd = pad_via((5.25, 90.30), 6.6)
plan['clk pad via4 x'] = cx_clk; plan['gnd pad via4 x'] = cx_gnd
# ---------------------------------------------------------------- lane / drop geometry
LANE = {'clk': 172.0, 'gnd': 167.0, 'vddl': 162.0}; LW = 1.6
GX = 11.0                                  # gnd vertical x near the modulator pads
def drop_stack(x, y):                      # met5 vertical will end here: via4 stack
    via('v4', x, y)
# --- ground: dsm gnd pad -> jog -> vertical -> lane
sq('via4', cx_gnd, 90.30, 0.8); sq('met5', cx_gnd, 90.30, 1.6)
hw('met5', cx_gnd, GX, 90.30, 1.6); vw('met5', GX, 90.30, LANE['gnd'], 1.6); sq('via4', GX, LANE['gnd'], 0.8)
# --- modulator clock: dsm clk pad -> vertical -> lane
sq('via4', cx_clk, CLKY, 0.8); sq('met5', cx_clk, CLKY, 1.6); vw('met5', cx_clk, CLKY, LANE['clk'], 1.6); sq('via4', cx_clk, LANE['clk'], 0.8)
# --- shifter pin helpers (pins on the left edge of the shifter, via2 at x = ox - 3.25)
def lspin(o, name): x, y = o[0] - 3.25, o[1] + LSPIN[name]; via('v2', x, y); return x, y
# ---------------------------------------------------------------- LS_q
ox, oy = LSQ
gx, gy = lspin(LSQ, 'gnd'); ix, iy = lspin(LSQ, 'in'); qx, qy = lspin(LSQ, 'out'); vx, vy = lspin(LSQ, 'vddl')
Q_GND, Q_VDD, Q_IN, Q_OUT = LSQ[0] - 16.0, LSQ[0] - 12.0, LSQ[0] - 9.4, LSQ[0] - 7.0
hw('met3', gx, Q_GND, gy, 0.3); via('v3', Q_GND, gy); drop_stack(Q_GND, gy); vw('met5', Q_GND, gy, LANE['gnd'], 1.6); sq('via4', Q_GND, LANE['gnd'], 0.8)
hw('met3', vx, Q_VDD, vy, 0.3); via('v3', Q_VDD, vy); drop_stack(Q_VDD, vy); vw('met5', Q_VDD, vy, LANE['vddl'], 1.6); sq('via4', Q_VDD, LANE['vddl'], 0.8)
hw('met3', ix, Q_IN, iy, 0.3); via('v3', Q_IN, iy); vw('met4', Q_IN, QY, iy, 0.5); hw('met4', QX - 1.0, Q_IN, QY, 0.5)       # q pad (QX, 60.2) -> shifter in
hw('met3', qx, Q_OUT, qy, 0.3); via('v3', Q_OUT, qy)
QL = 116.0                                  # q_l lane (1.8 V) above the decimator
vw('met4', Q_OUT, qy, QL, 0.5); hw('met4', Q_OUT, DEC[0] + DECPIN['din'], QL, 0.5); vw('met4', DEC[0] + DECPIN['din'], QL, 111.3, 0.4)
# ---------------------------------------------------------------- LS_clk
ox, oy = LSC
gx, gy = lspin(LSC, 'gnd'); ix, iy = lspin(LSC, 'in'); qx, qy = lspin(LSC, 'out'); vx, vy = lspin(LSC, 'vddl')
C_CLK, C_GND, C_VDD, C_OUT = LSC[0] - 17.0, LSC[0] - 13.0, LSC[0] - 9.0, LSC[0] - 5.5
hw('met3', ix, C_CLK, iy, 0.3); via('v3', C_CLK, iy); drop_stack(C_CLK, iy); vw('met5', C_CLK, iy, LANE['clk'], 1.6); sq('via4', C_CLK, LANE['clk'], 0.8)
hw('met3', gx, C_GND, gy, 0.3); via('v3', C_GND, gy); drop_stack(C_GND, gy); vw('met5', C_GND, gy, LANE['gnd'], 1.6); sq('via4', C_GND, LANE['gnd'], 0.8)
hw('met3', vx, C_VDD, vy, 0.3); via('v3', C_VDD, vy); drop_stack(C_VDD, vy); vw('met5', C_VDD, vy, LANE['vddl'], 1.6); sq('via4', C_VDD, LANE['vddl'], 0.8)
hw('met3', qx, C_OUT, qy, 0.3); via('v3', C_OUT, qy)
CL = 119.0
vw('met4', C_OUT, CL, qy, 0.5); hw('met4', C_OUT, DEC[0] + DECPIN['clk'], CL, 0.5); vw('met4', DEC[0] + DECPIN['clk'], CL, 111.3, 0.4)
# ---------------------------------------------------------------- lanes (met4, horizontal) and the vddl pad
for nm, xs in {'clk': (cx_clk, C_CLK), 'gnd': (GX, max(C_GND, DEC[0] + VGND_X + 3.0)), 'vddl': (Q_VDD, DEC[0] + 66.0)}.items():
    hw('met4', xs[0], xs[1], LANE[nm], LW)
box('met4', DEC[0] + 58.0, 158.0, DEC[0] + 66.0, 166.0)           # vddl pad (1.8 V supply input), label below
label('met4', 'vddl', DEC[0] + 62.0, 162.0)
# ---------------------------------------------------------------- decimator power: via4 onto the PDN stripes, met5 verticals up to the lanes
for nm, sx in (('vddl', DEC[0] + VPWR_X), ('gnd', DEC[0] + VGND_X)):
    for y in (100.0, 80.0, 60.0, 40.0): sq('via4', sx, y, 0.8)
    vw('met5', sx, 40.0, LANE[nm], 1.6); sq('via4', sx, LANE[nm], 0.8)
# ---------------------------------------------------------------- decimator inputs.  Only clk, ui_in[0] (= din) and rst_n have a load inside the macro (checked in
# tt_um_cic2_decimator.nl.v: ena, ui_in[1..7] and uio_in[0..7] are not connected to any cell).  clk and din come from the level shifters; rst_n goes to a chip pin
# (met4 pad, 1.8 V control input); the 16 unused inputs are tied to gnd through their own via4 onto a met5 bus that joins the decimator gnd vertical.
TIE = {'ena': 146.74, **{f'ui_in[{i}]': 135.70 - 2.76 * (i - 1) for i in range(1, 8)}, **{f'uio_in[{i}]': 116.38 - 2.76 * i for i in range(8)}}
YT = 113.5                                  # tie bus y (met5), above the macro top edge (111.52), below the q_l lane (116)
for nm, x in TIE.items():
    px = DEC[0] + x; vw('met4', px, 111.3, YT, 0.3); via('v4', px, YT)
hw('met5', DEC[0] + VGND_X, DEC[0] + max(TIE.values()), YT, 1.6)
plan['tied to gnd'] = sorted(TIE)
RX = DEC[0] + DECPIN['rst_n']; RY, RPAD = 117.3, (RX, 154.0)
vw('met4', RX, 111.3, RY, 0.3); via('v4', RX, RY); vw('met5', RX, RY, RPAD[1], 1.6)
box('met4', RPAD[0] - 4.0, RPAD[1] - 4.0, RPAD[0] + 4.0, RPAD[1] + 4.0); sq('via4', RPAD[0], RPAD[1], 0.8); sq('met5', RPAD[0], RPAD[1], 1.6)
label('met4', 'rst_n', RPAD[0], RPAD[1] - 2.0)
plan['rst_n pad'] = list(RPAD)
# ---------------------------------------------------------------- decimator code outputs: 11 pads (uo_out[7:0], uio_out[2:0]) on two staggered met4 rows above the macro.
# Each pin (met4 stub, pitch 2.76 um) -> via3 -> met3 vertical -> met3 horizontal staircase (levels 0.65 um apart, rightmost pin lowest, so no crossings) -> met3 vertical -> via3 -> 8x8 met4 pad.
OUTS = sorted({**DEC_UO, **DEC_UIO}.items(), key=lambda kv: kv[1])          # pins left to right
PAD_X0, PAD_DX, ROW_B, ROW_A, Y0, DY = DEC[0] + 80.0, 4.5, 142.0, 154.0, 122.0, 0.65
opads = {}
for i, (nm, x) in enumerate(OUTS):
    px = DEC[0] + x; yh = Y0 - DY * i; pxx = PAD_X0 + PAD_DX * i; prow = ROW_B if i % 2 == 0 else ROW_A
    vw('met4', px, 111.3, 112.2, 0.3); via('v3', px, 112.2)
    vw('met3', px, 112.2, yh, 0.3); hw('met3', px, pxx, yh, 0.3); vw('met3', pxx, yh, prow, 0.3)
    via('v3', pxx, prow); box('met4', pxx - 4.0, prow - 4.0, pxx + 4.0, prow + 4.0); label('met4', nm, pxx, prow - 2.0)
    opads[nm] = (round(pxx, 2), prow)
plan['output pads'] = opads
# ---------------------------------------------------------------- chip-level labels (met4 label layer)
for nm, (x, y) in {'vin': (5.25, 70.0), 'vrp': (5.25, 60.2), 'vrn': (5.25, 50.4), 'vcm': (5.25, 40.25), 'clk': (5.25, CLKY), 'vdda': (5.25, 100.1), 'gnd': (5.25, 90.3),
                   'g': (160.3, GOY), 'out': (200.2, GOY), 'q': (QX, QY), 'qb': (QX, QBY)}.items(): label('met4', nm, x, y)
top.name = 'adc_top'
bb = top.dbbox(); plan['chip bbox um'] = [round(v, 2) for v in (bb.left, bb.bottom, bb.right, bb.top)]
ly.write(os.path.join(H, 'adc_top.gds'))
open(os.path.join(H, 'adc_top_plan.json'), 'w').write(json.dumps(plan, indent=1)); print(json.dumps(plan))
