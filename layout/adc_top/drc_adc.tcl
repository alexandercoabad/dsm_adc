# Magic drc(full) on adc_top.gds.
# The sky130_fd_sc_hd standard cells contain no well taps (the tap cells are placed separately), so checked as stand-alone cells they violate nwell.4, LU.2 and LU.3
# (see README, "Magic DRC in the standard cells").  Those three rules are only meaningful with the taps present, so the cells are flattened into the macro while the GDS is read
# (gds flatglob): the macro is then checked as the placed circuit it is.  Every other cell (modulator blocks, level shifters) stays hierarchical.
gds flatglob sky130_fd_sc_hd__*
gds read adc_top.gds
load adc_top
select top cell
drc euclidean on
drc style drc(full)
drc check
drc catchup
set bad {}
foreach it [drc listall count] { lappend bad $it }
puts "DRC_CELLS_WITH_ERRORS [llength $bad]"
foreach it $bad { puts "DRC_CELL [lindex $it 0] [lindex $it 1]" }
puts "DRC_TOTAL_TOP [drc list count total]"
quit -noprompt
