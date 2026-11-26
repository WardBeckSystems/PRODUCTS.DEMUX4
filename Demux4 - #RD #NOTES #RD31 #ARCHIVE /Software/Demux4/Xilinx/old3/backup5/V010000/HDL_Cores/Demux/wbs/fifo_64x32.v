//------------------------------------------------------------------------------ 
// Copyright (c) 2007 Xilinx, Inc. 
// All Rights Reserved 
//------------------------------------------------------------------------------ 
//   ____  ____ 
//  /   /\/   / 
// /___/  \  /   Vendor: Xilinx 
// \   \   \/    Author: Reed P.Tidwell, Advanced Product Division, Xilinx, Inc.
//  \   \        Filename: $RCSfile: fifo_28x16.v,v $
//  /   /        Date Last Modified:  $Date: 2007-10-25 15:27:45-06 $
// /___/   /\    Date Created: May 25, 2007
// \   \  /  \ 
//  \___\/\___\ 
// 
//
// Revision History: 
// $Log: fifo_28x16.v,v $
// Revision 1.5  2007-10-25 15:27:45-06  reedt
// Initial release.
//
//
//------------------------------------------------------------------------------ 
//
// LIMITED WARRANTY AND DISCLAMER. These designs are provided to you "as is" or 
// as a template to make your own working designs exclusively with Xilinx
// products. Xilinx and its licensors make and you receive no warranties or 
// conditions, express, implied, statutory or otherwise, and Xilinx specifically
// disclaims any implied warranties of merchantability, non-infringement, or 
// fitness for a particular purpose. Xilinx does not warrant that the functions
// contained in these designs will meet your requirements, or that the operation
// of these designs will be uninterrupted or error free, or that defects in the 
// Designs will be corrected. Furthermore, Xilinx does not warrant or make any 
// representations regarding use or the results of the use of the designs in 
// terms of correctness, accuracy, reliability, or otherwise. The designs are 
// not covered by any other agreement that you may have with Xilinx. 
//
// LIMITATION OF LIABILITY. In no event will Xilinx or its licensors be liable 
// for any damages, including without limitation direct, indirect, incidental, 
// special, reliance or consequential damages arising from the use or operation 
// of the designs or accompanying documentation, however caused and on any 
// theory of liability. This limitation will apply even if Xilinx has been 
// advised of the possibility of such damage. This limitation shall apply 
// not-withstanding the failure of the essential purpose of any limited 
// remedies herein.
//------------------------------------------------------------------------------ 
//
//  This module infers a 28 x 16 Distributed RAM and uses it in a FIFO.
//  This is an asynchronous FIFO and is designed to be used in systems where 
//  where neither reading, nor writing is done in bursts.  Therefore, the 
//  updating of the flags and levels is not instantaneous.  They are however, 
//  synchronized between domains for glitch-free operation.
//
//------------------------------------------------------------------------------

`timescale 1 ps	/ 1ps

module fifo_64x32(	
  wr_clk,			
  rd_clk,     
  rst,
  sync_en,
  wr_ce, 
  rd_ce,       
  wr_en,      
  rd_en,      
  din, 
  
  dout,
  empty,
  underflow,
  full,
  overflow,
  level        
);             

  parameter RAM_WIDTH =64;
  parameter RAM_ADDR_BITS = 5;
   
	input  				    wr_clk;			 // write clock
  input             rd_clk;      // read clock 
  input             rst;         // async_reset
  input             sync_en;     // enables synchronous operation (if wr_clk = rd_clk)
  input             wr_ce;       // write clock enable
  input             rd_ce;       // read clock enable
  input             wr_en;       // write enable
  input             rd_en;       // read enable
  input [RAM_WIDTH-1:0] din;     // data_in
  
  output            dout;
  output            empty;
  output            underflow;
  output            full;
  output            overflow;
  output            level;         
 

   reg [RAM_WIDTH-1:0] fifo_ram [(2**RAM_ADDR_BITS)-1:0];    // RAM storage

   wire [RAM_WIDTH-1:0] ram_out;                             // RAM output

   reg [RAM_ADDR_BITS+1:0] rd_ptr, wr_ptr, last_wr;          // FIFO Pointers
   wire [RAM_ADDR_BITS-1:0] rd_addr, wr_addr;                // ram_addresses
   reg [RAM_ADDR_BITS+1:0]rd_ptr_wr_dom_1, rd_ptr_wr_dom_2;  // synchronizing regs
   reg [RAM_ADDR_BITS+1:0]last_wr_rd_dom_1, last_wr_rd_dom_2;// synchronizing regs
   reg [1:0] rd_rev_wr_dom, wr_rev;                          // revolution counters
  
   reg  [RAM_WIDTH-1:0] dout;                                // output data
   wire [RAM_ADDR_BITS-1:0] level;
   wire                      empty;
   reg                       underflow;
   reg                       full;
   reg                       overflow;

   reg [RAM_ADDR_BITS+1:0] ptr_diff_rd_dom; 
   wire                      sync_empty;  // 2 versions of empty flag depending on
   reg                       async_empty; // if FIFO is in synchronous mode or not
//                                                         
// infer RAM
//   
   always @(posedge wr_clk)
      if (wr_en & wr_ce)
         fifo_ram[wr_addr] <= din;

   assign ram_out = fifo_ram[rd_addr];  

// 
// pointers and flags
//
   // parse pointers into addresses and revolutuion numbers 
   assign wr_addr = wr_ptr[RAM_ADDR_BITS-1:0];    
   assign rd_addr = rd_ptr[RAM_ADDR_BITS-1:0];
   assign sync_empty = rd_ptr == last_wr;  
   assign empty = sync_en? sync_empty : async_empty;
   // create revolution numbers as GRAY codes
   // revolution numbers are used in the write-clock  domain only
   always @ * begin
     case (rd_ptr_wr_dom_2[RAM_ADDR_BITS+1: RAM_ADDR_BITS]) 
       0: rd_rev_wr_dom = 2'b00;  // rev is a Gray code
       1: rd_rev_wr_dom = 2'b01;
       2: rd_rev_wr_dom = 2'b11;
       default: rd_rev_wr_dom = 2'b10;
     endcase
     
     case (wr_ptr[RAM_ADDR_BITS+1: RAM_ADDR_BITS])
       0: wr_rev = 2'b00;  // rev is a Gray code
       1: wr_rev = 2'b01;
       2: wr_rev = 2'b11;
       default: wr_rev = 2'b10;
     endcase
   end 
   
// Create and synchronize flags
   assign level = ptr_diff_rd_dom[RAM_ADDR_BITS-1:0];

//   
//  Move pointers
//
   // Write-clock domain   
   always @ (posedge wr_clk) begin
     if (wr_ce) begin
       if (wr_en) begin
         wr_ptr <= wr_ptr+1;
         last_wr <= wr_ptr;
       end  
       rd_ptr_wr_dom_1 <= rd_ptr;
       rd_ptr_wr_dom_2 <= rd_ptr_wr_dom_1;
      
       // if revs are different and addresses match, it is full
       full <=  wr_rev != rd_rev_wr_dom && wr_addr == rd_ptr_wr_dom_2[RAM_ADDR_BITS-1:0];
       overflow<= wr_rev[1] != rd_rev_wr_dom[1] & wr_rev[0] != rd_rev_wr_dom[0];
     end // if (wr_ce)
   end
   
   // Read-clock domain
   always @ (posedge rd_clk) begin
     if (rd_ce) begin
       dout <= ram_out;
       if (rd_en && !(sync_en & sync_empty) ) // if in sync mode, dont move if empty
         rd_ptr <= rd_ptr + 1;
       // synchonize write pointer into read clock domain   
       last_wr_rd_dom_1 <= last_wr;
       last_wr_rd_dom_2 <= last_wr_rd_dom_1;
      
       ptr_diff_rd_dom <= last_wr_rd_dom_2- rd_ptr;
       // if pointers (revs and addresses) match, it is empty
       async_empty <= rd_ptr == last_wr_rd_dom_2;  
       // if the pointer subtract is negative, there is an underflow
       underflow <= ptr_diff_rd_dom[RAM_ADDR_BITS+1];    
     end // if (rd_ce)
   end    
					
endmodule
