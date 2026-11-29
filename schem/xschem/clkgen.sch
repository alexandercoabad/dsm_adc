v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
E {}
T {clkgen - generated from clkgen_sch.spice (nets connected by labels)} -300 -150 0 0 0.4 0.4 {}
C {devices/iopin.sym} -300 0 0 0 {name=p1 lab=clk}
C {devices/iopin.sym} -300 30 0 0 {name=p2 lab=p1a}
C {devices/iopin.sym} -300 60 0 0 {name=p3 lab=p1ab}
C {devices/iopin.sym} -300 90 0 0 {name=p4 lab=p1}
C {devices/iopin.sym} -300 120 0 0 {name=p5 lab=p1b}
C {devices/iopin.sym} -300 150 0 0 {name=p6 lab=p2}
C {devices/iopin.sym} -300 180 0 0 {name=p7 lab=p2b}
C {devices/iopin.sym} -300 210 0 0 {name=p8 lab=cc}
C {devices/iopin.sym} -300 240 0 0 {name=p9 lab=vdda}
C {devices/iopin.sym} -300 270 0 0 {name=p10 lab=gnd}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 0 0 0 0 {name=gckn_0 L=0.5 W=2.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=nfet_g5v0d10v5 spiceprefix=X}
N 20 -30 50 -30 {lab=gclkb}
C {devices/lab_pin.sym} 50 -30 0 1 {name=p11 sig_type=std_logic lab=gclkb}
N 20 30 50 30 {lab=gnd}
C {devices/lab_pin.sym} 50 30 0 1 {name=p12 sig_type=std_logic lab=gnd}
N -20 0 -50 0 {lab=clk}
C {devices/lab_pin.sym} -50 0 0 0 {name=p13 sig_type=std_logic lab=clk}
N 20 0 50 0 {lab=gnd}
C {devices/lab_pin.sym} 50 0 0 1 {name=p14 sig_type=std_logic lab=gnd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 0 140 0 0 {name=gckp_0 L=0.5 W=6.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
N 20 110 50 110 {lab=vdda}
C {devices/lab_pin.sym} 50 110 0 1 {name=p15 sig_type=std_logic lab=vdda}
N 20 170 50 170 {lab=gclkb}
C {devices/lab_pin.sym} 50 170 0 1 {name=p16 sig_type=std_logic lab=gclkb}
N -20 140 -50 140 {lab=clk}
C {devices/lab_pin.sym} -50 140 0 0 {name=p17 sig_type=std_logic lab=clk}
N 20 140 50 140 {lab=vdda}
C {devices/lab_pin.sym} 50 140 0 1 {name=p18 sig_type=std_logic lab=vdda}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 0 280 0 0 {name=gn1na_0 L=0.5 W=2.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=nfet_g5v0d10v5 spiceprefix=X}
N 20 250 50 250 {lab=gp1r}
C {devices/lab_pin.sym} 50 250 0 1 {name=p19 sig_type=std_logic lab=gp1r}
N 20 310 50 310 {lab=gnd}
C {devices/lab_pin.sym} 50 310 0 1 {name=p20 sig_type=std_logic lab=gnd}
N -20 280 -50 280 {lab=gclkb}
C {devices/lab_pin.sym} -50 280 0 0 {name=p21 sig_type=std_logic lab=gclkb}
N 20 280 50 280 {lab=gnd}
C {devices/lab_pin.sym} 50 280 0 1 {name=p22 sig_type=std_logic lab=gnd}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 0 420 0 0 {name=gn1nb_0 L=0.5 W=2.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=nfet_g5v0d10v5 spiceprefix=X}
N 20 390 50 390 {lab=gp1r}
C {devices/lab_pin.sym} 50 390 0 1 {name=p23 sig_type=std_logic lab=gp1r}
N 20 450 50 450 {lab=gnd}
C {devices/lab_pin.sym} 50 450 0 1 {name=p24 sig_type=std_logic lab=gnd}
N -20 420 -50 420 {lab=gp2d}
C {devices/lab_pin.sym} -50 420 0 0 {name=p25 sig_type=std_logic lab=gp2d}
N 20 420 50 420 {lab=gnd}
C {devices/lab_pin.sym} 50 420 0 1 {name=p26 sig_type=std_logic lab=gnd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 0 560 0 0 {name=gn1pa_0 L=0.5 W=12.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
N 20 530 50 530 {lab=vdda}
C {devices/lab_pin.sym} 50 530 0 1 {name=p27 sig_type=std_logic lab=vdda}
N 20 590 50 590 {lab=gn1_m}
C {devices/lab_pin.sym} 50 590 0 1 {name=p28 sig_type=std_logic lab=gn1_m}
N -20 560 -50 560 {lab=gclkb}
C {devices/lab_pin.sym} -50 560 0 0 {name=p29 sig_type=std_logic lab=gclkb}
N 20 560 50 560 {lab=vdda}
C {devices/lab_pin.sym} 50 560 0 1 {name=p30 sig_type=std_logic lab=vdda}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 0 700 0 0 {name=gn1pb_0 L=0.5 W=12.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
N 20 670 50 670 {lab=gn1_m}
C {devices/lab_pin.sym} 50 670 0 1 {name=p31 sig_type=std_logic lab=gn1_m}
N 20 730 50 730 {lab=gp1r}
C {devices/lab_pin.sym} 50 730 0 1 {name=p32 sig_type=std_logic lab=gp1r}
N -20 700 -50 700 {lab=gp2d}
C {devices/lab_pin.sym} -50 700 0 0 {name=p33 sig_type=std_logic lab=gp2d}
N 20 700 50 700 {lab=vdda}
C {devices/lab_pin.sym} 50 700 0 1 {name=p34 sig_type=std_logic lab=vdda}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 0 840 0 0 {name=gn2na_0 L=0.5 W=2.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=nfet_g5v0d10v5 spiceprefix=X}
N 20 810 50 810 {lab=gp2r}
C {devices/lab_pin.sym} 50 810 0 1 {name=p35 sig_type=std_logic lab=gp2r}
N 20 870 50 870 {lab=gnd}
C {devices/lab_pin.sym} 50 870 0 1 {name=p36 sig_type=std_logic lab=gnd}
N -20 840 -50 840 {lab=clk}
C {devices/lab_pin.sym} -50 840 0 0 {name=p37 sig_type=std_logic lab=clk}
N 20 840 50 840 {lab=gnd}
C {devices/lab_pin.sym} 50 840 0 1 {name=p38 sig_type=std_logic lab=gnd}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 300 0 0 0 {name=gn2nb_0 L=0.5 W=2.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=nfet_g5v0d10v5 spiceprefix=X}
N 320 -30 350 -30 {lab=gp2r}
C {devices/lab_pin.sym} 350 -30 0 1 {name=p39 sig_type=std_logic lab=gp2r}
N 320 30 350 30 {lab=gnd}
C {devices/lab_pin.sym} 350 30 0 1 {name=p40 sig_type=std_logic lab=gnd}
N 280 0 250 0 {lab=gp1d}
C {devices/lab_pin.sym} 250 0 0 0 {name=p41 sig_type=std_logic lab=gp1d}
N 320 0 350 0 {lab=gnd}
C {devices/lab_pin.sym} 350 0 0 1 {name=p42 sig_type=std_logic lab=gnd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 300 140 0 0 {name=gn2pa_0 L=0.5 W=12.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
N 320 110 350 110 {lab=vdda}
C {devices/lab_pin.sym} 350 110 0 1 {name=p43 sig_type=std_logic lab=vdda}
N 320 170 350 170 {lab=gn2_m}
C {devices/lab_pin.sym} 350 170 0 1 {name=p44 sig_type=std_logic lab=gn2_m}
N 280 140 250 140 {lab=clk}
C {devices/lab_pin.sym} 250 140 0 0 {name=p45 sig_type=std_logic lab=clk}
N 320 140 350 140 {lab=vdda}
C {devices/lab_pin.sym} 350 140 0 1 {name=p46 sig_type=std_logic lab=vdda}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 300 280 0 0 {name=gn2pb_0 L=0.5 W=12.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
N 320 250 350 250 {lab=gn2_m}
C {devices/lab_pin.sym} 350 250 0 1 {name=p47 sig_type=std_logic lab=gn2_m}
N 320 310 350 310 {lab=gp2r}
C {devices/lab_pin.sym} 350 310 0 1 {name=p48 sig_type=std_logic lab=gp2r}
N 280 280 250 280 {lab=gp1d}
C {devices/lab_pin.sym} 250 280 0 0 {name=p49 sig_type=std_logic lab=gp1d}
N 320 280 350 280 {lab=vdda}
C {devices/lab_pin.sym} 350 280 0 1 {name=p50 sig_type=std_logic lab=vdda}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 300 420 0 0 {name=gdg1i0n_0 L=4.0 W=1.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=nfet_g5v0d10v5 spiceprefix=X}
N 320 390 350 390 {lab=gdg1_d0}
C {devices/lab_pin.sym} 350 390 0 1 {name=p51 sig_type=std_logic lab=gdg1_d0}
N 320 450 350 450 {lab=gnd}
C {devices/lab_pin.sym} 350 450 0 1 {name=p52 sig_type=std_logic lab=gnd}
N 280 420 250 420 {lab=p1}
C {devices/lab_pin.sym} 250 420 0 0 {name=p53 sig_type=std_logic lab=p1}
N 320 420 350 420 {lab=gnd}
C {devices/lab_pin.sym} 350 420 0 1 {name=p54 sig_type=std_logic lab=gnd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 300 560 0 0 {name=gdg1i0p_0 L=4.0 W=2.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
N 320 530 350 530 {lab=vdda}
C {devices/lab_pin.sym} 350 530 0 1 {name=p55 sig_type=std_logic lab=vdda}
N 320 590 350 590 {lab=gdg1_d0}
C {devices/lab_pin.sym} 350 590 0 1 {name=p56 sig_type=std_logic lab=gdg1_d0}
N 280 560 250 560 {lab=p1}
C {devices/lab_pin.sym} 250 560 0 0 {name=p57 sig_type=std_logic lab=p1}
N 320 560 350 560 {lab=vdda}
C {devices/lab_pin.sym} 350 560 0 1 {name=p58 sig_type=std_logic lab=vdda}
C {sky130_fd_pr/cap_mim_m3_1.sym} 300 700 0 0 {name=Cgdg1_0 model=cap_mim_m3_1 W=3.0 L=3.0 MF=1 spiceprefix=X}
N 300 670 270 670 {lab=gdg1_d0}
C {devices/lab_pin.sym} 270 670 0 0 {name=p59 sig_type=std_logic lab=gdg1_d0}
N 300 730 270 730 {lab=gnd}
C {devices/lab_pin.sym} 270 730 0 0 {name=p60 sig_type=std_logic lab=gnd}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 300 840 0 0 {name=gdg1i1n_0 L=4.0 W=1.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=nfet_g5v0d10v5 spiceprefix=X}
N 320 810 350 810 {lab=gp1d}
C {devices/lab_pin.sym} 350 810 0 1 {name=p61 sig_type=std_logic lab=gp1d}
N 320 870 350 870 {lab=gnd}
C {devices/lab_pin.sym} 350 870 0 1 {name=p62 sig_type=std_logic lab=gnd}
N 280 840 250 840 {lab=gdg1_d0}
C {devices/lab_pin.sym} 250 840 0 0 {name=p63 sig_type=std_logic lab=gdg1_d0}
N 320 840 350 840 {lab=gnd}
C {devices/lab_pin.sym} 350 840 0 1 {name=p64 sig_type=std_logic lab=gnd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 600 0 0 0 {name=gdg1i1p_0 L=4.0 W=2.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
N 620 -30 650 -30 {lab=vdda}
C {devices/lab_pin.sym} 650 -30 0 1 {name=p65 sig_type=std_logic lab=vdda}
N 620 30 650 30 {lab=gp1d}
C {devices/lab_pin.sym} 650 30 0 1 {name=p66 sig_type=std_logic lab=gp1d}
N 580 0 550 0 {lab=gdg1_d0}
C {devices/lab_pin.sym} 550 0 0 0 {name=p67 sig_type=std_logic lab=gdg1_d0}
N 620 0 650 0 {lab=vdda}
C {devices/lab_pin.sym} 650 0 0 1 {name=p68 sig_type=std_logic lab=vdda}
C {sky130_fd_pr/cap_mim_m3_1.sym} 600 140 0 0 {name=Cgdg1_1 model=cap_mim_m3_1 W=3.0 L=3.0 MF=1 spiceprefix=X}
N 600 110 570 110 {lab=gp1d}
C {devices/lab_pin.sym} 570 110 0 0 {name=p69 sig_type=std_logic lab=gp1d}
N 600 170 570 170 {lab=gnd}
C {devices/lab_pin.sym} 570 170 0 0 {name=p70 sig_type=std_logic lab=gnd}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 600 280 0 0 {name=gdg2i0n_0 L=4.0 W=1.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=nfet_g5v0d10v5 spiceprefix=X}
N 620 250 650 250 {lab=gdg2_d0}
C {devices/lab_pin.sym} 650 250 0 1 {name=p71 sig_type=std_logic lab=gdg2_d0}
N 620 310 650 310 {lab=gnd}
C {devices/lab_pin.sym} 650 310 0 1 {name=p72 sig_type=std_logic lab=gnd}
N 580 280 550 280 {lab=p2}
C {devices/lab_pin.sym} 550 280 0 0 {name=p73 sig_type=std_logic lab=p2}
N 620 280 650 280 {lab=gnd}
C {devices/lab_pin.sym} 650 280 0 1 {name=p74 sig_type=std_logic lab=gnd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 600 420 0 0 {name=gdg2i0p_0 L=4.0 W=2.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
N 620 390 650 390 {lab=vdda}
C {devices/lab_pin.sym} 650 390 0 1 {name=p75 sig_type=std_logic lab=vdda}
N 620 450 650 450 {lab=gdg2_d0}
C {devices/lab_pin.sym} 650 450 0 1 {name=p76 sig_type=std_logic lab=gdg2_d0}
N 580 420 550 420 {lab=p2}
C {devices/lab_pin.sym} 550 420 0 0 {name=p77 sig_type=std_logic lab=p2}
N 620 420 650 420 {lab=vdda}
C {devices/lab_pin.sym} 650 420 0 1 {name=p78 sig_type=std_logic lab=vdda}
C {sky130_fd_pr/cap_mim_m3_1.sym} 600 560 0 0 {name=Cgdg2_0 model=cap_mim_m3_1 W=3.0 L=3.0 MF=1 spiceprefix=X}
N 600 530 570 530 {lab=gdg2_d0}
C {devices/lab_pin.sym} 570 530 0 0 {name=p79 sig_type=std_logic lab=gdg2_d0}
N 600 590 570 590 {lab=gnd}
C {devices/lab_pin.sym} 570 590 0 0 {name=p80 sig_type=std_logic lab=gnd}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 600 700 0 0 {name=gdg2i1n_0 L=4.0 W=1.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=nfet_g5v0d10v5 spiceprefix=X}
N 620 670 650 670 {lab=gp2d}
C {devices/lab_pin.sym} 650 670 0 1 {name=p81 sig_type=std_logic lab=gp2d}
N 620 730 650 730 {lab=gnd}
C {devices/lab_pin.sym} 650 730 0 1 {name=p82 sig_type=std_logic lab=gnd}
N 580 700 550 700 {lab=gdg2_d0}
C {devices/lab_pin.sym} 550 700 0 0 {name=p83 sig_type=std_logic lab=gdg2_d0}
N 620 700 650 700 {lab=gnd}
C {devices/lab_pin.sym} 650 700 0 1 {name=p84 sig_type=std_logic lab=gnd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 600 840 0 0 {name=gdg2i1p_0 L=4.0 W=2.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
N 620 810 650 810 {lab=vdda}
C {devices/lab_pin.sym} 650 810 0 1 {name=p85 sig_type=std_logic lab=vdda}
N 620 870 650 870 {lab=gp2d}
C {devices/lab_pin.sym} 650 870 0 1 {name=p86 sig_type=std_logic lab=gp2d}
N 580 840 550 840 {lab=gdg2_d0}
C {devices/lab_pin.sym} 550 840 0 0 {name=p87 sig_type=std_logic lab=gdg2_d0}
N 620 840 650 840 {lab=vdda}
C {devices/lab_pin.sym} 650 840 0 1 {name=p88 sig_type=std_logic lab=vdda}
C {sky130_fd_pr/cap_mim_m3_1.sym} 900 0 0 0 {name=Cgdg2_1 model=cap_mim_m3_1 W=3.0 L=3.0 MF=1 spiceprefix=X}
N 900 -30 870 -30 {lab=gp2d}
C {devices/lab_pin.sym} 870 -30 0 0 {name=p89 sig_type=std_logic lab=gp2d}
N 900 30 870 30 {lab=gnd}
C {devices/lab_pin.sym} 870 30 0 0 {name=p90 sig_type=std_logic lab=gnd}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 900 140 0 0 {name=ga1n_0 L=0.5 W=4.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=nfet_g5v0d10v5 spiceprefix=X}
N 920 110 950 110 {lab=gp1an}
C {devices/lab_pin.sym} 950 110 0 1 {name=p91 sig_type=std_logic lab=gp1an}
N 920 170 950 170 {lab=gnd}
C {devices/lab_pin.sym} 950 170 0 1 {name=p92 sig_type=std_logic lab=gnd}
N 880 140 850 140 {lab=gp1r}
C {devices/lab_pin.sym} 850 140 0 0 {name=p93 sig_type=std_logic lab=gp1r}
N 920 140 950 140 {lab=gnd}
C {devices/lab_pin.sym} 950 140 0 1 {name=p94 sig_type=std_logic lab=gnd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 900 280 0 0 {name=ga1p_0 L=0.5 W=12.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
N 920 250 950 250 {lab=vdda}
C {devices/lab_pin.sym} 950 250 0 1 {name=p95 sig_type=std_logic lab=vdda}
N 920 310 950 310 {lab=gp1an}
C {devices/lab_pin.sym} 950 310 0 1 {name=p96 sig_type=std_logic lab=gp1an}
N 880 280 850 280 {lab=gp1r}
C {devices/lab_pin.sym} 850 280 0 0 {name=p97 sig_type=std_logic lab=gp1r}
N 920 280 950 280 {lab=vdda}
C {devices/lab_pin.sym} 950 280 0 1 {name=p98 sig_type=std_logic lab=vdda}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 900 420 0 0 {name=ga2n_0 L=0.5 W=8.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=nfet_g5v0d10v5 spiceprefix=X}
N 920 390 950 390 {lab=p1a}
C {devices/lab_pin.sym} 950 390 0 1 {name=p99 sig_type=std_logic lab=p1a}
N 920 450 950 450 {lab=gnd}
C {devices/lab_pin.sym} 950 450 0 1 {name=p100 sig_type=std_logic lab=gnd}
N 880 420 850 420 {lab=gp1an}
C {devices/lab_pin.sym} 850 420 0 0 {name=p101 sig_type=std_logic lab=gp1an}
N 920 420 950 420 {lab=gnd}
C {devices/lab_pin.sym} 950 420 0 1 {name=p102 sig_type=std_logic lab=gnd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 900 560 0 0 {name=ga2p_0 L=0.5 W=12.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
N 920 530 950 530 {lab=vdda}
C {devices/lab_pin.sym} 950 530 0 1 {name=p103 sig_type=std_logic lab=vdda}
N 920 590 950 590 {lab=p1a}
C {devices/lab_pin.sym} 950 590 0 1 {name=p104 sig_type=std_logic lab=p1a}
N 880 560 850 560 {lab=gp1an}
C {devices/lab_pin.sym} 850 560 0 0 {name=p105 sig_type=std_logic lab=gp1an}
N 920 560 950 560 {lab=vdda}
C {devices/lab_pin.sym} 950 560 0 1 {name=p106 sig_type=std_logic lab=vdda}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 900 700 0 0 {name=ga2p_1 L=0.5 W=12.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
N 920 670 950 670 {lab=vdda}
C {devices/lab_pin.sym} 950 670 0 1 {name=p107 sig_type=std_logic lab=vdda}
N 920 730 950 730 {lab=p1a}
C {devices/lab_pin.sym} 950 730 0 1 {name=p108 sig_type=std_logic lab=p1a}
N 880 700 850 700 {lab=gp1an}
C {devices/lab_pin.sym} 850 700 0 0 {name=p109 sig_type=std_logic lab=gp1an}
N 920 700 950 700 {lab=vdda}
C {devices/lab_pin.sym} 950 700 0 1 {name=p110 sig_type=std_logic lab=vdda}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 900 840 0 0 {name=ga3n_0 L=0.5 W=8.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=nfet_g5v0d10v5 spiceprefix=X}
N 920 810 950 810 {lab=p1ab}
C {devices/lab_pin.sym} 950 810 0 1 {name=p111 sig_type=std_logic lab=p1ab}
N 920 870 950 870 {lab=gnd}
C {devices/lab_pin.sym} 950 870 0 1 {name=p112 sig_type=std_logic lab=gnd}
N 880 840 850 840 {lab=p1a}
C {devices/lab_pin.sym} 850 840 0 0 {name=p113 sig_type=std_logic lab=p1a}
N 920 840 950 840 {lab=gnd}
C {devices/lab_pin.sym} 950 840 0 1 {name=p114 sig_type=std_logic lab=gnd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1200 0 0 0 {name=ga3p_0 L=0.5 W=12.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
N 1220 -30 1250 -30 {lab=vdda}
C {devices/lab_pin.sym} 1250 -30 0 1 {name=p115 sig_type=std_logic lab=vdda}
N 1220 30 1250 30 {lab=p1ab}
C {devices/lab_pin.sym} 1250 30 0 1 {name=p116 sig_type=std_logic lab=p1ab}
N 1180 0 1150 0 {lab=p1a}
C {devices/lab_pin.sym} 1150 0 0 0 {name=p117 sig_type=std_logic lab=p1a}
N 1220 0 1250 0 {lab=vdda}
C {devices/lab_pin.sym} 1250 0 0 1 {name=p118 sig_type=std_logic lab=vdda}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1200 140 0 0 {name=ga3p_1 L=0.5 W=12.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
N 1220 110 1250 110 {lab=vdda}
C {devices/lab_pin.sym} 1250 110 0 1 {name=p119 sig_type=std_logic lab=vdda}
N 1220 170 1250 170 {lab=p1ab}
C {devices/lab_pin.sym} 1250 170 0 1 {name=p120 sig_type=std_logic lab=p1ab}
N 1180 140 1150 140 {lab=p1a}
C {devices/lab_pin.sym} 1150 140 0 0 {name=p121 sig_type=std_logic lab=p1a}
N 1220 140 1250 140 {lab=vdda}
C {devices/lab_pin.sym} 1250 140 0 1 {name=p122 sig_type=std_logic lab=vdda}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 1200 280 0 0 {name=gdei0n_0 L=4.0 W=1.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=nfet_g5v0d10v5 spiceprefix=X}
N 1220 250 1250 250 {lab=gde_d0}
C {devices/lab_pin.sym} 1250 250 0 1 {name=p123 sig_type=std_logic lab=gde_d0}
N 1220 310 1250 310 {lab=gnd}
C {devices/lab_pin.sym} 1250 310 0 1 {name=p124 sig_type=std_logic lab=gnd}
N 1180 280 1150 280 {lab=p1a}
C {devices/lab_pin.sym} 1150 280 0 0 {name=p125 sig_type=std_logic lab=p1a}
N 1220 280 1250 280 {lab=gnd}
C {devices/lab_pin.sym} 1250 280 0 1 {name=p126 sig_type=std_logic lab=gnd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1200 420 0 0 {name=gdei0p_0 L=4.0 W=2.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
N 1220 390 1250 390 {lab=vdda}
C {devices/lab_pin.sym} 1250 390 0 1 {name=p127 sig_type=std_logic lab=vdda}
N 1220 450 1250 450 {lab=gde_d0}
C {devices/lab_pin.sym} 1250 450 0 1 {name=p128 sig_type=std_logic lab=gde_d0}
N 1180 420 1150 420 {lab=p1a}
C {devices/lab_pin.sym} 1150 420 0 0 {name=p129 sig_type=std_logic lab=p1a}
N 1220 420 1250 420 {lab=vdda}
C {devices/lab_pin.sym} 1250 420 0 1 {name=p130 sig_type=std_logic lab=vdda}
C {sky130_fd_pr/cap_mim_m3_1.sym} 1200 560 0 0 {name=Cgde_0 model=cap_mim_m3_1 W=3.0 L=3.0 MF=1 spiceprefix=X}
N 1200 530 1170 530 {lab=gde_d0}
C {devices/lab_pin.sym} 1170 530 0 0 {name=p131 sig_type=std_logic lab=gde_d0}
N 1200 590 1170 590 {lab=gnd}
C {devices/lab_pin.sym} 1170 590 0 0 {name=p132 sig_type=std_logic lab=gnd}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 1200 700 0 0 {name=gdei1n_0 L=4.0 W=1.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=nfet_g5v0d10v5 spiceprefix=X}
N 1220 670 1250 670 {lab=gp1e}
C {devices/lab_pin.sym} 1250 670 0 1 {name=p133 sig_type=std_logic lab=gp1e}
N 1220 730 1250 730 {lab=gnd}
C {devices/lab_pin.sym} 1250 730 0 1 {name=p134 sig_type=std_logic lab=gnd}
N 1180 700 1150 700 {lab=gde_d0}
C {devices/lab_pin.sym} 1150 700 0 0 {name=p135 sig_type=std_logic lab=gde_d0}
N 1220 700 1250 700 {lab=gnd}
C {devices/lab_pin.sym} 1250 700 0 1 {name=p136 sig_type=std_logic lab=gnd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1200 840 0 0 {name=gdei1p_0 L=4.0 W=2.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
N 1220 810 1250 810 {lab=vdda}
C {devices/lab_pin.sym} 1250 810 0 1 {name=p137 sig_type=std_logic lab=vdda}
N 1220 870 1250 870 {lab=gp1e}
C {devices/lab_pin.sym} 1250 870 0 1 {name=p138 sig_type=std_logic lab=gp1e}
N 1180 840 1150 840 {lab=gde_d0}
C {devices/lab_pin.sym} 1150 840 0 0 {name=p139 sig_type=std_logic lab=gde_d0}
N 1220 840 1250 840 {lab=vdda}
C {devices/lab_pin.sym} 1250 840 0 1 {name=p140 sig_type=std_logic lab=vdda}
C {sky130_fd_pr/cap_mim_m3_1.sym} 1500 0 0 0 {name=Cgde_1 model=cap_mim_m3_1 W=3.0 L=3.0 MF=1 spiceprefix=X}
N 1500 -30 1470 -30 {lab=gp1e}
C {devices/lab_pin.sym} 1470 -30 0 0 {name=p141 sig_type=std_logic lab=gp1e}
N 1500 30 1470 30 {lab=gnd}
C {devices/lab_pin.sym} 1470 30 0 0 {name=p142 sig_type=std_logic lab=gnd}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 1500 140 0 0 {name=ge1n_0 L=0.5 W=4.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=nfet_g5v0d10v5 spiceprefix=X}
N 1520 110 1550 110 {lab=gp1en}
C {devices/lab_pin.sym} 1550 110 0 1 {name=p143 sig_type=std_logic lab=gp1en}
N 1520 170 1550 170 {lab=gnd}
C {devices/lab_pin.sym} 1550 170 0 1 {name=p144 sig_type=std_logic lab=gnd}
N 1480 140 1450 140 {lab=gp1e}
C {devices/lab_pin.sym} 1450 140 0 0 {name=p145 sig_type=std_logic lab=gp1e}
N 1520 140 1550 140 {lab=gnd}
C {devices/lab_pin.sym} 1550 140 0 1 {name=p146 sig_type=std_logic lab=gnd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1500 280 0 0 {name=ge1p_0 L=0.5 W=12.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
N 1520 250 1550 250 {lab=vdda}
C {devices/lab_pin.sym} 1550 250 0 1 {name=p147 sig_type=std_logic lab=vdda}
N 1520 310 1550 310 {lab=gp1en}
C {devices/lab_pin.sym} 1550 310 0 1 {name=p148 sig_type=std_logic lab=gp1en}
N 1480 280 1450 280 {lab=gp1e}
C {devices/lab_pin.sym} 1450 280 0 0 {name=p149 sig_type=std_logic lab=gp1e}
N 1520 280 1550 280 {lab=vdda}
C {devices/lab_pin.sym} 1550 280 0 1 {name=p150 sig_type=std_logic lab=vdda}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 1500 420 0 0 {name=ge2n_0 L=0.5 W=8.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=nfet_g5v0d10v5 spiceprefix=X}
N 1520 390 1550 390 {lab=p1}
C {devices/lab_pin.sym} 1550 390 0 1 {name=p151 sig_type=std_logic lab=p1}
N 1520 450 1550 450 {lab=gnd}
C {devices/lab_pin.sym} 1550 450 0 1 {name=p152 sig_type=std_logic lab=gnd}
N 1480 420 1450 420 {lab=gp1en}
C {devices/lab_pin.sym} 1450 420 0 0 {name=p153 sig_type=std_logic lab=gp1en}
N 1520 420 1550 420 {lab=gnd}
C {devices/lab_pin.sym} 1550 420 0 1 {name=p154 sig_type=std_logic lab=gnd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1500 560 0 0 {name=ge2p_0 L=0.5 W=12.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
N 1520 530 1550 530 {lab=vdda}
C {devices/lab_pin.sym} 1550 530 0 1 {name=p155 sig_type=std_logic lab=vdda}
N 1520 590 1550 590 {lab=p1}
C {devices/lab_pin.sym} 1550 590 0 1 {name=p156 sig_type=std_logic lab=p1}
N 1480 560 1450 560 {lab=gp1en}
C {devices/lab_pin.sym} 1450 560 0 0 {name=p157 sig_type=std_logic lab=gp1en}
N 1520 560 1550 560 {lab=vdda}
C {devices/lab_pin.sym} 1550 560 0 1 {name=p158 sig_type=std_logic lab=vdda}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1500 700 0 0 {name=ge2p_1 L=0.5 W=12.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
N 1520 670 1550 670 {lab=vdda}
C {devices/lab_pin.sym} 1550 670 0 1 {name=p159 sig_type=std_logic lab=vdda}
N 1520 730 1550 730 {lab=p1}
C {devices/lab_pin.sym} 1550 730 0 1 {name=p160 sig_type=std_logic lab=p1}
N 1480 700 1450 700 {lab=gp1en}
C {devices/lab_pin.sym} 1450 700 0 0 {name=p161 sig_type=std_logic lab=gp1en}
N 1520 700 1550 700 {lab=vdda}
C {devices/lab_pin.sym} 1550 700 0 1 {name=p162 sig_type=std_logic lab=vdda}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 1500 840 0 0 {name=ge3n_0 L=0.5 W=8.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=nfet_g5v0d10v5 spiceprefix=X}
N 1520 810 1550 810 {lab=p1b}
C {devices/lab_pin.sym} 1550 810 0 1 {name=p163 sig_type=std_logic lab=p1b}
N 1520 870 1550 870 {lab=gnd}
C {devices/lab_pin.sym} 1550 870 0 1 {name=p164 sig_type=std_logic lab=gnd}
N 1480 840 1450 840 {lab=p1}
C {devices/lab_pin.sym} 1450 840 0 0 {name=p165 sig_type=std_logic lab=p1}
N 1520 840 1550 840 {lab=gnd}
C {devices/lab_pin.sym} 1550 840 0 1 {name=p166 sig_type=std_logic lab=gnd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1800 0 0 0 {name=ge3p_0 L=0.5 W=12.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
N 1820 -30 1850 -30 {lab=vdda}
C {devices/lab_pin.sym} 1850 -30 0 1 {name=p167 sig_type=std_logic lab=vdda}
N 1820 30 1850 30 {lab=p1b}
C {devices/lab_pin.sym} 1850 30 0 1 {name=p168 sig_type=std_logic lab=p1b}
N 1780 0 1750 0 {lab=p1}
C {devices/lab_pin.sym} 1750 0 0 0 {name=p169 sig_type=std_logic lab=p1}
N 1820 0 1850 0 {lab=vdda}
C {devices/lab_pin.sym} 1850 0 0 1 {name=p170 sig_type=std_logic lab=vdda}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1800 140 0 0 {name=ge3p_1 L=0.5 W=12.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
N 1820 110 1850 110 {lab=vdda}
C {devices/lab_pin.sym} 1850 110 0 1 {name=p171 sig_type=std_logic lab=vdda}
N 1820 170 1850 170 {lab=p1b}
C {devices/lab_pin.sym} 1850 170 0 1 {name=p172 sig_type=std_logic lab=p1b}
N 1780 140 1750 140 {lab=p1}
C {devices/lab_pin.sym} 1750 140 0 0 {name=p173 sig_type=std_logic lab=p1}
N 1820 140 1850 140 {lab=vdda}
C {devices/lab_pin.sym} 1850 140 0 1 {name=p174 sig_type=std_logic lab=vdda}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 1800 280 0 0 {name=gb1n_0 L=0.5 W=4.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=nfet_g5v0d10v5 spiceprefix=X}
N 1820 250 1850 250 {lab=gp2n}
C {devices/lab_pin.sym} 1850 250 0 1 {name=p175 sig_type=std_logic lab=gp2n}
N 1820 310 1850 310 {lab=gnd}
C {devices/lab_pin.sym} 1850 310 0 1 {name=p176 sig_type=std_logic lab=gnd}
N 1780 280 1750 280 {lab=gp2r}
C {devices/lab_pin.sym} 1750 280 0 0 {name=p177 sig_type=std_logic lab=gp2r}
N 1820 280 1850 280 {lab=gnd}
C {devices/lab_pin.sym} 1850 280 0 1 {name=p178 sig_type=std_logic lab=gnd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1800 420 0 0 {name=gb1p_0 L=0.5 W=12.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
N 1820 390 1850 390 {lab=vdda}
C {devices/lab_pin.sym} 1850 390 0 1 {name=p179 sig_type=std_logic lab=vdda}
N 1820 450 1850 450 {lab=gp2n}
C {devices/lab_pin.sym} 1850 450 0 1 {name=p180 sig_type=std_logic lab=gp2n}
N 1780 420 1750 420 {lab=gp2r}
C {devices/lab_pin.sym} 1750 420 0 0 {name=p181 sig_type=std_logic lab=gp2r}
N 1820 420 1850 420 {lab=vdda}
C {devices/lab_pin.sym} 1850 420 0 1 {name=p182 sig_type=std_logic lab=vdda}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 1800 560 0 0 {name=gb2n_0 L=0.5 W=8.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=nfet_g5v0d10v5 spiceprefix=X}
N 1820 530 1850 530 {lab=p2}
C {devices/lab_pin.sym} 1850 530 0 1 {name=p183 sig_type=std_logic lab=p2}
N 1820 590 1850 590 {lab=gnd}
C {devices/lab_pin.sym} 1850 590 0 1 {name=p184 sig_type=std_logic lab=gnd}
N 1780 560 1750 560 {lab=gp2n}
C {devices/lab_pin.sym} 1750 560 0 0 {name=p185 sig_type=std_logic lab=gp2n}
N 1820 560 1850 560 {lab=gnd}
C {devices/lab_pin.sym} 1850 560 0 1 {name=p186 sig_type=std_logic lab=gnd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1800 700 0 0 {name=gb2p_0 L=0.5 W=12.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
N 1820 670 1850 670 {lab=vdda}
C {devices/lab_pin.sym} 1850 670 0 1 {name=p187 sig_type=std_logic lab=vdda}
N 1820 730 1850 730 {lab=p2}
C {devices/lab_pin.sym} 1850 730 0 1 {name=p188 sig_type=std_logic lab=p2}
N 1780 700 1750 700 {lab=gp2n}
C {devices/lab_pin.sym} 1750 700 0 0 {name=p189 sig_type=std_logic lab=gp2n}
N 1820 700 1850 700 {lab=vdda}
C {devices/lab_pin.sym} 1850 700 0 1 {name=p190 sig_type=std_logic lab=vdda}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 1800 840 0 0 {name=gb2p_1 L=0.5 W=12.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
N 1820 810 1850 810 {lab=vdda}
C {devices/lab_pin.sym} 1850 810 0 1 {name=p191 sig_type=std_logic lab=vdda}
N 1820 870 1850 870 {lab=p2}
C {devices/lab_pin.sym} 1850 870 0 1 {name=p192 sig_type=std_logic lab=p2}
N 1780 840 1750 840 {lab=gp2n}
C {devices/lab_pin.sym} 1750 840 0 0 {name=p193 sig_type=std_logic lab=gp2n}
N 1820 840 1850 840 {lab=vdda}
C {devices/lab_pin.sym} 1850 840 0 1 {name=p194 sig_type=std_logic lab=vdda}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 2100 0 0 0 {name=gb3n_0 L=0.5 W=8.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=nfet_g5v0d10v5 spiceprefix=X}
N 2120 -30 2150 -30 {lab=p2b}
C {devices/lab_pin.sym} 2150 -30 0 1 {name=p195 sig_type=std_logic lab=p2b}
N 2120 30 2150 30 {lab=gnd}
C {devices/lab_pin.sym} 2150 30 0 1 {name=p196 sig_type=std_logic lab=gnd}
N 2080 0 2050 0 {lab=p2}
C {devices/lab_pin.sym} 2050 0 0 0 {name=p197 sig_type=std_logic lab=p2}
N 2120 0 2150 0 {lab=gnd}
C {devices/lab_pin.sym} 2150 0 0 1 {name=p198 sig_type=std_logic lab=gnd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 2100 140 0 0 {name=gb3p_0 L=0.5 W=12.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
N 2120 110 2150 110 {lab=vdda}
C {devices/lab_pin.sym} 2150 110 0 1 {name=p199 sig_type=std_logic lab=vdda}
N 2120 170 2150 170 {lab=p2b}
C {devices/lab_pin.sym} 2150 170 0 1 {name=p200 sig_type=std_logic lab=p2b}
N 2080 140 2050 140 {lab=p2}
C {devices/lab_pin.sym} 2050 140 0 0 {name=p201 sig_type=std_logic lab=p2}
N 2120 140 2150 140 {lab=vdda}
C {devices/lab_pin.sym} 2150 140 0 1 {name=p202 sig_type=std_logic lab=vdda}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 2100 280 0 0 {name=gb3p_1 L=0.5 W=12.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
N 2120 250 2150 250 {lab=vdda}
C {devices/lab_pin.sym} 2150 250 0 1 {name=p203 sig_type=std_logic lab=vdda}
N 2120 310 2150 310 {lab=p2b}
C {devices/lab_pin.sym} 2150 310 0 1 {name=p204 sig_type=std_logic lab=p2b}
N 2080 280 2050 280 {lab=p2}
C {devices/lab_pin.sym} 2050 280 0 0 {name=p205 sig_type=std_logic lab=p2}
N 2120 280 2150 280 {lab=vdda}
C {devices/lab_pin.sym} 2150 280 0 1 {name=p206 sig_type=std_logic lab=vdda}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 2100 420 0 0 {name=gdci0n_0 L=4.0 W=1.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=nfet_g5v0d10v5 spiceprefix=X}
N 2120 390 2150 390 {lab=gdc_d0}
C {devices/lab_pin.sym} 2150 390 0 1 {name=p207 sig_type=std_logic lab=gdc_d0}
N 2120 450 2150 450 {lab=gnd}
C {devices/lab_pin.sym} 2150 450 0 1 {name=p208 sig_type=std_logic lab=gnd}
N 2080 420 2050 420 {lab=p1a}
C {devices/lab_pin.sym} 2050 420 0 0 {name=p209 sig_type=std_logic lab=p1a}
N 2120 420 2150 420 {lab=gnd}
C {devices/lab_pin.sym} 2150 420 0 1 {name=p210 sig_type=std_logic lab=gnd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 2100 560 0 0 {name=gdci0p_0 L=4.0 W=2.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
N 2120 530 2150 530 {lab=vdda}
C {devices/lab_pin.sym} 2150 530 0 1 {name=p211 sig_type=std_logic lab=vdda}
N 2120 590 2150 590 {lab=gdc_d0}
C {devices/lab_pin.sym} 2150 590 0 1 {name=p212 sig_type=std_logic lab=gdc_d0}
N 2080 560 2050 560 {lab=p1a}
C {devices/lab_pin.sym} 2050 560 0 0 {name=p213 sig_type=std_logic lab=p1a}
N 2120 560 2150 560 {lab=vdda}
C {devices/lab_pin.sym} 2150 560 0 1 {name=p214 sig_type=std_logic lab=vdda}
C {sky130_fd_pr/cap_mim_m3_1.sym} 2100 700 0 0 {name=Cgdc_0 model=cap_mim_m3_1 W=5.32 L=5.32 MF=1 spiceprefix=X}
N 2100 670 2070 670 {lab=gdc_d0}
C {devices/lab_pin.sym} 2070 670 0 0 {name=p215 sig_type=std_logic lab=gdc_d0}
N 2100 730 2070 730 {lab=gnd}
C {devices/lab_pin.sym} 2070 730 0 0 {name=p216 sig_type=std_logic lab=gnd}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 2100 840 0 0 {name=gdci1n_0 L=4.0 W=1.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=nfet_g5v0d10v5 spiceprefix=X}
N 2120 810 2150 810 {lab=gdc_d1}
C {devices/lab_pin.sym} 2150 810 0 1 {name=p217 sig_type=std_logic lab=gdc_d1}
N 2120 870 2150 870 {lab=gnd}
C {devices/lab_pin.sym} 2150 870 0 1 {name=p218 sig_type=std_logic lab=gnd}
N 2080 840 2050 840 {lab=gdc_d0}
C {devices/lab_pin.sym} 2050 840 0 0 {name=p219 sig_type=std_logic lab=gdc_d0}
N 2120 840 2150 840 {lab=gnd}
C {devices/lab_pin.sym} 2150 840 0 1 {name=p220 sig_type=std_logic lab=gnd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 2400 0 0 0 {name=gdci1p_0 L=4.0 W=2.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
N 2420 -30 2450 -30 {lab=vdda}
C {devices/lab_pin.sym} 2450 -30 0 1 {name=p221 sig_type=std_logic lab=vdda}
N 2420 30 2450 30 {lab=gdc_d1}
C {devices/lab_pin.sym} 2450 30 0 1 {name=p222 sig_type=std_logic lab=gdc_d1}
N 2380 0 2350 0 {lab=gdc_d0}
C {devices/lab_pin.sym} 2350 0 0 0 {name=p223 sig_type=std_logic lab=gdc_d0}
N 2420 0 2450 0 {lab=vdda}
C {devices/lab_pin.sym} 2450 0 0 1 {name=p224 sig_type=std_logic lab=vdda}
C {sky130_fd_pr/cap_mim_m3_1.sym} 2400 140 0 0 {name=Cgdc_1 model=cap_mim_m3_1 W=5.32 L=5.32 MF=1 spiceprefix=X}
N 2400 110 2370 110 {lab=gdc_d1}
C {devices/lab_pin.sym} 2370 110 0 0 {name=p225 sig_type=std_logic lab=gdc_d1}
N 2400 170 2370 170 {lab=gnd}
C {devices/lab_pin.sym} 2370 170 0 0 {name=p226 sig_type=std_logic lab=gnd}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 2400 280 0 0 {name=gdci2n_0 L=4.0 W=1.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=nfet_g5v0d10v5 spiceprefix=X}
N 2420 250 2450 250 {lab=gdc_d2}
C {devices/lab_pin.sym} 2450 250 0 1 {name=p227 sig_type=std_logic lab=gdc_d2}
N 2420 310 2450 310 {lab=gnd}
C {devices/lab_pin.sym} 2450 310 0 1 {name=p228 sig_type=std_logic lab=gnd}
N 2380 280 2350 280 {lab=gdc_d1}
C {devices/lab_pin.sym} 2350 280 0 0 {name=p229 sig_type=std_logic lab=gdc_d1}
N 2420 280 2450 280 {lab=gnd}
C {devices/lab_pin.sym} 2450 280 0 1 {name=p230 sig_type=std_logic lab=gnd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 2400 420 0 0 {name=gdci2p_0 L=4.0 W=2.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
N 2420 390 2450 390 {lab=vdda}
C {devices/lab_pin.sym} 2450 390 0 1 {name=p231 sig_type=std_logic lab=vdda}
N 2420 450 2450 450 {lab=gdc_d2}
C {devices/lab_pin.sym} 2450 450 0 1 {name=p232 sig_type=std_logic lab=gdc_d2}
N 2380 420 2350 420 {lab=gdc_d1}
C {devices/lab_pin.sym} 2350 420 0 0 {name=p233 sig_type=std_logic lab=gdc_d1}
N 2420 420 2450 420 {lab=vdda}
C {devices/lab_pin.sym} 2450 420 0 1 {name=p234 sig_type=std_logic lab=vdda}
C {sky130_fd_pr/cap_mim_m3_1.sym} 2400 560 0 0 {name=Cgdc_2 model=cap_mim_m3_1 W=5.32 L=5.32 MF=1 spiceprefix=X}
N 2400 530 2370 530 {lab=gdc_d2}
C {devices/lab_pin.sym} 2370 530 0 0 {name=p235 sig_type=std_logic lab=gdc_d2}
N 2400 590 2370 590 {lab=gnd}
C {devices/lab_pin.sym} 2370 590 0 0 {name=p236 sig_type=std_logic lab=gnd}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 2400 700 0 0 {name=gdci3n_0 L=4.0 W=1.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=nfet_g5v0d10v5 spiceprefix=X}
N 2420 670 2450 670 {lab=gp1c}
C {devices/lab_pin.sym} 2450 670 0 1 {name=p237 sig_type=std_logic lab=gp1c}
N 2420 730 2450 730 {lab=gnd}
C {devices/lab_pin.sym} 2450 730 0 1 {name=p238 sig_type=std_logic lab=gnd}
N 2380 700 2350 700 {lab=gdc_d2}
C {devices/lab_pin.sym} 2350 700 0 0 {name=p239 sig_type=std_logic lab=gdc_d2}
N 2420 700 2450 700 {lab=gnd}
C {devices/lab_pin.sym} 2450 700 0 1 {name=p240 sig_type=std_logic lab=gnd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 2400 840 0 0 {name=gdci3p_0 L=4.0 W=2.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
N 2420 810 2450 810 {lab=vdda}
C {devices/lab_pin.sym} 2450 810 0 1 {name=p241 sig_type=std_logic lab=vdda}
N 2420 870 2450 870 {lab=gp1c}
C {devices/lab_pin.sym} 2450 870 0 1 {name=p242 sig_type=std_logic lab=gp1c}
N 2380 840 2350 840 {lab=gdc_d2}
C {devices/lab_pin.sym} 2350 840 0 0 {name=p243 sig_type=std_logic lab=gdc_d2}
N 2420 840 2450 840 {lab=vdda}
C {devices/lab_pin.sym} 2450 840 0 1 {name=p244 sig_type=std_logic lab=vdda}
C {sky130_fd_pr/cap_mim_m3_1.sym} 2700 0 0 0 {name=Cgdc_3 model=cap_mim_m3_1 W=5.32 L=5.32 MF=1 spiceprefix=X}
N 2700 -30 2670 -30 {lab=gp1c}
C {devices/lab_pin.sym} 2670 -30 0 0 {name=p245 sig_type=std_logic lab=gp1c}
N 2700 30 2670 30 {lab=gnd}
C {devices/lab_pin.sym} 2670 30 0 0 {name=p246 sig_type=std_logic lab=gnd}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 2700 140 0 0 {name=gcnna_0 L=0.5 W=4.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=nfet_g5v0d10v5 spiceprefix=X}
N 2720 110 2750 110 {lab=gccn}
C {devices/lab_pin.sym} 2750 110 0 1 {name=p247 sig_type=std_logic lab=gccn}
N 2720 170 2750 170 {lab=gcn_m}
C {devices/lab_pin.sym} 2750 170 0 1 {name=p248 sig_type=std_logic lab=gcn_m}
N 2680 140 2650 140 {lab=p1a}
C {devices/lab_pin.sym} 2650 140 0 0 {name=p249 sig_type=std_logic lab=p1a}
N 2720 140 2750 140 {lab=gnd}
C {devices/lab_pin.sym} 2750 140 0 1 {name=p250 sig_type=std_logic lab=gnd}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 2700 280 0 0 {name=gcnnb_0 L=0.5 W=4.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=nfet_g5v0d10v5 spiceprefix=X}
N 2720 250 2750 250 {lab=gcn_m}
C {devices/lab_pin.sym} 2750 250 0 1 {name=p251 sig_type=std_logic lab=gcn_m}
N 2720 310 2750 310 {lab=gnd}
C {devices/lab_pin.sym} 2750 310 0 1 {name=p252 sig_type=std_logic lab=gnd}
N 2680 280 2650 280 {lab=gp1c}
C {devices/lab_pin.sym} 2650 280 0 0 {name=p253 sig_type=std_logic lab=gp1c}
N 2720 280 2750 280 {lab=gnd}
C {devices/lab_pin.sym} 2750 280 0 1 {name=p254 sig_type=std_logic lab=gnd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 2700 420 0 0 {name=gcnpa_0 L=0.5 W=6.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
N 2720 390 2750 390 {lab=vdda}
C {devices/lab_pin.sym} 2750 390 0 1 {name=p255 sig_type=std_logic lab=vdda}
N 2720 450 2750 450 {lab=gccn}
C {devices/lab_pin.sym} 2750 450 0 1 {name=p256 sig_type=std_logic lab=gccn}
N 2680 420 2650 420 {lab=p1a}
C {devices/lab_pin.sym} 2650 420 0 0 {name=p257 sig_type=std_logic lab=p1a}
N 2720 420 2750 420 {lab=vdda}
C {devices/lab_pin.sym} 2750 420 0 1 {name=p258 sig_type=std_logic lab=vdda}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 2700 560 0 0 {name=gcnpb_0 L=0.5 W=6.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
N 2720 530 2750 530 {lab=vdda}
C {devices/lab_pin.sym} 2750 530 0 1 {name=p259 sig_type=std_logic lab=vdda}
N 2720 590 2750 590 {lab=gccn}
C {devices/lab_pin.sym} 2750 590 0 1 {name=p260 sig_type=std_logic lab=gccn}
N 2680 560 2650 560 {lab=gp1c}
C {devices/lab_pin.sym} 2650 560 0 0 {name=p261 sig_type=std_logic lab=gp1c}
N 2720 560 2750 560 {lab=vdda}
C {devices/lab_pin.sym} 2750 560 0 1 {name=p262 sig_type=std_logic lab=vdda}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 2700 700 0 0 {name=gcbn_0 L=0.5 W=4.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=nfet_g5v0d10v5 spiceprefix=X}
N 2720 670 2750 670 {lab=cc}
C {devices/lab_pin.sym} 2750 670 0 1 {name=p263 sig_type=std_logic lab=cc}
N 2720 730 2750 730 {lab=gnd}
C {devices/lab_pin.sym} 2750 730 0 1 {name=p264 sig_type=std_logic lab=gnd}
N 2680 700 2650 700 {lab=gccn}
C {devices/lab_pin.sym} 2650 700 0 0 {name=p265 sig_type=std_logic lab=gccn}
N 2720 700 2750 700 {lab=gnd}
C {devices/lab_pin.sym} 2750 700 0 1 {name=p266 sig_type=std_logic lab=gnd}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 2700 840 0 0 {name=gcbp_0 L=0.5 W=12.0000 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
N 2720 810 2750 810 {lab=vdda}
C {devices/lab_pin.sym} 2750 810 0 1 {name=p267 sig_type=std_logic lab=vdda}
N 2720 870 2750 870 {lab=cc}
C {devices/lab_pin.sym} 2750 870 0 1 {name=p268 sig_type=std_logic lab=cc}
N 2680 840 2650 840 {lab=gccn}
C {devices/lab_pin.sym} 2650 840 0 0 {name=p269 sig_type=std_logic lab=gccn}
N 2720 840 2750 840 {lab=vdda}
C {devices/lab_pin.sym} 2750 840 0 1 {name=p270 sig_type=std_logic lab=vdda}
