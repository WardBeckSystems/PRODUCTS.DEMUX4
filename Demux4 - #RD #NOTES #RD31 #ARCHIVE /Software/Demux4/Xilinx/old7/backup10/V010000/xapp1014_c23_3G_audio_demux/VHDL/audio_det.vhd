-------------------------------------------------------------------------------- 
-- Copyright (c) 2007 Xilinx, Inc. 
-- All Rights Reserved 
-------------------------------------------------------------------------------- 
--   ____  ____ 
--  /   /\/   / 
-- /___/  \  /   Vendor: Xilinx 
-- \   \   \/    Author: Reed P.Tidwell, Advanced Product Division, Xilinx, Inc.
--  \   \        Filename: $RCSfile: audio_det.vhd,v $
--  /   /        Date Last Modified:  $Date: 2008-03-12 10:06:15-06 $
-- /___/   /\    Date Created: September 28, 2007
-- \   \  /  \ 
--  \___\/\___\ 
-- 
--
-- Revision History: 
-- $Log: audio_det.vhd,v $
-- Revision 1.6  2008-03-12 10:06:15-06  reedt
-- March 2008 release.
--
-- Revision 1.5  2008-02-14 07:44:11-07  reedt
-- Feb. 2008 release.
--
-------------------------------------------------------------------------------- 
--
-- LIMITED WARRANTY AND DISCLAMER. These designs are provided to you "as is" or 
-- as a template to make your own working designs exclusively with Xilinx
-- products. Xilinx and its licensors make and you receive no warranties or 
-- conditions, express, implied, statutory or otherwise, and Xilinx specifically
-- disclaims any implied warranties of merchantability, non-infringement, or 
-- fitness for a particular purpose. Xilinx does not warrant that the functions
-- contained in these designs will meet your requirements, or that the operation
-- of these designs will be uninterrupted or error free, or that defects in the 
-- Designs will be corrected. Furthermore, Xilinx does not warrant or make any 
-- representations regarding use or the results of the use of the designs in 
-- terms of correctness, accuracy, reliability, or otherwise. The designs are 
-- not covered by any other agreement that you may have with Xilinx. 
--
-- LIMITATION OF LIABILITY. In no event will Xilinx or its licensors be liable 
-- for any damages, including without limitation direct, indirect, incidental, 
-- special, reliance or consequential damages arising from the use or operation 
-- of the designs or accompanying documentation, however caused and on any 
-- theory of liability. This limitation will apply even if Xilinx has been 
-- advised of the possibility of such damage. This limitation shall apply 
-- not-withstanding the failure of the essential purpose of any limited 
-- remedies herein.
-------------------------------------------------------------------------------- 
--
--  This module monitors the incoming video stream, checking for EAV, SAV, and 
--  ancillary data packets.  In particular, it looks for  audio data packets and 
--  audio control packets to be extracted.  
--  This module is partitioned such that it can serve for all 
--  four audio groups (16 channels) 
--
--------------------------------------------------------------------------------
library IEEE;
library UNISIM;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use UNISIM.VComponents.all;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity audio_det is
 port(	
  clk:			    in std_logic;            
  rst:			    in std_logic;             
  ce:			    in std_logic;             
  vid_in:      in std_logic_vector(9 downto 0);          -- video stream
  
  eav:         out std_logic;          -- EAV flag
  sav:         out std_logic;            -- SAV flag
  start_anc_pkt: out std_logic;            -- start of ancillary packet
  valid_d_pkt: out std_logic;            -- audio data packet present
  valid_c_pkt: out std_logic;            -- audio control packet present
  fifo_wren:   out std_logic_vector(3 downto 0);     -- fifo write enable
  aud_group:   out std_logic_vector(3 downto 0);     --  group valid, decoded: 1 bit/ group
  udw_num:     out std_logic_vector(5 downto 0);     -- user data word (UDW) number
  line_num:     out std_logic_vector(10 downto 0);   -- line number
  parity_err:  out std_logic;             -- parity error flag
  chksum_err:  out std_logic              -- checksum error flag
  );
end entity audio_det;
architecture audio_det_arch of audio_det is  
  constant MSB_STATE : integer := 4; 					-- MSB of state	number
--
-- State machine state assignments
--
   
	  constant STATE_WAIT		     : std_logic_vector(MSB_STATE downto 0):= b"0_0000";                  -- 0
	  constant STATE_EAV0		     : std_logic_vector(MSB_STATE downto 0):= b"0_0001"; 
	  constant STATE_EAV1		     : std_logic_vector(MSB_STATE downto 0):= b"0_0010"; 
	  constant STATE_EAV2		     : std_logic_vector(MSB_STATE downto 0):= b"0_0011"; 
	  constant STATE_EAV_XYZ	   : std_logic_vector(MSB_STATE downto 0):= b"0_0100";
   constant STATE_SAV_XYZ     : std_logic_vector(MSB_STATE downto 0):= b"0_0101";
	  constant STATE_LN0	  	   : std_logic_vector(MSB_STATE downto 0):= b"0_0110";
	  constant STATE_LN1		     : std_logic_vector(MSB_STATE downto 0):= b"0_0111";
   constant STATE_CRC         : std_logic_vector(MSB_STATE downto 0):= b"0_1000";
   constant STATE_ADF0        : std_logic_vector(MSB_STATE downto 0):= b"0_1001";
	  constant STATE_ADF1   	   : std_logic_vector(MSB_STATE downto 0):= b"0_1010";
	  constant STATE_ADF2        : std_logic_vector(MSB_STATE downto 0):= b"0_1011";
	  constant STATE_DID   	     : std_logic_vector(MSB_STATE downto 0):= b"0_1100";
	  constant STATE_DBN   	     : std_logic_vector(MSB_STATE downto 0):= b"0_1101";
   constant STATE_DC          : std_logic_vector(MSB_STATE downto 0):= b"0_1110";
   constant STATE_COUNT_UDWS  : std_logic_vector(MSB_STATE downto 0):= b"0_1111";
	  constant STATE_CHKSUM      : std_logic_vector(MSB_STATE downto 0):= b"1_0000";                                   
                                                                                      
  signal state:            std_logic_vector(MSB_STATE downto 0);   -- State variable
  signal next_state:       std_logic_vector(MSB_STATE downto 0);   -- Next state variable
  signal word_cnt:         std_logic_vector(7 downto 0);           -- video word counter
  signal max_cnt:          std_logic_vector(7 downto 0):= x"1F";   -- maximum count for word counter
  signal word_cnt_rst:     std_logic;                     
  signal tcnt:             std_logic;                        -- terminal count
  signal udw_num_rst:      std_logic;                        -- reset for UDW counter             
  signal did_reg:          std_logic_vector(9 downto 0);         -- the DID value picked off of the ADF2 reg
  signal aud_d_pkt:        std_logic;                      -- indicates the current packet is an audio data pkt
  signal aud_c_pkt:        std_logic;                      -- current packet is an audio control packet
  signal line_num_lsbs:    std_logic_vector(6 downto 0);         -- temporary storaga for LSB of line number
  signal vid_in_reg:       std_logic_vector(9 downto 0);   -- registered version of vid_in
  signal chksum_adder:     std_logic_vector(8 downto 0);   -- checksum adder
  signal reset_chksum:     std_logic;                       -- reset checksum flag
  signal temp_parity:      std_logic;
  
  signal temp_aud_group:   std_logic_vector(3 downto 0);     
  signal temp_valid_d_pkt: std_logic;
  signal temp_udw_num:     std_logic_vector(5 downto 0);
  signal temp_valid_c_pkt: std_logic;
  --
  -- Decode Packet type based on device ID
  --
  begin
    temp_parity <= vid_in_reg(0) xor vid_in_reg(1) xor vid_in_reg(2) 
      xor vid_in_reg(3) xor vid_in_reg(4) xor vid_in_reg(5)  
      xor vid_in_reg(6) xor vid_in_reg(7) xor vid_in_reg(8);  
    aud_group <= temp_aud_group;   -- assign temporary signals to output
    valid_d_pkt <= temp_valid_d_pkt;
    udw_num <= temp_udw_num;
    valid_c_pkt <= temp_valid_c_pkt;
  process (clk)
  begin
    if clk'event and clk = '1'then
      if (ce = '1') then
        aud_d_pkt <= '0';
        aud_c_pkt <= '0';
        temp_aud_group <= b"0000";
        case did_reg is
          when b"10_1110_0111" =>   -- h2E7 Group 1 data
            aud_d_pkt <= '1';
            temp_aud_group <= b"0001";       
          when b"01_1110_0011" =>    -- h1E3 Group 1 control
            aud_c_pkt <= '1';
            temp_aud_group <= b"0001";       
          when b"01_1110_0110" =>             -- h1E6 Group 2 data
            aud_d_pkt <= '1';
            temp_aud_group <= b"0010";       
          when b"10_1110_0010" =>            -- h2E2 Group 2 control
            aud_c_pkt <= '1';
            temp_aud_group <= b"0010";       
          when b"01_1110_0101" =>            -- h1E5 Group 3 data
            aud_d_pkt <= '1';
            temp_aud_group <= b"0100";       
          when b"10_1110_0001" =>            -- h2E1 Group 3 control
            aud_c_pkt <= '1';
            temp_aud_group <= b"0100";       
          when b"10_1110_0100" =>            -- h2E4 Group 4 data
            aud_d_pkt <= '1';
            temp_aud_group <= b"1000";       
          when b"01_1110_0000" =>            -- h1E0 Group 4 control
            aud_c_pkt <= '1';
            temp_aud_group <= b"1000";       
          when others =>
        end case;
      end if;
    end if; --always
  end process;
  
  process (state, vid_in, tcnt)  
  begin
    case (state) is      
      when STATE_WAIT =>
        if  vid_in = b"11_1111_1111"  then
          next_state <= STATE_EAV0;
        else
           next_state <= STATE_WAIT;
        end if;  
      when STATE_EAV0 =>
        if vid_in = b"00_0000_0000"  then
         	next_state <= STATE_EAV1;
        else
          next_state <= STATE_WAIT;
        end if;  	   
      when STATE_EAV1 =>		   
        if vid_in = b"00_0000_0000"  then
         	next_state <= STATE_EAV2;
        else
          next_state <= STATE_WAIT;
        end if;  	   
      when STATE_EAV2 =>	
        if vid_in(6) = '1'  then
          next_state <= STATE_EAV_XYZ;
        else
          next_state <= STATE_SAV_XYZ;
        end if;
      when STATE_EAV_XYZ =>	
        next_state <= STATE_LN0;
      when STATE_SAV_XYZ =>
        next_state <= STATE_WAIT;            	   
      when STATE_LN0 =>
        next_state <= STATE_LN1;	  	   
      when STATE_LN1 =>
        next_state <= STATE_CRC;
        		     
      when STATE_CRC =>
        if word_cnt = x"01" then
          if vid_in = b"00_0000_0000" then
            next_state <= STATE_ADF0;
          else 
            next_state <= STATE_WAIT;
          end if;       
        else
          next_state <= STATE_CRC;
        end if;
               
      when STATE_ADF0 =>
        if  vid_in = b"11_1111_1111"  then
          next_state <= STATE_ADF1;
        else 
          next_state <= STATE_WAIT;
        end if;         
      when STATE_ADF1 =>
        if   vid_in = b"11_1111_1111"  then          
          next_state <= STATE_ADF2;
        else 
          next_state <= STATE_WAIT;
        end if;
      when STATE_ADF2 =>
         next_state <= STATE_DID;          
          	   
      when STATE_DID =>
        next_state <= STATE_DBN; 
          	   
      when STATE_DBN =>  
       	next_state <= STATE_DC;
      
      when STATE_DC =>  
       	next_state <= STATE_COUNT_UDWS;
           
      when STATE_COUNT_UDWS =>
        if tcnt = '1' then
          next_state <= STATE_CHKSUM;
        else
          next_state <= STATE_COUNT_UDWS;
        end if;  
      when STATE_CHKSUM =>
          if  vid_in = b"00_0000_0000" then    
            next_state <= STATE_ADF0;
          else                        
            next_state <= STATE_WAIT;
          end if; 
      when others =>
        next_state <= STATE_WAIT;
    end case;
  end process;
    
  process (clk)
  begin
    if clk'event and clk = '1' then
      if ce = '1' then
        state <= next_state; 
       
        -- default  states
        word_cnt_rst   <= '1';
        eav            <= '0';
        sav            <= '0';
        start_anc_pkt  <= '0';
        temp_valid_d_pkt    <= '0';
        temp_valid_c_pkt    <= '0';
        udw_num_rst    <= '0';
        fifo_wren      <= x"0";
        reset_chksum   <= '0';
       
               
        case next_state is
          when STATE_WAIT => 		   
          when STATE_EAV0 => 		   
          when STATE_EAV1 => 		   
          when STATE_EAV2 => 		   
          when STATE_EAV_XYZ	 =>
               eav <= '1';
          when STATE_SAV_XYZ	 =>
               sav <= '1'; 	   
          when STATE_LN0	 =>
            line_num_lsbs <=  vid_in(8 downto 2); 	   
          when STATE_LN1	 =>	
            line_num <= vid_in(5 downto 2) & line_num_lsbs;     
          when STATE_CRC  => 
              word_cnt_rst <= '0';
              max_cnt <= x"01";            
                 
          when STATE_ADF0 => 
             start_anc_pkt  <= '1';
                
          when STATE_ADF1 =>    	   
          when STATE_ADF2 =>
            reset_chksum <= '1';    	   
          when STATE_DID  =>  
            did_reg <= vid_in; 
         	    
          when STATE_DBN  => 
             
          when STATE_DC  => 
            max_cnt <= vid_in(7 downto 0)- b"10"; 
            udw_num_rst <= '1';
         
          when STATE_COUNT_UDWS => 
            word_cnt_rst <= '0';
            if (aud_d_pkt = '1') then
              temp_valid_d_pkt <= '1';
            end if;
            if (aud_c_pkt = '1') then
              temp_valid_c_pkt <= '1';
            end if;
          when STATE_CHKSUM => 
            if (temp_valid_d_pkt = '1') then
              fifo_wren <= temp_aud_group; 
		         end if;
            reset_chksum <= '1';    	   
           
          when others =>  
        end case; 
       
        --
        -- word counter
        --
       
        if (word_cnt_rst = '1' or   tcnt = '1') then
          word_cnt <= x"00";
        else 
          word_cnt <= word_cnt + '1';
        end if;
        
        if temp_valid_d_pkt = '1' then
          if word_cnt = "10110" then 
            tcnt <= '1';
          else 
            tcnt <= '0';
          end if;
        else 
          if word_cnt = max_cnt then 
            tcnt <= '1';
          else 
            tcnt <= '0';
          end if;
        end if;

        --
        -- UDW counter
        --
        if (udw_num_rst = '1') then
          temp_udw_num <= b"00_0000";
        else 
          temp_udw_num <= temp_udw_num + '1';
        end if;
        
      --
      -- Parity and checksum error checking
      --
      vid_in_reg <= vid_in;
      
      if (reset_chksum = '1')then
        chksum_adder <= "000000000";
      else
        chksum_adder <= chksum_adder + vid_in_reg(8 downto 0);
      end if;
      

      chksum_err <= '0';       -- defaults
      parity_err <= '0'; 
             
      case (state) is
        when STATE_DID |STATE_DBN | STATE_DC=> 
          if (not((temp_parity = '0') and (vid_in_reg(9) =  not vid_in_reg(8)) ))then
            parity_err <= '1';
          end if;
        when STATE_COUNT_UDWS => 
          if (temp_valid_d_pkt = '1' or (temp_valid_c_pkt = '1' and temp_udw_num = "000001") )then 
            if (not((temp_parity = '0') and (vid_in_reg(9) =  not vid_in_reg(8)) )) then
              parity_err <= '1';
            end if;
          elsif (temp_valid_c_pkt = '1') then
            if ( vid_in_reg(9) = vid_in_reg(8)) then
              parity_err <= '1';
            end if;
          end if;
        when STATE_CHKSUM => 
          if (vid_in_reg(8 downto 0) /= chksum_adder)then
            chksum_err <= '1';
          end if;
          if (vid_in_reg(9) = vid_in_reg(8)) then
            parity_err <= '1';
          end if;         
        when others =>  
      end case;

        
        
        

      end if;  -- if ce
    end if;
  end process;
      

end architecture audio_det_arch;
