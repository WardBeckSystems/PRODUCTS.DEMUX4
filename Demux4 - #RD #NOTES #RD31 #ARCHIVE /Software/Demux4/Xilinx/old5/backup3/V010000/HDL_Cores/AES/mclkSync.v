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
	//reg   pclk_2_sd; //Ali-Add
	
	assign PLL1705_XT1   = (hd_sd)? pclk_sd : ICS662_HDCLK;
 	assign ICS662_REF_IN = (hd_3g)? pclk_2 : pclk_hd;

//	assign PLL1705_XT1   = ICS662_HDCLK; //Ali-Add
//	assign ICS662_REF_IN = (hd_sd & pclk_2_sd) | (~hd_sd & hd_3g & pclk_2) | (~hd_sd & ~hd_3g & pclk_hd); //Ali-Add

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

/*
	always @(posedge pclk_sd or negedge reset_n) 
	begin  
		if (reset_n == 0)
		begin
			pclk_2_sd <= 1'b0;
		end
		else
		begin
			pclk_2_sd <= ~pclk_2_sd;	 
		end	
	end
*/
endmodule // i2s_clk_gen


