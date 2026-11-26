// $Revision: 1.1 $ $Date: 2011/05/09 18:58:15 $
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

This module emulates the NI-DRU for faster simulation of SD-SDI. Because the
simulation will have no jitter, this emulation of the DRU always uses a fixed
sampling point, passing through every 5th or 6th  sample in a 5/6/5/6 pattern.

*/

`timescale 1ns / 1ps

module dru (
    input  [19:0]   DT_IN,
    input  [36:0]   CENTER_F,
    input  [4:0]    G1,
    input  [4:0]    G1_P,
    input  [4:0]    G2,
    input           CLK,
    input           RST,
    input           RST_FREQ,
    output [7:0]    VER,
    input           EN,
    output [31:0]   INTEG,
    output [31:0]   DIRECT,
    output [31:0]   CTRL,
    output [20:0]   PH_OUT,
    output [19:0]   RECCLK,
    output [3:0]    SAMV,
    output [9:0]    SAM
);


reg     [4:0]   cycle = 0;
reg     [4:0]   index0 = 0;
reg     [4:0]   index1 = 0;
reg     [4:0]   index2= 0;
reg     [4:0]   index3 = 0;
reg     [3:0]   samv_reg = 0;
reg     [9:0]   sam_reg = 0;
reg     [19:0]  in_reg = 0;
reg             bitslip;
reg     [3:0]   samv_int;

always @ (posedge CLK)
    in_reg <= DT_IN;

always @ (posedge CLK) begin
    bitslip <= 0;     
    if (~RST)
        cycle <= 0;
    else if (cycle == 5'd10)
        cycle <= 0;
    else if (cycle == 5'd3 && 
             in_reg[0]  != in_reg[5] 
             ) 
    begin
        bitslip <= 1;
        cycle <= 5'd10;
    end
    else
        cycle <= cycle + 1;
end

always @ *  begin
  case (cycle) 
    0: begin
      samv_int = 4;
      index0 = 0;
      index1 = 5;
      index2 = 11;
      index3 = 16;
    end
    1: begin
      samv_int = 4;
      index0 = 2;
      index1 = 7;
      index2 = 13;
      index3 = 18;
    end
    2: begin
      samv_int = 3;
      index0 = 4;
      index1 = 9;
      index2 = 15;
      index3 = 0;
    end
    3: begin
      samv_int = 4;
      index0 = 0;
      index1 = 6;
      index2 = 11;
      index3 = 17;
    end
    4: begin
      samv_int = 4;
      index0 = 2;
      index1 = 8;
      index2 = 13;
      index3 = 19;
    end
    5: begin
      samv_int = 3;
      index0 = 4;
      index1 = 10;
      index2 = 15;
      index3 = 0;
    end
    6: begin
      samv_int = 4;
      index0 = 1;
      index1 = 6;
      index2 = 12;
      index3 = 17;
    end
    7: begin
      samv_int = 4;
      index0 = 3;
      index1 = 8;
      index2 = 14;
      index3 = 19;
    end
    8: begin
      samv_int = 3;
      index0 = 5;
      index1 = 10;
      index2 = 16;
      index3 = 0;
    end
    9: begin
      samv_int = 4;
      index0 = 1;
      index1 = 7;
      index2 = 12;
      index3 = 18;
    end
    10: begin
      samv_int = 3;
      index0 = 3;
      index1 = 9;
      index2 = 14;
      index3 = 0;
    end
    default: begin
      samv_int = 0;
      index0 = 0;
      index1 = 0;
      index2 = 0;
      index3 = 0;
    end
  endcase

end  // always

always @ (posedge CLK)
        sam_reg <= {6'b0, in_reg[index3], in_reg[index2],
                          in_reg[index1], in_reg[index0]};

always @ (posedge CLK)
        samv_reg <= samv_int;

assign SAM    = sam_reg;
assign SAMV   = samv_reg;
assign RECCLK = 20'b0;
assign PH_OUT = 21'b0;
assign CTRL   = 31'b0;
assign DIRECT = 31'b0;
assign INTEG  = 31'b0;
assign VER    = 8'b0;

endmodule
