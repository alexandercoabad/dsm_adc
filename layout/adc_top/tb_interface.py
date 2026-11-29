"""Interface timing of the combined chip: modulator clock and comparator output q (3.3 V) -> two extracted level shifters (1.8 V rail) -> one real sky130_fd_sc_hd__dfxtp_2
(transistor-level SPICE of the cell the decimator uses for its first-stage flip-flop) standing for the decimator input.  The clock lane gets 100 ohm + 100 fF and the q lane
100 ohm + 50 fF (generous for the 520 um met5/met4 lane, see README) ahead of the flop; the flop's D pin also sees the shifter output 25 fF.
Sweep: data (q) edge delayed by D ns after the clock edge, both measured at the shifter INPUTS; the captured value tells on which side of the flop's sampling aperture the data edge fell.
D_ap = the delay at which capture flips (clock arrives later than data by the shifter+lane skew + setup).  Data must change later than D_ap + hold; the real design has D >= the comparator
clock delay (cc rises 12..69 ns after p2 falls, plus 2..4 ns decision), so margin = D_real_min - D_ap.
usage: SKY130PR=<model clone> SC_HD_CELLS=<sc_hd cells dir> python3 tb_interface.py"""
import os, sys, re, json, numpy as np
H = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, os.path.join(H, '..', '..', 'common'))
import simlib
LS = os.path.abspath(os.path.join(H, '..', 'levelshift', 'pex', 'lvl_pex_wrap.spice'))
cells = os.environ.get('SC_HD_CELLS')
dff = open(os.path.join(cells, 'dfxtp', 'sky130_fd_sc_hd__dfxtp_2.spice')).read()
dff = re.sub(r'^\*.*$', '', dff, flags=re.M)
def run(corner, temp, vh, vl, D_ns, edge='rise'):
    """clk: rising edge at 100 ns; q (data) toggles 0->1 at 100+D ns (edge='rise') or 1->0.  returns Q of the flop after the clock edge (1 = new data captured)."""
    t0 = 100e-9; tr = 1e-9
    d0, d1 = (0, vh) if edge == 'rise' else (vh, 0)
    body = f""".include "{os.environ["SKY130PR"]}/cells/pfet_01v8_hvt/sky130_fd_pr__pfet_01v8_hvt__{corner}.corner.spice"
.include "{os.environ["SKY130PR"]}/cells/pfet_01v8_hvt/sky130_fd_pr__pfet_01v8_hvt__mismatch.corner.spice"
.include {LS}
{dff}
Vh vh 0 {vh}
Vl vl 0 {vl}
Vclk clk 0 PULSE(0 {vh} {t0} {tr} {tr} 300n 1u)
Vq q 0 PULSE({d0} {d1} {t0 + D_ns*1e-9} {tr} {tr} 300n 1u)
Xlc clk clko vl 0 lvl_dn
Xlq q qo vl 0 lvl_dn
Rc clko clkf 100
Cc clkf 0 100f
Rq qo qf 100
Cq qf 0 50f
Cd qf 0 25f
Xff clkf qf 0 0 vl vl q_ff sky130_fd_sc_hd__dfxtp_2
Cl q_ff 0 5f
.options reltol=1e-4 vntol=1e-7
.control
tran 0.05n 160n
wrdata OUT v(q_ff) v(clkf) v(qf)
.endc
"""
    a, _ = simlib.run(body, corner, temp, tag='iface'); t = a[:, 0]; q = a[:, 1]
    # dfxtp_2 pin order: CLK D VGND VNB VPB VPWR Q
    return float(q[np.searchsorted(t, 150e-9)]), a
if __name__ == '__main__':
    hdr = re.search(r'^\.subckt\s+sky130_fd_sc_hd__dfxtp_2\s+(.*)$', dff, re.M).group(1).split(); print('dfxtp pins:', hdr)
    res = []
    for corner, temp, vh, vl in [('tt', 27, 3.3, 1.8), ('ss', 125, 3.0, 1.62), ('ff', -40, 3.6, 1.89)]:
        for edge in ('rise', 'fall'):
            sweep = {}
            for D in (-6, -3, -1, -0.5, 0, 0.25, 0.5, 0.75, 1, 1.5, 2, 3, 4, 8):
                q, _ = run(corner, temp, vh, vl, D, edge)
                sweep[D] = int((q > vl / 2) == (edge == 'rise'))              # 1 = the flop captured the NEW data (the data edge came before the aperture)
            late = [D for D in sorted(sweep) if sweep[D] == 0]; early = [D for D in sorted(sweep) if sweep[D] == 1]
            Dap = max(early) if early else None                              # last tested delay for which the new data is still captured
            assert not late or not early or max(early) < min(late), 'sweep not monotonic'
            r = dict(corner=corner, temp=temp, vh=vh, vl=vl, edge=edge, captured_new_data=sweep, D_ap_ns=Dap, first_old_ns=(min(late) if late else None)); res.append(r); print(json.dumps(r)); sys.stdout.flush()
    open(os.path.join(H, 'tb_interface.jsonl'), 'w').write('\n'.join(json.dumps(r) for r in res) + '\n')
