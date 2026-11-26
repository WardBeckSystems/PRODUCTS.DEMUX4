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
module par_aud_1of4_sel
(
	input wire clk,
	input wire sd_hd,
	input wire str_sel,
	input wire [23:0] audio1_sd,
	input wire [23:0] audio2_sd,
	input wire [23:0] audio1_hd,
	input wire [23:0] audio2_hd,
	
	output reg [23:0] audio_sel
);

	always @(posedge clk)
		case ({str_sel,sd_hd})
			2'b00: audio_sel <= audio1_hd[23:0];
			2'b01: audio_sel <= audio1_sd[23:0];
			2'b10: audio_sel <= audio2_hd[23:0];
			2'b11: audio_sel <= audio2_sd[23:0];
		endcase
		
endmodule
