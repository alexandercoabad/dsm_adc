gds read ../dsm_top.gds
load dsm_top
box values 5.15um 100.0um 5.35um 100.19999999999999um
port vdda make 1
box values 5.15um 90.2um 5.35um 90.39999999999999um
port gnd make 2
box values 5.15um 137.8um 5.35um 138.0um
port clk make 3
box values 5.15um 69.9um 5.35um 70.1um
port vin make 4
box values 5.15um 60.1um 5.35um 60.300000000000004um
port vrp make 5
box values 5.15um 50.3um 5.35um 50.5um
port vrn make 6
box values 5.15um 40.15um 5.35um 40.35um
port vcm make 7
box values 321.2um 115.4um 321.40000000000003um 115.6um
port q make 8
box values 321.2um 105.60000000000001um 321.40000000000003um 105.8um
port qb make 9
box values 160.20000000000002um 14.950000000000001um 160.4um 15.15um
port g make 10
box values 200.1um 14.950000000000001um 200.29999999999998um 15.15um
port out make 11
select top cell
flatten dsm_top_flat3
load dsm_top_flat3
select top cell
extract do resistance
extract do capacitance
extract do coupling
extract unique
extract all
ext2sim labels on
ext2sim -o dsm_top_flat3.sim dsm_top_flat3
extresist tolerance 10
extresist all
ext2spice lvs off
ext2spice hierarchy off
ext2spice cthresh 0
ext2spice rthresh 0
ext2spice extresist on
ext2spice format ngspice
ext2spice -o dsm_top_rc3.spice dsm_top_flat3
quit -noprompt
