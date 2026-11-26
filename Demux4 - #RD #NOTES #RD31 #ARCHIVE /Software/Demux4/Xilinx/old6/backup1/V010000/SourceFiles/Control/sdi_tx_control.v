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
	input wire			rst,
	
	input wire			rx1_ce,
	input wire			rx1_m,
	input wire			rx1_sd_lock,
	input wire			rx1_pclk,
	input wire			rx1_pclk_unbuf,
	input wire [1:0]	rx1_mode,
	input wire [9:0]	rx1_y,
	input wire [9:0]	rx1_c,

	input wire			rx2_ce,
	input wire			rx2_m,
	input wire			rx2_sd_lock,
	input wire			rx2_pclk,
	input wire			rx2_pclk_unbuf,
	input wire [1:0]	rx2_mode,
	input wire [9:0]	rx2_y,
	input wire [9:0]	rx2_c,
	
	input wire			rx_sel,
	
	output wire 		ce_out,
	output wire			m_out,
	output wire			sd_lock_out,
	output wire			pclk_out,
	output wire			pclk_unbuf_out,
	output wire [1:0]	mode_out,
	output wire [9:0]	y_out,
	output wire [9:0]	c_out
);
	
	//wire pclk_int;
	
	assign ce_out 			= rx_sel ? rx2_ce : rx1_ce;
	assign m_out 			= rx_sel ? rx2_m : rx1_m;
	assign sd_lock_out		= rx_sel ? rx2_sd_lock : rx1_sd_lock;
	//assign pclk_out			= pclk_int;
	assign pclk_unbuf_out 	= rx_sel ? rx2_pclk_unbuf : rx1_pclk_unbuf;
	assign mode_out[1:0]	= rx_sel ? rx2_mode[1:0] : rx1_mode[1:0];
	assign y_out[9:0] 		= rx_sel ? rx2_y[9:0] : rx1_y[9:0];
	assign c_out[9:0] 		= rx_sel ? rx2_c[9:0] : rx1_c[9:0];
	
	BUFGMUX #
	(
		.CLK_SEL_TYPE("SYNC")  // Glitchles ("SYNC") or fast ("ASYNC") clock switch-over
	)
	BUFGMUX_inst 
	(
		.O(pclk_out),   	// 1-bit output: Clock buffer output
		.I0(rx1_pclk), 		// 1-bit input: Clock buffer input (S=0)
		.I1(rx2_pclk), 		// 1-bit input: Clock buffer input (S=1)
		.S(rx_sel)    		// 1-bit input: Clock buffer select
	);

endmodule
