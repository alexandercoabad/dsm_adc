"""Fault-injected copies of levelshift_sch.spice; each must make LVS fail:
 stage1_swap   first-stage pfet and nfet gates swapped (input drives only one, other tied to the output of stage 1)
 p2_rail       second-stage pfet source moved from vddl to gnd
 n1_width      first-stage nfet width 1.0 -> 2.0
 bulk_gnd      first-stage pfet bulk tied to gnd instead of vddl
 out_short     the output node tied to the first-stage output (stage 2 bypassed)"""
import re
s = open('levelshift_sch.spice').read()
def edit(name, pat, rep):
    t, n = re.subn(pat, rep, s, count=1, flags=re.M); assert n == 1 and t != s, name
    open(f'ref/neg_{name}.spice', 'w').write(t)
edit('stage1_swap', r'^(Xp1 m )in', r'\1out')
edit('p2_rail', r'^(Xp2 out m )vddl', r'\1gnd')
edit('n1_width', r'^(Xn1 .* )w=1.0 ', r'\1w=2.0 ')
edit('bulk_gnd', r'^(Xp1 m in vddl )vddl', r'\1gnd')
edit('out_short', r'^Xn2 out m', 'Xn2 m m')
