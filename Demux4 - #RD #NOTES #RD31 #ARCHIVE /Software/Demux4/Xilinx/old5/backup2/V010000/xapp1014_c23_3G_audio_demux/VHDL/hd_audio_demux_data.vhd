-------------------------------------------------------------------------------- 
-- Copyright (c) 2008 Xilinx(), Inc. 
-- All Rights Reserved 
-------------------------------------------------------------------------------- 
--   ____  ____ 
--  /   /\/   / 
-- /___/  \  /   Vendor: Xilinx 
-- \   \   \/    Author: Reed P.Tidwell, Advanced Product Division, Xilinx, Inc.
--  \   \        Filename: $RCSfile: hd_audio_demux_data.vhd,v $
--  /   /        Date Last Modified:  $Date: 2008-07-23 16:45:18-06 $
-- /___/   /\    Date Created: March 12,2008
-- \   \  /  \ 
--  \___\/\___\ 
-- 
--
-- Revision History: 
-- $Log: hd_audio_demux_data.vhd,v $
-- Revision 1.1  2008-07-23 16:45:18-06  reedt
-- Corrected data_extr connection "eav".
--
-- Revision 1.0  2008-03-12 12:45:51-06  reedt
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
--  This is the module/entity for de-multiplexing audio data packets from HD-SDI
--  
--------------------------------------------------------------------------------
library IEEE;
library UNISIM;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use UNISIM.VComponents.all;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity hd_audio_demux_data is 
  port(	
	   vid_clk:			   in std_logic;  			      -- input video clock
	   rst:			       in std_logic;  			      -- async reset
	   vid_ce:		     in std_logic;  			       -- video clock enable
	   vid_samp_ce:		 in std_logic;  			       -- video sample rate clock enable
	   vid_in:	       in std_logic_vector(9 downto 0);      	-- input video stream Cb,Cr 
    group_sel:      in std_logic_vector(1 downto 0);       -- selects audio group to be de-muxed.
    ext_audio_pulse:in  std_logic;             -- input audio pulse to replace clock phase
    clk_phase_en:   in  std_logic;             -- enable to create timing from clock phase 
                                         -- 0 = ignore clock phase (take on audio_pulse)
                                        -- 1 = use clock phase to create sample timing
   
  -- audio sample data 
   audio_valid:  out std_logic;             -- audio valid strobe
	  ch1_audio:	  out std_logic_vector(23 downto 0);    -- chan 1 audio
	  ch1_z:			  out std_logic;			     -- chan 1 z flag
	  ch1_c:			  out std_logic;		     -- chan 1 channel status data
	  ch1_u:			  out std_logic;		     -- chan 1 user data
	  ch1_v:			  out std_logic;		     -- chan 1 valid bit

	  ch2_audio:	  out std_logic_vector(23 downto 0);		 -- chan 2 audio
	  ch2_c:			  out std_logic;			   -- chan 2 channel status data
	  ch2_u:			  out std_logic;			   -- chan 2 user data
	  ch2_v:			  out std_logic;			   -- chan 2 valid bit

	  ch3_audio:	  out std_logic_vector(23 downto 0);		 -- chan 3 audio
	  ch3_z:			  out std_logic;			     -- chan 3 z flag
	  ch3_c:			  out std_logic;			   -- chan 3 channel status data
	  ch3_u:			  out std_logic;			   -- chan 3 user data
	  ch3_v:			  out std_logic;			   -- chan 3 valid bit

	  ch4_audio:    out std_logic_vector(23 downto 0);		  -- chan 4 audio
	  ch4_c:			  out std_logic;			   -- chan 4 channel status data
	  ch4_u:			  out std_logic;			   -- chan 4 user data
	  ch4_v:		    out std_logic;			     -- chan 4 valid bit

   parity_err:   out std_logic;             -- parity error flag
   chksum_err:   out std_logic              -- checksum error flag
  );
end entity hd_audio_demux_data;

architecture hd_audio_demux_data_arch of hd_audio_demux_data is 
  constant one: std_logic := '1'; 
  constant zero: std_logic := '0'; 
  -- audio_detect signals
  signal  valid_d_pkt: std_logic;
  signal  fifo_wren:   std_logic_vector(3 downto 0);        
  signal  aud_group:   std_logic_vector(3 downto 0);         
  signal  udw_num:     std_logic_vector(5 downto 0);        
  signal  line_num:    std_logic_vector(10 downto 0);       
  
  signal  c_p_fifo_rden: std_logic;
  signal  ch1_fifo_rden: std_logic;
  signal  ch2_fifo_rden: std_logic;
  signal  ch3_fifo_rden: std_logic;
  signal  ch4_fifo_rden: std_logic;
  
  signal  eav:           std_logic;
  signal  sav:           std_logic;
  
-- audio FIFO signals     
  signal   wr_en_c_p:  std_logic;         
  signal   af_din_c_p: std_logic_vector(27 downto 0);    
  signal   af_din_1:   std_logic_vector(27 downto 0);    
  signal   af_din_2:   std_logic_vector(27 downto 0);    
  signal   af_din_3:   std_logic_vector(27 downto 0);    
  signal   af_din_4:   std_logic_vector(27 downto 0);    
  signal   af_dout_c_p:std_logic_vector(27 downto 0);    
  signal   af_dout_1:  std_logic_vector(27 downto 0);    
  signal   af_dout_2:  std_logic_vector(27 downto 0);    
  signal   af_dout_3:  std_logic_vector(27 downto 0);    
  signal   af_dout_4:  std_logic_vector(27 downto 0);    
   
  signal  af_empty:     std_logic;         
  signal  af_underflow: std_logic;          
  signal  af_full:      std_logic;     
  signal  af_overflow:  std_logic;         
  signal   af_level:    std_logic_vector(3 downto 0);     
  
  --muxed signals for group select
  signal group_en:      std_logic;     
  signal group_wren:    std_logic;       
  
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

  component aud_fifos is 
    port(	
      wr_clk:      in std_logic;                   
      rd_clk:      in std_logic;                   
      rst:         in std_logic;                   
      sync_en:     in std_logic;          
      wr_ce:       in std_logic;          
      rd_ce:       in std_logic;          
      aud_valid:   in std_logic;         
      wr_en_c_p:   in std_logic;          
      rd_en_c_p:   in std_logic;          
      rd_en_1:     in std_logic;          
      rd_en_2:     in std_logic;          
      rd_en_3:     in std_logic;          
      rd_en_4:     in std_logic;          
      din_c_p:     in  std_logic_vector(27 downto 0);  
      din_1:       in  std_logic_vector(27 downto 0);  
      din_2:       in  std_logic_vector(27 downto 0); 
      din_3:       in  std_logic_vector(27 downto 0); 
      din_4:       in  std_logic_vector(27 downto 0); 
   
      dout_c_p:    out std_logic_vector(27 downto 0); 
      dout_1:      out std_logic_vector(27 downto 0); 
      dout_2:      out std_logic_vector(27 downto 0); 
      dout_3:      out std_logic_vector(27 downto 0); 
      dout_4:      out std_logic_vector(27 downto 0); 
      empty:       out std_logic;                    
      underflow:   out std_logic;                  
      full:        out std_logic;                  
      overflow:    out std_logic;                  
      level:       out std_logic_vector(3 downto 0)      
    );
  end component aud_fifos;

  component demux_tim is	
    Port(
      clk:             in std_logic;
      rst:             in std_logic;
      ce:              in std_logic;
      vid_samp_ce:     in std_logic;
      fifo_c_p:        in std_logic_vector(27 downto 0); 
      fifo_full:       in std_logic;                     
      fifo_empty:      in std_logic;                     
      fifo_level:      in std_logic_vector(3 downto 0);  
      line_num:        in std_logic_vector(10 downto 0); 
      ext_audio_pulse: in std_logic;           
      clk_phase_en:    in std_logic;           

      audio_valid:     out std_logic           
    );
  end component demux_tim;
    
begin  
  audio_valid <= temp_audio_valid;

  ch1_audio <= af_dout_1(23 downto 0);
  ch1_z		 <= af_dout_1(27);
  ch1_c		 <= af_dout_1(26);
  ch1_u		 <= af_dout_1(25);
  ch1_v		 <= af_dout_1(24);
  
  ch2_audio <= af_dout_2(23 downto 0);
  ch2_c		 <= af_dout_2(26);
  ch2_u		 <= af_dout_2(25);
  ch2_v		 <= af_dout_2(24);
            
  ch3_audio <= af_dout_3(23 downto 0);
  ch3_z     <= af_dout_3(27);
  ch3_c		 <= af_dout_3(26);
  ch3_u		 <= af_dout_3(25);
  ch3_v		 <= af_dout_3(24);
  
  ch4_audio <= af_dout_4(23 downto 0);
  ch4_c		 <= af_dout_4(26);
  ch4_u		 <= af_dout_4(25);
  ch4_v		 <= af_dout_4(24);
  
  process (group_sel, aud_group, fifo_wren) is
  begin
    case (group_sel) is
      when b"00" => 
        group_en <= aud_group(0);
        group_wren <= fifo_wren(0);
      when b"01" =>  
        group_en <= aud_group(1);
        group_wren <= fifo_wren(1);
      when b"10" => 
        group_en <= aud_group(2);
        group_wren <= fifo_wren(2);
      when b"11" => 
        group_en <= aud_group(3);
        group_wren <= fifo_wren(3);
      when others => 
       group_en <= aud_group(0);
       group_wren <= fifo_wren(0);
    end case;
  end process;
   
  audio_det_inst: audio_det port map(
    clk            => vid_clk,
    rst            => rst    ,
    ce             => vid_ce ,
    vid_in         => vid_in,
                  
    eav            => eav,
    sav            => sav,
    valid_d_pkt    => valid_d_pkt,
    valid_c_pkt    => open,
    fifo_wren      => fifo_wren,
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
    eav             => eav,
    valid_d_pkt     => valid_d_pkt,
    valid_c_pkt     => ZERO,
    udw_num         => udw_num ,
    vid_in         => vid_in,

    extr_c_p        => af_din_c_p,
    extr_1          => af_din_1,
    extr_2          => af_din_2,
    extr_3          => af_din_3,
    extr_4          => af_din_4,

    audio_frame     => open,
    audio_rate      => open,
    asx             => open,
    active_chan     => open,
    delay_1_2       => open,
    delay_1_2_val   => open,
    delay_3_4       => open,
    delay_3_4_val   => open
  );
  
  aud_fifos_inst: aud_fifos port map(
    wr_clk         => vid_clk   ,
    rd_clk         => vid_clk   ,
    rst            => rst       ,
    sync_en        => ONE  ,      -- FIFOs are synchronous  => single clock
    wr_ce          => vid_ce,
    rd_ce          => vid_ce,      
    aud_valid      => group_wren,
    wr_en_c_p      => group_wren,
    rd_en_c_p      => temp_audio_valid,
    rd_en_1        => temp_audio_valid,
    rd_en_2        => temp_audio_valid,
    rd_en_3        => temp_audio_valid,
    rd_en_4        => temp_audio_valid,
    din_c_p        => af_din_c_p ,
    din_1          => af_din_1   ,
    din_2          => af_din_2   ,
    din_3          => af_din_3   ,
    din_4          => af_din_4   ,
    
    dout_c_p       => af_dout_c_p,
    dout_1         => af_dout_1  ,
    dout_2         => af_dout_2  ,
    dout_3         => af_dout_3  ,
    dout_4         => af_dout_4  ,
    empty          => af_empty   ,
    underflow      => af_underflow,
    full           => af_full    ,
    overflow       => af_overflow,
    level          => af_level   
  );
  
  demux_tim_inst: demux_tim port map(
    clk              => vid_clk,
    rst              => rst    ,
    ce               => vid_ce ,
    vid_samp_ce      => vid_samp_ce ,
    fifo_c_p         => af_dout_c_p,
    fifo_full        => af_full,
    fifo_empty       => af_empty,
    fifo_level       => af_level,
    line_num         => line_num,
    ext_audio_pulse  => ext_audio_pulse,
    clk_phase_en     => clk_phase_en,        
  
    audio_valid      => temp_audio_valid
  );

end architecture hd_audio_demux_data_arch;