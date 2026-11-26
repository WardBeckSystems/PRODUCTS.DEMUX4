-------------------------------------------------------------------------------- 
-- Copyright (c) 2008 Xilinx, Inc. 
-- All Rights Reserved 
-------------------------------------------------------------------------------- 
--   ____  ____ 
--  /   /\/   / 
-- /___/  \  /   Vendor: Xilinx 
-- \   \   \/    Author: Reed P.Tidwell,  Xilinx, Inc.
--  \   \        Filename: $RCSfile: split96_ser.vhd,v $
--  /   /        Date Last Modified:  $Date: 2008-06-17 14:23:08-06 $
-- /___/   /\    Date Created: June 16, 2008
-- \   \  /  \ 
--  \___\/\___\ 
-- 
--
-- Revision History: 
-- $Log: split96_ser.vhd,v $
-- Revision 1.0  2008-06-17 14:23:08-06  reedt
-- Inital checkin.  Hardware verified.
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
--  This module converts two parallel streams of audio samples to a single stream in
--  split96 format.
--
--------------------------------------------------------------------------------
library IEEE;
library UNISIM;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use UNISIM.VComponents.all;
use IEEE.STD_LOGIC_UNSIGNED.ALL;


entity split96_ser is 
  port(	
  clk:           in std_logic;                     -- clock; synchronous with aud_samp_valid
  ce:            in std_logic;                     -- clock enable
  in_samp_valid: in std_logic;                     -- audio sample valid. Active for 1 ce period per sample
  in_samp_1:     in std_logic_vector(23 downto 0); -- input audio sample stream 1
  in_samp_2:     in std_logic_vector(23 downto 0); -- input audio sample stream 2
  in_flags_1:    in std_logic_vector(3 downto 0);  -- input flags V,U,C,Z for stream 1
  in_flags_2:    in std_logic_vector(3 downto 0);  -- input flags V,U,C,Z for stream 2
    
  out_samp:      out std_logic_vector(23 downto 0);-- output audio steam in split96 format
  out_flags:     out std_logic_vector(3 downto 0); -- output flags V,U,C,Z 
  out_samp_valid: out std_logic                       -- output sample valid. Active for 1 ce period/sample
);
end entity split96_ser;

architecture split96_ser_arch of split96_ser is
  signal mux_sel:        std_logic;            
  signal period_cnt:     std_logic_vector(11 downto 0);       -- period counter
  signal period:         std_logic_vector(11 downto 0);       -- measured period  range to 148.5 MHz / 48 KHz
  signal valid_1:        std_logic ;                   -- delayed version of in_samp_valid
  signal valid_rising:   std_logic ;                   -- one ce cycle wide version of in_samp_valid

begin
  process (mux_sel, in_samp_2, in_samp_1) is
  begin
    if (mux_sel = '1') then
      out_samp <= in_samp_2;
    else
      out_samp <= in_samp_1;
    end if;
  end process;
  -- period counter
  process (clk) is
  begin
    if clk'event and clk = '1' then
      if (ce = '1') then
        if (valid_rising = '1') then
          period_cnt <= x"000";
          period <= period_cnt;
        else 
          period_cnt <= period_cnt + '1';     
        end if; -- valid rising
      end if;   -- ce
    end if;  -- clk'event
  end process;
  
  -- mux and enable control
  process (clk) is
  begin
    if clk'event and clk = '1' then
      if (ce = '1') then
        valid_1 <= in_samp_valid;
        if (in_samp_valid = '1' and  valid_1 = '0') then
          valid_rising <= '1';
        else
          valid_rising <= '0';
        end if;
        if (valid_rising = '1') then   
          mux_sel <= '0';
          out_samp_valid <= '1';
        elsif  (period_cnt = ( '0' & period(11 downto 1))) then 
          mux_sel <= '1';
          out_samp_valid <= '1';
        else
          out_samp_valid <= '0';
        end if;
      end if;
    end if; -- clk'event
  end process;
  
    
end architecture split96_ser_arch;