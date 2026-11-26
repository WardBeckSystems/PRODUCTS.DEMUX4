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
-- Module Description:
--
-- This module calculates the CRC value for a line and compares it to the
-- received CRC value. The module does this for both the Y and C channels. If a 
-- CRC error is detected, the corresponding CRC error output is asserted high. 
-- This output remains asserted for one video line time, until the next CRC 
-- check is made.
-- 
-- The module also captures the line number values for the two channels and 
-- outputs them. The line number values are valid for the entire line time. 
-- 
--------------------------------------------------------------------------------

library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;
use ieee.numeric_std.all;

use work.hdsdi_pkg.all;

entity hdsdi_rx_crc is
    port (
        clk:        in  std_logic;                      -- receiver clock
        rst:        in  std_logic;                      -- sync reset
        ce:         in  std_logic;                      -- clock enable
        c_video:    in  hd_video_type;                  -- C channel video input port
        y_video:    in  hd_video_type;                  -- Y channel video input port
        trs:        in  std_logic := '0';               -- input asserted during all 4 words of TRS
        c_crc_err:  out std_logic := '0';               -- C channel CRC error detected
        y_crc_err:  out std_logic;                      -- Y channel CRC error detected
        c_line_num: out hd_vpos_type := (others => '0');-- C channel received line number
        y_line_num: out hd_vpos_type := (others => '0') -- Y channel received line number
);
end hdsdi_rx_crc;

architecture rtl of hdsdi_rx_crc is

-- Signal definitions
signal c_crc_err_reg :  std_logic := '0';                   -- output register for c_crc_err
signal y_crc_err_reg :  std_logic := '0';                   -- output register for y_crc_err
signal c_line_num_reg : hd_vpos_type := (others => '0');    -- output register for c_line_num
signal y_line_num_reg : hd_vpos_type := (others => '0');    -- output register for y_line_num
signal c_rx_crc :       hd_crc18_type := (others => '0');   -- C channel received CRC register
signal y_rx_crc :       hd_crc18_type := (others => '0');   -- Y channel received CRC register
signal c_calc_crc :     hd_crc18_type;                      -- C channel calculated CRC register
signal y_calc_crc :     hd_crc18_type;                      -- Y channel calculated CRC register
signal trslncrc :                                           -- Used to generate internal timing
                        std_logic_vector(7 downto 0) := (others => '0');
signal crc_clr :        std_logic := '0';                   -- clears the CRC registers
signal crc_en :         std_logic := '0';                   -- enables the CRC calculations
signal c_line_num_int :                                     -- temporary holding reg for LS part of C LN
                        std_logic_vector(6 downto 0) := (others => '0');
signal y_line_num_int :                                     -- temporary holding reg for LS part of Y LN
                        std_logic_vector(6 downto 0) := (others => '0');

begin

    --
    -- CRC generator modules
    --
    CRC_C : entity work.hdsdi_crc2
        port map (
            clk         => clk,
            ce          => ce,
            en          => crc_en,
            rst         => rst,
            clr         => crc_clr,
            d           => c_video,
            crc_out     => c_calc_crc);

    CRC_Y : entity work.hdsdi_crc2
        port map (
            clk         => clk,
            ce          => ce,
            en          => crc_en,
            rst         => rst,
            clr         => crc_clr,
            d           => y_video,
            crc_out     => y_calc_crc);


    --
    -- trslncrc generator
    --
    -- This code generates timing signals indicating where the CRC and LN words
    -- are located in the EAV symbol.
    --
    process(clk)
    begin
        if clk'event and clk = '1' then
            if ce = '1' then
                if rst = '1' then
                    trslncrc <= (others => '0');
                elsif trs = '1' and trslncrc(2 downto 0) = "000" then
                    trslncrc(0) <= '1';
                else
                    trslncrc(0) <= '0';
                trslncrc(7 downto 1) <= (trslncrc(6 downto 3) & 
                                         (trslncrc(2) and y_video(6)) & 
                                         trslncrc(1 downto 0));
                end if;
            end if;
        end if;
    end process;

    --
    -- crc_clr signal
    --
    -- The crc_clr signal controls when the CRC generator's accumulation
    --  register gets reset to begin calculating the CRC for a new line.
    --
    process(clk)
    begin
        if clk'event and clk = '1' then
            if ce = '1' then
                if rst = '1' then
                    crc_clr <= '0';
                elsif trslncrc(2) = '1' and y_video(6) = '0' then
                    crc_clr <= '1';
                else
                    crc_clr <= '0';
                end if;
            end if;
        end if;
    end process;
            
    --
    -- crc_en signal
    --
    -- The crc_en signal controls which words are included in the CRC 
    -- calculation.
    --
    process(clk, rst)
    begin
        if clk'event and clk = '1' then
            if ce = '1' then
                if rst = '1' then
                    crc_en <= '0';
                elsif trslncrc(2) = '1' and y_video(6) = '0' then
                    crc_en <= '1';
                elsif trslncrc(4) = '1' then
                    crc_en <= '0';
                end if;
            end if;
        end if;
    end process;
            
    --
    -- received CRC registers
    --
    -- These registers hold the received CRC words from the input video stream.
    --
    process(clk)
    begin
        if clk'event and clk = '1' then
            if ce = '1' then
                if rst = '1' then
                    c_rx_crc <= (others => '0');
                    y_rx_crc <= (others => '0');
                elsif trslncrc(5) = '1' then
                    c_rx_crc(8 downto 0) <= c_video(8 downto 0);
                    y_rx_crc(8 downto 0) <= y_video(8 downto 0);
                elsif trslncrc(6) = '1' then
                    c_rx_crc(17 downto 9) <= c_video(8 downto 0);
                    y_rx_crc(17 downto 9) <= y_video(8 downto 0);
                end if;
            end if;
        end if;
    end process;

    --
    -- CRC comparators
    --
    -- Compare the received CRC values against the calculated CRCs.
    --
    process(clk)
    begin
        if clk'event and clk = '1' then
            if ce = '1' then
                if rst = '1' then
                    c_crc_err_reg <= '0';
                    y_crc_err_reg <= '0';
                elsif trslncrc(7) = '1' then
                    if c_rx_crc = c_calc_crc then
                        c_crc_err_reg <= '0';
                    else
                        c_crc_err_reg <= '1';
                    end if;

                    if y_rx_crc = y_calc_crc then
                        y_crc_err_reg <= '0';
                    else
                        y_crc_err_reg <= '1';
                    end if;
                end if;
            end if;
        end if;
    end process;

    c_crc_err <= c_crc_err_reg;
    y_crc_err <= y_crc_err_reg;

    --
    -- line number registers
    --
    -- These registers hold the line number values from the input video stream.
    --
    process(clk)
    begin
        if clk'event and clk = '1' then
            if ce = '1' then
                if rst = '1' then
                    c_line_num_int <= (others => '0');
                    y_line_num_int <= (others => '0');
                    c_line_num_reg <= (others => '0');
                    y_line_num_reg <= (others => '0');
                elsif trslncrc(3) = '1' then
                    c_line_num_int <= c_video(8 downto 2);
                    y_line_num_int <= y_video(8 downto 2);
                elsif trslncrc(4) = '1' then
                    c_line_num_reg <= (c_video(5 downto 2) & c_line_num_int);
                    y_line_num_reg <= (y_video(5 downto 2) & y_line_num_int);
                end if;
            end if;
        end if;
    end process;

    c_line_num <= c_line_num_reg;
    y_line_num <= y_line_num_reg;

end rtl;
