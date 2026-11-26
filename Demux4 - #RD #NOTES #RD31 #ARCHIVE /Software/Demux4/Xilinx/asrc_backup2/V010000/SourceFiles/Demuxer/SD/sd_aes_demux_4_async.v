//------------------------------------------------------------------------------ 
// Copyright (c) 2006 Xilinx, Inc. 
// All Rights Reserved 
//------------------------------------------------------------------------------ 
//   ____  ____ 
//  /   /\/   / 
// /___/  \  /   Vendor: Xilinx 
// \   \   \/    Author: John F. Snow, Advanced Product Division, Xilinx, Inc.
//  \   \        Filename: $RCSfile: sd_aes_demux_4_async.v,rcs $
//  /   /        Date Last Modified:  $Date: 2006-03-28 08:48:32-07 $
// /___/   /\    Date Created: Mar 15, 2006 
// \   \  /  \ 
//  \___\/\___\ 
// 
//
// Revision History: 
// $Log: sd_aes_demux_4_async.v,rcs $
// Revision 1.0  2006-03-28 08:48:32-07  jsnow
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
This wrapper module implements a four-stream audio demultiplexer. It includes 
the input FIFOs, input FIFO control, and ADF/TRS detectors. Each input video
stream is considered to be asynchronous from each other and from the clock
that runs the core demultiplexer.
*/
//------------------------------------------------------------------------------

`timescale 1 ps / 1ps

module sd_aes_demux_4_async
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
    input  wire [9:0]   strm0_din,      // stream0: input video data
    input  wire         strm0_wclk,     // stream0: fifo write clock
    input  wire         strm0_we,       // stream0: fifo write enable
    output wire         strm0_full,     // stream0: fifo full

    input  wire [9:0]   strm1_din,      // stream1: input video data
    input  wire         strm1_wclk,     // stream1: fifo write clock
    input  wire         strm1_we,       // stream1: fifo write enable
    output wire         strm1_full,     // stream1: fifo full

    input  wire [9:0]   strm2_din,      // stream2: input video data
    input  wire         strm2_wclk,     // stream2: fifo write clock
    input  wire         strm2_we,       // stream2: fifo write enable
    output wire         strm2_full,     // stream2: fifo full

    input  wire [9:0]   strm3_din,      // stream3: input video data
    input  wire         strm3_wclk,     // stream3: fifo write clock
    input  wire         strm3_we,       // stream3: fifo write enable
    output wire         strm3_full,     // stream3: fifo full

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
wire                strm0_empty;        // fifo empty
wire                strm0_rden;         // fifo read enable
wire [11:0]         strm0_fifo_out;     // fifo data out
wire                strm0_adf;          // ADF detect
wire                strm0_sav;          // SAV detect
wire                strm0_eav;          // EAV detect
wire                strm0_wren;         // fifo write enable

wire                strm1_empty;        // fifo empty
wire                strm1_rden;         // fifo read enable
wire [11:0]         strm1_fifo_out;     // fifo data out
wire                strm1_adf;          // ADF detect
wire                strm1_sav;          // SAV detect
wire                strm1_eav;          // EAV detect
wire                strm1_wren;         // fifo write enable

wire                strm2_empty;        // fifo empty
wire                strm2_rden;         // fifo read enable
wire [11:0]         strm2_fifo_out;     // fifo data out
wire                strm2_adf;          // ADF detect
wire                strm2_sav;          // SAV detect
wire                strm2_eav;          // EAV detect
wire                strm2_wren;         // fifo write enable

wire                strm3_empty;        // fifo empty
wire                strm3_rden;         // fifo read enable
wire [11:0]         strm3_fifo_out;     // fifo data out
wire                strm3_adf;          // ADF detect
wire                strm3_sav;          // SAV detect
wire                strm3_eav;          // EAV detect
wire                strm3_wren;         // fifo write enable

//
// For each input stream, there is a TRS/ADF detection module, FIFO input
// control module, and a FIFO.
//

//
// Stream 0
//
sd_aes_trs_adf_detect TRSADF0 (
    .clk            (strm0_wclk),
    .rst            (rst),
    .ce             (strm0_we),
    .din            (strm0_din[9:2]),
    .adf            (strm0_adf),
    .eav            (strm0_eav),
    .sav            (strm0_sav));

sd_aes_demux_infifo_ctrl INCTRL0 (
    .clk            (strm0_wclk),
    .rst            (rst),
    .ce             (strm0_we),
    .eav            (strm0_eav),
    .sav            (strm0_sav),
    .we             (strm0_wren));

sd_aes_async_fifo FIFO0 (
    .wr_clk         (strm0_wclk),
    .wr_en          (strm0_wren),
    .rd_clk         (clk),
    .rd_en          (strm0_rden),
    .rst            (rst),
    .din            ({strm0_adf, strm0_sav, strm0_din}),
    .dout           (strm0_fifo_out),
    .full           (strm0_full),
    .empty          (strm0_empty));

//
// Stream 1
//

sd_aes_trs_adf_detect TRSADF1 (
    .clk            (strm1_wclk),
    .rst            (rst),
    .ce             (strm1_we),
    .din            (strm1_din[9:2]),
    .adf            (strm1_adf),
    .eav            (strm1_eav),
    .sav            (strm1_sav));

sd_aes_demux_infifo_ctrl INCTRL1 (
    .clk            (strm1_wclk),
    .rst            (rst),
    .ce             (strm1_we),
    .eav            (strm1_eav),
    .sav            (strm1_sav),
    .we             (strm1_wren));

sd_aes_async_fifo FIFO1 (
    .wr_clk         (strm1_wclk),
    .wr_en          (strm1_wren),
    .rd_clk         (clk),
    .rd_en          (strm1_rden),
    .rst            (rst),
    .din            ({strm1_adf, strm1_sav, strm1_din}),
    .dout           (strm1_fifo_out),
    .full           (strm1_full),
    .empty          (strm1_empty));

//
// Stream 2
//

sd_aes_trs_adf_detect TRSADF2 (
    .clk            (strm2_wclk),
    .rst            (rst),
    .ce             (strm2_we),
    .din            (strm2_din[9:2]),
    .adf            (strm2_adf),
    .eav            (strm2_eav),
    .sav            (strm2_sav));

sd_aes_demux_infifo_ctrl INCTRL2 (
    .clk            (strm2_wclk),
    .rst            (rst),
    .ce             (strm2_we),
    .eav            (strm2_eav),
    .sav            (strm2_sav),
    .we             (strm2_wren));

sd_aes_async_fifo FIFO2 (
    .wr_clk         (strm2_wclk),
    .wr_en          (strm2_wren),
    .rd_clk         (clk),
    .rd_en          (strm2_rden),
    .rst            (rst),
    .din            ({strm2_adf, strm2_sav, strm2_din}),
    .dout           (strm2_fifo_out),
    .full           (strm2_full),
    .empty          (strm2_empty));

//
// Stream 3
//

sd_aes_trs_adf_detect TRSADF3 (
    .clk            (strm3_wclk),
    .rst            (rst),
    .ce             (strm3_we),
    .din            (strm3_din[9:2]),
    .adf            (strm3_adf),
    .eav            (strm3_eav),
    .sav            (strm3_sav));

sd_aes_demux_infifo_ctrl INCTRL3 (
    .clk            (strm3_wclk),
    .rst            (rst),
    .ce             (strm3_we),
    .eav            (strm3_eav),
    .sav            (strm3_sav),
    .we             (strm3_wren));

sd_aes_async_fifo FIFO3 (
    .wr_clk         (strm3_wclk),
    .wr_en          (strm3_wren),
    .rd_clk         (clk),
    .rd_en          (strm3_rden),
    .rst            (rst),
    .din            ({strm3_adf, strm3_sav, strm3_din}),
    .dout           (strm3_fifo_out),
    .full           (strm3_full),
    .empty          (strm3_empty));

//
// Core demux module
//
sd_aes_demux_4
#(  .STRICT_EXT_PKT_MODE    (STRICT_EXT_PKT_MODE))
DMX (
    .clk            (clk),
    .rst            (rst),
    .in_ce          (in_ce),
    .out_ce         (out_ce),
    .ignore_cs_errs (ignore_cs_errs),
    .strm0_adf      (strm0_fifo_out[11]),
    .strm0_sav      (strm0_fifo_out[10]),
    .strm0_din      (strm0_fifo_out[9:0]),
    .strm0_empty    (strm0_empty),
    .strm0_rden     (strm0_rden),
    .strm1_adf      (strm1_fifo_out[11]),
    .strm1_sav      (strm1_fifo_out[10]),
    .strm1_din      (strm1_fifo_out[9:0]),
    .strm1_empty    (strm1_empty),
    .strm1_rden     (strm1_rden),
    .strm2_adf      (strm2_fifo_out[11]),
    .strm2_sav      (strm2_fifo_out[10]),
    .strm2_din      (strm2_fifo_out[9:0]),
    .strm2_empty    (strm2_empty),
    .strm2_rden     (strm2_rden),
    .strm3_adf      (strm3_fifo_out[11]),
    .strm3_sav      (strm3_fifo_out[10]),
    .strm3_din      (strm3_fifo_out[9:0]),
    .strm3_empty    (strm3_empty),
    .strm3_rden     (strm3_rden),
    .sf             (sf),
    .audio          (audio),
    .audio_is_24b   (audio_is_24b),
    .stream_out     (stream_out),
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
    .clr_present    (clr_present),
    .strm0_present  (strm0_present),
    .strm1_present  (strm1_present),
    .strm2_present  (strm2_present),
    .strm3_present  (strm3_present),
    .current_stream (current_stream),
    .chpair_demux_en(chpair_demux_en),
    .drop_pkt_err   (drop_pkt_err),
    .drop_pkt_code  (drop_pkt_code),
    .pkt_cs_err     (pkt_cs_err),
    .pkt_start      (pkt_start),
    .ctrl_pkt_strobe(ctrl_pkt_strobe),
    .ctrl_pkt_data  (ctrl_pkt_data),
    .ctrl_pkt_group (ctrl_pkt_group),
    .ctrl_pkt_stream(ctrl_pkt_stream),
    .ctrl_pkt_word  (ctrl_pkt_word));

endmodule
