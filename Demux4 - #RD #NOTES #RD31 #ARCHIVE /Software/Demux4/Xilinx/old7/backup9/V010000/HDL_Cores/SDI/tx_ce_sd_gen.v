`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    10:44:04 02/21/2013 
// Design Name: 
// Module Name:    tx_ce_sd_gen 
// Project Name: 
// Target Devices: 
// Tool versions: 
// Description: 
//
// Dependencies: 
//
// Revision: 
// Revision 0.01 - File Created
// Additional Comments: 
//
//////////////////////////////////////////////////////////////////////////////////
module tx_ce_sd_gen
(
	input wire  clk,
	input wire  rst,
	input wire  sd_mode,
	
	output reg  ce
);

(* equivalent_register_removal = "no" *)
(* KEEP = "TRUE" *)
reg        		tx_ce = 1'b1;

(* equivalent_register_removal = "no" *)
(* KEEP = "TRUE" *)
reg  [10:0]     gen_sd_ce = 11'b00001000001;

wire            ce_mux;

always @ (posedge clk)
	if (sd_mode == 1'b0)
        gen_sd_ce = 11'b00001000001;
    else
        gen_sd_ce = {gen_sd_ce[9:0], gen_sd_ce[10]};

assign ce_mux = sd_mode ? gen_sd_ce[10] : 1'b1;

always @ (posedge clk)
    ce <= ce_mux;


endmodule
