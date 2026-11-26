//------------------------------------------------------------------------------ 
// Copyright (c) 2006 Xilinx, Inc. 
// All Rights Reserved 
//------------------------------------------------------------------------------ 
//   ____  ____ 
//  /   /\/   / 
// /___/  \  /   Vendor: Xilinx 
// \   \   \/    Author: John F. Snow, Advanced Product Division, Xilinx, Inc.
//  \   \        Filename: $RCSfile: sd_aes_demux_outfsm.v,rcs $
//  /   /        Date Last Modified:  $Date: 2006-03-28 08:51:14-07 $
// /___/   /\    Date Created: Mar 15, 2006 
// \   \  /  \ 
//  \___\/\___\ 
// 
//
// Revision History: 
// $Log: sd_aes_demux_outfsm.v,rcs $
// Revision 1.0  2006-03-28 08:51:14-07  jsnow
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
This is the output state machine for the SD AES audio demultiplexer.

The output state machine reads audio samples from the sample buffer when the
empty signal is not asserted. Samples are checked to make sure that the
channel pair they belong to is enabled and then output from the demultiplexer.

The RADR_WIDTH parameter specifies the width of the RAM read address path. The
default value of 9 corresponds to a sample buffer depth of 512.
*/
//------------------------------------------------------------------------------

`timescale 1 ps / 1ps

module sd_aes_demux_outfsm
#(  parameter                       RADR_WIDTH = 9) // RAM read address width
(   input  wire                     clk,            // input clock
    input  wire                     rst,            // async reset
    input  wire                     ce,             // clock enable
    input  wire                     empty,          // ring buffer empty
    input  wire                     sf,             // subframe indicator
    input  wire                     chpair_ok,      // chan pair OK for output
    input  wire                     output_ack,     // output acknowledge
    output reg                      output_ready,   // data ready on output
    output reg                      ld_out,         // load output register
    output wire  [RADR_WIDTH-1:0]   read_pointer);  // RAM read address

localparam MSB_STATE = 2;                           // MSB of state number
localparam MSB_ADR = RADR_WIDTH - 1;                // MSB of RAM address

//
// State machine state assignments
//
localparam [MSB_STATE:0]
    STATE_WAIT1     = 3'd0,
    STATE_READ1     = 3'd1,
    STATE_CHECK     = 3'd2,
    STATE_OUT1      = 3'd3,
    STATE_WAIT2     = 3'd4,
    STATE_READ2     = 3'd5,
    STATE_OUT2      = 3'd6;


//------------------------------------------------------------------------------
// Internal signal definitions
//

// FSM state registers
reg  [MSB_STATE:0]  current_state;          // FSM current state
reg  [MSB_STATE:0]  next_state;             // FSM next state

// Read pointer and control signals
reg  [MSB_ADR:0]    rp;                     // read pointer
reg                 inc_rp;                 // causes rp to increment by 1

//------------------------------------------------------------------------------
// Finite state machine
//

//
// Current state register: The current state register normally loads with
// the next_state value every clock cycle (when ce is asserted). On reset, the
// register loads with STATE_WAIT1.
//
always @ (posedge clk or posedge rst)
    if (rst)
        current_state <=  STATE_WAIT1;
    else if (ce)
        current_state <= next_state;

//
// Next state logic: For each possible state, determine what the next state. 
//
always @ *
    case (current_state)

        STATE_WAIT1:        // wait for data in ring buffer
            if (empty)
                next_state <= STATE_WAIT1;
            else
                next_state <= STATE_READ1;

        STATE_READ1:        // read first subframe from RAM
            if (sf)
                next_state <= STATE_WAIT1;
            else
                next_state <= STATE_CHECK;

        STATE_CHECK:        // check to see if this grp & channel pair are good
            if (chpair_ok)
                next_state <= STATE_OUT1;
            else
                next_state <= STATE_WAIT1;

        STATE_OUT1:         // wait for output to be acknowledged
            if (output_ack)
                next_state <= STATE_WAIT2;
            else
                next_state <= STATE_OUT1;

        STATE_WAIT2:        // wait for data in ring buffer
            if (empty)
                next_state <= STATE_WAIT2;
            else
                next_state <= STATE_READ2;

        STATE_READ2:        // read second subframe from RAM
            if (sf)
                next_state <= STATE_OUT2;
            else
                next_state <= STATE_CHECK;

        STATE_OUT2:         // wait for output to be acknowledged
            if (output_ack)
                next_state <= STATE_WAIT1;
            else
                next_state <= STATE_OUT2;

        default:    
            next_state <= STATE_WAIT1;
    endcase

//
// Output signal decoder: All outputs are given a default value which can
// overridden in any state.
//
always @ *
begin
    inc_rp          <= 1'b0;
    output_ready    <= 1'b0;
    ld_out          <= 1'b0;

    case (current_state)
        
        STATE_READ1:        
            begin
                inc_rp          <= 1'b1;
                ld_out          <= 1'b1;
            end

        STATE_OUT1:
            output_ready        <= 1'b1;

        STATE_READ2:    
            begin
                inc_rp          <= 1'b1;
                ld_out          <= 1'b1;
            end

        STATE_OUT2:
            output_ready        <= 1'b1;
    
    endcase
end

//------------------------------------------------------------------------------
// RAM read address generation 
//
// The read pointer increments by one whenever inc_rp is asserted.
//
always @ (posedge clk or posedge rst)
    if (rst)
        rp <= 0;
    else if (ce)
        if (inc_rp)
            rp <= rp + 1;
        
assign read_pointer = rp;

endmodule
