// 10-bit 656-4 Digital Video Encoder Module
// By Raul Lopez, PugMedia Inc.
// Copyright 2005-2006 PugMedia Inc., all rights reserved
// Date of creation: May 4, 2005, 10:08PM PST
// Update: Feb 4, 2006  version 02_2006 (Silicon Proven)
// Update: Feb 25, 2006 version 02_2006_1
//  - Took out registers not used: field, video_in_y_reg, video_in_c_reg
// Update: April 2, 2006 version 03_2006_1
//  - Cleaned up synthesis warnings
// Update: March 7, 2007
//  - conversion to 10 bits : DONE
// TODO:
// - Verify 625 TIMING : DONE
// - Add 10-bit input through video_in_y : DONE
// - Add VANC output and switching during ACTIVE video : DONE

// Standard

`define S480I           1'b1

// Bit-widths
`define LINE_COUNT_WIDTH    10  // 0-1023 lines
`define PIXEL_COUNT_WIDTH   11  // 0-2047 pixels per line

module vc_656o(
    input wire reset_n, 
    input wire clk, 
    input wire standard, 
	input wire [9:0] video_in_y, 
    input wire [9:0] video_in_c,
    input wire [9:0] anc,
    input wire p10bit,              // whether input is 10-bit only
    output reg [9:0] line,
    output reg hblanking,           // Horizontal Blanking
	output reg hactive,             // Active Horizontal
    output reg vactive,             // Active Vertical
    output wire vanc,               // VANC period
	output reg [9:0] data
);
reg [3:0] state_reg; // 16 possible states
reg [`LINE_COUNT_WIDTH-1:0] last_line; // 0-1023 lines
reg [`LINE_COUNT_WIDTH-1:0] first_active_line_f0;
reg [`LINE_COUNT_WIDTH-1:0] first_active_line_f1;
reg [`LINE_COUNT_WIDTH-1:0] last_active_line_f0;
reg [`LINE_COUNT_WIDTH-1:0] last_active_line_f1;
reg [`LINE_COUNT_WIDTH-1:0] begin_f0;
reg [`LINE_COUNT_WIDTH-1:0] begin_f1;
reg [`PIXEL_COUNT_WIDTH-1:0] pixel;             // 0-2047 pixels
reg [`PIXEL_COUNT_WIDTH-1:0] last_active_pixel;
reg [`PIXEL_COUNT_WIDTH-1:0] last_blanking_pixel;
reg H;
reg V;
reg V_minus_one;
reg F;
reg P3;
reg P2;
reg P1;
reg P0;
assign vanc = hactive & ~vactive;
// States
parameter
    IDLE            = 4'd0,
    EAV_FF          = 4'd1,
    EAV_FIRST_00    = 4'd2,
    EAV_SECOND_00   = 4'd3,
    EAV             = 4'd4,
    BLANKING        = 4'd5,
    SAV_FIRST_00    = 4'd6,
    SAV_SECOND_00   = 4'd7,
    SAV             = 4'd8,
    ACTIVE          = 4'd9;

always @(posedge clk or negedge reset_n)
begin : master_always
    if (reset_n==0)
    begin : if_reset_n
        data <= 10'h040;  // Start with Luma blanking which was the last 
                        // before a reference code
        state_reg <= IDLE;
        H <= 1'b1;
        V <= 1'b1;
        V_minus_one <= 1'b1;
        F <= 1'b1;
        hactive <= 1'b0;
        vactive <= 1'b0;
        hblanking <= 1'b0;
        pixel <= `PIXEL_COUNT_WIDTH'd0;
        // reset to NTSC
        first_active_line_f0 <= `LINE_COUNT_WIDTH'd20;
        last_active_line_f0 <= `LINE_COUNT_WIDTH'd263;
        first_active_line_f1 <= `LINE_COUNT_WIDTH'd283;
        last_active_line_f1 <= `LINE_COUNT_WIDTH'd525;
        begin_f0 <= `LINE_COUNT_WIDTH'd4;
        begin_f1 <= `LINE_COUNT_WIDTH'd266;
        last_line <= `LINE_COUNT_WIDTH'd525;
        last_blanking_pixel <= `PIXEL_COUNT_WIDTH'd268
                                +`PIXEL_COUNT_WIDTH'd4; // 1716-1440-4
        last_active_pixel <=`PIXEL_COUNT_WIDTH'd4
                                +`PIXEL_COUNT_WIDTH'd268
                                +`PIXEL_COUNT_WIDTH'd4
                                +`PIXEL_COUNT_WIDTH'd1440; 
        line <= `LINE_COUNT_WIDTH'd525; // start as NTSC
    end // if_reset_n
    else
    begin : else_reset_n
        // Create stream
        case (state_reg)
            IDLE : // 0
                begin : case_idle
                    // change line parameters per standard
                    if (standard==`S480I)
                    begin : if_standard_S480I
                        // Initialize for 480i
                        first_active_line_f0 <= `LINE_COUNT_WIDTH'd20;
                        last_active_line_f0 <= `LINE_COUNT_WIDTH'd263;
                        first_active_line_f1 <= `LINE_COUNT_WIDTH'd283;
                        last_active_line_f1 <= `LINE_COUNT_WIDTH'd525;
                        begin_f0 <= `LINE_COUNT_WIDTH'd4;
                        begin_f1 <= `LINE_COUNT_WIDTH'd266;
                        last_line <= `LINE_COUNT_WIDTH'd525;
                        last_blanking_pixel <= `PIXEL_COUNT_WIDTH'd268
                                                +`PIXEL_COUNT_WIDTH'd4; // 1716-1440-4
                        last_active_pixel <=`PIXEL_COUNT_WIDTH'd4
                                                +`PIXEL_COUNT_WIDTH'd268
                                                +`PIXEL_COUNT_WIDTH'd4
                                                +`PIXEL_COUNT_WIDTH'd1440; 
                        line <= `LINE_COUNT_WIDTH'd525; // after reset
                    end //  if_standard_S480I
                    else 
                    begin : else_if_standard_S480I
                        // Initialize for 576i
                        first_active_line_f0 <= `LINE_COUNT_WIDTH'd23;
                        last_active_line_f0 <= `LINE_COUNT_WIDTH'd310;
                        first_active_line_f1 <= `LINE_COUNT_WIDTH'd336;
                        last_active_line_f1 <= `LINE_COUNT_WIDTH'd623;
                        begin_f0 <= `LINE_COUNT_WIDTH'd1;
                        begin_f1 <= `LINE_COUNT_WIDTH'd313;
                        last_line <= `LINE_COUNT_WIDTH'd625;
                        line <= `LINE_COUNT_WIDTH'd625; // after reset
                        last_blanking_pixel <= `PIXEL_COUNT_WIDTH'd280
                                                +`PIXEL_COUNT_WIDTH'd4; // 1728-1440-4
                        last_active_pixel <=`PIXEL_COUNT_WIDTH'd4
                                                +`PIXEL_COUNT_WIDTH'd280
                                                +`PIXEL_COUNT_WIDTH'd4
                                                +`PIXEL_COUNT_WIDTH'd1440; 
                    end //  else_if_standard_S480I
                    state_reg <= EAV_FF;
                end //  case_idle
            EAV_FF : // 1
                begin : case_eav_ff // 1
                    data <= 10'h3ff;
                    state_reg <= EAV_FIRST_00;
                    pixel <= pixel+`PIXEL_COUNT_WIDTH'd1;
                    // increment line for end of field test
                    if (line==last_line)
                    begin
                        line <= `LINE_COUNT_WIDTH'd1;
                    end
                    else
                    begin
                        line <= line + `LINE_COUNT_WIDTH'd1;
                    end
                    hblanking <= 1'b1; // Four clocks ahead of data
                end //  case_eav_ff
            EAV_FIRST_00 : // 2
                begin : case_eav_first_00
                    data <= 10'h000;
                    state_reg <= EAV_SECOND_00;
                    H <= 1'b1;
                    pixel <= pixel+`PIXEL_COUNT_WIDTH'd1;
                   
                    if (
                        (line<first_active_line_f0)
                        ||  (   (line>last_active_line_f0)
                                && (line<first_active_line_f1)
                            )
                        || (line>last_active_line_f1)
                       )
                    begin
                        V <= 1'b1;
                    end
                    else
                    begin
                        V <= 1'b0;
                    end

                    // reset F
                    if (line==begin_f0) 
                    begin : if_line_eq_begin_f0
                        F <= 1'b0;
                    end //  if_line_eq_begin_f0

                    // set F
                    if (line==begin_f1) 
                    begin : if_line_eq_begin_f1
                        F <= 1'b1;
                    end //  if_line_eq_begin_f1
                   
                    // set V_minus_one
                    if (
                            (line==last_active_line_f0) 
                            || (line==last_active_line_f1)
                       )
                    begin
                        V_minus_one <= 1'b1;
                    end
                    else
                    if (
                            (line==first_active_line_f0)
                            || (line==first_active_line_f1)
                       )
                    begin
                        V_minus_one <= 1'b0;
                    end
                   
                end //  case_first_00
            EAV_SECOND_00 : 
                begin : case_eav_second_00
                    state_reg <= EAV; // Data remains assigned 0x00
                    P3 <= V ^ H;
                    P2 <= F ^ H;
                    P1 <= F ^ V;
                    P0 <= F ^ V ^ H;
                    pixel <= pixel+`PIXEL_COUNT_WIDTH'd1;
				end // case_eav_second_00
            EAV : 
                begin : case_eav
                    data <= {1'b1,F,V,H,P3,P2,P1,P0,2'b00};
                    state_reg <= BLANKING;
                    pixel <= pixel+`PIXEL_COUNT_WIDTH'd1;
                end //  case_eav
            BLANKING :
                begin : case_blanking
                    pixel <= pixel+`PIXEL_COUNT_WIDTH'd1;
                    if (pixel==last_blanking_pixel)
                    begin : if_pixel_eq_last_blanking_pixel  
						data <= 10'h3ff;
						state_reg <= SAV_FIRST_00;
                        hactive <= 1'b1; // Three pixels ahead of time
                        if (V==1'b0)
                        begin : if_v_eq_0
                            vactive <= 1'b1; // Three pixels ahead of time
                        end
					end //  if_pixel_eq_last_blanking_pixel
					else
                    begin : else_pixel_eq_last_blanking_pixel
                        if (pixel==(last_blanking_pixel-`PIXEL_COUNT_WIDTH'd4)) 
                        begin
                            hblanking <= 1'b0;
                        end
                        data <= anc;
                    end	//  else_pixel_eq_last_blanking_pixel
                end // case_blanking
            SAV_FIRST_00 : 
                begin : case_sav_first_00
                    data <= 10'h000;
                    state_reg <= SAV_SECOND_00;
                    H <= 1'b0;
                    pixel <= pixel+`PIXEL_COUNT_WIDTH'd1;
		        end //  case_sav_first_00
            SAV_SECOND_00 : 
                begin : case_sav_second_00
                    state_reg <= SAV; // Data remains at 0x00
                    P3 <= V ^ H;
                    P2 <= F ^ H;
                    P1 <= F ^ V;
                    P0 <= F ^ V ^ H;
                    pixel <= pixel+`PIXEL_COUNT_WIDTH'd1;
				end //  case_sav_second_00
            SAV : 
                begin : case_sav
                    data <= {1'b1,F,V,H,P3,P2,P1,P0,2'b00};
                    state_reg <= ACTIVE;
                    pixel <= pixel+`PIXEL_COUNT_WIDTH'd1;
				end //  case_sav
            ACTIVE :
                begin : case_active
                    if (pixel==last_active_pixel)
                    begin : pixel_eq_last_active_pixel
                        // increment line for end of field test
                        if (line==last_line)
                        begin
                            line <= `LINE_COUNT_WIDTH'd1;
                        end
                        else
                        begin
                            line <= line + `LINE_COUNT_WIDTH'd1;
                        end
                        state_reg <= EAV_FIRST_00; // Prepare for reference code
                        data <= 10'h3ff;
                        pixel <= `PIXEL_COUNT_WIDTH'd1;
                        hblanking <= 1'b1; // Four clocks ahead of data
                    end //  pixel_eq_last_active_pixel
                    else
                    begin : else_pixel_eq_last_active_pixel
                        pixel <= pixel+`PIXEL_COUNT_WIDTH'd1;
                        // hactive is used for sampling external data
                        if (pixel==(last_active_pixel-`PIXEL_COUNT_WIDTH'd4)) 
                            begin : pixel_eq_last_active_pixel_minus_2
                                hactive <= 1'b0; // End early
                                if (V_minus_one==1'b1)
                                begin : if_v_eq_1
                                    vactive <= 1'b0;
                                end
                            end //  pixel_eq_last_active_pixel_minus_2
                        // DATA output, output anc if V==1
                        if (V==1)
                        begin
                            data <= anc;
                        end
                        else
                        begin
                            if (p10bit==1'b1)
                            begin
                                // fix to video values
                                if (video_in_y>10'h3fc)
                                    data <= 10'h3fc;
                                else
                                    if (video_in_y<10'h004)
                                        data <= 10'h004;
                                    else
                                        data <= video_in_y;
                            end // if p10bit_eq_1
                            else
                            begin
                                if (pixel[0]==1'b0) // Alternate assigning y and c : CbYCrY
                                begin : active_pixel_0_eq_0
                                    // fix to video values
                                    if (video_in_c>10'h3fc)
                                        data <= 10'h3fc;
                                    else
                                        if (video_in_c<10'h004)
                                            data <= 10'h004;
                                        else
                                            data <= video_in_c;
                                end //  active_pixel_0_eq_0/
                                else
                                begin : else_active_pixel_0_eq_0
                                    if (video_in_y>10'h3fc)
                                        data <= 10'h3fc;
                                    else
                                        if (video_in_y<10'h004)
                                            data <= 10'h004;
                                        else
                                            data <= video_in_y;
                                end //  else_active_pixel_0_eq_0
                            end // if p10bit_eq_0
                         end // if V==0
                    end // else_pixel_eq_last_active_pixel
                end // case_active
        endcase
    end // else_reset_n
end // master_always
endmodule // vc_656o
