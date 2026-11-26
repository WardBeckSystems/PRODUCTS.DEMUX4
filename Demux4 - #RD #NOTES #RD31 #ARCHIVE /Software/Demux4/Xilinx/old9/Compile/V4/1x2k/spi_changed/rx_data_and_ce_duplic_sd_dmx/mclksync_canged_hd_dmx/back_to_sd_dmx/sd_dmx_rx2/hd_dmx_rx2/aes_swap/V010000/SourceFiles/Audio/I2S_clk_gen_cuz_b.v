`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    16:05:19 04/09/2013 
// Design Name: 
// Module Name:    I2S_clk_gen_cuz_b 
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
module I2S_clk_gen_cuz_b
(
	input wire mclk_in,
    output wire sclk_out,
	output wire lrclk_out
);
	(* equivalent_register_removal = "no" *)
	(* KEEP = "TRUE" *)
	reg sclk_int;

	(* equivalent_register_removal = "no" *)
	(* KEEP = "TRUE" *)
	reg lrclk_int;
	
	(* equivalent_register_removal = "no" *)
	(* KEEP = "TRUE" *)
	reg [7:0] mclk_counter;
   
	always @(posedge mclk_in)
		mclk_counter <= mclk_counter + 1;
						
	always @(posedge mclk_in)
		sclk_int <= mclk_counter[1];
	
	always @(posedge mclk_in)
		lrclk_int <= mclk_counter[7];

	assign sclk_out = sclk_int;
	assign lrclk_out = lrclk_int;
	
endmodule
