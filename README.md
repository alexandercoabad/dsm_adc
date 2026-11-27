# SD ADC for Tiny Tapeout: 1-bit delta-sigma modulator (Sky130, 3.3 V) + CIC2 decimator (1.8 V)

Work in progress. This repository is the Tiny Tapeout packaging of the SMACD 2027 open-source design-contest entry. It is **not yet ready for the Tiny Tapeout GDS action**: the tile top level (`gds/`, `lef/`) is missing; see `docs/TT_PORT_NOTES.md` for what is done, what is blocked and why.

| Folder | Content |
|---|---|
| `layout/modulator/` | met5-free modulator GDS (DRC/LVS re-checked) and its schematic netlist |
| `layout/levelshift/` | 3.3 V to 1.8 V level shifter |
| `layout/decimator/` | hardened CIC2 decimator macro (GDS, LEF, gate netlist) from the Tiny Tapeout flow |
| `layout/tools/strip_met5.py` | removes met5 and via4 shapes |
| `reports/` | LVS and DRC logs of the met5-free modulator |
| `info.yaml`, `src/project.v` | Tiny Tapeout metadata and stub (tile size is an assumption) |

License: Apache-2.0 (code), see `LICENSE`.
