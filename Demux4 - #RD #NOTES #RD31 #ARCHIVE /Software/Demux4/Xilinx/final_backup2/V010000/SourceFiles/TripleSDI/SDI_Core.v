/*******************************************************************************
*     This file is owned and controlled by Xilinx and must be used solely      *
*     for design, simulation, implementation and creation of design files      *
*     limited to Xilinx devices or technologies. Use with non-Xilinx           *
*     devices or technologies is expressly prohibited and immediately          *
*     terminates your license.                                                 *
*                                                                              *
*     XILINX IS PROVIDING THIS DESIGN, CODE, OR INFORMATION "AS IS" SOLELY     *
*     FOR USE IN DEVELOPING PROGRAMS AND SOLUTIONS FOR XILINX DEVICES.  BY     *
*     PROVIDING THIS DESIGN, CODE, OR INFORMATION AS ONE POSSIBLE              *
*     IMPLEMENTATION OF THIS FEATURE, APPLICATION OR STANDARD, XILINX IS       *
*     MAKING NO REPRESENTATION THAT THIS IMPLEMENTATION IS FREE FROM ANY       *
*     CLAIMS OF INFRINGEMENT, AND YOU ARE RESPONSIBLE FOR OBTAINING ANY        *
*     RIGHTS YOU MAY REQUIRE FOR YOUR IMPLEMENTATION.  XILINX EXPRESSLY        *
*     DISCLAIMS ANY WARRANTY WHATSOEVER WITH RESPECT TO THE ADEQUACY OF THE    *
*     IMPLEMENTATION, INCLUDING BUT NOT LIMITED TO ANY WARRANTIES OR           *
*     REPRESENTATIONS THAT THIS IMPLEMENTATION IS FREE FROM CLAIMS OF          *
*     INFRINGEMENT, IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A    *
*     PARTICULAR PURPOSE.                                                      *
*                                                                              *
*     Xilinx products are not intended for use in life support appliances,     *
*     devices, or systems.  Use in such applications are expressly             *
*     prohibited.                                                              *
*                                                                              *
*     (c) Copyright 1995-2013 Xilinx, Inc.                                     *
*     All rights reserved.                                                     *
*******************************************************************************/

/*******************************************************************************
*     Generated from core with identifier:                                     *
*     xilinx.com:ip:v_triple_sdi_spartan_6:1.0                                 *
*                                                                              *
*     Triple-rate SDI RX/TX interface supporting SD-SDI, HD-SDI, and 3G-SDI    *
*******************************************************************************/
// Source Code Wrapper
// This file is provided to wrap around the source code (if appropriate)

module SDI_Core 
(
	transceiver_id,
	rxpipeclk,
	rx_rst,
	rx_frame_en,
	rx_mode_in,
	rx_mode_en,
	rx_mode,
	rx_mode_HD,
	rx_mode_SD,
	rx_mode_3G,
	rx_mode_locked,
	rx_bit_rate,
	rx_t_locked,
	rx_t_family,
	rx_t_rate,
	rx_t_scan,
	rx_level_b_3G,
	rx_ce_sd,
	rx_ce_sd_dmx, //Ali-Add
	rx_nsp,
	rx_line_a,
	rx_a_vpid,
	rx_a_vpid_valid,
	rx_b_vpid,
	rx_b_vpid_valid,
	rx_crc_err_a,
	rx_ds1a,
	rx_ds1a_sd_dmx, //Ali-Add
	rx_ds1a_hd_dmx, //Ali-Add
	rx_ds2a,
	rx_ds2a_hd_dmx, //Ali-Add
	rx_eav,
	rx_sav,
	rx_trs,
	rx_line_b,
	rx_dout_rdy_3G,
	rx_crc_err_b,
	rx_ds1b,
	rx_ds2b,
	rx_edh_errcnt_en,
	rx_edh_clr_errcnt,
	rx_edh_ap,
	rx_edh_ff,
	rx_edh_anc,
	rx_edh_ap_flags,
	rx_edh_ff_flags,
	rx_edh_anc_flags,
	rx_edh_packet_flags,
	rx_edh_errcnt,
	txpipeclk,
	tx_rst,
	tx_ce,
	tx_din_rdy,
	tx_mode0,
	tx_mode1,
	tx_bit_rate,
	tx_level_b_3G,
	tx_insert_crc,
	tx_insert_ln,
	tx_insert_edh,
	tx_insert_vpid,
	tx_overwrite_vpid,
	tx_video_a_y_in,
	tx_video_a_c_in,
	tx_video_b_y_in,
	tx_video_b_c_in,
	tx_line_a,
	tx_line_b,
	tx_vpid_byte1,
	tx_vpid_byte2,
	tx_vpid_byte3,
	tx_vpid_byte4a,
	tx_vpid_byte4b,
	tx_vpid_line_f1,
	tx_vpid_line_f2,
	tx_vpid_line_f2_en,
	tx_ds1a_out,
	tx_ds2a_out,
	tx_ds1b_out,
	tx_ds2b_out,
	tx_use_dsin,
	tx_ds1a_in,
	tx_ds2a_in,
	tx_ds1b_in,
	tx_ds2b_in,
	tx_ce_align_err,
	tx_slew,
	gtp_bufgtpclk,
	gtp_rxusrclk,
	gtp_rxusrclk2,
	gtp_rxusrclk2_out, //Ali-Add
	gtp_txusrclk,
	gtp_txusrclk2,
	gtp_txusrclk2_out, //Ali-Add
	gtp_rxreset,
	gtp_resetdone,
	gtp_rxbufstatus2,
	gtp_rxcdrreset,
	gtp_rxbufreset,
	gtp_rxdata,
	gtp_gtpreset_in,
	gtp_gtpreset,
	gtp_txbufstatus1,
	gtp_plllkdet,
	gtp_txreset,
	gtp_txdata,
	gtp_drpclk,
	gtp_drpdo,
	gtp_drdy,
	gtp_daddr,
	gtp_di,
	gtp_den,
	gtp_dwe,
	rxusrclk_locked,
	txusrclk_locked,
	tx_dcm_reset, //Ali-Add
	rx_mode_test,
	test
);

	input transceiver_id;
	input rxpipeclk;
	input rx_rst;
	input rx_frame_en;
	input [1 : 0] rx_mode_in;
	input [2 : 0] rx_mode_en;
	output [1 : 0] rx_mode;
	output rx_mode_HD;
	output rx_mode_SD;
	output rx_mode_3G;
	output rx_mode_locked;
	output rx_bit_rate;
	output rx_t_locked;
	output [3 : 0] rx_t_family;
	output [3 : 0] rx_t_rate;
	output rx_t_scan;
	output rx_level_b_3G;
	output rx_ce_sd;
	output rx_ce_sd_dmx; //Ali-Add
	output rx_nsp;
	output [10 : 0] rx_line_a;
	output [31 : 0] rx_a_vpid;
	output rx_a_vpid_valid;
	output [31 : 0] rx_b_vpid;
	output rx_b_vpid_valid;
	output rx_crc_err_a;
	output [9 : 0] rx_ds1a;
	output [9 : 0] rx_ds1a_sd_dmx; //Ali-Add
	output [9 : 0] rx_ds1a_hd_dmx; //Ali-Add
	output [9 : 0] rx_ds2a;
	output [9 : 0] rx_ds2a_hd_dmx; //Ali-Add
	output rx_eav;
	output rx_sav;
	output rx_trs;
	output [10 : 0] rx_line_b;
	output [1 : 0] rx_dout_rdy_3G;
	output rx_crc_err_b;
	output [9 : 0] rx_ds1b;
	output [9 : 0] rx_ds2b;
	input [15 : 0] rx_edh_errcnt_en;
	input rx_edh_clr_errcnt;
	output rx_edh_ap;
	output rx_edh_ff;
	output rx_edh_anc;
	output [4 : 0] rx_edh_ap_flags;
	output [4 : 0] rx_edh_ff_flags;
	output [4 : 0] rx_edh_anc_flags;
	output [3 : 0] rx_edh_packet_flags;
	output [15 : 0] rx_edh_errcnt;
	input txpipeclk;
	input tx_rst;
	input [2 : 0] tx_ce;
	input tx_din_rdy;
	input [1 : 0] tx_mode0;
	input [1 : 0] tx_mode1;
	input tx_bit_rate;
	input tx_level_b_3G;
	input tx_insert_crc;
	input tx_insert_ln;
	input tx_insert_edh;
	input tx_insert_vpid;
	input tx_overwrite_vpid;
	input [9 : 0] tx_video_a_y_in;
	input [9 : 0] tx_video_a_c_in;
	input [9 : 0] tx_video_b_y_in;
	input [9 : 0] tx_video_b_c_in;
	input [10 : 0] tx_line_a;
	input [10 : 0] tx_line_b;
	input [7 : 0] tx_vpid_byte1;
	input [7 : 0] tx_vpid_byte2;
	input [7 : 0] tx_vpid_byte3;
	input [7 : 0] tx_vpid_byte4a;
	input [7 : 0] tx_vpid_byte4b;
	input [10 : 0] tx_vpid_line_f1;
	input [10 : 0] tx_vpid_line_f2;
	input tx_vpid_line_f2_en;
	output [9 : 0] tx_ds1a_out;
	output [9 : 0] tx_ds2a_out;
	output [9 : 0] tx_ds1b_out;
	output [9 : 0] tx_ds2b_out;
	input tx_use_dsin;
	input [9 : 0] tx_ds1a_in;
	input [9 : 0] tx_ds2a_in;
	input [9 : 0] tx_ds1b_in;
	input [9 : 0] tx_ds2b_in;
	output tx_ce_align_err;
	output tx_slew;
	input [1 : 0] gtp_bufgtpclk;
	output gtp_rxusrclk;
	output gtp_rxusrclk2;
	output gtp_rxusrclk2_out; //Ali-Add
	output gtp_txusrclk;
	output gtp_txusrclk2;
	output gtp_txusrclk2_out; //Ali-Add
	output gtp_rxreset;
	input gtp_resetdone;
	input gtp_rxbufstatus2;
	output gtp_rxcdrreset;
	output gtp_rxbufreset;
	input [19 : 0] gtp_rxdata;
	input gtp_gtpreset_in;
	output gtp_gtpreset;
	input gtp_txbufstatus1;
	input gtp_plllkdet;
	output gtp_txreset;
	output [19 : 0] gtp_txdata;
	input gtp_drpclk;
	input [15 : 0] gtp_drpdo;
	input gtp_drdy;
	output [7 : 0] gtp_daddr;
	output [15 : 0] gtp_di;
	output gtp_den;
	output gtp_dwe;
	output rxusrclk_locked;
	output txusrclk_locked;
	input  tx_dcm_reset; //Ali-Add
	input [1 : 0] rx_mode_test;
	input [2 : 0] test;

	s6_triple_sdi_rxtx_top #
	(
		.DRPCLK_FREQ(27000000)
	) 
	s6_triple_sdi_rxtx_top_i 
	(
		.transceiver_id(transceiver_id),
		.rxpipeclk(rxpipeclk),
		.rx_rst(rx_rst),
		.rx_frame_en(rx_frame_en),
		.rx_mode_in(rx_mode_in),
		.rx_mode_en(rx_mode_en),
		.rx_mode(rx_mode),
		.rx_mode_HD(rx_mode_HD),
		.rx_mode_SD(rx_mode_SD),
		.rx_mode_3G(rx_mode_3G),
		.rx_mode_locked(rx_mode_locked),
		.rx_bit_rate(rx_bit_rate),
		.rx_t_locked(rx_t_locked),
		.rx_t_family(rx_t_family),
		.rx_t_rate(rx_t_rate),
		.rx_t_scan(rx_t_scan),
		.rx_level_b_3G(rx_level_b_3G),
		.rx_ce_sd(rx_ce_sd),
		.rx_ce_sd_dmx(rx_ce_sd_dmx), //Ali-Add
		.rx_nsp(rx_nsp),
		.rx_line_a(rx_line_a),
		.rx_a_vpid(rx_a_vpid),
		.rx_a_vpid_valid(rx_a_vpid_valid),
		.rx_b_vpid(rx_b_vpid),
		.rx_b_vpid_valid(rx_b_vpid_valid),
		.rx_crc_err_a(rx_crc_err_a),
		.rx_ds1a(rx_ds1a),
		.rx_ds1a_sd_dmx(rx_ds1a_sd_dmx), //Ali-Add
		.rx_ds1a_hd_dmx(rx_ds1a_hd_dmx), //Ali-Add
		.rx_ds2a(rx_ds2a),
		.rx_ds2a_hd_dmx(rx_ds2a_hd_dmx), //Ali-Add
		.rx_eav(rx_eav),
		.rx_sav(rx_sav),
		.rx_trs(rx_trs),
		.rx_line_b(rx_line_b),
		.rx_dout_rdy_3G(rx_dout_rdy_3G),
		.rx_crc_err_b(rx_crc_err_b),
		.rx_ds1b(rx_ds1b),
		.rx_ds2b(rx_ds2b),
		.rx_edh_errcnt_en(rx_edh_errcnt_en),
		.rx_edh_clr_errcnt(rx_edh_clr_errcnt),
		.rx_edh_ap(rx_edh_ap),
		.rx_edh_ff(rx_edh_ff),
		.rx_edh_anc(rx_edh_anc),
		.rx_edh_ap_flags(rx_edh_ap_flags),
		.rx_edh_ff_flags(rx_edh_ff_flags),
		.rx_edh_anc_flags(rx_edh_anc_flags),
		.rx_edh_packet_flags(rx_edh_packet_flags),
		.rx_edh_errcnt(rx_edh_errcnt),
		.txpipeclk(txpipeclk),
		.tx_rst(tx_rst),
		.tx_ce(tx_ce),
		.tx_din_rdy(tx_din_rdy),
		.tx_mode0(tx_mode0),
		.tx_mode1(tx_mode1),
		.tx_bit_rate(tx_bit_rate),
		.tx_level_b_3G(tx_level_b_3G),
		.tx_insert_crc(tx_insert_crc),
		.tx_insert_ln(tx_insert_ln),
		.tx_insert_edh(tx_insert_edh),
		.tx_insert_vpid(tx_insert_vpid),
		.tx_overwrite_vpid(tx_overwrite_vpid),
		.tx_video_a_y_in(tx_video_a_y_in),
		.tx_video_a_c_in(tx_video_a_c_in),
		.tx_video_b_y_in(tx_video_b_y_in),
		.tx_video_b_c_in(tx_video_b_c_in),
		.tx_line_a(tx_line_a),
		.tx_line_b(tx_line_b),
		.tx_vpid_byte1(tx_vpid_byte1),
		.tx_vpid_byte2(tx_vpid_byte2),
		.tx_vpid_byte3(tx_vpid_byte3),
		.tx_vpid_byte4a(tx_vpid_byte4a),
		.tx_vpid_byte4b(tx_vpid_byte4b),
		.tx_vpid_line_f1(tx_vpid_line_f1),
		.tx_vpid_line_f2(tx_vpid_line_f2),
		.tx_vpid_line_f2_en(tx_vpid_line_f2_en),
		.tx_ds1a_out(tx_ds1a_out),
		.tx_ds2a_out(tx_ds2a_out),
		.tx_ds1b_out(tx_ds1b_out),
		.tx_ds2b_out(tx_ds2b_out),
		.tx_use_dsin(tx_use_dsin),
		.tx_ds1a_in(tx_ds1a_in),
		.tx_ds2a_in(tx_ds2a_in),
		.tx_ds1b_in(tx_ds1b_in),
		.tx_ds2b_in(tx_ds2b_in),
		.tx_ce_align_err(tx_ce_align_err),
		.tx_slew(tx_slew),
		.gtp_bufgtpclk(gtp_bufgtpclk),
		.gtp_rxusrclk(gtp_rxusrclk),
		.gtp_rxusrclk2(gtp_rxusrclk2),
		.gtp_rxusrclk2_out(gtp_rxusrclk2_out), //Ali-Add
		.gtp_txusrclk(gtp_txusrclk),
		.gtp_txusrclk2(gtp_txusrclk2),
		.gtp_txusrclk2_out(gtp_txusrclk2_out), //Ali-Add
		.gtp_rxreset(gtp_rxreset),
		.gtp_resetdone(gtp_resetdone),
		.gtp_rxbufstatus2(gtp_rxbufstatus2),
		.gtp_rxcdrreset(gtp_rxcdrreset),
		.gtp_rxbufreset(gtp_rxbufreset),
		.gtp_rxdata(gtp_rxdata),
		.gtp_gtpreset_in(gtp_gtpreset_in),
		.gtp_gtpreset(gtp_gtpreset),
		.gtp_txbufstatus1(gtp_txbufstatus1),
		.gtp_plllkdet(gtp_plllkdet),
		.gtp_txreset(gtp_txreset),
		.gtp_txdata(gtp_txdata),
		.gtp_drpclk(gtp_drpclk),
		.gtp_drpdo(gtp_drpdo),
		.gtp_drdy(gtp_drdy),
		.gtp_daddr(gtp_daddr),
		.gtp_di(gtp_di),
		.gtp_den(gtp_den),
		.gtp_dwe(gtp_dwe),
		.rxusrclk_locked(rxusrclk_locked),
		.txusrclk_locked(txusrclk_locked),
		.tx_dcm_reset(tx_dcm_reset), //Ali-Add
		.rx_mode_test(rx_mode_test),
		.test(test)
	);

endmodule

