# One-command reproduction of the checks that do not need layout tools.
# Requirements: ngspice 42, Icarus Verilog, Yosys, Python 3 (numpy, scipy, matplotlib), git.
PDK_PR_COMMIT := f62031a1be9aefe902d6d54cddd6f59b57627436
PDK_DIR       ?= $(CURDIR)/pdk/skywater-pdk-libs-sky130_fd_pr
export SKY130PR ?= $(PDK_DIR)
export SIMTMP   ?= $(CURDIR)/.simtmp
# where tools/setup_open_pdks.sh installed Magic and the PDK (used by the layout targets)
OPENEDA       ?= $(HOME)/openeda
# zip uploads and some archive tools drop the executable bit; the layout targets call the scripts directly
_ := $(shell find $(CURDIR) -name '*.sh' ! -perm -u+x -exec chmod u+x {} + 2>/dev/null)

.PHONY: reproduce pdk cic synth smoke ideal stepcheck comparator analog-corners layout-tg-mf tg-mf-ron layout-ota layout-mim layout-comp layout-vcm layout-top-compact layout-clkgen layout-levelshift layout-adc-top tile-check tile-loop tile-sndr tile-gl ota-noise clean
reproduce: pdk cic synth smoke ideal   ## everything that runs in a few minutes
	@echo "reproduce: OK"

pdk:                                    ## fetch the pinned Sky130 device models
	@test -d $(PDK_DIR)/.git || (mkdir -p $(dir $(PDK_DIR)) && git clone -q https://github.com/google/skywater-pdk-libs-sky130_fd_pr $(PDK_DIR))
	@git -C $(PDK_DIR) checkout -q $(PDK_PR_COMMIT)
	@mkdir -p $(SIMTMP)

cic:                                    ## CIC RTL vs bit-accurate model (Icarus), fails if not bit-exact
	python3 model/run_check.py results/cic

synth:                                  ## generic Yosys synthesis of the decimator (cell count)
	yosys -q -p "read_verilog rtl/cic2.v rtl/cic_adc_out.v; synth -top cic_adc_out -flatten; tee -o results/cic/yosys_stat.txt stat"

smoke: pdk                              ## checks ngspice + PDK setup, expects 25.50 dB
	cd common && python3 smoke_test.py

ideal:                                  ## ideal modulator reference (57.3 / 55.2 dB)
	cd dsm1/sim && python3 ideal_model.py | tee ../results/ideal_model.txt

stepcheck: pdk                          ## per-step accuracy table of the modulator, about 4 minutes
	cd dsm1/sim && python3 run_step_checks.py

comparator: pdk                         ## StrongARM comparator, TT: offset, hysteresis, delay, current (about 15 s)
	cd analog && python3 tb_comp.py tt 27 3.3

analog-corners: pdk                     ## comparator + clock generator at TT, SS/125C/3.0V, FF/-40C/3.6V, SF, FS (about 4 min)
	cd analog && for c in "tt 27 3.3" "ss 125 3.0" "ff -40 3.6" "sf 27 3.3" "fs 27 3.3"; do python3 tb_comp.py $$c; python3 tb_clk.py $$c; done | tee ../results/analog/corners_rerun.jsonl

layout-tg-mf:                           ## multifinger TG: build, DRC (Magic + KLayout), LVS, fault injection; needs tools/setup_open_pdks.sh (about 1 minute)
	PATH=$(OPENEDA)/magicinst/bin:$$PATH PDK_ROOT=$(OPENEDA)/pdk/share/pdk layout/tg_mf/check_mf.sh

tg-mf-ron: pdk                          ## on-resistance of the multifinger TG, schematic vs extracted layout, TT/SS/FF (about 1 minute)
	cd layout/tg_mf && python3 ron_check.py tg_x0p5_mf 3 && python3 ron_check.py tg_x0p25_mf 3

layout-ota:                              ## OTA core: build, DRC (Magic + KLayout), LVS with negative tests; needs tools/setup_open_pdks.sh
	PATH=$(OPENEDA)/magicinst/bin:$$PATH PDK_ROOT=$(OPENEDA)/pdk/share/pdk sh -c 'layout/ota/build.sh && layout/ota/lvs.sh && layout/ota/drc.sh'

layout-mim:                              ## Cs/Ci capacitor array: build, DRC (Magic + KLayout), LVS with negative tests, capacitance per corner (about 3 minutes)
	PATH=$(OPENEDA)/magicinst/bin:$$PATH PDK_ROOT=$(OPENEDA)/pdk/share/pdk sh -c 'layout/mim/build.sh && layout/mim/lvs.sh && layout/mim/drc.sh && cd layout/mim && python3 cap_values.py'

layout-comp:                             ## comparator: generate, DRC (Magic + KLayout), LVS with negative tests (about 3 minutes)
	PATH=$(OPENEDA)/magicinst/bin:$$PATH PDK_ROOT=$(OPENEDA)/pdk/share/pdk sh -c 'layout/comp/build.sh && cd layout/comp && python3 make_neg.py && ./lvs.sh && ./drc.sh'

layout-comp-compact:                     ## compact comparator: generate, DRC (Magic + KLayout), LVS with negative tests, size (about 1 minute)
	PATH=$(OPENEDA)/magicinst/bin:$$PATH PDK_ROOT=$(OPENEDA)/pdk/share/pdk sh -c 'layout/comp_compact/build.sh && cd layout/comp_compact && python3 make_neg.py && ./lvs.sh && ./drc.sh && klayout -b -r size.py'

layout-vcm:                              ## vcm replica: build, DRC (Magic + KLayout), LVS with negative tests, DC check against the OTA core (about 1 minute)
	PATH=$(OPENEDA)/magicinst/bin:$$PATH PDK_ROOT=$(OPENEDA)/pdk/share/pdk sh -c 'layout/vcm/build.sh && layout/vcm/lvs.sh && layout/vcm/drc.sh && python3 layout/vcm/bias_check.py'

layout-clkgen:                           ## clock generator: build, LVS with negative tests, DRC (Magic + KLayout)
	PATH=$(OPENEDA)/magicinst/bin:$$PATH PDK_ROOT=$(OPENEDA)/pdk/share/pdk sh -c 'layout/clkgen/build.sh && cd layout/clkgen && python3 make_neg.py && ./lvs.sh && ./drc.sh'

layout-levelshift:                       ## 3.3 V to 1.8 V level shifter: build, LVS with negative tests, DRC (Magic + KLayout)
	PATH=$(OPENEDA)/magicinst/bin:$$PATH PDK_ROOT=$(OPENEDA)/pdk/share/pdk sh -c 'layout/levelshift/build.sh && cd layout/levelshift && python3 make_neg.py && ./lvs.sh && ./drc.sh'

layout-top-compact:                              ## analog top level: route, DRC (Magic + KLayout), LVS with negative tests (tight floorplan, about 5 minutes)
	PATH=$(OPENEDA)/magicinst/bin:$$PATH PDK_ROOT=$(OPENEDA)/pdk/share/pdk sh -c 'cd layout/top_compact && python3 gen_top_sch.py && klayout -b -r top_route.py && klayout -b -r fix_slits.py && ./drc.sh && python3 make_neg.py && ./lvs.sh'

layout-adc-top:                          ## combined chip: build, DRC (Magic + KLayout), flat LVS with 5 fault injections, interface timing (needs SC_HD_CELLS: sky130_fd_sc_hd cells/ dir, and SKY130PR)
	PATH=$(OPENEDA)/magicinst/bin:$$PATH PDK_ROOT=$(OPENEDA)/pdk/share/pdk sh -c 'cd layout/adc_top && klayout -b -r build_adc_top.py && klayout -b -r connectivity_adc.py && ./drc.sh && ./lvs.sh && python3 tb_interface.py'

tile-check:                              ## 2x2 tile signoff: Magic DRC, official KLayout DRC, no-met5 check, flat LVS (5577 devices, 2802 nets) and 6 fault-injection negatives; prints TILE CHECK: PASS/FAIL (about 3 minutes)
	PATH=$(OPENEDA)/magicinst/bin:$$PATH PDK_ROOT=$(OPENEDA)/pdk/share/pdk sh -c 'cd layout/tile2x2 && bash check_tile.sh'

tile-loop: pdk                             ## extracted tile modulator, closed-loop DC check at tt, ss, ff: bit density at three inputs vs ideal (Gear solver: the default trapezoidal solver gives a false 0.875/1.0 at ff, a numerical artifact, see pex/SNDR_NOTES.md; about 3 minutes)
	for c in tt ss ff; do SOLVEROPT='method=gear trtol=3' SKY130PR=$(SKY130PR) python3 layout/tile2x2/pex/tile_loop.py $$c 27 3.3 || exit 1; done

tile-sndr: pdk                             ## extracted tile, 4096-point SNDR run (no wire R, Gear solver): about 70 minutes, not part of reproduce. Writes results/top_sndr_pexp_tt_remake.json, does not overwrite the shipped run
	SKY130PR=$(SKY130PR) TAG=_remake python3 layout/tile2x2/pex/tb_top_sndr.py pexp tt 27 3.3 4096

tile-gl:                                 ## replay the tile bitstream through the hardened decimator netlist (gate level, sky130_fd_sc_hd functional models) and compare with the RTL and the Python model; needs SC_HD_CELLS and iverilog, not part of CI
	bash layout/tile2x2/gl/run_gl.sh

ota-noise: pdk                               ## small-signal .noise of the integrator OTA at tt, ss, 110 C (about 2 minutes, needs SKY130PR)
	for a in "tt 27" "ss 27" "tt 110"; do SKY130PR=$(SKY130PR) python3 layout/ota/noise/ota_noise.py $$a || exit 1; done

clean:
	rm -rf .simtmp results/cic/sim.vvp
