`timescale 1ns / 1ps

module sd_demux_top
(
	input  wire [9:0]	DATA,
	input  wire 		ENABLE,
	input  wire [1:0] 	GROUP1_SEL,
	input  wire [1:0] 	GROUP2_SEL,
	input  wire 		LRCLK,
	input  wire			AUD_CLK,
	input  wire 		PCLK,
	input  wire 		PCLK_EN,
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

	wire ADF;
	wire SAV;
	wire [23:0] AUDIO;
	wire AUDIO_READY;
	wire CH1_WR_EN;
	wire CH2_WR_EN;
	wire CH3_WR_EN;
	wire CH4_WR_EN;
	wire CH5_WR_EN;
	wire CH6_WR_EN;
	wire CH7_WR_EN;
	wire CH8_WR_EN;
	wire CURRENT_CHAN;
	wire [1:0] CURRENT_GROUP;
	wire CURRENT_PAIR;
	wire [7:0] PAIR_EN;
	wire RESET;
    wire PCLK_OUT_EN;
	
	assign RESET = RESET1 | RESET2 | ~ENABLE;
	
	aud_fifo  CH1_FIFO 
    (
		.din(AUDIO[23:0]), 
		.rd_clk(AUD_CLK), 
		.rd_en(LRCLK), 
		.rst(RESET), 
		.wr_clk(PCLK), 
		.wr_en(CH1_WR_EN), 
		.dout(CH1_AUDIO[23:0]), 
		.empty(), 
		.full()
	 );
	
	aud_fifo  CH2_FIFO 
	(
		.din(AUDIO[23:0]), 
		.rd_clk(AUD_CLK), 
		.rd_en(LRCLK), 
		.rst(RESET), 
		.wr_clk(PCLK), 
		.wr_en(CH2_WR_EN), 
		.dout(CH2_AUDIO[23:0]), 
		.empty(), 
		.full()
	);
	
	aud_fifo  CH3_FIFO 
	(
		.din(AUDIO[23:0]), 
		.rd_clk(AUD_CLK), 
		.rd_en(LRCLK), 
		.rst(RESET), 
		.wr_clk(PCLK), 
		.wr_en(CH3_WR_EN), 
		.dout(CH3_AUDIO[23:0]), 
		.empty(), 
		.full()
	);
	
	aud_fifo  CH4_FIFO 
	(
		.din(AUDIO[23:0]), 
		.rd_clk(AUD_CLK), 
		.rd_en(LRCLK), 
		.rst(RESET), 
		.wr_clk(PCLK), 
		.wr_en(CH4_WR_EN), 
		.dout(CH4_AUDIO[23:0]), 
		.empty(), 
		.full()
	);
	
	aud_fifo  CH5_FIFO 
    (
		.din(AUDIO[23:0]), 
		.rd_clk(AUD_CLK), 
		.rd_en(LRCLK), 
		.rst(RESET), 
		.wr_clk(PCLK), 
		.wr_en(CH5_WR_EN), 
		.dout(CH5_AUDIO[23:0]), 
		.empty(), 
		.full()
	 );
	
	aud_fifo  CH6_FIFO 
	(
		.din(AUDIO[23:0]), 
		.rd_clk(AUD_CLK), 
		.rd_en(LRCLK), 
		.rst(RESET), 
		.wr_clk(PCLK), 
		.wr_en(CH6_WR_EN), 
		.dout(CH6_AUDIO[23:0]), 
		.empty(), 
		.full()
	);
	
	aud_fifo  CH7_FIFO 
	(
		.din(AUDIO[23:0]), 
		.rd_clk(AUD_CLK), 
		.rd_en(LRCLK), 
		.rst(RESET), 
		.wr_clk(PCLK), 
		.wr_en(CH7_WR_EN), 
		.dout(CH7_AUDIO[23:0]), 
		.empty(), 
		.full()
	);
	
	aud_fifo  CH8_FIFO 
	(
		.din(AUDIO[23:0]), 
		.rd_clk(AUD_CLK), 
		.rd_en(LRCLK), 
		.rst(RESET), 
		.wr_clk(PCLK), 
		.wr_en(CH8_WR_EN), 
		.dout(CH8_AUDIO[23:0]), 
		.empty(), 
		.full()
	);
	
    sd_aes_demux_1  DMX 
	(
		.adf(ADF), 
		.chpair_demux_en(PAIR_EN[7:0]), 
		.clk(PCLK), 
		.clr_present(1'b0), 
		.del_groups(4'b0000), 
		.din(DATA[9:0]), 
		.ignore_cs_errs(1'b1), 
		.in_ce(PCLK_EN), 
		.output_ack(1'b1), 
		.out_ce(PCLK_EN), 
		.rst(RESET), 
		.sav(SAV), 
		.audio(AUDIO[23:0]), 
		.audio_group(CURRENT_GROUP[1:0]), 
		.audio_is_24b(), 
		.c(), 
		.chan(CURRENT_CHAN), 
		.channel_pair(CURRENT_PAIR), 
		.ctrl_pkt_data(), 
		.ctrl_pkt_group(), 
		.ctrl_pkt_strobe(), 
		.ctrl_pkt_word(), 
		.dbn(), 
		.drop_pkt_code(), 
		.drop_pkt_err(), 
		.output_ready(AUDIO_READY), 
		.parity_err(), 
		.pkt_cs_err(), 
		.pkt_start(), 
		.present(), 
		.sf(), 
		.u(), 
		.v(), 
		.video_out(), 
		.z()
	);
   
    sd_group_sel  FIFO_WR_EN_GEN 
	(
		.audio_ready(AUDIO_READY), 
		.pair_in(CURRENT_PAIR), 
		.channel_in(CURRENT_CHAN), 
		.rst(RESET),
		.clk(PCLK),
		.group1_sel(GROUP1_SEL[1:0]), 
		.group2_sel(GROUP2_SEL[1:0]), 
		.group_in(CURRENT_GROUP[1:0]), 
		.ce_in(PCLK_EN), 

		.ce_out(PCLK_OUT_EN),
		.ch1_en(CH1_WR_EN), 
		.ch2_en(CH2_WR_EN), 
		.ch3_en(CH3_WR_EN), 
		.ch4_en(CH4_WR_EN), 
		.ch5_en(CH5_WR_EN), 
		.ch6_en(CH6_WR_EN), 
		.ch7_en(CH7_WR_EN), 
		.ch8_en(CH8_WR_EN), 
		.pair_en(PAIR_EN[7:0])
	);
   
    sd_aes_trs_adf_detect  TRS_ADF_GEN 
	(
		.ce(PCLK_EN), 
		.clk(PCLK), 
		.din(DATA[9:2]), 
		.rst(RESET), 
		.adf(ADF), 
		.eav(), 
		.sav(SAV)
	);
   
endmodule
