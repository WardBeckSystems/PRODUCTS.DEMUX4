-- $Revision: 1.1 $ $Date: 2011/04/20 17:14:57 $
-------------------------------------------------------------------------------
--  (c) Copyright 2010-2011 Xilinx, Inc. All rights reserved.
--
--  This file contains confidential and proprietary information
--  of Xilinx, Inc. and is protected under U.S. and
--  international copyright and other intellectual property
--  laws.
--
--  DISCLAIMER
--  This disclaimer is not a license and does not grant any
--  rights to the materials distributed herewith. Except as
--  otherwise provided in a valid license issued to you by
--  Xilinx, and to the maximum extent permitted by applicable
--  law: (1) THESE MATERIALS ARE MADE AVAILABLE "AS IS" AND
--  WITH ALL FAULTS, AND XILINX HEREBY DISCLAIMS ALL WARRANTIES
--  AND CONDITIONS, EXPRESS, IMPLIED, OR STATUTORY, INCLUDING
--  BUT NOT LIMITED TO WARRANTIES OF MERCHANTABILITY, NON-
--  INFRINGEMENT, OR FITNESS FOR ANY PARTICULAR PURPOSE; and
--  (2) Xilinx shall not be liable (whether in contract or tort,
--  including negligence, or under any other theory of
--  liability) for any loss or damage of any kind or nature
--  related to, arising under or in connection with these
--  materials, including for any direct, or any indirect,
--  special, incidental, or consequential loss or damage
--  (including loss of data, profits, goodwill, or any type of
--  loss or damage suffered as a result of any action brought
--  by a third party) even if such damage or loss was
--  reasonably foreseeable or Xilinx had been advised of the
--  possibility of the same.
--
--  CRITICAL APPLICATIONS
--  Xilinx products are not designed or intended to be fail-
--  safe, or for use in any application requiring fail-safe
--  performance, such as life-support or safety devices or
--  systems, Class III medical devices, nuclear facilities,
--  applications related to the deployment of airbags, or any
--  other applications that could lead to death, personal
--  injury, or severe property or environmental damage
--  (individually and collectively, "Critical
--  Applications"). Customer assumes the sole risk and
--  liability of any use of Xilinx products in Critical
--  Applications, subject only to applicable laws and
--  regulations governing limitations on product liability.
--
--  THIS COPYRIGHT NOTICE AND DISCLAIMER MUST BE RETAINED AS
--  PART OF THIS FILE AT ALL TIMES. 
--
------------------------------------------------------------
-- 
-- This module calculates the active picture and full-frame CRC values. The 
-- ITU-R BT.1304 and SMPTE RP 165-1994 standards define how the two CRC values 
-- are to be calculated.
-- 
-- The module uses the vertical line count (vcnt) input, the field bit (f), the
-- horizontal blanking interval bit (h), and the eav_next, sav_next, and 
-- xyz_word inputs to determine which samples to include in the two CRC 
-- calculations.
-- 
-- The calculation is a standard CRC16 calculation with a polynomial of x^16 + 
-- x^12 + x^5 + 1. The function considers the LSB of the video data as the first
-- bit shifted into the CRC generator, although the implementation given here is
-- a fully parallel CRC, calculating all 16 CRC bits from the 10-bit video data 
-- in one clock cycle.  The CRC calculation is done is the edh_crc16 module. It 
-- is  instanced twice, once for the full-frame calculation and once for the 
-- active-picture calculation.    
-- 
-- For each CRC calculation, a valid bit is also generated. After reset the 
-- valid bits will be negated until the locked input from the video decoder is 
-- asserted. The valid bits remain asserted even if locked is negated. However, 
-- the valid bits will be negated for one filed if the locked signal rises 
-- during a CRC calculation, indicating that the video decoder has 
-- re-synchronized.
--

library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;
use ieee.numeric_std.all;

use work.anc_edh_pkg.all;

entity edh_crc is
    port (
        -- inputs
        clk:            in  std_logic;  -- clock input
        ce:             in  std_logic;  -- clock enable
        rst:            in  std_logic;  -- sync reset input
        f:              in  std_logic;  -- field bit
        h:              in  std_logic;  -- horizontal blanking bit
        eav_next:       in  std_logic;  -- asserted when next sample begins EAV symbol
        xyz_word:       in  std_logic;  -- asserted when current word is the XYZ word of a TRS
        vid_in:         in  video_type; -- video data
        vcnt:           in  vpos_type;  -- vertical line count
        std:            in  vidstd_type;-- indicates the video standard
        locked:         in  std_logic;  -- asserted when flywheel is locked

        -- outputs
        ap_crc:         out crc16_type; -- calculated active picture CRC
        ap_crc_valid:   out std_logic;  -- asserted when AP CRC is valid
        ff_crc:         out crc16_type; -- calculated full-frame CRC
        ff_crc_valid:   out std_logic); -- asserted when FF CRC is valid
end;


architecture rtl of edh_crc is

--------------------------------------------------------------------------------
-- Constant definitions
--

--
-- This group of constants defines the line numbers that begin and end the
-- two CRC intervals. Values are given for both fields and for both NTSC and
-- PAL.
--
constant NTSC_FLD1_AP_FIRST: vpos_type := vpos_type(TO_UNSIGNED( 21, vpos_type'length));
constant NTSC_FLD1_AP_LAST:  vpos_type := vpos_type(TO_UNSIGNED(262, vpos_type'length));
constant NTSC_FLD1_FF_FIRST: vpos_type := vpos_type(TO_UNSIGNED( 12, vpos_type'length));
constant NTSC_FLD1_FF_LAST:  vpos_type := vpos_type(TO_UNSIGNED(271, vpos_type'length));
    
constant NTSC_FLD2_AP_FIRST: vpos_type := vpos_type(TO_UNSIGNED(284, vpos_type'length));
constant NTSC_FLD2_AP_LAST:  vpos_type := vpos_type(TO_UNSIGNED(525, vpos_type'length));
constant NTSC_FLD2_FF_FIRST: vpos_type := vpos_type(TO_UNSIGNED(275, vpos_type'length));
constant NTSC_FLD2_FF_LAST:  vpos_type := vpos_type(TO_UNSIGNED(  8, vpos_type'length));

constant PAL_FLD1_AP_FIRST:  vpos_type := vpos_type(TO_UNSIGNED( 24, vpos_type'length));
constant PAL_FLD1_AP_LAST:   vpos_type := vpos_type(TO_UNSIGNED(310, vpos_type'length));
constant PAL_FLD1_FF_FIRST:  vpos_type := vpos_type(TO_UNSIGNED(  8, vpos_type'length));
constant PAL_FLD1_FF_LAST:   vpos_type := vpos_type(TO_UNSIGNED(317, vpos_type'length));

constant PAL_FLD2_AP_FIRST:  vpos_type := vpos_type(TO_UNSIGNED(336, vpos_type'length));
constant PAL_FLD2_AP_LASt:   vpos_type := vpos_type(TO_UNSIGNED(622, vpos_type'length));
constant PAL_FLD2_FF_FIRST:  vpos_type := vpos_type(TO_UNSIGNED(321, vpos_type'length));
constant PAL_FLD2_FF_LAST:   vpos_type := vpos_type(TO_UNSIGNED(  4, vpos_type'length));


-------------------------------------------------------------------------------
-- Signal defintions
--
signal ntsc:            std_logic;                      -- 1 = NTSC, 0 = PAL
signal ap_crc_reg:      crc16_type := (others => '0');  -- active picture CRC register
signal ff_crc_reg:      crc16_type := (others => '0');  -- full field cRC register
signal ap_crc16:        crc16_type;                     -- active picture CRC calc output
signal ff_crc16:        crc16_type;                     -- full field CRC calc output
signal ap_region:       std_logic := '0';               -- asserted during active picture CRC interval
signal ff_region:       std_logic := '0';               -- asserted during full field CRC interval
signal ap_start_line:   vpos_type;                      -- active picture interval start line
signal ap_end_line:     vpos_type;                      -- active picture interval end line
signal ff_start_line:   vpos_type;                      -- full field interval start line
signal ff_end_line:     vpos_type;                      -- full field interval end line
signal ap_start:        std_logic;                      -- result of comparing ap_start_line with vcnt
signal ap_end:          std_logic;                      -- result of comparing ap_end_line with vcnt
signal ff_start:        std_logic;                      -- result of comparing ff_start_line with vcnt
signal ff_end:          std_logic;                      -- result of comparing ff_end_line with vcnt
signal sav:             std_logic;                      -- asserted during XYZ word of SAV symbol
signal eav:             std_logic;                      -- asserted during XYZ word of EAV symbol
signal ap_crc_clr:      std_logic;                      -- clears the active picture CRC register
signal ff_crc_clr:      std_logic;                      -- clears the full field CRC register
signal clipped_vid:     video_type;                     -- output of video clipper function
signal ap_valid:        std_logic := '0';               -- ap_crc_valid internal signal
signal ff_valid:        std_logic := '0';               -- ff_crc_valid internal signal
signal prev_locked:     std_logic := '0';               -- locked input signal delayed once clock
signal locked_rise:     std_logic;                      -- asserted on rising edge of locked
signal clip:            std_logic;                      -- clip the input video when asserted

begin
    
    --
    -- video clipper
    --
    -- The SMPTE and ITU specifications require that the video data values used
    -- by the CRC calculation have the 2 LSBs both be ones if the 8 MSBs are all
    -- ones.
    --
    clip <= vid_in(9) and vid_in(8) and vid_in(7) and vid_in(6) and
            vid_in(5) and vid_in(4) and vid_in(3) and vid_in(2);

    process(clip, vid_in)
    begin
        clipped_vid(9 downto 2) <= vid_in(9 downto 2);
        if clip = '1' then
            clipped_vid(1 downto 0) <= "11";
        else
            clipped_vid(1 downto 0) <= vid_in(1 downto 0);
        end if;
    end process;

    --
    -- decoding
    --
    -- These assignments generate the ntsc, eav, and sav signals.
    --
    ntsc <= '1' when (std = NTSC_422 or std = NTSC_INVALID or
                      std = NTSC_422_WIDE or std = NTSC_4444) else '0';
                       
    sav <= not vid_in(6) and xyz_word;
    eav <= vid_in(6) and xyz_word;

    --
    -- ap_region and ff_region generation
    -- 
    -- This code determines when the current video signal is within the active
    -- picture and full field CRC regions. Note that since the F bit changes 
    -- before the end of the EDH full-field time period, the ff_end_line value 
    -- is set to the opposite field value in the assignments below. That is, if 
    -- F is low, normally indicating Field 1, the ff_end_line is assigned to 
    -- xxx_FLD2_FF_LAST, not xxx_FLD1_FF_LAST as might be expected.
    --

    -- This section looks up the starting and ending line numbers of the two CRC
    -- regions based on the current field and video standard.
    process(ntsc, f)
    begin
        if ntsc = '1' then
            if f = '0' then
                ap_start_line <= NTSC_FLD1_AP_FIRST;
                ap_end_line   <= NTSC_FLD1_AP_LAST;
                ff_start_line <= NTSC_FLD1_FF_FIRST;
                ff_end_line   <= NTSC_FLD2_FF_LAST;
            else
                ap_start_line <= NTSC_FLD2_AP_FIRST;
                ap_end_line   <= NTSC_FLD2_AP_LAST;
                ff_start_line <= NTSC_FLD2_FF_FIRST;
                ff_end_line   <= NTSC_FLD1_FF_LAST;
            end if;
        else
            if f = '0' then
                ap_start_line <= PAL_FLD1_AP_FIRST;
                ap_end_line   <= PAL_FLD1_AP_LAST;
                ff_start_line <= PAL_FLD1_FF_FIRST;
                ff_end_line   <= PAL_FLD2_FF_LAST;
            else
                ap_start_line <= PAL_FLD2_AP_FIRST;
                ap_end_line   <= PAL_FLD2_AP_LAST;
                ff_start_line <= PAL_FLD2_FF_FIRST;
                ff_end_line   <= PAL_FLD1_FF_LAST;
            end if;
        end if;
    end process;

    -- These four statements compare the current vcnt value to the starting and
    -- ending line numbers of the two CRC regions.          
    ap_start <= '1' when vcnt = ap_start_line else '0';
    ap_end   <= '1' when vcnt = ap_end_line else '0';
    ff_start <= '1' when vcnt = ff_start_line else '0';
    ff_end   <= '1' when vcnt = ff_end_line else '0';

    -- This code block generates the ap_region signal indicating when the 
    -- current position is in the active-picture CRC region.
    ap_crc_clr <= ap_start and xyz_word and sav;

    process(clk)
    begin
        if clk'event and clk = '1' then
            if ce = '1' then
                if rst = '1' then
                    ap_region <= '0';
                elsif ap_crc_clr = '1' then
                    ap_region <= '1';
                elsif ap_end = '1' and eav_next = '1' then
                    ap_region <= '0';
                end if;
            end if;
        end if;
    end process;


    -- This code block generates the ff_region signal indicating when the 
    -- current position is in the full-field CRC region.
    ff_crc_clr <= ff_start and xyz_word and eav;

    process(clk)
    begin
        if clk'event and clk = '1' then
            if ce = '1' then
                if rst = '1' then
                    ff_region <= '0';
                elsif ff_crc_clr = '1' then
                    ff_region <= '1';
                elsif ff_end = '1' and eav_next = '1' then
                    ff_region <= '0';
                end if;
            end if;
        end if;
    end process;

    --
    -- Valid bit generation
    --
    -- This code generates the two CRC valid bits.
    --
    process(clk)
    begin
        if clk'event and clk = '1' then
            if ce = '1' then
                if rst = '1' then
                    prev_locked <= '0';
                else
                    prev_locked <= locked;
                end if;
            end if;
        end if;
    end process;

    locked_rise <= not prev_locked and locked;

    process(clk)
    begin
        if clk'event and clk = '1' then
            if ce = '1' then
                if rst = '1' or locked_rise = '1' then
                    ap_valid <= '0';
                elsif locked = '1' and ap_crc_clr = '1' then
                    ap_valid <= '1';
                end if;
            end if;
        end if;
    end process;

    process(clk)
    begin
        if clk'event and clk = '1' then
            if ce = '1' then
                if rst = '1' or locked_rise = '1' then
                    ff_valid <= '0';
                elsif locked = '1' and ff_crc_clr = '1' then
                    ff_valid <= '1';
                end if;
            end if;
        end if;
    end process;

    --
    -- CRC calculations and registers
    --
    -- Each CRC is calculated separately by an edh_crc16 module. Associted with
    -- each is a register. The register acts as an accumulation register and is
    -- fed back into the edh_crc16 module to be combined with the next video
    -- word. Enable logic for the registers determines which words are 
    -- accumulated into the CRC value by controlling the load enables to the two
    -- registers.
    --

    -- Active-picture CRC calculator
    apcrc16 : entity work.edh_crc16
        port map (
            c       => ap_crc_reg,
            d       => clipped_vid,
            crc     => ap_crc16);

    -- Active-picture CRC register
    process(clk)
    begin
        if clk'event and clk = '1' then
            if ce = '1' then
                if rst = '1' or ap_crc_clr = '1' then
                    ap_crc_reg <= (others => '0');
                elsif ap_region = '1' and h = '0' then
                    ap_crc_reg <= ap_crc16;
                end if;
            end if;
        end if;
    end process;
            
    -- Full-field CRC calculator
    ffcrc16 : entity work.edh_crc16
        port map (
            c       => ff_crc_reg,
            d       => clipped_vid,
            crc     => ff_crc16);

    -- Full-field CRC register
    process(clk)
    begin
        if clk'event and clk = '1' then
            if ce = '1' then
                if rst = '1' or ff_crc_clr = '1' then
                    ff_crc_reg <= (others => '0');
                elsif ff_region = '1' then
                    ff_crc_reg <= ff_crc16;
                end if;
            end if;
        end if;
    end process;
            
    --
    -- Output assignments
    --
    ap_crc <= ap_crc_reg;
    ap_crc_valid <= ap_valid;
    ff_crc <= ff_crc_reg;
    ff_crc_valid <= ff_valid;
                        
end rtl;
