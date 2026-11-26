//------------------------------------------------------------------------------ 
// Copyright (c) 2008 Xilinx(), Inc. 
// All Rights Reserved 
//------------------------------------------------------------------------------ 
//   ____  ____ 
//  /   /\/   / 
// /___/  \  /   Vendor: Xilinx 
// \   \   \/    Author: Reed P.Tidwell, Advanced Product Division, Xilinx, Inc.
//  \   \        Filename: $RCSfile: hd_audio_demux_top.v,v $
//  /   /        Date Last Modified:  $Date: 2008-03-11 13:47:09-06 $
// /___/   /\    Date Created: March 10, 2008
// \   \  /  \ 
//  \___\/\___\ 
// 
//
// Revision History: 
// $Log: hd_audio_demux_top.v,v $
// Revision 1.0  2008-03-11 13:47:09-06  reedt
// March 2008 release.
//
//------------------------------------------------------------------------------ 
// LIMITED WARRANTY AND DISCLAMER. These designs are provided to you "as is" or 
// as a template to make your own working designs. Xilinx and its licensors make 
// and you receive no warranties or conditions, express, implied, statutory or 
// otherwise, and Xilinx specifically disclaims any implied warranties of merch-
// antability, non-infringement, or fitness for a particular purpose. Xilinx 
// does not warrant that the functions contained in these designs will meet your 
// requirements, or that the operation of these designs will be uninterrupted or 
// error free, or that defects in the Designs will be corrected. Furthermore, 
// Xilinx does not warrant or make any representations regarding use or the 
// results of the use of the designs in terms of correctness, accuracy, 
// reliability, or otherwise. The designs are not covered by any other agreement 
// that you may have with Xilinx. 
//
// LIMITATION OF LIABILITY. In no event will Xilinx or its licensors be liable 
// for any damages, including without limitation direct, indirect, incidental, 
// special, reliance or consequential damages arising from the use or operation 
// of the designs or accompanying documentation, however caused and on any  
// theory of liability. This limitation will apply even if Xilinx has been  
// advised ofthe possibility of such damage. This limitation shall apply 
// not-withstanding the failure of the essential purpose of any limited remedies 
// herein.
//------------------------------------------------------------------------------ 
//
//  This is the top level wrapper module/entity for audio de-multiplexing on HD-SDI
//  
//------------------------------------------------------------------------------

`timescale 1 ps	/ 1ps

//Ali-Rem module hd_audio_demux_top (	
module hd_demux_xlx (	//Ali-Add
	input  wire				    vid_clk,			// input video clock
	input  wire				    rst,			    // async reset
	input  wire				    vid_ce,		       	// video clock enable
	input  wire  		        vid_samp_ce,     	// video sample rate clock enable
	input  wire [9:0]     		vid_y_in,		    // input video stream Y
	input  wire [9:0]     		vid_c_in,		    // input video stream Cb,Cr 
	input  wire [1:0]     		group_sel,       	// selects audio group to be de-muxed.
	input  wire           		ext_audio_pulse, 	// input audio pulse to replace clock phase
	input  wire           		clk_phase_en,    	// enable to create timing from clock phase 
													// 0 = ignore clock phase (take on audio_pulse)
													// 1 = use clock phase to create sample timing
    
	input  wire					audio_clk, //Ali-Add
	// audio sample data 
	output  wire          		audio_valid,   		// audio valid strobe
	output  wire [23:0]   		ch1_audio,	   		// chan 1 audio
	output  wire 			    ch1_z,			   	// chan 1 z flag
	output  wire			    ch1_c,			   	// chan 1 channel status data
	output  wire			    ch1_u,			   	// chan 1 user data
	output  wire			    ch1_v,			   	// chan 1 valid bit

	output  wire [23:0]			ch2_audio,	   		// chan 2 audio
	output  wire				ch2_c,			   	// chan 2 channel status data
	output  wire				ch2_u,			   	// chan 2 user data
	output  wire				ch2_v,			   	// chan 2 valid bit

	output  wire [23:0]			ch3_audio,	   		// chan 3 audio
	output  wire 			    ch3_z,			   	// chan 3 z flag
	output  wire				ch3_c,			   	// chan 3 channel status data
	output  wire				ch3_u,			   	// chan 3 user data
	output  wire				ch3_v,			   	// chan 3 valid bit

	output  wire [23:0]			ch4_audio,     		// chan 4 audio
	output  wire				ch4_c,			   	// chan 4 channel status data
	output  wire				ch4_u,			   	// chan 4 user data
	output  wire				ch4_v,		     	// chan 4 valid bit

	//  data from control packets
/* Ali-Rem Start
	output  wire [8:0]    		audio_frame,   		// audio frame number
	output  wire [2:0]    		audio_rate,    		// audio sample rate: 0 = 48 Khz, 1=44.1, 2 = 32
	output  wire          		asx,           		// synchronous flag 0 = sync audio, 1 = asynchronous
	output  wire [3:0]    		active_chan,   		// channel valid bits, denotes active channels
	output  wire [25:0]   		delay_1_2,     		// audio processing delay, pos: video leads
	output  wire          		delay_1_2_val, 		// processing delay valid for channels 1 & 2
	output  wire [25:0]   		delay_3_4,     		// audio proc. delay for channels 3 and 4
	output  wire          		delay_3_4_val,
// Ali-Rem End */  
	output wire 				group_pres,			//Ali-Add
// error flags
//Ali-Rem	output wire			        parity_err_y,     	// parity error flag
//Ali-Rem	output wire           		chksum_err_y,     	// checksum error flag
	output wire           		parity_err_c,     	// parity error flag
	output wire           		chksum_err_c      	// checksum error flag
 
  );
  
  hd_audio_demux_data hd_audio_demux_data(
    .vid_clk			     (vid_clk			    ),
    .rst			         (rst			        ),
    .vid_ce		         (vid_ce		      ),
    .vid_samp_ce       (vid_samp_ce     ),
    .vid_in 		       (vid_c_in 		    ),
    .group_sel         (group_sel       ),
    .ext_audio_pulse   (ext_audio_pulse ),
    .clk_phase_en      (clk_phase_en    ),                

    .audio_clk				(audio_clk), //Ali-Add
    .audio_valid     (audio_valid     ),
    .ch1_audio 	     (ch1_audio 	    ),
    .ch1_z 			     (ch1_z 			    ),
    .ch1_c 			     (ch1_c 			    ),
    .ch1_u 			     (ch1_u 			    ),
    .ch1_v 			     (ch1_v 			    ),

    .ch2_audio 	     (ch2_audio 	    ),
    .ch2_c 			     (ch2_c 			    ),
    .ch2_u 			     (ch2_u 			    ),
    .ch2_v 			     (ch2_v 			    ),

    .ch3_audio 	     (ch3_audio 	    ),
    .ch3_z 			     (ch3_z 			    ),
    .ch3_c 			     (ch3_c 			    ),
    .ch3_u 			     (ch3_u 			    ),
    .ch3_v 			     (ch3_v 			    ),

    .ch4_audio       (ch4_audio       ),
    .ch4_c 			     (ch4_c 			    ),
    .ch4_u 			     (ch4_u 			    ),
    .ch4_v 		       (ch4_v 		      ),

	.group_pres_out		(group_pres				), //Ali-Add

    .parity_err       (parity_err_c      ),
    .chksum_err       (chksum_err_c      )
  );

/* Ali-Rem Start
  hd_audio_demux_contr hd_audio_demux_contr(
    .vid_clk 			      (vid_clk 			  ),
    .rst 			          (rst 			      ),
    .vid_ce 		        (vid_ce 		    ),
    .vid_in 		        (vid_y_in 		    ),
    .group_sel          (group_sel      ),
    
    .audio_frame        (audio_frame    ),
    .audio_rate         (audio_rate     ),
    .asx                (asx            ),
    .active_chan        (active_chan    ),
    .delay_1_2          (delay_1_2      ),
    .delay_1_2_val      (delay_1_2_val  ),
    .delay_3_4          (delay_3_4      ),
    .delay_3_4_val      (delay_3_4_val  ),
  
    .parity_err         (parity_err_y     ),
    .chksum_err         (chksum_err_y     )
  );
// Ali-Rem End */

endmodule
