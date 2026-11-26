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

This module is the top-level module of the multi-rate HD/SD-SDI encoder. For 
HD-SDI, this module encodes 20 bits of data, 10 bits of chroma (C) and 10 bits 
of luma (Y), per clock cycle. For SD-SDI, 10 bits are encoded per clock cycle.

This module instantiates the smpte_encoder module twice, with one module 
encoding the C data and the other the Y data. The two modules are cross 
connected so that the results from one encoder affects the encoding of the bits
in the other encoder, as required by the HD-SDI encoding scheme. When encoding
SD-SDI, only the Y channel SMPTE encoder is used

The q output is a 20-bit encoded value. Note that this value must be bit-swapped
before it can be connected to the 20-bit input of the RocketIO transmitter. For
SD-SDI, only the LS 10-bits of the output are valid.

Note that this module does not make multiple copies of each encoded bit for
SD-SDI as required to run the RocketIO MGT in oversampled mode for the slow
SD-SDI bit rates. This bit replication must be done externally to this module.
--------------------------------------------------------------------------------
*/

`timescale 1ns / 1 ps

module multi_sdi_encoder (
input  wire         clk,        // input clock
input  wire         ce,         // input register load signal
input  wire         hd_sd,      // 0 = HD, 1 = SD
input  wire         nrzi,       // enables NRZ-to-NRZI conversion when high
input  wire         scram,      // enables SDI scrambler when high
input  wire [9:0]   c,          // C channel input data (not used for SD-SDI)
input  wire [9:0]   y,          // Y channel input data 
output wire [19:0]  q           // encoded output data
);


//
// Signal definitions
//
reg     [9:0]       c_in_reg = 0;   // C channel input register
reg     [9:0]       y_in_reg = 0;   // Y channel input register
wire    [8:0]       c_i_scram;      // C channel intermediate scrambled data
wire    [8:0]       y_i_scram_q;    // Y channel intermediate scrambled data
wire                c_i_nrzi;       // C channel intermediate nrzi data
wire    [9:0]       c_out;          // output of C scrambler
wire    [9:0]       y_out;          // output of Y scrambler
wire    [8:0]       y_p_scram_mux;  // p_scram input MUX for Y encoder
wire                y_p_nrzi_mux;   // p_nrzi input MUX for Y encoder

//
// Scrambler modules for both C and Y channels
//
smpte_encoder C_scram (
    .clk        (clk),
    .ce         (~hd_sd & ce),
    .nrzi       (nrzi),
    .scram      (scram),
    .d          (c_in_reg),
    .p_scram    (y_i_scram_q),
    .p_nrzi     (y_out[9]),
    .q          (c_out),
    .i_scram    (c_i_scram),
    .i_scram_q  (),
    .i_nrzi     (c_i_nrzi)
);

smpte_encoder Y_scram (
    .clk        (clk),
    .ce         (ce),
    .nrzi       (nrzi),
    .scram      (scram),
    .d          (y_in_reg),
    .p_scram    (y_p_scram_mux),
    .p_nrzi     (y_p_nrzi_mux),
    .q          (y_out),
    .i_scram    (),
    .i_scram_q  (y_i_scram_q),
    .i_nrzi     ()
);

//
// These MUXes control whether the two smpte_scrambler modules are configured
// for HD-SDI or SD-SDI. In HD-SDI, the C and Y channel scramblers are
// cross connected to encode a 20-bit word every clock cycle. In SD-SDI mode,
// only the Y channel scrambler is used and it's output is feedback to its
// inputs to allow the sequential scrambling of the data 10-bits at a time.
//
assign y_p_scram_mux = hd_sd ? y_i_scram_q : c_i_scram;
assign y_p_nrzi_mux = hd_sd ? y_out[9] : c_i_nrzi;


//
// Input registers
//
always @ (posedge clk)
    if (ce)
        y_in_reg <= y;

always @ (posedge clk)
    if (ce & ~hd_sd)
        c_in_reg <= c;

//
// Output assignment
//
assign q = {y_out, c_out};

endmodule
