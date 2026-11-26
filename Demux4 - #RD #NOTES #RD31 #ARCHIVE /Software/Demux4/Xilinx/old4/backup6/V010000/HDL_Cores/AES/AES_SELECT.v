`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    17:06:46 03/07/2013 
// Design Name: 
// Module Name:    AES_SELECT 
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
module AES_SELECT
(
    input RX1_AES1,
    input RX1_AES2,
    input RX1_AES3,
    input RX1_AES4,
    input RX2_AES1, 
	input RX2_AES2, 
	input RX2_AES3, 
	input RX2_AES4,
    input SEL,
    
	output AES1, 
	output AES2, 
	output AES3, 
	output AES4
);

assign AES1 = SEL ? RX2_AES1 : RX1_AES1;
assign AES2 = SEL ? RX2_AES2 : RX1_AES2;
assign AES3 = SEL ? RX2_AES3 : RX1_AES3;
assign AES4 = SEL ? RX2_AES4 : RX1_AES4;

endmodule
