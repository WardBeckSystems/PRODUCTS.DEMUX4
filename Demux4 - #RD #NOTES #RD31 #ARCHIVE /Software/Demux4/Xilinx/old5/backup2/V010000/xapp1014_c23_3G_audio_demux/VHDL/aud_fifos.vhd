-------------------------------------------------------------------------------- 
-- Copyright (c) 2007 Xilinx, Inc. 
-- All Rights Reserved 
-------------------------------------------------------------------------------- 
--   ____  ____ 
--  /   /\/   / 
-- /___/  \  /   Vendor: Xilinx 
-- \   \   \/    Author: Reed P.Tidwell, Advanced Product Division, Xilinx, Inc.
--  \   \        Filename: $RCSfile: aud_fifos.vhd,v $
--  /   /        Date Last Modified:  $Date: 2007-10-25 15:25:15-06 $
-- /___/   /\    Date Created: October 2, 2007
-- \   \  /  \ 
--  \___\/\___\ 
-- 
--
-- Revision History: 
-- $Log: aud_fifos.vhd,v $
-- Revision 1.2  2007-10-25 15:25:15-06  reedt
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
--  This module instantiates the FIFOs for audio embedding.  The input is from the 
--  audio source or receivers.  The output goes to the data packet constructor.
--
--------------------------------------------------------------------------------
library IEEE;
library UNISIM;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use UNISIM.VComponents.all;
use IEEE.STD_LOGIC_SIGNED.ALL;

entity aud_fifos is 
  port(	
    wr_clk:      in std_logic;                   
    rd_clk:      in std_logic;                   
    rst:         in std_logic;                   
    sync_en:     in std_logic;          -- synchronous mode enable
    wr_ce:       in std_logic;          
    rd_ce:       in std_logic;          
    aud_valid:   in std_logic;         
    wr_en_c_p:   in std_logic;              -- write enable for clock phase
    rd_en_c_p:   in std_logic;              --read enable for clock phase
    rd_en_1:     in std_logic;              --read enable: channel 1
    rd_en_2:     in std_logic;              --read enable: channel 2
    rd_en_3:     in std_logic;              --read enable: channel 3
    rd_en_4:     in std_logic;              --read enable: channel 4
    din_c_p:     in  std_logic_vector(27 downto 0);  -- clock phase data input
    din_1:       in  std_logic_vector(27 downto 0);  -- channel 1 data input
    din_2:       in  std_logic_vector(27 downto 0); -- channel 2 data input
    din_3:       in  std_logic_vector(27 downto 0); -- channel 3 data input
    din_4:       in  std_logic_vector(27 downto 0); -- channel 4 data input
   
    dout_c_p:    out std_logic_vector(27 downto 0);  -- clock phase output data
    dout_1:      out std_logic_vector(27 downto 0);  -- channel 1 data output
    dout_2:      out std_logic_vector(27 downto 0);  -- channel 2 data output
    dout_3:      out std_logic_vector(27 downto 0);  -- channel 3 data output
    dout_4:      out std_logic_vector(27 downto 0);  -- channel 4 data output
    empty:       out std_logic;                    -- fifo flags
    underflow:   out std_logic;                  
    full:        out std_logic;                  
    overflow:    out std_logic;                  
    level:       out std_logic_vector(3 downto 0)           -- number of locations occupied
  );
end entity aud_fifos;

architecture aud_fifos_arch of aud_fifos is 
  signal  wr_en_aud:   std_logic;   -- write enable for all audio channels

component sync_one_shot is
Port(	
  clk:    in   std_logic;
  rst:    in   std_logic;
  ce:     in   std_logic;
  in1:    in   std_logic;
  out1:   out  std_logic
  );
end component sync_one_shot;

component fifo_28x16 is
  port(	
    wr_clk:	  in std_logic;	   -- write clock
    rd_clk:    in std_logic;   -- read clock 
    rst:       in std_logic;   -- async_reset
    sync_en:   in std_logic;   -- enables synchronous operation (if wr_clk = rd_clk)
    wr_ce:     in std_logic;   -- write clock enable
    rd_ce:     in std_logic;   -- read clock enable
    wr_en:     in std_logic;   -- write enable
    rd_en:     in std_logic;   -- read enable
    din:       in std_logic_vector(27 downto 0);  -- data_in

    dout:      out std_logic_vector(27 downto 0);  -- output data
    empty:     out std_logic;
    underflow: out std_logic;
    full:      out std_logic;
    overflow:  out std_logic;
    level:     out std_logic_vector(3 downto 0)
);
end component fifo_28x16;
  
begin
  sync_one_shot_inst: sync_one_shot port map(	
    clk   => wr_clk ,
    rst   => rst ,
    ce    => wr_ce ,
    in1   => aud_valid ,
    out1  => wr_en_aud 
  );
 -- all clock phase infor is synchronized to the vid_clk (rd_clk)
	clk_phase_fifo: fifo_28x16 port map(
    wr_clk     => rd_clk    ,		
    rd_clk     => rd_clk    ,   
    rst        => rst       ,
    sync_en    => sync_en   ,
    wr_ce      => rd_ce ,
    rd_ce      => rd_ce ,      
    wr_en      => wr_en_c_p ,    
    rd_en      => rd_en_c_p ,    
    din        => din_c_p  ,
    
    dout       => dout_c_p  ,
    empty      => empty     ,
    underflow  => underflow ,
    full       => full      ,
    overflow   => overflow  ,
    level      => level     
  );	
  			
	chan1_fifo: fifo_28x16 port map(
    wr_clk     => wr_clk    ,		
    rd_clk     => rd_clk    ,   
    rst        => rst       ,      
    sync_en    => sync_en   ,
    wr_ce      => wr_ce ,
    rd_ce      => rd_ce ,      
    wr_en      => wr_en_aud ,    
    rd_en      => rd_en_1   ,    
    din        => din_1     ,      

    dout       => dout_1    ,
    empty      => open ,
    underflow  => open ,
    full       => open ,
    overflow   => open ,
    level      => open 
  );	
  			
	chan2_fifo: fifo_28x16 port map(
    wr_clk     => wr_clk    ,		
    rd_clk     => rd_clk    ,   
    rst        => rst       ,      
    sync_en    => sync_en   ,
    wr_ce      => wr_ce ,
    rd_ce      => rd_ce ,      
    wr_en      => wr_en_aud     ,    
    rd_en      => rd_en_2   ,    
    din        => din_2     ,      

    dout       => dout_2    ,
    empty      => open ,
    underflow  => open ,
    full       => open ,
    overflow   => open ,
    level      => open 
  );	
  			
	chan3_fifo: fifo_28x16 port map(
    wr_clk     => wr_clk    ,		
    rd_clk     => rd_clk    ,   
    rst        => rst       ,      
    sync_en    => sync_en   ,
    wr_ce      => wr_ce ,
    rd_ce      => rd_ce ,      
    wr_en      => wr_en_aud     ,    
    rd_en      => rd_en_3   ,    
    din        => din_3     ,      

    dout       => dout_3    ,
    empty      => open ,
    underflow  => open ,
    full       => open ,
    overflow   => open ,
    level      => open 
  );	
  			
	chan4_fifo: fifo_28x16 port map(
    wr_clk     => wr_clk    ,		
    rd_clk     => rd_clk    ,   
    rst        => rst       ,      
    sync_en    => sync_en   ,
    wr_ce      => wr_ce ,
    rd_ce      => rd_ce ,      
    wr_en      => wr_en_aud     ,    
    rd_en      => rd_en_4   ,    
    din        => din_4     ,      

    dout       => dout_4    ,
    empty      => open ,
    underflow  => open ,
    full       => open ,
    overflow   => open ,
    level      => open 
  );	
  			

end architecture aud_fifos_arch;
