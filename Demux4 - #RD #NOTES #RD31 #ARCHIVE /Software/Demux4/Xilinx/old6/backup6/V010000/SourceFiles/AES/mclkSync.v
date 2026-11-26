//
//
//    MCLK Sync 
//      
//     Written by: Thane Brown
//     Date      : Oct 26 2010
//	   Feb 5 2013: Modified by Ali

module mclkSync
(
	input wire reset_n,
	input wire pclk,
	input wire ICS662_HDCLK,

	input wire lock_sd,
	input wire lock_3g,     

	output wire PLL1705_XT1,   //27MHZ synchronized to pclk
	output wire ICS662_REF_IN  //74.25MHz
);     
	reg   pclk_by_2; // pclk / 2
	reg	  pclk_by_4; 
	
	wire  clk_sel;
	
	assign clk_sel = lock_sd | lock_3g;
	assign PLL1705_XT1   = ICS662_HDCLK;
	assign ICS662_REF_IN = (clk_sel)? pclk_by_4 : pclk_by_2;

	always @(posedge pclk or negedge reset_n) 
		if (reset_n == 0)
			pclk_by_2 <= 1'b0;
		else
			pclk_by_2 <= ~pclk_by_2;	 

	always @(posedge pclk_by_2 or negedge reset_n) 
		if (reset_n == 0)
			pclk_by_4 <= 1'b0;
		else
			pclk_by_4 <= ~pclk_by_4;	 

endmodule // i2s_clk_gen


