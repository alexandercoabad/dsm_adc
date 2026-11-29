# Transmission gate, TG scale 0.5 (nfet 4/0.5, pfet 12/0.5, sky130 g5v0d10v5): scripted layout, DRC, extraction.
# Device cells come from the PDK's Magic generators (with guard rings); this script places them side by side and wires them
# with metal2 bars over the devices.  Run via build.sh.
set WN 4.0; set WP 12.0; set L 0.5
proc rect {x1 y1 x2 y2} { box [format %.3fum $x1] [format %.3fum $y1] [format %.3fum $x2] [format %.3fum $y2] }
proc org {inst} { select cell $inst; set v [box values]        ;# cell bbox is symmetric about the cell origin
  return [list [expr {([lindex $v 0]+[lindex $v 2])/2.0*0.005}] [expr {([lindex $v 1]+[lindex $v 3])/2.0*0.005}]] }
load tg_x0p5 -quiet
rect 0 0 0 0
magic::gencell sky130::sky130_fd_pr__nfet_g5v0d10v5 mn w $WN l $L nf 1 guard 1
lassign [org mn] xn yn
# generator places the cell's lower-left at the box corner: origin = corner + (1.075, 2.965) for the nfet, + (1.065, 7.01) for the pfet
rect [expr {$xn+6.0-1.065}] [expr {$yn-7.01}] [expr {$xn+6.0-1.065}] [expr {$yn-7.01}]
magic::gencell sky130::sky130_fd_pr__pfet_g5v0d10v5 mp w $WP l $L nf 1 guard 1
lassign [org mp] xp yp
puts [format "ORIGINS nfet (%.3f,%.3f) pfet (%.3f,%.3f)" $xn $yn $xp $yp]
# strips: D on the left (x-0.395), S on the right (x+0.395); metal1 around each strip is a frame, so the via pad overlaps its side bars
proc via {x y} { rect [expr {$x-0.25}] [expr {$y-0.25}] [expr {$x+0.25}] [expr {$y+0.25}]; paint metal1
                 rect [expr {$x-0.13}] [expr {$y-0.13}] [expr {$x+0.13}] [expr {$y+0.13}]; paint m2contact }
set ya [expr {$yn+1.2}]; set yb [expr {$yn-1.2}]
via [expr {$xn-0.395}] $ya; via [expr {$xp-0.395}] $ya        ;# net a = both drains (left strips)
via [expr {$xn+0.395}] $yb; via [expr {$xp+0.395}] $yb        ;# net b = both sources (right strips)
rect [expr {$xn-0.395-0.25}] [expr {$ya-0.25}] [expr {$xp-0.395+0.25}] [expr {$ya+0.25}]; paint metal2
rect [expr {$xn+0.395-0.25}] [expr {$yb-0.25}] [expr {$xp+0.395+0.25}] [expr {$yb+0.25}]; paint metal2
# small patches overlapping the child paint so the labels sit on real layers in this cell
rect [expr {$xn-0.1}] [expr {$yn+2.16}] [expr {$xn+0.1}] [expr {$yn+2.39}]; paint metal1          ;# nfet gate pad
rect [expr {$xp-0.1}] [expr {$yp+6.205}] [expr {$xp+0.1}] [expr {$yp+6.435}]; paint metal1       ;# pfet gate pad
rect [expr {$xn+1.0}] [expr {$yn-0.2}] [expr {$xn+1.15}] [expr {$yn+0.2}]; paint locali           ;# p+ guard ring (vss)
rect [expr {$xp+1.0}] [expr {$yp-0.2}] [expr {$xp+1.14}] [expr {$yp+0.2}]; paint locali           ;# n+ guard ring (vdd)
# labels / ports on the nets (en: nfet gate pad, enb: pfet gate pad, vss: nfet guard ring, vdd: nwell guard ring)
proc pin {name x y layer} { rect $x $y $x $y; label $name c $layer }
pin a   [expr {$xn-0.395}] $ya metal2
pin b   [expr {$xp+0.395}] $yb metal2
pin en  $xn [expr {$yn+2.375}] metal1
pin enb $xp [expr {$yp+6.32}] metal1
pin vss [expr {$xn+1.075}] $yn locali
pin vdd [expr {$xp+1.07}] $yp locali
foreach n {a b en enb vss vdd} { findlabel $n; port make }
puts "built"
save tg_x0p5
drc euclidean on
drc style drc(full)
select top cell
drc check
drc catchup
puts "DRC_TOTAL: [drc listall count]"
puts [drc listall why]
extract all
ext2spice lvs
ext2spice cthresh infinite
ext2spice rthresh infinite
ext2spice -o tg_x0p5_ext.spice
gds write tg_x0p5.gds
puts "EXTRACTED"
quit -noprompt
