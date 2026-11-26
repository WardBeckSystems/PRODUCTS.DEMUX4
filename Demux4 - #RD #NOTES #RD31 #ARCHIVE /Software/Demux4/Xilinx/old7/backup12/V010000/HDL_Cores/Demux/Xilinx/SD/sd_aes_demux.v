//------------------------------------------------------------------------------ 
// Copyright (c) 2006 Xilinx, Inc. 
// All Rights Reserved 
//------------------------------------------------------------------------------ 
//   ____  ____ 
//  /   /\/   / 
// /___/  \  /   Vendor: Xilinx 
// \   \   \/    Author: John F. Snow, Advanced Product Division, Xilinx, Inc.
//  \   \        Filename: $RCSfile: sd_aes_demux.v,rcs $
//  /   /        Date Last Modified:  $Date: 2006-03-28 08:47:35-07 $
// /___/   /\    Date Created: Mar 15, 2006 
// \   \  /  \ 
//  \___\/\___\ 
// 
//
// Revision History: 
// $Log: sd_aes_demux.v,rcs $
// Revision 1.0  2006-03-28 08:47:35-07  jsnow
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
This is the basic AES demultiplexer module. It is the basis for all of the 
wrapper modules supporting various numbers of video streams. This basic 
module can support up to 16 input video streams if only the HANC data for those 
streams is processed and the input clock rate is high enough.
*/
//------------------------------------------------------------------------------

`timescale 1 ps / 1ps

module sd_aes_demux
#(  parameter           STRICT_EXT_PKT_MODE = 1)    // bit width of timeout counter
(
//
// Input clock and control signals
//
    input  wire         clk,            // input clock
    input  wire         rst,            // async reset
    input  wire         in_ce,          // input side clock enable
    input  wire         out_ce,         // output side clock enable
    input  wire         ignore_cs_errs, // if 1, audio samples will be retained
//                                      // if packet has a checksum error
// Input video data
//
    input  wire         adf,            // ADF detect
    input  wire         sav,            // SAV detect: asserted on SAV XYZ word
    input  wire [9:0]   din,            // input video data
    input  wire [3:0]   stream_in,      // stream number
//
// Output data and handshaking
//
    output reg          sf,             // 0 = subframe 0, 1 = subframe 1
    output reg  [23:0]  audio,          // audio sample
    output wire         audio_is_24b,   // 1=24-bit audio, 0=20-bit audio
    output wire [3:0]   stream_out,     // output stream number
    output wire [1:0]   audio_group,    // audio group number
    output reg          channel_pair,   // indicates channel pair in audio group
    output reg          chan,           // channel bit
    output reg          z,              // Z flag
    output reg          c,              // channel status bit
    output reg          u,              // user data bit
    output reg          v,              // valid bit
    output reg  [7:0]   dbn,            // audio packet data block number
    output reg          parity_err,     // parity error
    output wire         output_ready,   // 1 = output data is ready
    input  wire         output_ack,     // 1 = output data acknowledge
//
// Group/channel pair present flags: For each possible input video stream, there
// is an output port consisting of 8 bits, one bit for each channel pair in each
// possible audio group for that stream. These bits indicate whether each
// channel pair in each audio group has been detected. These bits are "sticky".
// Once a channel pair has been detected, its status signal will stay set until
// the clr_grp_present input is asserted. Each stream has a clr_present input
// that is used to clear its present flags.
//
    input  wire [15:0]  clr_present,    // clear inputs for present flags
    output wire [7:0]   strm0_present,  // group & ch pairs present stream0
    output wire [7:0]   strm1_present,  // group & ch pairs present stream1
    output wire [7:0]   strm2_present,  // group & ch pairs present stream2
    output wire [7:0]   strm3_present,  // group & ch pairs present stream3
    output wire [7:0]   strm4_present,  // group & ch pairs present stream4
    output wire [7:0]   strm5_present,  // group & ch pairs present stream5
    output wire [7:0]   strm6_present,  // group & ch pairs present stream6
    output wire [7:0]   strm7_present,  // group & ch pairs present stream7
    output wire [7:0]   strm8_present,  // group & ch pairs present stream8
    output wire [7:0]   strm9_present,  // group & ch pairs present stream9
    output wire [7:0]   strm10_present, // group & ch pairs present stream10
    output wire [7:0]   strm11_present, // group & ch pairs present stream11
    output wire [7:0]   strm12_present, // group & ch pairs present stream12
    output wire [7:0]   strm13_present, // group & ch pairs present stream13
    output wire [7:0]   strm14_present, // group & ch pairs present stream14
    output wire [7:0]   strm15_present, // group & ch pairs present stream15
    
//
// Demux selection control
//
// These ports allow selection of which channel pairs are to be demuxed and
// output from the demux module. The fltr_stream port indicates the input stream
// currently being processed by the output state machine. This port can be used
// by external logic to specify, on the four input ports, which audio channel
// pairs are to be processed and output and which are to be ignored. There is
// a 2-bit input port for each of the four audio groups with one bit for each
// channel pair in the group. To enable a channel pair for processing and
// output, its input bit must be '1'.
//
    output wire [3:0]   fltr_stream,    // stream number for filtering info
    input  wire [1:0]   fltr_pairs_grp1,// active channel pairs for audio grp 1
    input  wire [1:0]   fltr_pairs_grp2,// active channel pairs for audio grp 2
    input  wire [1:0]   fltr_pairs_grp3,// active channel pairs for audio grp 3
    input  wire [1:0]   fltr_pairs_grp4,// active channel pairs for audio grp 4

//
// Packet related signals
//
// These ports indicate packet error conditions.
//
// drop_pkt_err is asserted by the input state machine if it drops a packet
// because of an error condition. The reason for the dropped packet is indicated
// on the drop_pkt_code port. These signals are controlled by the input state
// machine.
//
// The pkt_start signal is asserted by the output state machine coincident with
// the first sample from each audio packet. pkt_cs_err is asserted by the
// output state machine coincident with the last sample of an audio packet when
// that packet has a checksum error.
//
    output wire         drop_pkt_err,   // an input packet was dropped
    output wire [2:0]   drop_pkt_code,  // reason for dropped packet
    output reg          pkt_cs_err,     // CS error detected in saved packet
                                        //   (only when ignore_cs_errs == 1)
    output reg          pkt_start,      // 1 on first sample of input packet

//
// Audio control packet outputs
//
// Control packet data is output from the demux as a series of 10-bit words.
// All 18 words of the payload portion of the audio control packet are output,
// including the two reserved words. The ctrl_pkt_strobe signal is asserted
// whenever a data word is output on ctrl_pkt_data. The audio group to which
// the audio control packet pertains is output on ctrl_pkt_group. A 5-bit
// value is output on ctrl_pkt_word, indicating which word of the control packet
// is being output at the current time.
//
// The audio control packet information is output by the input state machine.
// The control packet related outputs are enabled by in_ce, not out_ce. Control
// packet information could be output simultaneously with audio data. And,
// the stream that contains the audio control packet is indicated by stream_in,
// not stream_out.
//
    output wire         ctrl_pkt_strobe,// 1 when control packet data is output
    output wire [9:0]   ctrl_pkt_data,  // control packet data port
    output wire [1:0]   ctrl_pkt_group, // control packet audio group
    output wire [4:0]   ctrl_pkt_word,  // control packet word #

//
// These signals support audio packet deletion in the single stream case. They
// are used to control the audio packet deletion module.
//
    output wire         audio_did,      // current DID = embedded audio packet:
                                        // audio data, extended data, or control
    output wire [1:0]   group_now,      // decoded DID group code
    output wire         cs_word);       // current word is CS word
        
//------------------------------------------------------------------------------
// Local parameters
//

// ADR_WIDTH specifies the number of address bits used for the sample buffer
// address paths. The default value of 9 supports a buffer 512 samples deep.
// This value is passed to the input and output state machines to configure
// the size of the address generation logic. 
//Ali-Rem localparam ADR_WIDTH = 9;
localparam ADR_WIDTH = 11; //Ali-Add
localparam ADR_MSB = ADR_WIDTH - 1;

// The following parameters define the bit positions of the various fields as
// stored in the block RAM.
localparam ARAM_Z           = 0;
localparam ARAM_CHAN        = 1;
localparam ARAM_PAIR        = 2;
localparam ARAM_GRP_L       = 3;
localparam ARAM_GRP_M       = 4;
localparam ARAM_STM_L       = 5;
localparam ARAM_STM_M       = 7;
localparam ARAM_V           = 8;
localparam ARAM_U           = 9;
localparam ARAM_C           = 10;
localparam ARAM_AUD_L       = 11;
localparam ARAM_AUD_M       = 30;
localparam ARAM_P_ERR       = 31;
localparam ARAM_CS_ERR      = 32;
localparam ARAM_STM_MSB     = 33;
localparam ARAM_START       = 34;
localparam ARAM_SF          = 35;
localparam XRAM_SF1_L       = 0;
localparam XRAM_SF1_M       = 3;
localparam XRAM_SF2_L       = 4;
localparam XRAM_SF2_M       = 7;
localparam XRAM_A           = 8;
localparam XRAM_VALID       = 9;
localparam XRAM_DBN_L       = 10;
localparam XRAM_DBN_M       = 17;

//------------------------------------------------------------------------------
// Internal signal definitions
//

 
// RAM  signals 
wire [ADR_MSB:0]    wr_addr;                // BRAM write address
wire [ADR_MSB:0]    wp;                     // write pointer
wire [ADR_MSB:0]    rp;                     // read pointer
wire                empty;                  // 1 when ring buffer is empty
wire                wr_audio_ram;           // write enable for audio RAM
wire                wr_ext_ram;             // write enable for ext data RAM
wire [17:0]         ext_ram_out;            // ext data RAM output data
wire [35:0]         audio_ram_din;          // audio RAM input vector
wire [17:0]         ext_ram_din;            // ext data RAM input vector
wire [35:0]         aram_out;               // full 36-bits of RAM output
wire                ram_out_z;              // Z bit from RAM
wire                ram_out_chan;           // channel bit from RAM
wire                ram_out_pair;           // channel pair bit from RAM
wire [1:0]          ram_out_group;          // group number from RAM
wire [3:0]          ram_out_stream;         // stream number from RAM
wire                ram_out_v;              // V bit from RAM
wire                ram_out_u;              // U bit from RAM
wire                ram_out_c;              // C bit from RAM
wire [19:0]         ram_out_audio;          // 20-bit audio sample from RAM
wire                ram_out_p_err;          // parity error from RAM
wire                ram_out_cs_err;         // checksum error from RAM
wire                ram_out_start;          // packet start bit from RAM
wire                ram_out_sf;             // subframe bit from RAM
wire [3:0]          ram_out_ext_sf1;        // ext data for subframe 1 from RAM
wire [3:0]          ram_out_ext_sf2;        // ext data for subframe 2 from RAM
wire                ram_out_x_a;            // extended data A bit from RAM
wire                ram_out_x_valid;        // extended data valid from RAM
wire [7:0]          ram_out_dbn;            // DBN from RAM

// Input registers
reg  [9:0]          din_reg;                // video data input register
reg  [3:0]          stream_in_reg;          // input stream number register
reg                 sav_reg;                // SAV detected input register
reg                 adf_reg;                // ADF detected input register

// RAM input format registers and load enables
reg  [15:0]         fmt_reg0;               // RAM input format register 0
reg  [ 8:0]         fmt_reg1;               // RAM input format register 1
reg  [ 9:0]         fmt_reg2;               // RAM input format register 2
reg  [ 7:0]         dbn_reg;                // DBN input register
reg  [ 9:0]         ext_reg;                // Extended data RAM format register
wire                ld_fmt_reg0;            // load fmt_reg0
wire                ld_fmt_reg1;            // load fmt_reg1
wire                ld_fmt_reg2;            // load fmt_reg2
wire                ld_dbn_reg;             // load dbn_reg
wire                ld_ext_reg;             // load ext_reg
wire                clr_ext_reg;            // clear ext_reg to all zeros
wire                parity_err_in;          // input parity error
wire [27:0]         parity_vector;          // bits used in parity error calc

//
// Signals from input FSM
//
wire                sf_in;                  // subframe indicator
wire [1:0]          group_in;               // audio group
wire                cs_err_in;              // packet checksum error
wire                pkt_start_in;           // start of packet flag

// 
// RAM output registers and load enables
//
reg  [5:0]          sf1_reg;                // holds stream & group for sf2
reg  [3:0]          ext_sf2;                // holds ext data for sf2
wire                ld_out;                 // load sf1_reg or sf2_reg
wire [3:0]          audio_ext_mux;          // mux for extended audio data
         
//
// Signals to/from output FSM      
//
reg                 chpair_ok;              // channel pair OK to output
reg                 audio24_ok;             // 1 = extended data is OK to insert
wire                audio24_ok_sf1;         // audio24_ok for subframe 1
reg  [1:0]          fltr_pairs_mux;         // channel pair filter mux

//
// Audio group presence detection signals
//
wire [7:0]          bit_mask;               // audio group/ch pair unary mask
genvar              i;                      // generate loop variable

//------------------------------------------------------------------------------
// Input FSM
//
sd_aes_demux_infsm #(
    .WADR_WIDTH             (ADR_WIDTH),
    .STRICT_EXT_PKT_MODE    (STRICT_EXT_PKT_MODE))
INFSM (
    .clk            (clk),
    .rst            (rst),
    .ce             (in_ce),
    .adf            (adf_reg),
    .sav            (sav_reg),
    .ignore_cs_errs (ignore_cs_errs),
    .din            (din_reg[8:0]),
    .drop_pkt_err   (drop_pkt_err),
    .drop_pkt_code  (drop_pkt_code),
    .ld_fmt_reg0    (ld_fmt_reg0),
    .ld_fmt_reg1    (ld_fmt_reg1),
    .ld_fmt_reg2    (ld_fmt_reg2),
    .ld_dbn_reg     (ld_dbn_reg),
    .ld_ext_reg     (ld_ext_reg),
    .clr_ext_reg    (clr_ext_reg),
    .wr_audio_ram   (wr_audio_ram),
    .wr_ext_ram     (wr_ext_ram),
    .sf             (sf_in),
    .group          (group_in),
    .wr_addr        (wr_addr),
    .wr_pointer     (wp),
    .cs_err         (cs_err_in),
    .audio_did      (audio_did),
    .group_now      (group_now),
    .cs_word        (cs_word),
    .pkt_start      (pkt_start_in),
    .ctrl_pkt_strobe(ctrl_pkt_strobe),
    .ctrl_pkt_word  (ctrl_pkt_word));

//------------------------------------------------------------------------------
// Input data path
//

// 
// Input registers
//
always @ (posedge clk)
    if (in_ce) begin
        din_reg       <= din;
        stream_in_reg <= stream_in;
        sav_reg       <= sav;
        adf_reg       <= adf;
    end

//
// These registers hold the formatted data on the input to the BRAM.
//
always @ (posedge clk)
    if (in_ce & ld_fmt_reg0)
        fmt_reg0 <= {pkt_start_in, stream_in_reg[3], din_reg[8:3], 
                     stream_in_reg[2:0], group_in, din_reg[2:0]};
        
always @ (posedge clk)
    if (in_ce & ld_fmt_reg1)
        fmt_reg1 <= din_reg[8:0];

always @ (posedge clk)
    if (in_ce & ld_fmt_reg2)
        fmt_reg2 <= {cs_err_in, parity_err_in, din_reg[7:0]};

always @ (posedge clk)
    if (in_ce & ld_dbn_reg)
        dbn_reg <= din_reg[7:0];

always @ (posedge clk)
    if (in_ce) begin
        if (clr_ext_reg)
            ext_reg <= 0;
        else if (ld_ext_reg)
            ext_reg <= {1'b1,din_reg[8:0]};
    end

//
// Input data parity check
//
// Each audio sample in the audio packet has an even parity bit that covers
// the 24 bits of the audio sample, the C U and V bits, the two channel bits,
// and the Z flag. When the parity is checked, the third word of the sample
// is present in the din_reg while the first two words have been stored in
// fmt_reg0 and fmt_reg1.
//
assign parity_vector = {fmt_reg0[2:0], fmt_reg0[13:8], fmt_reg1, din_reg[8:0]};
assign parity_err_in = ^parity_vector;

//------------------------------------------------------------------------------
// Sample buffer
//
// The sample buffer implements a ring buffer with two parts, the audio data
// portion and the extended data portion. The sample buffer is implemented as
// a separate module to allow the size of the buffer to be easily changed to 
// meet application specific requirements.
//
assign audio_ram_din = {sf_in, fmt_reg0[15:14], fmt_reg2[9:8], fmt_reg2[4:0], 
                        fmt_reg1, fmt_reg0[13:8], fmt_reg2[7:5], fmt_reg0[7:0]};

assign ext_ram_din = {dbn_reg, ext_reg};

/* Ali-Rem Start
sd_aes_demux_buffer_512 
#(  .ADR_WIDTH      (ADR_WIDTH))
SMPLBUF (
    .clk            (clk),
    .in_ce          (in_ce),
    .out_ce         (out_ce),
    .waddr          (wr_addr),
    .raddr          (rp),
    .audio_we       (wr_audio_ram),
    .audio_din      (audio_ram_din),
    .audio_dout     (aram_out),
    .ext_we         (wr_ext_ram),
    .ext_din        (ext_ram_din),
    .ext_dout       (ext_ram_out));
//Ali-Rem End */

//Ali-Add Start
sd_aes_demux_buffer_2K 
#(  .ADR_WIDTH      (ADR_WIDTH))
SMPLBUF (
    .clk            (clk),
    .in_ce          (in_ce),
    .out_ce         (out_ce),
    .waddr          (wr_addr),
    .raddr          (rp),
    .audio_we       (wr_audio_ram),
    .audio_din      (audio_ram_din),
    .audio_dout     (aram_out),
    .ext_we         (wr_ext_ram),
    .ext_din        (ext_ram_din),
    .ext_dout       (ext_ram_out));
//Ali-Add End

//------------------------------------------------------------------------------
// Output data path
//

//
// These assignments break the output of the two RAMs into individual bits or
// vectors so that they are more easily handled in the code.
//
assign ram_out_z        = aram_out[ARAM_Z];
assign ram_out_chan     = aram_out[ARAM_CHAN];
assign ram_out_pair     = aram_out[ARAM_PAIR];
assign ram_out_group    = aram_out[ARAM_GRP_M:ARAM_GRP_L];
assign ram_out_stream   = {aram_out[ARAM_STM_MSB], aram_out[ARAM_STM_M:ARAM_STM_L]};
assign ram_out_v        = aram_out[ARAM_V];
assign ram_out_u        = aram_out[ARAM_U];
assign ram_out_c        = aram_out[ARAM_C];
assign ram_out_audio    = aram_out[ARAM_AUD_M:ARAM_AUD_L];
assign ram_out_p_err    = aram_out[ARAM_P_ERR];
assign ram_out_cs_err   = aram_out[ARAM_CS_ERR];
assign ram_out_start    = aram_out[ARAM_START];
assign ram_out_sf       = aram_out[ARAM_SF];
assign ram_out_ext_sf1  = ext_ram_out[XRAM_SF1_M:XRAM_SF1_L];
assign ram_out_ext_sf2  = ext_ram_out[XRAM_SF2_M:XRAM_SF2_L];
assign ram_out_x_a      = ext_ram_out[XRAM_A];
assign ram_out_x_valid  = ext_ram_out[XRAM_VALID];
assign ram_out_dbn      = ext_ram_out[XRAM_DBN_M:XRAM_DBN_L];

//
// These registers all load only when a subframe 1 word is on the output of the
// RAM. sf1_reg holds the stream and group values for output during subframe 2.
// ext_sf2 holds the extended data bits for subframe 2. And, the audio24_ok
// register holds the flag indicating whether the audio data is 20 or 24 bits
// for subframe 2.
// 
always @ (posedge clk)
    if (out_ce & ld_out & ~ram_out_sf) begin
        sf1_reg     <= {ram_out_stream, ram_out_group};
        ext_sf2     <= ram_out_ext_sf2;
        audio24_ok  <= audio24_ok_sf1;
    end

assign audio24_ok_sf1 = ram_out_x_valid & (ram_out_x_a == ram_out_pair);
assign audio24_ok_now = ram_out_sf ? audio24_ok : audio24_ok_sf1;
assign audio_ext_mux  = ram_out_sf ? ext_sf2 : ram_out_ext_sf1;

//
// Output registers
//
// The output register holds the output data. Some output data (stream_out,
// audio_group, audio_is_24b) use the registers defined above for the output
// register.
//
always @ (posedge clk)
    if (out_ce & ld_out) begin
        sf              <= ram_out_sf;
        audio[23:4]     <= ram_out_audio;
        audio[3:0]      <= audio24_ok_now ? audio_ext_mux : 4'b0000;    
        channel_pair    <= ram_out_pair;
        chan            <= ram_out_chan;
        z               <= ram_out_z;
        c               <= ram_out_c;
        u               <= ram_out_u;
        v               <= ram_out_v;
        parity_err      <= ram_out_p_err;
        pkt_cs_err      <= ram_out_cs_err;
        pkt_start       <= ram_out_start;
        dbn             <= ram_out_dbn;
    end

assign stream_out     = sf1_reg[5:2];
assign audio_group    = sf1_reg[1:0];
assign audio_is_24b   = audio24_ok;

//------------------------------------------------------------------------------
// Output state machine
//
assign fltr_stream = ram_out_stream;

assign empty = (wp == rp);

sd_aes_demux_outfsm #(
    .RADR_WIDTH     (ADR_WIDTH))
OUTFSM (
    .clk            (clk),
    .rst            (rst),
    .ce             (out_ce),
    .empty          (empty),
    .sf             (ram_out_sf),
    .chpair_ok      (chpair_ok),
    .output_ack     (output_ack),
    .output_ready   (output_ready),
    .ld_out         (ld_out),
    .read_pointer   (rp));

//
// Channel pair output filter checking
//
// Determine if the current channel pair is to be filtered or output.
//
always @ (posedge clk)
    if (out_ce)
        chpair_ok = ram_out_pair ? fltr_pairs_mux[1] : fltr_pairs_mux[0];

always @ *
    case (ram_out_group)
        2'b00: fltr_pairs_mux <= fltr_pairs_grp1;
        2'b01: fltr_pairs_mux <= fltr_pairs_grp2;
        2'b10: fltr_pairs_mux <= fltr_pairs_grp3;
        2'b11: fltr_pairs_mux <= fltr_pairs_grp4;
    endcase

//
// Audio groups & channel pairs presence detection flags
//
// For each stream, eight channel pair present flags are generated, two flags
// for each of the four possible audio groups. When a channel pair is detected,
// a bit is set for this audio group/channel pair combination in the pd_current
// register of the current output stream. The stream's present detect output
// port is immediately updated with the new status. When the upd_present
// input is High, the contents of all the pd_current registers are transferred
// to corresponding pd_previous registers and the pd_current registers are
// cleared. The output flags for each stream are the OR of the stream's
// pd_previous and pd_current registers, so they reflect the channel pairs
// detected during both the current and previous periods. The clr_present
// input, when asserted High, causes all the pd_current and pd_previous
// registers to clear.
//

assign bit_mask[0] = {ram_out_group, ram_out_pair} == 3'b000;
assign bit_mask[1] = {ram_out_group, ram_out_pair} == 3'b001;
assign bit_mask[2] = {ram_out_group, ram_out_pair} == 3'b010;
assign bit_mask[3] = {ram_out_group, ram_out_pair} == 3'b011;
assign bit_mask[4] = {ram_out_group, ram_out_pair} == 3'b100;
assign bit_mask[5] = {ram_out_group, ram_out_pair} == 3'b101;
assign bit_mask[6] = {ram_out_group, ram_out_pair} == 8'b110;
assign bit_mask[7] = {ram_out_group, ram_out_pair} == 8'b111;

generate
    for (i=0; i<16; i=i+1) begin: ploop
        
        wire [7:0]  present;
        wire        ld_flag;

        assign ld_flag = (ram_out_stream == i) & ~ram_out_sf & ld_out;

        sd_aes_present_flags PFLG (
            .clk                (clk),
            .rst                (rst),
            .ce                 (out_ce),
            .clr_present        (clr_present[i]),
            .ld_flag            (ld_flag),
            .bit_mask           (bit_mask),
            .present            (present));
    end
endgenerate

assign strm0_present  = ploop[ 0].present;
assign strm1_present  = ploop[ 1].present;
assign strm2_present  = ploop[ 2].present;
assign strm3_present  = ploop[ 3].present;
assign strm4_present  = ploop[ 4].present;
assign strm5_present  = ploop[ 5].present;
assign strm6_present  = ploop[ 6].present;
assign strm7_present  = ploop[ 7].present;
assign strm8_present  = ploop[ 8].present;
assign strm9_present  = ploop[ 9].present;
assign strm10_present = ploop[10].present;
assign strm11_present = ploop[11].present;
assign strm12_present = ploop[12].present;
assign strm13_present = ploop[13].present;
assign strm14_present = ploop[14].present;
assign strm15_present = ploop[15].present;

//
// Control packet handling signals
//
assign ctrl_pkt_group = group_in;
assign ctrl_pkt_data = din_reg;


endmodule

