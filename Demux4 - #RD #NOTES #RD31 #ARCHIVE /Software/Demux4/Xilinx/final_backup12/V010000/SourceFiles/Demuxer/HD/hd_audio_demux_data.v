//------------------------------------------------------------------------------ 
// Copyright (c) 2008 Xilinx(), Inc. 
// All Rights Reserved 
//------------------------------------------------------------------------------ 
//   ____  ____ 
//  /   /\/   / 
// /___/  \  /   Vendor: Xilinx 
// \   \   \/    Author: Reed P.Tidwell, Advanced Product Division, Xilinx, Inc.
//  \   \        Filename: $RCSfile: hd_audio_demux_data.v,v $
//  /   /        Date Last Modified:  $Date: 2008-03-11 13:47:49-06 $
// /___/   /\    Date Created: March 10,2008
// \   \  /  \ 
//  \___\/\___\ 
// 
//
// Revision History: 
// $Log: hd_audio_demux_data.v,v $
// Revision 1.0  2008-03-11 13:47:49-06  reedt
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
//  This is the module/entity for de-multiplexing audio data packets from HD-SDI
//  
//------------------------------------------------------------------------------

`timescale 1 ps	/ 1ps

module hd_audio_demux_data (	
	input  wire				    vid_clk,			   // input video clock
	input  wire				    rst,			       // async reset
	input  wire				    vid_ce,		       // video clock enable
  input  wire           vid_samp_ce,     // video sample rate clock enable
	input  wire [9:0]     vid_in,		     // input video stream  
  input  wire [1:0]     group_sel,       // selects audio group to be de-muxed.
  input  wire           ext_audio_pulse, // input audio pulse to replace clock phase
  input  wire           clk_phase_en,    // enable to create timing from clock phase 
                                         // 0 = ignore clock phase (take on audio_pulse)
                                         // 1 = use clock phase to create sample timing
  
	input   wire			audio_clk, //Ali-Add
// audio sample data 
  output  wire          audio_valid,   // audio valid strobe
	output  wire [23:0]   ch1_audio,	   // chan 1 audio
	output  wire 			    ch1_z,			   // chan 1 z flag
	output  wire			    ch1_c,			   // chan 1 channel status data
	output  wire			    ch1_u,			   // chan 1 user data
	output  wire			    ch1_v,			   // chan 1 valid bit

	output  wire [23:0]		ch2_audio,	   // chan 2 audio
	output  wire				  ch2_c,			   // chan 2 channel status data
	output  wire				  ch2_u,			   // chan 2 user data
	output  wire				  ch2_v,			   // chan 2 valid bit

	output  wire [23:0]		ch3_audio,	   // chan 3 audio
	output  wire 			    ch3_z,			   // chan 3 z flag
	output  wire				  ch3_c,			   // chan 3 channel status data
	output  wire				  ch3_u,			   // chan 3 user data
	output  wire				  ch3_v,			   // chan 3 valid bit

	output  wire [23:0]		ch4_audio,     // chan 4 audio
	output  wire				  ch4_c,			   // chan 4 channel status data
	output  wire				  ch4_u,			   // chan 4 user data
	output  wire				  ch4_v,		     // chan 4 valid bit

	output  wire		 group_pres_out, //Ali-Add
// error flags
  output wire           parity_err,     // parity error flag
  output wire           chksum_err      // checksum error flag
 
  );
  
  // audio_detect signals
  wire              valid_d_pkt;
  wire [3:0]        fifo_wren;
  wire [3:0]        aud_group;  
  wire [5:0]        udw_num;  
  wire [10:0]       line_num; 
  
  wire              c_p_fifo_rden;
  wire              ch1_fifo_rden;
  wire              ch2_fifo_rden;
  wire              ch3_fifo_rden;
  wire              ch4_fifo_rden;
  
  wire              eav;
  wire              sav;
  
// audio FIFO signals     
  wire             wr_en_c_p;
  wire   [27:0]    af_din_c_p;
  wire   [27:0]    af_din_1;
  wire   [27:0]    af_din_2;
  wire   [27:0]    af_din_3;
  wire   [27:0]    af_din_4;
  wire   [27:0]    af_dout_c_p;
  wire   [27:0]    af_dout_1;  
  wire   [27:0]    af_dout_2;  
  wire   [27:0]    af_dout_3;  
  wire   [27:0]    af_dout_4; 
   
  wire             af_empty;   
  wire             af_underflow;
  wire             af_full;
  wire             af_overflow;
  wire   [3:0]     af_level; 
  
  //muxed signals for group select
  reg               group_en;
  reg               group_wren;
  
  assign ch1_audio = af_dout_1[23:0];
  assign ch1_z		 = af_dout_1[27];
  assign ch1_c		 = af_dout_1[26];
  assign ch1_u		 = af_dout_1[25];
  assign ch1_v		 = af_dout_1[24];
  
  assign ch2_audio = af_dout_2[23:0];
  assign ch2_c		 = af_dout_2[26];
  assign ch2_u		 = af_dout_2[25];
  assign ch2_v		 = af_dout_2[24];
                   
  assign ch3_audio = af_dout_3[23:0];
  assign ch3_z     = af_dout_3[27];
  assign ch3_c		 = af_dout_3[26];
  assign ch3_u		 = af_dout_3[25];
  assign ch3_v		 = af_dout_3[24];
  
  assign ch4_audio = af_dout_4[23:0];
  assign ch4_c		 = af_dout_4[26];
  assign ch4_u		 = af_dout_4[25];
  assign ch4_v		 = af_dout_4[24];
  
  always @ * begin
    case (group_sel)
      0: begin
        group_en = aud_group[0];
        group_wren = fifo_wren[0];
      end
      1: begin 
        group_en = aud_group[1];
        group_wren = fifo_wren[1];
      end
      2: begin
        group_en = aud_group[2];
        group_wren = fifo_wren[2];
      end
      3: begin
        group_en = aud_group[3];
        group_wren = fifo_wren[3];
      end
      default: begin
       group_en = aud_group[0];
       group_wren = fifo_wren[0];
      end
    endcase
  end
   
  audio_det audio_det(
    .clk           (vid_clk),
    .rst           (rst    ),
    .ce            (vid_ce ),
    .vid_in        (vid_in),
                    
    .eav           (eav),
    .sav           (sav),
    .valid_d_pkt   (valid_d_pkt),
    .valid_c_pkt   (),
    .fifo_wren     (fifo_wren),
    .aud_group     (aud_group),
    .udw_num       (udw_num ),
    .line_num      (line_num),
    .parity_err    (parity_err),
    .chksum_err    (chksum_err)
  );
  
  data_extr data_extr(
    .clk            (vid_clk),
    .rst            (rst    ),
    .ce             (vid_ce ),
    .group_en       (group_en),
    .line_num       (line_num),
    .eav            (eav),
    .valid_d_pkt    (valid_d_pkt),
    .valid_c_pkt    (1'b0),
    .udw_num        (udw_num ),
    .vid_in         (vid_in),

    .extr_c_p       (af_din_c_p),
    .extr_1         (af_din_1),
    .extr_2         (af_din_2),
    .extr_3         (af_din_3),
    .extr_4         (af_din_4),

    .audio_frame    (),
    .audio_rate     (),
    .asx            (),
    .active_chan    (),
    .delay_1_2      (),
    .delay_1_2_val  (),
    .delay_3_4      (),
    .delay_3_4_val  ()
  );
  
  aud_fifos aud_fifos(
    .wr_clk        (vid_clk   ),
    .rd_clk        (vid_clk   ),
    .rst           (rst       ),
    .sync_en       (1'b1      ),      // FIFOs are synchronous (single clock)
    .wr_ce         (vid_ce    ),
    .rd_ce         (vid_ce    ),      
    .aud_valid     (group_wren),
    .wr_en_c_p     (group_wren),
    .rd_en_c_p     (audio_valid),
    .rd_en_1       (audio_valid),
    .rd_en_2       (audio_valid),
    .rd_en_3       (audio_valid),
    .rd_en_4       (audio_valid),
    .din_c_p       (af_din_c_p ),
    .din_1         (af_din_1   ),
    .din_2         (af_din_2   ),
    .din_3         (af_din_3   ),
    .din_4         (af_din_4   ),
    
    .dout_c_p      (af_dout_c_p),
    .dout_1        (af_dout_1  ),
    .dout_2        (af_dout_2  ),
    .dout_3        (af_dout_3  ),
    .dout_4        (af_dout_4  ),
    .empty         (af_empty   ),
    .underflow     (af_underflow),
    .full          (af_full    ),
    .overflow      (af_overflow),
    .level         (af_level   )
  );
  
  demux_tim demux_tim(
    .clk             (vid_clk    ),
    .rst             (rst        ),
    .ce              (vid_ce     ),
    .vid_samp_ce     (vid_samp_ce),  // clock phase is based on video sample rate.
    .fifo_c_p        (af_dout_c_p),
    .fifo_full       (af_full    ),
    .fifo_empty      (af_empty   ),
    .fifo_level      (af_level   ),
    .line_num        (line_num   ),
    .ext_audio_pulse (ext_audio_pulse),
    .clk_phase_en    (clk_phase_en),        
  
    .audio_valid     (audio_valid)
  );

//Ali-Add Start
//This part is to make proper group present and channel valid signals

	(* equivalent_register_removal = "no" *)
	(* KEEP = "TRUE" *)
	reg [15:0] 		detect_count;

	wire			group_pres;
    wire 			load_pres_reg;
	wire			set_pres_sr;
    wire			reset_pres_sr;
	
	(* equivalent_register_removal = "no" *)
	(* KEEP = "TRUE" *)
	reg				group_pres_reg;
	
	always @(posedge audio_clk)
	    detect_count <= detect_count + 16'd1;

    assign load_pres_reg = (detect_count == 16'hFFFE);
	assign set_pres_sr   = valid_d_pkt & group_en;
	assign reset_pres_sr = (detect_count == 16'h0000); 
	
    LDCE GROUP_PRES_SR 
	(
        .Q(group_pres),			// Data output
		.CLR(reset_pres_sr),	// Asynchronous clear/reset input
		.D(1'b1),      			// Data input
		.G(set_pres_sr),      	// Gate input
		.GE(1'b1)     			// Gate enable input
    );

	always @(posedge audio_clk)
	    if (load_pres_reg)
		    group_pres_reg <= group_pres;

	assign group_pres_out = group_pres_reg;	

//Ali-Add End

endmodule
