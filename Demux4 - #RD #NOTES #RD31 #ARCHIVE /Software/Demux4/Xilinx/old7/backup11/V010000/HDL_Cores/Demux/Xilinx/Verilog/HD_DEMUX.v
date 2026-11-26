`timescale 1ns / 1ps

module HD_DEMUX
(
	input  wire [9:0]	DATA_Y,
	input  wire [9:0]	DATA_C,
	input  wire 		ENABLE,
	input  wire [1:0] 	GROUP1_SEL,
	input  wire [1:0] 	GROUP2_SEL,
	input  wire 		LRCLK,
	input  wire 		PCLK,
	input  wire 		RESET1,
	input  wire 		RESET2,
	output wire [23:0] 	CH1_AUDIO,
	output wire [23:0] 	CH2_AUDIO,
	output wire [23:0] 	CH3_AUDIO,
	output wire [23:0] 	CH4_AUDIO,
	output wire [23:0] 	CH5_AUDIO,
	output wire [23:0] 	CH6_AUDIO,
	output wire [23:0] 	CH7_AUDIO,
	output wire [23:0] 	CH8_AUDIO
);

	wire RESET;
   
	assign RESET = RESET1 | RESET2;
	

	hd_demux_xlx GRP1_DMX 
	(
		.vid_clk(PCLK), 
		.rst(RESET), 
		.vid_ce(ENABLE), 
		.vid_samp_ce(ENABLE), 
		.vid_y_in(DATA_Y[9:0]), 
		.vid_c_in(DATA_C[9:0]), 
		.group_sel(GROUP1_SEL[1:0]), 
		.ext_audio_pulse(LRCLK), 
		.clk_phase_en(1'b0), 
		.audio_valid(), 
		.ch1_audio(CH1_AUDIO[23:0]), 
		.ch1_z(), 
		.ch1_c(), 
		.ch1_u(), 
		.ch1_v(), 
		.ch2_audio(CH2_AUDIO[23:0]), 
		.ch2_c(), 
		.ch2_u(), 
		.ch2_v(), 
		.ch3_audio(CH3_AUDIO[23:0]), 
		.ch3_z(), 
		.ch3_c(), 
		.ch3_u(), 
		.ch3_v(), 
		.ch4_audio(CH4_AUDIO[23:0]), 
		.ch4_c(), 
		.ch4_u(), 
		.ch4_v(), 
		.audio_frame(), 
		.audio_rate(), 
		.asx(), 
		.active_chan(), 
		.delay_1_2(), 
		.delay_1_2_val(), 
		.delay_3_4(), 
		.delay_3_4_val(), 
		.parity_err_y(), 
		.chksum_err_y(), 
		.parity_err_c(), 
		.chksum_err_c()
	);


	hd_demux_xlx GRP2_DMX 
	(
		.vid_clk(PCLK), 
		.rst(RESET), 
		.vid_ce(ENABLE), 
		.vid_samp_ce(ENABLE), 
		.vid_y_in(DATA_Y[9:0]), 
		.vid_c_in(DATA_C[9:0]), 
		.group_sel(GROUP2_SEL[1:0]), 
		.ext_audio_pulse(LRCLK), 
		.clk_phase_en(1'b0), 
		.audio_valid(), 
		.ch1_audio(CH5_AUDIO[23:0]), 
		.ch1_z(), 
		.ch1_c(), 
		.ch1_u(), 
		.ch1_v(), 
		.ch2_audio(CH6_AUDIO[23:0]), 
		.ch2_c(), 
		.ch2_u(), 
		.ch2_v(), 
		.ch3_audio(CH7_AUDIO[23:0]), 
		.ch3_z(), 
		.ch3_c(), 
		.ch3_u(), 
		.ch3_v(), 
		.ch4_audio(CH8_AUDIO[23:0]), 
		.ch4_c(), 
		.ch4_u(), 
		.ch4_v(), 
		.audio_frame(), 
		.audio_rate(), 
		.asx(), 
		.active_chan(), 
		.delay_1_2(), 
		.delay_1_2_val(), 
		.delay_3_4(), 
		.delay_3_4_val(), 
		.parity_err_y(), 
		.chksum_err_y(), 
		.parity_err_c(), 
		.chksum_err_c()
	);

endmodule
