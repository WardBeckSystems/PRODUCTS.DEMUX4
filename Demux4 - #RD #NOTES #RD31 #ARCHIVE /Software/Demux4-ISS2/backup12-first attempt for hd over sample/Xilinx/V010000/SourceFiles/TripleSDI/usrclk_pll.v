// $Revision: 1.2.10.1 $
//-----------------------------------------------------------------------------
//  (c) Copyright 2011 Xilinx, Inc. All rights reserved.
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


`timescale 1ns / 1ps

//***********************************Entity Declaration*******************************
module usrclk_pll #
(
    parameter   MULT            =   2,
    parameter   DIVIDE          =   2,
    parameter   CLK_PERIOD      =   7.4,
    parameter   OUT0_DIVIDE     =   2,
    parameter   OUT1_DIVIDE     =   2,
    parameter   OUT2_DIVIDE     =   2,
    parameter   OUT3_DIVIDE     =   2  
)
(
    output wire         CLK0_OUT,
    output wire         CLK1_OUT,
    output wire         CLK2_OUT,
    output wire         CLK3_OUT,
    input  wire         CLK1_SEL,
    input  wire         CLK_IN,
    input  wire         CLKFB_IN,
    output wire         CLKFB_OUT,
    output wire         PLL_LOCKED_OUT,
    input  wire         PLL_RESET_IN
);


`define DLY #1

//*********************************Wire Declarations**********************************

    wire    [15:0]  tied_to_ground_vec_i;
    wire            tied_to_ground_i;
    wire            clkout0_i;
    wire            clkout1_i;
    wire            clkout2_i;
    wire            clkout3_i;

//*********************************** Beginning of Code *******************************

    //  Static signal Assigments    
    assign tied_to_ground_i             = 1'b0;
    assign tied_to_ground_vec_i         = 16'h0000;

    // Instantiate a DCM module to divide the reference clock. Uses internal feedback
    // for improved jitter performance, and to avoid consuming an additional BUFG
    PLL_BASE #
    (
//Ali-Rem         .BANDWIDTH          ("OPTIMIZED"),        
         .BANDWIDTH          ("LOW"), //Ali-Add       
         .CLKFBOUT_MULT      (MULT),
         .CLKFBOUT_PHASE     (0.0),
         .CLKIN_PERIOD       (CLK_PERIOD),
         
         .CLKOUT0_DIVIDE     (OUT0_DIVIDE),
         .CLKOUT1_DIVIDE     (OUT1_DIVIDE),
         .CLKOUT2_DIVIDE     (OUT2_DIVIDE),
         .CLKOUT3_DIVIDE     (OUT3_DIVIDE),
         .CLKOUT4_DIVIDE     (1),
         .CLKOUT5_DIVIDE     (1),
         
         .CLKOUT0_DUTY_CYCLE (0.5),
         .CLKOUT1_DUTY_CYCLE (0.5),
         .CLKOUT2_DUTY_CYCLE (0.5),
         .CLKOUT3_DUTY_CYCLE (0.5),
         .CLKOUT4_DUTY_CYCLE (0.5),
         .CLKOUT5_DUTY_CYCLE (0.5),
         
         .CLKOUT0_PHASE      (0.0),
         .CLKOUT1_PHASE      (0.0),
         .CLKOUT2_PHASE      (0.0),
         .CLKOUT3_PHASE      (0.0),        
         .CLKOUT4_PHASE      (0.0),
         .CLKOUT5_PHASE      (0.0),
         .CLK_FEEDBACK       ("CLKFBOUT"),           
         .COMPENSATION       ("INTERNAL"), 
         .DIVCLK_DIVIDE      (DIVIDE),
         .REF_JITTER         (0.1),                    
         .RESET_ON_LOSS_OF_LOCK("FALSE")      
    )
    pll_base_i   
    (
         .CLKFBOUT          (CLKFB_OUT),
         .CLKOUT0           (clkout0_i),
         .CLKOUT1           (clkout1_i),
         .CLKOUT2           (clkout2_i),
//Ali-Rem         .CLKOUT3           (clkout3_i),
         .CLKOUT3           (CLK3_OUT), //Ali-Add
         .CLKOUT4           (),
         .CLKOUT5           (),
         .LOCKED            (PLL_LOCKED_OUT),
         .CLKFBIN           (CLKFB_IN),
         .CLKIN             (CLK_IN),
         .RST               (PLL_RESET_IN)
    );
    
    BUFG clkout0_bufg_i  
    (
        .O              (CLK0_OUT), 
        .I              (clkout0_i)
    ); 

/* Ali-Rem Start
    BUFGMUX #(
      .CLK_SEL_TYPE("SYNC")
   )
   clkout1_bufgmux_i
    (
        .O               (CLK1_OUT),
        .I0              (clkout1_i),
        .I1              (clkout0_i),
        .S               (CLK1_SEL)
    );
// Ali-Rem End */

    BUFG clkout2_bufg_i 
    (
        .O              (CLK2_OUT),
        .I              (clkout2_i)
    );
    
    
endmodule

