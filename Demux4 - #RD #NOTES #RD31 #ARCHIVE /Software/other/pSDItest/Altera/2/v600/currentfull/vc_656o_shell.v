// vc_656o_shell.v : shell around vc_656o core and three pattern cores
// by : Raul I. Lopez, PugMedia Inc.
// Copyright 2007, PugMedia Inc., all rights reserved

module vc_656o_shell(
    input wire reset_n, 
    input wire video_clk, 
    input wire p625,            // 0 - 525 lines video, 1 - 625 lines video
    input wire [1:0] pattern,   // 00 - video black
                                // 01 - SMPTE EG-1 Color Bars
                                // 10 - EBU Color Bars
                                // 11 - SMPTE RP178 Pattern
    input wire pattern_on,      // 0 - pass-through video  1 - pattern
	input wire [9:0] video_in_yc, 
    input wire [9:0] anc,
    output wire [9:0] line,
    output wire hblanking,           // Horizontal Blanking
	output wire hactive,             // Active Horizontal
    output wire vactive,             // Active Vertical
    output wire vanc,                // VANC period
	output wire [9:0] data
);

parameter   VB = 2'd0,  // video black
            SE = 2'd1,  // SMPTE EG-1
            EB = 2'd2,  // EBU Color Bars
            SR = 2'd3;  // SMPTE RP178 pattern

// EBU COLOR BAR GENERATOR
wire [9:0] vc_yccbg_sd_y, vc_yccbg_sd_c;
vc_yccbg_sd vc_yccbg_sd_inst(
    .clk(video_clk),
    .reset_n(reset_n),
    .hactive(hactive),
    .vactive(vactive),
    // outputs
    .y(vc_yccbg_sd_y),
    .c(vc_yccbg_sd_c)
); // vc_yccbg_sd

// SMPTE EG-1 Color Bar Generator
// vc_eg1
wire [9:0] vc_eg1_yc;
vc_eg1 vc_eg1_inst(
    .clk(video_clk),
    .reset_n(reset_n),
    .hactive(hactive),
    .vactive(vactive),
    .p625(p625),
    // output
    .yc(vc_eg1_yc)
);

// vc_rp178
wire [9:0] vc_rp178_yc;
vc_rp178 vc_rp178_inst(
    .video_clk(video_clk),
    .reset_n(reset_n),
    .hactive(hactive),
    .vactive(vactive),
    .p625(p625),
    // output
    .yc(vc_rp178_yc)
);

// pattern selector
wire [9:0] pattern_y, pattern_c;
wire [9:0] black_y, black_c;
assign black_y = 10'h040;
assign black_c = 10'h200;
assign pattern_y =  (pattern==VB) ? black_y :
                    (pattern==SE) ? vc_eg1_yc :
                    (pattern==EB) ? vc_yccbg_sd_y : vc_rp178_yc;
assign pattern_c =  (pattern==VB) ? black_c :
                    (pattern==SE) ? 10'h040 :       // since video is 10-bit
                    (pattern==EB) ? vc_yccbg_sd_c 
                                  : 10'h040;  // since video is 10-bit
// p10-bit selector
wire p10bit;
assign p10bit = (     (pattern==VB) ? 1'b0 :  // 20-bit video
                      (pattern==SE) ? 1'b1 :  // 10-bit video
                      (pattern==EB) ? 1'b0 : 1'b1  // 20-bit : 10-bit video
                ) | (pattern_on==1'b0);

// pattern/video selector
wire [9:0] y,c; // to vc_656o encoder
assign y = (pattern_on==1'b0) ? video_in_yc : pattern_y;
assign c = (pattern_on==1'b0) ? 10'h040 : pattern_c;

//////////////////////
// ITU-R 656-4 ENCODER
vc_656o vc_656o_inst(
    .reset_n(reset_n),
    .clk(video_clk),
    .standard(~p625),   // NTSC=1, PAL=0
    .p10bit(p10bit),
    .video_in_y(y),     // from pattern/video selector
    .video_in_c(c),     // from pattern/video selector
    .anc(anc),          // FROM SMPTE 272M/281M Encoder
    // outputs
    .line(line),
    .hblanking(hblanking),
    .hactive(hactive),
    .vactive(vactive),
    .vanc(vanc),
    .data(data)
); // vc_656o

endmodule // vc_656o_shell
