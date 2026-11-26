-------------------------------------------------------------------------------- 
-- Copyright (c) 2008 Xilinx(), Inc. 
-- All Rights Reserved 
-------------------------------------------------------------------------------- 
--   ____  ____ 
--  /   /\/   / 
-- /___/  \  /   Vendor: Xilinx 
-- \   \   \/    Author: Reed P.Tidwell, Advanced Product Division, Xilinx, Inc.
--  \   \        Filename: $RCSfile: hd_audio_demux_contr.vhd,v $
--  /   /        Date Last Modified:  $Date: 2008-03-12 12:46:52-06 $
-- /___/   /\    Date Created: March 12, 2008
-- \   \  /  \ 
--  \___\/\___\ 
-- 
--
-- Revision History: 
-- $Log: hd_audio_demux_contr.vhd,v $
-- Revision 1.0  2008-03-12 12:46:52-06  reedt
-- March 2008 release.
--
-------------------------------------------------------------------------------- 
-- LIMITED WARRANTY AND DISCLAMER. These designs are provided to you "as is" or 
-- as a template to make your own working designs. Xilinx and its licensors make 
-- and you receive no warranties or conditions, express, implied, statutory or 
-- otherwise, and Xilinx specifically disclaims any implied warranties of merch-
-- antability, non-infringement, or fitness for a particular purpose. Xilinx 
-- does not warrant that the functions contained in these designs will meet your 
-- requirements, or that the operation of these designs will be uninterrupted or 
-- error free, or that defects in the Designs will be corrected. Furthermore, 
-- Xilinx does not warrant or make any representations regarding use or the 
-- results of the use of the designs in terms of correctness, accuracy, 
-- reliability, or otherwise. The designs are not covered by any other agreement 
-- that you may have with Xilinx. 
--
-- LIMITATION OF LIABILITY. In no event will Xilinx or its licensors be liable 
-- for any damages, including without limitation direct, indirect, incidental, 
-- special, reliance or consequential damages arising from the use or operation 
-- of the designs or accompanying documentation, however caused and on any  
-- theory of liability. This limitation will apply even if Xilinx has been  
-- advised ofthe possibility of such damage. This limitation shall apply 
-- not-withstanding the failure of the essential purpose of any limited remedies 
-- herein.
-------------------------------------------------------------------------------- 
--
--  This is the module/entity for de-multiplexing audio control packets from HD-SDI
--  
--------------------------------------------------------------------------------
library IEEE;
library UNISIM;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use UNISIM.VComponents.all;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity hd_audio_demux_contr is 
  port(	
	   vid_clk:			   in std_logic;  			      -- input video clock
	   rst:			       in std_logic;  			      -- async reset
	   vid_ce:		     in std_logic;  			      -- video clock enable
	   vid_in:	       in std_logic_vector(9 downto 0);      	-- input video stream Cb,Cr 
    group_sel:      in std_logic_vector(1 downto 0);       -- selects audio group to be de-muxed.
   

  --  data from control packets
   audio_frame:  out std_logic_vector(8 downto 0);     -- audio frame number
   audio_rate:   out std_logic_vector(2 downto 0);     -- audio sample rate :  0 = 48 Khz, 1=44.1, 2 = 32
   asx:          out std_logic;            -- synchronous flag 0 = sync audio, 1 = asynchronous
   active_chan:  out std_logic_vector(3 downto 0);     -- channel valid bits, denotes active channels
   delay_1_2:    out std_logic_vector(25 downto 0);    -- audio processing delay, pos: video leads
   delay_1_2_val:out std_logic;            -- processing delay valid for channels 1 & 2
   delay_3_4:    out std_logic_vector(25 downto 0);    -- audio proc. delay for channels 3 and 4
   delay_3_4_val:out std_logic;

   parity_err:   out std_logic;             -- parity error flag
   chksum_err:   out std_logic              -- checksum error flag
  );
end entity hd_audio_demux_contr;

architecture hd_audio_demux_contr_arch of hd_audio_demux_contr is 
  constant one: std_logic := '1'; 
  constant zero: std_logic := '0'; 
  -- audio_detect signals
  signal  valid_c_pkt: std_logic;
  signal  aud_group:   std_logic_vector(3 downto 0);         
  signal  udw_num:     std_logic_vector(5 downto 0);        
  signal  line_num:    std_logic_vector(10 downto 0);       
  
  signal  eav:           std_logic;
  signal  sav:           std_logic;
  
  --muxed signals for group select
  signal group_en:      std_logic;     
  
  signal  temp_audio_valid: std_logic;
    
  component audio_det is
   port(	
    clk:			    in std_logic;            
    rst:			    in std_logic;             
    ce:			    in std_logic;             
    vid_in:      in std_logic_vector(9 downto 0);       
   
    eav:         out std_logic;          
    sav:         out std_logic;          
    valid_d_pkt: out std_logic;          
    valid_c_pkt: out std_logic;          
    fifo_wren:   out std_logic_vector(3 downto 0);  
    aud_group:   out std_logic_vector(3 downto 0);  
    udw_num:     out std_logic_vector(5 downto 0);  
    line_num:     out std_logic_vector(10 downto 0);
    parity_err:  out std_logic;             
    chksum_err:  out std_logic              
    );
  end component audio_det;
  
  component data_extr is
    Port(	
      clk:           in  std_logic;             
      rst:           in  std_logic;             
      ce:            in  std_logic;             
      group_en:      in  std_logic;            
      line_num:      in  std_logic_vector(10 downto 0);     
      eav:           in  std_logic;             
      valid_d_pkt:   in  std_logic;             
      valid_c_pkt:   in  std_logic;             
      udw_num:       in  std_logic_vector(5 downto 0);      
      vid_in:      in  std_logic_vector(9 downto 0);      
   
      extr_c_p:      out std_logic_vector(27 downto 0);     
      extr_1:        out std_logic_vector(27 downto 0);     
      extr_2:        out std_logic_vector(27 downto 0);     
      extr_3:        out std_logic_vector(27 downto 0);     
      extr_4:        out std_logic_vector(27 downto 0);     
   
      audio_frame:   out std_logic_vector(8  downto 0);     
      audio_rate:    out std_logic_vector(2  downto 0);     
      asx:           out std_logic;              
      active_chan:   out std_logic_vector(3  downto 0);     
      delay_1_2:     out std_logic_vector(25 downto 0);     
      delay_1_2_val: out std_logic;            
      delay_3_4:     out std_logic_vector(25 downto 0);     
      delay_3_4_val: out std_logic              
    );
  end component data_extr; 

    
begin  
  
  process (group_sel, aud_group) is
  begin
    case (group_sel) is
      when b"00" => 
        group_en <= aud_group(0);
      when b"01" =>  
        group_en <= aud_group(1);
      when b"10" => 
        group_en <= aud_group(2);
      when b"11" => 
        group_en <= aud_group(3);
      when others => 
       group_en <= aud_group(0);
    end case;
  end process;
   
  audio_det_inst: audio_det port map(
    clk            => vid_clk,
    rst            => rst    ,
    ce             => vid_ce ,
    vid_in         => vid_in,
                  
    eav            => eav,
    sav            => sav,
    valid_d_pkt    => open,
    valid_c_pkt    => valid_c_pkt,
    fifo_wren      => open,
    aud_group      => aud_group,
    udw_num        => udw_num ,
    line_num       => line_num,
    parity_err     => parity_err,
    chksum_err     => chksum_err
  );
  
  data_extr_inst: data_extr port map(
    clk             => vid_clk,
    rst             => rst    ,
    ce              => vid_ce ,
    group_en        => group_en,
    line_num        => line_num,
    eav             => sav,
    valid_d_pkt     => ZERO,
    valid_c_pkt     => valid_c_pkt,
    udw_num         => udw_num ,
    vid_in          => vid_in,

    extr_c_p        => open,
    extr_1          => open,
    extr_2          => open,
    extr_3          => open,
    extr_4          => open,

    audio_frame     => audio_frame  ,
    audio_rate      => audio_rate   ,
    asx             => asx          ,
    active_chan     => active_chan  ,
    delay_1_2       => delay_1_2    ,
    delay_1_2_val   => delay_1_2_val,
    delay_3_4       => delay_3_4    ,
    delay_3_4_val   => delay_3_4_val
  );
  

end architecture hd_audio_demux_contr_arch;