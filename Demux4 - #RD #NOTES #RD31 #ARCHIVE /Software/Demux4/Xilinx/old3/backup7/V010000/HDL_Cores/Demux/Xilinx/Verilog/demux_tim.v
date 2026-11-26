//------------------------------------------------------------------------------ 
// Copyright (c) 2007 Xilinx, Inc. 
// All Rights Reserved 
//------------------------------------------------------------------------------ 
//   ____  ____ 
//  /   /\/   / 
// /___/  \  /   Vendor: Xilinx 
// \   \   \/    Author: Reed P.Tidwell, Advanced Product Division, Xilinx, Inc.
//  \   \        Filename: $RCSfile: demux_tim.v,v $
//  /   /        Date Last Modified:  $Date: 2008-03-06 16:50:40-07 $
// /___/   /\    Date Created: August 6, 2007
// \   \  /  \ 
//  \___\/\___\ 
// 
//
// Revision History: 
// $Log: demux_tim.v,v $
// Revision 1.6  2008-03-06 16:50:40-07  reedt
// Modified for 297 MHz tiiming.
//
// Revision 1.5  2007-10-25 15:27:44-06  reedt
// Initial release.
//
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
//  This module controls the timing of reads from the audio sample FIFO.  It
//  compares the time stamp of the current sample with the current line and 
//  sample to determine when the next sample should be read.  Clock phase 
//  information can be overridden and an explicit input audio timing pulse used
//  instead.
//------------------------------------------------------------------------------

`timescale 1 ps	/ 1ps

module demux_tim(	
  input              clk,
  input              rst,
  input              ce,              // processing clock enable
  input              vid_samp_ce,     // video sample rate clock enable
  input   [27:0]     fifo_c_p,        // line number for audio sample
  input              fifo_full,       // FIFO full flag
  input              fifo_empty,      // FIFO empty flag
  input   [3:0]      fifo_level,      // FIFO level
  input   [10:0]     line_num,        // video liine number
  input              ext_audio_pulse, // input audio pulse to replace clock phase
  input              clk_phase_en,    // enable to create timing from clock phase 
                                      // 0 = ignore clock phase (take on audio_pulse)
                                      // 1 = use clock phase to create sample timing
                                      
//Ali-Rem   output reg         audio_valid      // audio valid / fifo read
  output         audio_valid      // Ali-Add
  );

  wire [12:0] fifo_samp_num;          // video sample num from FIFO
  wire [10:0] fifo_line_num;          // line number from FIFO
  wire        line_change;
  reg         match_pulse;
  wire        audio_pulse_one_shot;
  reg         re_sync = 0;
  reg  [12:0] video_samp = 0;          // video sample counter
  reg [10:0]  line_num_1 = 0;
  reg [10:0]  line_num_2 = 0;
  reg [10:0]  line_num_prev1 = 0;
  reg [10:0]  line_num_prev2 = 0;
  reg [10:0]  line_num_prev3 = 0;
  reg [10:0]  line_num_prev4 = 0;
  
//  
// synchronize external audio pulse to the local clock and clock enable
//  
/* Ali-Rem Start
  sync_one_shot sync_one_shot(	
    .clk   (clk),
    .rst   (rst),
    .ce    (vid_samp_ce),
    .in1   (ext_audio_pulse),
    .out1  (audio_pulse_one_shot)
  );
//Ali-Rem End */

//  Ali-Add Start
  sync_one_shot3 sync_one_shot(	
    .clk   (clk),
    .rst   (rst),
    .in1   (ext_audio_pulse),
    .out1  (audio_pulse_one_shot)
  );
//Ali-Add End */

//
// detect a match in line number and video sample
// 
  assign fifo_samp_num = fifo_c_p[12:0];
  assign fifo_line_num = fifo_c_p[24:14]; 
  always @ (posedge clk) 
    if (vid_samp_ce)
      match_pulse <= fifo_line_num == line_num_prev4 && fifo_samp_num == video_samp;
  
//
// detect change in line number
//   
  assign line_change = line_num_1 != line_num_2;
  
  always @ (posedge clk) begin
    if (vid_samp_ce) begin
    
      line_num_1 <= line_num;
      line_num_2 <= line_num_1;

//
// store previous line numbers (avoids looking up modulo and doing modulo arithmetic)
//  
      if (line_change) begin
        line_num_prev1 <= line_num;
        line_num_prev2 <= line_num_prev1;
        line_num_prev3 <= line_num_prev2;
        line_num_prev4 <= line_num_prev3;
      end
   

//
//  video sample counter
// 
      if (line_change)
        video_samp <= 0;
      else
        video_samp <= video_samp + 1;
//
//  Logic for resynchronization if FIFO fills
//
      if (fifo_full)
        re_sync <= 1;
      else if (fifo_empty)
        re_sync <= 0;

     end  // if vid_samp_ce
   end  // always
   
//
//  Create audio_valid output 
//
/* Ali-Rem Start
   always @ (posedge clk) begin         // audio_valid is set on vid_samp_ce, reset on ce
      if (clk_phase_en && vid_samp_ce && (match_pulse || re_sync))
        audio_valid <= 1;
      else if (!clk_phase_en && vid_samp_ce && (audio_pulse_one_shot || re_sync))
        audio_valid <= 1;
      else if (ce)
        audio_valid <= 0;
   end
// Ali-Rem End */
 assign audio_valid = audio_pulse_one_shot; //Ali-Add
endmodule
