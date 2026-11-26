`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    10:52:43 03/27/2013 
// Design Name: 
// Module Name:    aes_swap 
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
module aes_swap
(
	input  wire aes1_in,
    input  wire aes2_in,
    input  wire sel,
    output wire aes1_out,
    output wire aes2_out
);

assign aes1_out = sel ? aes2_in : aes1_in;
assign aes2_out = sel ? aes1_in : aes2_in;

endmodule
