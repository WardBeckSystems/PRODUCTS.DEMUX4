//------------------------------------------------------------------------------ 
// Copyright (c) 2006 Xilinx, Inc. 
// All Rights Reserved 
//------------------------------------------------------------------------------ 
//   ____  ____ 
//  /   /\/   / 
// /___/  \  /   Vendor: Xilinx 
// \   \   \/    Author: John F. Snow, Advanced Product Division, Xilinx, Inc.
//  \   \        Filename: $RCSfile: sd_aes_demux_infifo_ctrl.v,rcs $
//  /   /        Date Last Modified:  $Date: 2006-03-28 08:50:41-07 $
// /___/   /\    Date Created: Mar 15, 2006 
// \   \  /  \ 
//  \___\/\___\ 
// 
//
// Revision History: 
// $Log: sd_aes_demux_infifo_ctrl.v,rcs $
// Revision 1.0  2006-03-28 08:50:41-07  jsnow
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
This module implements the write controller for an input FIFO for the multi-
stream audio demultiplexer. Writes to the FIFO are enabled when the EAV 
occurs and are disabled when the SAV occurs, writing just the HANC data to the
FIFO.
*/
//------------------------------------------------------------------------------

`timescale 1 ps / 1ps

module sd_aes_demux_infifo_ctrl (   
    input  wire                 clk,            // clock input
    input  wire                 rst,            // async reset
    input  wire                 ce,             // clock enable
    input  wire                 eav,            // asserted on last word of EAV
    input  wire                 sav,            // asserted on last word of SAV
    output wire                 we);            // FIFO write enable

reg  in_hanc = 1'b0;

always @ (posedge clk or posedge rst)
    if (rst)
        in_hanc <= 1'b0;
    else if (ce) begin
        if (eav) 
            in_hanc <= 1'b1;
        else if (sav)
            in_hanc <= 1'b0;
    end

assign we = in_hanc;

endmodule

