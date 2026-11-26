//------------------------------------------------------------------------------ 
// Copyright (c) 2006 Xilinx, Inc. 
// All Rights Reserved 
//------------------------------------------------------------------------------ 
//   ____  ____ 
//  /   /\/   / 
// /___/  \  /   Vendor: Xilinx 
// \   \   \/    Author: John F. Snow, Advanced Product Division, Xilinx, Inc.
//  \   \        Filename: $RCSfile: sd_aes_trs_adf_detect.v,rcs $
//  /   /        Date Last Modified:  $Date: 2006-03-28 08:52:00-07 $
// /___/   /\    Date Created: Mar 15, 2006 
// \   \  /  \ 
//  \___\/\___\ 
// 
//
// Revision History: 
// $Log: sd_aes_trs_adf_detect.v,rcs $
// Revision 1.0  2006-03-28 08:52:00-07  jsnow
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
This module detects TRS and ADF sequences for the SD-SDI AES/EBU demux
module. As required by the module, the sav output is 1 during the XYZ word of
the SAV and EAV. The adf output is 1 during the third word of the ADF.
*/
//------------------------------------------------------------------------------

`timescale 1 ps / 1ps

module sd_aes_trs_adf_detect (  
    input  wire                     clk,            // clock input
    input  wire                     rst,            // async reset
    input  wire                     ce,             // clock enable
    input  wire [9:2]               din,            // input data
    output wire                     adf,            // ADF detected
    output wire                     eav,            // EAV detected
    output wire                     sav);           // SAV detected


//------------------------------------------------------------------------------
// Internal signal definitions
//
wire        ones_in;
wire        zeros_in;
reg  [2:0]  ones = 0;
reg  [1:0]  zeros = 0;


// 
// Assert ones_in if the 8 bits of din are all High. Assert zeros_in if the
// 8 bits of din are all Low.
//
assign ones_in  = &din[9:2];
assign zeros_in = ~|din[9:2];

//
// These two shift registers create a history of the ones_in and zeros_in
// values. the ones shift register is three bits long. The zeros shift register
// is two bits long.
//
always @ (posedge clk or posedge rst)
    if (rst)
        ones <= 0;
    else if (ce)
        ones <= {ones[1:0], ones_in};

always @ (posedge clk or posedge rst)
    if (rst)
        zeros <= 0;
    else if (ce)
        zeros <= {zeros[0], zeros_in};

//
// Logic for generating the sav, eav, and adf outputs.
//
assign sav = ones[2] & zeros[1] & zeros[0] & ~din[6];
assign eav = ones[2] & zeros[1] & zeros[0] & din[6];
assign adf = zeros[1] & ones[0] & ones_in;

endmodule

