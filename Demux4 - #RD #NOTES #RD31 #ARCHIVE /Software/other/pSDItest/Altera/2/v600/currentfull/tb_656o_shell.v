// tb_656o_shell.v : testbench for vc_656o_shell
// by : Raul I. Lopez, PugMedia Inc.
// Copyright 2007, PugMedia Inc., all rights reserved
// date : Oct 11, 2007
`timescale 1 ns / 100 ps
`default_nettype none
module tb_656o_shell;
reg [1:0] tb_pattern;
reg tb_p625;
reg tb_video_clk;
reg tb_reset_n;
reg tb_pattern_on;
wire [9:0] tb_line;    // 0-1023
wire tb_hblanking;
wire tb_hactive;
wire tb_vactive;
wire [9:0] tb_data;
initial begin
    tb_video_clk = 1'b1;
    forever #0.5 tb_video_clk = ~tb_video_clk;
end
initial begin
    tb_reset_n = 1'b1;
    tb_p625 = 1'b0;
    tb_pattern = 2'd0;
    tb_pattern_on = 1'b0;
    #9.5 tb_reset_n = 1'b0;
    #9.5 tb_reset_n = 1'b1;
    #9.3 tb_reset_n = 1'b0;
    #9.1 tb_reset_n = 1'b1;
    #1_700_000;
    tb_pattern_on = 1'b1;
    #850_000;
    tb_pattern = 2'd1;
    #850_000;
    tb_pattern = 2'd2;
    #850_000;
    tb_pattern = 2'd3;
    #850_000;
    tb_pattern_on = 1'b0;
    #850_000;
    tb_p625 = 1'b1;
    #9.5 tb_reset_n = 1'b0;
    #9.5 tb_reset_n = 1'b1;
    #9.3 tb_reset_n = 1'b0;
    #9.1 tb_reset_n = 1'b1;
    #850_000;
    #850_000;
    tb_pattern_on = 1'b1;
    #850_000;
    tb_pattern = 2'd1;
    #850_000;
    tb_pattern = 2'd2;
    #850_000;
    tb_pattern = 2'd3;
    #850_000;
    tb_pattern_on = 1'b0;
    #850_000;
    $stop;
end
reg [9:0] tb_video_counter;
reg [9:0] tb_anc_counter;
always @(posedge tb_video_clk or negedge tb_reset_n)
    if (tb_reset_n==1'b0)
    begin
        tb_video_counter <= 10'd1;
        tb_anc_counter <= 10'd100;
    end
    else
    begin
        tb_anc_counter <= tb_anc_counter + 10'd1;
        tb_video_counter <= tb_video_counter + 10'd1;
    end

// synchronous reset_n release
reg tb_reset_n_sync;
always @(posedge tb_video_clk or negedge tb_reset_n)
    if (tb_reset_n==1'b0)
    begin
        tb_reset_n_sync <= 1'b0;
    end
    else
    begin
        tb_reset_n_sync <= 1'b1;
    end
    
wire tb_vanc;
vc_656o_shell vc_656o_shell_inst(
    // inputs
    .reset_n(tb_reset_n_sync), 
    .video_clk(tb_video_clk), 
    .p625(tb_p625),             // 0 - 525 lines video, 1 - 625 lines video
    .pattern(tb_pattern),       // 00 - video black
                                // 01 - SMPTE EG-1 Color Bars
                                // 10 - EBU Color Bars
                                // 11 - SMPTE RP178 Pattern
    .pattern_on(tb_pattern_on),      // 0 - pass-through video  1 - pattern
	.video_in_yc(tb_video_counter), 
    .anc(tb_anc_counter),
    // outputs
    .line(tb_line),
    .hblanking(tb_hblanking),         // Horizontal Blanking
	.hactive(tb_hactive),            // Active Horizontal
    .vactive(tb_vactive),            // Active Vertical
    .vanc(tb_vanc),
	.data(tb_data)
);


endmodule // tb_656o_shell
