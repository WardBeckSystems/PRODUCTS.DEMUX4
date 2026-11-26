/*
Module Description:

--------------------------------------------------------------------------------
*/

`timescale 1ns / 1ps

module hd_sdi_bitrep_20b 
(
	input  wire             clk,                // clock input
    input  wire             rst,                // sync reset 
    input  wire             ce,                 // clock enable 
    input  wire [19:0]      d,                  // input data
    output reg  [19:0]      q = 0               // output data
);

	reg  [19:0]          in_reg = 0;
	wire [19:0]          q_int;
	reg  [19:0]          d_reg = 0;
	reg                  ce_dly = 1'b0;

	always @ (posedge clk)
		if (ce)
			in_reg <= d;
        
	always @ (posedge clk)
		ce_dly <= ce;
    
	always @ (posedge clk)
		if (ce_dly)
			d_reg <= in_reg;                

	assign q_int = (ce) 
					?
					{ 
						{2{d_reg[9]}}, {2{d_reg[8]}}, {2{d_reg[7]}}, {2{d_reg[6]}}, {2{d_reg[5]}}, 
						{2{d_reg[4]}}, {2{d_reg[3]}}, {2{d_reg[2]}}, {2{d_reg[1]}}, {2{d_reg[0]}} 
					}
					:
					{  
						{2{d_reg[19]}}, {2{d_reg[18]}}, {2{d_reg[17]}}, {2{d_reg[16]}}, {2{d_reg[15]}}, 
						{2{d_reg[14]}}, {2{d_reg[13]}}, {2{d_reg[12]}}, {2{d_reg[11]}}, {2{d_reg[10]}} 
					};

	always @ (posedge clk)
		q <= q_int;
        
endmodule
