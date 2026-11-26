//------------------------------------------------------------------------------ 
// Copyright (c) 2006 Xilinx, Inc. 
// All Rights Reserved 
//------------------------------------------------------------------------------ 
//   ____  ____ 
//  /   /\/   / 
// /___/  \  /   Vendor: Xilinx 
// \   \   \/    Author: John F. Snow, Advanced Product Division, Xilinx, Inc.
//  \   \        Filename: $RCSfile: sd_aes_demux_infsm.v,rcs $
//  /   /        Date Last Modified:  $Date: 2006-03-28 08:50:54-07 $
// /___/   /\    Date Created: Mar 15, 2006 
// \   \  /  \ 
//  \___\/\___\ 
// 
//
// Revision History: 
// $Log: sd_aes_demux_infsm.v,rcs $
// Revision 1.0  2006-03-28 08:50:54-07  jsnow
// Initial release
//
//------------------------------------------------------------------------------ 
//
//     XILINX IS PROVIDING THIS DESIGN, CODE, OR INFORMATION "AS IS"
//     SOLELY FOR USE IN DEVELOPING PROGRAMS AND SOLUTIONS FOR
//     XILINX DEVICES.  BY PROVIDING THIS DESIGN, CODE, OR INFORMATION
//     AS ONE POSSIBLE IMPLEMENTATION OF THIS FEATURE, APPLICATION
//     OR STANDARD, XILINX IS MAKING NO REPRESENTATION THAT THIS
//     IMPLEMENTATION IS FREE FROM ANY CLAIMS OF INFRINGEMENT,
//     AND YOU ARE RESPONSIBLE FOR OBTAINING ANY RIGHTS YOU MAY REQUIRE
//     FOR YOUR IMPLEMENTATION.  XILINX EXPRESSLY DISCLAIMS ANY
//     WARRANTY WHATSOEVER WITH RESPECT TO THE ADEQUACY OF THE
//     IMPLEMENTATION, INCLUDING BUT NOT LIMITED TO ANY WARRANTIES OR
//     REPRESENTATIONS THAT THIS IMPLEMENTATION IS FREE FROM CLAIMS OF
//     INFRINGEMENT, IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS
//     FOR A PARTICULAR PURPOSE.
//
//------------------------------------------------------------------------------ 
/*
This is the input state machine for the SD AES audio demultiplexer. It
processes each embedded audio packet found in the HANC interval. Audio samples
and extended data are written to the sample buffer. Audio control packets are
sent out without going through the sample buffer.

The STRICT_EXT_PKT_MODE parameter determines the policy for extended data
packets. If this parameter is 1, an extended data packet must immediately
follow the associated audio data packet. If this parameter is 0, the extended
data packet must still be the next ANC packet, but it can be separated from
audio data packet by unused HANC data.

The WADDR_WIDTH parameter specifies the width of the sample buffer write
address path. The default width is 9-bits corresponding to a 512-sample deep
buffer.
*/
//------------------------------------------------------------------------------

`timescale 1 ps / 1ps

module sd_aes_demux_infsm
#(  parameter                       WADR_WIDTH = 9, // RAM write address width
    parameter                       STRICT_EXT_PKT_MODE = 1)
(   input  wire                     clk,            // clock input
    input  wire                     rst,            // async reset
    input  wire                     ce,             // clock enable
    input  wire                     adf,            // ADF detect
    input  wire                     sav,            // SAV detect
    input  wire                     ignore_cs_errs, // if 1, audio samples will
                                                    //   be retained if packet
                                                    //   has a checksum error
    input  wire [8:0]               din,            // input data (9 LSBs)
    output reg                      drop_pkt_err,   // 1 = input audio packet dropped
    output reg  [2:0]               drop_pkt_code,  // reason for dropped packet
    output reg                      ld_fmt_reg0,    // load RAM input format reg 0
    output reg                      ld_fmt_reg1,    // load RAM input format reg 1
    output reg                      ld_fmt_reg2,    // load RAM input format reg 2
    output reg                      ld_ext_reg,     // load extended data RAM in reg
    output reg                      ld_dbn_reg,     // load the audio DBN reg
    output reg                      clr_ext_reg,    // clear extended data RAM in reg
    output reg                      wr_audio_ram,   // write audio RAM
    output reg                      wr_ext_ram,     // write ext data RAM
    output wire                     sf,             // subframe indicator
    output wire [1:0]               group,          // audio group
    output wire [WADR_WIDTH-1:0]    wr_addr,        // audio sample RAM write address
    output wire [WADR_WIDTH-1:0]    wr_pointer,     // write pointer to output FSM
    output wire                     cs_err,         // checksum error flag
    output reg                      pkt_start,      // start of packet flag
    output wire                     audio_did,      // current DID value is an audio-related packet
    output wire [1:0]               group_now,      // audio group only valid during DID
    output reg                      cs_word,        // current word is CS word
    output reg                      ctrl_pkt_strobe,// control packet data strobe
    output wire [4:0]               ctrl_pkt_word); // control packet word number

localparam MSB_STATE = 4;                           // MSB of state number
localparam MSB_ADR = WADR_WIDTH - 1;                // MSB of RAM address

//
// These parameters define the dropped packet error codes.
//
localparam DROP_PKT_NO_ERR          = 3'b000;
localparam DROP_PKT_INVALID_DC      = 3'b001;
localparam DROP_EXTPKT_INVALID_DC   = 3'b010;
localparam DROP_CTLPKT_INVALID_DC   = 3'b011;
localparam DROP_PKT_SAV_INTERRUPT   = 3'b100;
localparam DROP_PKT_ADF_INTERRUPT   = 3'b101;
localparam DROP_PKT_CS_ERR          = 3'b110;

//------------------------------------------------------------------------------
// Internal signal definitions
//

// FSM state registers
reg  [MSB_STATE:0]  current_state;          // FSM current state
reg  [MSB_STATE:0]  next_state;             // FSM next state

// RAM write address generation signals
reg  [MSB_ADR:0]    wp;                     // base write pointer
reg  [MSB_ADR:0]    sample;                 // sample counter
reg  [MSB_ADR:1]    xsample;                // extended data sample counter
wire [MSB_ADR:0]    address;                // current RAM write address
reg                 ld_wp;                  // 1 = load wp with address
reg                 clr_sample;             // 1 = clear sample to zero
reg                 inc_sample;             // 1 = increment sample by 1
reg                 clr_xsample;            // 1 = clear xsample to zero
reg                 inc_xsample;            // 1 = increment xsample by 2
wire [MSB_ADR:0]    sample_mux;             // muxes between sample and xsample
reg                 sample_mux_sel;         // 0 = sample, 1 = xsample
                
// Word counter and control
wire                dc_eq_0;                // input DC value equals zero
reg                 ld_word;                // load word counter
reg                 dec_word;               // decrement word counter by 1
reg  [7:0]          word;                   // word counter
wire                word_eq_0;              // word counter equals zero
wire                aud_dc_err;             // 1 if dc is not a multiple of 6
wire                ext_dc_err;             // 1 if dc * 2 is not equal to sample
wire                ctrl_dc_err;            // 1 if dc != 18
reg  [2:0]          mult6_msb_grp;          // multiple of 6 detector intermediate
wire [2:0]          mult6_lsb_ok;           // multiple of 6 detector intermediate

// Packet checksum checking
reg  [8:0]          cs;                     // checksum calculation register
reg                 ld_cs;                  // ld cs register without add
reg                 do_cs;                  // generate cs
reg                 chk_cs;                 // check CS for errors

// Internal flags
reg                 inpkt;                  // 1 when packet is being processed
reg                 set_inpkt;              // sets the inpkt flag
reg                 clr_inpkt;              // clears the inpkt flag
reg                 pend;                   // audio packet pending flag
reg                 set_pend;               // sets the inpkt flag
reg                 clr_pend;               // clears the inpkt flag

// DID decoder outputs
wire                audio_pkt;              // 1 when DID = audio packet
wire                ext_pkt;                // 1 when DID = ext data packet
wire                ctrl_pkt;               // 1 when DID = audio control packet
wire                aes_pkt;                // 1 when either audio or ext packet
wire [1:0]          grp;                    // decoded audio group code
reg  [1:0]          grp_reg;                // holds audio packet group code
reg                 grp_err;                // holds ext & audio packet group mismatch flag
reg                 ld_grp_reg;             // loads the grp and grp_err registers
reg                 did_word;

// Control packet signals
reg                 clr_ctrlpkt_cntr;       // clears ctrl_pkt_cntr
reg                 inc_ctrlpkt_cntr;       // increments ctrl_pkt_cntr
reg  [4:0]          ctrl_pkt_cntr;          // control packet word counter

//
// State machine state assignments
//
localparam [MSB_STATE:0]
    STATE_SAV       = 5'd0,
    STATE_ADF       = 5'd1,
    STATE_DID       = 5'd2,
    STATE_DBN       = 5'd3,
    STATE_DC        = 5'd4,
    STATE_AUD1      = 5'd5,
    STATE_AUD2      = 5'd6,
    STATE_AUD3      = 5'd7,
    STATE_AUD4      = 5'd8,
    STATE_CS        = 5'd9,
    STATE_CS2       = 5'd10,
    STATE_ADFX      = 5'd11,
    STATE_ADFX2     = 5'd12,
    STATE_ADFX3     = 5'd13,
    STATE_DBNEX     = 5'd14,
    STATE_DCEX      = 5'd15,
    STATE_EXT1      = 5'd16,
    STATE_EXT2      = 5'd17,
    STATE_CSEX      = 5'd18,
    STATE_DIDX      = 5'd19,
    STATE_PEND1     = 5'd20,
    STATE_PEND2     = 5'd21,
    STATE_PEND3     = 5'd22,
    STATE_DBNC      = 5'd23,
    STATE_DCC       = 5'd24,
    STATE_CTRL      = 5'd25,
    STATE_CSC       = 5'd26,
    STATE_ADFX4     = 5'd27;


//------------------------------------------------------------------------------
// Finite state machine
//

//
// Current state register: The current state register normally loads with
// the next_state value every clock cycle (when ce is asserted). However, there
// are three exception cases that can occur. 1) On asynchronous reset, go to
// STATE_ADF. 2) On assertion of the sav input, go to STATE_SAV. 3) On
// assertion of the ADF flag while we are currently processing another packet,
// go to STATE_DIDX. By handling the exception processing here, it greatly
// simplifies the next state coding.
//
always @ (posedge clk or posedge rst)
    if (rst)
        current_state <=  STATE_ADF;
    else if (ce)
        if (sav)
            current_state <= STATE_SAV;
        else if (adf & inpkt)
            current_state <= STATE_DIDX;
        else if (adf & ~inpkt)
            current_state <= STATE_DID;
        else
            current_state <= next_state;

//
// Next state logic: For each possible state, determine the next state. 
//
always @ *
    case (current_state)

        STATE_SAV:      // Enter this state at the end of the HANC. 
            next_state <= STATE_ADF;

        STATE_ADF:      // Wait for ADF marking beginning of ancillary packet   
            if (adf)
                next_state <= STATE_DID;
            else
                next_state <= STATE_ADF;

        STATE_DID:      // Start of packet processing, decode DID and branch
            if (audio_pkt)
                next_state <= STATE_DBN;
            else if (ext_pkt)
                next_state <= STATE_DBNEX;
            else if (ctrl_pkt)
                next_state <= STATE_DBNC;
            else
                next_state <= STATE_ADFX;

        STATE_DBN:      // Audio: Ignore DBN word
            next_state <= STATE_DC;

        STATE_DC:       // Audio: Load data count value into word counter
            if (dc_eq_0)
                next_state <= STATE_CS2;
            else if (aud_dc_err)
                next_state <= STATE_ADFX2;
            else
                next_state <= STATE_AUD1;

        STATE_AUD1:     // Audio: audio sample word 1 (first audio sample only)
            next_state <= STATE_AUD2;

        STATE_AUD2:     // Audio: audio sample word 2
            next_state <= STATE_AUD3;

        STATE_AUD3:     // Audio: audio sample word 3
            if (word_eq_0)
                next_state <= STATE_CS;
            else
                next_state <= STATE_AUD4;

        STATE_AUD4:     // Audio: audio sample word 1 (all samples but first)
            next_state <= STATE_AUD2;

        STATE_CS:       // Audio: checksum and end of packet normal
            if (STRICT_EXT_PKT_MODE == 1 && ~adf)
                next_state <= STATE_PEND1;
            else
                next_state <= STATE_ADF;

        STATE_CS2:      // Audio: checksum and end of packet DC was 0
            next_state <= STATE_ADF;

        STATE_PEND1:    // STRICT mode: First state of ext packet ADF
            if (adf)
                next_state <= STATE_DID;
            else
                next_state <= STATE_PEND2;

        STATE_PEND2:    // STRICT mode: Second state of ext packet ADF 
            if (adf)
                next_state <= STATE_DID;
            else
                next_state <= STATE_PEND3;

        STATE_PEND3:    // STRICT mode: Third state of ext packet ADF
            if (adf)
                next_state <= STATE_DID;
            else
                next_state <= STATE_ADFX;

        STATE_ADFX:     // Clean up after ext data packet processing
            if (adf)
                next_state <= STATE_DID;
            else
                next_state <= STATE_ADF;

        STATE_ADFX2:    // Clean up after DC error in audio packet
            if (adf)
                next_state <= STATE_DID;
            else
                next_state <= STATE_ADF;

        STATE_ADFX3:    // Clean up after DC error or group error in ext packet
            if (adf)
                next_state <= STATE_DID;
            else
                next_state <= STATE_ADF;

        STATE_ADFX4:    // Clean up after DC error in control packet
            if (adf)
                next_state <= STATE_DID;
            else
                next_state <= STATE_ADF;

        STATE_DBNEX:    // Ext data: ignore DBN word
            if (grp_err)
                next_state <= STATE_ADFX;
            else
                next_state <= STATE_DCEX;

        STATE_DCEX:     // Ext data: load data count value into word counter
            if (dc_eq_0)
                next_state <= STATE_CS2;
            else if (ext_dc_err)
                next_state <= STATE_ADFX3;
            else
                next_state <= STATE_EXT1;

        STATE_EXT1:     // Ext data: process first data word of packet
            if (word_eq_0)
                next_state <= STATE_CSEX;
            else
                next_state <= STATE_EXT2;

        STATE_EXT2:     // Ext data: process all data words except first
            if (word_eq_0)
                next_state <= STATE_CSEX;
            else
                next_state <= STATE_EXT2;

        STATE_CSEX:     // Ext data: checksum and end of packet
            next_state <= STATE_ADFX;

        STATE_DIDX:     // Jump to here on unexpected ADF
            if (audio_pkt)
                next_state <= STATE_DBN;
            else if (ext_pkt)
                next_state <= STATE_DBNEX;
            else
                next_state <= STATE_ADFX;

        STATE_DBNC:     // Ctrl packet: ignore DBN word
            next_state <= STATE_DCC;

        STATE_DCC:      // Ctrl packet: load data count value into word counter
            if (dc_eq_0)
                next_state <= STATE_CS2;
            else if (ctrl_dc_err)
                next_state <= STATE_ADFX4;
            else
                next_state <= STATE_CTRL;
            
        STATE_CTRL:     // Ctrl packet: handle all words of control packet here
            if (word_eq_0)
                next_state <= STATE_CSC;
            else
                next_state <= STATE_CTRL;
            
        STATE_CSC:      // Ctrl packet: checksum
            next_state <= STATE_ADF;

        default:    
            next_state <= STATE_ADF;
    endcase

//
// Output signal decoder: All outputs are given a default value which can
// overridden in any state.
//
always @ *
begin
    // external outputs
    ld_fmt_reg0       <= 1'b0;
    ld_fmt_reg1       <= 1'b0;
    ld_fmt_reg2       <= 1'b0;
    ld_ext_reg        <= 1'b0;
    ld_dbn_reg        <= 1'b0;
    clr_ext_reg       <= 1'b0;
    wr_audio_ram      <= 1'b0;
    wr_ext_ram        <= 1'b0;
    drop_pkt_err      <= 1'b0;
    drop_pkt_code     <= DROP_PKT_NO_ERR;
    pkt_start         <= 1'b0;
    ctrl_pkt_strobe   <= 1'b0;
    did_word          <= 1'b0;
    cs_word           <= 1'b0;

    // internal control signals
    sample_mux_sel    <= 1'b0;
    ld_wp             <= 1'b0;  // this is always contingent on pend being set
    clr_sample        <= 1'b0;
    inc_sample        <= 1'b0;
    clr_xsample       <= 1'b0;
    inc_xsample       <= 1'b0;
    ld_word           <= 1'b0;
    dec_word          <= 1'b0;
    ld_cs             <= 1'b0;
    do_cs             <= 1'b0;
    chk_cs            <= 1'b0;
    set_inpkt         <= 1'b0;
    clr_inpkt         <= 1'b0;
    set_pend          <= 1'b0;
    clr_pend          <= 1'b0;
    ld_grp_reg        <= 1'b0;
    clr_ctrlpkt_cntr  <= 1'b0;
    inc_ctrlpkt_cntr  <= 1'b0;


    case (current_state)
        
        STATE_SAV:      
            begin
                ld_wp           <= 1'b1;    // conditional on pend flag
                clr_pend        <= 1'b1;
                clr_inpkt       <= 1'b1;
                    
                if (inpkt) begin
                    drop_pkt_err    <= 1'b1;
                    drop_pkt_code   <= DROP_PKT_SAV_INTERRUPT;
                end
            end

        STATE_ADF:      
            clr_inpkt           <= 1'b1;

        STATE_DID:      
            begin   
                set_inpkt       <= 1'b1;
                ld_cs           <= 1'b1;
                ld_grp_reg      <= 1'b1;
                did_word        <= 1'b1;
            end

        STATE_DIDX:     
            begin
                set_inpkt       <= 1'b1;
                ld_cs           <= 1'b1;
                ld_grp_reg      <= 1'b1;
                did_word        <= 1'b1;
                drop_pkt_err    <= 1'b1;
                drop_pkt_code   <= DROP_PKT_ADF_INTERRUPT;
            end

        STATE_DBN:
            begin       
                do_cs           <= 1'b1;
                ld_wp           <= 1'b1;
                clr_pend        <= 1'b1;
                ld_dbn_reg      <= 1'b1;
            end

        STATE_DC:       
            begin
                do_cs           <= 1'b1;
                ld_word         <= 1'b1;
                clr_sample      <= 1'b1;
                clr_pend        <= 1'b1;
            end
                        
        STATE_AUD1:     
            begin
                do_cs           <= 1'b1;
                ld_fmt_reg0     <= 1'b1;
                clr_ext_reg     <= 1'b1;
                dec_word        <= 1'b1;
                pkt_start       <= 1'b1;
            end
                        
        STATE_AUD2:     
            begin
                do_cs           <= 1'b1;
                ld_fmt_reg1     <= 1'b1;
                dec_word        <= 1'b1;
            end
        
        STATE_AUD3:     
            begin
                do_cs           <= 1'b1;
                ld_fmt_reg2     <= 1'b1;
                dec_word        <= 1'b1;
            end
            
        STATE_AUD4:     
            begin
                do_cs           <= 1'b1;
                ld_fmt_reg0     <= 1'b1;
                dec_word        <= 1'b1;
                wr_audio_ram    <= 1'b1;
                wr_ext_ram      <= 1'b1;
                inc_sample      <= 1'b1;
            end

        STATE_CS:       
            begin
                chk_cs          <= 1'b1;
                wr_audio_ram    <= 1'b1;
                wr_ext_ram      <= 1'b1;
                set_pend        <= 1'b1;
                clr_inpkt       <= 1'b1;
                inc_sample      <= 1'b1;
                cs_word         <= 1'b1;

                if (cs_err & ~ignore_cs_errs) begin
                    drop_pkt_err    <= 1'b1;
                    drop_pkt_code   <= DROP_PKT_CS_ERR;
                end
            end

        STATE_CS2:      
            begin
                chk_cs          <= 1'b1;
                clr_inpkt       <= 1'b1;
                cs_word         <= 1'b1;
            end

        STATE_ADFX:     
            begin
                ld_wp           <= 1'b1;
                clr_pend        <= 1'b1;
                clr_inpkt       <= 1'b1;
            end

        STATE_ADFX2:    
            begin
                clr_pend        <= 1'b1;
                clr_inpkt       <= 1'b1;
                drop_pkt_err    <= 1'b1;
                drop_pkt_code   <= DROP_PKT_INVALID_DC;
            end
        
        STATE_ADFX3:    
            begin
                ld_wp           <= 1'b1;
                clr_pend        <= 1'b1;
                clr_inpkt       <= 1'b1;
                drop_pkt_err    <= 1'b1;
                drop_pkt_code   <= DROP_EXTPKT_INVALID_DC;
            end
                
        STATE_ADFX4:    
            begin
                clr_pend        <= 1'b1;
                clr_inpkt       <= 1'b1;
                drop_pkt_err    <= 1'b1;
                drop_pkt_code   <= DROP_CTLPKT_INVALID_DC;
            end
                                
        STATE_DBNEX:    
            do_cs               <= 1'b1;

        STATE_DCEX:     
            begin
                ld_word         <= 1'b1;
                clr_xsample     <= 1'b1;
                do_cs           <= 1'b1;
            end

        STATE_EXT1:     
            begin
                do_cs           <= 1'b1;
                ld_ext_reg      <= 1'b1;
                dec_word        <= 1'b1;
            end

        STATE_EXT2:     
            begin
                do_cs           <= 1'b1;
                ld_ext_reg      <= 1'b1;
                sample_mux_sel  <= 1'b1;
                wr_ext_ram      <= 1'b1;
                inc_xsample     <= 1'b1;
                dec_word        <= 1'b1;
            end

        STATE_CSEX:     
            begin
                chk_cs          <= 1'b1;
                sample_mux_sel  <= 1'b1;
                wr_ext_ram      <= 1'b1;
                clr_inpkt       <= 1'b1;
                cs_word         <= 1'b1;
            end

        STATE_DBNC:
            begin       
                do_cs           <= 1'b1;
                ld_wp           <= 1'b1;
                clr_pend        <= 1'b1;
            end

        STATE_DCC:      
            begin
                do_cs           <= 1'b1;
                clr_ctrlpkt_cntr<= 1'b1;
                ld_word         <= 1'b1;
            end
        
        STATE_CTRL:
            begin
                ctrl_pkt_strobe <= 1'b1;
                inc_ctrlpkt_cntr<= 1'b1;
                dec_word        <= 1'b1;
            end

        STATE_CSC:
            cs_word             <= 1'b1;
    endcase
end

//------------------------------------------------------------------------------
// RAM write address generation logic
//
// The packet RAM is used as a ring buffer to hold the audio samples as they
// are processed. It is a dual port memory with a write side and a read side.
//
// The RAM write address generator use the wp (write pointer) register as a
// base address that points to the first location in the RAM of the current 
// packet. The sample counter is cleared to zero at the beginning of the 
// packet and increments by one when each sample has been written to the
// RAM. The write address used during audio packet processing is always
// wp + sample.
//
// To output a packet, the wp is loaded with a new address, one more than the
// address of the last sample of the just processed packet. This is done by 
// loading wp with wp + sample. However, this is not done until it is clear 
// that there is not an extended data packet associated with the audio packet.
// Any packet can be discarded at any time prior to the wp being loaded with 
// wp + sample because wp always points to the beginning of the packet's RAM 
// location until wp is updated to output the packet.
//
// If an extended data packet follows the audio packet, the wp is not updated
// until after the extended data packet is processed. So, during extended data
// packet processing, wp still points to the beginning of the packet in the 
// RAM. Extended data words are written to a separate RAM, but at the
// same addresses as used for the audio samples of the associated packet. The
// RAM address is calculated as wp + xsample. The xsample register is cleared
// at the beginning of the extended data packet processing and increments by
// two as each word is processed. This is because each extended data word
// provides extended data for two audio samples.
//

//
// Write pointer register: Loads with the address (wp + sample) when ld_wp
// is asserted. Note, however, that the wp is only loaded by ld_wp if the
// pend flag is also asserted. This is because ld_wp is asserted in some
// states without regard to whether an audio packet is pending in the buffer
// or not. Disabling the update of the wp register when pend is not 
// asserted simplifies the state machine.
//
always @ (posedge clk or posedge rst)
    if (rst)
        wp <= 0;
    else if (ce)
        if (ld_wp & pend)
            wp <= address;
        
//
// Sample counter: Loads with zero when clr_sample is asserted and increments
// by one when inc_sample is asserted.
//
always @ (posedge clk)
    if (ce) begin
        if (clr_sample)
            sample <= 0;
        else if (inc_sample)
            sample <= sample + 1;
    end

//
// Ext sample counter: Loads with zero when clear_xsample is asserted and
// increments by one when inc_xsample is asserted. Note that xsample is one
// bit less than the full width of the address related data path. The LSB is
// assumed to always be zero, so when xsample increments by 1, the address
// actually is incremented by 2.
//
always @ (posedge clk)
    if (ce) begin
        if (clr_xsample)
            xsample <= 0;
        else if (inc_xsample)
            xsample <= xsample + 1;
    end

//
// Final write address generation: The sample mux selects either the sample
// counter of the xsample counter to be added to the wp register to form
// the RAM write address.
//
assign sample_mux   = sample_mux_sel ? {xsample, 1'b0} : sample;
assign address      = sample_mux + wp;

//
// Output port assignments
//
assign wr_pointer = wp;
assign wr_addr    = address;
assign sf         = sample[0];

//------------------------------------------------------------------------------
// Word counter
//
// The word counter loads from the DC word of the packet and is decremented as
// each user data word of the packet is processed. When the word counter
// reaches zero, the processing of the packet is finished. 
//
// The word counter loads the value of DC-1 when the ld_word signal is asserted.
// A comparator asserts word_eq_0 when the word counter reaches zero. Another
// comparator asserts dc_eq_0 if the input DC word equals zero. This is
// necessary because it is legal for the packet to have zero user data words,
// in which case the DC word is set to zero. The state machine needs to check
// for this case to avoid processing nonexistent user data words.
//
// Two other checks are done on the DC value as it is input. When the DC is
// from an audio packet, the DC value is checked to see if it is a multiple of
// 6. If it is not, the aud_dc_err signal is asserted. This allows the state
// machine to know ahead of time if the audio packet has incomplete samples.
// When the DC word is part of an extended data packet, the DC value is checked
// to see if it is exactly half the value of the sample counter. If it is not,
// the the extended data packet doesn't have the right number of user data words
// for to match the number of audio samples that were in the preceding audio
// packet. In this case the ext_dc_err signal is asserted.
//

//
// Word counter: Load data count from din port when ld_word is asserted.
// Decrement by one when dec_word is asserted.
//
always @ (posedge clk)
    if (ce) begin
        if (ld_word)
            word <= din[7:0] - 8'd1;
        else if (dec_word)
            word <= word - 8'd1;
        end

//
// dc_eq_0 comparator: Assert dc_eq_0 when the input data count on the din bus
// is zero.
//
assign dc_eq_0 = din[7:0] == 8'd0;

//
// word_eq_0 comparator: Assert word_eq_0 when word counter is zero.
//
assign word_eq_0 = word == 8'd0;

//
// Packet DC checking: For audio packets, the DC value is checked to see if 
// the data count value is a multiple of 6. This calculation is optimized for 
// 4-input LUT implementation. Because the multiples of 6 follow a repeatable 
// pattern in binary, we can take advantage of this to optimize the test. The 
// pattern repeats at intervals of 48 (30h). First, the MS three bits are 
// examined to determine which of three code groups the value falls into. The 
// group is indicated by asserting a unary mult6_msb_grp bit. Once the group 
// is determine, bits[3:1] are used to determine if these bits match the 
// multiple of 6 pattern for the msb group. The final output signal is 
// qualified by the LSB, which must be 0 for the value to be a multiple of 6.
//
// For extended data packets, the DC value is checked to see if it is equal to
// one half the number of samples found in the previously processed audio
// packet.
//
// The aud_dc_err and ext_dc_err signals are used internally by the FSM. 
//
always @ *
    case (din[7:4])
        4'h0:   mult6_msb_grp <= 3'b001;
        4'h1:   mult6_msb_grp <= 3'b010;
        4'h2:   mult6_msb_grp <= 3'b100;

        4'h3:   mult6_msb_grp <= 3'b001;
        4'h4:   mult6_msb_grp <= 3'b010;
        4'h5:   mult6_msb_grp <= 3'b100;

        4'h6:   mult6_msb_grp <= 3'b001;
        4'h7:   mult6_msb_grp <= 3'b010;
        4'h8:   mult6_msb_grp <= 3'b100;

        4'h9:   mult6_msb_grp <= 3'b001;
        4'ha:   mult6_msb_grp <= 3'b010;
        4'hb:   mult6_msb_grp <= 3'b100;

        4'hc:   mult6_msb_grp <= 3'b001;
        4'hd:   mult6_msb_grp <= 3'b010;
        4'he:   mult6_msb_grp <= 3'b100;
        
        4'hf:   mult6_msb_grp <= 3'b001;
    endcase

assign mult6_lsb_ok[0] = (din[3:1] == 3'd0 || din[3:1] == 3'd3 || 
                          din[3:1] == 3'd6) & mult6_msb_grp[0];

assign mult6_lsb_ok[1] = (din[3:1] == 3'd1 || din[3:1] == 3'd4 || 
                          din[3:1] == 3'd7) & mult6_msb_grp[1];

assign mult6_lsb_ok[2] = (din[3:1] == 3'd2 || din[3:1] == 3'd5)
                         & mult6_msb_grp[2];

assign aud_dc_err   = ~(|mult6_lsb_ok & ~din[0]);
assign ext_dc_err   = {din[7:0], 1'b0} != sample;
assign ctrl_dc_err  = din[7:0] != 8'd18;

//------------------------------------------------------------------------------
// Checksum checking
//
// This logic checks the packet checksums for errors. The cs register is
// loaded initially with the first word of the checksum calculation when 
// ld_cs is asserted. All subsequent words of the checksum calculation are
// added to the current contents of the cs register when do_cs is asserted.
// When chk_cs is asserted, the cs register is compared to the incoming CS
// value on the din port and cs_err is asserted if they do not match.
//

always @ (posedge clk)
     if (ce) begin
        if (ld_cs)
            cs <= din[8:0];
        else if (do_cs)
            cs <= cs + din[8:0];
    end

assign cs_err = chk_cs & (cs != din[8:0]);

//------------------------------------------------------------------------------
// Internal flags
//

//
// inpkt flag: asserted while processing an audio or ext data packet. This flag
// is used by the exception logic to determine if an unexpected ADF is found
// while in the middle of processing a packet.
//
always @ (posedge clk or posedge rst)
    if (rst)
        inpkt <= 1'b0;
    else if (ce) begin
        if (set_inpkt)
            inpkt <= 1'b1;
        else if (clr_inpkt)
            inpkt <= 1'b0;
    end

//
// pend flag: asserted if there are valid audio samples in RAM waiting to be
// output. The FSM uses this flag to keep track of whether there valid audio
// samples stored in the RAM that are waiting for an extended data packet.
// The pending flag will not be set if the there is a cs_err and the
// ingore_cs_err input is low.
//
always @ (posedge clk or posedge rst)
    if (rst)
        pend <= 1'b0;
    else if (ce) begin
        if (set_pend & (ignore_cs_errs | ~cs_err))
            pend <= 1'b1;
        else if (clr_pend)
            pend <= 1'b0;
    end

//------------------------------------------------------------------------------
// DID decoder
//
// This code determines if the DID word indicates an audio packet, extended
// data packet, or other.
//
assign aes_pkt   = &din[7:3];
assign audio_pkt = aes_pkt & din[0];
assign ext_pkt   = aes_pkt & ~din[0];
assign ctrl_pkt  = din[7:2] == 6'h3b;
assign audio_did = (aes_pkt | ctrl_pkt) & did_word;
         
//------------------------------------------------------------------------------
// Audio group logic
//
// The signal grp indicates the audio group number when the DID word is present
// on the input. The grp_reg is loaded during this state and holds the group
// number. During the DID state of the extended data packet, the contents of
// grp_reg (from the previous audio packet) is compared to the grp code from
// DID word of the extended data packet to determine if they match. If they
// don't, the grp_err register is loaded. This signal is examined during the
// next clock cycle by the FSM to detect the group mismatch.
//
assign grp = aes_pkt ? ~din[2:1] : ~din[1:0];

always @ (posedge clk)
    if (ce & ld_grp_reg)
        grp_reg <= grp;
        
always @ (posedge clk)
    if (ce & ld_grp_reg)
        grp_err <= grp != grp_reg;
        
assign group = grp_reg;      
assign group_now = grp;
             
//------------------------------------------------------------------------------
// Control packet word counter
//
// This counter is reset to zero when clr_ctrlpkt_ctnr is asserted by the FSM.
// It increments when the FSM asserts inc_ctrlpkt_cntr. This counter is used
// to generate the current control packet word count on the output of the
// demux module.
//
always @ (posedge clk)
    if (ce)
    begin
        if (clr_ctrlpkt_cntr)
            ctrl_pkt_cntr <= 0;
        else if (inc_ctrlpkt_cntr)
            ctrl_pkt_cntr <= ctrl_pkt_cntr + 1;
    end

assign ctrl_pkt_word = ctrl_pkt_cntr;

endmodule
