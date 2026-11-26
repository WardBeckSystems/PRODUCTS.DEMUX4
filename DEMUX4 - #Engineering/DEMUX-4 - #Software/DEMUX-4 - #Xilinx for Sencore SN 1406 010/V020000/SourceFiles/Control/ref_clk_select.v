`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    12:55:27 02/21/2013 
// Design Name: 
// Module Name:    ref_clk_select 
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
module ref_clk_sel
(
	input wire			hd_clk,
	input wire			sd_clk,
	input wire			lock_sd,
	output wire			out_clk
);

	assign out_clk = lock_sd ? sd_clk : hd_clk;
endmodule
