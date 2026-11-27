"""Paper floorplan study for the 2x2 analog tile with the REAL template (tt_analog_2x2_3v3.def, sky130A, tt-support-tools main 21568ef).
Die 319.24 x 225.76 um. Analog pins ua[0..7] on the bottom edge (met4, 0.9 um wide, x = 136.62 - 19.32*n); all digital pins on the top edge, x = 15..131 um.
Block sizes are the real GDS/LEF bounding boxes (um). Not routed. usage: python3 floorplan_study.py -> floorplan_study.png"""
import matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
from matplotlib.patches import Rectangle
W, H = 319.24, 225.76
DW, DH = 161.0, 111.52                      # decimator macro (LEF SIZE)
DX, DY = W - DW - 1.0, H - DH - 0.5         # top-right, 1 um right margin, pins face the top edge
B = {  # name: (w, h, x, y)
 'decimator (met4-only macro)': (DW, DH, DX, DY),
 'clkgen': (225.6, 46.3, 8.0, 16.0),
 'cap array': (76.4, 59.5, 4.0, 155.0),
 'comparator': (69.9, 38.6, 84.0, 160.0),   # moved 4 um left (was 88) to clear the decimator
 'OTA': (87.6, 41.1, 4.0, 112.0),
 'vcm replica': (25.7, 37.2, 94.0, 112.0),  # moved 4 um left (was 98)
 '6 TGs (2x3)': (30.0, 14.0, 124.0, 112.0), # moved 4 um left (was 128)
 'level shifters (2)': (26.0, 17.0, 128.0, 132.0),  # moved 6 um left (was 134)
}
UA = [136.62 - 19.32 * n for n in range(6)]  # ua[0..5] x centres (bottom edge)
TOPPINS = (15.18, 128.34 + 2.76)             # span of the digital pins on the top edge
fig, ax = plt.subplots(figsize=(10, 6.6)); ax.add_patch(Rectangle((0, 0), W, H, fill=False, lw=2))
area = 0; names = list(B)
for n, (w, h, x, y) in B.items():
    ax.add_patch(Rectangle((x, y), w, h, fc='#cfe3f5', ec='k')); ax.text(x + w / 2, y + h / 2, f'{n}\n{w:.0f}x{h:.0f}', ha='center', va='center', fontsize=7); area += w * h
    assert x >= 0 and y >= 0 and x + w <= W and y + h <= H, f'{n} outside die'
for i in range(len(names)):                 # overlap / clearance check
    for j in range(i + 1, len(names)):
        a, b = B[names[i]], B[names[j]]
        gx = max(a[2], b[2]) - min(a[2] + a[0], b[2] + b[0]); gy = max(a[3], b[3]) - min(a[3] + a[1], b[3] + b[1])
        if gx < 0 and gy < 0: print('OVERLAP', names[i], names[j])
        elif max(gx, gy) < 2.0: print('tight (<2 um)', names[i], names[j], round(max(gx, gy), 2))
ax.add_patch(Rectangle((DX, 0), DW + 1, H, fill=False, ls='--', ec='#d62728', lw=1))   # keep-out for met4 stripes over the decimator
ax.text(DX + DW / 2, 4, 'no VGND/VDPWR/VAPWR met4 stripe may cross the decimator column', ha='center', fontsize=6, color='#d62728')
for x in (20, 60, 150):                      # 3 met4 power stripes, schematic positions only, all left of the decimator
    ax.add_patch(Rectangle((x, 5), 1.6, 215.76, fc="#d62728", alpha=.5))   # y = 5 .. 220.76 as in magic_init_project.tcl
for x in UA: ax.add_patch(Rectangle((x - .45, 0), .9, 1, fc='g'))
ax.add_patch(Rectangle((TOPPINS[0], H - 1), TOPPINS[1] - TOPPINS[0], 1, fc='g', alpha=.6))
ax.set_xlim(-5, W + 5); ax.set_ylim(-8, H + 8); ax.set_aspect('equal')
ax.set_title(f'2x2_3v3 tile {W} x {H} um: blocks {area:,.0f} of {W*H:,.0f} um2 ({100*area/(W*H):.0f} %), routing not drawn; red = met4 stripes (schematic x)', fontsize=8)
ax.text(W / 2, -6, 'analog pins ua[0..5] at x = 136.6 ... 40.0 (bottom edge)', ha='center', fontsize=7); ax.text(W / 2, H + 2, 'all digital pins x = 15..131 (top edge): none right of x = 131', ha='center', fontsize=7)
fig.savefig('floorplan_study.png', dpi=120, bbox_inches='tight'); print(round(area), round(W * H), round(100 * area / (W * H)))
