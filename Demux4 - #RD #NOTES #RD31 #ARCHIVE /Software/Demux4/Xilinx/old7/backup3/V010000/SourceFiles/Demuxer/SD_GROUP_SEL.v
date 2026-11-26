`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    10:25:42 03/26/2013 
// Design Name: 
// Module Name:    SD_GROUP_SEL 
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
module SD_GROUP_SEL
(
		input wire [1:0] 	group1_sel,
		input wire [1:0] 	group2_sel,
		input wire			audio_ready,
		input wire			pair_in,
		input wire			channel_in,
		input wire [1:0]	group_in,
		input wire			ce,
		
		output wire	[7:0]	pair_en,
		output wire 		ch1_en,
		output wire			ch2_en,
		output wire 		ch3_en,
		output wire			ch4_en,
		output wire 		ch5_en,
		output wire			ch6_en,
		output wire 		ch7_en,
		output wire			ch8_en
);

	wire p1ch1;
	wire p1ch2;
	wire p2ch1;
	wire p2ch2;

	wire gr1;
	wire gr2;

	assign p1ch1 = (~pair_in) & (~channel_in);
	assign p1ch2 = (~pair_in) & (channel_in);
	assign p2ch1 = (pair_in) & (~channel_in);
	assign p2ch2 = (pair_in) & (channel_in);

	assign gr1 = (group1_sel[0] ~^ group_in[0]) & (group1_sel[1] ~^ group_in[1]);
	assign gr2 = (group2_sel[0] ~^ group_in[0]) & (group2_sel[1] ~^ group_in[1]);

	assign ch1_en = gr1 & p1ch1 & audio_ready & ce;
	assign ch2_en = gr1 & p1ch2 & audio_ready & ce;
	assign ch3_en = gr1 & p2ch1 & audio_ready & ce;
	assign ch4_en = gr1 & p2ch2 & audio_ready & ce;

	assign ch5_en = gr2 & p1ch1 & audio_ready & ce;
	assign ch6_en = gr2 & p1ch2 & audio_ready & ce;
	assign ch7_en = gr2 & p2ch1 & audio_ready & ce;
	assign ch8_en = gr2 & p2ch2 & audio_ready & ce;

	assign pair_en[0] = (~group1_sel[0] & ~group1_sel[1]) | (~group2_sel[0] & ~group2_sel[1]); 
	assign pair_en[1] = (~group1_sel[0] & ~group1_sel[1]) | (~group2_sel[0] & ~group2_sel[1]); 

	assign pair_en[2] = (~group1_sel[0] & group1_sel[1]) | (~group2_sel[0] & group2_sel[1]); 
	assign pair_en[3] = (~group1_sel[0] & group1_sel[1]) | (~group2_sel[0] & group2_sel[1]); 

	assign pair_en[4] = (group1_sel[0] & ~group1_sel[1]) | (group2_sel[0] & ~group2_sel[1]); 
	assign pair_en[5] = (group1_sel[0] & ~group1_sel[1]) | (group2_sel[0] & ~group2_sel[1]); 

	assign pair_en[6] = (group1_sel[0] & group1_sel[1]) | (group2_sel[0] & group2_sel[1]); 
	assign pair_en[7] = (group1_sel[0] & group1_sel[1]) | (group2_sel[0] & group2_sel[1]); 

endmodule
