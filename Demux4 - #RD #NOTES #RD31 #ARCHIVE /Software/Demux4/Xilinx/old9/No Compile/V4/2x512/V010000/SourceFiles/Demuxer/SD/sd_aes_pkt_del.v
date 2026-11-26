//------------------------------------------------------------------------------ 
// Copyright (c) 2006 Xilinx, Inc. 
// All Rights Reserved 
//------------------------------------------------------------------------------ 
//   ____  ____ 
//  /   /\/   / 
// /___/  \  /   Vendor: Xilinx 
// \   \   \/    Author: John F. Snow, Advanced Product Division, Xilinx, Inc.
//  \   \        Filename: $RCSfile: sd_aes_pkt_del.v,rcs $
//  /   /        Date Last Modified:  $Date: 2006-03-28 08:51:24-07 $
// /___/   /\    Date Created: Mar 15, 2006 
// \   \  /  \ 
//  \___\/\___\ 
// 
//
// Revision History: 
// $Log: sd_aes_pkt_del.v,rcs $
// Revision 1.0  2006-03-28 08:51:24-07  jsnow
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
This is the audio packet deletion module. If enabled, it will change the DID
word of a packet to the deletion marker DID value and recalculate the
checksum for the packet.

This module is driven by the timing of the demultiplexer input FSM. It has
no state machine of its own, and acts as an extension of the input FSM.
*/
//------------------------------------------------------------------------------

`timescale 1 ps / 1ps

module sd_aes_pkt_del (
    input  wire                     clk,            // clock input
    input  wire                     ce,             // clock enable
    input  wire [9:0]               video_in,       // input video
    input  wire [3:0]               del_groups,     // unary audio group delete bits
    input  wire [1:0]               group_now,      // current audio group
    input  wire                     audio_did,      // video_in is audio pkt DID
    input  wire                     cs_word,        // video_in is CS word
    output reg  [9:0]               video_out);     // modified output video

//------------------------------------------------------------------------------
// Internal signal definitions
//

reg  [8:0]          cs;                     // checksum calculation register
reg                 del_pkt;                // 1 when packet is to be deleted
reg                 del_pkt_reg;            // loads del_pkt when audio_did asserted
reg  [9:0]          video_in_reg;           // matches delay in sd_aes_demux

//
// Video input register
//
// This register matches the input delay in the normal demultiplexer path so
// that the timing of the input state machine is correct.
//
always @ (posedge clk)
    if (ce)
        video_in_reg <= video_in;

//
// Assert del_pkt if the the del_groups bit for the audio group indicated by
// the group_now value is 1.
//
always @ *
    case(group_now)
        2'b00:  del_pkt <= del_groups[0];
        2'b01:  del_pkt <= del_groups[1];
        2'b10:  del_pkt <= del_groups[2];
        2'b11:  del_pkt <= del_groups[3];
    endcase

always @ (posedge clk)
    if (audio_did)
        del_pkt_reg <= del_pkt;

//
// Compute a new checksum value for the deleted packet.
//
always @ (posedge clk)
    if (ce) begin
        if (audio_did)
            cs <= 9'h180;
        else
            cs <= cs + video_in_reg[8:0];
    end
            
//
// Video mux
//
// The mux normally outputs the contents of the video_in_reg. However, it will
// insert the deletion marker in the DID word or insert the updated checksum
// in the CS word under the right conditions.
//
always @ *
    if (audio_did & del_pkt)
        video_out <= 10'h180;       // deletion marker DID
    else if (cs_word & del_pkt_reg)
        video_out <= {~cs[8], cs};
    else
        video_out <= video_in_reg;

endmodule
