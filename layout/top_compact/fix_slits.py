"""post-route repair: fill met3/met4 slits narrower than the 0.30 um spacing rule between two pieces of metal.  The fill is the box spanned by the two facing edges.  A slit between two different nets would short them;
LVS (run afterwards) catches that, and a count of the fills is printed."""
import pya, os, sys
path = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'dsm_top.gds')
ly = pya.Layout(); ly.read(path); top = ly.cell('dsm_top')
for name, (a, b) in {'met3': (70, 20), 'met4': (71, 20)}.items():
    li = ly.find_layer(a, b); R = pya.Region(top.begin_shapes_rec(li)).merged()
    n = 0
    for it in range(3):
        ep = R.space_check(300, False, pya.Region.Euclidian)
        boxes = []
        for e in ep.each():
            e1, e2 = e.first, e.second
            if e1.dy() == 0 and e2.dy() == 0:                 # facing horizontal edges: fill the span they share
                x0 = max(min(e1.p1.x, e1.p2.x), min(e2.p1.x, e2.p2.x)); x1 = min(max(e1.p1.x, e1.p2.x), max(e2.p1.x, e2.p2.x))
                y0 = min(e1.p1.y, e2.p1.y); y1 = max(e1.p1.y, e2.p1.y)
                if x1 <= x0: continue
                bb = pya.Box(x0, y0, x1, y1)
            elif e1.dx() == 0 and e2.dx() == 0:
                y0 = max(min(e1.p1.y, e1.p2.y), min(e2.p1.y, e2.p2.y)); y1 = min(max(e1.p1.y, e1.p2.y), max(e2.p1.y, e2.p2.y))
                x0 = min(e1.p1.x, e2.p1.x); x1 = max(e1.p1.x, e2.p1.x)
                if y1 <= y0: continue
                bb = pya.Box(x0, y0, x1, y1)
            else: continue
            if min(bb.width(), bb.height()) > 320: continue
            boxes.append(bb)
        if not boxes: break
        for bb in boxes: top.shapes(li).insert(bb); R.insert(bb)
        R = R.merged(); n += len(boxes)
    print('slit fill', name, n)
ly.write(path)
