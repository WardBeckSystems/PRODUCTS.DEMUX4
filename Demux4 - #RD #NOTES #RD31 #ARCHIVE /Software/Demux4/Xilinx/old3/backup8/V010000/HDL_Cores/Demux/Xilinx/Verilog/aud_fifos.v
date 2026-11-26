//------------------------------------------------------------------------------ 
// Copyright (c) 2007 Xilinx, Inc. 
// All Rights Reserved 
//------------------------------------------------------------------------------ 
//   ____  ____ 
//  /   /\/   / 
// /___/  \  /   Vendor: Xilinx 
// \   \   \/    Author: Reed P.Tidwell, Advanced Product Division, Xilinx, Inc.
//  \   \        Filename: $RCSfile: aud_fifos.v,v $
//  /   /        Date Last Modified:  $Date: 2007-10-25 15:27:43-06 $
// /___/   /\    Date Created: June 5, 2007
// \   \  /  \ 
//  \___\/\___\ 
// 
//
// Revision History: 
// $Log: aud_fifos.v,v $
// Revision 1.5  2007-10-25 15:27:43-06  reedt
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
//  This module instantiates the FIFOs for audio embedding.  The input is from the 
//  audio source or receivers.  The output goes to the data packet constructor.
//
//------------------------------------------------------------------------------

`timescale 1 ps	/ 1ps

module aud_fifos(	
  input             wr_clk,
  input             rd_clk,
  input             rst,
  input             sync_en,     // synchronous mode enable
  input             wr_ce,
  input             rd_ce,
  input             aud_valid,
  input             wr_en_c_p,   // write enable for clock phase
  input             rd_en_c_p,   //read enable for clock phase
  input             rd_en_1,     //read enable, channel 1
  input             rd_en_2,     //read enable, channel 2
  input             rd_en_3,     //read enable, channel 3
  input             rd_en_4,     //read enable, channel 4
  input  [27:0]     din_c_p,     // clock phase data input
  input  [27:0]     din_1,       // channel 1 data input
  input  [27:0]     din_2,       // channel 2 data input
  input  [27:0]     din_3,       // channel 3 data input
  input  [27:0]     din_4,       // channel 4 data input
  
  output [27:0]     dout_c_p,    // clock phase output data
  output [27:0]     dout_1,      // channel 1 data output
  output [27:0]     dout_2,      // channel 2 data output
  output [27:0]     dout_3,      // channel 3 data output
  output [27:0]     dout_4,      // channel 4 data output
  output            empty,       // fifo flags
  output            underflow,
  output            full,
  output            overflow,
  output [3:0]      level        // number of locations occupied
);
 
  wire            wr_en_aud;     // write enable for all audio channels
  
/* Ali-Rem Start
  sync_one_shot sync_one_shot(	
    .clk   (wr_clk),
    .rst   (rst),
    .ce    (wr_ce),
    .in1   (aud_valid),
    .out1  (wr_en_aud)
  );
// Ali-Rem End */

// Ali-Add Start
  sync_one_shot3 sync_one_shot(	
    .clk   (wr_clk),
    .rst   (rst),
    .in1   (aud_valid),
    .out1  (wr_en_aud)
  );
// Ali-Add End */
 // all clock phase infor is synchronized to the vid_clk (rd_clk)
	fifo_28x16 clk_phase_fifo(
    .wr_clk     (rd_clk   ),		
    .rd_clk     (rd_clk   ),   
    .rst        (rst      ),
    .sync_en    (sync_en  ),
    .wr_ce      (rd_ce),
    .rd_ce      (rd_ce),      
    .wr_en      (wr_en_c_p),    
    .rd_en      (rd_en_c_p),    
    .din        (din_c_p ),
    
    .dout       (dout_c_p ),
    .empty      (empty    ),
    .underflow  (underflow),
    .full       (full     ),
    .overflow   (overflow ),
    .level      (level    )
  );	
  			
/* Ali-Rem Start
	fifo_28x16 chan1_fifo(
    .wr_clk     (wr_clk   ),		
    .rd_clk     (rd_clk   ),   
    .rst        (rst      ),      
    .sync_en    (sync_en  ),
    .wr_ce      (wr_ce),
    .rd_ce      (rd_ce),      
    .wr_en      (wr_en_aud),    
    .rd_en      (rd_en_1  ),    
    .din        (din_1    ),      

    .dout       (dout_1   ),
    .empty      (),
    .underflow  (),
    .full       (),
    .overflow   (),
    .level      ()
  );	
// Ali-Rem End */

//Ali-Add Start
fifo_28x32 chan1_fifo (
  .rst(rst), // input rst
  .wr_clk(wr_clk), // input wr_clk
  .rd_clk(rd_clk), // input rd_clk
  .din(din_1), // input [27 : 0] din
  .wr_en(wr_en_aud), // input wr_en
  .rd_en(rd_en_1), // input rd_en
  .dout(dout_1), // output [27 : 0] dout
  .full(), // output full
  .empty() // output empty
);
//Ali-Add End  			

/* Ali-Rem Start
	fifo_28x16 chan2_fifo(
    .wr_clk     (wr_clk   ),		
    .rd_clk     (rd_clk   ),   
    .rst        (rst      ),      
    .sync_en    (sync_en  ),
    .wr_ce      (wr_ce    ),
    .rd_ce      (rd_ce    ),      
    .wr_en      (wr_en_aud),    
    .rd_en      (rd_en_2  ),    
    .din        (din_2    ),      

    .dout       (dout_2   ),
    .empty      (),
    .underflow  (),
    .full       (),
    .overflow   (),
    .level      ()
  );	
//Ali-Rem End */
  			
//Ali-Add Start
fifo_28x32 chan2_fifo (
  .rst(rst), // input rst
  .wr_clk(wr_clk), // input wr_clk
  .rd_clk(rd_clk), // input rd_clk
  .din(din_2), // input [27 : 0] din
  .wr_en(wr_en_aud), // input wr_en
  .rd_en(rd_en_2), // input rd_en
  .dout(dout_2), // output [27 : 0] dout
  .full(), // output full
  .empty() // output empty
);
//Ali-Add End  			

/* Ali-Rem Start
	fifo_28x16 chan3_fifo(
    .wr_clk     (wr_clk   ),		
    .rd_clk     (rd_clk   ),   
    .rst        (rst      ),      
    .sync_en    (sync_en  ),
    .wr_ce      (wr_ce    ),
    .rd_ce      (rd_ce    ),      
    .wr_en      (wr_en_aud),    
    .rd_en      (rd_en_3  ),    
    .din        (din_3    ),      

    .dout       (dout_3   ),
    .empty      (),
    .underflow  (),
    .full       (),
    .overflow   (),
    .level      ()
  );	
// Ali-Rem End */

//Ali-Add Start
fifo_28x32 chan3_fifo (
  .rst(rst), // input rst
  .wr_clk(wr_clk), // input wr_clk
  .rd_clk(rd_clk), // input rd_clk
  .din(din_3), // input [27 : 0] din
  .wr_en(wr_en_aud), // input wr_en
  .rd_en(rd_en_3), // input rd_en
  .dout(dout_3), // output [27 : 0] dout
  .full(), // output full
  .empty() // output empty
);
//Ali-Add End  			

/* Ali-Rem Start  			
	fifo_28x16 chan4_fifo(
    .wr_clk     (wr_clk   ),		
    .rd_clk     (rd_clk   ),   
    .rst        (rst      ),      
    .sync_en    (sync_en  ),
    .wr_ce      (wr_ce    ),
    .rd_ce      (rd_ce    ),      
    .wr_en      (wr_en_aud),    
    .rd_en      (rd_en_4  ),    
    .din        (din_4    ),      

    .dout       (dout_4   ),
    .empty      (),
    .underflow  (),
    .full       (),
    .overflow   (),
    .level      ()
  );	
// Ali-Rem End */  			

//Ali-Add Start
fifo_28x32 chan4_fifo (
  .rst(rst), // input rst
  .wr_clk(wr_clk), // input wr_clk
  .rd_clk(rd_clk), // input rd_clk
  .din(din_4), // input [27 : 0] din
  .wr_en(wr_en_aud), // input wr_en
  .rd_en(rd_en_4), // input rd_en
  .dout(dout_4), // output [27 : 0] dout
  .full(), // output full
  .empty() // output empty
);
//Ali-Add End  			

endmodule
