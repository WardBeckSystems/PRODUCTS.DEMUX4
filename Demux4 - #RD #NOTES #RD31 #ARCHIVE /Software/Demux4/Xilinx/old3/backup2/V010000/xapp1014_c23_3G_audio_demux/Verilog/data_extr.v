//------------------------------------------------------------------------------ 
// Copyright (c) 2007 Xilinx, Inc. 
// All Rights Reserved 
//------------------------------------------------------------------------------ 
//   ____  ____ 
//  /   /\/   / 
// /___/  \  /   Vendor: Xilinx 
// \   \   \/    Author: Reed P.Tidwell, Advanced Product Division, Xilinx, Inc.
//  \   \        Filename: $RCSfile: data_extr.v,v $
//  /   /        Date Last Modified:  $Date: 2008-03-11 13:49:17-06 $
// /___/   /\    Date Created: July 20, 2007
// \   \  /  \ 
//  \___\/\___\ 
// 
//
// Revision History: 
// $Log: data_extr.v,v $
// Revision 1.5  2008-03-11 13:49:17-06  reedt
// March 2008 release.
//
// Revision 1.4  2008-02-13 18:34:57-07  reedt
// Feb. 2008 release.
//
//------------------------------------------------------------------------------ 
//
// LIMITED WARRANTY AND DISCLAMER. These designs are provided to you "as is" or 
// as a template to make your own working designs exclusively with Xilinx
// products. Xilinx and its licensors make and you receive no warranties or 
// conditions, express, implied, statutory or otherwise, and Xilinx specifically
// disclaims any implied warranties of merchantability, non-infringement, or 
// fitness for a particular purpose. Xilinx does not warrant that the functions
// contained in these designs will meet your requirements, or that the operation
// of these designs will be uninterrupted or error free, or that defects in the 
// Designs will be corrected. Furthermore, Xilinx does not warrant or make any 
// representations regarding use or the results of the use of the designs in 
// terms of correctness, accuracy, reliability, or otherwise. The designs are 
// not covered by any other agreement that you may have with Xilinx. 
//
// LIMITATION OF LIABILITY. In no event will Xilinx or its licensors be liable 
// for any damages, including without limitation direct, indirect, incidental, 
// special, reliance or consequential damages arising from the use or operation 
// of the designs or accompanying documentation, however caused and on any 
// theory of liability. This limitation will apply even if Xilinx has been 
// advised of the possibility of such damage. This limitation shall apply 
// not-withstanding the failure of the essential purpose of any limited 
// remedies herein.
//------------------------------------------------------------------------------ 
//
//  This module extracts the audio data from the video stream byte by byte, and 
//  puts it in a parallel format for fifo storage.
//
//------------------------------------------------------------------------------

`timescale 1 ps	/ 1ps

module data_extr(	
  input             clk,
  input             rst,
  input             ce,
  input             group_en,      // inable for the group to be captured
  input [10:0]      line_num,      // line number
  input             eav,           // end active video flag
  input             valid_d_pkt,   // audio data packet present
  input             valid_c_pkt,   // audio control packet present
  input [5:0]       udw_num,       // user data word (UDW) number
  input [9:0]       vid_in,      // video data_in                 
  
  output reg [27:0] extr_c_p,      // clock phase output data
  output reg [27:0] extr_1,        // channel 1 data output
  output reg [27:0] extr_2,        // channel 2 data output
  output reg [27:0] extr_3,        // channel 3 data output
  output reg [27:0] extr_4,        // channel 4 data output
  
  output reg [8:0]  audio_frame,   // audio frame number
  output reg [2:0]  audio_rate,
  output reg        asx,           // synchronous flag 0 = sync audio
  output reg [3:0]  active_chan,   // active channels
  output reg [25:0] delay_1_2,     // audio processing delay, pos: video leads
  output reg        delay_1_2_val, // processing delay valid for channels 1 & 2
  output reg [25:0] delay_3_4,     // audio proc. delay for channels 3 and 4
  output reg        delay_3_4_val
);
 
  reg   [9:0]    vid_c_reg; 
  reg   [10:0]   line_num_prev;
  
  always @ (posedge clk) begin
    if (ce) begin
      vid_c_reg <= vid_in;
      
     // Store previous line number
     if (eav)
       line_num_prev <= line_num;
//      
// Extract Audio Samples
//
       if (valid_d_pkt && group_en) begin
         case (udw_num)
           0: extr_c_p[7:0] <= vid_c_reg[7:0]; // Clock Phase
           1: begin
             extr_c_p[13:8] <= {vid_c_reg[4],vid_c_reg[5], vid_c_reg[3:0]};
             // Line numbers are inserted as clock phase, based on mpf (UDW1, bit 4)
             extr_c_p[24:14] <= vid_c_reg[4]? line_num_prev : line_num;
           end
           2: begin                             // Channel 1
               extr_1[3:0]     <= vid_c_reg[7:4];
               extr_1[27]      <= vid_c_reg[3];   // Z bit
           end
           3:  extr_1[11:4]    <= vid_c_reg[7:0];
           4:  extr_1[19:12]   <= vid_c_reg[7:0];
           5:  extr_1[26:20]   <= vid_c_reg[6:0];
           6:  extr_2[3:0]     <= vid_c_reg[7:4]; //Channel 2
           7:  extr_2[11:4]    <= vid_c_reg[7:0];
           8:  extr_2[19:12]   <= vid_c_reg[7:0];
           9:  extr_2[26:20]   <= vid_c_reg[6:0];
           10:  begin                              // Channel 3
               extr_3[3:0]     <= vid_c_reg[7:4];
               extr_3[27]      <= vid_c_reg[3];   // Z bit
            end
           11:  extr_3[11:4]   <= vid_c_reg[7:0];
           12:  extr_3[19:12]  <= vid_c_reg[7:0];
           13:  extr_3[26:20]  <= vid_c_reg[6:0];
           14:  extr_4[3:0]    <= vid_c_reg[7:4]; // channel 4 
           15:  extr_4[11:4]   <= vid_c_reg[7:0];
           16:  extr_4[19:12]  <= vid_c_reg[7:0];
           17:  extr_4[26:20]  <= vid_c_reg[6:0];
           default: begin end
         endcase
       end // data packet
//     
// Extract Control Data      
//      
       if (valid_c_pkt && group_en) begin
         case (udw_num)
           0: audio_frame <= vid_c_reg[8:0];
           1: begin
             audio_rate <= vid_c_reg[3:1];
             asx <= vid_in[0];
           end 
           2: active_chan      <= vid_c_reg[3:0];
           3: begin
             delay_1_2_val     <= vid_c_reg[0];
             delay_1_2[7:0]    <= vid_c_reg[8:1];
           end
           4: delay_1_2[16:8]  <= vid_c_reg[8:0];
           5: delay_1_2[25:17] <= vid_c_reg[8:0];
           6: begin
              delay_3_4_val    <= vid_c_reg[0];
              delay_3_4[7:0]   <= vid_c_reg[8:1];
           end
           7: delay_3_4[16:8]  <= vid_c_reg[8:0];
           8: delay_3_4[25:17] <= vid_c_reg[8:0];
           9: begin end    // RSRV words
           10: begin end
           default: begin end
         endcase
       end

    end // if (ce)
  end // always

endmodule
