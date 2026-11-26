`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    17:09:09 04/12/2013 
// Design Name: 
// Module Name:    par_aud_sel_1_of_2 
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
module swap_audio
(
	input wire clk,
	input wire swap,
	input wire [23:0] audio1_in,
	input wire [23:0] audio2_in,
	
	output reg [23:0] audio1_swap,
	output reg [23:0] audio2_swap
);

	always @(posedge clk)
		if (swap)
			audio1_swap <= audio2_in[23:0];
		else
			audio1_swap <= audio1_in[23:0];
		
	always @(posedge clk)
		if (swap)
			audio2_swap <= audio1_in[23:0];
		else
			audio2_swap <= audio2_in[23:0];
		
endmodule
