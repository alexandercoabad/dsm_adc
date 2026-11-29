# Explanation run for the Magic DRC of the standard cells: adc_top.gds read with the sky130_fd_sc_hd cells hierarchical (NOT flattened), as a stand-alone check.
# Prints one PLAIN_RULE line per (cell, rule).  The cells contain no well taps (tap cells are placed separately), so nwell.4, LU.2 and LU.3 are expected here and only here.
gds read adc_top.gds
load adc_top
select top cell
drc euclidean on
drc style drc(full)
drc check
drc catchup
set cells {}
foreach c [cellname list allcells] { if {[string match sky130_fd_sc_hd__* $c]} { lappend cells $c } }
set hits {}
foreach c $cells {
  load $c -quiet
  select top cell
  drc check
  drc catchup
  foreach {rule boxes} [drc listall why] { lappend hits "PLAIN_RULE $c | $rule" }
}
set bad {}
foreach h $hits { lappend bad [lindex [split $h " "] 1] }
puts "PLAIN_CELLS_WITH_ERRORS [llength [lsort -unique $bad]]"
foreach h $hits { puts $h }
quit -noprompt
