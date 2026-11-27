"""Paper floorplan study for the 2x2 analog tile (assumed 322 x 222 um usable; the 3.3 V template is 'slightly narrower', real size and pins come from the DEF).
Block sizes are the real GDS bounding boxes (um). Not routed. usage: python3 floorplan_study.py -> floorplan_study.png"""
import matplotlib; matplotlib.use('Agg'); import matplotlib.pyplot as plt
from matplotlib.patches import Rectangle
W, H = 322.0, 222.0
B = {  # name: (w, h, x, y)
 'decimator (met4-only macro)': (161.0, 111.5, 161.0, 110.5),
 'clkgen': (225.6, 46.3, 8.0, 16.0),
 'cap array': (76.4, 59.5, 4.0, 155.0),
 'comparator': (69.9, 38.6, 88.0, 160.0),
 'OTA': (87.6, 41.1, 4.0, 112.0),
 'vcm replica': (25.7, 37.2, 98.0, 112.0),
 '6 TGs (2x3)': (30.0, 14.0, 128.0, 112.0),
 'level shifters (2)': (26.0, 17.0, 134.0, 132.0),
}
fig, ax = plt.subplots(figsize=(9, 6.2)); ax.add_patch(Rectangle((0, 0), W, H, fill=False, lw=2))
area = 0
for n, (w, h, x, y) in B.items():
    ax.add_patch(Rectangle((x, y), w, h, fc='#cfe3f5', ec='k')); ax.text(x + w / 2, y + h / 2, f'{n}\n{w:.0f}x{h:.0f}', ha='center', va='center', fontsize=7); area += w * h
for x in (60, 110, 300):                 # 3 met4 power stripes, schematic positions only
    ax.add_patch(Rectangle((x, 0), 1.6, H, fc='#d62728', alpha=.5))
ax.set_xlim(-5, W + 5); ax.set_ylim(-5, H + 5); ax.set_aspect('equal')
ax.set_title(f'2x2 tile study: blocks {area:,.0f} um2 of {W*H:,.0f} um2 ({100*area/(W*H):.0f} %), routing channels not drawn; red = met4 power stripes (positions free)', fontsize=8)
ax.text(W / 2, -4, 'analog pins ua[0..5] (bottom edge)', ha='center', fontsize=7); ax.text(W / 2, H + 1, 'digital pins (top edge)', ha='center', fontsize=7)
fig.savefig('floorplan_study.png', dpi=120, bbox_inches='tight'); print(round(area), round(W * H), round(100 * area / (W * H)))
