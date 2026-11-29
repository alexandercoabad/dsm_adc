v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
E {}
T {comp - generated from comp_sch.spice (nets connected by labels)} -300 -150 0 0 0.4 0.4 {}
C {devices/iopin.sym} -300 0 0 0 {name=p1 lab=inp}
C {devices/iopin.sym} -300 30 0 0 {name=p2 lab=inn}
C {devices/iopin.sym} -300 60 0 0 {name=p3 lab=clk}
C {devices/iopin.sym} -300 90 0 0 {name=p4 lab=q}
C {devices/iopin.sym} -300 120 0 0 {name=p5 lab=qb}
C {devices/iopin.sym} -300 150 0 0 {name=p6 lab=vdda}
C {devices/iopin.sym} -300 180 0 0 {name=p7 lab=gnd}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 0 0 0 0 {name=cmt_0 L=0.5 W=8.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=nfet_g5v0d10v5 spiceprefix=X}
N 20 -30 50 -30 {lab=ctail}
C {devices/lab_pin.sym} 50 -30 0 1 {name=p8 sig_type=std_logic lab=ctail}
N 20 30 50 30 {lab=gnd}
C {devices/lab_pin.sym} 50 30 0 1 {name=p9 sig_type=std_logic lab=gnd}
N -20 0 -50 0 {lab=clk}
C {devices/lab_pin.sym} -50 0 0 0 {name=p10 sig_type=std_logic lab=clk}
N 20 0 50 0 {lab=gnd}
C {devices/lab_pin.sym} 50 0 0 1 {name=p11 sig_type=std_logic lab=gnd}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 0 140 0 0 {name=cm1_0 L=0.5 W=8.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=nfet_g5v0d10v5 spiceprefix=X}
N 20 110 50 110 {lab=cx1}
C {devices/lab_pin.sym} 50 110 0 1 {name=p12 sig_type=std_logic lab=cx1}
N 20 170 50 170 {lab=ctail}
C {devices/lab_pin.sym} 50 170 0 1 {name=p13 sig_type=std_logic lab=ctail}
N -20 140 -50 140 {lab=inp}
C {devices/lab_pin.sym} -50 140 0 0 {name=p14 sig_type=std_logic lab=inp}
N 20 140 50 140 {lab=gnd}
C {devices/lab_pin.sym} 50 140 0 1 {name=p15 sig_type=std_logic lab=gnd}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 0 280 0 0 {name=cm2_0 L=0.5 W=8.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=nfet_g5v0d10v5 spiceprefix=X}
N 20 250 50 250 {lab=cx2}
C {devices/lab_pin.sym} 50 250 0 1 {name=p16 sig_type=std_logic lab=cx2}
N 20 310 50 310 {lab=ctail}
C {devices/lab_pin.sym} 50 310 0 1 {name=p17 sig_type=std_logic lab=ctail}
N -20 280 -50 280 {lab=inn}
C {devices/lab_pin.sym} -50 280 0 0 {name=p18 sig_type=std_logic lab=inn}
N 20 280 50 280 {lab=gnd}
C {devices/lab_pin.sym} 50 280 0 1 {name=p19 sig_type=std_logic lab=gnd}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 0 420 0 0 {name=cm3_0 L=0.5 W=4.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=nfet_g5v0d10v5 spiceprefix=X}
N 20 390 50 390 {lab=con}
C {devices/lab_pin.sym} 50 390 0 1 {name=p20 sig_type=std_logic lab=con}
N 20 450 50 450 {lab=cx1}
C {devices/lab_pin.sym} 50 450 0 1 {name=p21 sig_type=std_logic lab=cx1}
N -20 420 -50 420 {lab=cop}
C {devices/lab_pin.sym} -50 420 0 0 {name=p22 sig_type=std_logic lab=cop}
N 20 420 50 420 {lab=gnd}
C {devices/lab_pin.sym} 50 420 0 1 {name=p23 sig_type=std_logic lab=gnd}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 0 560 0 0 {name=cm4_0 L=0.5 W=4.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=nfet_g5v0d10v5 spiceprefix=X}
N 20 530 50 530 {lab=cop}
C {devices/lab_pin.sym} 50 530 0 1 {name=p24 sig_type=std_logic lab=cop}
N 20 590 50 590 {lab=cx2}
C {devices/lab_pin.sym} 50 590 0 1 {name=p25 sig_type=std_logic lab=cx2}
N -20 560 -50 560 {lab=con}
C {devices/lab_pin.sym} -50 560 0 0 {name=p26 sig_type=std_logic lab=con}
N 20 560 50 560 {lab=gnd}
C {devices/lab_pin.sym} 50 560 0 1 {name=p27 sig_type=std_logic lab=gnd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 0 700 0 0 {name=cm5_0 L=0.5 W=8.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
N 20 670 50 670 {lab=vdda}
C {devices/lab_pin.sym} 50 670 0 1 {name=p28 sig_type=std_logic lab=vdda}
N 20 730 50 730 {lab=con}
C {devices/lab_pin.sym} 50 730 0 1 {name=p29 sig_type=std_logic lab=con}
N -20 700 -50 700 {lab=cop}
C {devices/lab_pin.sym} -50 700 0 0 {name=p30 sig_type=std_logic lab=cop}
N 20 700 50 700 {lab=vdda}
C {devices/lab_pin.sym} 50 700 0 1 {name=p31 sig_type=std_logic lab=vdda}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 0 840 0 0 {name=cm6_0 L=0.5 W=8.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
N 20 810 50 810 {lab=vdda}
C {devices/lab_pin.sym} 50 810 0 1 {name=p32 sig_type=std_logic lab=vdda}
N 20 870 50 870 {lab=cop}
C {devices/lab_pin.sym} 50 870 0 1 {name=p33 sig_type=std_logic lab=cop}
N -20 840 -50 840 {lab=con}
C {devices/lab_pin.sym} -50 840 0 0 {name=p34 sig_type=std_logic lab=con}
N 20 840 50 840 {lab=vdda}
C {devices/lab_pin.sym} 50 840 0 1 {name=p35 sig_type=std_logic lab=vdda}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 300 0 0 0 {name=cm7_0 L=0.5 W=2.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
N 320 -30 350 -30 {lab=vdda}
C {devices/lab_pin.sym} 350 -30 0 1 {name=p36 sig_type=std_logic lab=vdda}
N 320 30 350 30 {lab=con}
C {devices/lab_pin.sym} 350 30 0 1 {name=p37 sig_type=std_logic lab=con}
N 280 0 250 0 {lab=clk}
C {devices/lab_pin.sym} 250 0 0 0 {name=p38 sig_type=std_logic lab=clk}
N 320 0 350 0 {lab=vdda}
C {devices/lab_pin.sym} 350 0 0 1 {name=p39 sig_type=std_logic lab=vdda}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 300 140 0 0 {name=cm8_0 L=0.5 W=2.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
N 320 110 350 110 {lab=vdda}
C {devices/lab_pin.sym} 350 110 0 1 {name=p40 sig_type=std_logic lab=vdda}
N 320 170 350 170 {lab=cop}
C {devices/lab_pin.sym} 350 170 0 1 {name=p41 sig_type=std_logic lab=cop}
N 280 140 250 140 {lab=clk}
C {devices/lab_pin.sym} 250 140 0 0 {name=p42 sig_type=std_logic lab=clk}
N 320 140 350 140 {lab=vdda}
C {devices/lab_pin.sym} 350 140 0 1 {name=p43 sig_type=std_logic lab=vdda}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 300 280 0 0 {name=cm9_0 L=0.5 W=2.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
N 320 250 350 250 {lab=vdda}
C {devices/lab_pin.sym} 350 250 0 1 {name=p44 sig_type=std_logic lab=vdda}
N 320 310 350 310 {lab=cx1}
C {devices/lab_pin.sym} 350 310 0 1 {name=p45 sig_type=std_logic lab=cx1}
N 280 280 250 280 {lab=clk}
C {devices/lab_pin.sym} 250 280 0 0 {name=p46 sig_type=std_logic lab=clk}
N 320 280 350 280 {lab=vdda}
C {devices/lab_pin.sym} 350 280 0 1 {name=p47 sig_type=std_logic lab=vdda}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 300 420 0 0 {name=cm10_0 L=0.5 W=2.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
N 320 390 350 390 {lab=vdda}
C {devices/lab_pin.sym} 350 390 0 1 {name=p48 sig_type=std_logic lab=vdda}
N 320 450 350 450 {lab=cx2}
C {devices/lab_pin.sym} 350 450 0 1 {name=p49 sig_type=std_logic lab=cx2}
N 280 420 250 420 {lab=clk}
C {devices/lab_pin.sym} 250 420 0 0 {name=p50 sig_type=std_logic lab=clk}
N 320 420 350 420 {lab=vdda}
C {devices/lab_pin.sym} 350 420 0 1 {name=p51 sig_type=std_logic lab=vdda}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 300 560 0 0 {name=ciso1n_0 L=0.5 W=1.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=nfet_g5v0d10v5 spiceprefix=X}
N 320 530 350 530 {lab=conn}
C {devices/lab_pin.sym} 350 530 0 1 {name=p52 sig_type=std_logic lab=conn}
N 320 590 350 590 {lab=gnd}
C {devices/lab_pin.sym} 350 590 0 1 {name=p53 sig_type=std_logic lab=gnd}
N 280 560 250 560 {lab=con}
C {devices/lab_pin.sym} 250 560 0 0 {name=p54 sig_type=std_logic lab=con}
N 320 560 350 560 {lab=gnd}
C {devices/lab_pin.sym} 350 560 0 1 {name=p55 sig_type=std_logic lab=gnd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 300 700 0 0 {name=ciso1p_0 L=0.5 W=2.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
N 320 670 350 670 {lab=vdda}
C {devices/lab_pin.sym} 350 670 0 1 {name=p56 sig_type=std_logic lab=vdda}
N 320 730 350 730 {lab=conn}
C {devices/lab_pin.sym} 350 730 0 1 {name=p57 sig_type=std_logic lab=conn}
N 280 700 250 700 {lab=con}
C {devices/lab_pin.sym} 250 700 0 0 {name=p58 sig_type=std_logic lab=con}
N 320 700 350 700 {lab=vdda}
C {devices/lab_pin.sym} 350 700 0 1 {name=p59 sig_type=std_logic lab=vdda}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 300 840 0 0 {name=ciso2n_0 L=0.5 W=1.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=nfet_g5v0d10v5 spiceprefix=X}
N 320 810 350 810 {lab=copn}
C {devices/lab_pin.sym} 350 810 0 1 {name=p60 sig_type=std_logic lab=copn}
N 320 870 350 870 {lab=gnd}
C {devices/lab_pin.sym} 350 870 0 1 {name=p61 sig_type=std_logic lab=gnd}
N 280 840 250 840 {lab=cop}
C {devices/lab_pin.sym} 250 840 0 0 {name=p62 sig_type=std_logic lab=cop}
N 320 840 350 840 {lab=gnd}
C {devices/lab_pin.sym} 350 840 0 1 {name=p63 sig_type=std_logic lab=gnd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 600 0 0 0 {name=ciso2p_0 L=0.5 W=2.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
N 620 -30 650 -30 {lab=vdda}
C {devices/lab_pin.sym} 650 -30 0 1 {name=p64 sig_type=std_logic lab=vdda}
N 620 30 650 30 {lab=copn}
C {devices/lab_pin.sym} 650 30 0 1 {name=p65 sig_type=std_logic lab=copn}
N 580 0 550 0 {lab=cop}
C {devices/lab_pin.sym} 550 0 0 0 {name=p66 sig_type=std_logic lab=cop}
N 620 0 650 0 {lab=vdda}
C {devices/lab_pin.sym} 650 0 0 1 {name=p67 sig_type=std_logic lab=vdda}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 600 140 0 0 {name=cs1na_0 L=0.5 W=1.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=nfet_g5v0d10v5 spiceprefix=X}
N 620 110 650 110 {lab=cQ}
C {devices/lab_pin.sym} 650 110 0 1 {name=p68 sig_type=std_logic lab=cQ}
N 620 170 650 170 {lab=gnd}
C {devices/lab_pin.sym} 650 170 0 1 {name=p69 sig_type=std_logic lab=gnd}
N 580 140 550 140 {lab=copn}
C {devices/lab_pin.sym} 550 140 0 0 {name=p70 sig_type=std_logic lab=copn}
N 620 140 650 140 {lab=gnd}
C {devices/lab_pin.sym} 650 140 0 1 {name=p71 sig_type=std_logic lab=gnd}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 600 280 0 0 {name=cs1nb_0 L=0.5 W=1.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=nfet_g5v0d10v5 spiceprefix=X}
N 620 250 650 250 {lab=cQ}
C {devices/lab_pin.sym} 650 250 0 1 {name=p72 sig_type=std_logic lab=cQ}
N 620 310 650 310 {lab=gnd}
C {devices/lab_pin.sym} 650 310 0 1 {name=p73 sig_type=std_logic lab=gnd}
N 580 280 550 280 {lab=cQb}
C {devices/lab_pin.sym} 550 280 0 0 {name=p74 sig_type=std_logic lab=cQb}
N 620 280 650 280 {lab=gnd}
C {devices/lab_pin.sym} 650 280 0 1 {name=p75 sig_type=std_logic lab=gnd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 600 420 0 0 {name=cs1pa_0 L=0.5 W=4.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
N 620 390 650 390 {lab=vdda}
C {devices/lab_pin.sym} 650 390 0 1 {name=p76 sig_type=std_logic lab=vdda}
N 620 450 650 450 {lab=cs1_m}
C {devices/lab_pin.sym} 650 450 0 1 {name=p77 sig_type=std_logic lab=cs1_m}
N 580 420 550 420 {lab=copn}
C {devices/lab_pin.sym} 550 420 0 0 {name=p78 sig_type=std_logic lab=copn}
N 620 420 650 420 {lab=vdda}
C {devices/lab_pin.sym} 650 420 0 1 {name=p79 sig_type=std_logic lab=vdda}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 600 560 0 0 {name=cs1pb_0 L=0.5 W=4.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
N 620 530 650 530 {lab=cs1_m}
C {devices/lab_pin.sym} 650 530 0 1 {name=p80 sig_type=std_logic lab=cs1_m}
N 620 590 650 590 {lab=cQ}
C {devices/lab_pin.sym} 650 590 0 1 {name=p81 sig_type=std_logic lab=cQ}
N 580 560 550 560 {lab=cQb}
C {devices/lab_pin.sym} 550 560 0 0 {name=p82 sig_type=std_logic lab=cQb}
N 620 560 650 560 {lab=vdda}
C {devices/lab_pin.sym} 650 560 0 1 {name=p83 sig_type=std_logic lab=vdda}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 600 700 0 0 {name=cs2na_0 L=0.5 W=1.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=nfet_g5v0d10v5 spiceprefix=X}
N 620 670 650 670 {lab=cQb}
C {devices/lab_pin.sym} 650 670 0 1 {name=p84 sig_type=std_logic lab=cQb}
N 620 730 650 730 {lab=gnd}
C {devices/lab_pin.sym} 650 730 0 1 {name=p85 sig_type=std_logic lab=gnd}
N 580 700 550 700 {lab=conn}
C {devices/lab_pin.sym} 550 700 0 0 {name=p86 sig_type=std_logic lab=conn}
N 620 700 650 700 {lab=gnd}
C {devices/lab_pin.sym} 650 700 0 1 {name=p87 sig_type=std_logic lab=gnd}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 600 840 0 0 {name=cs2nb_0 L=0.5 W=1.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=nfet_g5v0d10v5 spiceprefix=X}
N 620 810 650 810 {lab=cQb}
C {devices/lab_pin.sym} 650 810 0 1 {name=p88 sig_type=std_logic lab=cQb}
N 620 870 650 870 {lab=gnd}
C {devices/lab_pin.sym} 650 870 0 1 {name=p89 sig_type=std_logic lab=gnd}
N 580 840 550 840 {lab=cQ}
C {devices/lab_pin.sym} 550 840 0 0 {name=p90 sig_type=std_logic lab=cQ}
N 620 840 650 840 {lab=gnd}
C {devices/lab_pin.sym} 650 840 0 1 {name=p91 sig_type=std_logic lab=gnd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 900 0 0 0 {name=cs2pa_0 L=0.5 W=4.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
N 920 -30 950 -30 {lab=vdda}
C {devices/lab_pin.sym} 950 -30 0 1 {name=p92 sig_type=std_logic lab=vdda}
N 920 30 950 30 {lab=cs2_m}
C {devices/lab_pin.sym} 950 30 0 1 {name=p93 sig_type=std_logic lab=cs2_m}
N 880 0 850 0 {lab=conn}
C {devices/lab_pin.sym} 850 0 0 0 {name=p94 sig_type=std_logic lab=conn}
N 920 0 950 0 {lab=vdda}
C {devices/lab_pin.sym} 950 0 0 1 {name=p95 sig_type=std_logic lab=vdda}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 900 140 0 0 {name=cs2pb_0 L=0.5 W=4.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
N 920 110 950 110 {lab=cs2_m}
C {devices/lab_pin.sym} 950 110 0 1 {name=p96 sig_type=std_logic lab=cs2_m}
N 920 170 950 170 {lab=cQb}
C {devices/lab_pin.sym} 950 170 0 1 {name=p97 sig_type=std_logic lab=cQb}
N 880 140 850 140 {lab=cQ}
C {devices/lab_pin.sym} 850 140 0 0 {name=p98 sig_type=std_logic lab=cQ}
N 920 140 950 140 {lab=vdda}
C {devices/lab_pin.sym} 950 140 0 1 {name=p99 sig_type=std_logic lab=vdda}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 900 280 0 0 {name=cb1n_0 L=0.5 W=8.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=nfet_g5v0d10v5 spiceprefix=X}
N 920 250 950 250 {lab=qb}
C {devices/lab_pin.sym} 950 250 0 1 {name=p100 sig_type=std_logic lab=qb}
N 920 310 950 310 {lab=gnd}
C {devices/lab_pin.sym} 950 310 0 1 {name=p101 sig_type=std_logic lab=gnd}
N 880 280 850 280 {lab=cQ}
C {devices/lab_pin.sym} 850 280 0 0 {name=p102 sig_type=std_logic lab=cQ}
N 920 280 950 280 {lab=gnd}
C {devices/lab_pin.sym} 950 280 0 1 {name=p103 sig_type=std_logic lab=gnd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 900 420 0 0 {name=cb1p_0 L=0.5 W=12.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
N 920 390 950 390 {lab=vdda}
C {devices/lab_pin.sym} 950 390 0 1 {name=p104 sig_type=std_logic lab=vdda}
N 920 450 950 450 {lab=qb}
C {devices/lab_pin.sym} 950 450 0 1 {name=p105 sig_type=std_logic lab=qb}
N 880 420 850 420 {lab=cQ}
C {devices/lab_pin.sym} 850 420 0 0 {name=p106 sig_type=std_logic lab=cQ}
N 920 420 950 420 {lab=vdda}
C {devices/lab_pin.sym} 950 420 0 1 {name=p107 sig_type=std_logic lab=vdda}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 900 560 0 0 {name=cb1p_1 L=0.5 W=12.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
N 920 530 950 530 {lab=vdda}
C {devices/lab_pin.sym} 950 530 0 1 {name=p108 sig_type=std_logic lab=vdda}
N 920 590 950 590 {lab=qb}
C {devices/lab_pin.sym} 950 590 0 1 {name=p109 sig_type=std_logic lab=qb}
N 880 560 850 560 {lab=cQ}
C {devices/lab_pin.sym} 850 560 0 0 {name=p110 sig_type=std_logic lab=cQ}
N 920 560 950 560 {lab=vdda}
C {devices/lab_pin.sym} 950 560 0 1 {name=p111 sig_type=std_logic lab=vdda}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 900 700 0 0 {name=cb2n_0 L=0.5 W=8.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=nfet_g5v0d10v5 spiceprefix=X}
N 920 670 950 670 {lab=q}
C {devices/lab_pin.sym} 950 670 0 1 {name=p112 sig_type=std_logic lab=q}
N 920 730 950 730 {lab=gnd}
C {devices/lab_pin.sym} 950 730 0 1 {name=p113 sig_type=std_logic lab=gnd}
N 880 700 850 700 {lab=cQb}
C {devices/lab_pin.sym} 850 700 0 0 {name=p114 sig_type=std_logic lab=cQb}
N 920 700 950 700 {lab=gnd}
C {devices/lab_pin.sym} 950 700 0 1 {name=p115 sig_type=std_logic lab=gnd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 900 840 0 0 {name=cb2p_0 L=0.5 W=12.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
N 920 810 950 810 {lab=vdda}
C {devices/lab_pin.sym} 950 810 0 1 {name=p116 sig_type=std_logic lab=vdda}
N 920 870 950 870 {lab=q}
C {devices/lab_pin.sym} 950 870 0 1 {name=p117 sig_type=std_logic lab=q}
N 880 840 850 840 {lab=cQb}
C {devices/lab_pin.sym} 850 840 0 0 {name=p118 sig_type=std_logic lab=cQb}
N 920 840 950 840 {lab=vdda}
C {devices/lab_pin.sym} 950 840 0 1 {name=p119 sig_type=std_logic lab=vdda}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1200 0 0 0 {name=cb2p_1 L=0.5 W=12.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
N 1220 -30 1250 -30 {lab=vdda}
C {devices/lab_pin.sym} 1250 -30 0 1 {name=p120 sig_type=std_logic lab=vdda}
N 1220 30 1250 30 {lab=q}
C {devices/lab_pin.sym} 1250 30 0 1 {name=p121 sig_type=std_logic lab=q}
N 1180 0 1150 0 {lab=cQb}
C {devices/lab_pin.sym} 1150 0 0 0 {name=p122 sig_type=std_logic lab=cQb}
N 1220 0 1250 0 {lab=vdda}
C {devices/lab_pin.sym} 1250 0 0 1 {name=p123 sig_type=std_logic lab=vdda}
