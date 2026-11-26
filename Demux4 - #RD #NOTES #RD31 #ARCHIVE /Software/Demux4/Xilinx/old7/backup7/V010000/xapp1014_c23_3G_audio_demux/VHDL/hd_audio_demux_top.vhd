-------------------------------------------------------------------------------- 
-- Copyright (c) 2008 Xilinx(), Inc. 
-- All Rights Reserved 
-------------------------------------------------------------------------------- 
--   ____  ____ 
--  /   /\/   / 
-- /___/  \  /   Vendor: Xilinx 
-- \   \   \/    Author: Reed P.Tidwell, Advanced Product Division, Xilinx, Inc.
--  \   \        Filename: $RCSfile: hd_audio_demux_top.vhd,v $
--  /   /        Date Last Modified:  $Date: 2008-03-12 12:46:24-06 $
-- /___/   /\    Date Created: March 12, 2008
-- \   \  /  \ 
--  \___\/\___\ 
-- 
--
-- Revision History: 
-- $Log: hd_audio_demux_top.vhd,v $
-- Revision 1.0  2008-03-12 12:46:24-06  reedt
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
--  This is the top level wrapper module/entity for audio de-multiplexing on HD-SDI
--  
--------------------------------------------------------------------------------
library IEEE;
library UNISIM;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use UNISIM.VComponents.all;
use IEEE.STD_LOGIC_UNSIGNED.ALL;

entity hd_audio_demux_top  is 
  port(	
	   vid_clk:			   in std_logic;  			      -- input video clock
	   rst:			       in std_logic;  			      -- async reset
	   vid_ce:		     in std_logic;  			       -- video clock enable
	   vid_samp_ce:    in std_logic;  			       -- video sample rate clock enabl
	   vid_y_in:	     in std_logic_vector(9 downto 0);      	-- input video stream  Y
	   vid_c_in:	     in std_logic_vector(9 downto 0);      	-- input video stream Cb,Cr 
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

  --  data from control packets
   audio_frame:  out std_logic_vector(8 downto 0);     -- audio frame number
   audio_rate:   out std_logic_vector(2 downto 0);     -- audio sample rate :  0 = 48 Khz, 1=44.1, 2 = 32
   asx:          out std_logic;            -- synchronous flag 0 = sync audio, 1 = asynchronous
   active_chan:  out std_logic_vector(3 downto 0);     -- channel valid bits, denotes active channels
   delay_1_2:    out std_logic_vector(25 downto 0);    -- audio processing delay, pos: video leads
   delay_1_2_val:out std_logic;            -- processing delay valid for channels 1 & 2
   delay_3_4:    out std_logic_vector(25 downto 0);    -- audio proc. delay for channels 3 and 4
   delay_3_4_val:out std_logic;
   parity_err_y: out std_logic;             -- parity error flag
   chksum_err_y: out std_logic;              -- checksum error flag
   parity_err_c: out std_logic;             -- parity error flag
   chksum_err_c: out std_logic              -- checksum error flag
  );
end entity hd_audio_demux_top ;

architecture hd_audio_demux_top_arch of hd_audio_demux_top  is 
  constant one: std_logic := '1'; 
  
  component hd_audio_demux_data is 
  port(	
	   vid_clk:			   in std_logic;  			      
	   rst:			       in std_logic;  			      
	   vid_ce:		     in std_logic;  			      
	   vid_samp_ce:		 in std_logic;  			      
	   vid_in:	       in std_logic_vector(9 downto 0);     
    group_sel:      in std_logic_vector(1 downto 0);     
    ext_audio_pulse:in  std_logic;     
    clk_phase_en:   in  std_logic;     
                                       
   audio_valid:  out std_logic;             
	  ch1_audio:	  out std_logic_vector(23 downto 0);    
	  ch1_z:			  out std_logic;			  
	  ch1_c:			  out std_logic;		    
	  ch1_u:			  out std_logic;		    
	  ch1_v:			  out std_logic;		    

	  ch2_audio:	  out std_logic_vector(23 downto 0);		 
	  ch2_c:			  out std_logic;			  
	  ch2_u:			  out std_logic;			  
	  ch2_v:			  out std_logic;			  

	  ch3_audio:	  out std_logic_vector(23 downto 0);		 
	  ch3_z:			  out std_logic;			  
	  ch3_c:			  out std_logic;			  
	  ch3_u:			  out std_logic;			  
	  ch3_v:			  out std_logic;			  

	  ch4_audio:    out std_logic_vector(23 downto 0);		  
	  ch4_c:			  out std_logic;			  
	  ch4_u:			  out std_logic;			  
	  ch4_v:		    out std_logic;			  

   parity_err:   out std_logic;        
   chksum_err:   out std_logic         
  );
  end component hd_audio_demux_data;
    
  component hd_audio_demux_contr is 
    port(
	     vid_clk:			   in std_logic;  			      
	     rst:			       in std_logic;  			      
	     vid_ce:		     in std_logic;  			      
	     vid_in:	       in std_logic_vector(9 downto 0);      	
      group_sel:      in std_logic_vector(1 downto 0);       

      audio_frame:  out std_logic_vector(8 downto 0);    
      audio_rate:   out std_logic_vector(2 downto 0);    
      asx:          out std_logic;            
      active_chan:  out std_logic_vector(3 downto 0);    
      delay_1_2:    out std_logic_vector(25 downto 0);   
      delay_1_2_val:out std_logic;            
      delay_3_4:    out std_logic_vector(25 downto 0);   
      delay_3_4_val:out std_logic;

      parity_err:   out std_logic;            
      chksum_err:   out std_logic             
    );
  end component hd_audio_demux_contr;
 
  begin 
   
  hd_audio_demux_data_inst: hd_audio_demux_data 
  port map(
    vid_clk			     => vid_clk			    ,
    rst			         => rst			        ,
    vid_ce		         => vid_ce		      ,
    vid_samp_ce       => vid_samp_ce     ,
    vid_in 		       => vid_c_in 		    ,
    group_sel         => group_sel       ,
    ext_audio_pulse   => ext_audio_pulse ,
    clk_phase_en      => clk_phase_en    ,                

    audio_valid     => audio_valid     ,
    ch1_audio 	     => ch1_audio 	    ,
    ch1_z 			     => ch1_z 			    ,
    ch1_c 			     => ch1_c 			    ,
    ch1_u 			     => ch1_u 			    ,
    ch1_v 			     => ch1_v 			    ,

    ch2_audio 	     => ch2_audio 	    ,
    ch2_c 			     => ch2_c 			    ,
    ch2_u 			     => ch2_u 			    ,
    ch2_v 			     => ch2_v 			    ,

    ch3_audio 	     => ch3_audio 	    ,
    ch3_z 			     => ch3_z 			    ,
    ch3_c 			     => ch3_c 			    ,
    ch3_u 			     => ch3_u 			    ,
    ch3_v 			     => ch3_v 			    ,

    ch4_audio       => ch4_audio       ,
    ch4_c 			     => ch4_c 			    ,
    ch4_u 			     => ch4_u 			    ,
    ch4_v 		       => ch4_v 		      ,

    parity_err       => parity_err_c      ,
    chksum_err       => chksum_err_c      

  );
  
  hd_audio_demux_contr_inst: hd_audio_demux_contr 
  port map(
    vid_clk 			     => vid_clk 		  ,
    rst 			         => rst 			    ,
    vid_ce 		         => vid_ce 		    ,
    vid_in 		         => vid_y_in 	    ,
    group_sel          => group_sel      ,
    
    audio_frame        => audio_frame    ,
    audio_rate         => audio_rate     ,
    asx                => asx            ,
    active_chan        => active_chan    ,
    delay_1_2          => delay_1_2      ,
    delay_1_2_val      => delay_1_2_val  ,
    delay_3_4          => delay_3_4      ,
    delay_3_4_val      => delay_3_4_val  ,
  
    parity_err         => parity_err_y     ,
    chksum_err         => chksum_err_y     
  );

end architecture hd_audio_demux_top_arch;