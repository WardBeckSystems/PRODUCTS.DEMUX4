
`timescale 1 ps / 1ps

module aes_tx_clkdiv 
(
	input  wire             clk,        // input clock
    output wire             ce_bp,      // bi-phase symbol rate ce
    output wire             ce_bit,     // bit rate ce
    output wire             ce_word,	// sample rate word ce
	output wire 			frame0
);   

	(* equivalent_register_removal = "no" *)
	(* KEEP = "TRUE" *)
	reg [16:0] tx_clken_gen = 17'd0; // 17-bit counter

	(* equivalent_register_removal = "no" *)
	(* KEEP = "TRUE" *)
	reg ce_bp_int = 1'b0;

	(* equivalent_register_removal = "no" *)
	(* KEEP = "TRUE" *)
	reg ce_bit_int = 1'b0;

	(* equivalent_register_removal = "no" *)
	(* KEEP = "TRUE" *)
	reg ce_word_int = 1'b0;

	(* equivalent_register_removal = "no" *)
	(* KEEP = "TRUE" *)
	reg frame0_int = 1'b0;

	wire tx_clk_gen_reset;
	
	assign tx_clk_gen_reset = (tx_clken_gen == 17'h17FFF); //191

	always @ (posedge clk)
		if (tx_clk_gen_reset)
			tx_clken_gen <= 17'd0;
		else
			tx_clken_gen <= tx_clken_gen + 17'd1;

		

	always @ (negedge clk)
		ce_bp_int <= &tx_clken_gen[1:0]; // asserted at 2X bit rate
		
	always @ (negedge clk)
		ce_bit_int <= &tx_clken_gen[2:0]; // asserted at bit rate

	always @ (negedge clk)
		ce_word_int <= &tx_clken_gen[8:0]; // asserted at sample rate
	
	always @ (negedge clk)
		frame0_int <= tx_clk_gen_reset;
		
	assign frame0 = frame0_int;	
	assign ce_bp = ce_bp_int; 
	assign ce_bit = ce_bit_int; 
	assign ce_word = ce_word_int;

endmodule
