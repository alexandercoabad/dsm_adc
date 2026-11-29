# Sanity run for drc.sh: copy adc_top.gds to adc_top_bad.gds with a few 0.05 um met1 slivers added at the top level; Magic must then report errors (the check does run).
import pya
ly = pya.Layout(); ly.read('adc_top.gds'); t = ly.top_cell(); li = ly.layer(68, 20)
for k in range(3):
    x = 20000 + k * 20000; t.shapes(li).insert(pya.Box(x, 170000, x + 50, 175000))
ly.write('adc_top_bad.gds')
