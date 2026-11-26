// $Revision: 1.2 $  Date:  $
//-----------------------------------------------------------------------------
//  (c) Copyright 2011 Xilinx, Inc. All rights reserved.
//
//  This file contains confidential and proprietary information
//  of Xilinx, Inc. and is protected under U.S. and
//  international copyright and other intellectual property
//  laws.
//
//  DISCLAIMER
//  This disclaimer is not a license and does not grant any
//  rights to the materials distributed herewith. Except as
//  otherwise provided in a valid license issued to you by
//  Xilinx, and to the maximum extent permitted by applicable
//  law: (1) THESE MATERIALS ARE MADE AVAILABLE "AS IS" AND
//  WITH ALL FAULTS, AND XILINX HEREBY DISCLAIMS ALL WARRANTIES
//  AND CONDITIONS, EXPRESS, IMPLIED, OR STATUTORY, INCLUDING
//  BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY, NON-
//  INFRINGEMENT, OR FITNESS FOR ANY PARTICULAR PURPOSE; and
//  (2) Xilinx shall not be liable (whether in contract or tort,
//  including negligence, or under any other theory of
//  liability) for any loss or damage of any kind or nature
//  related to, arising under or in connection with these
//  materials, including for any direct, or any indirect,
//  special, incidental, or consequential loss or damage
//  (including loss of data, profits, goodwill, or any type of
//  loss or damage suffered as a result of any action brought
//  by a third party) even if such damage or loss was
//  reasonably foreseeable or Xilinx had been advised of the
//  possibility of the same.
//
//  CRITICAL APPLICATIONS
//  Xilinx products are not designed or intended to be fail-
//  safe, or for use in any application requiring fail-safe
//  performance, such as life-support or safety devices or
//  systems, Class III medical devices, nuclear facilities,
//  applications related to the deployment of airbags, or any
//  other applications that could lead to death, personal
//  injury, or severe property or environmental damage
//  (individually and collectively, "Critical
//  Applications"). Customer assumes the sole risk and
//  liability of any use of Xilinx products in Critical
//  Applications, subject only to applicable laws and
//  regulations governing limitations on product liability.
//
//  THIS COPYRIGHT NOTICE AND DISCLAIMER MUST BE RETAINED AS
//  PART OF THIS FILE AT ALL TIMES. 
//
//----------------------------------------------------------
/*
Module Description:

This is the top level Spartan-6 triple-rate SDI combined RX & TX module.
*/

`timescale 1ns / 1 ps

module s6_triple_sdi_rxtx_top_modified #(
    parameter DRPCLK_FREQ       = 50000000)             // frequency of drpclk in Hz
(

// RX signals
    input  wire                     transceiver_id,     // Specifies which transciever of the pair is used
    input  wire                     rxpipeclk,          // RX pipeline clock 1/20 the serial bit rate
    input  wire                     rx_rst,             // sync reset for SDI RX pipeline
    input  wire                     rx_frame_en,        // 1 = enable framer position update
    input  wire [1:0]               rx_mode_in,         // RX Mode input from secondary channel 00=HD, 01=SD, 10=3G
    input  wire [2:0]               rx_mode_en,         // unary enable bits for SDI mode search {3G, SD, HD} 1=enable, 0=disable
    output wire [1:0]               rx_mode,            // Mode output from this channel 00=HD, 01=SD, 10=3G
    output wire                     rx_mode_HD,         // 1 = HD mode      
    output wire                     rx_mode_SD,         // 1 = SD mode
    output wire                     rx_mode_3G,         // 1 = 3G mode
    output wire                     rx_mode_locked,     // auto mode detection locked
    output wire                     rx_bit_rate,        // RX bit rate is /1.001 when this output is 1
    output wire                     rx_t_locked,        // transport format detection locked
    output wire [3:0]               rx_t_family,        // transport format family
    output wire [3:0]               rx_t_rate,          // transport frame rate
    output wire                     rx_t_scan,          // transport scan: 0=interlaced, 1=progressive
    output wire                     rx_level_b_3G,      // 0 = level A, 1 = level B
    output wire                     rx_ce_sd,           // clock enable for SD, always 1 for HD & 3G
    output wire                     rx_nsp,             // framer new start position
    output wire [10:0]              rx_line_a,          // line number for HD & 3G (link A for level B)
    output wire [31:0]              rx_a_vpid,          // video payload ID packet ds1 for 3G or HD-SDI
    output wire                     rx_a_vpid_valid,    // 1 = a_vpid is valid
    output wire [31:0]              rx_b_vpid,          // video payload ID packet data from data stream 2
    output wire                     rx_b_vpid_valid,    // 1 = b_vpid is valid
    output wire                     rx_crc_err_a,       // CRC error for HD & 3G
    output wire [9:0]               rx_ds1a,            // SD=Y/C, HD=Y, 3GA=ds1, 3GB=Y link A
    output wire [9:0]               rx_ds2a,            // HD=C, 3GA=ds2, 3GB=C link A
    output wire                     rx_eav,             // 1 during XYZ word of EAV
    output wire                     rx_sav,             // 1 during XYZ word of SAV
    output wire                     rx_trs,             // 1 during all 4 words of EAV and SAV
    output wire [10:0]              rx_line_b,          // line number of 3G level B link B
    output wire [1:0]               rx_dout_rdy_3G,     // 1 for level A, asserted every other clk for level B
    output wire                     rx_crc_err_b,       // CRC error for ds2 (level B only)
    output wire [9:0]               rx_ds1b,            // 3G level B only = Y link B
    output wire [9:0]               rx_ds2b,            // 3G level B only = C link B
    input  wire [15:0]              rx_edh_errcnt_en,   // enables various error to increment rx_edh_errcnt
    input  wire                     rx_edh_clr_errcnt,  // clears rx_edh_errcnt
    output wire                     rx_edh_ap,          // 1 = AP CRC error detected previous field
    output wire                     rx_edh_ff,          // 1 = FF CRC error detected previous field
    output wire                     rx_edh_anc,         // 1 = ANC checksum error detected
    output wire [4:0]               rx_edh_ap_flags,    // EDH AP flags received in last EDH packet
    output wire [4:0]               rx_edh_ff_flags,    // EDH FF flags received in last EDH packet
    output wire [4:0]               rx_edh_anc_flags,   // EDH ANC flags received in last EDH packet
    output wire [3:0]               rx_edh_packet_flags,// EDH packet error condition flags
    output wire [15:0]              rx_edh_errcnt,      // EDH error counter
    
// TX signals
    input  wire                     txpipeclk,          // TX pipeline clock 1/20 the serial bit rate
    input  wire                     tx_rst,             // sync reset for SDI TX pipeline
    input  wire [2:0]               tx_ce,              // clock enable
    input  wire                     tx_din_rdy,         // input data ready for level B, must be 1 for all other modes
    input  wire [1:0]               tx_mode0,           // Transciever 0 TX mode 00 = HD, 01 = SD, 10 = 3G 
    input  wire [1:0]               tx_mode1,           // Transceiver 1 TX mode    
    input  wire                     tx_bit_rate,        // TX bit rate is /1.001 when this input is 1
    input  wire                     tx_level_b_3G,      // 0 = level A, 1 = level B
    input  wire                     tx_insert_crc,      // 1 = insert CRC for HD and 3G
    input  wire                     tx_insert_ln,       // 1 = insert LN for HD and 3G
    input  wire                     tx_insert_edh,      // 1 = generate & insert EDH for SD 
    input  wire                     tx_insert_vpid,     // 1 = enabled ST352 VPID packet insert
    input  wire                     tx_overwrite_vpid,  // 1 = overwrite existing VPID packets
    input  wire [9:0]               tx_video_a_y_in,    // SD in, HD & 3GA Y in, 3GB A Y in
    input  wire [9:0]               tx_video_a_c_in,    // HD & 3GA C in, 3GB A C in
    input  wire [9:0]               tx_video_b_y_in,    // 3GB only, B Y in
    input  wire [9:0]               tx_video_b_c_in,    // 3GB only, B C in
    input  wire [10:0]              tx_line_a,          // current line number for link A
    input  wire [10:0]              tx_line_b,          // current line number for link B
    input  wire [7:0]               tx_vpid_byte1,      // VPID byte 1
    input  wire [7:0]               tx_vpid_byte2,      // VPID byte 2
    input  wire [7:0]               tx_vpid_byte3,      // VPID byte 3
    input  wire [7:0]               tx_vpid_byte4a,     // VPID byte 4 for link A
    input  wire [7:0]               tx_vpid_byte4b,     // VPID byte 4 for link B
    input  wire [10:0]              tx_vpid_line_f1,    // VPID line for field 1
    input  wire [10:0]              tx_vpid_line_f2,    // VPID line for field 2
    input  wire                     tx_vpid_line_f2_en, // enable VPID insertion on line_f2
    output reg  [9:0]               tx_ds1a_out = 0,    // data stream 1, link A out
    output reg  [9:0]               tx_ds2a_out = 0,    // data stream 2, link A out
    output reg  [9:0]               tx_ds1b_out = 0,    // data stream 1, link B out
    output reg  [9:0]               tx_ds2b_out = 0,    // data stream 2, link B out
    input  wire                     tx_use_dsin,        // 0=tx the output of VPID inserter, 1=tx the input data streams
    input  wire [9:0]               tx_ds1a_in,         // SD Y/C, HD Y, 3G Y, dual-link A Y
    input  wire [9:0]               tx_ds2a_in,         // HD C, 3G C, dual-link A C
    input  wire [9:0]               tx_ds1b_in,         // dual-link B Y
    input  wire [9:0]               tx_ds2b_in,         // dual-link B C
    output reg                      tx_ce_align_err=1'b0,// 1 if ce 5/6/5/6 cadence is broken
    output reg                      tx_slew,            // slew rate control signal for SDI cable driver

// GTP connections
    input  wire [1:0]               gtp_bufgtpclk,      // Connect to BUFIOs sourced by GTPCLKOUT port of GTP 
    output wire                     gtp_rxusrclk,       // Connect to RXUSRCLK of GTP
    output wire                     gtp_rxusrclk2,      // Connect to RXUSRCLK2 of GTP
	output wire						gtp_rxusrclk2_out, //Ali-Add, unbuffered version of rxusrclk2
    output wire                     gtp_txusrclk,       // Connect to TXUSRCLK of GTP
    output wire                     gtp_txusrclk2,      // Connect to TXUSRCLK2 of GTP
	output wire						gtp_txusrclk2_out, //Ali-Add, unbuffered version of txusrclk2
    output reg                      gtp_rxreset,        // Connect to RXRESET port of GTP
    input  wire                     gtp_resetdone,      // Connect to RESETDONE port of GTP
    input  wire                     gtp_rxbufstatus2,   // Connect to RXBUFSTATUS[2] port of GTP
    output reg                      gtp_rxcdrreset,     // Connect to RXCDRRESET port of GTP
    output reg                      gtp_rxbufreset,     // Connect to RXBUFRESET port of GTP
    input  wire [19:0]              gtp_rxdata,         // Connect to RXDATA port of GTP
//Ali-Rem    input  wire                     gtp_gtpreset_in,    // A 1 on this input will assert the gtp_reset output
    input  wire                     gtp_gtpreset0_in,    //Ali-Add
    input  wire                     gtp_gtpreset1_in,    //Ali-Add
//Ali-Rem    output wire                     gtp_gtpreset,       // Connect to GTPRESET port of GTP
    output wire                     gtp_gtpreset0,       //Ali-Add
    output wire                     gtp_gtpreset1,       //Ali-Add
    input  wire                     gtp_txbufstatus1,   // Connect to TXBUFSTATUS[1] of GTP
    input  wire                     gtp_plllkdet,       // Connect to PLLLKDET of GTP
    output reg                      gtp_txreset,        // Connect to TXRESET port of GTP
    output wire [19:0]              gtp_txdata,         // Connect to TXDATA port of GTP
    input  wire                     gtp_drpclk,         // Connecto to clock that drives GTP DCLK
    input  wire [15:0]              gtp_drpdo,          // Connect to DRPDO port on GTP
    input  wire                     gtp_drdy,           // Connect to DRDY port on GTP
    output wire [7:0]               gtp_daddr,          // Connect to DADDR port on GTP
    output wire [15:0]              gtp_di,             // Connect to DI port on GTP
    output wire                     gtp_den,            // Connect to DEN port on GTP
    output wire                     gtp_dwe,            // Connect to DWE port on GTP
   
//
// Misc signals
//
    output wire                     rxusrclk_locked,    // locked signal from  RX usrclk PLL
    output wire                     txusrclk_locked,    // locked signal from  TX usrclk PLL
//
// Test signals
//
    input  wire						tx_dcm_reset,		//Ali-Add
	input  wire [1:0]               rx_mode_test,       // Used to test GTX control module
    input  wire [2:0]               test                // Must be 3'b000 for normal operation
);                                                      // When test[0] is 1, the internal Rx bit rate detector
                                                        // is ignored and test[1] is used to indicate RX bit rate.
                                                        // When testing the GTX control function, test[2] is set to
                                                        // 1 to allow rx_mode_test to be control rx_mode input of
                                                        // GTX control module.

//
// Local constants
//

//
// The following 3 parameters control the behavior of the SDI mode detector.
// ERRCNT_WIDTH controls the width of the counter used for the other two
// parameters. Thus, the default width of 4 is big enough to handle values of
// up to 15 in the other two parameters. MAX_ERRS_LOCKED specifies how many
// consecutive received lines with errors are allowed to occur before the RX
// determines that it is no longer locked to the SDI signal and begins looking
// for a new SDI mode. MAX_ERRS_UNLOCKED specifies the number of video line
// times to pause in each SDI mode during search for lock before moving on to the
// next SDI mode.
//
localparam ERRCNT_WIDTH  = 4;           // width of counter used for tracking locked & search mode errors
localparam MAX_ERRS_LOCKED = 15;        // max lines w/errors when locked (range: 1-15)
localparam MAX_ERRS_UNLOCKED = 2;       // max lines w/errors during mode search (range: 1-15)

localparam NUM_SD_CE = 2;           // Number of external SD clock enable outputs
localparam EDH_ERR_WIDTH = 16;      // Number of bits in EDH error counter
localparam NUM_3G_DRDY    = 2;      // number of dout_rdy_3G outputs

//
// Local signals
//
reg  [1:0]              tx_mode;
wire [1:0]              tx_rst_int;
wire [1:0]              tx_out_mode;
wire                    tx_eav;
wire                    tx_sav;
wire                    tx_eav_mux;
wire                    tx_sav_mux;
wire                    tx_eav_int;
wire                    tx_sav_int;
wire [9:0]              tx_ds1a_mux;
wire [9:0]              tx_ds1b_mux;
wire [9:0]              tx_ds2a_mux;
wire [9:0]              tx_ds2b_mux;
wire [9:0]              tx_ds1a_int;
wire [9:0]              tx_ds1b_int;
wire [9:0]              tx_ds2a_int;
wire [9:0]              tx_ds2b_int;
reg  [9:0]              tx_ds1a_reg = 0;
reg  [9:0]              tx_ds1b_reg = 0;
reg  [9:0]              tx_ds2a_reg = 0;
reg  [9:0]              tx_ds2b_reg = 0;
wire                    tx_ce_alerr;
wire                    rx_rst_int;
wire                    triple_rx_reset;
wire [1:0]              rx_mode_int;
reg [1:0]               rx_mode0;
reg [1:0]               rx_mode1;
wire                    rx_bit_rate_int;
reg                     rx_m_int;
wire [1:0]              rx_ce_int;
wire [9:0]              rx_ds1a_int;
wire [4:0]              rx_ap_flags;
wire [4:0]              rx_ff_flags;
wire [4:0]              rx_anc_flags;
wire                    txpll_reset;
reg                     tx_bitrate_1;
reg                     tx_bitrate_2;
reg                     tx_bitrate_3;
reg                     tx_bitrate_4;
reg                     tx_bitrate_5;
reg                     tx_bitrate_6;
reg                     tx_bitrate_7;
reg                     tx_bitrate_8;
reg                     tx_rate_change;
reg                     tx_rate_change_del;
reg                     tx_fabric_reset;
reg                     rx_fabric_reset;
reg                     gtpreset;
wire                    tx0_slew;
wire                    tx1_slew;
wire                    rx0_m_int;
wire                    rx1_m_int;
wire                    rx0_fabric_reset;
wire                    rx1_fabric_reset;
wire                    tx0_fabric_reset;
wire                    tx1_fabric_reset;
wire                    gtp_tr0_reset;
wire                    gtp_tr1_reset;
wire                    gtp_tr0_rxreset;
wire                    gtp_tr1_rxreset;
wire                    gtp_tr0_rxbufreset;
wire                    gtp_tr1_rxbufreset;
wire                    gtp_tr0_rxcdrreset;
wire                    gtp_tr1_rxcdrreset;
wire                    gtp_tr0_txreset;
wire                    gtp_tr1_txreset;

//Ali-Rem assign                 txpll_reset = !gtp_plllkdet; 
assign                 txpll_reset = (~gtp_plllkdet) | tx_dcm_reset; //Ali-Add
//------------------------------------------------------------------------------
// SDI RX section
//
// GTP RX user clock generator 

gtp_usrclk_gen_pll  gtp_usrclk_gen_pll_rx(
   .gtpoutclk        (gtp_bufgtpclk[1]),     
   .pll_reset_in     (1'b0),

   .usrclk           (gtp_rxusrclk),         
   .usrclk2          (gtp_rxusrclk2),        
   .pipe_clk         (gtp_rxusrclk2_out),       
   .pll_locked_out   (rxusrclk_locked) 
 );
   
triple_sdi_reset #(
    .NUM_OUTS       (1))
RSTMOD0 (
    .clk            (rxpipeclk),
    .rst_in         (rx_rst),
    .rst_out        (rx_rst_int));
    
assign rx_bit_rate_int = test[0] ? test[1] : rx_m_int;
assign triple_rx_reset = rx_fabric_reset || rx_rst_int;

triple_sdi_rx_s6gtp#(
    .NUM_SD_CE              (NUM_SD_CE),
    .NUM_3G_DRDY            (NUM_3G_DRDY))
SDIRX1 (
    .clk                    (rxpipeclk),
    .rst                    (triple_rx_reset),
    .data_in                (gtp_rxdata),
    .frame_en               (1'b1),
    .bit_rate               (rx_bit_rate_int),
    .mode_enable            (rx_mode_en), 
    .mode                   (rx_mode_int),
    .mode_HD                (rx_mode_HD),
    .mode_SD                (rx_mode_SD),
    .mode_3G                (rx_mode_3G),
    .mode_locked            (rx_mode_locked),
    .t_locked               (rx_t_locked),
    .t_family               (rx_t_family),
    .t_rate                 (rx_t_rate ),
    .t_scan                 (rx_t_scan ),
    .level_b_3G             (rx_level_b_3G),
    .ce_sd                  (rx_ce_int),
    .nsp                    (rx_nsp),
    .ln_a                   (rx_line_a),
    .a_vpid                 (rx_a_vpid),
    .a_vpid_valid           (rx_a_vpid_valid),
    .b_vpid                 (rx_b_vpid),
    .b_vpid_valid           (rx_b_vpid_valid),
    .crc_err_a              (rx_crc_err_a),
    .ds1_a                  (rx_ds1a_int),
    .ds2_a                  (rx_ds2a),
    .eav                    (rx_eav),
    .sav                    (rx_sav),
    .trs                    (rx_trs),
    .ln_b                   (rx_line_b),
    .dout_rdy_3G            (rx_dout_rdy_3G),
    .crc_err_b              (rx_crc_err_b),
    .ds1_b                  (rx_ds1b),
    .ds2_b                  (rx_ds2b));
    

assign rx_mode = rx_mode_int;
assign rx_ce_sd = rx_ce_int[1];
assign rx_ds1a = rx_ds1a_int;

//
// SD-SDI EDH processor
//
edh_processor #(
    .ERROR_COUNT_WIDTH  (EDH_ERR_WIDTH))
EDH (
    .clk                (rxpipeclk),
    .ce                 (rx_ce_int[0]),
    .rst                (rx_rst_int),
    .vid_in             (rx_ds1a_int),
    .reacquire          (1'b0),
    .en_sync_switch     (1'b1),
    .en_trs_blank       (1'b0),
    .anc_idh_local      (1'b0),
    .anc_ues_local      (1'b0),
    .ap_idh_local       (1'b0),
    .ff_idh_local       (1'b0),
    .errcnt_flg_en      (rx_edh_errcnt_en),
    .clr_errcnt         (rx_edh_clr_errcnt),
    .receive_mode       (1'b1),                   
    .vid_out            (),
    .std                (),
    .std_locked         (),
    .trs                (),
    .field              (),
    .v_blank            (),
    .h_blank            (),
    .horz_count         (),
    .vert_count         (),
    .sync_switch        (),
    .locked             (),
    .eav_next           (),
    .sav_next           (),
    .xyz_word           (),
    .anc_next           (),
    .edh_next           (),
    .rx_ap_flags        (rx_edh_ap_flags),
    .rx_ff_flags        (rx_edh_ff_flags),
    .rx_anc_flags       (rx_edh_anc_flags),
    .ap_flags           (rx_ap_flags),
    .ff_flags           (rx_ff_flags),
    .anc_flags          (rx_anc_flags),
    .packet_flags       (rx_edh_packet_flags),
    .errcnt             (rx_edh_errcnt),
    .edh_packet         ());

assign rx_edh_ap = rx_ap_flags[0];
assign rx_edh_ff = rx_ff_flags[0];
assign rx_edh_anc = rx_anc_flags[0];

//------------------------------------------------------------------------------
// SDI TX section
//
// GTP TX user clock generator.
//* Ali-Rem Start
  gtp_usrclk_gen_pll  gtp_usrclk_gen_pll_tx (
    .gtpoutclk       (gtp_bufgtpclk[0]),      
    .pll_reset_in    (txpll_reset), 

    .usrclk          (gtp_txusrclk),         
    .usrclk2         (gtp_txusrclk2),        
    .pipe_clk        (),       
    .pll_locked_out  (txusrclk_locked) 
  );
//Ali-Rem End */

/*/Ali-Add Start
gtp_usrclk_gen_dcm gtp_usrclk_gen_dcm_tx (
    .gtpoutclk(gtp_bufgtpclk[0]), 
    .dcm_reset_in(txpll_reset), 
    .usrclk(gtp_txusrclk), 
    .usrclk2(gtp_txusrclk2), 
    .usrclk2_out(gtp_txusrclk2_out),
	.dcm_locked_out(txusrclk_locked)
    );
//Ali-Add End */

triple_sdi_reset #(
    .NUM_OUTS       (2))
RSTMOD1 (
    .clk            (txpipeclk),
    .rst_in         (tx_fabric_reset),
    .rst_out        (tx_rst_int));

//
// SMPTE 352 video payload ID packet insertion
//
triple_sdi_vpid_insert VPIDINS (
    .clk            (txpipeclk),
    .ce             (tx_ce[0]),
    .din_rdy        (tx_din_rdy),
    .rst            (tx_rst_int[0]),
    .sdi_mode       (tx_mode),
    .level          (tx_level_b_3G),
    .enable         (tx_insert_vpid),
    .overwrite      (tx_overwrite_vpid),
    .byte1          (tx_vpid_byte1),
    .byte2          (tx_vpid_byte2),
    .byte3          (tx_vpid_byte3),
    .byte4a         (tx_vpid_byte4a),
    .byte4b         (tx_vpid_byte4b),
    .ln_a           (tx_line_a),
    .ln_b           (tx_line_b),
    .line_f1        (tx_vpid_line_f1),
    .line_f2        (tx_vpid_line_f2),
    .line_f2_en     (tx_vpid_line_f2_en),
    .a_y_in         (tx_video_a_y_in),
    .a_c_in         (tx_video_a_c_in),
    .b_y_in         (tx_video_b_y_in),
    .b_c_in         (tx_video_b_c_in),
    .ds1a_out       (tx_ds1a_int),
    .ds2a_out       (tx_ds2a_int),
    .ds1b_out       (tx_ds1b_int),
    .ds2b_out       (tx_ds2b_int),
    .eav_out        (tx_eav_int),
    .sav_out        (tx_sav_int),
    .out_mode       (tx_out_mode));
  
//
// IO registers for video streams
//  
always @ (posedge txpipeclk)
    if (tx_ce[0] & tx_din_rdy)
    begin
        tx_ds1a_out <= tx_ds1a_int;
        tx_ds2a_out <= tx_ds2a_int;
        tx_ds1b_out <= tx_ds1b_int;
        tx_ds2b_out <= tx_ds2b_int;
    end

always @ (posedge txpipeclk)
    if (tx_ce[0] & tx_din_rdy)
    begin
        tx_ds1a_reg <= tx_ds1a_in;
        tx_ds2a_reg <= tx_ds2a_in;
        tx_ds1b_reg <= tx_ds1b_in;
        tx_ds2b_reg <= tx_ds2b_in;
    end

//
// This module generates the eav and sav timing signals from the input data streams.
//
trsgen TRSG (
    .clk            (txpipeclk),
    .ce             (tx_ce[0]),
    .din_rdy        (tx_din_rdy),
    .video          (tx_ds1a_reg),
    .eav            (tx_eav),
    .sav            (tx_sav));

//
// This mux selects the internal data stream and timing signals when tx_use_dsin=0
// or the input data streams and timing signals generates by the trsgen module
// when tx_use_dsin=1.
//

assign tx_eav_mux  = tx_use_dsin ? tx_eav : tx_eav_int;
assign tx_sav_mux  = tx_use_dsin ? tx_sav : tx_sav_int;
assign tx_ds1a_mux = tx_use_dsin ? tx_ds1a_reg : tx_ds1a_int;
assign tx_ds2a_mux = tx_use_dsin ? tx_ds2a_reg : tx_ds2a_int;
assign tx_ds1b_mux = tx_use_dsin ? tx_ds1b_reg : tx_ds1b_int;
assign tx_ds2b_mux = tx_use_dsin ? tx_ds2b_reg : tx_ds2b_int;

//
// SDI TX output module
//
triple_sdi_tx_output_20b TXOUT (
    .clk            (txpipeclk),
    .din_rdy        (tx_din_rdy),
    .ce             (tx_ce[2:1]),
    .rst            (tx_rst_int[1]),
    .mode           (tx_out_mode),
    .ds1a           (tx_ds1a_mux),
    .ds2a           (tx_ds2a_mux),
    .ds1b           (tx_ds1b_mux),
    .ds2b           (tx_ds2b_mux),
    .insert_crc     (tx_insert_crc),
    .insert_ln      (tx_insert_ln),
    .insert_edh     (tx_insert_edh),
    .ln_a           (tx_line_a),
    .ln_b           (tx_line_b),
    .eav            (tx_eav_mux),
    .sav            (tx_sav_mux),
    .txdata         (gtp_txdata),
    .ce_align_err   (tx_ce_alerr));
    
always @ (posedge txpipeclk)
    tx_ce_align_err <= tx_ce_alerr;
    
// rate change pulse delay for gtp_reset
always @ (posedge txpipeclk) begin
  tx_bitrate_1 <= tx_bit_rate;
  tx_bitrate_2 <= tx_bitrate_1;
  tx_bitrate_3 <= tx_bitrate_2;
  tx_bitrate_4 <= tx_bitrate_3; 
  tx_bitrate_5 <= tx_bitrate_4; 
  tx_bitrate_6 <= tx_bitrate_5; 
  tx_bitrate_7 <= tx_bitrate_6; 
  tx_bitrate_8 <= tx_bitrate_7; 
  tx_rate_change  <= !(tx_bitrate_7 == tx_bitrate_2);
  tx_rate_change_del  <= !(tx_bitrate_8 == tx_bitrate_7);
end
//Ali-Rem assign  gtp_gtpreset = gtpreset || tx_rate_change_del;
assign  gtp_gtpreset0 = gtp_tr0_reset || tx_rate_change_del; //Ali-Add
assign  gtp_gtpreset1 = gtp_tr1_reset; //Ali-Add

//------------------------------------------------------------------------------
// GTP control section
//

//
// Assign control module inputs and outputs based on the transciever_id 
//   
// rx_mode_in is from secondary channel
// rx_mode_int is from this channel 
// rx_mode is this channel's mode output
// rx_mode0 is tranceiver 0's mode
// rx_mode1 is tranceiver 1's mode  
always @ * begin
  if ( transceiver_id) begin
    rx_mode0  = rx_mode_in ;
    rx_mode1  = rx_mode_int;
//Ali-Rem    tx_mode   = tx_mode1;
    tx_mode   = tx_mode0; //Ali-Add
//Ali-Rem    tx_slew         = tx1_slew             ;
    tx_slew         = tx0_slew             ; //Ali-Add
    rx_m_int        = rx1_m_int            ;
    rx_fabric_reset = rx1_fabric_reset     ;
//Ali-Rem    tx_fabric_reset = tx1_fabric_reset     ;
    tx_fabric_reset = tx0_fabric_reset     ; //Ali-Add
    gtpreset        = gtp_tr1_reset        ;
    gtp_rxreset     = gtp_tr1_rxreset      ;
    gtp_rxbufreset  = gtp_tr1_rxbufreset   ;
    gtp_rxcdrreset  = gtp_tr1_rxcdrreset   ;
//Ali-Rem    gtp_txreset     = gtp_tr1_txreset      ;
    gtp_txreset     = gtp_tr0_txreset      ; //Ali-Add
  end 
  else begin
    rx_mode0  =  rx_mode_int;
    rx_mode1  =  rx_mode_in ;
    tx_mode   =  tx_mode0;
    tx_slew         = tx0_slew             ;
    rx_m_int        = rx0_m_int            ;
    rx_fabric_reset = rx0_fabric_reset     ;
    tx_fabric_reset = tx0_fabric_reset     ;
    gtpreset        = gtp_tr0_reset        ;
    gtp_rxreset     = gtp_tr0_rxreset      ;
    gtp_rxbufreset  = gtp_tr0_rxbufreset   ;
    gtp_rxcdrreset  = gtp_tr0_rxcdrreset   ;
    gtp_txreset     = gtp_tr0_txreset      ;
  end
end

s6gtp_sdi_control #(
    .RATE_REFCLK_FREQ       (DRPCLK_FREQ))
GTPCTRL (
    .dclk               (gtp_drpclk),
    .rate_refclk        (gtp_drpclk),
    .rx0_usrclk         (rxpipeclk),
    .rx1_usrclk         (rxpipeclk),
    .tx0_usrclk         (txpipeclk),
    .tx1_usrclk         (txpipeclk),   
    .drst               (1'b0),
    
    .rx0_mode           (test[2] ? rx_mode_test : rx_mode0),            
    .rx1_mode           (test[2] ? rx_mode_test : rx_mode1),
    .tx0_mode           (tx_mode0),
    .tx1_mode           (tx_mode1),

    .tx0_slew           (tx0_slew),
    .tx1_slew           (tx1_slew), 

    .rx0_rate           (rx0_m_int),
    .rx1_rate           (rx1_m_int),

//Ali-Rem    .gtp_reset0_in      (gtp_gtpreset_in),
//Ali-Rem    .gtp_reset1_in      (gtp_gtpreset_in),
    .gtp_reset0_in      (gtp_gtpreset0_in), //Ali-Add
    .gtp_reset1_in      (gtp_gtpreset1_in), //Ali-Add
    .clocks_stable      (1'b1),

    .rx0_pcs_reset      (1'b0),
    .rx0_cdr_reset      (1'b0),
    .rx0_fabric_reset   (rx0_fabric_reset),

    .rx1_pcs_reset      (1'b0),
    .rx1_cdr_reset      (1'b0),
    .rx1_fabric_reset   (rx1_fabric_reset),

    .tx0_reset          (tx_rst),
    .tx0_fabric_reset   (tx0_fabric_reset),
    .tx1_reset          (tx_rst),
    .tx1_fabric_reset   (tx1_fabric_reset),   
    
    .daddr              (gtp_daddr),
    .den                (gtp_den),
    .di                 (gtp_di),
    .drpo               (gtp_drpdo),
    .drdy               (gtp_drdy),
    .dwe                (gtp_dwe),

    .txbufstatus0_b1    (gtp_txbufstatus1),
    .txbufstatus1_b1    (gtp_txbufstatus1),
    .rxbufstatus0_b2    (gtp_rxbufstatus2),
    .rxbufstatus1_b2    (gtp_rxbufstatus2),

    .gtpreset0          (gtp_tr0_reset),
    .gtpreset1          (gtp_tr1_reset),

    .resetdone0         (gtp_resetdone),
    .rxreset0           (gtp_tr0_rxreset   ),
    .rxbufreset0        (gtp_tr0_rxbufreset),
    .rxcdrreset0        (gtp_tr0_rxcdrreset),
    
    .resetdone1         (gtp_resetdone),
    .rxreset1           (gtp_tr1_rxreset   ),
    .rxbufreset1        (gtp_tr1_rxbufreset),
    .rxcdrreset1        (gtp_tr1_rxcdrreset),

    .txreset0           (gtp_tr0_txreset),
    .txreset1           (gtp_tr1_txreset)
   );



assign rx_bit_rate = rx_m_int;

endmodule

