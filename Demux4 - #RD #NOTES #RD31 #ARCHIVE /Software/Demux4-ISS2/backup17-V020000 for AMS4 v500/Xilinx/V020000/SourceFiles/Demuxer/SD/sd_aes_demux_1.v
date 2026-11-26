//------------------------------------------------------------------------------ 
// Copyright (c) 2006 Xilinx, Inc. 
// All Rights Reserved 
//------------------------------------------------------------------------------ 
//   ____  ____ 
//  /   /\/   / 
// /___/  \  /   Vendor: Xilinx 
// \   \   \/    Author: John F. Snow, Advanced Product Division, Xilinx, Inc.
//  \   \        Filename: $RCSfile: sd_aes_demux_1.v,rcs $
//  /   /        Date Last Modified:  $Date: 2006-03-28 08:47:52-07 $
// /___/   /\    Date Created: Mar 15, 2006 
// \   \  /  \ 
//  \___\/\___\ 
// 
//
// Revision History: 
// $Log: sd_aes_demux_1.v,rcs $
// Revision 1.0  2006-03-28 08:47:52-07  jsnow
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
AES audio from a single input SD video stream.
*/
//------------------------------------------------------------------------------

`timescale 1 ps / 1ps

module sd_aes_demux_1
#(  parameter           STRICT_EXT_PKT_MODE = 1)    // bit width of timeout counter
(
//
// Input clock and control signals
//
    input  wire         clk,            // input clock
    input  wire         rst,            // async reset
    input  wire         in_ce,          // input clock enable
    input  wire         out_ce,         // output clock enable
    input  wire         ignore_cs_errs, // if 1, audio samples will be retained
//                                      // if packet has a checksum error
// Input video data
//
    input  wire         adf,            // ADF detect: asserted on last ADF word
    input  wire         sav,            // SAV detect: asserted on SAV XYZ word
    input  wire [9:0]   din,            // input video data
//
// Output data and handshaking
//
    output wire         sf,             // 0 = subframe 0, 1 = subframe 1
    output wire [23:0]  audio,          // audio sample
    output wire         audio_is_24b,   // 1=24-bit audio, 0=20-bit audio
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
// Group/channel pair present flags: There is an 8-bit output port, one bit for 
// each channel pair in each possible audio group. These bits indicate whether 
// each channel pair in each audio group has been detected. These bits are 
// "sticky". Once a channel pair has been detected, its status signal will stay 
// set until the clr_grp_present input is asserted. The clr_present input is 
// used to clear the present flags.
//
    input  wire         clr_present,    // clears all audio group present flags
    output wire [7:0]   present,        // group & ch pairs present stream
    
//
// Channel pair demux control
//
// A '1' bit on this port enables the corresponding channel pair to be processed
// and output by the demultiplexer. Bit 0 corresponds to the first channel pair
// of audio group 0 (channels 1 & 2). Bit 7 corresponds to the second channel
// pair of audio group 3 (channels 15 & 16).
//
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
// packet information could be output simultaneously with audio data. 
//
    output wire         ctrl_pkt_strobe,// 1 when control packet data is output
    output wire [9:0]   ctrl_pkt_data,  // control packet data port
    output wire [1:0]   ctrl_pkt_group, // control packet audio group
    output wire [4:0]   ctrl_pkt_word,  // control packet word #

//
// Audio packet deletion signals
//
// This module can delete audio packets from the video stream. These signals
// support audio packet deletion. The 4-bit input port del_groups port contains
// one bit for each audio group (LSB controls audio group 1, MSB audio group 4).
// If the corresponding bit in del_groups is 1, all audio data packets, audio
// control packets, and extended data packets for that audio group will be
// deleted from the video stream. The resulting video stream is output on 
// video_out. This output port will output a video data word every time in_ce is
// asserted.
//
    output wire [9:0]   video_out,      // modified video output stream
    input  wire [3:0]   del_groups);    // indicates which audio groups to delete

//------------------------------------------------------------------------------
// Internal signals
//
wire [1:0]      group_now;              // audio group decoded from DID word
wire            audio_did;              // 1 when video word is audio packet DID
wire            cs_word;                // 1 when video word is audio packet CS

//
// Core audio demux module
//
sd_aes_demux 
#(  .STRICT_EXT_PKT_MODE    (STRICT_EXT_PKT_MODE))
DMX (
    .clk            (clk),
    .rst            (rst),
    .in_ce          (in_ce),
    .out_ce         (out_ce),
    .ignore_cs_errs (ignore_cs_errs),
    .adf            (adf),
    .sav            (sav),
    .din            (din),
    .stream_in      (4'b0000),
    .sf             (sf),
    .audio          (audio),
    .audio_is_24b   (audio_is_24b),
    .stream_out     (),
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
    .clr_present    ({15'b0, clr_present}),
    .strm0_present  (present),
    .strm1_present  (),
    .strm2_present  (),
    .strm3_present  (),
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
    .fltr_stream    (),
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
    .audio_did      (audio_did),
    .group_now      (group_now),
    .cs_word        (cs_word));

//
// Audio packet deletion module
//
sd_aes_pkt_del PKTDEL (
    .clk            (clk),
    .ce             (in_ce),
    .video_in       (din),
    .del_groups     (del_groups),
    .group_now      (group_now),
    .audio_did      (audio_did),
    .cs_word        (cs_word),
    .video_out      (video_out));

endmodule
