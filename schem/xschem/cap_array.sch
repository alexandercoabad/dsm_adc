v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
E {}
T {cap_array - generated from cap_array_sch.spice (nets connected by labels)} -300 -150 0 0 0.4 0.4 {}
C {devices/iopin.sym} -300 0 0 0 {name=p1 lab=g}
C {devices/iopin.sym} -300 30 0 0 {name=p2 lab=cs_t}
C {devices/iopin.sym} -300 60 0 0 {name=p3 lab=cs_b}
C {devices/iopin.sym} -300 90 0 0 {name=p4 lab=ci_b}
C {sky130_fd_pr/cap_mim_m3_1.sym} 0 0 0 0 {name=Cs0 model=cap_mim_m3_1 W=22.2 L=22.2 MF=1 spiceprefix=X}
N 0 -30 -30 -30 {lab=cs_t}
C {devices/lab_pin.sym} -30 -30 0 0 {name=p5 sig_type=std_logic lab=cs_t}
N 0 30 -30 30 {lab=cs_b}
C {devices/lab_pin.sym} -30 30 0 0 {name=p6 sig_type=std_logic lab=cs_b}
C {sky130_fd_pr/cap_mim_m3_1.sym} 0 140 0 0 {name=Cs1 model=cap_mim_m3_1 W=22.2 L=22.2 MF=1 spiceprefix=X}
N 0 110 -30 110 {lab=cs_t}
C {devices/lab_pin.sym} -30 110 0 0 {name=p7 sig_type=std_logic lab=cs_t}
N 0 170 -30 170 {lab=cs_b}
C {devices/lab_pin.sym} -30 170 0 0 {name=p8 sig_type=std_logic lab=cs_b}
C {sky130_fd_pr/cap_mim_m3_1.sym} 0 280 0 0 {name=Ci0 model=cap_mim_m3_1 W=22.2 L=22.2 MF=1 spiceprefix=X}
N 0 250 -30 250 {lab=g}
C {devices/lab_pin.sym} -30 250 0 0 {name=p9 sig_type=std_logic lab=g}
N 0 310 -30 310 {lab=ci_b}
C {devices/lab_pin.sym} -30 310 0 0 {name=p10 sig_type=std_logic lab=ci_b}
C {sky130_fd_pr/cap_mim_m3_1.sym} 0 420 0 0 {name=Ci1 model=cap_mim_m3_1 W=22.2 L=22.2 MF=1 spiceprefix=X}
N 0 390 -30 390 {lab=g}
C {devices/lab_pin.sym} -30 390 0 0 {name=p11 sig_type=std_logic lab=g}
N 0 450 -30 450 {lab=ci_b}
C {devices/lab_pin.sym} -30 450 0 0 {name=p12 sig_type=std_logic lab=ci_b}
C {sky130_fd_pr/cap_mim_m3_1.sym} 0 560 0 0 {name=Ci2 model=cap_mim_m3_1 W=22.2 L=22.2 MF=1 spiceprefix=X}
N 0 530 -30 530 {lab=g}
C {devices/lab_pin.sym} -30 530 0 0 {name=p13 sig_type=std_logic lab=g}
N 0 590 -30 590 {lab=ci_b}
C {devices/lab_pin.sym} -30 590 0 0 {name=p14 sig_type=std_logic lab=ci_b}
C {sky130_fd_pr/cap_mim_m3_1.sym} 0 700 0 0 {name=Ci3 model=cap_mim_m3_1 W=22.2 L=22.2 MF=1 spiceprefix=X}
N 0 670 -30 670 {lab=g}
C {devices/lab_pin.sym} -30 670 0 0 {name=p15 sig_type=std_logic lab=g}
N 0 730 -30 730 {lab=ci_b}
C {devices/lab_pin.sym} -30 730 0 0 {name=p16 sig_type=std_logic lab=ci_b}
