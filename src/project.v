/*
 * Copyright (c) 2026 Alexander Co Abad
 * SPDX-License-Identifier: Apache-2.0
 *
 * Behavioural stub for the Tiny Tapeout flow: the real design is the hand-made layout in gds/ and lef/ (analog modulator + CIC2 decimator).
 */

`default_nettype none

module tt_um_alexandercoabad_dsm_adc (
    input  wire       VGND,
    input  wire       VDPWR,    // 1.8 V power supply (decimator, level shifters)
    input  wire       VAPWR,    // 3.3 V power supply (modulator)
    input  wire [7:0] ui_in,    // Dedicated inputs (unused)
    output wire [7:0] uo_out,   // decimated code bits [7:0]
    input  wire [7:0] uio_in,   // IOs: Input path (unused)
    output wire [7:0] uio_out,  // uio_out[1:0] = code bits [9:8], rest tied low
    output wire [7:0] uio_oe,   // IOs: Enable path (active high: 0=input, 1=output)
    inout  wire [7:0] ua,       // Analog pins, only ua[5:0] can be used
    input  wire       ena,      // always 1 when the design is powered
    input  wire       clk,      // clock (not used: the modulator clock comes in on ua[4], 3.3 V)
    input  wire       rst_n     // reset_n - low to reset the decimator
);

endmodule
