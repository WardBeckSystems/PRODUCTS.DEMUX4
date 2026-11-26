//------------------------------------------------------------------------------ 
// Copyright (c) 2007 Xilinx, Inc. 
// All Rights Reserved 
//------------------------------------------------------------------------------ 
//   ____  ____ 
//  /   /\/   / 
// /___/  \  /   Vendor: Xilinx 
// \   \   \/    Author: Reed P.Tidwell, Advanced Product Division, Xilinx, Inc.
//  \   \        Filename: $RCSfile: audio_det.v,v $
//  /   /        Date Last Modified:  $Date: 2008-03-12 09:43:17-06 $
// /___/   /\    Date Created: July 19, 2007
// \   \  /  \ 
//  \___\/\___\ 
// 
//
// Revision History: 
// $Log: audio_det.v,v $
// Revision 1.9  2008-03-12 09:43:17-06  reedt
// March 2008 release.
//
// Revision 1.7  2008-02-13 17:35:47-07  reedt
// Feb. 2008 release.
//
//------------------------------------------------------------------------------ 
//
// LIMITED WARRANTY AND DISCLAMER. These designs are provided to you "as is" or 
// as a template to make your own working designs exclusively with Xilinx
// products. Xilinx and its licensors make and you receive no warranties or 
// conditions, express, implied, statutory or otherwise, and Xilinx specifically
// disclaims any implied warranties of merchantability, non-infringement, or 
// fitness for a particular purpose. Xilinx does not warrant that the functions
// contained in these designs will meet your requirements, or that the operation
// of these designs will be uninterrupted or error free, or that defects in the 
// Designs will be corrected. Furthermore, Xilinx does not warrant or make any 
// representations regarding use or the results of the use of the designs in 
// terms of correctness, accuracy, reliability, or otherwise. The designs are 
// not covered by any other agreement that you may have with Xilinx. 
//
// LIMITATION OF LIABILITY. In no event will Xilinx or its licensors be liable 
// for any damages, including without limitation direct, indirect, incidental, 
// special, reliance or consequential damages arising from the use or operation 
// of the designs or accompanying documentation, however caused and on any 
// theory of liability. This limitation will apply even if Xilinx has been 
// advised of the possibility of such damage. This limitation shall apply 
// not-withstanding the failure of the essential purpose of any limited 
// remedies herein.
//------------------------------------------------------------------------------ 
//
//  This module monitors the incoming video stream, checking for EAV, SAV, and 
//  ancillary data packets.  In particular, it looks for  audio data packets and 
//  audio control packets to be extracted.  
//  This module is partitioned such that it can serve for all 
//  four audio groups (16 channels) 
//
//------------------------------------------------------------------------------

`timescale 1 ps	/ 1ps

module audio_det(	
  input             clk,
  input             rst,
  input             ce,
  input   [9:0]     vid_in,         // video stream
  
  output  [63:0]     cs_audio_det,   // chipscope diagnostic port
  
  output reg        eav,            // EAV flag
  output reg        sav,            // SAV flag
  output reg        start_anc_pkt,  // start of ancillary packet
  output reg        valid_d_pkt,    // audio data packet present
  output reg        valid_c_pkt,    // audio control packet present
  output reg [3:0]  fifo_wren,      // fifo write enable
  output reg [3:0]  aud_group,      //  group valid, decoded: 1 bit/ group
  output reg [5:0]  udw_num,        // user data word (UDW) number
  output reg [10:0] line_num,        // line number
  output reg        parity_err,     // parity error flag
  output reg        chksum_err    // checksum error flag
  );
  
  localparam MSB_STATE = 4; 				// MSB of state	number
//
// State machine state assignments
//
  localparam [MSB_STATE:0]
	  STATE_WAIT		     = 5'd0,                  // 0
	  STATE_EAV0		     = STATE_WAIT		     + 1,
	  STATE_EAV1		     = STATE_EAV0		     + 1,
	  STATE_EAV2		     = STATE_EAV1		     + 1,
	  STATE_EAV_XYZ	     = STATE_EAV2		     + 1, // 4
    STATE_SAV_XYZ      = STATE_EAV_XYZ     + 1,
	  STATE_LN0	  	     = STATE_SAV_XYZ 	   + 1,
	  STATE_LN1		       = STATE_LN0	  	   + 1,
    STATE_CRC          = STATE_LN1		     + 1, // 8
    STATE_ADF0         = STATE_CRC         + 1,
	  STATE_ADF1   	     = STATE_ADF0        + 1,
	  STATE_ADF2   	     = STATE_ADF1   	   + 1,
	  STATE_DID   	     = STATE_ADF2   	   + 1, // 12
	  STATE_DBN   	     = STATE_DID   	     + 1,
    STATE_DC           = STATE_DBN         + 1,
    STATE_COUNT_UDWS   = STATE_DC   	     + 1,
	  STATE_CHKSUM       = STATE_COUNT_UDWS  + 1 // 16
  ;                                      
  //
   
  (* FSM_ENCODING = "user" *)                                                                               
  reg   [MSB_STATE:0] state;       // State variable
  reg   [MSB_STATE:0] next_state;  // Next state variable
  reg   [7:0]     word_cnt;        // video word counter
  reg   [7:0]     max_cnt = 8'h1F; // maximum count for word counter
  reg             word_cnt_rst;
  reg             tcnt;            // terminal count
  reg             udw_num_rst;     // reset for UDW counter             
  reg   [9:0]     did_reg;         // the DID value picked off of the ADF2 reg
  reg             aud_d_pkt;       // indicates the current packet is an audio data pkt
  reg             aud_c_pkt;       // current packet is an audio control packet
  reg   [6:0]     line_num_lsbs;   // temporary storaga for LSB of line number
  reg   [9:0]     vid_in_reg;      // registered version of vid_in
  reg   [8:0]     chksum_adder;    // checksum adder
  reg             reset_chksum;    // reset checksum flag

  assign cs_audio_det =  state;     
 
  
  //
  // Decode Packet type based on device ID
  //
  always @ (posedge clk) begin
    if (ce) begin
      aud_d_pkt <= 0;
      aud_c_pkt <= 0;
      aud_group <= 4'b0000;
      case (did_reg)
        10'h2E7: begin            // Group 1 data
          aud_d_pkt <= 1;
          aud_group <= 4'b0001;       
        end
        10'h1E3: begin            // Group 1 control
          aud_c_pkt <= 1;
          aud_group <= 4'b0001;       
        end            
        10'h1E6: begin            // Group 2 data
          aud_d_pkt <= 1;
          aud_group <= 4'b0010;       
        end
        10'h2E2: begin            // Group 2 control
          aud_c_pkt <= 1;
          aud_group <= 4'b0010;       
        end
        10'h1E5: begin            // Group 3 data
          aud_d_pkt <= 1;
          aud_group <= 4'b0100;       
        end
        10'h2E1: begin            // Group 3 control
          aud_c_pkt <= 1;
          aud_group <= 4'b0100;       
        end
        10'h2E4: begin            // Group 4 data
          aud_d_pkt <= 1;
          aud_group <= 4'b1000;       
        end
        10'h1E0: begin            // Group 4 control
          aud_c_pkt <= 1;
          aud_group <= 4'b1000;       
        end
        default: begin  end
      endcase
    end // if ce
  end //always
  
  always @ *  begin
    case (state)       
      STATE_WAIT:
        if ( vid_in == 10'h3FF)
          next_state = STATE_EAV0;
         else
           next_state = STATE_WAIT;
           
      STATE_EAV0:
        if (vid_in == 10'h000)
         	next_state = STATE_EAV1;
        else
          next_state = STATE_WAIT;
          	   
      STATE_EAV1:		   
        if (vid_in == 10'h000)
         	next_state = STATE_EAV2;
        else
          next_state = STATE_WAIT;
          	   
      STATE_EAV2:	
        if (vid_in[6]) 
          next_state = STATE_EAV_XYZ;
        else
          next_state = STATE_SAV_XYZ;
      STATE_EAV_XYZ:	
        next_state = STATE_LN0;
      STATE_SAV_XYZ:
        next_state = STATE_WAIT;            	   
      STATE_LN0:
        next_state = STATE_LN1;	  	   
      STATE_LN1:
        next_state = STATE_CRC;
        		     
      STATE_CRC:
        if (word_cnt == 1) begin
          if (vid_in == 10'h000)
            next_state = STATE_ADF0;
          else 
            next_state = STATE_WAIT;
        end       
        else
          next_state = STATE_CRC;
               
      STATE_ADF0:
        if (vid_in == 10'h3FF)
          next_state = STATE_ADF1;
        else 
          next_state = STATE_WAIT;
                 
      STATE_ADF1:
        if (vid_in == 10'h3FF)
          next_state = STATE_ADF2;
        else 
          next_state = STATE_WAIT;

      STATE_ADF2:
         next_state = STATE_DID;          
          	   
      STATE_DID:
        next_state = STATE_DBN; 
          	   
      STATE_DBN:  
       	next_state = STATE_DC;
      
      STATE_DC:  
       	next_state = STATE_COUNT_UDWS;
           
      STATE_COUNT_UDWS:
        if (tcnt)
          next_state = STATE_CHKSUM;
        else
          next_state = STATE_COUNT_UDWS;
          
      STATE_CHKSUM:
          if ( vid_in == 10'h000)    
            next_state = STATE_ADF0;
          else                        
            next_state = STATE_WAIT;
           
      default:
        next_state = STATE_WAIT;
    endcase
  end   //always
    
  always @ (posedge clk) begin
    if (ce) begin
      state <= next_state; 
      
      // default  states
      word_cnt_rst   <= 1;
      eav            <= 0;
      sav            <= 0;
      start_anc_pkt  <= 0;
      valid_d_pkt    <= 0;
      valid_c_pkt    <= 0;
      udw_num_rst    <= 0;
      fifo_wren      <= 4'h0;
      reset_chksum   <= 0;
      
               
      case(next_state)
        STATE_WAIT: begin end		   
        STATE_EAV0: begin end		   
        STATE_EAV1: begin end		   
        STATE_EAV2: begin end		   
        STATE_EAV_XYZ	:
          eav <= 1'b1;
        STATE_SAV_XYZ	:
          sav <= 1'b1; 	   
        STATE_LN0	:
          line_num_lsbs <=  vid_in[8:2]; 	   
        STATE_LN1	:	
          line_num <= {vid_in[5:2], line_num_lsbs};     
        STATE_CRC : begin
          word_cnt_rst <= 0;
          max_cnt <= 1; 
        end
                
        STATE_ADF0: 
          start_anc_pkt <= 1;     
        STATE_ADF1: begin end   	   
        STATE_ADF2: 
          reset_chksum <= 1;                  
        STATE_DID : begin 
          did_reg <= vid_in;
        end 
         	   
        STATE_DBN : begin end
            
        STATE_DC : begin
          max_cnt <= vid_in[7:0]-2; 
          udw_num_rst <= 1;
        end
        
        STATE_COUNT_UDWS: begin
          word_cnt_rst <= 0;
          if (aud_d_pkt)
            valid_d_pkt <= 1;
          if (aud_c_pkt)
            valid_c_pkt <= 1;
		    end
 
        STATE_CHKSUM: begin
          if (valid_d_pkt) begin
            fifo_wren <= aud_group; 
          end
            reset_chksum <= 1;
		    end
          
        default:  begin end
      endcase 
      
      //
      // word counter
      //
      
      if (word_cnt_rst | tcnt)
        word_cnt <= 0;
      else 
        word_cnt <= word_cnt + 1;
        
      tcnt <= valid_d_pkt? (word_cnt == 5'h16):(word_cnt == max_cnt);
      
      //
      // UDW counter
      //
      if (udw_num_rst)
        udw_num <= 0;
      else 
        udw_num <= udw_num + 1;
        
      //
      // Parity and checksum error checking
      //
      vid_in_reg <= vid_in;
      
      if (reset_chksum)
        chksum_adder <= 0;
      else
        chksum_adder <= chksum_adder + vid_in_reg[8:0];
      
      chksum_err <= 0;       // defaults
      parity_err <= 0;        
      case (state)
        STATE_DID,
        STATE_DBN,
        STATE_DC: begin
          if (!((^vid_in_reg[8:0]== 0) && (vid_in_reg[9] ==  !vid_in_reg[8]) ))
            parity_err <= 1;
        end
        STATE_COUNT_UDWS: begin
          if (valid_d_pkt || (valid_c_pkt && udw_num == 1) ) 
            if (!((^vid_in_reg[8:0]== 0) && (vid_in_reg[9] == !vid_in_reg[8])) )
              parity_err <= 1;
          else if (valid_c_pkt) begin
            if ( vid_in_reg[9] == vid_in_reg[8])
              parity_err <= 1;
          end
        end
        STATE_CHKSUM: begin
          if (vid_in_reg[8:0] != chksum_adder)
            chksum_err <= 1;
          if (vid_in_reg[9] == vid_in_reg[8])
            parity_err <= 1;         
        end
        default: begin end 
      endcase
      

    end  // if ce
  end // always

endmodule
