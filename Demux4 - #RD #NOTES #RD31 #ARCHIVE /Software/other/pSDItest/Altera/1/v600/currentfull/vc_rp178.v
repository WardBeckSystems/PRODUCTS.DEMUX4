// vc_rp178.v : SMPTE RP 178 pattern generator
// by : Raul I. Lopez, PugMedia Inc.
// Copyright 2007, PugMedia Inc., all rights reserved
// date: Oct 10, 2007
// ToDo:
// - Add pixel 720 Y1 modification on line 20 (525) or 23 (625) : DONE

module vc_rp178(
    input wire reset_n,
    input wire video_clk,
    input wire hactive,
    input wire vactive,
    input wire p625,
    output reg [9:0] yc
);

reg [9:0] yc_0; // one clock before YC
// line count
reg [8:0] line; // 0-511
reg hactive_1;
always @(posedge video_clk or negedge reset_n)
    if (reset_n==1'b0)
    begin
        line <= 9'd1;
        hactive_1 <= 1'b0;
    end
    else
    begin
        hactive_1 <= hactive;
        if (vactive==1'b1)
        begin
            // increment line on negedge of hactive
            if ((hactive==1'b0) && (hactive_1==1'b1)) // negedge
            begin
                line <= line + 9'd1;
            end
        end
        else
        begin
            line <= 9'd1;
        end
    end

// master always
reg yc_pol;
reg [1:0] yc_count;
reg [9:0] pixel_count;  // 0-1023
parameter
    CB0 = 2'd0,
    Y0  = 2'd1,
    CR0 = 2'd2,
    Y1  = 2'd3;
reg half_count_set;
reg [8:0] half_count; // 0-511 
always @(posedge video_clk or negedge reset_n)
    if (reset_n==1'b0)
    begin
        yc_0 <= 10'h040;  // green
        yc_pol <= 1'b0;
        yc_count <= 2'd3;
        yc <= 10'h040;
        pixel_count <= 10'd0;
        half_count_set <= 1'b0;
    end
    else
    begin
        if (half_count_set==1'b0)
        begin
            half_count_set <= 1'b1;
            if (p625==1'b0)
            begin
                half_count <= 9'd120;
            end
            else
            begin
                half_count <= 9'd144;
            end
        end
        
        yc <= yc_0;
        if ((hactive==1) && (vactive==1'b1))
        begin
            yc_pol <= ~yc_pol;
            yc_count <= yc_count + 2'd1;
            if (yc_pol==1'b1)
            begin
                pixel_count <= pixel_count + 10'd1;
            end
            case (yc_count)
                CB0 : begin
                    if (line<half_count)
                    begin
                        yc_0 <= 10'h300;
                    end
                    else
                    begin
                        yc_0 <= 10'h200;
                    end
                end // CB0
                Y0 : begin
                    if (line<half_count)
                    begin
                        yc_0 <= 10'h198;
                    end
                    else
                    begin
                        yc_0 <= 10'h110;
                    end
                end // Y0
                CR0 : begin
                    if (line<half_count)
                    begin
                        yc_0 <= 10'h300;
                    end
                    else
                    begin
                        yc_0 <= 10'h200;
                    end
                end // CR0
                Y1 : begin
                    if (line<half_count)
                    begin
                        yc_0 <= 10'h198;
                    end
                    else
                    begin
                        yc_0 <= 10'h110;
                    end
                end // Y1
            endcase
        end
        else
        begin
            yc_pol <= 1'b0;
            yc_count <= 2'd3;
            if (pixel_count==10'd720)
            begin
                pixel_count <= 10'd0;
                if (line==10'd1)
                begin
                   yc_0 <= 10'h080;
                end
                else
                begin
                    if (line<half_count)
                    begin
                        yc_0 <= 10'h198;
                    end
                    else
                    begin
                        yc_0 <= 10'h110;
                    end
                end
            end // if pixel_count_eq_720
            else
            begin
                yc_0 <= 10'h040;    // green
            end
        end
    end // else reset_n


endmodule // vc_rp178
