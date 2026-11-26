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
	input wire hd_sd,
	input wire hd_3g,     

	output wire PLL1705_XT1,   //27MHZ synchronized to pclk
	output wire ICS662_REF_IN  //74.25MHz
);     
	reg   pclk_2; // pclk / 2
	reg   pclk_2_sd;
	wire  sel_hd;
	
	assign sel_hd = hd_sd | hd_3g;
	assign PLL1705_XT1   = ICS662_HDCLK;
 	assign ICS662_REF_IN = (sel_hd)? pclk_2 : pclk;

	always @(posedge pclk or negedge reset_n) 
		if (reset_n == 0)
			pclk_2 <= 1'b0;
		else
			pclk_2 <= ~pclk_2;	 

endmodule // i2s_clk_gen


