//------------------------------------------------------------------------------ 
// Copyright (c) 2008 Xilinx, Inc. 
// All Rights Reserved 
//------------------------------------------------------------------------------ 
//   ____  ____ 
//  /   /\/   / 
// /___/  \  /   Vendor: Xilinx 
// \   \   \/    Author: Reed P.Tidwell, Advanced Product Division, Xilinx, Inc.
//  \   \        Filename: $RCSfile: split96_ser.v,v $
//  /   /        Date Last Modified:  $Date: 2008-05-20 14:20:09-06 $
// /___/   /\    Date Created: March 18, 2008
// \   \  /  \ 
//  \___\/\___\ 
// 
//
// Revision History: 
// $Log: split96_ser.v,v $
// Revision 1.0  2008-05-20 14:20:09-06  reedt
// Initial revision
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
//  This module converts two parallel streams of audio samples to a single stream in
//  split96 format.
//
//------------------------------------------------------------------------------

`timescale 1 ps	/ 1ps

module split96_ser(	
  input              clk,             // clock; synchronous with aud_samp_valid
  input              ce,              // clock enable
  input              in_samp_valid,   // audio sample valid. Active for 1 ce period per sample
  input [23:0]       in_samp_1,       // input audio sample stream 1
  input [23:0]       in_samp_2,       // input audio sample stream 2
  input [3:0]        in_flags_1,      // input flags V,U,C,Z for stream 1
  input [3:0]        in_flags_2,      // input flags V,U,C,Z for stream 2
   
  output [85:0]      cs_split96_ser, 
  
  output [23:0]      out_samp,        // output audio steam in split96 format
  output [3:0]       out_flags,       // output flags V,U,C,Z 
  output reg         out_samp_valid   // output sample valid. Active for 1 ce period/sample
);
  reg                 mux_sel;
  reg    [11:0]        period_cnt;     // period counter
  reg    [11:0]        period;         // measured period  range to 148.5 MHz / 48 KHz
  reg                  valid_1;        // delayed version of in_samp_valid
  reg                  valid_rising;   // one ce cycle wide version of in_samp_valid

  assign cs_split96_ser = {
    out_samp [23:14],       // 57:48
    in_samp_2[23:14],       // 47:38
    in_samp_1[23:14],       // 37:28
    period[11:0],            // 27:16
    period_cnt[11:0],        // 15:4
    mux_sel,                // 3
    out_samp_valid,         // 2
    valid_rising,           // 1
    in_samp_valid           // 0
  };
  
  assign out_samp = mux_sel? in_samp_2:in_samp_1;
  
  // period counter

  always @ (posedge clk) begin
    if (ce) begin
      if (valid_rising) begin
        period_cnt <= 0;
        period <= period_cnt;
      end
      else begin
        period_cnt <= period_cnt + 1;     
      end
    end
  end
  
  // mux and enable control
  always @ (posedge clk) begin
    if (ce) begin
      valid_1 <= in_samp_valid;
      valid_rising <= in_samp_valid & !valid_1;
      if (valid_rising) begin   
        mux_sel <= 0;
        out_samp_valid <= 1;
      end
      else if  (period_cnt == (period >>1)) begin
        mux_sel <= 1;
        out_samp_valid <= 1;
      end
      else
        out_samp_valid <= 0;
    end
  end 
  
    
endmodule
