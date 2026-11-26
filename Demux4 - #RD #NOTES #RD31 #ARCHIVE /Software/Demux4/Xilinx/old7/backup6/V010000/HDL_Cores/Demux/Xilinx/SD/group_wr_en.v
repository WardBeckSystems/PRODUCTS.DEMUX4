`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    10:44:23 03/18/2013 
// Design Name: 
// Module Name:    group_wr_en 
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
module group_wr_en
(
	input output_ready,
    input [1:0] audio_group,
    input channel_pair,
    input chan,
	input ce_sd,
    output gr1_p1_ch1_en,
    output gr1_p1_ch2_en,
    output gr1_p2_ch1_en,
    output gr1_p2_ch2_en,
    output gr2_p1_ch1_en,
    output gr2_p1_ch2_en,
    output gr2_p2_ch1_en,
    output gr2_p2_ch2_en
);

wire p1ch1;
wire p1ch2;
wire p2ch1;
wire p2ch2;

wire g1;
wire g2;
wire g3;
wire g4;

assign p1ch1 = (~channel_pair) & (~chan);
assign p1ch2 = (~channel_pair) & (chan);
assign p2ch1 = (channel_pair) & (~chan);
assign p2ch2 = (channel_pair) & (chan);

assign g1 = (~audio_group[1]) & (~audio_group[0]);
assign g2 = (~audio_group[1]) & (audio_group[0]);
assign g3 = (audio_group[1]) & (~audio_group[0]);
assign g4 = (audio_group[1]) & (audio_group[0]);

assign gr1_p1_ch1_en = g2 & p1ch1 & output_ready & ce_sd;
assign gr1_p1_ch2_en = g2 & p1ch2 & output_ready & ce_sd;
assign gr1_p2_ch1_en = g2 & p2ch1 & output_ready & ce_sd;
assign gr1_p2_ch2_en = g2 & p2ch2 & output_ready & ce_sd;

assign gr2_p1_ch1_en = g2 & p1ch1 & output_ready & ce_sd;
assign gr2_p1_ch2_en = g2 & p1ch2 & output_ready & ce_sd;
assign gr2_p2_ch1_en = g2 & p2ch1 & output_ready & ce_sd;
assign gr2_p2_ch2_en = g2 & p2ch2 & output_ready & ce_sd;

endmodule
