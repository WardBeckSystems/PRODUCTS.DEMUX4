`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    15:44:41 02/01/2013 
// Design Name: 
// Module Name:    sdi_tx_control 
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
module sdi_tx_control
(
	input wire			tx_reset_in,

	input wire			str1_ce_in,
	input wire [1:0]	str1_mode_in,
	input wire 			str1_mode_locked_in,
	input wire			str1_bit_rate_in,
	input wire [9:0]	str1_vid_y_in,
	input wire [9:0]	str1_vid_c_in,
	input wire [10:0]	str1_ln_num,
	input wire			str1_sd_locked,
	input wire			str1_3g_locked,
	input wire			str1_ce_sd,
	input wire			str1_usrclk2_out,

	input wire			str2_ce_in,
	input wire [1:0]	str2_mode_in,
	input wire 			str2_mode_locked_in,
	input wire			str2_bit_rate_in,
	input wire [9:0]	str2_vid_y_in,
	input wire [9:0]	str2_vid_c_in,
	input wire [10:0]	str2_ln_num,
	input wire			str2_sd_locked,
	input wire			str2_3g_locked,
	input wire			str2_ce_sd,
	input wire			str2_usrclk2_out,
	
	input wire			stream_select,
	
	output wire			tx_reset_out,
	output wire [2:0]	tx_ce_out,
	output wire [1:0]	tx_mode_out,
	output wire 		tx_bit_rate_out,
	output wire [9:0]	tx_vid_y_out,
	output wire [9:0]	tx_vid_c_out,
	output wire [10:0]	tx_ln_num,
	output wire			tx_sd_locked,
	output wire			tx_3g_locked,
	output wire			tx_ce_sd,
	output wire			tx_usrclk2_out
	
);

	assign tx_reset_out = tx_reset_in;
	assign tx_ce_out[2:0] = stream_select ? {3{str2_ce_in}} : {3{str1_ce_in}};
	assign tx_mode_out[1:0] = stream_select ? (str2_mode_in[1:0] & {2{str2_mode_locked_in}}) : (str1_mode_in[1:0] & {2{str1_mode_locked_in}}); 
	assign tx_bit_rate_out = stream_select ? str2_bit_rate_in : str1_bit_rate_in;
	assign tx_vid_y_out[9:0] = stream_select ? str2_vid_y_in[9:0] : str1_vid_y_in[9:0];
	assign tx_vid_c_out[9:0] = stream_select ? str2_vid_c_in[9:0] : str1_vid_c_in[9:0];
	assign tx_ln_num[10:0] = stream_select ? str2_ln_num[10:0] : str1_ln_num[10:0];
	assign tx_sd_locked = stream_select ? str2_sd_locked : str1_sd_locked;
	assign tx_3g_locked = stream_select ? str2_3g_locked : str1_3g_locked;
	assign tx_ce_sd = stream_select ? str2_ce_sd : str1_ce_sd;
	assign tx_usrclk2_out = stream_select ? str2_usrclk2_out : str1_usrclk2_out;
	
endmodule
