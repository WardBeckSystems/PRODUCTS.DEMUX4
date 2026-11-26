-------------------------------------------------------------------------------- 
-- Copyright (c) 2008 Xilinx, Inc. 
-- All Rights Reserved 
-------------------------------------------------------------------------------- 
--   ____  ____ 
--  /   /\/   / 
-- /___/  \  /   Vendor: Xilinx 
-- \   \   \/    Author: Reed P.Tidwell, Advanced Product Division, Xilinx, Inc.
--  \   \        Filename: $RCSfile:  $
--  /   /        Date Last Modified:  $Date: $
-- /___/   /\    Date Created: June 16, 2008
-- \   \  /  \ 
--  \___\/\___\ 
-- 
--
-- Revision History: 
-- $Log:  $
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
--  This module takes four input audio streams and, conditionally converts them 
--  to sequential samples in two audio streams, per the 96 KHz sample rate packing.
--
--  When 96 KHz mode is not enabled, the four inputs are passed staight through 
--  to the outputs.
--------------------------------------------------------------------------------
library IEEE;
library UNISIM;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use UNISIM.VComponents.all;
use IEEE.STD_LOGIC_UNSIGNED.ALL;


entity format96_demux is
  port(	
  clk:            in std_logic;                -- clock; synchronous with aud_samp_valid
  ce:             in std_logic;                -- clock enable
  format96_en:    in std_logic;                -- 1 = enable  96 MHz formatting, 0 = passthru
  in_samp_valid:  in std_logic;                -- audio sample valid. Active for 1 ce period per sample
  in_samp_1:      in std_logic_vector(23 downto 0);   -- input audio sample streams 
  in_samp_2:      in std_logic_vector(23 downto 0);   -- 
  in_samp_3:      in std_logic_vector(23 downto 0);   -- 
  in_samp_4:      in std_logic_vector(23 downto 0);   -- 
  in_flags_1:     in std_logic_vector(3 downto 0);    -- input flags V,U,C,Z for stream 1
  in_flags_2:     in std_logic_vector(3 downto 0);    -- input flags V,U,C,Z for stream 2
  in_flags_3:     in std_logic_vector(3 downto 0);    -- input flags V,U,C,Z for stream 3
  in_flags_4:     in std_logic_vector(3 downto 0);    -- input flags V,U,C,Z for stream 4
    
   out_samp_1:    out std_logic_vector(23 downto 0);  -- output audio streams
   out_samp_2:    out std_logic_vector(23 downto 0);  -- 
   out_samp_3:    out std_logic_vector(23 downto 0);  -- 
   out_samp_4:    out std_logic_vector(23 downto 0);  -- 
   out_flags_1:   out std_logic_vector(3 downto 0);   -- output flags V:U,C,Z for stream 1
   out_flags_2:   out std_logic_vector(3 downto 0);   -- output flags V,U,C,Z for stream 2
   out_flags_3:   out std_logic_vector(3 downto 0);   -- output flags V,U,C,Z for stream 3
   out_flags_4:   out std_logic_vector(3 downto 0);   -- output flags V,U,C,Z for stream 4
   out_samp_valid: out std_logic                     -- output sample valid. Active for 1 ce period/sample
);
end entity format96_demux;

architecture format96_demux_arch of format96_demux is

  signal ser_ch1:        std_logic_vector(23 downto 0); -- channel 1 output of serializer
  signal ser_ch2:        std_logic_vector(23 downto 0); -- channel 2 output of serializer
  signal ser_flags1:     std_logic_vector(3 downto 0);  -- channel 1 flags from serializer
  signal ser_flags2:     std_logic_vector(3 downto 0);  -- channel 2 flags from serializer
  signal ser_samp_valid: std_logic;  
                    
  component split96_ser is 
    port(	
    clk:           in std_logic;                     
    ce:            in std_logic;                     
    in_samp_valid: in std_logic;                     
    in_samp_1:     in std_logic_vector(23 downto 0); 
    in_samp_2:     in std_logic_vector(23 downto 0); 
    in_flags_1:    in std_logic_vector(3 downto 0);  
    in_flags_2:    in std_logic_vector(3 downto 0);  
     
    out_samp:      out std_logic_vector(23 downto 0);
    out_flags:     out std_logic_vector(3 downto 0); 
    out_samp_valid: out std_logic                    
  );
  end component;

begin

  split96_ser1: split96_ser port map(
    clk             => clk          ,
    ce              => ce           ,
    in_samp_valid   => in_samp_valid,
    in_samp_1       => in_samp_1  ,
    in_samp_2       => in_samp_2  ,
    in_flags_1      => in_flags_1 ,
    in_flags_2      => in_flags_2 ,
 
    out_samp        => ser_ch1,
    out_flags       => ser_flags1,
    out_samp_valid  => ser_samp_valid
  );

  split96_ser2: split96_ser port map(
    clk             => clk          ,
    ce              => ce           ,
    in_samp_valid   => in_samp_valid,
    in_samp_1       => in_samp_3  ,
    in_samp_2       => in_samp_4  ,
    in_flags_1      => in_flags_3 ,
    in_flags_2      => in_flags_4 ,
  
    out_samp        => ser_ch2,
    out_flags       => ser_flags2,
    out_samp_valid  => open
  );
  
 process (format96_en, ser_ch1, ser_ch2, ser_flags1, ser_flags2, in_samp_1, in_samp_2,
          in_samp_3, in_samp_4, in_flags_1, in_flags_2, in_flags_3, in_flags_4, in_samp_valid) is
    begin
    if (format96_en = '1') then
      out_samp_1  <= ser_ch1;
      out_samp_2  <= ser_ch2;
      out_samp_3  <= x"000000";
      out_samp_4  <= x"000000";
      out_flags_1 <= ser_flags1;
      out_flags_2 <= ser_flags2;
      out_flags_3 <= x"0";
      out_flags_4 <= x"0";
      out_samp_valid <= ser_samp_valid;
    else
      out_samp_1  <= in_samp_1;
      out_samp_2  <= in_samp_2;
      out_samp_3  <= in_samp_3;
      out_samp_4  <= in_samp_4;
      out_flags_1 <= in_flags_1;
      out_flags_2 <= in_flags_2;
      out_flags_3 <= in_flags_3;
      out_flags_4 <= in_flags_4;
      out_samp_valid <= in_samp_valid;
    end if;
  end process;
  
end architecture format96_demux_arch;
