//------------------------------------------------------------------------------ 
// Copyright (c) 2006 Xilinx, Inc. 
// All Rights Reserved 
//------------------------------------------------------------------------------ 
//   ____  ____ 
//  /   /\/   / 
// /___/  \  /   Vendor: Xilinx 
// \   \   \/    Author: John F. Snow, Advanced Product Division, Xilinx, Inc.
//  \   \        Filename: $RCSfile: sd_aes_demux_instream_ctrl.v,rcs $
//  /   /        Date Last Modified:  $Date: 2006-03-28 08:51:04-07 $
// /___/   /\    Date Created: Mar 15, 2006 
// \   \  /  \ 
//  \___\/\___\ 
// 
//
// Revision History: 
// $Log: sd_aes_demux_instream_ctrl.v,rcs $
// Revision 1.0  2006-03-28 08:51:04-07  jsnow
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
This is the input stream controller for the SD AES audio demultiplexer. It
is used anytime the demultiplexer is handling multiple input video streams. It
examines the empty signals from the input FIFOs and picks a nonempty FIFO to
supply data to the demultiplexer. The controller selects a new FIFO when a SAV
is read from the current FIFO or the current FIFO goes empty and the timeout
counter expires.

The TIMEOUT_CNTR_BITS parameter determines how many bits are in the timeout
counter. The timeout period expires when the counter reaches its terminal count
with all bits '1'.
*/
//------------------------------------------------------------------------------

`timescale 1 ps / 1ps

module sd_aes_demux_instream_ctrl
#(  parameter           TIMEOUT_CNTR_BITS = 5)  // bit width of timeout counter
(       
    input  wire         clk,                    // clock input
    input  wire         rst,                    // async reset
    input  wire         ce,                     // clock enable
    input  wire [15:0]  fifo_empty,             // FIFO empty flags
    input  wire         sav,                    // from SAV mux
    output reg  [15:0]  fifo_rden,              // FIFO read enables
    output wire [3:0]   stream,                 // selected stream number
    output wire         timeout,                // 1 when stalled input times out
    output wire         debed_ce);              // to in_ce of sd_aes_demux

localparam MSB_STATE = 1;                       // MSB of state number

//
// State machine state assignments
//
localparam [MSB_STATE:0]
    STATE_SEL       = 2'd0,
    STATE_READ      = 2'd1,
    STATE_READ1     = 2'd2;

//------------------------------------------------------------------------------
// Internal signal definitions
//
reg  [MSB_STATE:0]          current_state = STATE_SEL;
reg  [MSB_STATE:0]          next_state;
wire                        all_empty;
reg                         ld_stream;
reg                         ready;
wire                        empty_mux;
wire                        ok_to_read;
reg [TIMEOUT_CNTR_BITS-1:0] timeout_cntr = 0;
wire                        timeout_tc;
wire [3:0]                  current_stream;
integer                     i;

//
// The stream output port is equal to the internal current_stream signal.
//
assign stream = current_stream;

//
// This mux selects the empty signal from the currently selected FIFO to drive
// the internal empty_mux signal.
//
assign empty_mux = fifo_empty[current_stream];

//
// Timeout counter
//
// The timeout counter is incremented when the state machine is ready for 
// data to be read from the FIFO, but the FIFO is empty. It is not incremented
// if all FIFOs are empty. If the counter isn't incremented, it is cleared to
// zero. Note that the clock enable is intentionally not used with the timeout
// counter because this signal may become inactive for long lengths of time
// if the input video stream becomes inactive. The timeout counter needs to
// be independent of this.
//
always @ (posedge clk)
    if (empty_mux & ~all_empty & ready)
        timeout_cntr <= timeout_cntr + 1;
    else
        timeout_cntr <= 0;

assign timeout_tc = &timeout_cntr;
assign timeout = timeout_tc;

//------------------------------------------------------------------------------
// Finite state machine
//

//
// The current state register is loaded with STATE_SEL on reset. Otherwise it
// loads the next_state value.
//
always @ (posedge clk or posedge rst)
    if (rst)
        current_state <=  STATE_SEL;
    else if (ce)
        current_state <= next_state;

//
// Next state logic: For each possible state, determine the next state. 
//
always @ *
    case (current_state)

        STATE_SEL: 
            if (all_empty)
                next_state <= STATE_SEL;
            else
                next_state <= STATE_READ1;

        STATE_READ1:
            next_state <= STATE_READ;

        STATE_READ:
            if (sav | timeout_tc)
                next_state <= STATE_SEL;
            else
                next_state <= STATE_READ;

        default:
            next_state <= STATE_SEL;
    endcase

//
// FSM output logic
//
always @ *
begin
    ready <= 1'b0;
    ld_stream <= 1'b0;

    case(current_state)
        STATE_SEL:  ld_stream <= 1'b1;
        STATE_READ: ready <= 1'b1;
        STATE_READ1:ready <= 1'b1;
    endcase
end

//
// Next stream selection logic
//
// This is a fixed priority encoder and always gives priority to the lowest
// stream numbers. However, this is not a problem because when a low numbered
// input stream is exhausted, its fifo_empty signal will be negated until the
// the next video line and there is sufficient time during each video line to
// process all of the HANC data for each input stream.
//
sd_aes_pri_encoder_16 PE16 (
    .clk            (clk),
    .ld             (ce & ld_stream),
    .d              (~fifo_empty),
    .all_low        (all_empty),
    .y              (current_stream));
//
// Assert the selected FIFO read enable signal when the FIFO is not empty
// and the ready signal is asserted, indicating the FSM is not in STATE_SEL.
//
assign ok_to_read = ~empty_mux & ready;

//
// Assert the read enable of the FIFO corresponding to the current stream as
// long as the ok_to_read signal and ce are asserted. Negate all the other
// FIFO read enables.
//
always @ *
    for (i=0; i<16; i=i+1)
        fifo_rden[i] = ok_to_read & (current_stream == i) & ce;

//
// Assert clock enable to the input portion of the demux when not in STATE_SEL 
// and the clock enable is asserted if the fifo is not empty or, if it is empty,
// if there is an SAV on the output of the FIFO. Clocking the demux input
// when there is an SAV present on the output of an empty FIFO insures that
// the demux will flush any pending audio samples on receipt of the SAV.
// The demux may see multiple consecutive cycles with SAV asserted, but
// this does not cause any problems as the state machine will simply stay in
// the SAV processing state with no audio packets left to flush. The same thing
// applies to a timeout condition, because this looks to the demux like
// an SAV.
//
assign debed_ce = (~empty_mux | sav | timeout_tc) & ready & ce; 

endmodule

