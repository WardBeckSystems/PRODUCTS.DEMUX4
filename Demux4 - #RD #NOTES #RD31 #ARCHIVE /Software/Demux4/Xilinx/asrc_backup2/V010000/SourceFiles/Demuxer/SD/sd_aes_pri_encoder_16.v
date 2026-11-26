//------------------------------------------------------------------------------ 
// Copyright (c) 2006 Xilinx, Inc. 
// All Rights Reserved 
//------------------------------------------------------------------------------ 
//   ____  ____ 
//  /   /\/   / 
// /___/  \  /   Vendor: Xilinx 
// \   \   \/    Author: John F. Snow, Advanced Product Division, Xilinx, Inc.
//  \   \        Filename: $RCSfile: sd_aes_pri_encoder_16.v,rcs $
//  /   /        Date Last Modified:  $Date: 2006-03-28 08:51:50-07 $
// /___/   /\    Date Created: Mar 15, 2006 
// \   \  /  \ 
//  \___\/\___\ 
// 
//
// Revision History: 
// $Log: sd_aes_pri_encoder_16.v,rcs $
// Revision 1.0  2006-03-28 08:51:50-07  jsnow
// Initial release
//
//------------------------------------------------------------------------------ 
//
//     XILINX IS PROVIDING THIS DESIGN, CODE, OR INFORMATION "AS IS"
//     SOLELY FOR USE IN DEVELOPING PROGRAMS AND SOLUTIONS FOR
//     XILINX DEVICES.  BY PROVIDING THIS DESIGN, CODE, OR INFORMATION
//     AS ONE POSSIBLE IMPLEMENTATION OF THIS FEATURE, APPLICATION
//     OR STANDARD, XILINX IS MAKING NO REPRESENTATION THAT THIS
//     IMPLEMENTATION IS FREE FROM ANY CLAIMS OF INFRINGEMENT,
//     AND YOU ARE RESPONSIBLE FOR OBTAINING ANY RIGHTS YOU MAY REQUIRE
//     FOR YOUR IMPLEMENTATION.  XILINX EXPRESSLY DISCLAIMS ANY
//     WARRANTY WHATSOEVER WITH RESPECT TO THE ADEQUACY OF THE
//     IMPLEMENTATION, INCLUDING BUT NOT LIMITED TO ANY WARRANTIES OR
//     REPRESENTATIONS THAT THIS IMPLEMENTATION IS FREE FROM CLAIMS OF
//     INFRINGEMENT, IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS
//     FOR A PARTICULAR PURPOSE.
//
//------------------------------------------------------------------------------ 
/*
This is a 16-bit priority encoder. The output is a 4-bit binary encoded value.
The 4-bit output value is registered in an output register loaded only when 
the ld input is High. If there are no input bits asserted, the encoder
defaults to an output code of 4'b1000. There is an additional output called
all_low that will be High if none of the inputs are asserted. The all_low
output is not registered and therefore reflects the status of the inputs in
real time. 

This module was designed to work with the AES audio demultiplexer's input 
stream controller. The all_low output is used as an input to a state machine
that decides when to load the output register of the priority encoder, doing
so only if the all_low signal is not asserted.
*/
//------------------------------------------------------------------------------

`timescale 1 ps / 1ps

module sd_aes_pri_encoder_16 (      
    input  wire         clk,                    // clock input
    input  wire         ld,                     // output reg loads when High
    input  wire [15:0]  d,                      // inputs
    output wire         all_low,                // 1 when d[15:0] are all 0
    output wire [3:0]   y);                     // binary encoded output


//------------------------------------------------------------------------------
// Internal signal definitions
//
wire            all_low_ls;     // 1 when d[7:0] are all low
wire            all_low_ms;     // 1 when d[15:8] are all low
wire            all_low_int;    // internal version of all_low output
reg  [7:0]      pe_ls_out;      // output of LS 8-bit priority encoder
reg  [7:0]      pe_ms_out;      // output of MS 8-bit priority encoder
wire [7:0]      pe_mux;         // muxes between pe_ls_out and pe_ms_out
reg  [8:0]      out_reg;        // output register
reg  [2:0]      encoder_out;    // output of 8:3 encoder
integer         i, j;           // iteration variables for 8-bit encoders

//
// All input low detector
//
assign all_low_ls = ~|d[7:0];
assign all_low_ms = ~|d[15:8];
assign all_low_int = all_low_ls & all_low_ms;
assign all_low = all_low_int;

//
// The priority encoder is implemented as two 16-bit priority encoders with
// a mux that selects the output of the LS priority encoder when all_low_ls
// is not asserted.

//
// LS 8-bit priority encoder
//
always @ *
begin
    pe_ls_out[0] <= d[0];

    for (i=1; i<8; i=i+1)
        pe_ls_out[i] <= d[i] & ~pe_ls_out[i-1];
end

//
// MS 8-bit priority encoder
//
always @ *
begin
    pe_ms_out[0] <= d[8];

    for (j=1; j<8; j=j+1)
        pe_ms_out[j] <= d[j+8] & ~pe_ms_out[j-1];
end

assign pe_mux = all_low_ls ? pe_ms_out : pe_ls_out;

//
// Output register
//
always @ (posedge clk)
    if (ld)
        out_reg <= {all_low_ls, pe_mux};

//
// Output encoder
//
// This logic encodes the unary out_reg bits into a 4-bit binary value. The
// case statement only needs to encode the LS 3-bits because the MS bit from
// output register is already correctly encoded.
//
always @ *
    casex(out_reg[7:0])
        8'b???????1:    encoder_out <= 3'd0;
        8'b??????1?:    encoder_out <= 3'd1;
        8'b?????1??:    encoder_out <= 3'd2;
        8'b????1???:    encoder_out <= 3'd3;
        8'b???1????:    encoder_out <= 3'd4;
        8'b??1?????:    encoder_out <= 3'd5;
        8'b?1??????:    encoder_out <= 3'd6;
        8'b1???????:    encoder_out <= 3'd7;
        default:        encoder_out <= 3'd0;
    endcase

assign y = {out_reg[8], encoder_out};

endmodule

