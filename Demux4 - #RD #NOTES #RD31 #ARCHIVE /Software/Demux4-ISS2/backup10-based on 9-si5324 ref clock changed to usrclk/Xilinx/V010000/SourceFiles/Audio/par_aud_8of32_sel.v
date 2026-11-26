`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    17:15:35 04/12/2013 
// Design Name: 
// Module Name:    audio_select 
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
module par_aud_8of32_sel
(
	input wire clk,
	input wire sd_hd,
	input wire str_sel,

	input wire [23:0] rx1_audio1_sd,
	input wire [23:0] rx1_audio2_sd,
	input wire [23:0] rx1_audio3_sd,
	input wire [23:0] rx1_audio4_sd,
	input wire [23:0] rx1_audio5_sd,
	input wire [23:0] rx1_audio6_sd,
	input wire [23:0] rx1_audio7_sd,
	input wire [23:0] rx1_audio8_sd,

	input wire [23:0] rx2_audio1_sd,
	input wire [23:0] rx2_audio2_sd,
	input wire [23:0] rx2_audio3_sd,
	input wire [23:0] rx2_audio4_sd,
	input wire [23:0] rx2_audio5_sd,
	input wire [23:0] rx2_audio6_sd,
	input wire [23:0] rx2_audio7_sd,
	input wire [23:0] rx2_audio8_sd,

	input wire [23:0] rx1_audio1_hd,
	input wire [23:0] rx1_audio2_hd,
	input wire [23:0] rx1_audio3_hd,
	input wire [23:0] rx1_audio4_hd,
	input wire [23:0] rx1_audio5_hd,
	input wire [23:0] rx1_audio6_hd,
	input wire [23:0] rx1_audio7_hd,
	input wire [23:0] rx1_audio8_hd,
	
	input wire [23:0] rx2_audio1_hd,
	input wire [23:0] rx2_audio2_hd,
	input wire [23:0] rx2_audio3_hd,
	input wire [23:0] rx2_audio4_hd,
	input wire [23:0] rx2_audio5_hd,
	input wire [23:0] rx2_audio6_hd,
	input wire [23:0] rx2_audio7_hd,
	input wire [23:0] rx2_audio8_hd,

	output wire [23:0] audio1_sel,
	output wire [23:0] audio2_sel,
	output wire [23:0] audio3_sel,
	output wire [23:0] audio4_sel,
	output wire [23:0] audio5_sel,
	output wire [23:0] audio6_sel,
	output wire [23:0] audio7_sel,
	output wire [23:0] audio8_sel
);

	par_aud_1of4_sel CH1_SEL
	(
		.clk(clk),
		.sd_hd(sd_hd),
		.str_sel(str_sel),
		.audio1_sd(rx1_audio1_sd[23:0]),
		.audio2_sd(rx2_audio1_sd[23:0]),
		.audio1_hd(rx1_audio1_hd[23:0]),
		.audio2_hd(rx2_audio1_hd[23:0]),
	
		.audio_sel(audio1_sel[23:0])
	);

	par_aud_1of4_sel CH2_SEL
	(
		.clk(clk),
		.sd_hd(sd_hd),
		.str_sel(str_sel),
		.audio1_sd(rx1_audio2_sd[23:0]),
		.audio2_sd(rx2_audio2_sd[23:0]),
		.audio1_hd(rx1_audio2_hd[23:0]),
		.audio2_hd(rx2_audio2_hd[23:0]),
	
		.audio_sel(audio2_sel[23:0])
	);

	par_aud_1of4_sel CH3_SEL
	(
		.clk(clk),
		.sd_hd(sd_hd),
		.str_sel(str_sel),
		.audio1_sd(rx1_audio3_sd[23:0]),
		.audio2_sd(rx2_audio3_sd[23:0]),
		.audio1_hd(rx1_audio3_hd[23:0]),
		.audio2_hd(rx2_audio3_hd[23:0]),
	
		.audio_sel(audio3_sel[23:0])
	);

	par_aud_1of4_sel CH4_SEL
	(
		.clk(clk),
		.sd_hd(sd_hd),
		.str_sel(str_sel),
		.audio1_sd(rx1_audio4_sd[23:0]),
		.audio2_sd(rx2_audio4_sd[23:0]),
		.audio1_hd(rx1_audio4_hd[23:0]),
		.audio2_hd(rx2_audio4_hd[23:0]),
	
		.audio_sel(audio4_sel[23:0])
	);

	par_aud_1of4_sel CH5_SEL
	(
		.clk(clk),
		.sd_hd(sd_hd),
		.str_sel(str_sel),
		.audio1_sd(rx1_audio5_sd[23:0]),
		.audio2_sd(rx2_audio5_sd[23:0]),
		.audio1_hd(rx1_audio5_hd[23:0]),
		.audio2_hd(rx2_audio5_hd[23:0]),
	
		.audio_sel(audio5_sel[23:0])
	);

	par_aud_1of4_sel CH6_SEL
	(
		.clk(clk),
		.sd_hd(sd_hd),
		.str_sel(str_sel),
		.audio1_sd(rx1_audio6_sd[23:0]),
		.audio2_sd(rx2_audio6_sd[23:0]),
		.audio1_hd(rx1_audio6_hd[23:0]),
		.audio2_hd(rx2_audio6_hd[23:0]),
	
		.audio_sel(audio6_sel[23:0])
	);

	par_aud_1of4_sel CH7_SEL
	(
		.clk(clk),
		.sd_hd(sd_hd),
		.str_sel(str_sel),
		.audio1_sd(rx1_audio7_sd[23:0]),
		.audio2_sd(rx2_audio7_sd[23:0]),
		.audio1_hd(rx1_audio7_hd[23:0]),
		.audio2_hd(rx2_audio7_hd[23:0]),
	
		.audio_sel(audio7_sel[23:0])
	);

	par_aud_1of4_sel CH8_SEL
	(
		.clk(clk),
		.sd_hd(sd_hd),
		.str_sel(str_sel),
		.audio1_sd(rx1_audio8_sd[23:0]),
		.audio2_sd(rx2_audio8_sd[23:0]),
		.audio1_hd(rx1_audio8_hd[23:0]),
		.audio2_hd(rx2_audio8_hd[23:0]),
	
		.audio_sel(audio8_sel[23:0])
	);
	
endmodule
