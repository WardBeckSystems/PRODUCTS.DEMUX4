//
//
//    MCLK Sync 
//      
//     Written by: Thane Brown
//     Date      : Oct 26 2010
//	   Feb 5 2013: Modified by Ali

module mclkSync
(
	input wire reset,
	input wire pclk_sd,
	input wire pclk_hd,
	input wire ICS662_HDCLK,

	input wire lock_sd,
	input wire lock_3g,     

	output wire PLL1705_XT1,   //27MHZ synchronized to pclk
	output wire ICS662_REF_IN  //74.25MHz
);     
	reg   pclk_by_2_sd;
	reg	  pclk_by_2_hd; 
	
	wire  pclk_hd_sel;
	
	assign pclk_hd_sel = (lock_3g) ? pclk_by_2_hd : pclk_hd;
	assign PLL1705_XT1   = ICS662_HDCLK;
	assign ICS662_REF_IN = (lock_sd) ? pclk_by_2_sd : pclk_hd_sel;
//	assign ICS662_REF_IN = (lock_3g) ? pclk_by_2_hd : pclk_hd;

	always @(posedge pclk_sd or posedge reset) 
		if (reset)
			pclk_by_2_sd <= 1'b0;
		else
			pclk_by_2_sd <= ~pclk_by_2_sd;	 

	always @(posedge pclk_hd or posedge reset) 
		if (reset)
			pclk_by_2_hd <= 1'b0;
		else
			pclk_by_2_hd <= ~pclk_by_2_hd;	 

endmodule // i2s_clk_gen


