v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
E {}
T {tt_um_alexandercoabad_dsm_adc - top level (generated from tile_sch.spice, nets connected by labels)} -400 -300 0 0 0.5 0.5 {}
C {devices/iopin.sym} -400 0 0 0 {name=p1 lab=ua[0]}
C {devices/iopin.sym} -400 30 0 0 {name=p2 lab=ua[1]}
C {devices/iopin.sym} -400 60 0 0 {name=p3 lab=ua[2]}
C {devices/iopin.sym} -400 90 0 0 {name=p4 lab=ua[3]}
C {devices/iopin.sym} -400 120 0 0 {name=p5 lab=ua[4]}
C {devices/iopin.sym} -400 150 0 0 {name=p6 lab=ua[5]}
C {devices/ipin.sym} -400 180 0 0 {name=p7 lab=ena}
C {devices/ipin.sym} -400 210 0 0 {name=p8 lab=rst_n}
C {devices/opin.sym} -400 240 0 0 {name=p9 lab=uo_out[0]}
C {devices/opin.sym} -400 270 0 0 {name=p10 lab=uo_out[1]}
C {devices/opin.sym} -400 300 0 0 {name=p11 lab=uo_out[2]}
C {devices/opin.sym} -400 330 0 0 {name=p12 lab=uo_out[3]}
C {devices/opin.sym} -400 360 0 0 {name=p13 lab=uo_out[4]}
C {devices/opin.sym} -400 390 0 0 {name=p14 lab=uo_out[5]}
C {devices/opin.sym} -400 420 0 0 {name=p15 lab=uo_out[6]}
C {devices/opin.sym} -400 450 0 0 {name=p16 lab=uo_out[7]}
C {devices/opin.sym} -400 480 0 0 {name=p17 lab=uio_out[0]}
C {devices/opin.sym} -400 510 0 0 {name=p18 lab=uio_out[1]}
C {devices/opin.sym} -400 540 0 0 {name=p19 lab=uio_oe[0]}
C {devices/opin.sym} -400 570 0 0 {name=p20 lab=uio_oe[1]}
C {devices/iopin.sym} -400 600 0 0 {name=p21 lab=VGND}
C {devices/iopin.sym} -400 630 0 0 {name=p22 lab=VDPWR}
C {devices/iopin.sym} -400 660 0 0 {name=p23 lab=VAPWR}
C {tt_um_cic2_decimator.sym} 600 160 0 0 {name=xdec}
N 420 -60 390 -60 {lab=clkd}
C {devices/lab_pin.sym} 390 -60 0 0 {name=p24 sig_type=std_logic lab=clkd}
N 420 -40 390 -40 {lab=ena}
C {devices/lab_pin.sym} 390 -40 0 0 {name=p25 sig_type=std_logic lab=ena}
N 420 -20 390 -20 {lab=rst_n}
C {devices/lab_pin.sym} 390 -20 0 0 {name=p26 sig_type=std_logic lab=rst_n}
N 420 0 390 0 {lab=nc_xdec_ui_in_7_}
C {devices/lab_pin.sym} 390 0 0 0 {name=p27 sig_type=std_logic lab=nc_xdec_ui_in_7_}
N 420 20 390 20 {lab=nc_xdec_ui_in_6_}
C {devices/lab_pin.sym} 390 20 0 0 {name=p28 sig_type=std_logic lab=nc_xdec_ui_in_6_}
N 420 40 390 40 {lab=nc_xdec_ui_in_5_}
C {devices/lab_pin.sym} 390 40 0 0 {name=p29 sig_type=std_logic lab=nc_xdec_ui_in_5_}
N 420 60 390 60 {lab=nc_xdec_ui_in_4_}
C {devices/lab_pin.sym} 390 60 0 0 {name=p30 sig_type=std_logic lab=nc_xdec_ui_in_4_}
N 420 80 390 80 {lab=nc_xdec_ui_in_3_}
C {devices/lab_pin.sym} 390 80 0 0 {name=p31 sig_type=std_logic lab=nc_xdec_ui_in_3_}
N 420 100 390 100 {lab=nc_xdec_ui_in_2_}
C {devices/lab_pin.sym} 390 100 0 0 {name=p32 sig_type=std_logic lab=nc_xdec_ui_in_2_}
N 420 120 390 120 {lab=nc_xdec_ui_in_1_}
C {devices/lab_pin.sym} 390 120 0 0 {name=p33 sig_type=std_logic lab=nc_xdec_ui_in_1_}
N 420 140 390 140 {lab=qd}
C {devices/lab_pin.sym} 390 140 0 0 {name=p34 sig_type=std_logic lab=qd}
N 420 160 390 160 {lab=nc_xdec_uio_in_7_}
C {devices/lab_pin.sym} 390 160 0 0 {name=p35 sig_type=std_logic lab=nc_xdec_uio_in_7_}
N 420 180 390 180 {lab=nc_xdec_uio_in_6_}
C {devices/lab_pin.sym} 390 180 0 0 {name=p36 sig_type=std_logic lab=nc_xdec_uio_in_6_}
N 420 200 390 200 {lab=nc_xdec_uio_in_5_}
C {devices/lab_pin.sym} 390 200 0 0 {name=p37 sig_type=std_logic lab=nc_xdec_uio_in_5_}
N 420 220 390 220 {lab=nc_xdec_uio_in_4_}
C {devices/lab_pin.sym} 390 220 0 0 {name=p38 sig_type=std_logic lab=nc_xdec_uio_in_4_}
N 420 240 390 240 {lab=nc_xdec_uio_in_3_}
C {devices/lab_pin.sym} 390 240 0 0 {name=p39 sig_type=std_logic lab=nc_xdec_uio_in_3_}
N 420 260 390 260 {lab=nc_xdec_uio_in_2_}
C {devices/lab_pin.sym} 390 260 0 0 {name=p40 sig_type=std_logic lab=nc_xdec_uio_in_2_}
N 420 280 390 280 {lab=nc_xdec_uio_in_1_}
C {devices/lab_pin.sym} 390 280 0 0 {name=p41 sig_type=std_logic lab=nc_xdec_uio_in_1_}
N 420 300 390 300 {lab=nc_xdec_uio_in_0_}
C {devices/lab_pin.sym} 390 300 0 0 {name=p42 sig_type=std_logic lab=nc_xdec_uio_in_0_}
N 420 320 390 320 {lab=nc_xdec_uio_oe_7_}
C {devices/lab_pin.sym} 390 320 0 0 {name=p43 sig_type=std_logic lab=nc_xdec_uio_oe_7_}
N 420 340 390 340 {lab=nc_xdec_uio_oe_6_}
C {devices/lab_pin.sym} 390 340 0 0 {name=p44 sig_type=std_logic lab=nc_xdec_uio_oe_6_}
N 420 360 390 360 {lab=nc_xdec_uio_oe_5_}
C {devices/lab_pin.sym} 390 360 0 0 {name=p45 sig_type=std_logic lab=nc_xdec_uio_oe_5_}
N 420 380 390 380 {lab=nc_xdec_uio_oe_4_}
C {devices/lab_pin.sym} 390 380 0 0 {name=p46 sig_type=std_logic lab=nc_xdec_uio_oe_4_}
N 780 -60 810 -60 {lab=nc_xdec_uio_oe_3_}
C {devices/lab_pin.sym} 810 -60 0 1 {name=p47 sig_type=std_logic lab=nc_xdec_uio_oe_3_}
N 780 -40 810 -40 {lab=nc_xdec_uio_oe_2_}
C {devices/lab_pin.sym} 810 -40 0 1 {name=p48 sig_type=std_logic lab=nc_xdec_uio_oe_2_}
N 780 -20 810 -20 {lab=uio_oe[1]}
C {devices/lab_pin.sym} 810 -20 0 1 {name=p49 sig_type=std_logic lab=uio_oe[1]}
N 780 0 810 0 {lab=uio_oe[0]}
C {devices/lab_pin.sym} 810 0 0 1 {name=p50 sig_type=std_logic lab=uio_oe[0]}
N 780 20 810 20 {lab=nc_xdec_uio_out_7_}
C {devices/lab_pin.sym} 810 20 0 1 {name=p51 sig_type=std_logic lab=nc_xdec_uio_out_7_}
N 780 40 810 40 {lab=nc_xdec_uio_out_6_}
C {devices/lab_pin.sym} 810 40 0 1 {name=p52 sig_type=std_logic lab=nc_xdec_uio_out_6_}
N 780 60 810 60 {lab=nc_xdec_uio_out_5_}
C {devices/lab_pin.sym} 810 60 0 1 {name=p53 sig_type=std_logic lab=nc_xdec_uio_out_5_}
N 780 80 810 80 {lab=nc_xdec_uio_out_4_}
C {devices/lab_pin.sym} 810 80 0 1 {name=p54 sig_type=std_logic lab=nc_xdec_uio_out_4_}
N 780 100 810 100 {lab=nc_xdec_uio_out_3_}
C {devices/lab_pin.sym} 810 100 0 1 {name=p55 sig_type=std_logic lab=nc_xdec_uio_out_3_}
N 780 120 810 120 {lab=nc_xdec_uio_out_2_}
C {devices/lab_pin.sym} 810 120 0 1 {name=p56 sig_type=std_logic lab=nc_xdec_uio_out_2_}
N 780 140 810 140 {lab=uio_out[1]}
C {devices/lab_pin.sym} 810 140 0 1 {name=p57 sig_type=std_logic lab=uio_out[1]}
N 780 160 810 160 {lab=uio_out[0]}
C {devices/lab_pin.sym} 810 160 0 1 {name=p58 sig_type=std_logic lab=uio_out[0]}
N 780 180 810 180 {lab=uo_out[7]}
C {devices/lab_pin.sym} 810 180 0 1 {name=p59 sig_type=std_logic lab=uo_out[7]}
N 780 200 810 200 {lab=uo_out[6]}
C {devices/lab_pin.sym} 810 200 0 1 {name=p60 sig_type=std_logic lab=uo_out[6]}
N 780 220 810 220 {lab=uo_out[5]}
C {devices/lab_pin.sym} 810 220 0 1 {name=p61 sig_type=std_logic lab=uo_out[5]}
N 780 240 810 240 {lab=uo_out[4]}
C {devices/lab_pin.sym} 810 240 0 1 {name=p62 sig_type=std_logic lab=uo_out[4]}
N 780 260 810 260 {lab=uo_out[3]}
C {devices/lab_pin.sym} 810 260 0 1 {name=p63 sig_type=std_logic lab=uo_out[3]}
N 780 280 810 280 {lab=uo_out[2]}
C {devices/lab_pin.sym} 810 280 0 1 {name=p64 sig_type=std_logic lab=uo_out[2]}
N 780 300 810 300 {lab=uo_out[1]}
C {devices/lab_pin.sym} 810 300 0 1 {name=p65 sig_type=std_logic lab=uo_out[1]}
N 780 320 810 320 {lab=uo_out[0]}
C {devices/lab_pin.sym} 810 320 0 1 {name=p66 sig_type=std_logic lab=uo_out[0]}
N 780 340 810 340 {lab=VDPWR}
C {devices/lab_pin.sym} 810 340 0 1 {name=p67 sig_type=std_logic lab=VDPWR}
N 780 360 810 360 {lab=VGND}
C {devices/lab_pin.sym} 810 360 0 1 {name=p68 sig_type=std_logic lab=VGND}
C {vcm_replica.sym} 600 600 0 0 {name=xvcm}
N 420 580 390 580 {lab=ua[3]}
C {devices/lab_pin.sym} 390 580 0 0 {name=p69 sig_type=std_logic lab=ua[3]}
N 420 600 390 600 {lab=VAPWR}
C {devices/lab_pin.sym} 390 600 0 0 {name=p70 sig_type=std_logic lab=VAPWR}
N 420 620 390 620 {lab=VGND}
C {devices/lab_pin.sym} 390 620 0 0 {name=p71 sig_type=std_logic lab=VGND}
N 780 580 810 580 {lab=VAPWR}
C {devices/lab_pin.sym} 810 580 0 1 {name=p72 sig_type=std_logic lab=VAPWR}
N 780 600 810 600 {lab=VGND}
C {devices/lab_pin.sym} 810 600 0 1 {name=p73 sig_type=std_logic lab=VGND}
C {comp.sym} 600 850 0 0 {name=xcmp}
N 420 820 390 820 {lab=ua[5]}
C {devices/lab_pin.sym} 390 820 0 0 {name=p74 sig_type=std_logic lab=ua[5]}
N 420 840 390 840 {lab=ua[3]}
C {devices/lab_pin.sym} 390 840 0 0 {name=p75 sig_type=std_logic lab=ua[3]}
N 420 860 390 860 {lab=cc}
C {devices/lab_pin.sym} 390 860 0 0 {name=p76 sig_type=std_logic lab=cc}
N 420 880 390 880 {lab=q}
C {devices/lab_pin.sym} 390 880 0 0 {name=p77 sig_type=std_logic lab=q}
N 780 820 810 820 {lab=qb}
C {devices/lab_pin.sym} 810 820 0 1 {name=p78 sig_type=std_logic lab=qb}
N 780 840 810 840 {lab=VAPWR}
C {devices/lab_pin.sym} 810 840 0 1 {name=p79 sig_type=std_logic lab=VAPWR}
N 780 860 810 860 {lab=VGND}
C {devices/lab_pin.sym} 810 860 0 1 {name=p80 sig_type=std_logic lab=VGND}
C {clkgen.sym} 600 1120 0 0 {name=xclk}
N 420 1080 390 1080 {lab=ua[4]}
C {devices/lab_pin.sym} 390 1080 0 0 {name=p81 sig_type=std_logic lab=ua[4]}
N 420 1100 390 1100 {lab=p1a}
C {devices/lab_pin.sym} 390 1100 0 0 {name=p82 sig_type=std_logic lab=p1a}
N 420 1120 390 1120 {lab=p1ab}
C {devices/lab_pin.sym} 390 1120 0 0 {name=p83 sig_type=std_logic lab=p1ab}
N 420 1140 390 1140 {lab=p1}
C {devices/lab_pin.sym} 390 1140 0 0 {name=p84 sig_type=std_logic lab=p1}
N 420 1160 390 1160 {lab=p1b}
C {devices/lab_pin.sym} 390 1160 0 0 {name=p85 sig_type=std_logic lab=p1b}
N 780 1080 810 1080 {lab=p2}
C {devices/lab_pin.sym} 810 1080 0 1 {name=p86 sig_type=std_logic lab=p2}
N 780 1100 810 1100 {lab=p2b}
C {devices/lab_pin.sym} 810 1100 0 1 {name=p87 sig_type=std_logic lab=p2b}
N 780 1120 810 1120 {lab=cc}
C {devices/lab_pin.sym} 810 1120 0 1 {name=p88 sig_type=std_logic lab=cc}
N 780 1140 810 1140 {lab=VAPWR}
C {devices/lab_pin.sym} 810 1140 0 1 {name=p89 sig_type=std_logic lab=VAPWR}
N 780 1160 810 1160 {lab=VGND}
C {devices/lab_pin.sym} 810 1160 0 1 {name=p90 sig_type=std_logic lab=VGND}
C {ota_core.sym} 600 1380 0 0 {name=xota}
N 420 1360 390 1360 {lab=VAPWR}
C {devices/lab_pin.sym} 390 1360 0 0 {name=p91 sig_type=std_logic lab=VAPWR}
N 420 1380 390 1380 {lab=VGND}
C {devices/lab_pin.sym} 390 1380 0 0 {name=p92 sig_type=std_logic lab=VGND}
N 420 1400 390 1400 {lab=g}
C {devices/lab_pin.sym} 390 1400 0 0 {name=p93 sig_type=std_logic lab=g}
N 780 1360 810 1360 {lab=ua[5]}
C {devices/lab_pin.sym} 810 1360 0 1 {name=p94 sig_type=std_logic lab=ua[5]}
N 780 1380 810 1380 {lab=VAPWR}
C {devices/lab_pin.sym} 810 1380 0 1 {name=p95 sig_type=std_logic lab=VAPWR}
N 780 1400 810 1400 {lab=VGND}
C {devices/lab_pin.sym} 810 1400 0 1 {name=p96 sig_type=std_logic lab=VGND}
C {cap_array.sym} 1700 -50 0 0 {name=xcap}
N 1520 -60 1490 -60 {lab=g}
C {devices/lab_pin.sym} 1490 -60 0 0 {name=p97 sig_type=std_logic lab=g}
N 1520 -40 1490 -40 {lab=t}
C {devices/lab_pin.sym} 1490 -40 0 0 {name=p98 sig_type=std_logic lab=t}
N 1880 -60 1910 -60 {lab=b}
C {devices/lab_pin.sym} 1910 -60 0 1 {name=p99 sig_type=std_logic lab=b}
N 1880 -40 1910 -40 {lab=ua[5]}
C {devices/lab_pin.sym} 1910 -40 0 1 {name=p100 sig_type=std_logic lab=ua[5]}
C {tg_x0p5_mf.sym} 1700 180 0 0 {name=xsin}
N 1520 160 1490 160 {lab=ua[0]}
C {devices/lab_pin.sym} 1490 160 0 0 {name=p101 sig_type=std_logic lab=ua[0]}
N 1520 180 1490 180 {lab=b}
C {devices/lab_pin.sym} 1490 180 0 0 {name=p102 sig_type=std_logic lab=b}
N 1520 200 1490 200 {lab=p1}
C {devices/lab_pin.sym} 1490 200 0 0 {name=p103 sig_type=std_logic lab=p1}
N 1880 160 1910 160 {lab=p1b}
C {devices/lab_pin.sym} 1910 160 0 1 {name=p104 sig_type=std_logic lab=p1b}
N 1880 180 1910 180 {lab=VAPWR}
C {devices/lab_pin.sym} 1910 180 0 1 {name=p105 sig_type=std_logic lab=VAPWR}
N 1880 200 1910 200 {lab=VGND}
C {devices/lab_pin.sym} 1910 200 0 1 {name=p106 sig_type=std_logic lab=VGND}
C {tg_x0p5_mf.sym} 1700 420 0 0 {name=xst1}
N 1520 400 1490 400 {lab=ua[3]}
C {devices/lab_pin.sym} 1490 400 0 0 {name=p107 sig_type=std_logic lab=ua[3]}
N 1520 420 1490 420 {lab=t}
C {devices/lab_pin.sym} 1490 420 0 0 {name=p108 sig_type=std_logic lab=t}
N 1520 440 1490 440 {lab=p1a}
C {devices/lab_pin.sym} 1490 440 0 0 {name=p109 sig_type=std_logic lab=p1a}
N 1880 400 1910 400 {lab=p1ab}
C {devices/lab_pin.sym} 1910 400 0 1 {name=p110 sig_type=std_logic lab=p1ab}
N 1880 420 1910 420 {lab=VAPWR}
C {devices/lab_pin.sym} 1910 420 0 1 {name=p111 sig_type=std_logic lab=VAPWR}
N 1880 440 1910 440 {lab=VGND}
C {devices/lab_pin.sym} 1910 440 0 1 {name=p112 sig_type=std_logic lab=VGND}
C {tg_x0p5_mf.sym} 1700 660 0 0 {name=xst2}
N 1520 640 1490 640 {lab=t}
C {devices/lab_pin.sym} 1490 640 0 0 {name=p113 sig_type=std_logic lab=t}
N 1520 660 1490 660 {lab=g}
C {devices/lab_pin.sym} 1490 660 0 0 {name=p114 sig_type=std_logic lab=g}
N 1520 680 1490 680 {lab=p2}
C {devices/lab_pin.sym} 1490 680 0 0 {name=p115 sig_type=std_logic lab=p2}
N 1880 640 1910 640 {lab=p2b}
C {devices/lab_pin.sym} 1910 640 0 1 {name=p116 sig_type=std_logic lab=p2b}
N 1880 660 1910 660 {lab=VAPWR}
C {devices/lab_pin.sym} 1910 660 0 1 {name=p117 sig_type=std_logic lab=VAPWR}
N 1880 680 1910 680 {lab=VGND}
C {devices/lab_pin.sym} 1910 680 0 1 {name=p118 sig_type=std_logic lab=VGND}
C {tg_x0p5_mf.sym} 1700 900 0 0 {name=xsb2}
N 1520 880 1490 880 {lab=dac}
C {devices/lab_pin.sym} 1490 880 0 0 {name=p119 sig_type=std_logic lab=dac}
N 1520 900 1490 900 {lab=b}
C {devices/lab_pin.sym} 1490 900 0 0 {name=p120 sig_type=std_logic lab=b}
N 1520 920 1490 920 {lab=p2}
C {devices/lab_pin.sym} 1490 920 0 0 {name=p121 sig_type=std_logic lab=p2}
N 1880 880 1910 880 {lab=p2b}
C {devices/lab_pin.sym} 1910 880 0 1 {name=p122 sig_type=std_logic lab=p2b}
N 1880 900 1910 900 {lab=VAPWR}
C {devices/lab_pin.sym} 1910 900 0 1 {name=p123 sig_type=std_logic lab=VAPWR}
N 1880 920 1910 920 {lab=VGND}
C {devices/lab_pin.sym} 1910 920 0 1 {name=p124 sig_type=std_logic lab=VGND}
C {tg_x0p5_mf.sym} 1700 1140 0 0 {name=xdp}
N 1520 1120 1490 1120 {lab=ua[1]}
C {devices/lab_pin.sym} 1490 1120 0 0 {name=p125 sig_type=std_logic lab=ua[1]}
N 1520 1140 1490 1140 {lab=dac}
C {devices/lab_pin.sym} 1490 1140 0 0 {name=p126 sig_type=std_logic lab=dac}
N 1520 1160 1490 1160 {lab=q}
C {devices/lab_pin.sym} 1490 1160 0 0 {name=p127 sig_type=std_logic lab=q}
N 1880 1120 1910 1120 {lab=qb}
C {devices/lab_pin.sym} 1910 1120 0 1 {name=p128 sig_type=std_logic lab=qb}
N 1880 1140 1910 1140 {lab=VAPWR}
C {devices/lab_pin.sym} 1910 1140 0 1 {name=p129 sig_type=std_logic lab=VAPWR}
N 1880 1160 1910 1160 {lab=VGND}
C {devices/lab_pin.sym} 1910 1160 0 1 {name=p130 sig_type=std_logic lab=VGND}
C {tg_x0p5_mf.sym} 1700 1380 0 0 {name=xdn}
N 1520 1360 1490 1360 {lab=ua[2]}
C {devices/lab_pin.sym} 1490 1360 0 0 {name=p131 sig_type=std_logic lab=ua[2]}
N 1520 1380 1490 1380 {lab=dac}
C {devices/lab_pin.sym} 1490 1380 0 0 {name=p132 sig_type=std_logic lab=dac}
N 1520 1400 1490 1400 {lab=qb}
C {devices/lab_pin.sym} 1490 1400 0 0 {name=p133 sig_type=std_logic lab=qb}
N 1880 1360 1910 1360 {lab=q}
C {devices/lab_pin.sym} 1910 1360 0 1 {name=p134 sig_type=std_logic lab=q}
N 1880 1380 1910 1380 {lab=VAPWR}
C {devices/lab_pin.sym} 1910 1380 0 1 {name=p135 sig_type=std_logic lab=VAPWR}
N 1880 1400 1910 1400 {lab=VGND}
C {devices/lab_pin.sym} 1910 1400 0 1 {name=p136 sig_type=std_logic lab=VGND}
C {lvl_dn.sym} 2800 -50 0 0 {name=xls1}
N 2620 -60 2590 -60 {lab=ua[4]}
C {devices/lab_pin.sym} 2590 -60 0 0 {name=p137 sig_type=std_logic lab=ua[4]}
N 2620 -40 2590 -40 {lab=clkd}
C {devices/lab_pin.sym} 2590 -40 0 0 {name=p138 sig_type=std_logic lab=clkd}
N 2980 -60 3010 -60 {lab=VDPWR}
C {devices/lab_pin.sym} 3010 -60 0 1 {name=p139 sig_type=std_logic lab=VDPWR}
N 2980 -40 3010 -40 {lab=VGND}
C {devices/lab_pin.sym} 3010 -40 0 1 {name=p140 sig_type=std_logic lab=VGND}
C {lvl_dn.sym} 2800 170 0 0 {name=xls2}
N 2620 160 2590 160 {lab=q}
C {devices/lab_pin.sym} 2590 160 0 0 {name=p141 sig_type=std_logic lab=q}
N 2620 180 2590 180 {lab=qd}
C {devices/lab_pin.sym} 2590 180 0 0 {name=p142 sig_type=std_logic lab=qd}
N 2980 160 3010 160 {lab=VDPWR}
C {devices/lab_pin.sym} 3010 160 0 1 {name=p143 sig_type=std_logic lab=VDPWR}
N 2980 180 3010 180 {lab=VGND}
C {devices/lab_pin.sym} 3010 180 0 1 {name=p144 sig_type=std_logic lab=VGND}
