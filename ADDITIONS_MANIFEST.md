# Files added from the earlier SMACD tree (29 Nov 2026)
Add all of these to the repo root with the same paths. Files already in the repo were not changed, except `.gitignore` (merged), `README.md` (`paper/main.pdf` -> `paper/paper_main.pdf`) and `docs/PLAN.md` (paper path and URL line).

| folder | files | what |
|---|---|---|
| `layout/top_compact` | 199 | earlier modulator floorplan: route, DRC, LVS, extraction, SNDR/INL scripts |
| `dsm1` | 115 | modulator netlist generator, FFT/SNDR scripts, results |
| `layout/top_compact_verified` | 100 | saved verified copy of that floorplan |
| `layout/top` | 87 | older analog top level |
| `layout/clkgen` | 68 | clock generator cell flow |
| `results` | 67 | result files behind README/paper tables |
| `layout/comp_compact` | 44 | compact comparator cell flow |
| `reports` | 39 | per-cell sign-off reports |
| `layout/levelshift` | 37 | 3.3 V to 1.8 V level shifter cell flow |
| `layout/tg_mf` | 32 | multifinger transmission gate flow |
| `layout/adc_top` | 31 | earlier chip-level integration (modulator+shifters+decimator) |
| `layout/adc_top_verified` | 31 | saved verified copy |
| `layout/vcm` | 24 | vcm replica flow |
| `layout/comp` | 23 | first comparator |
| `layout/mim` | 23 | Cs/Ci capacitor array flow |
| `figures` | 20 | figures cited by README |
| `analog` | 19 | block characterisation scripts |
| `layout/ota` | 18 | OTA core flow |
| `layout/tg` | 10 | first transmission gate |
| `common` | 6 | shared Python simulation library |
| `docs` | 6 | planning notes, IHP port plan, Chipalooza #4 notes |
| `layout/adc_top_below` | 4 | chip-level variant |
| `tools` | 4 | PDK setup, signoff collector, waveform and SNDR-spread tools |
| `model` | 2 | bit-exact CIC model |
| `rtl` | 2 | CIC2 RTL |
| `.github` | 1 | workflows/ci.yml |
| `Dockerfile` | 1 | pinned container |
| `Makefile` | 1 | make reproduce / layout-* targets |
| `layout/README.md` | 1 | layout index |
| `requirements.txt` | 1 | Python packages |
| `tb` | 1 | CIC testbench |

Not copied on purpose: `paper/main.*` and `main.tex.before_thesis` (old paper; the current one is `paper/paper_main.tex`), `layout/tile2x2_pex/` (duplicate of `layout/tile2x2/pex/`).
