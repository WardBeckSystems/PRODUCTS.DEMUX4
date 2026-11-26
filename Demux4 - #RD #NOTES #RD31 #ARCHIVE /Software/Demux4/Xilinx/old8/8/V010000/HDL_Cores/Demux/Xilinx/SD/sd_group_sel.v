`timescale 1ns / 1ps

module sd_group_sel
(
	input wire [1:0] 	group1_sel,
	input wire [1:0] 	group2_sel,
	input wire			audio_ready,
	input wire			pair_in,
	input wire			channel_in,
	input wire [1:0]	group_in,
	input wire 			rst,
	input wire			clk,
	input wire			ce_in,
	
	output wire			ce_out,
	output wire	[7:0]	pair_en,
	output wire 		ch1_en,
	output wire			ch2_en,
	output wire 		ch3_en,
	output wire			ch4_en,
	output wire 		ch5_en,
	output wire			ch6_en,
	output wire			ch7_en,
	output wire			ch8_en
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
/*
	(* equivalent_register_removal = "no" *)
	(* KEEP = "TRUE" *)
	reg  [5:0] gen_out_ce = 6'b000001;

	always @ (negedge clk)
		if (rst)
			gen_out_ce <= 6'b000001;
		else
			gen_out_ce <= {gen_out_ce[4:0], gen_out_ce[5]};
*/
	assign ce = ce_in; // gen_out_ce[5];
	assign ce_out = ce_in; //gen_out_ce[5];
	
	assign p1ch1 = ({pair_in,channel_in} == 2'b00);
	assign p1ch2 = ({pair_in,channel_in} == 2'b01);
	assign p2ch1 = ({pair_in,channel_in} == 2'b10);
	assign p2ch2 = ({pair_in,channel_in} == 2'b11);
	
	assign g1 = (group_in[1:0] == group1_sel[1:0]);
	assign g2 = (group_in[1:0] == group2_sel[1:0]);
	
	assign ch1_en = g1 & p1ch1 & audio_ready & ce;
	assign ch2_en = g1 & p1ch2 & audio_ready & ce;
	assign ch3_en = g1 & p2ch1 & audio_ready & ce;
	assign ch4_en = g1 & p2ch2 & audio_ready & ce;
	assign ch5_en = g2 & p1ch1 & audio_ready & ce;
	assign ch6_en = g2 & p1ch2 & audio_ready & ce;
	assign ch7_en = g2 & p2ch1 & audio_ready & ce;
	assign ch8_en = g2 & p2ch2 & audio_ready & ce;
	
	always @ *
	begin
		case (group1_sel[1:0])
			2'b00  : pair1_en[7:0] <= 8'b00000011;
			2'b01  : pair1_en[7:0] <= 8'b00001100;
			2'b10  : pair1_en[7:0] <= 8'b00110000;
			2'b11  : pair1_en[7:0] <= 8'b11000000;
			default: pair1_en[7:0] <= 8'b00000011;
		endcase
	end

	always @ *
	begin
		case (group2_sel[1:0])
			2'b00  : pair2_en[7:0] <= 8'b00000011;
			2'b01  : pair2_en[7:0] <= 8'b00001100;
			2'b10  : pair2_en[7:0] <= 8'b00110000;
			2'b11  : pair2_en[7:0] <= 8'b11000000;
			default: pair2_en[7:0] <= 8'b00000011;
		endcase
	end
	
	assign pair_en[7:0] = pair1_en[7:0] | pair2_en[7:0];
	
endmodule
