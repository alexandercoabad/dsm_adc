# Port plan: Sky130A to IHP SG13G2 (a written plan, not a port)

Status 26 Nov 2026: nothing here is done. Facts about SG13G2 were checked against the IHP-Open-PDK documentation (ihp-open-pdk-docs.readthedocs.io) on 26 Nov 2026 where marked "(doc)";
everything marked "check" is still from memory and must be verified before any work starts.

## What stays
- Architecture: first-order, one-bit, switched-capacitor modulator, 3.3 V analog supply, CIC2 decimator R = 128.
- Behavioural models (`dsm1/`) and the Python analysis scripts; only the device-level netlists change.
- Decimator RTL. The Sky130 standard-cell synthesis flow is replaced by the IHP sg13g2 standard-cell flow (OpenLane/LibreLane or the IHP-provided flow, check).

## What changes
| Item | Sky130 (this entry) | SG13G2 (plan) | Work |
|---|---|---|---|
| Analog supply | 3.3 V, `g5v0d10v5` | thick-oxide 3.3 V devices, LVS names `nmosHV` / `pmosHV` (doc); check Lmin, Vth and the PCell names | Re-size TG switches, inverter amplifier and comparator; thicker oxide gives different gm/Id, redo `common/amp_core.py` sizing |
| Digital supply | 1.8 V | 1.2 V thin-oxide logic (doc) | Decimator re-synthesised; level shifting between 3.3 V comparator output and 1.2 V logic (or use the 3.3 V cells, check) |
| Capacitor | `cap_mim_m3_1`, about 2 fF/um2 | MIM, device `cmim` (doc); density about 1.5 fF/um2 (check) | Re-draw the 4 pF-class array; check plate-overlap handling in the extractor (Magic double-counted this in Sky130) |
| Device models | Sky130 BSIM4 | PSP/HiSIM-HV via ngspice OSDI (check) | Netlist the corner and Monte Carlo cards again; simulation runtime will rise |
| Layout tool | Magic | KLayout (PCells and decks); the docs list DRC in Magic and KLayout (doc), so a Magic flow exists, but check its maturity | Re-draw layouts as KLayout scripts or hand layout; the Python layout generators here target Magic and do not carry over |
| DRC | Magic + official KLayout deck | IHP KLayout (and Magic) DRC decks (doc); check minimal and maximal sets | Run both |
| LVS | Netgen | KLayout LVS is the documented flow (doc); Netgen is not mentioned there | New extraction decks; Netgen can remain as a second check if the netlist exporter allows |
| Extraction | Magic `extresist` (R and C) | PEX with Magic or KLayout (doc, also Calibre); check output formats | Redo the wire-resistance study with a supported deck |
| Pads / padframe | Sky130 chip-level pad ring of this entry | IHP padframe for the shuttle (check which run and pad cells the call specifies) | New top level |
| Corners | tt, ss, ff (sf, fs open) | IHP provides typical, slow, fast and mismatch models (check) | Re-run the corner table |

## Order of work (estimates, not commitments)
1. Read the call text for the fabrication run: area, pads, allowed flow, deadline (half a day).
2. Re-size the inverter amplifier and switches in the behavioural-plus-SPICE loop on SG13G2 models, schematic only (2 days).
3. Schematic-level closed-loop SNDR at tt/ss/ff with the same testbench (1 day).
4. Layout of TG, amplifier, comparator, clock generator and capacitor array in KLayout with IHP DRC clean (1-2 weeks).
5. LVS clean, parasitic extraction with resistance, post-layout loop (about 1 week).
6. Chip-level integration with the padframe and the decimator macro (about 1 week).

## Risks
- The 3.3 V devices in SG13G2 are different transistors with different threshold and gain; the 60 dB-class SNDR margin depends on the amplifier gain at the low-gain operating point, which may not carry over.
- The Sky130 layouts cannot be reused; all effort is in layout and verification, not in the architecture.
- No silicon exists for the Sky130 design either; the port plan does not change that statement.


Verified (doc, 26 Nov 2026): 1.2 V thin-oxide and 3.3 V thick-oxide modules; 5 thin plus 2 thick aluminium metals (2 and 3 um) and a MIM layer; LVS device names nmos, nmosHV, pmos, pmosHV, cmim; DRC in Magic and KLayout, LVS in KLayout, PEX in Magic, KLayout and Calibre.
Not verified: Lmin and Vth of the HV devices, MIM density and voltage rating, the simulator model set, the padframe of the target run.

## Award conditions that affect the port (call page, updated 10 Dec 2026)
- Fabrication is in an IHP open-source MPW run (SG13G2 or SG13CMOS5L, as the run requires). A winning Sky130 design is taped out only after the authors port it; the PDK plays no part in judging.
- The design must fit in 5 mm2 including the IHP padframe. The Sky130 tile is 0.072 mm2, so the area budget is not the risk; the pad ring, ESD and the thick-oxide 3.3 V devices are (all unchecked here).
- Chips go to a legal entity the team is affiliated with, not to a person, after export-control and sanctions checks. The affiliation (the university) must agree before the winners are announced.
- The receiving team publishes measurements within 12 months and presents them at a later SMACD. No measurement exists today.
