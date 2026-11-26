//------------------------------------------------------------------------------ 
// Copyright (c) 2006 Xilinx, Inc. 
// All Rights Reserved 
//------------------------------------------------------------------------------ 
//   ____  ____ 
//  /   /\/   / 
// /___/  \  /   Vendor: Xilinx 
// \   \   \/    Author: John F. Snow, Advanced Product Division, Xilinx, Inc.
//  \   \        Filename: $RCSfile: sd_aes_demux_4.v,rcs $
//  /   /        Date Last Modified:  $Date: 2006-03-28 08:48:11-07 $
// /___/   /\    Date Created: Mar 15, 2006 
// \   \  /  \ 
//  \___\/\___\ 
// 
//
// Revision History: 
// $Log: sd_aes_demux_4.v,rcs $
// Revision 1.0  2006-03-28 08:48:11-07  jsnow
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
This wrapper module provides all the ports necessary to demultiplex embedded
AES audio for up to four input video stream. The required input FIFOs and
FIFO control logic are not included in this module. See sd_aes_demux_4_sync and
sd_aes_demux_4_async for wrapper modules with the FIFOs included.
*/
//------------------------------------------------------------------------------

`timescale 1 ps / 1ps

module sd_aes_demux_4
#(  parameter           TIMEOUT_CNTR_BITS = 5,  // bit width of timeout counter
    parameter           STRICT_EXT_PKT_MODE = 1)// extended data packet policy
(
//
// Input clock and control signals
//
    input  wire         clk,            // input clock
    input  wire         rst,            // async reset
    input  wire         in_ce,          // input side clock enable
    input  wire         out_ce,         // output side clock enable
    input  wire         ignore_cs_errs, // if 1, audio samples will be retained
//                                      // if packet has a checksum error
// Input video data & handshaking
//
    input  wire         strm0_adf,      // stream0: ADF detect
    input  wire         strm0_sav,      // stream0: SAV detect
    input  wire [9:0]   strm0_din,      // stream0: input video data
    input  wire         strm0_empty,    // stream0: FIFO empty
    output wire         strm0_rden,     // stream0: FIFO read enable

    input  wire         strm1_adf,      // stream1: ADF detect
    input  wire         strm1_sav,      // stream1: SAV detect
    input  wire [9:0]   strm1_din,      // stream1: input video data
    input  wire         strm1_empty,    // stream1: FIFO empty
    output wire         strm1_rden,     // stream1: FIFO read enable

    input  wire         strm2_adf,      // stream2: ADF detect
    input  wire         strm2_sav,      // stream2: SAV detect
    input  wire [9:0]   strm2_din,      // stream2: input video data
    input  wire         strm2_empty,    // stream2: FIFO empty
    output wire         strm2_rden,     // stream2: FIFO read enable

    input  wire         strm3_adf,      // stream3: ADF detect
    input  wire         strm3_sav,      // stream3: SAV detect
    input  wire [9:0]   strm3_din,      // stream3: input video data
    input  wire         strm3_empty,    // stream3: FIFO empty
    output wire         strm3_rden,     // stream3: FIFO read enable

//
// Output data and handshaking
//
    output wire         sf,             // 0 = subframe 0, 1 = subframe 1
    output wire [23:0]  audio,          // audio sample
    output wire         audio_is_24b,   // 1=24-bit audio, 0=20-bit audio
    output wire [1:0]   stream_out,     // output stream number
    output wire [1:0]   audio_group,    // audio group number
    output wire         channel_pair,   // indicates channel pair in audio group
    output wire         chan,           // channel bit
    output wire         z,              // Z flag
    output wire         c,              // channel status bit
    output wire         u,              // user data bit
    output wire         v,              // valid bit
    output wire [7:0]   dbn,            // DBN of audio packet
    output wire         parity_err,     // parity error
    output wire         output_ready,   // 1 = output data is ready
    input  wire         output_ack,     // 1 = output data was taken
//
// Group/channel pair present flags: For each possible input video stream, there
// is an output port consisting of 8 bits, one bit for each channel pair in each
// possible audio group for that stream. These bits indicate whether each
// channel pair in each audio group has been detected. These bits are "sticky".
// Once a channel pair has been detected, its status signal will stay set until
// the clr_grp_present input is asserted. Each stream has a clr_present input
// that is used to clear its present flags.
//
    input  wire [3:0]   clr_present,    // clears all audio group present flags
    output wire [7:0]   strm0_present,  // group & ch pairs present stream0
    output wire [7:0]   strm1_present,  // group & ch pairs present stream1
    output wire [7:0]   strm2_present,  // group & ch pairs present stream2
    output wire [7:0]   strm3_present,  // group & ch pairs present stream3
    
//
// Channel pair demux control
//
// A '1' bit on this port enables the corresponding channel pair to be processed
// and output by the demultiplexer. Bit 0 corresponds to the first channel pair
// of audio group 0 (channels 1 & 2). Bit 7 corresponds to the second channel
// pair of audio group 3 (channels 15 & 16). The current_stream port indicates
// which input video stream is currently being processed so that external logic
// can change the chpair_demux_en value for each input stream.
//
    output wire [1:0]   current_stream, // current stream being processed
    input  wire [7:0]   chpair_demux_en,// channel pair demux enables

//
// Packet related signals
//
// These ports indicate packet error conditions.
//
// drop_pkt_err is asserted by the input state machine if it drops a packet
// because of an error condition. The reason for the dropped packet is indicated
// on the drop_pkt_code port. These signals are controlled by the input state
// machine.
//
// The pkt_start signal is asserted by the output state machine coincident with
// the first sample from each audio packet. pkt_cs_err is asserted by the
// output state machine coincident with the last sample of an audio packet when
// that packet has a checksum error.
//
    output wire         drop_pkt_err,   // an input packet was dropped
    output wire [2:0]   drop_pkt_code,  // reason for dropped packet
    output wire         pkt_cs_err,     // CS error detected in saved packet
                                        //   (only when ignore_cs_errs == 1)
    output wire         pkt_start,      // 1 on first sample of input packet

//
// Audio control packet outputs
//
// Control packet data is output from the demux as a series of 10-bit words.
// All 18 words of the payload portion of the audio control packet are output,
// including the two reserved words. The ctrl_pkt_strobe signal is asserted
// whenever a data word is output on ctrl_pkt_data. The audio group to which
// the audio control packet pertains is output on ctrl_pkt_group. A 5-bit
// word number is output on ctrl_pkt_word, indicating which word of the control
// packet is being output at the current time.
//
// The audio control packet information is output by the input state machine.
// The control packet related outputs are enabled by in_ce, not out_ce. Control
// packet information could be output simultaneously with audio data. And,
// the stream that contains the audio control packet is indicated by 
// ctrl_pkt_stream, not stream_out.
//
    output wire         ctrl_pkt_strobe,// 1 when control packet data is output
    output wire [9:0]   ctrl_pkt_data,  // control packet data port
    output wire [1:0]   ctrl_pkt_group, // control packet audio group
    output wire [1:0]   ctrl_pkt_stream,// control packet audio stream number
    output wire [4:0]   ctrl_pkt_word); // control packet word number

//------------------------------------------------------------------------------
// Internal signal definitions
//
wire [3:0]          current_stream_int; // full-width version of current_stream
wire [3:0]          stream_out_int;     // full-width version of stream_out
reg                 adf_mux;            // ADF mux
reg                 sav_mux;            // SAV mux
reg  [9:0]          din_mux;            // Input data mux
wire [15:0]         fifo_empty;         // FIFO empty vector
wire                debed_sav_in;       // sav input to demultiplexer w/timeout
wire [15:0]         fifo_rden;          // full-width FIFO read enable vector
wire [3:0]          stream_in;          // input stream number

//
// Input muxes for SAV, ADF, and input data
//
always @ *
    case(stream_in[1:0])
        2'b00: sav_mux <= strm0_sav;
        2'b01: sav_mux <= strm1_sav;
        2'b10: sav_mux <= strm2_sav;
        2'b11: sav_mux <= strm3_sav;
    endcase

always @ *
    case(stream_in[1:0])
        2'b00: adf_mux <= strm0_adf;
        2'b01: adf_mux <= strm1_adf;
        2'b10: adf_mux <= strm2_adf;
        2'b11: adf_mux <= strm3_adf;
    endcase

always @ *
    case(stream_in[1:0])
        2'b00: din_mux <= strm0_din;
        2'b01: din_mux <= strm1_din;
        2'b10: din_mux <= strm2_din;
        2'b11: din_mux <= strm3_din;
    endcase

//
// Input stream controller
//
assign fifo_empty = {12'hFFF, strm3_empty, strm2_empty, strm1_empty, strm0_empty};

sd_aes_demux_instream_ctrl 
#(  .TIMEOUT_CNTR_BITS  (TIMEOUT_CNTR_BITS))
DBDIN (
    .clk            (clk),
    .rst            (rst),
    .ce             (in_ce),
    .fifo_empty     (fifo_empty),
    .sav            (sav_mux),
    .fifo_rden      (fifo_rden),
    .stream         (stream_in),
    .timeout        (timeout),
    .debed_ce       (debed_ce));

assign debed_sav_in = sav_mux | timeout;
assign ctrl_pkt_stream = stream_in[1:0];
assign strm0_rden = fifo_rden[0];
assign strm1_rden = fifo_rden[1];
assign strm2_rden = fifo_rden[2];
assign strm3_rden = fifo_rden[3];

//
// Core demux module
//
sd_aes_demux
#(  .STRICT_EXT_PKT_MODE    (STRICT_EXT_PKT_MODE))
DMX (
    .clk            (clk),
    .rst            (rst),
    .in_ce          (debed_ce),
    .out_ce         (out_ce),
    .ignore_cs_errs (ignore_cs_errs),
    .adf            (adf_mux),
    .sav            (debed_sav_in),
    .din            (din_mux),
    .stream_in      (stream_in),
    .sf             (sf),
    .audio          (audio),
    .audio_is_24b   (audio_is_24b),
    .stream_out     (stream_out_int),
    .audio_group    (audio_group),
    .channel_pair   (channel_pair),
    .chan           (chan),
    .z              (z),
    .c              (c),
    .u              (u),
    .v              (v),
    .dbn            (dbn),
    .parity_err     (parity_err),
    .output_ready   (output_ready),
    .output_ack     (output_ack),
    .clr_present    ({12'b0, clr_present}),
    .strm0_present  (strm0_present),
    .strm1_present  (strm1_present),
    .strm2_present  (strm2_present),
    .strm3_present  (strm3_present),
    .strm4_present  (),
    .strm5_present  (),
    .strm6_present  (),
    .strm7_present  (),
    .strm8_present  (),
    .strm9_present  (),
    .strm10_present (),
    .strm11_present (),
    .strm12_present (),
    .strm13_present (),
    .strm14_present (),
    .strm15_present (),
    .fltr_stream    (current_stream_int),
    .fltr_pairs_grp1(chpair_demux_en[1:0]),
    .fltr_pairs_grp2(chpair_demux_en[3:2]),
    .fltr_pairs_grp3(chpair_demux_en[5:4]),
    .fltr_pairs_grp4(chpair_demux_en[7:6]),
    .drop_pkt_err   (drop_pkt_err),
    .drop_pkt_code  (drop_pkt_code),
    .pkt_cs_err     (pkt_cs_err),
    .pkt_start      (pkt_start),
    .ctrl_pkt_strobe(ctrl_pkt_strobe),
    .ctrl_pkt_data  (ctrl_pkt_data),
    .ctrl_pkt_group (ctrl_pkt_group),
    .ctrl_pkt_word  (ctrl_pkt_word),
    .audio_did      (),
    .group_now      (),
    .cs_word        ());

assign current_stream = current_stream_int[1:0];
assign stream_out  = stream_out_int[1:0];

endmodule
