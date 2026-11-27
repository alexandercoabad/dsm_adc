"""usage: klayout -b -r strip_met5.py -rd src=in.gds -rd dst=out.gds   removes every met5 (72/20) and via4 (71/44) shape from all cells."""
import pya
l=pya.Layout(); l.read(src)
for c in l.each_cell():
    for (a,b) in ((72,20),(71,44)):
        i=l.find_layer(a,b)
        if i is not None: c.shapes(i).clear()
l.write(dst)
