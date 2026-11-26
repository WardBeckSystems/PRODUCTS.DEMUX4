//------------------------------------------------------------------------------ 
// Copyright (c) 2006 Xilinx, Inc. 
// All Rights Reserved 
//------------------------------------------------------------------------------ 
//   ____  ____ 
//  /   /\/   / 
// /___/  \  /   Vendor: Xilinx 
// \   \   \/    Author: John F. Snow, Advanced Product Division, Xilinx, Inc.
//  \   \        Filename: $RCSfile: sd_aes_demux_buffer_2K.v,rcs $
//  /   /        Date Last Modified:  $Date: 2006-03-28 08:50:04-07 $
// /___/   /\    Date Created: Mar 15, 2006 
// \   \  /  \ 
//  \___\/\___\ 
// 
//
// Revision History: 
// $Log: sd_aes_demux_buffer_2K.v,rcs $
// Revision 1.0  2006-03-28 08:50:04-07  jsnow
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
This module contains the block RAMs necessary to implement a 2K-deep audio
sample buffer for the AES audio demultiplexer.
*/
//------------------------------------------------------------------------------

`timescale 1 ps / 1ps

module sd_aes_demux_buffer_2K 
#(  parameter                       ADR_WIDTH = 11) // RAM address width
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

//------------------------------------------------------------------------------
// Internal signal definitions
wire    [31:0]      aram_out0;
wire    [31:0]      aram_out1;
wire    [31:0]      aram_out2;
wire    [31:0]      aram_out3;
wire    [3:0]       aram_outp0;
wire    [3:0]       aram_outp1;
wire    [3:0]       aram_outp2;
wire    [3:0]       aram_outp3;
reg                 aram_we0;
reg                 aram_we1;
reg                 aram_we2;
reg                 aram_we3;
reg     [31:0]      audio_out;
reg     [3:0]       audio_outp;
wire    [15:0]      ext_out;
wire    [1:0]       ext_outp;

//
// Write address decoder
//
// Decode the MS 2 bits of the write address and generate four write enables for
// the four audio RAMs.
//
/* Ali-Rem Start
always @ *
begin
    aram_we0 = 1'b0;
    aram_we1 = 1'b0;
    aram_we2 = 1'b0;
    aram_we3 = 1'b0;

    case(waddr[10:9])
        2'b00: aram_we0 <= 1'b1;
        2'b01: aram_we1 <= 1'b1;
        2'b10: aram_we2 <= 1'b1;
        2'b11: aram_we3 <= 1'b1;
    endcase
end
//Ali-Rem End */

//Ali-Add Start    
always @ *
begin
    case(waddr[10:9])
        2'b00: 
		begin
			aram_we0 = 1'b1;
			aram_we1 = 1'b0;
			aram_we2 = 1'b0;
			aram_we3 = 1'b0;
		end
        2'b01: 
		begin
			aram_we1 = 1'b1;
			aram_we0 = 1'b0;
			aram_we2 = 1'b0;
			aram_we3 = 1'b0;
		end	
        2'b10: 
		begin
			aram_we2 = 1'b1;
			aram_we0 = 1'b0;
			aram_we1 = 1'b0;
			aram_we3 = 1'b0;
		end
        2'b11: 
		begin
			aram_we3 = 1'b1;
			aram_we0 = 1'b0;
			aram_we1 = 1'b0;
			aram_we2 = 1'b0;
		end
		default:
		begin
			aram_we0 = 1'b0;
			aram_we1 = 1'b0;
			aram_we2 = 1'b0;
			aram_we3 = 1'b0;
		end
    endcase
end
//Ali-Add End
//
// Audio RAM
//
// This RAM holds the audio samples and is configured as a 512x36 RAM.
//
RAMB16_S36_S36 #(
    .WRITE_MODE_A   ("READ_FIRST"),
    .WRITE_MODE_B   ("READ_FIRST"))
AUDRAM0 (
    .DOA            (),
    .DOPA           (),
    .DOB            (aram_out0),
    .DOPB           (aram_outp0),
    .ADDRA          (waddr[8:0]),
    .ADDRB          (raddr[8:0]),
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
    .WEA            (aram_we0),
    .WEB            (1'b0));

RAMB16_S36_S36 #(
    .WRITE_MODE_A   ("READ_FIRST"),
    .WRITE_MODE_B   ("READ_FIRST"))
AUDRAM1 (
    .DOA            (),
    .DOPA           (),
    .DOB            (aram_out1),
    .DOPB           (aram_outp1),
    .ADDRA          (waddr[8:0]),
    .ADDRB          (raddr[8:0]),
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
    .WEA            (aram_we1),
    .WEB            (1'b0));

RAMB16_S36_S36 #(
    .WRITE_MODE_A   ("READ_FIRST"),
    .WRITE_MODE_B   ("READ_FIRST"))
AUDRAM2 (
    .DOA            (),
    .DOPA           (),
    .DOB            (aram_out2),
    .DOPB           (aram_outp2),
    .ADDRA          (waddr[8:0]),
    .ADDRB          (raddr[8:0]),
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
    .WEA            (aram_we2),
    .WEB            (1'b0));

RAMB16_S36_S36 #(
    .WRITE_MODE_A   ("READ_FIRST"),
    .WRITE_MODE_B   ("READ_FIRST"))
AUDRAM3 (
    .DOA            (),
    .DOPA           (),
    .DOB            (aram_out3),
    .DOPB           (aram_outp3),
    .ADDRA          (waddr[8:0]),
    .ADDRB          (raddr[8:0]),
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
    .WEA            (aram_we3),
    .WEB            (1'b0));

//
// Audio RAM output MUX
//
// This MUX selects the output of one of the four RAMs based on the 2 MS bits 
// of the read address.
//
always @ *
    case(raddr[10:9])
        2'b00:  begin
                    audio_out  <= aram_out0;
                    audio_outp <= aram_outp0;
                end
        2'b01:  begin
                    audio_out  <= aram_out1;
                    audio_outp <= aram_outp1;
                end
        2'b10:  begin
                    audio_out  <= aram_out2;
                    audio_outp <= aram_outp2;
                end
        2'b11:  begin
                    audio_out  <= aram_out3;
                    audio_outp <= aram_outp3;
                end
        endcase

assign audio_dout = {audio_outp, audio_out};

//
// Extended data RAM
//
// This RAM holds the extended data and is configured as 1024x18. The extended
// data RAM only needs to be half as big as the total buffer depth, so this
// 1024x18 RAM is sufficient for a 2K sample buffer depth.
//
RAMB16_S18_S18 #(
    .WRITE_MODE_A   ("READ_FIRST"),
    .WRITE_MODE_B   ("READ_FIRST"))
EXTRAM (
    .DOA            (),
    .DOPA           (),
    .DOB            (ext_out),
    .DOPB           (ext_outp),
    .ADDRA          (waddr[MSB_ADR:1]),
    .ADDRB          (raddr[MSB_ADR:1]),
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
