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

	output wire PLL1705_XT1,   //27MHZ synchronized to pclk
	output wire ICS662_REF_IN  //74.25MHz
);     
	
	assign PLL1705_XT1   = lock_sd ? pclk : ICS662_HDCLK;
	assign ICS662_REF_IN = pclk;

endmodule // i2s_clk_gen


