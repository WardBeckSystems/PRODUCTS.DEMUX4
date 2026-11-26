`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    15:17:50 03/26/2013 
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
module audio_select
(
	input wire pclk,
	input wire reset,
	input wire sd_lock,
	input wire [23:0] audio1_sd,
	input wire [23:0] audio2_sd,
	input wire [23:0] audio3_sd,  
	input wire [23:0] audio4_sd,  
	input wire [23:0] audio5_sd,  
	input wire [23:0] audio6_sd,  
	input wire [23:0] audio7_sd,  
	input wire [23:0] audio8_sd,  
	input wire [23:0] audio1_hd,
	input wire [23:0] audio2_hd,
	input wire [23:0] audio3_hd,  
	input wire [23:0] audio4_hd,  
	input wire [23:0] audio5_hd,  
	input wire [23:0] audio6_hd,  
	input wire [23:0] audio7_hd,  
	input wire [23:0] audio8_hd,  

	output reg [23:0] audio1_dmx, 
	output reg [23:0] audio2_dmx, 
	output reg [23:0] audio3_dmx, 
	output reg [23:0] audio4_dmx, 
	output reg [23:0] audio5_dmx, 
	output reg [23:0] audio6_dmx, 
	output reg [23:0] audio7_dmx, 
	output reg [23:0] audio8_dmx 
);

	wire [23:0] audio1_int;
	wire [23:0] audio2_int;
	wire [23:0] audio3_int;
	wire [23:0] audio4_int;
	wire [23:0] audio5_int;
	wire [23:0] audio6_int;
	wire [23:0] audio7_int;
	wire [23:0] audio8_int;

	assign audio1_int[23:0] = sd_lock ? audio1_sd[23:0] : audio1_hd[23:0];
	assign audio2_int[23:0] = sd_lock ? audio2_sd[23:0] : audio2_hd[23:0];
	assign audio3_int[23:0] = sd_lock ? audio3_sd[23:0] : audio3_hd[23:0];
	assign audio4_int[23:0] = sd_lock ? audio4_sd[23:0] : audio4_hd[23:0];
	assign audio5_int[23:0] = sd_lock ? audio5_sd[23:0] : audio5_hd[23:0];
	assign audio6_int[23:0] = sd_lock ? audio6_sd[23:0] : audio6_hd[23:0];
	assign audio7_int[23:0] = sd_lock ? audio7_sd[23:0] : audio7_hd[23:0];
	assign audio8_int[23:0] = sd_lock ? audio8_sd[23:0] : audio8_hd[23:0];

	always @(posedge pclk or posedge reset) 
	begin	
		if (reset)
		begin
			
			audio1_dmx[23:0] <= 23'h000000; 
			audio2_dmx[23:0] <= 23'h000000; 
			audio3_dmx[23:0] <= 23'h000000; 
			audio4_dmx[23:0] <= 23'h000000; 
			audio5_dmx[23:0] <= 23'h000000; 
			audio6_dmx[23:0] <= 23'h000000; 
			audio7_dmx[23:0] <= 23'h000000; 
			audio8_dmx[23:0] <= 23'h000000; 
		end
		else 
		begin
			audio1_dmx[23:0] <= audio1_int[23:0]; 
			audio2_dmx[23:0] <= audio2_int[23:0]; 
			audio3_dmx[23:0] <= audio3_int[23:0]; 
			audio4_dmx[23:0] <= audio4_int[23:0]; 
			audio5_dmx[23:0] <= audio5_int[23:0]; 
			audio6_dmx[23:0] <= audio6_int[23:0]; 
			audio7_dmx[23:0] <= audio7_int[23:0]; 
			audio8_dmx[23:0] <= audio8_int[23:0]; 
		end
	end
endmodule 
