`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    13:55:49 03/01/2013 
// Design Name: 
// Module Name:    buf24 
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
module buf24(
    input [23:0] din,
    output [23:0] dout
    );

assign dout[23:0] = din[23:0];

endmodule
