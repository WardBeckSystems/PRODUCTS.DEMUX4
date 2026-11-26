//
//
//     Ingress Data path
//      
//     Written by: Thane Brown
//     Date      : June 13 2010
//

module IngressVideo
  (
   output wire [63:0] stupid,
   input wire         pclk ,
   input wire [9:0]   y_data_in ,
   input wire [9:0]   c_data_in ,
 
   input wire [5:0]   RECEIVER_STAT,
   input wire         RECEIVER_SMTPE_BYPASS, 
   input wire         RECEIVER_RC_BYP_N,
	       
   input wire         fpga_reset_n  ,         
   input wire         mclk          ,    //
   
   output reg [9:0]   video_data_out,
   output reg [9:0]   y_data_dec_HD,
   output reg [9:0]   c_data_dec_HD,	   
   
   output reg  [10:0] videoLineNum,  
   output reg         h_blank,  
   output reg         v_blank, 
   output reg [9:0]   audio_hanc_SD, 
   output reg         hanc_switch_SD, 
 
   output reg  [3:0]  group_det_hd, 
   
   output reg 	      i2s_sdi_mclk  ,
   output reg 	      i2s_sdi_sclk  ,
   output reg 	      i2s_sdi_lrclk ,
   
   output reg [23:0]  audio1 ,
   output reg [23:0]  audio2 ,
   output reg [23:0]  audio3 ,
   output reg [23:0]  audio4 , 
   output reg [23:0]  audio5 ,
   output reg [23:0]  audio6 ,
   output reg [23:0]  audio7 ,
   output reg [23:0]  audio8 ,
   output reg [23:0]  audio9 ,
   output reg [23:0]  audiox10,
   output reg [23:0]  audiox11,
   output reg [23:0]  audiox12,
   output reg [23:0]  audiox13,
   output reg [23:0]  audiox14, 
   output reg [23:0]  audiox15,
   output reg [23:0]  audiox16,
   
   output reg         fr24_lock,
   output reg         fr25_lock,
   output reg         fr30_lock,
   output reg         fr50_lock,
   output reg         fr60_lock,
   output reg         lock_1080,
   output reg         lock_720 ,
   
   output reg         h_switch_SD,
   output reg         horizontal ,
   output reg         PAL_lock   ,
  
   output reg         hanc_switch_HD,
   output reg         hblanking_HD  ,
   output reg [10:0]   video_line    ,
	output reg [10:0]   video_line_3g ,
   output reg         meta_flag     , 
   output reg [9:0]   video_line_SD ,
   output reg         c,
   output reg         z,
  
   output reg [31:0]  audioFormat,
	output reg [31:0]  chan_det_sd,
   output reg 		  eav_hd
   
   );
   
   wire        field;
   wire [9:0]  c_hanc_data;
   wire        eav;
 
  // wire [9:0]  video_line_SD;
   wire [9:0]  y_vanc_data;
   wire [9:0]  SD_hanc;
   
  

   wire        sdi_lock;
   wire        sd_lock;
   wire        hd_lock;
   wire        sd_hd;

   reg 	       vblanking_HD;
   //reg         horizontal;
   reg         vertical;
   

   //assign      stupid[24:0]=  audio1[24:0]; //plo changed
   assign      stupid[25]  =  horizontal;
   assign      stupid[26]  =  hblanking_HD;
   assign      stupid[27]  =  sd_hd;
   assign      stupid[28]  =  h_switch_SD;
   assign      stupid[29]  =  vblanking_HD;
   assign      stupid[30]  =  i2s_sdi_lrclk;
   //assign      stupid[31]  =  vertical;
   
   assign      i2s_sdi_mclk = mclk;
   assign      sd_hd        = RECEIVER_STAT[4];
   assign      videoLineNum[10:0] = (~RECEIVER_STAT[4]) ? video_line[10:0]:{1'b0,video_line_SD[9:0]};
   assign      h_blank            = (~RECEIVER_STAT[4]) ? hblanking_HD    :horizontal ;
   assign      v_blank            = (~RECEIVER_STAT[4]) ? vblanking_HD    :vertical   ;

	
	assign 		group_det_hd = (RECEIVER_STAT[4]) ? group_status_wire[3:0] : group_det_hd_wire[3:0];
   assign eav_hd = eav;
	/***********************************************************
	/ group_status_sd															/
	/ **********************************************************/
	reg [3:0] group_status_wire;
	
	group_status_sd group_status_sd_inst
	(
		.clk				(pclk),
		.group4_status (chan_det_sd_wire[12]),
		.group3_status (chan_det_sd_wire[8]),
		.group2_status (chan_det_sd_wire[4]),
		.group1_status (chan_det_sd_wire[0]),
		.group_status	(group_status_wire[3:0])
	);
	
	
	
	/***********************************************************/
   // vpid352_remover
   /***********************************************************/
   /*
	wire [9:0] y_data;
	wire [9:0] c_data;
	wire y_vpid_det;
	wire c_vpid_det;
	
	vpid352_remover vpid352_remover_inst
	(
		.clock				(pclk),
		.reset				(fpga_reset_n),
		.y_data_in			(y_data_in[9:0]),
		.c_data_in			(c_data_in[9:0]),
		//.y_data_out			(y_data[9:0]),
		//.c_data_out			(c_data[9:0]),
		.y_vpid_det			(y_vpid_det),
		.c_vpid_det			(c_vpid_det)
	);
	*/
	/***********************************************************/
   // lock59
   /***********************************************************/
   
	
   lock59 serdes_inst28
     (
      .lock59           (RECEIVER_STAT[3]),
      .rc_bypass59      (RECEIVER_SMTPE_BYPASS),  //is this right?
      .smpte_bypass59   (RECEIVER_RC_BYP_N),
      .sd_hd            (RECEIVER_STAT[4]),
      .lock             (sdi_lock),
      .SD_lock          (sd_lock),
      .HD_lock          (hd_lock)
      );

   /***********************************************************/
   // DECODERS
   /***********************************************************/
   hd274_296_decoder DECODERS1 
     (  
	.clock             (pclk              ), 
	.y_data_in         (y_data_in[9:0]    ),	
	.c_data_in         (c_data_in[9:0]    ),
      	
	.hd_lock           (hd_lock           ),
	.reset	           (fpga_reset_n      ),
      	
	.y_data_out        (y_data_dec_HD[9:0]),
	.c_data_out        (c_data_dec_HD[9:0]),
      	
	.video_line        (video_line[10:0]  ),
	.video_line_3g     (video_line_3g[10:0]  ),
       
	
	.horizontal        (hblanking_HD      ),
	.c_hanc_data       (c_hanc_data[9:0]  ),
	.hanc_switch       (hanc_switch_HD    ),
	.hanc_space        (hanc_space_HD     ),
	.vanc_space        (                  ),
	.vanc_meta_flag    (meta_flag         ), 
	.y_vanc_data       (y_vanc_data[9:0]  ),
	.vertical          (vblanking_HD      ), //(vertical          ),
	.field	           (	      ),
	.fr24_lock         (fr24_lock         ),
	.fr25_lock         (fr25_lock         ),
	.fr30_lock         (fr30_lock         ),
	.fr50_lock         (fr50_lock         ),
	.fr60_lock         (fr60_lock         ),
	.lock_1080         (lock_1080         ),
	.lock_720          (lock_720          ),
	.error1	           (error1	      ),
	.eav	           (eav	              ),
	.vanc_meta_detect  (vanc_meta_detect  ),
	.test_vector       (                  ),
	.line1	           (line1	      ),
	.sample_counter_out(                  ),
	.test1	           (test1	      ),
	.test2	           (                  ),
	.test3	           (                  )		
	);
   
   
   

   sd656_decoder DECODERS_inst18 
     (
      
      .clock             (pclk               ), 
      .video_data_in     (y_data_in[9:0]     ),	      
      .sd_lock           (sd_lock            ),
      .reset	         (fpga_reset_n       ),
      
      .video_data_out    (video_data_out[9:0]),
      .hanc_data_out     (SD_hanc[9:0]       ),
      .vanc_data_out     (                   ),
      .Video_line        (video_line_SD[9:0] ),
		.horizontal        (horizontal         ),
      .h_switch          (h_switch_SD           ),
      .vertical          (vertical           ),
      .field             (              ),
      .PAL_lock          (PAL_lock           ), 
      .NTSC_lock         (NTSC_lock          ), 
      .test1             (                   ),
      .test2             (                   ),
      .hanc_test         (                   )
      
      ); 

   
   /***********************************************************/
   // DEMUXERS
   /***********************************************************/

   wire [23:0] audio1sd;
   wire [23:0] audio2sd;
   wire [23:0] audio3sd;
   wire [23:0] audio4sd;
   wire [23:0] audio5sd;
   wire [23:0] audio6sd;
   wire [23:0] audio7sd;
   wire [23:0] audio8sd;
   wire [23:0] audio9sd;
   wire [23:0] audio10sd;
   wire [23:0] audio11sd;
   wire [23:0] audio12sd;
   wire [23:0] audio13sd;
   wire [23:0] audio14sd;
   wire [23:0] audio15sd;
   wire [23:0] audio16sd;
   
   reg [23:0] audio1hd;
   reg [23:0] audio2hd;
   reg [23:0] audio3hd;
   reg [23:0] audio4hd;
   reg [23:0] audio5hd;
   reg [23:0] audio6hd;
   reg [23:0] audio7hd;
   reg [23:0] audio8hd;
   reg [23:0] audio9hd;
   reg [23:0] audio10hd;
   reg [23:0] audio11hd;
   reg [23:0] audio12hd;
   reg [23:0] audio13hd;
   reg [23:0] audio14hd;
   reg [23:0] audio15hd;
   reg [23:0] audio16hd;    
 /****************************************************/ 
  
   reg [3:0] group_det_hd_wire;
	
   hd_demux hd_demux_inst 
     (
      //.stupid         (stupid[63:32]   ),
      .pclk           (pclk            ),
      .reset_n        (fpga_reset_n    ),
      .eav            (eav             ),
      .lrclk          (i2s_sdi_lrclk   ), 
      .hanc_data_c    (c_hanc_data[9:0]),
      
      .audio_1_         (audio1hd[23:0] ),  
      .audio_2_         (audio2hd[23:0] ), 
      .audio_3_         (audio3hd[23:0] ),
      .audio_4_         (audio4hd[23:0] ),
      .audio_5_         (audio5hd[23:0] ),
      .audio_6_         (audio6hd[23:0] ),
      .audio_7_         (audio7hd[23:0] ),
      .audio_8_         (audio8hd[23:0] ),
      .audio_9_         (audio9hd[23:0] ),
      .audio_10_        (audio10hd[23:0]),
      .audio_11_        (audio11hd[23:0]),
      .audio_12_        (audio12hd[23:0]),
      .audio_13_        (audio13hd[23:0]),
      .audio_14_        (audio14hd[23:0]),
      .audio_15_        (audio15hd[23:0]),
      .audio_16_        (audio16hd[23:0]),
      
      .group_det_hd   (group_det_hd_wire[3:0]) 
               
      );
 
 
 
 /****************************************************/     
   reg [32:0] chan_det_sd_wire;
	
	
	sd_demux sd_demux_inst
     (
      .pclk_in        (pclk           ), 
      .hanc_data      (SD_hanc[9:0]   ),
      .hanc_space     (h_switch_SD    ),
      .audio_clk      (i2s_sdi_lrclk  ),
      .sd_hd          (RECEIVER_STAT[4]),
      .reset_in       (fpga_reset_n   ),
      .sd_lock        (sd_lock        ),
      
      .audio1sd          (audio1sd[23:0] ),
      .audio2sd          (audio2sd[23:0] ),
      .audio3sd          (audio3sd[23:0] ),
      .audio4sd          (audio4sd[23:0] ),
      .audio5sd          (audio5sd[23:0] ),
      .audio6sd          (audio6sd[23:0] ),
      .audio7sd          (audio7sd[23:0] ),
      .audio8sd          (audio8sd[23:0] ),
      .audio9sd          (audio9sd[23:0] ),
      .audio10sd         (audio10sd[23:0]),
      .audio11sd         (audio11sd[23:0]),
      .audio12sd         (audio12sd[23:0]),
      .audio13sd         (audio13sd[23:0]),
      .audio14sd         (audio14sd[23:0]),
      .audio15sd         (audio15sd[23:0]),
      .audio16           (audio16sd[23:0]),
      
      .status         (chan_det_sd_wire[31:0]),
      .test1          (),
      .test2          (),
      .test3          (),
      .test4          ()
      );
   
   assign      audio1[23:0]  = (RECEIVER_STAT[4]) ? audio1sd[23:0]  : audio1hd[23:0]  ;
   assign      audio2[23:0]  = (RECEIVER_STAT[4]) ? audio2sd[23:0]  : audio2hd[23:0]  ;
   assign      audio3[23:0]  = (RECEIVER_STAT[4]) ? audio3sd[23:0]  : audio3hd[23:0]  ;
   assign      audio4[23:0]  = (RECEIVER_STAT[4]) ? audio4sd[23:0]  : audio4hd[23:0]  ;
   assign      audio5[23:0]  = (RECEIVER_STAT[4]) ? audio5sd[23:0]  : audio5hd[23:0]  ;
   assign      audio6[23:0]  = (RECEIVER_STAT[4]) ? audio6sd[23:0]  : audio6hd[23:0]  ;
   assign      audio7[23:0]  = (RECEIVER_STAT[4]) ? audio7sd[23:0]  : audio7hd[23:0]  ;
   assign      audio8[23:0]  = (RECEIVER_STAT[4]) ? audio8sd[23:0]  : audio8hd[23:0]  ;
   assign      audio9[23:0]  = (RECEIVER_STAT[4]) ? audio9sd[23:0]  : audio9hd[23:0]  ;
   assign      audiox10[23:0] = (RECEIVER_STAT[4]) ? audio10sd[23:0] : audio10hd[23:0] ;
   assign      audiox11[23:0] = (RECEIVER_STAT[4]) ? audio11sd[23:0] : audio11hd[23:0] ;
   assign      audiox12[23:0] = (RECEIVER_STAT[4]) ? audio12sd[23:0] : audio12hd[23:0] ;
   assign      audiox13[23:0] = (RECEIVER_STAT[4]) ? audio13sd[23:0] : audio13hd[23:0] ;
   assign      audiox14[23:0] = (RECEIVER_STAT[4]) ? audio14sd[23:0] : audio14hd[23:0] ;
   assign      audiox15[23:0] = (RECEIVER_STAT[4]) ? audio15sd[23:0] : audio15hd[23:0] ;
   assign      audiox16[23:0] = (RECEIVER_STAT[4]) ? audio16sd[23:0] : audio16hd[23:0] ;
   

   /****************************************************/
	// audio clock generator for audio status to micro 
	reg i2s_sdi_lrclk_audiostatus;
	
   i2s_clk_gen_cuz i2s_clk_gen_cuz_audiostatus_inst
      (
		.FS256X (mclk         ),
		.reset  (1'b1         ),
		.FSYNCH (i2s_sdi_lrclk_audiostatus),
		.SCLK   ( ),
		.C      (),  
		.U      (),  
		.Z      ()
      );

// audio clock generator for fpga project
i2s_clk_gen_cuz i2s_clk_gen_cuz_inst
  (
   .FS256X (mclk         ),
   .reset  (1'b1         ),
   .FSYNCH (i2s_sdi_lrclk),
   .SCLK   (i2s_sdi_sclk ),
   .C      (c),  
   .U      (u),  
   .Z      (z)
   );
  
   /***********************************************************/
   // DOLBY DETECTOR
   /***********************************************************/
  
 /****************************************************/   

non_audio_detector2 dolby79 
  (
   .inputa      (audio1[23:0]),
   .inputb      (audio2[23:0]),
   .lrclk       (i2s_sdi_lrclk_audiostatus),
   .status      (audioFormat[3:0])
   );
   
non_audio_detector2 dolby80
  (
   .inputa      (audio3[23:0]),
   .inputb      (audio4[23:0]),
   .lrclk       (i2s_sdi_lrclk_audiostatus),
   .status      (audioFormat[7:4])
   );
		
non_audio_detector2 dolby81
  (
   .inputa      (audio5[23:0]),
   .inputb      (audio6[23:0]),
   .lrclk       (i2s_sdi_lrclk_audiostatus),
   .status      (audioFormat[11:8])
   );
   
non_audio_detector2 dolby82
  (
   .inputa      (audio7[23:0]),
   .inputb      (audio8[23:0]),
   .lrclk       (i2s_sdi_lrclk_audiostatus),
   .status      (audioFormat[15:12])
   );

non_audio_detector2 dolby83
  (
   .inputa      (audio9[23:0]),
   .inputb      (audiox10[23:0]),
   .lrclk       (i2s_sdi_lrclk_audiostatus),
   .status      (audioFormat[19:16])
   );
   
non_audio_detector2 dolby84
  (
   .inputa      (audiox11[23:0]),
   .inputb      (audiox12[23:0]),
   .lrclk       (i2s_sdi_lrclk_audiostatus),
   .status      (audioFormat[23:20])
   );
		
non_audio_detector2 dolby85
  (
   .inputa      (audiox13[23:0]),
   .inputb      (audiox14[23:0]),
   .lrclk       (i2s_sdi_lrclk_audiostatus),
   .status      (audioFormat[27:24])
   );
   
non_audio_detector2 dolby86
  (
   .inputa      (audiox15[23:0]),
   .inputb      (audiox16[23:0]),
   .lrclk       (i2s_sdi_lrclk_audiostatus),
   .status      (audioFormat[31:28])
   );   
		 
endmodule // m6205c
