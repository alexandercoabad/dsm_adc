#!/usr/bin/env bash
# LVS of the extracted layout against the schematic netlist (Netgen, official sky130A setup). usage: lvs.sh   (run build.sh first)
cd "$(dirname "$0")"; : ${PDK_ROOT:=/home/claude/openeda/pdk/share/pdk}
netgen-lvs -batch lvs "tg_x0p5_ext.spice tg_x0p5" "tg_x0p5_sch.spice tg_x0p5" $PDK_ROOT/sky130A/libs.tech/netgen/sky130A_setup.tcl lvs.out > lvs.log 2>&1
grep -E "Circuits match uniquely|do not match|mismatch|Final result|Netlists match|Pin names" lvs.out | head
