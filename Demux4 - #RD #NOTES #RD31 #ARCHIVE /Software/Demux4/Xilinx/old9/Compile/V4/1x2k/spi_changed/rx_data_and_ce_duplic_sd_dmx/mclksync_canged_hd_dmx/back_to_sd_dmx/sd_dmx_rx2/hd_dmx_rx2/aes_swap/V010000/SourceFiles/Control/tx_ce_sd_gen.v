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
	input wire  fifo_part_full,
	input wire	tx_rst,
	
	output wire fifo_rd_en,
	output wire [3:0] tx_ce
);

	(* equivalent_register_removal = "no" *)
	(* KEEP = "TRUE" *)
	reg  [10:0] gen_sd_ce = 11'b00001000001;
	reg mux_sel;
	reg [1:0] ce;
	wire  mux_sel_en;
	wire  ce_mux;

	assign mux_sel_en = ~mux_sel;

	always @(posedge clk or posedge rst)
		if (rst) 
			mux_sel <= 1'b0;
		else if (mux_sel_en)
			mux_sel <= fifo_part_full;

	always @ (posedge clk or posedge rst)
		if (rst)
			gen_sd_ce = 11'b00001000001;
		else if (sd_mode)
			gen_sd_ce = {gen_sd_ce[9:0], gen_sd_ce[10]};

	assign ce_mux = mux_sel ? gen_sd_ce[0] : 1'b0;
	
	always @ (negedge clk)
		ce <= {ce[0], ce_mux};
    
	assign fifo_rd_en = ce[1];
	assign tx_ce[0] = ce[0] | tx_rst;
	assign tx_ce[1] = ce[0] | tx_rst;
	assign tx_ce[2] = ce[0] | tx_rst;
	assign tx_ce[3] = ce[0] | tx_rst;
		
endmodule
//*/
/*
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
	input wire  fifo_part_full,
	input wire	tx_rst,
	
	output wire fifo_rd_en,
	output wire [2:0] tx_ce
);

	(* equivalent_register_removal = "no" *)
	(* KEEP = "TRUE" *)
	reg  [10:0] gen_sd_ce = 11'b00001000001;

	(* equivalent_register_removal = "no" *)
	(* KEEP = "TRUE" *)
	reg mux_sel;

	(* equivalent_register_removal = "no" *)
	(* KEEP = "TRUE" *)
	reg [3:0] tx_ce_int;

	(* equivalent_register_removal = "no" *)
	(* KEEP = "TRUE" *)
	reg fifo_rd_en_int;

	wire ce_mux;
	wire  mux_sel_en;

	assign mux_sel_en = ~mux_sel;

	always @(posedge clk or posedge rst)
		if (rst) 
			mux_sel <= 1'b0;
		else if (mux_sel_en)
			mux_sel <= fifo_part_full;

	always @ (posedge clk or posedge rst)
		if (rst)
			gen_sd_ce = 11'b00001000001;
		else if (sd_mode)
			gen_sd_ce = {gen_sd_ce[9:0], gen_sd_ce[10]};

	assign ce_mux = mux_sel ? gen_sd_ce[0] : 1'b0;
	
	always @ (negedge clk)
		tx_ce_int <= {4{ce_mux}};
    
	always @ (negedge clk)
		fifo_rd_en_int <= tx_ce_int[3];

	assign fifo_rd_en = fifo_rd_en_int;
	assign tx_ce[0] = tx_ce_int[0] | tx_rst;
	assign tx_ce[1] = tx_ce_int[1] | tx_rst;
	assign tx_ce[2] = tx_ce_int[2] | tx_rst;
		
endmodule
//*/