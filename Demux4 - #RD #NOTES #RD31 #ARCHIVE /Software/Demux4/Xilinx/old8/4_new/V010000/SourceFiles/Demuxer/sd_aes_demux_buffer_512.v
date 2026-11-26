//------------------------------------------------------------------------------ 
// Copyright (c) 2006 Xilinx, Inc. 
// All Rights Reserved 
//------------------------------------------------------------------------------ 
//   ____  ____ 
//  /   /\/   / 
// /___/  \  /   Vendor: Xilinx 
// \   \   \/    Author: John F. Snow, Advanced Product Division, Xilinx, Inc.
//  \   \        Filename: $RCSfile: sd_aes_demux_buffer_512.v,rcs $
//  /   /        Date Last Modified:  $Date: 2006-03-28 08:50:31-07 $
// /___/   /\    Date Created: Mar 15, 2006 
// \   \  /  \ 
//  \___\/\___\ 
// 
//
// Revision History: 
// $Log: sd_aes_demux_buffer_512.v,rcs $
// Revision 1.0  2006-03-28 08:50:31-07  jsnow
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
This module contains the block RAMs necessary to implement a 512-deep audio
sample buffer for the AES audio demultiplexer.
*/
//------------------------------------------------------------------------------

`timescale 1 ps / 1ps

module sd_aes_demux_buffer_512 
#(  parameter                       ADR_WIDTH = 9)  // RAM address width
(   input  wire                     clk,            // clock input
    input  wire                     in_ce,          // write clock enable
    input  wire                     out_ce,         // read clock enable
    input  wire [ADR_WIDTH-1:0]     waddr,          // write address
    input  wire [ADR_WIDTH-1:0]     raddr,          // read address
    input  wire                     audio_we,       // audio sample write enable
    input  wire [35:0]              audio_din,      // audio sample data in
    output wire [35:0]              audio_dout,     // audio sample data out
    input  wire                     ext_we,         // ext data write enable
    input  wire [17:0]              ext_din,        // ext data input
    output wire [17:0]              ext_dout);      // ext data output

localparam MSB_ADR = ADR_WIDTH - 1;     // MSB of RAM address


wire    [31:0]      audio_out;
wire    [3:0]       audio_outp;
wire    [15:0]      ext_out;
wire    [1:0]       ext_outp;

RAMB16_S36_S36 #(
    .WRITE_MODE_A   ("READ_FIRST"),
    .WRITE_MODE_B   ("READ_FIRST"))
AUDRAM (
    .DOA            (),
    .DOPA           (),
    .DOB            (audio_out),
    .DOPB           (audio_outp),
    .ADDRA          (waddr),
    .ADDRB          (raddr),
    .CLKA           (clk),
    .CLKB           (clk),
    .DIA            (audio_din[31:0]),
    .DIB            (32'd0),
    .DIPA           (audio_din[35:32]),
    .DIPB           (4'd0),
    .ENA            (in_ce),
    .ENB            (out_ce),
    .SSRA           (1'b0),
    .SSRB           (1'b0),
    .WEA            (audio_we),
    .WEB            (1'b0));

assign audio_dout = {audio_outp, audio_out};

RAMB16_S18_S18 #(
    .WRITE_MODE_A   ("READ_FIRST"),
    .WRITE_MODE_B   ("READ_FIRST"))
EXTRAM (
    .DOA            (),
    .DOPA           (),
    .DOB            (ext_out),
    .DOPB           (ext_outp),
    .ADDRA          ({2'b00, waddr[MSB_ADR:1]}),
    .ADDRB          ({2'b00, raddr[MSB_ADR:1]}),
    .CLKA           (clk),
    .CLKB           (clk),
    .DIA            (ext_din[15:0]),
    .DIB            (16'd0),
    .DIPA           (ext_din[17:16]),
    .DIPB           (2'd0),
    .ENA            (in_ce),
    .ENB            (out_ce),
    .SSRA           (1'b0),
    .SSRB           (1'b0),
    .WEA            (ext_we),
    .WEB            (1'b0));

assign ext_dout = {ext_outp, ext_out};

endmodule
