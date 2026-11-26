`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    10:05:11 03/19/2013 
// Design Name: 
// Module Name:    fifo_ctrl 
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
module fifo_ctrl
(
	input wire wr_clk,
	input wire wr_en,
	input wire rst,
	
	output wire rd_en
);

	wire cnt_en;
	reg [5:0] write_cnt;
   
	assign cnt_en = wr_en & ~write_cnt[5];
	
	always @(posedge wr_clk or posedge rst)
		if (rst)
			write_cnt <= 0;
		else if (cnt_en)
			write_cnt <= write_cnt + 1;

	assign rd_en = write_cnt[5];
endmodule
