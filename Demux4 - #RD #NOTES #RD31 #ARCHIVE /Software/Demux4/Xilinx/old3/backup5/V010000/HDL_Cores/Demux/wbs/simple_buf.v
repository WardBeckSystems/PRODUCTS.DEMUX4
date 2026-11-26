`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    13:04:27 02/25/2013 
// Design Name: 
// Module Name:    simple_buf 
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
module simple_buf
(
	input [23:0] in_bus,
    output [23:0] out_bus
);

assign out_bus[23:0] = in_bus[23:0];

endmodule
