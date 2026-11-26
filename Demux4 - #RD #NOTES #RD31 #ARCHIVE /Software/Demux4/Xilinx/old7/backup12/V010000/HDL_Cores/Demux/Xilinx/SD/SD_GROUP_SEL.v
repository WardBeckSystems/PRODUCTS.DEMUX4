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
	input wire 			rst,
	input wire			clk,
	
	output wire			ce_out,
	output wire	[7:0]	pair_en,
	output reg 			ch1_en,
	output reg			ch2_en,
	output reg 			ch3_en,
	output reg			ch4_en,
	output reg 			ch5_en,
	output reg			ch6_en,
	output reg			ch7_en,
	output reg			ch8_en
);

	wire p1ch1;
	wire p1ch2;
	wire p2ch1;
	wire p2ch2;

	wire gr1;
	wire gr2;
	wire ce;
	
	reg	[7:0]	pair1_en;
	reg	[7:0]	pair2_en;

	(* equivalent_register_removal = "no" *)
	(* KEEP = "TRUE" *)
	reg  [15:0] gen_out_ce = 16'b0000000100000001;

	always @ (negedge clk or posedge rst)
		if (rst)
			gen_out_ce = 16'b0000000100000001;
		else
			gen_out_ce = {gen_out_ce[14:0], gen_out_ce[15]};

	assign ce = gen_out_ce[15];
	assign ce_out = gen_out_ce[15];
	
	assign p1ch1 = (~pair_in) & (~channel_in);
	assign p1ch2 = (~pair_in) & (channel_in);
	assign p2ch1 = (pair_in) & (~channel_in);
	assign p2ch2 = (pair_in) & (channel_in);

	assign g1 = (~group_in[1]) & (~group_in[0]);
	assign g2 = (~group_in[1]) & (group_in[0]);
	assign g3 = (group_in[1]) & (~group_in[0]);
	assign g4 = (group_in[1]) & (group_in[0]);

	assign pair_en[7:0] = pair1_en[7:0] | pair2_en[7:0];
	
	always @ *
	begin
		case (group1_sel[1:0])
			2'b00  : 
			begin
				pair1_en[7:0] = 8'b00000011;
				ch1_en = g1 & p1ch1 & audio_ready & ce;
				ch2_en = g1 & p1ch2 & audio_ready & ce;
				ch3_en = g1 & p2ch1 & audio_ready & ce;
				ch4_en = g1 & p2ch2 & audio_ready & ce;
			end
			
			2'b01  : 
			begin
				pair1_en[7:0] = 8'b00001100;
				ch1_en = g2 & p1ch1 & audio_ready & ce;
				ch2_en = g2 & p1ch2 & audio_ready & ce;
				ch3_en = g2 & p2ch1 & audio_ready & ce;
				ch4_en = g2 & p2ch2 & audio_ready & ce;
            end
			
			2'b10  : 
			begin
				pair1_en[7:0] = 8'b00110000;
				ch1_en = g3 & p1ch1 & audio_ready & ce;
				ch2_en = g3 & p1ch2 & audio_ready & ce;
				ch3_en = g3 & p2ch1 & audio_ready & ce;
				ch4_en = g3 & p2ch2 & audio_ready & ce;
            end
      
			2'b11  : 
			begin
				pair1_en[7:0] = 8'b11000000;
				ch1_en = g4 & p1ch1 & audio_ready & ce;
				ch2_en = g4 & p1ch2 & audio_ready & ce;
				ch3_en = g4 & p2ch1 & audio_ready & ce;
				ch4_en = g4 & p2ch2 & audio_ready & ce;
            end
      
			default: 
			begin
				pair1_en[7:0] = 8'b00000011;
				ch1_en = g1 & p1ch1 & audio_ready & ce;
				ch2_en = g1 & p1ch2 & audio_ready & ce;
				ch3_en = g1 & p2ch1 & audio_ready & ce;
				ch4_en = g1 & p2ch2 & audio_ready & ce;
            end
		endcase
	end

	always @ *
	begin
		case (group1_sel[1:0])
			2'b00  : 
			begin
				pair2_en[7:0] = 8'b00000011;
				ch5_en = g1 & p1ch1 & audio_ready & ce;
				ch6_en = g1 & p1ch2 & audio_ready & ce;
				ch7_en = g1 & p2ch1 & audio_ready & ce;
				ch8_en = g1 & p2ch2 & audio_ready & ce;
			end
			
			2'b01  : 
			begin
				pair2_en[7:0] = 8'b00001100;
				ch5_en = g2 & p1ch1 & audio_ready & ce;
				ch6_en = g2 & p1ch2 & audio_ready & ce;
				ch7_en = g2 & p2ch1 & audio_ready & ce;
				ch8_en = g2 & p2ch2 & audio_ready & ce;
            end
			
			2'b10  : 
			begin
				pair2_en[7:0] = 8'b00110000;
				ch5_en = g3 & p1ch1 & audio_ready & ce;
				ch6_en = g3 & p1ch2 & audio_ready & ce;
				ch7_en = g3 & p2ch1 & audio_ready & ce;
				ch8_en = g3 & p2ch2 & audio_ready & ce;
            end
      
			2'b11  : 
			begin
				pair2_en[7:0] = 8'b11000000;
				ch5_en = g4 & p1ch1 & audio_ready & ce;
				ch6_en = g4 & p1ch2 & audio_ready & ce;
				ch7_en = g4 & p2ch1 & audio_ready & ce;
				ch8_en = g4 & p2ch2 & audio_ready & ce;
            end
      
			default: 
			begin
				pair2_en[7:0] = 8'b00000011;
				ch5_en = g1 & p1ch1 & audio_ready & ce;
				ch6_en = g1 & p1ch2 & audio_ready & ce;
				ch7_en = g1 & p2ch1 & audio_ready & ce;
				ch8_en = g1 & p2ch2 & audio_ready & ce;
            end
		endcase
	end

endmodule
