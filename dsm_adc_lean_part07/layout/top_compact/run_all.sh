#!/usr/bin/env bash
# closed-loop checks, then the SNDR run, strictly one after the other (2-core machine)
cd "$(dirname "$0")"
python3 tb_top_loop.py nopar tt 27 3.3 48 > loop_nopar_tt.json
python3 tb_top_loop.py pex   tt 27 3.3 32 > loop_pex_tt.json
python3 tb_top_loop.py pexp  tt 27 3.3 32 > loop_pexp_tt.json
python3 tb_top_loop.py pexp  ss 125 3.0 32 > loop_pexp_ss.json
python3 tb_top_loop.py pexp  ff -40 3.6 32 > loop_pexp_ff.json
python3 tb_top_sndr.py pexp tt 27 3.3 4096 > sndr_pexp_tt.log 2>&1
echo done > run_all.done
