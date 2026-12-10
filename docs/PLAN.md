# Plan to a valid SMACD 2027 entry

> **Update 24 Nov 2026:** this plan was written on 18-19 Nov. The whole-ADC GDS, DRC, LVS, extraction and post-layout runs it lists as missing now exist (root `README.md` status and checklist, `reports/layout_signoff/SUMMARY.md`). Since then (2 Dec 2026) the repository is public and the CI workflow and container have run green on GitHub (latest `ci` run #39). Still open: wire-resistance and noise/mismatch simulation, paper submission. The table below is the 19 Nov state and is kept for the record.

Deadline: **19 Feb 2027** (paper on EasyChair + public repository). Written 18 Nov 2026 (updated 19 Nov): about 13 weeks.
Source of requirements: the Open-Source Design Challenge call (PDF in the project files). **I could not open the SMACD paper-guidelines page
from the sandbox, so check the template, EasyChair link and any registration/abstract deadline yourself before relying on the dates here.**

## What the call requires, and where this repo stands

| Requirement | State |
|---|---|
| Public repo with `README.md` (design, tools, PDK with commit, claimed results) | README written, honest status; PDK commit pinned for the device models |
| GDS | Done: whole chip `layout/adc_top/` (92,083 um2), modulator `layout/top_compact/`, decimator `reports/cic2_tiny_tapeout/` |
| Clean DRC and LVS reports, open tools | Done for every cell and the chip (Magic, official KLayout deck, Netgen, negative tests): `reports/layout_signoff/SUMMARY.md`. Not a foundry sign-off. |
| Open tools end to end | Yes so far (ngspice, Icarus, Yosys, Python) |
| Licence: Apache-2.0 / CERN-OHL, docs CC-BY-4.0 | Apache-2.0 present; docs notice added in README |
| One command / CI that reproduces results (scores points, optional) | `make reproduce`, `make layout-*`, `.github/workflows/ci.yml` and `Dockerfile` ran green on GitHub on 2 Dec 2026 (run #3, commit 3d09ec8) |
| 4-page IEEE paper | Written, 4 pages (`paper/paper_main.tex`); repository URL filled 29 Nov 2026 |
| Archive with DOI at camera-ready (30 Apr) | Later (Zenodo) |

A repository with GDS and clean DRC/LVS is enough to enter; everything else only raises the score. **Today the entry is not valid: the GDS/DRC/LVS gap is the whole critical path.**

## Decimator hardening result (19 Nov 2026)

Ran in the separate Tiny Tapeout repo `alexandercoabad/CIC2` @ `89669b1` (LibreLane 3.0.14, `sky130_fd_sc_hd`, 1.8 V). Files and caveats: `reports/cic2_tiny_tapeout/README.md`.
450 cells, 90 flip-flops, 6510 um2 placed; Magic DRC 0; Netgen LVS match; antenna clean; TT precheck 15/15; gate-level cocotb 3/3; setup/hold met at 9 corners.
Open items before the decimator counts as integrated:
1. The run used the CIC2 repo's own RTL: diff it against `rtl/` or pin this repo to that commit, and add its `test.py`.
2. Timing was constrained at 50 MHz (generic SDC); the ADC runs it at 1.024 MHz. The flow's 0.595 mW power uses default activity at 50 MHz: do not quote it. Re-run with a 1.024 MHz SDC and simulated activity if a power number is wanted.
3. 22-44 max-slew violations at the SS/100 C corners (none at TT/FF); the flow's own checks passed. Disclose, or fix with a tighter max-transition.
4. 1.8 V decimator vs 3.3 V modulator: decided 19 Nov, thick-oxide down-shifter on the 1.8 V rail for `din` and `clk` (`layout/levelshift/`, laid out, DRC/LVS clean); combined floorplan done 20 Nov (`layout/adc_top/`: KLayout DRC 0, Magic DRC 0, flat LVS of the whole chip matches with 5 fault injections detected, unused decimator inputs tied to gnd, `rst_n` padded, shifter-to-flop timing margin about 11 ns); still open: pads for the code outputs, ESD, power-up order.
5. KLayout DRC did not run inside the flow; the precheck's KLayout checks passed.

## Decisions to make first (week 1)

0. **Decided (18 Nov):** the entry uses the v2 inverter OTA. The thesis folded-cascode op amp is an optional schematic-level comparison only if time remains after the 19 Jan gate.

1. **Supplies and devices.** The modulator uses 5 V thick-oxide `g5v0d10v5` devices at 3.3 V; the CIC would use 1.8 V `sky130_fd_sc_hd` cells. That needs a level shifter between the comparator and the digital block, or the 3.3 V `sky130_fd_sc_hvl` library for the decimator. Pick one and record it in the README.
2. **Comparator and clock generator.** *Schematic done 18 Nov* (`analog/`): StrongARM with isolated NOR SR latch (hysteresis fixed, 0-0.5 mV unresolved at 5 corners) and a two-phase generator (dead time 4.3-11.5 ns at 5 corners), and in the modulator loop at TT (56.9 dB, all TGs x0.5). Still to do: layout, mismatch/noise, modulator corners.
3. **Capacitors.** The simulation uses ideal 2 pF/4 pF. Choose the Sky130 MIM capacitor (area about 1000 and 2000 um^2 at roughly 2 fF/um^2, to be confirmed against the PDK) or MOM, and re-run the step check with the real parasitics.
4. **Scope of the claim.** Say "about 9 ENOB at -6 dBFS (ideal 57.3 dB)", not "10-bit". The current transistor-level baseline is 45.9 dB; 54.7 dB with smaller switches (`dsm1/README.md`). Neither includes noise.
5. **Credit.** The SMACD 2027 entry has a single author (Alexander C. Abad). The earlier Tiny Tapeout amplifier (`v1`, the selectable-gain amplifier co-authored with I. R. Sta Rita) is cited as prior work (README ref. [2], paper `\cite{v1}`); its files and reports were removed from the entry (22 Nov).

## Schedule

| Weeks | Dates | Work | Gate |
|---|---|---|---|
| 1-2 | 18 Nov - 1 Dec | Pin IIC-OSIC-TOOLS image; flow shake-down on the first blocks; decisions above; comparator and clock generator schematics | block DRC/LVS reports reproducible from a clean clone |
| 3-5 | 2 - 22 Dec | Layout: OTA, switches, capacitors, comparator, clock generator, bias; extraction; per-block LVS | Every block DRC/LVS clean |
| 5-6 | 16 Dec - 5 Jan | ~~Decimator through OpenROAD/OpenLane~~ **done early, 19 Nov** (see below); level shifting; re-run decimator with a 1.024 MHz SDC and simulated activity for power | Decimator GDS, DRC/LVS clean: **met**; level shifting open |
| 7-8 | 6 - 19 Jan | Top-level integration, pins, power, guard rings | **Go/no-go: full DRC/LVS clean by 19 Jan** |
| 8-10 | 13 Jan - 2 Feb | Post-layout simulation, corners (TT/SS/FF/SF/FS, supply, temperature), noise, power, decimated-output SNDR | Numbers for the paper |
| 10-12 | 27 Jan - 12 Feb | Paper, README to final, CI and container, clean-clone test, DRC/LVS reports in `reports/` | Clean clone reproduces |
| 13 | 13 - 19 Feb | Buffer, EasyChair submission, public repo | Submit **before** 19 Feb |

December falls in the middle of the layout phase; the schedule has no slack for holidays beyond week 13.

## If the go/no-go fails

Fall back to the smaller entry that still qualifies: a laid-out, DRC/LVS-clean modulator core (OTA, switches, capacitors) with an RTL-only decimator and the comparator documented as off-chip or behavioural, stated plainly in the README and paper. It scores lower on design achievement but is a valid, honest entry.

## What the judges score, and the weak spots

- **Design achievement:** a 1st-order, 8 kHz-output ADC is low difficulty. The full ADC, PVT corners and the thesis comparison are what lift it. A 2nd-order modulator is a stretch goal only after DRC/LVS is clean.
- **Reproducibility:** pin every version; every number in the paper must come from a script in the repo. Several README numbers come from earlier script revisions (stated in `dsm1/README.md`); re-run them in the final layout.
- **Open Defence:** list manual layout steps and ideal blocks explicitly. The README already follows this style; keep it.
- **Tool use:** use Magic/Netgen/KLayout/OpenROAD as they are; report any bug found upstream.
- **Documentation:** a stranger should be able to run `make reproduce`.

## Before submitting

Public repo; clean clone passes `make reproduce` and CI; DRC/LVS reports present; README claims match the paper; licence files; no proprietary tool used or, if used for cross-checks, declared; paper submitted with Submission Type "Open-source Design Challenge"; repo URL in the paper and the form; Zenodo DOI at camera-ready (30 Apr).

## Flow shake-down status (18 Nov)

Magic, KLayout, Netgen, ngspice, Yosys are installable in the cloud session, but the official Sky130 rule decks could not be fetched there
(GitHub release API blocked). Instead Magic with the official sky130A tech and the official KLayout deck were built and run in the cloud session (`tools/setup_open_pdks.sh`), so layout, DRC and extraction are done here without Docker; the setup script needed a PATH fix, now applied. First ADC block laid out (18 Nov): transmission gate, `layout/tg/`, Magic DRC 0, KLayout official deck 0, Netgen LVS match (see `layout/README.md`). Cs/Ci laid out as a 1 pF unit-cap array (`layout/mim/`, DRC 0 in Magic and KLayout, LVS match, Cs/Ci = 0.5000 in all cap corners; the INL/DNL sweep with the extracted 1.3 % substrate parasitics shows no change within its 1-LSB floor; the Cs top plate is its own net `cs_t`, as in the simulated circuit). vcm replica laid out (`layout/vcm/`: DRC 0 in Magic and KLayout, LVS match, extracted self-bias 1.631 V at TT, within 3 mV of the laid-out OTA core at TT/SS/FF; unbuffered, so the switch-kick issue is unchanged). Comparator laid out by script (`layout/comp/`, DRC 0 in Magic and KLayout, LVS match; large and unsimulated post-layout). OTA core laid out (`layout/ota/`): Magic DRC 0, KLayout official deck 0, Netgen LVS match with two negative tests. Still open: LVS (Netgen) is not in the precheck output, and no ADC layout exists yet.

**Compact comparator (19 Nov).** `layout/comp_compact/`: multifinger shared-diffusion cells, 2701 um2 (first layout 5033 um2); Magic DRC 0, official KLayout deck 0, Netgen LVS match with three fault injections detected. Extracted-capacitance simulation (TT): offset -1.25 mV (first layout -3.25 mV, schematic +/-0.25 mV), delay 2.8 ns, no hysteresis. Capacitance only, no wire R, no mismatch or noise. Still open: clock generator, bias, decimator layout; modulator-level post-layout simulation.

## Current plan (24 Nov 2026)

The open items and their order are kept in the main `README.md`, section "Plans (24 Nov 2026)".
