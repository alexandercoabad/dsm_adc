# adc_top's own wiring only (no block contents) -> lanes_only.gds, for a capacitance/resistance estimate of the long met4/met5 lanes
import pya
ly = pya.Layout(); ly.read('../adc_top.gds'); t = ly.top_cell()
n = pya.Layout(); n.dbu = 0.001; nt = n.create_cell('lanes')
for li in ly.layer_indexes():
    info = ly.get_info(li); nl = n.layer(info)
    for s in t.shapes(li).each(): nt.shapes(nl).insert(s)
# probe labels on the three lanes and on the clock shifter's input/output so that the extracted nodes can be told apart
for name, (x, y) in {'clk_lane': (100.0, 172.0), 'gnd_lane': (100.0, 167.0), 'vddl_lane': (450.0, 162.0)}.items():
    nt.shapes(n.layer(71, 5)).insert(pya.Text(name, pya.Trans(int(x*1000), int(y*1000))))
n.write('lanes_only.gds'); print(nt.dbbox())
