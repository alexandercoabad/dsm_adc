# Gate-level replay of the tile bitstream through the decimator

`run_gl.sh` takes the saved 4096-bit record of the extracted tile modulator (`../pex/results/top_bits_pexp_tt_noleak_gear.txt`, no resistor, Gear solver, 59.5 dB) and feeds it to (a) the post-layout netlist of the hardened decimator `tt_um_cic2_decimator.nl.v` (sky130_fd_sc_hd functional models, zero delay) and (b) the RTL `cic_adc_out`. Result (`result.txt`):

* 4098 clock cycles compared (including 2 after the record): 0 mismatches between the gate-level code `{uio_out[1:0], uo_out}` and the RTL code.
* 32 output codes, identical to the Python bit-exact model (`model/cic_model.py`).
* The decimator starts from unknown (X) flip-flop states with `rst_n` low for 3 clocks; all outputs after that are defined, so the reset works in the gate-level model.
* Decimated SNDR of these codes: 53.9 dB (30 codes, rough, `tools/decimated_sndr.py`; the 10-bit output quantisation and the few codes cost several dB against the 59.5 dB of the bitstream).

Limits: functional, zero-delay simulation of the decimator alone; the bitstream is not fed through the extracted level shifters in this run (they were simulated separately with the modulator, `../pex/gate_loads/`), and there is no timing or power-supply sequencing. Needs `iverilog` and the sky130_fd_sc_hd `cells/` directory (`SC_HD_CELLS`).
