// vc_eg1.v
// SMPTE Engineering Guideline 1 color bar generating core
// BY: Raul Lopez, PugMedia Inc.
// Copyright 2007, PugMedia Inc., all rights reserved
// DATE OF CREATION: March 13, 2007
// DESCRIPTION:
// - Implements the NTSC SMPTE EG-1 color bar pattern
// - When hactive and vactive are 1 the pattern appears depending on which
// line the encoder is at.
// TO DO:
// - verify in Silicon
module vc_eg1(
    input wire clk,
    input wire reset_n,
    input wire hactive,
    input wire vactive,
    input wire p625,    // 625 lines?
    output reg [9:0] yc
);
reg [8:0] line; // 0-511
reg [9:0] yc_0;
reg [9:0] pixel_count;  // 0-1023
reg [1:0] yc_count; // 0=cb0, 1=y0, 2=cr0, 3=y1 
reg yc_pol;         // YC polarity, alternates between 0 and 1
parameter
    CB0 = 2'd0,
    Y0  = 2'd1,
    CR0 = 2'd2,
    Y1  = 2'd3;
// line calculation
reg hactive_1;  // delayed by 1
always @(posedge clk or negedge reset_n)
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
            // increment on negedge
            if ((hactive==1'b0) && (hactive_1==1'b1))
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
reg set_count;   // standard has been recognized and counts have been set
reg [8:0] first_count, second_count;    // counts per standard
always @(posedge clk or negedge reset_n)
    if (reset_n==1'b0)
    begin
        yc_0 <= 10'h040; // 0x10<<2
        yc_count <= 2'd3; // 0=cb0, 1=y0, 2=cr0, 3=y1 
        pixel_count <= 10'd0;
        yc_pol <= 1'b0;
        yc <= 10'h040;
        set_count <= 1'b0;
        first_count <= 9'd162;              // start as NTSC
        second_count <= 9'd162 + 9'd19;    // start as NTSC
    end
    else
    begin
        // one time after reset find out standard
        if (set_count==1'b0)
        begin
            if (p625==1'b0)
            begin
                first_count <= 9'd162;
                second_count <= 9'd162 + 9'd19;
            end
            else
            begin
                first_count <= 9'd192;
                second_count <= 9'd192 + 9'd23;
            end
            set_count <= 1'b1;
        end
        yc <= yc_0;     // delay calculated YC value
        if ((hactive==1'b1) && (vactive==1'b1))
        begin
            yc_pol <= ~yc_pol;
            if (yc_pol==1'b1)
            begin
                pixel_count <= pixel_count + 10'd1;
            end
            yc_count <= yc_count + 2'd1;
            // set values for Y and C (Cb and Cr) for every two columns
            // per column and per line
            // there are three regions to the SMPTE EG1 color bars
            // 1) regular color bars, 67% of the height of 
            // 243 = 162.81 = 163 lines
            // 2) XX' 8% of 243 = 19.44 = 19 lines
            // 3) YY', the rest to the bottom of the image
            case (yc_count)
                CB0 : begin
                    // 1) regular color bars
                    if (line<=first_count)
                    begin
                        // each line happens every 103 pixels except the
                        // last one which is only 102 pixels wide
                        if (pixel_count<=10'd103)
                        begin
                            // gray
                            yc_0 <= 10'd128<<2;
                        end
                        else
                        if (pixel_count<=(10'd103*2))
                        begin
                            // yellow
                            yc_0 <= 10'd44<<2;
                        end
                        else
                        if (pixel_count<=(10'd103*3))
                        begin
                            // cyan
                            yc_0 <= 10'd156<<2;
                        end
                        else
                        if (pixel_count<=(10'd103*4))
                        begin
                            // green
                            yc_0 <= 10'd72<<2;
                        end
                        else
                        if (pixel_count<=(10'd103*5))
                        begin
                            // magenta
                            yc_0 <= 10'd184<<2;
                        end
                        else
                        if (pixel_count<=(10'd103*6))
                        begin
                            // red
                            yc_0 <= 10'd100<<2;
                        end
                        else
                        begin
                            // blue
                            yc_0 <= 10'd212<<2;
                        end
                    end
                    else
                    // 2) XX'
                    if (line<=second_count)    
                       begin
                        // each line happens every 103 pixels except the
                        // last one which is only 102 pixels wide
                        if (pixel_count<=10'd103)
                        begin
                            // blue
                            yc_0 <= 10'd212<<2;
                        end
                        else
                        if (pixel_count<=(10'd103*2))
                        begin
                            // black
                            yc_0 <= 10'd128<<2;
                        end
                        else
                        if (pixel_count<=(10'd103*3))
                        begin
                            // magenta
                            yc_0 <= 10'd184<<2;
                        end
                        else
                        if (pixel_count<=(10'd103*4))
                        begin
                            // black
                            yc_0 <= 10'd128<<2;
                        end
                        else
                        if (pixel_count<=(10'd103*5))
                        begin
                            // cyan
                            yc_0 <= 10'd156<<2;
                        end
                        else
                        if (pixel_count<=(10'd103*6))
                        begin
                            // black
                            yc_0 <= 10'd128<<2;
                        end
                        else
                        begin
                            // gray
                            yc_0 <= 10'd128<<2;
                        end
                       end
                       else
                       // 3) YY'
                       begin
                           if (pixel_count<=10'd128)
                           begin
                               // -I
                               yc_0 <= 10'd158<<2;
                           end
                           else
                           if (pixel_count<=(10'd128*2))
                           begin
                               // white
                               yc_0 <= 10'd128<<2;
                           end
                           else
                           if (pixel_count<=(10'd128*3))
                           begin
                               // +Q
                               yc_0 <= 10'd175<<2;
                           end
                           else
                           if (pixel_count<=(10'd128*4))
                           begin
                               // black
                               yc_0 <= 10'd128<<2;
                           end
                           else
                           if (pixel_count<=((10'd128*4)+10'd35))
                           begin
                               // black - 4
                               yc_0 <= 10'd128<<2;
                           end
                           else
                           if (pixel_count<=((10'd128*4)+(10'd35*2)))
                           begin
                               // black
                               yc_0 <= 10'd128<<2;
                           end
                           else
                           if (pixel_count<=((10'd128*4)+(10'd35*3)+10'd1))
                           begin
                               // black + 4
                               yc_0 <= 10'd128<<2;
                           end
                           else
                           begin
                               // black
                               yc_0 <= 10'd128<<2;
                           end
                       end
                end // CB0
                Y0 : begin
                    // 1) regular color bars
                    if (line<=first_count)    
                    begin
                        // each line happens every 103 pixels except the
                        // last one which is only 102 pixels wide
                        if (pixel_count<=10'd103)
                        begin
                            // gray
                            yc_0 <= 10'd180<<2;
                        end
                        else
                        if (pixel_count<=(10'd103*2))
                        begin
                            // yellow
                            yc_0 <= 10'd162<<2;
                        end
                        else
                        if (pixel_count<=(10'd103*3))
                        begin
                            // cyan
                            yc_0 <= 10'd131<<2;
                        end
                        else
                        if (pixel_count<=(10'd103*4))
                        begin
                            // green
                            yc_0 <= 10'd112<<2;
                        end
                        else
                        if (pixel_count<=(10'd103*5))
                        begin
                            // magenta
                            yc_0 <= 10'd84<<2;
                        end
                        else
                        if (pixel_count<=(10'd103*6))
                        begin
                            // red
                            yc_0 <= 10'd65<<2;
                        end
                        else
                        begin
                            // blue
                            yc_0 <= 10'd35<<2;
                        end
                    end
                    else
                    // 2) XX'
                    if (line<=second_count)    
                       begin
                        // each line happens every 103 pixels except the
                        // last one which is only 102 pixels wide
                        if (pixel_count<=10'd103)
                        begin
                            // blue
                            yc_0 <= 10'd35<<2;
                        end
                        else
                        if (pixel_count<=(10'd103*2))
                        begin
                            // black
                            yc_0 <= 10'd16<<2;
                        end
                        else
                        if (pixel_count<=(10'd103*3))
                        begin
                            // magenta
                            yc_0 <= 10'd84<<2;
                        end
                        else
                        if (pixel_count<=(10'd103*4))
                        begin
                            // black
                            yc_0 <= 10'd16<<2;
                        end
                        else
                        if (pixel_count<=(10'd103*5))
                        begin
                            // cyan
                            yc_0 <= 10'd131<<2;
                        end
                        else
                        if (pixel_count<=(10'd103*6))
                        begin
                            // black
                            yc_0 <= 10'd16<<2;
                        end
                        else
                        begin
                            // gray
                            yc_0 <= 10'd180<<2;
                        end
                       end
                       else
                       // 3) YY'
                       begin
                           if (pixel_count<=10'd128)
                           begin
                               // -I
                               yc_0 <= 10'd16<<2;
                           end
                           else
                           if (pixel_count<=(10'd128*2))
                           begin
                               // white
                               yc_0 <= 10'd235<<2;
                           end
                           else
                           if (pixel_count<=(10'd128*3))
                           begin
                               // +Q
                               yc_0 <= 10'd16<<2;
                           end
                           else
                           if (pixel_count<=(10'd128*4))
                           begin
                               // black
                               yc_0 <= 10'd16<<2;
                           end
                           else
                           if (pixel_count<=((10'd128*4)+10'd35))
                           begin
                               // black - 4
                               yc_0 <= 10'd8<<2;
                           end
                           else
                           if (pixel_count<=((10'd128*4)+(10'd35*2)))
                           begin
                               // black
                               yc_0 <= 10'd16<<2;
                           end
                           else
                           if (pixel_count<=((10'd128*4)+(10'd35*3)+10'd1))
                           begin
                               // black + 4
                               yc_0 <= 10'd27<<2;
                           end
                           else
                           begin
                               // black
                               yc_0 <= 10'd16<<2;
                           end
                       end
                end // Y0
                CR0 : begin
                    // 1) regular color bars
                    if (line<=first_count)    
                    begin
                        // each line happens every 103 pixels except the
                        // last one which is only 102 pixels wide
                        if (pixel_count<=10'd103)
                        begin
                            // gray
                            yc_0 <= 10'd128<<2;
                        end
                        else
                        if (pixel_count<=(10'd103*2))
                        begin
                            // yellow
                            yc_0 <= 10'd142<<2;
                        end
                        else
                        if (pixel_count<=(10'd103*3))
                        begin
                            // cyan
                            yc_0 <= 10'd44<<2;
                        end
                        else
                        if (pixel_count<=(10'd103*4))
                        begin
                            // green
                            yc_0 <= 10'd58<<2;
                        end
                        else
                        if (pixel_count<=(10'd103*5))
                        begin
                            // magenta
                            yc_0 <= 10'd198<<2;
                        end
                        else
                        if (pixel_count<=(10'd103*6))
                        begin
                            // red
                            yc_0 <= 10'd212<<2;
                        end
                        else
                        begin
                            // blue
                            yc_0 <= 10'd114<<2;
                        end
                    end
                    else
                    // 2) XX'
                    if (line<=second_count)    
                       begin
                        // each line happens every 103 pixels except the
                        // last one which is only 102 pixels wide
                        if (pixel_count<=10'd103)
                        begin
                            // blue
                            yc_0 <= 10'd114<<2;
                        end
                        else
                        if (pixel_count<=(10'd103*2))
                        begin
                            // black
                            yc_0 <= 10'd128<<2;
                        end
                        else
                        if (pixel_count<=(10'd103*3))
                        begin
                            // magenta
                            yc_0 <= 10'd198<<2;
                        end
                        else
                        if (pixel_count<=(10'd103*4))
                        begin
                            // black
                            yc_0 <= 10'd128<<2;
                        end
                        else
                        if (pixel_count<=(10'd103*5))
                        begin
                            // cyan
                            yc_0 <= 10'd44<<2;
                        end
                        else
                        if (pixel_count<=(10'd103*6))
                        begin
                            // black
                            yc_0 <= 10'd128<<2;
                        end
                        else
                        begin
                            // gray
                            yc_0 <= 10'd128<<2;
                        end
                       end
                       else
                       // 3) YY'
                       begin
                           if (pixel_count<=10'd128)
                           begin
                               // -I
                               yc_0 <= 10'd95<<2;
                           end
                           else
                           if (pixel_count<=(10'd128*2))
                           begin
                               // white
                               yc_0 <= 10'd128<<2;
                           end
                           else
                           if (pixel_count<=(10'd128*3))
                           begin
                               // +Q
                               yc_0 <= 10'd148<<2;
                           end
                           else
                           if (pixel_count<=(10'd128*4))
                           begin
                               // black
                               yc_0 <= 10'd128<<2;
                           end
                           else
                           if (pixel_count<=((10'd128*4)+10'd35))
                           begin
                               // black - 4
                               yc_0 <= 10'd128<<2;
                           end
                           else
                           if (pixel_count<=((10'd128*4)+(10'd35*2)))
                           begin
                               // black
                               yc_0 <= 10'd128<<2;
                           end
                           else
                           if (pixel_count<=((10'd128*4)+(10'd35*3)+10'd1))
                           begin
                               // black + 4
                               yc_0 <= 10'd128<<2;
                           end
                           else
                           begin
                               // black
                               yc_0 <= 10'd128<<2;
                           end
                       end
                end // CR0
                Y1 : begin
                    // 1) regular color bars
                    if (line<=first_count)    
                    begin
                        // each line happens every 103 pixels except the
                        // last one which is only 102 pixels wide
                        if (pixel_count<=10'd103)
                        begin
                            // gray
                            yc_0 <= 10'd180<<2;
                        end
                        else
                        if (pixel_count<=(10'd103*2))
                        begin
                            // yellow
                            yc_0 <= 10'd162<<2;
                        end
                        else
                        if (pixel_count<=(10'd103*3))
                        begin
                            // cyan
                            yc_0 <= 10'd131<<2;
                        end
                        else
                        if (pixel_count<=(10'd103*4))
                        begin
                            // green
                            yc_0 <= 10'd112<<2;
                        end
                        else
                        if (pixel_count<=(10'd103*5))
                        begin
                            // magenta
                            yc_0 <= 10'd84<<2;
                        end
                        else
                        if (pixel_count<=(10'd103*6))
                        begin
                            // red
                            yc_0 <= 10'd65<<2;
                        end
                        else
                        begin
                            // blue
                            yc_0 <= 10'd35<<2;
                        end
                    end
                    else
                    // 2) XX'
                    if (line<=second_count)    
                       begin
                        // each line happens every 103 pixels except the
                        // last one which is only 102 pixels wide
                        if (pixel_count<=10'd103)
                        begin
                            // blue
                            yc_0 <= 10'd35<<2;
                        end
                        else
                        if (pixel_count<=(10'd103*2))
                        begin
                            // black
                            yc_0 <= 10'd16<<2;
                        end
                        else
                        if (pixel_count<=(10'd103*3))
                        begin
                            // magenta
                            yc_0 <= 10'd84<<2;
                        end
                        else
                        if (pixel_count<=(10'd103*4))
                        begin
                            // black
                            yc_0 <= 10'd16<<2;
                        end
                        else
                        if (pixel_count<=(10'd103*5))
                        begin
                            // cyan
                            yc_0 <= 10'd131<<2;
                        end
                        else
                        if (pixel_count<=(10'd103*6))
                        begin
                            // black
                            yc_0 <= 10'd16<<2;
                        end
                        else
                        begin
                            // gray
                            yc_0 <= 10'd180<<2;
                        end
                       end
                       else
                       // 3) YY'
                       begin
                           if (pixel_count<=10'd128)
                           begin
                               // -I
                               yc_0 <= 10'd16<<2;
                           end
                           else
                           if (pixel_count<=(10'd128*2))
                           begin
                               // white
                               yc_0 <= 10'd235<<2;
                           end
                           else
                           if (pixel_count<=(10'd128*3))
                           begin
                               // +Q
                               yc_0 <= 10'd16<<2;
                           end
                           else
                           if (pixel_count<=(10'd128*4))
                           begin
                               // black
                               yc_0 <= 10'd16<<2;
                           end
                           else
                           if (pixel_count<=((10'd128*4)+10'd35))
                           begin
                               // black - 4
                               yc_0 <= 10'd8<<2;
                           end
                           else
                           if (pixel_count<=((10'd128*4)+(10'd35*2)))
                           begin
                               // black
                               yc_0 <= 10'd16<<2;
                           end
                           else
                           if (pixel_count<=((10'd128*4)+(10'd35*3)+10'd1))
                           begin
                               // black + 4
                               yc_0 <= 10'd27<<2;
                           end
                           else
                           begin
                               // black
                               yc_0 <= 10'd16<<2;
                           end
                       end
                end // Y1
            endcase
        end
        else
        begin
            // complete last pixel
            if (pixel_count==10'd720)
            begin
                if (line<=first_count)    
                begin
                    yc_0 <= 10'd35<<2;  // blue
                end
                else
                if (line<=second_count)    
                begin
                    yc_0 <= 10'd180<<2; // gray
                end
                else
                begin
                    yc_0 <= 10'd16<<2;  // black
                end
                pixel_count <= 10'd0;
            end
            else
            begin
                yc_0 <= 10'h040; // Green
            end
            yc_count <= 2'd3;
            yc_pol <= 1'b0;
        end // hactive_and_vactive_eq_1
    end // else reset_n

endmodule // vc_eg1
