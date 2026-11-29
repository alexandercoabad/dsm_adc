#!/usr/bin/env bash
# usage: PDK_ROOT=... build.sh   (needs magic on PATH, see ../../tools/setup_open_pdks.sh). Cleans generated cells first.
set -e; cd "$(dirname "$0")"; export PDK=sky130A; : ${PDK_ROOT:=$HOME/openeda/pdk/share/pdk}; export PDK_ROOT
rm -f *.mag *.ext *.gds run.log
magic -dnull -noconsole -rcfile $PDK_ROOT/sky130A/libs.tech/magic/sky130A.magicrc make_tg.tcl < /dev/null > run.log 2>&1
grep -E "^(built|DRC_TOTAL)|^[A-Za-z].*(spacing|width|enclos|must|overlap)" run.log || true
