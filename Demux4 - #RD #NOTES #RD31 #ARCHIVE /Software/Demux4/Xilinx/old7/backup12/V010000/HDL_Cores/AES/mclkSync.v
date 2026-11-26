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
	input wire pclk_hd,
	input wire pclk_sd,
	input wire ICS662_HDCLK,

	input wire hd_sd,
	input wire hd_3g,     

	output wire PLL1705_XT1,   //27MHZ synchronized to pclk
	output wire ICS662_REF_IN  //74.25MHz
);     
	reg   pclk_2; // pclk / 2
	wire clk_sel;
	
	assign clk_sel = hd_sd | hd_3g;
	assign PLL1705_XT1   = ICS662_HDCLK;
	assign ICS662_REF_IN = (clk_sel)? pclk_2 : pclk_hd;

	always @(posedge pclk_hd or negedge reset_n) 
	begin  
		if (reset_n == 0)
		begin
			pclk_2 <= 1'b0;
		end
		else
		begin
			pclk_2 <= ~pclk_2;	 
		end	
	end
endmodule // i2s_clk_gen


