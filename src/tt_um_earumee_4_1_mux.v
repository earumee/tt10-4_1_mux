/*
 * Copyright (c) 2024 Your Name
 * SPDX-License-Identifier: Apache-2.0
 */

`default_nettype none

module tt_um_earumee_4_1_mux (
    input  wire [7:0] ui_in,    // Dedicated inputs
    output wire [7:0] uo_out,   // Dedicated outputs
    input  wire [7:0] uio_in,   // IOs: Input path
    output wire [7:0] uio_out,  // IOs: Output path
    output wire [7:0] uio_oe,   // IOs: Enable path
    input  wire       ena,
    input  wire       clk,
    input  wire       rst_n
);
    wire I0 = ui_in[0];
    wire I1 = ui_in[1];
    wire I2 = ui_in[2];
    wire I3 = ui_in[3];
    wire S0 = ui_in[4];
    wire S1 = ui_in[5];

    wire Y = S1 ? (S0 ? I3 : I2) : (S0 ? I1 : I0);

    assign uo_out  = {7'b0, Y};
    assign uio_out = 8'b0;
    assign uio_oe  = 8'b0;

    // Mark unused inputs as used to avoid lint warnings
    wire _unused = &{ena, clk, rst_n, uio_in, ui_in[7:6], 1'b0};
endmodule
