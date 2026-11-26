// $Revision: 1.1 $ $Date: 2011/04/20 17:14:57 $
//-----------------------------------------------------------------------------
//  (c) Copyright 2010-2011 Xilinx, Inc. All rights reserved.
//
//  This file contains confidential and proprietary information
//  of Xilinx, Inc. and is protected under U.S. and
//  international copyright and other intellectual property
//  laws.
//
//  DISCLAIMER
//  This disclaimer is not a license and does not grant any
//  rights to the materials distributed herewith. Except as
//  otherwise provided in a valid license issued to you by
//  Xilinx, and to the maximum extent permitted by applicable
//  law: (1) THESE MATERIALS ARE MADE AVAILABLE "AS IS" AND
//  WITH ALL FAULTS, AND XILINX HEREBY DISCLAIMS ALL WARRANTIES
//  AND CONDITIONS, EXPRESS, IMPLIED, OR STATUTORY, INCLUDING
//  BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY, NON-
//  INFRINGEMENT, OR FITNESS FOR ANY PARTICULAR PURPOSE; and
//  (2) Xilinx shall not be liable (whether in contract or tort,
//  including negligence, or under any other theory of
//  liability) for any loss or damage of any kind or nature
//  related to, arising under or in connection with these
//  materials, including for any direct, or any indirect,
//  special, incidental, or consequential loss or damage
//  (including loss of data, profits, goodwill, or any type of
//  loss or damage suffered as a result of any action brought
//  by a third party) even if such damage or loss was
//  reasonably foreseeable or Xilinx had been advised of the
//  possibility of the same.
//
//  CRITICAL APPLICATIONS
//  Xilinx products are not designed or intended to be fail-
//  safe, or for use in any application requiring fail-safe
//  performance, such as life-support or safety devices or
//  systems, Class III medical devices, nuclear facilities,
//  applications related to the deployment of airbags, or any
//  other applications that could lead to death, personal
//  injury, or severe property or environmental damage
//  (individually and collectively, "Critical
//  Applications"). Customer assumes the sole risk and
//  liability of any use of Xilinx products in Critical
//  Applications, subject only to applicable laws and
//  regulations governing limitations on product liability.
//
//  THIS COPYRIGHT NOTICE AND DISCLAIMER MUST BE RETAINED AS
//  PART OF THIS FILE AT ALL TIMES. 
//
//----------------------------------------------------------
/*
Module Description:

This module implements an optimized 12:1 MUX. The width of the MUX is set by the
parameter WIDTH.
*/

`timescale 1ns / 1 ps

module mux12_wide #(
    parameter WIDTH = 10)                   // bit width of input & output vectors
(
    input  wire [WIDTH-1:0] d0,             // input vector 0
    input  wire [WIDTH-1:0] d1,             // input vector 1
    input  wire [WIDTH-1:0] d2,             // input vector 2
    input  wire [WIDTH-1:0] d3,             // input vector 3
    input  wire [WIDTH-1:0] d4,             // input vector 4
    input  wire [WIDTH-1:0] d5,             // input vector 5
    input  wire [WIDTH-1:0] d6,             // input vector 6
    input  wire [WIDTH-1:0] d7,             // input vector 7
    input  wire [WIDTH-1:0] d8,             // input vector 8
    input  wire [WIDTH-1:0] d9,             // input vector 9
    input  wire [WIDTH-1:0] d10,            // input vector 10
    input  wire [WIDTH-1:0] d11,            // input vector 11
    input  wire [3:0]       sel,            // select inputs
    output reg  [WIDTH-1:0] y               // output port
);

always @ (*)
    case(sel)
        4'b0001 :   y = d1;
        4'b0010 :   y = d2;
        4'b0011 :   y = d3;
        4'b0100 :   y = d4;
        4'b0101 :   y = d5;
        4'b0110 :   y = d6;
        4'b0111 :   y = d7;
        4'b1000 :   y = d8;
        4'b1001 :   y = d9;
        4'b1010 :   y = d10;
        4'b1011 :   y = d11;
        default:    y = d0;
    endcase
endmodule