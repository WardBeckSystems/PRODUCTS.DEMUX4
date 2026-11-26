// vc_yccbg_sd
// SD EBU 8-bar color bars:
// white, yellow, cyan, green, magenta, red, blue and black
// by : Raul I. Lopez, PugMedia Inc.
// date of creation : January 8, 2007
// Copyright 2007 PugMedia Inc., all rights reserved
// To Do:
// Done:
// - 8/29/07 converted to 10 bits
`define YCCBG_CB 0
`define YCCBG_Y0 1
`define YCCBG_CR 2
`define YCCBG_Y1 3
module vc_yccbg_sd(
    input wire clk,
    input wire reset_n,
    input wire hactive,
    input wire vactive,
    output reg [9:0] y,
    output reg [9:0] c
);

reg [10:0] pixel_counter; // 0-2047
reg [1:0] yc_state;

// y/c generation
always @(posedge clk or negedge reset_n)
    if (reset_n==1'b0)
    begin
        y <= 10'h040; // black at reset
        c <= 10'h200; // black at reset
        yc_state <= `YCCBG_CR;
    end
    else
    begin
        if ((hactive==1'b1) && (vactive==1'b1))
        begin
// white, yellow, cyan, green, magenta, red, blue and black
            case (yc_state)
                `YCCBG_CB : begin
                    if (pixel_counter<(11'd90<<1)) // white
                    begin
                        c <= 10'd128<<2;
                    end
                    else if (pixel_counter<(11'd180<<1)) // yellow
                    begin
                        c <= 10'd16<<2;
                    end
                    else if (pixel_counter<(11'd270<<1)) // cyan
                    begin
                        c <= 10'd166<<2; // round-to-nearest
                    end
                    else if (pixel_counter<(11'd360<<1)) // green
                    begin
                        c <= 10'd54<<2; // round-to-nearest
                    end
                    else if (pixel_counter<(11'd450<<1)) // magenta
                    begin
                        c <= 10'd202<<2; 
                    end
                    else if (pixel_counter<(11'd540<<1)) // red
                    begin
                        c <= 10'd90<<2;
                    end
                    else if (pixel_counter<(11'd630<<1)) // blue
                    begin
                        c <= 10'd240<<2;
                    end
                    else // black
                    begin
                        c <= 10'd128<<2;
                    end
                    yc_state <= yc_state + 2'd1;
                end // YCCBG_CB
                `YCCBG_Y0 : begin
                    if (pixel_counter<(11'd90<<1)) // white
                    begin
                        y <= 10'd235<<2;
                    end
                    else if (pixel_counter<(11'd180<<1)) // yellow
                    begin
                        y <= 10'd210<<2;
                    end
                    else if (pixel_counter<(11'd270<<1)) // cyan
                    begin
                        y <= 10'd170<<2; // round-to-nearest
                    end
                    else if (pixel_counter<(11'd360<<1)) // green
                    begin
                        y <= 10'd145<<2; // round-to-nearest
                    end
                    else if (pixel_counter<(11'd450<<1)) // magenta
                    begin
                        y <= 10'd107<<2; 
                    end
                    else if (pixel_counter<(11'd540<<1)) // red
                    begin
                        y <= 10'd82<<2;
                    end
                    else if (pixel_counter<(11'd630<<1)) // blue
                    begin
                        y <= 10'd41<<2;
                    end
                    else // black
                    begin
                        y <= 10'd16<<2;
                    end
                    yc_state <= yc_state + 2'd1;
                end // YCCBG_Y0
                `YCCBG_CR : begin
                    if (pixel_counter<(11'd90<<1)) // white
                    begin
                        c <= 10'd128<<2;
                    end
                    else if (pixel_counter<(11'd180<<1)) // yellow
                    begin
                        c <= 10'd146<<2;
                    end
                    else if (pixel_counter<(11'd270<<1)) // cyan
                    begin
                        c <= 10'd16<<2; // round-to-nearest
                    end
                    else if (pixel_counter<(11'd360<<1)) // green
                    begin
                        c <= 10'd34<<2; // round-to-nearest
                    end
                    else if (pixel_counter<(11'd450<<1)) // magenta
                    begin
                        c <= 10'd222<<2; 
                    end
                    else if (pixel_counter<(11'd540<<1)) // red
                    begin
                        c <= 10'd240<<2;
                    end
                    else if (pixel_counter<(11'd630<<1)) // blue
                    begin
                        c <= 10'd110<<2;
                    end
                    else // black
                    begin
                        c <= 10'd128<<2;
                    end
                    yc_state <= yc_state + 2'd1;
                end // YCCBG_CR
                `YCCBG_Y1 : begin
                    if (pixel_counter<(11'd90<<1)) // white
                    begin
                        y <= 10'd235<<2;
                    end
                    else if (pixel_counter<(11'd180<<1)) // yellow
                    begin
                        y <= 10'd210<<2;
                    end
                    else if (pixel_counter<(11'd270<<1)) // cyan
                    begin
                        y <= 10'd170<<2; // round-to-nearest
                    end
                    else if (pixel_counter<(11'd360<<1)) // green
                    begin
                        y <= 10'd145<<2; // round-to-nearest
                    end
                    else if (pixel_counter<(11'd450<<1)) // magenta
                    begin
                        y <= 10'd107<<2; 
                    end
                    else if (pixel_counter<(11'd540<<1)) // red
                    begin
                        y <= 10'd82<<2;
                    end
                    else if (pixel_counter<(11'd630<<1)) // blue
                    begin
                        y <= 10'd41<<2;
                    end
                    else // black
                    begin
                        y <= 10'd16<<2;
                    end
                    yc_state <= yc_state + 2'd1;
                end // YCCBG_Y1
            endcase
        end // if hactive==1 and vactive==1
    end


// pixel_counter
always @(posedge clk or negedge reset_n)
    if (reset_n==1'b0)
    begin
        pixel_counter <= 11'd0;
    end
    else
    begin
        if ((hactive==1'b1) && (vactive==1'b1))
        begin
            pixel_counter <= pixel_counter + 11'd1;
        end
        else
        begin
            pixel_counter <= 11'd0;
        end
    end

endmodule // vc_yccbg_8
