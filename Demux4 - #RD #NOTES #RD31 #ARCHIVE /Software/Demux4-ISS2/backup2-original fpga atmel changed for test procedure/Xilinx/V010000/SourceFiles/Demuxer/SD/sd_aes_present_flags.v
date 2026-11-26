//------------------------------------------------------------------------------ 
// Copyright (c) 2006 Xilinx, Inc. 
// All Rights Reserved 
//------------------------------------------------------------------------------ 
//   ____  ____ 
//  /   /\/   / 
// /___/  \  /   Vendor: Xilinx 
// \   \   \/    Author: John F. Snow, Advanced Product Division, Xilinx, Inc.
//  \   \        Filename: $RCSfile: sd_aes_present_flags.v,rcs $
//  /   /        Date Last Modified:  $Date: 2006-03-28 08:51:40-07 $
// /___/   /\    Date Created: Mar 15, 2006 
// \   \  /  \ 
//  \___\/\___\ 
// 
//
// Revision History: 
// $Log: sd_aes_present_flags.v,rcs $
// Revision 1.0  2006-03-28 08:51:40-07  jsnow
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
This module implements the channel present flag register for one audio group.
It is instantiated multiple times in a generate loop in the sd_aes_demux
module.
*/
//------------------------------------------------------------------------------

`timescale 1 ps / 1ps

module sd_aes_present_flags (
    input  wire             clk,
    input  wire             rst,
    input  wire             ce,
    input  wire             clr_present,
    input  wire             ld_flag,
    input  wire [7:0]       bit_mask,
    output wire [7:0]       present);

reg  [7:0]  flags;

assign present = flags;

always @ (posedge clk or posedge rst)
    if (rst)
        flags <= 0;
    else if (ce) begin
        if (clr_present)
            flags <= 0;
        else if (ld_flag)
            flags <= flags | bit_mask;
    end

endmodule
