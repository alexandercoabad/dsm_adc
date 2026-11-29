# Flat extraction of adc_top.gds for the combined-chip LVS (lvs.sh).  No ports: the pads are labels, lvs.sh adds the header.
gds read adc_top.gds
load adc_top
select top cell
extract unique
extract all
ext2spice lvs
ext2spice hierarchy off
ext2spice -o adc_top_ext.spice adc_top
quit -noprompt
