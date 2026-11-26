-------------------------------------------------------------------------------- 
-- Copyright (c) 2007 Xilinx, Inc. 
-- All Rights Reserved 
-------------------------------------------------------------------------------- 
--   ____  ____ 
--  /   /\/   / 
-- /___/  \  /   Vendor: Xilinx 
-- \   \   \/    Author: Reed P.Tidwell, Advanced Product Division, Xilinx, Inc.
--  \   \        Filename: $RCSfile: demux_tim.vhd,v $
--  /   /        Date Last Modified:  $Date: 2008-03-12 13:27:45-06 $
-- /___/   /\    Date Created: September 27, 2007
-- \   \  /  \ 
--  \___\/\___\ 
-- 
--
-- Revision History: 
-- $Log: demux_tim.vhd,v $
-- Revision 1.3  2008-03-12 13:27:45-06  reedt
-- March 2008 release.
--
-- Revision 1.2  2007-10-25 15:25:13-06  reedt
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
--  This module controls the timing of reads from the audio sample FIFO.  It
--  compares the time stamp of the current sample with the current line and 
--  sample to determine when the next sample should be read.  Clock phase 
--  information can be overridden and an explicit input audio timing pulse used
--  instead.
--------------------------------------------------------------------------------

library IEEE;
library UNISIM;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use UNISIM.VComponents.all;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity demux_tim is	
  Port(
    clk:             in std_logic;
    rst:             in std_logic;
    ce:              in std_logic;                     -- processing clock enable
    vid_samp_ce:     in std_logic;                     -- video sample rate clock enable
    fifo_c_p:        in std_logic_vector(27 downto 0); -- line number for audio sample
    fifo_full:       in std_logic;                     -- FIFO full flag
    fifo_empty:      in std_logic;                     -- FIFO empty flag
    fifo_level:      in std_logic_vector(3 downto 0);  -- FIFO level
    line_num:        in std_logic_vector(10 downto 0); -- video liine number
    ext_audio_pulse: in std_logic;           -- input audio pulse to replace clock phase
    clk_phase_en:    in std_logic;           -- enable to create timing from clock phase 
                                -- 0 = ignore clock phase (take on audio_pulse)
                                -- 1 = use clock phase to create sample timing
    
    audio_valid:     out std_logic             -- audio valid / fifo read
  );
end entity demux_tim;

architecture demux_tim of demux_tim is 
  signal fifo_samp_num:    std_logic_vector(12 downto 0);  -- video sample num from FIFO
  signal fifo_line_num:    std_logic_vector(10 downto 0);   -- line number from FIFO
  signal line_change:      std_logic;          
  signal match_pulse:      std_logic;          
  signal audio_pulse_one_shot: std_logic;               
  signal re_sync:          std_logic;      
  signal video_samp:       std_logic_vector(12 downto 0);  -- video sample counter
  signal line_num_1:       std_logic_vector(10 downto 0);  
  signal line_num_2:       std_logic_vector(10 downto 0);  
  signal line_num_prev1:   std_logic_vector(10 downto 0);  
  signal line_num_prev2:   std_logic_vector(10 downto 0);  
  signal line_num_prev3:   std_logic_vector(10 downto 0);  
  signal line_num_prev4:   std_logic_vector(10 downto 0);  
  
--  
-- synchronize external audio pulse to the local clock and clock enable
--  
  component sync_one_shot 
    Port(	
      clk:    in   std_logic;
      rst:    in   std_logic;
      ce:     in   std_logic;
      in1:    in   std_logic;
      out1:   out  std_logic
      );
  end component;

  begin  
--  
-- synchronize external audio pulse to the local clock and clock enable
--  
  sync_one_shot_inst : sync_one_shot port map(
    clk   => clk,
    rst   => rst,
    ce    => vid_samp_ce,
    in1   => ext_audio_pulse,
    out1  => audio_pulse_one_shot
    );

  fifo_samp_num <= fifo_c_p(12 downto 0);
  fifo_line_num <= fifo_c_p(24 downto 14);
    
  process (clk) 
  begin
    if clk'event and clk = '1' then
      if  vid_samp_ce = '1' then
        if  fifo_line_num = line_num_prev4 and fifo_samp_num = video_samp then
           match_pulse <= '1';                  
        else 
           match_pulse <='0';
        end if;
      end if;
    end if;
  end process;
--
-- detect change in line number
--   
  line_change <= '1' when line_num_1 /= line_num_2 else '0';
  
  process (clk) 
  begin
    if clk'event and clk = '1' then
      if  vid_samp_ce = '1' then
      
        line_num_1 <= line_num;
        line_num_2 <= line_num_1;

  --
  -- store previous line numbers (avoids looking up modulo and doing modulo arithmetic)
  --  
        if line_change = '1' then
          line_num_prev1 <= line_num;
          line_num_prev2 <= line_num_prev1;
          line_num_prev3 <= line_num_prev2;
          line_num_prev4 <= line_num_prev3;
        end	if;
     

  --
  --  video sample counter
  -- 
        if line_change = '1' then
          video_samp <= b"0_0000_0000_0000";
        else
          video_samp <= video_samp + '1';
		     end if;
  --
  --  Logic for resynchronization if FIFO fills
  --
        if fifo_full = '1' then
          re_sync <= '1';
        elsif fifo_empty = '1' then
          re_sync <= '0';
		     end if;
       end if;  -- if vid_samp_ce
     end if; -- if clk'event
  end process;
  
  --
  --  Create audio_valid output 
  --
  process (clk) 
  begin
    if clk'event and clk = '1' then
      if (clk_phase_en = '1' and vid_samp_ce ='1' 
          and (match_pulse ='1' or re_sync = '1')) then
        audio_valid <='1';
      elsif (clk_phase_en = '0' and vid_samp_ce = '1'
               and (audio_pulse_one_shot = '1' or re_sync = '1')) then
        audio_valid <= '1';
      elsif (ce = '1') then
        audio_valid <= '0';
      end if;
    end if; -- rising clk  
  end process;
      
end architecture demux_tim;
