`timescale 1ns / 1ps

module sync_one_shot_new
(
	input wire clk,
	input wire in1,
	input wire rst,
	output wire out1
);
 
	wire q_ff1;
	wire q_ff2;
	wire q_ff3;
	wire q_sr;
	wire reset_sr;
   
	LDPE #
	( 
		.INIT(1'b1) 
	) 
	SR_FF 
	(
		.D(1'b0), 
        .G(reset_sr), 
        .GE(1'b1), 
        .PRE(in1), 
        .Q(q_sr)
	);

	FDC  D_FF1 
	(
		.C(clk), 
        .CLR(rst), 
        .D(q_sr), 
        .Q(q_ff1)
	);

	FDC  D_FF2 
	(
		.C(clk), 
        .CLR(rst), 
        .D(q_ff1), 
        .Q(q_ff2)
	);
   
	FDC  D_FF3 
	(
		.C(clk), 
        .CLR(rst), 
        .D(q_ff2), 
        .Q(q_ff3)
	);
   
    assign out1 = (~q_ff3) & (q_ff2);
	
	assign reset_sr = q_ff3 | rst;
	
endmodule
