gds read lanes_only.gds
load lanes
select top cell
extract all
ext2spice lvs
ext2spice cthresh 0
ext2spice rthresh infinite
ext2spice hierarchy off
ext2spice -o lanes_ext.spice lanes
quit -noprompt
