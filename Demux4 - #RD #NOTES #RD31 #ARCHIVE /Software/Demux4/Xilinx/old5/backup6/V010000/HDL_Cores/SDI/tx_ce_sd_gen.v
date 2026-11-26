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
	input wire  wr_cnt,
	
	output wire  ce1,
	output wire  ce2,
	output wire  ce3,
	output wire  mux_sel_en
);

	(* equivalent_register_removal = "no" *)
	(* KEEP = "TRUE" *)
	reg  [10:0] gen_sd_ce = 11'b00001000001;
	reg mux_sel;
	//wire  mux_sel_en;

	assign mux_sel_en = ~mux_sel;

	always @(posedge clk or posedge rst)
		if (rst) 
			mux_sel <= 1'b0;
		else if (mux_sel_en)
			mux_sel <= wr_cnt;

	always @ (posedge clk or posedge rst)
		if (rst)
			gen_sd_ce = 11'b00001000001;
		else if (sd_mode)
			gen_sd_ce = {gen_sd_ce[9:0], gen_sd_ce[10]};

	
	assign ce1 = mux_sel ? gen_sd_ce[0] : 1'b0;
	assign ce2 = rst ? 1'b1 : ce1;
	assign ce3 = mux_sel ? gen_sd_ce[10] : 1'b0;
endmodule
