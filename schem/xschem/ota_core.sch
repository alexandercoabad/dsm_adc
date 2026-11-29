v {xschem version=3.4.8RC file_version=1.3}
G {}
K {}
V {}
S {}
E {}
T {ota_core - generated from ota_core_sch.spice (nets connected by labels)} -300 -150 0 0 0.4 0.4 {}
C {devices/iopin.sym} -300 0 0 0 {name=p1 lab=vdda}
C {devices/iopin.sym} -300 30 0 0 {name=p2 lab=gnd}
C {devices/iopin.sym} -300 60 0 0 {name=p3 lab=g}
C {devices/iopin.sym} -300 90 0 0 {name=p4 lab=out}
C {devices/iopin.sym} -300 120 0 0 {name=p5 lab=en}
C {devices/iopin.sym} -300 150 0 0 {name=p6 lab=enb}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 0 0 0 0 {name=Mhp L=0.5 W=300 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
N 20 -30 50 -30 {lab=vdda}
C {devices/lab_pin.sym} 50 -30 0 1 {name=p7 sig_type=std_logic lab=vdda}
N 20 30 50 30 {lab=vcp}
C {devices/lab_pin.sym} 50 30 0 1 {name=p8 sig_type=std_logic lab=vcp}
N -20 0 -50 0 {lab=enb}
C {devices/lab_pin.sym} -50 0 0 0 {name=p9 sig_type=std_logic lab=enb}
N 20 0 50 0 {lab=vdda}
C {devices/lab_pin.sym} 50 0 0 1 {name=p10 sig_type=std_logic lab=vdda}
C {sky130_fd_pr/pfet_g5v0d10v5.sym} 0 140 0 0 {name=Mp L=2 W=128 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=pfet_g5v0d10v5 spiceprefix=X}
N 20 110 50 110 {lab=vcp}
C {devices/lab_pin.sym} 50 110 0 1 {name=p11 sig_type=std_logic lab=vcp}
N 20 170 50 170 {lab=out}
C {devices/lab_pin.sym} 50 170 0 1 {name=p12 sig_type=std_logic lab=out}
N -20 140 -50 140 {lab=g}
C {devices/lab_pin.sym} -50 140 0 0 {name=p13 sig_type=std_logic lab=g}
N 20 140 50 140 {lab=vcp}
C {devices/lab_pin.sym} 50 140 0 1 {name=p14 sig_type=std_logic lab=vcp}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 0 280 0 0 {name=Mn L=2 W=32 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=nfet_g5v0d10v5 spiceprefix=X}
N 20 250 50 250 {lab=out}
C {devices/lab_pin.sym} 50 250 0 1 {name=p15 sig_type=std_logic lab=out}
N 20 310 50 310 {lab=vcn}
C {devices/lab_pin.sym} 50 310 0 1 {name=p16 sig_type=std_logic lab=vcn}
N -20 280 -50 280 {lab=g}
C {devices/lab_pin.sym} -50 280 0 0 {name=p17 sig_type=std_logic lab=g}
N 20 280 50 280 {lab=gnd}
C {devices/lab_pin.sym} 50 280 0 1 {name=p18 sig_type=std_logic lab=gnd}
C {sky130_fd_pr/nfet_g5v0d10v5.sym} 0 420 0 0 {name=Mhn L=0.5 W=100 nf=1 mult=1 ad="expr('int((@nf + 1)/2) * @W / @nf * 0.29')" pd="expr('2*int((@nf + 1)/2) * (@W / @nf + 0.29)')" as="expr('int((@nf + 2)/2) * @W / @nf * 0.29')" ps="expr('2*int((@nf + 2)/2) * (@W / @nf + 0.29)')" nrd="expr('0.29 / @W ')" nrs="expr('0.29 / @W ')" sa=0 sb=0 sd=0 model=nfet_g5v0d10v5 spiceprefix=X}
N 20 390 50 390 {lab=vcn}
C {devices/lab_pin.sym} 50 390 0 1 {name=p19 sig_type=std_logic lab=vcn}
N 20 450 50 450 {lab=gnd}
C {devices/lab_pin.sym} 50 450 0 1 {name=p20 sig_type=std_logic lab=gnd}
N -20 420 -50 420 {lab=en}
C {devices/lab_pin.sym} -50 420 0 0 {name=p21 sig_type=std_logic lab=en}
N 20 420 50 420 {lab=gnd}
C {devices/lab_pin.sym} 50 420 0 1 {name=p22 sig_type=std_logic lab=gnd}
