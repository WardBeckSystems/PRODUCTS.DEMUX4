-------------------------------------------------------------------------------- 
-- Copyright (c) 2007 Xilinx, Inc. 
-- All Rights Reserved 
-------------------------------------------------------------------------------- 
--   ____  ____ 
--  /   /\/   / 
-- /___/  \  /   Vendor: Xilinx 
-- \   \   \/    Author: Reed P.Tidwell, Advanced Product Division, Xilinx, Inc.
--  \   \        Filename: $RCSfile: data_extr.vhd,v $
--  /   /        Date Last Modified:  $Date: 2008-03-12 09:30:42-06 $
-- /___/   /\    Date Created: October 1, 2007
-- \   \  /  \ 
--  \___\/\___\ 
-- 
--
-- Revision History: 
-- $Log: data_extr.vhd,v $
-- Revision 1.3  2008-03-12 09:30:42-06  reedt
-- March 2008 release.
--
-- Revision 1.2  2007-10-25 15:25:12-06  reedt
-- Initial release.
--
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
--  This module extracts the audio data from the video stream byte by byte, and 
--  puts it in a parallel format for fifo storage.
--
--------------------------------------------------------------------------------

library IEEE;
library UNISIM;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use UNISIM.VComponents.all;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity data_extr is
  Port(	
    clk:           in  std_logic;             
    rst:           in  std_logic;             
    ce:            in  std_logic;             
    group_en:      in  std_logic;             -- enable for the group to be captured
    line_num:      in  std_logic_vector(10 downto 0);      -- line number
    eav:           in  std_logic;             -- end active video flag
    valid_d_pkt:   in  std_logic;             -- audio data packet present
    valid_c_pkt:   in  std_logic;             -- audio control packet present
    udw_num:       in  std_logic_vector(5 downto 0);       -- user data word (UDW) number
    vid_in:      in  std_logic_vector(9 downto 0);       -- video data_in                 
  
    extr_c_p:      out std_logic_vector(27 downto 0);       -- clock phase output data
    extr_1:        out std_logic_vector(27 downto 0);       -- channel 1 data output
    extr_2:        out std_logic_vector(27 downto 0);       -- channel 2 data output
    extr_3:        out std_logic_vector(27 downto 0);       -- channel 3 data output
    extr_4:        out std_logic_vector(27 downto 0);       -- channel 4 data output
  
    audio_frame:   out std_logic_vector(8  downto 0);         -- audio frame number
    audio_rate:    out std_logic_vector(2  downto 0);       
    asx:           out std_logic;              -- synchronous flag 0 = sync audio
    active_chan:   out std_logic_vector(3  downto 0);         -- active channels
    delay_1_2:     out std_logic_vector(25 downto 0);        -- audio processing delay, pos: video leads
    delay_1_2_val: out std_logic;             -- processing delay valid for channels 1 & 2
    delay_3_4:     out std_logic_vector(25 downto 0);        -- audio proc. delay for channels 3 and 4
    delay_3_4_val: out std_logic              
  );
end entity data_extr; 

architecture data_extr_arch of data_extr is
  signal vid_reg:      std_logic_vector(9 downto 0);    
  signal line_num_prev:  std_logic_vector(10 downto 0);   
  
begin
  process (clk)
  begin
    if (clk'event and clk ='1') then
      if (ce ='1') then
        vid_reg <= vid_in;
      
       
       -- Store previous line number
       if (eav = '1')then
         line_num_prev <= line_num;
       end if;

       
--       
--   Extract Audio Samples
--
         if (valid_d_pkt = '1' and group_en = '1') then
           case (udw_num) is
             when b"00_0000"=> extr_c_p(7 downto 0) <= vid_reg(7 downto 0); -- Clock Phase
             when b"00_0001"=> 
               extr_c_p(13 downto 8) <= vid_reg(4) & vid_reg(5) & vid_reg(3 downto 0);
               -- Line numbers are inserted as clock phase, based on mpf (UDW1, bit 4)
               if (vid_reg(4) = '1') then
                 extr_c_p(24 downto 14) <=  line_num_prev ;
               else
                 extr_c_p(24 downto 14) <=  line_num;
               end if;
             when b"00_0010"=>                              -- Channel 1
               extr_1(3 downto 0) <= vid_reg(7 downto 4);
               extr_1(27)  <= vid_reg(3);   -- Z bit
             when b"00_0011"=> extr_1(11 downto 4)   <= vid_reg(7 downto 0);
             when b"00_0100"=> extr_1(19 downto 12)  <= vid_reg(7 downto 0);
             when b"00_0101"=> extr_1(26 downto 20)  <= vid_reg(6 downto 0);
             when b"00_0110"=> extr_2(3 downto 0)    <= vid_reg(7 downto 4); --Channel 2
             when b"00_0111"=>  extr_2(11 downto 4)  <= vid_reg(7 downto 0);
             when b"00_1000"=>  extr_2(19 downto 12) <= vid_reg(7 downto 0);
             when b"00_1001"=>  extr_2(26 downto 20) <= vid_reg(6 downto 0);
             when b"00_1010"=>                              -- Channel 3
                 extr_3(3 downto 0) <= vid_reg(7 downto 4);
                 extr_3(27)  <= vid_reg(3);   -- Z bit
             when b"00_1011"=>  extr_3(11 downto 4)   <= vid_reg(7 downto 0);
             when b"00_1100"=>  extr_3(19 downto 12)  <= vid_reg(7 downto 0);
             when b"00_1101"=>  extr_3(26 downto 20)  <= vid_reg(6 downto 0);
             when b"00_1110"=>  extr_4(3 downto 0)    <= vid_reg(7 downto 4); -- channel 4 
             when b"00_1111"=>  extr_4(11 downto 4)   <= vid_reg(7 downto 0);
             when b"01_0000"=>  extr_4(19 downto 12)  <= vid_reg(7 downto 0);
             when b"01_0001"=>  extr_4(26 downto 20)  <= vid_reg(6 downto 0);
             when others=> 
           end case;
         end if;-- data packet
--     
--   Extract Control Data      
--       
         if (valid_c_pkt = '1' and group_en = '1') then
           case (udw_num) is
             when b"00_0000"=> audio_frame <= vid_reg(8 downto 0);
             when b"00_0001"=> 
               audio_rate <= vid_reg(3 downto 1);
               asx <= vid_in(0);
             when b"00_0010"=> active_chan      <= vid_reg(3 downto 0);
             when b"00_0011"=> 
               delay_1_2_val     <= vid_reg(0);
               delay_1_2(7 downto 0)    <= vid_reg(8 downto 1);
             when b"00_0100"=> delay_1_2(16 downto 8)  <= vid_reg(8 downto 0);
             when b"00_0101"=> delay_1_2(25 downto 17) <= vid_reg(8 downto 0);
             when b"00_0110"=> 
                delay_3_4_val    <= vid_reg(0);
                delay_3_4(7 downto 0)   <= vid_reg(8 downto 1);
             when b"00_0111"=> delay_3_4(16 downto 8)  <= vid_reg(8 downto 0);
             when b"00_1000"=> delay_3_4(25 downto 17) <= vid_reg(8 downto 0);
             when b"00_1001"=>     -- RSRV words
             when b"00_1010"=> 
             when others=> 
           end case;
         end if; --control packet

      end if; -- if (ce)
    end if; -- clk'event
 end process;
 
end architecture data_extr_arch;
