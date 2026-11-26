//------------------------------------------------------------------------------ 
// Copyright (c) 2008 Xilinx, Inc. 
// All Rights Reserved 
//------------------------------------------------------------------------------ 
//   ____  ____ 
//  /   /\/   / 
// /___/  \  /   Vendor: Xilinx 
// \   \   \/    Author: Reed P.Tidwell, Advanced Product Division, Xilinx, Inc.
//  \   \        Filename: $RCSfile: format96_demux.v,v $
//  /   /        Date Last Modified:  $Date: 2008-05-20 14:20:10-06 $
// /___/   /\    Date Created: May 8, 2008
// \   \  /  \ 
//  \___\/\___\ 
// 
//
// Revision History: 
// $Log: format96_demux.v,v $
// Revision 1.0  2008-05-20 14:20:10-06  reedt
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
//  This module takes four input audio streams and, conditionally converts them 
//  to sequential samples in two audio streams, per the 96 KHz sample rate packing.
//
//  When 96 KHz mode is not enabled, the four inputs are passed staight through 
//  to the outputs.
//------------------------------------------------------------------------------

`timescale 1 ps	/ 1ps

module format96_demux(	
  input              clk,             // clock; synchronous with aud_samp_valid
  input              ce,              // clock enable
  input              format96_en,     // 1 = enable  96 MHz formatting, 0 = passthru
  input              in_samp_valid,   // audio sample valid. Active for 1 ce period per sample
  input [23:0]       in_samp_1,       // input audio sample streams 
  input [23:0]       in_samp_2,       // 
  input [23:0]       in_samp_3,       // 
  input [23:0]       in_samp_4,       // 
  input [3:0]        in_flags_1,        // input flags V,U,C,Z for stream 1
  input [3:0]        in_flags_2,        // input flags V,U,C,Z for stream 2
  input [3:0]        in_flags_3,        // input flags V,U,C,Z for stream 3
  input [3:0]        in_flags_4,        // input flags V,U,C,Z for stream 4
    
  output [85:0]       cs_format96_demux,  
  
  output reg [23:0]   out_samp_1,     // output audio streams
  output reg [23:0]   out_samp_2,     // 
  output reg [23:0]   out_samp_3,     // 
  output reg [23:0]   out_samp_4,     // 
  output reg [3:0]    out_flags_1,    // output flags V,U,C,Z for stream 1
  output reg [3:0]    out_flags_2,    // output flags V,U,C,Z for stream 2
  output reg [3:0]    out_flags_3,    // output flags V,U,C,Z for stream 3
  output reg [3:0]    out_flags_4,    // output flags V,U,C,Z for stream 4
  output reg          out_samp_valid  // output sample valid. Active for 1 ce period/sample
);
  wire  [23:0]        ser_ch1;      // channel 1 output of serializer
  wire  [23:0]        ser_ch2;      // channel 2 output of serializer
  wire  [3:0]         ser_flags1;   // channel 1 flags from serializer
  wire  [3:0]         ser_flags2;   // channel 2 flags from serializer
  wire                ser_samp_valid;

  wire [85:0]         cs_split96_ser;
  
//  assign cs_format96_demux = cs_split96_ser;
   
  split96_ser split96_ser1(
    .clk             (clk          ),
    .ce              (ce           ),
    .in_samp_valid   (in_samp_valid),
    .in_samp_1       (in_samp_1  ),
    .in_samp_2       (in_samp_2  ),
    .in_flags_1      (in_flags_1 ),
    .in_flags_2      (in_flags_2 ),
    
//    .cs_split96_ser  (cs_split96_ser),
  
    .out_samp        (ser_ch1),
    .out_flags       (ser_flags1),
    .out_samp_valid  (ser_samp_valid)
  );
  
  split96_ser split96_ser2(
    .clk             (clk          ),
    .ce              (ce           ),
    .in_samp_valid   (in_samp_valid),
    .in_samp_1       (in_samp_3  ),
    .in_samp_2       (in_samp_4  ),
    .in_flags_1      (in_flags_3 ),
    .in_flags_2      (in_flags_4 ),
  
    .out_samp        (ser_ch2),
    .out_flags       (ser_flags2),
    .out_samp_valid  ()
  );
  
  always @ * begin
    if (format96_en) begin
      out_samp_1  = ser_ch1;
      out_samp_2  = ser_ch2;
      out_samp_3  = 0;
      out_samp_4  = 0;
      out_flags_1 = ser_flags1;
      out_flags_2 = ser_flags2;
      out_flags_3 = 0;
      out_flags_4 = 0;
      out_samp_valid = ser_samp_valid;
    end
    else begin
      out_samp_1  = in_samp_1;
      out_samp_2  = in_samp_2;
      out_samp_3  = in_samp_3;
      out_samp_4  = in_samp_4;
      out_flags_1 = in_flags_1;
      out_flags_2 = in_flags_2;
      out_flags_3 = in_flags_3;
      out_flags_4 = in_flags_4;
      out_samp_valid = in_samp_valid;
    end
  end
  
endmodule
