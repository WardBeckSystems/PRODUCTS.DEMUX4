`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    09:51:30 03/06/2013 
// Design Name: 
// Module Name:    BUFIO2_WRP 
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
module BUFIO2_WRP
(
    input in1,
    output out1
);

	BUFIO2 #
	(
		.DIVIDE(1),             // DIVCLK divider (1-8)
		.DIVIDE_BYPASS("TRUE"), // Bypass the divider circuitry (TRUE/FALSE)
		.I_INVERT("FALSE"),     // Invert clock (TRUE/FALSE)
		.USE_DOUBLER("FALSE")   // Use doubler circuitry (TRUE/FALSE)
	)
	BUFIO2_inst 
	(
		.DIVCLK(out1),             // 1-bit output: Divided clock output
		.IOCLK(),               // 1-bit output: I/O output clock
		.SERDESSTROBE(), // 1-bit output: Output SERDES strobe (connect to ISERDES2/OSERDES2)
		.I(in1)                        // 1-bit input: Clock input (connect to IBUFG)
	);


endmodule
