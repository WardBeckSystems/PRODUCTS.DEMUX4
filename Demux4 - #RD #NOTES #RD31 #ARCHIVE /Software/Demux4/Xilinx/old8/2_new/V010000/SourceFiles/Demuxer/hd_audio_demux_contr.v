//------------------------------------------------------------------------------ 
// Copyright (c) 2008 Xilinx(R), Inc. 
// All Rights Reserved 
//------------------------------------------------------------------------------ 
//   ____  ____ 
//  /   /\/   / 
// /___/  \  /   Vendor: Xilinx 
// \   \   \/    Author: Reed P.Tidwell, Advanced Product Division, Xilinx, Inc.
//  \   \        Filename: $RCSfile: hd_audio_demux_contr.v,v $
//  /   /        Date Last Modified:  $Date: 2008-03-11 13:48:27-06 $
// /___/   /\    Date Created: March 10, 2008
// \   \  /  \ 
//  \___\/\___\ 
// 
//
// Revision History: 
// $Log: hd_audio_demux_contr.v,v $
// Revision 1.0  2008-03-11 13:48:27-06  reedt
// March 2008 release.
//
//------------------------------------------------------------------------------ 
// LIMITED WARRANTY AND DISCLAMER. These designs are provided to you "as is" or 
// as a template to make your own working designs. Xilinx and its licensors make 
// and you receive no warranties or conditions, express, implied, statutory or 
// otherwise, and Xilinx specifically disclaims any implied warranties of merch-
// antability, non-infringement, or fitness for a particular purpose. Xilinx 
// does not warrant that the functions contained in these designs will meet your 
// requirements, or that the operation of these designs will be uninterrupted or 
// error free, or that defects in the Designs will be corrected. Furthermore, 
// Xilinx does not warrant or make any representations regarding use or the 
// results of the use of the designs in terms of correctness, accuracy, 
// reliability, or otherwise. The designs are not covered by any other agreement 
// that you may have with Xilinx. 
//
// LIMITATION OF LIABILITY. In no event will Xilinx or its licensors be liable 
// for any damages, including without limitation direct, indirect, incidental, 
// special, reliance or consequential damages arising from the use or operation 
// of the designs or accompanying documentation, however caused and on any  
// theory of liability. This limitation will apply even if Xilinx has been  
// advised ofthe possibility of such damage. This limitation shall apply 
// not-withstanding the failure of the essential purpose of any limited remedies 
// herein.
//------------------------------------------------------------------------------ 
//
//  This is the module/entity for de-multiplexing audio control packets from HD-SDI
//  
//------------------------------------------------------------------------------

`timescale 1 ps	/ 1ps

module hd_audio_demux_contr (	
	input  wire				    vid_clk,			   // input video clock
	input  wire				    rst,			       // async reset
	input  wire				    vid_ce,		       // video clock enable
	input  wire [9:0]     vid_in,		       // input video stream 
  input  wire [1:0]     group_sel,       // selects audio group to be de-muxed.
                                         // 0 = ignore clock phase (take on audio_pulse)
//  data from control packets
  output  wire [8:0]    audio_frame,   // audio frame number
  output  wire [2:0]    audio_rate,    // audio sample rate: 0 = 48 Khz, 1=44.1, 2 = 32
  output  wire          asx,           // synchronous flag 0 = sync audio, 1 = asynchronous
  output  wire [3:0]    active_chan,   // channel valid bits, denotes active channels
  output  wire [25:0]   delay_1_2,     // audio processing delay, pos: video leads
  output  wire          delay_1_2_val, // processing delay valid for channels 1 & 2
  output  wire [25:0]   delay_3_4,     // audio proc. delay for channels 3 and 4
  output  wire          delay_3_4_val,
  
// error flags
  output wire           parity_err,     // parity error flag
  output wire           chksum_err      // checksum error flag
 
  );
  
  // audio_detect signals
  wire              valid_c_pkt;
  wire [3:0]        aud_group;  
  wire [5:0]        udw_num;  
  wire [10:0]       line_num; 
  
  wire              eav;
  wire              sav;
  
// audio FIFO signals     
  
  //muxed signals for group select
  reg               group_en;
  
  always @ * begin
    case (group_sel)
      0: begin
        group_en = aud_group[0];
      end
      1: begin 
        group_en = aud_group[1];
      end
      2: begin
        group_en = aud_group[2];
      end
      3: begin
        group_en = aud_group[3];
      end
      default: begin
       group_en = aud_group[0];
      end
    endcase
  end
   
  audio_det audio_det(
    .clk           (vid_clk),
    .rst           (rst    ),
    .ce            (vid_ce ),
    .vid_in        (vid_in),
                    
    .eav           (eav),
    .sav           (sav),
    .valid_d_pkt   (),
    .valid_c_pkt   (valid_c_pkt),
    .fifo_wren     ( ),
    .aud_group     (aud_group),
    .udw_num       (udw_num ),
    .line_num      (line_num),
    .parity_err    (parity_err),
    .chksum_err    (chksum_err)
  );
  
  data_extr data_extr(
    .clk            (vid_clk),
    .rst            (rst    ),
    .ce             (vid_ce ),
    .group_en       (group_en),
    .line_num       (line_num),
    .eav            (eav),
    .valid_d_pkt    (1'b0),
    .valid_c_pkt    (valid_c_pkt),
    .udw_num        (udw_num ),
    .vid_in         (vid_in),

    .extr_c_p       (),
    .extr_1         (),
    .extr_2         (),
    .extr_3         (),
    .extr_4         (),

    .audio_frame    (audio_frame  ),
    .audio_rate     (audio_rate   ),
    .asx            (asx          ),
    .active_chan    (active_chan  ),
    .delay_1_2      (delay_1_2    ),
    .delay_1_2_val  (delay_1_2_val),
    .delay_3_4      (delay_3_4    ),
    .delay_3_4_val  (delay_3_4_val)
  );
  

endmodule
