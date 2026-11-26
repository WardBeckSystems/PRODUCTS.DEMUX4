//
//
//    MCLK Sync 
//      
//     Written by: Thane Brown
//     Date      : Oct 26 2010
//

module mclkSync
  (
   input wire reset_n,
   input wire pclk,
   input wire ICS662_HDCLK,

   input wire sel0,
   input wire sel1,     
   
   output reg PLL1705_XT1,   //27MHZ synchronized to pclk
   output reg ICS662_REF_IN  //74.25MHz
   
   );     

   wire   pclk_2; // pclk / 2
   
   assign PLL1705_XT1   = (sel0)?pclk:ICS662_HDCLK;
   assign ICS662_REF_IN = (sel1)?pclk_2:pclk;

   always @(posedge pclk) begin   //
	 pclk_2 <= ~pclk_2;	 
   end
endmodule // i2s_clk_gen


