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
--
-- This module will examine a SDI data stream and detect the transport format. 
-- It detects all the video standards currently supported by ST 292-2010, 
-- including the ST 2048-2 2K video formats. It also detects the transports 
-- supported by ST 425-2010, ST 372-2010, and the SD-SDI NTSC and PAL formats.
-- 
-- Note that this module detects transport timing and not necessarily  the 
-- actual video format. The module determines the transport format by examining 
-- the timing of the video signals and does not rely on ST 352 video payload ID 
-- packets. However, this means that it is not able to determine the exact video
-- format, only the nature of the transport timing.
-- 
-- The transport_family port indicates the video format family of the signal
-- being received. It is encoded as follows:
-- 
-- ST 274       1920x1080   0000
-- ST 296       1280x720    0001
-- ST 2048-2    2048x1080   0010        This also includes the ST 428-9 and ST 428-19 formats
-- ST 295                   0011        Obsolete format
-- NTSC         720x486     1000
-- PAL          720x576     1001
-- UNKNOWN                  1111
-- 
-- All other codes are reserved for future use. The format detector does detect
-- and lock to the obsolete ST 260 video format, but simply reports it as the
-- 1920x1080 ST 274 format.
-- 
-- The transport_rate port indicates the frame rate of the transport, not 
-- necessarily the frame rate of the picture. This port is encoded in the same 
-- way that the picture rate field of the ST 352 video payload ID packet is 
-- encoded:
-- 
-- NONE     0000
-- 23.98 Hz 0010
-- 24 Hz    0011
-- 47.95 Hz 0100
-- 25 Hz    0101
-- 29.97 Hz 0110
-- 30 Hz    0111
-- 48 Hz    1000
-- 50 Hz    1001
-- 59.94 Hz 1010
-- 60 Hz    1011
-- 
-- The format detector uses the bit_rate input port to distinguish between the
-- otherwise identical timings of the 1/1.000 rates and the 1/1.001 rates. If 
-- the bit rate port is hard wired to '0', all rates will be reported as exact 
-- 1/1.000 rates.
-- 
-- The transport_locked output is asserted as long as the transport_family and
-- transport_rate are known good values. It will be cleared to zero whenever
-- mode_locked is negated.
--------------------------------------------------------------------------------

library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;
use ieee.numeric_std.all;

entity triple_sdi_transport_detect is
port (
    clk :               in  std_logic;                                          -- recovered SDI clock
    rst :               in  std_logic;                                          -- synchronous reset
    ce :                in  std_logic;                                          -- clock enable input
    vid_7 :             in  std_logic;                                          -- connect to b7 of C or Y
    eav :               in  std_logic;                                          -- 1 during XYZ word of EAV
    sav :               in  std_logic;                                          -- 1 during XYZ word of SAV
    bit_rate :          in  std_logic;                                          -- 1 = rate is 1/1.001
    mode :              in  std_logic_vector(1 downto 0);                       -- SDI mode
    mode_locked :       in  std_logic;                                          -- 1 = mode input valid
    level_b :           in  std_logic;                                          -- 3G-SDI level code
    ln :                in  std_logic_vector(10 downto 0);                      -- current line number
    transport_family :  out std_logic_vector(3 downto 0) := (others => '1');    -- transport family code
    transport_rate :    out std_logic_vector(3 downto 0) := (others => '1');    -- transport frame rate
    transport_scan :    out std_logic := '1';                                   -- 0 = interlaced, 1 = progressive
    transport_locked :  out std_logic);                                         -- 1 = transport format detected
end triple_sdi_transport_detect;

architecture rtl of triple_sdi_transport_detect is
    
constant HCNT_MSB :     integer := 5;           -- MS bit # of modulo HANC counter
constant HCNT_MOD :     integer := 63;          -- Modulo value to use for HANC counter
constant HANC_TC :      integer := HCNT_MOD-1;  -- Terminal count for HANC counter
constant FA_DLY_MSB :   integer := 9;           -- MS bit # of first active line delay shift reg

subtype HANC_CNTR_TYPE is unsigned(HCNT_MSB downto 0);
subtype LINE_CNT_TYPE is std_logic_vector(10 downto 0);
subtype FA_DLY_TYPE is std_logic_vector(FA_DLY_MSB downto 0);
subtype ROM_ADDR_TYPE is std_logic_vector(HCNT_MSB+2 downto 0);
subtype ROM_OUT_TYPE is std_logic_vector(7 downto 0);
subtype RATE_INT_TYPE is std_logic_vector(2 downto 0);
subtype FAMILY_TYPE is std_logic_vector(3 downto 0);

constant FAM_1920_1080 :    FAMILY_TYPE := "0000";
constant FAM_1280_720 :     FAMILY_TYPE := "0001";
constant FAM_2048_1080 :    FAMILY_TYPE := "0010";
constant FAM_ST295 :        FAMILY_TYPE := "0011";
constant FAM_NTSC :         FAMILY_TYPE := "1000";
constant FAM_PAL :          FAMILY_TYPE := "1001";
constant FAM_UNKNOWN :      FAMILY_TYPE := "1111";

constant RATE_24 :          RATE_INT_TYPE := "000";
constant RATE_25 :          RATE_INT_TYPE := "001";
constant RATE_30 :          RATE_INT_TYPE := "010";
constant RATE_48 :          RATE_INT_TYPE := "011";
constant RATE_50 :          RATE_INT_TYPE := "100";
constant RATE_60 :          RATE_INT_TYPE := "101";
constant RATE_UNKNOWN :     RATE_INT_TYPE := "111";

constant SMPTE_RATE_NONE :  std_logic_vector(3 downto 0) := "0000";
constant SMPTE_RATE_24M  :  std_logic_vector(3 downto 0) := "0010";
constant SMPTE_RATE_24   :  std_logic_vector(3 downto 0) := "0011";
constant SMPTE_RATE_48M  :  std_logic_vector(3 downto 0) := "0100";
constant SMPTE_RATE_25   :  std_logic_vector(3 downto 0) := "0101";
constant SMPTE_RATE_30M  :  std_logic_vector(3 downto 0) := "0110";
constant SMPTE_RATE_30   :  std_logic_vector(3 downto 0) := "0111";
constant SMPTE_RATE_48   :  std_logic_vector(3 downto 0) := "1000";
constant SMPTE_RATE_50   :  std_logic_vector(3 downto 0) := "1001";
constant SMPTE_RATE_60M  :  std_logic_vector(3 downto 0) := "1010";
constant SMPTE_RATE_60   :  std_logic_vector(3 downto 0) := "1011";

signal eav_reg :            std_logic := '0';
signal sav_reg :            std_logic := '0';
signal mode_reg :           std_logic_vector(1 downto 0) := (others => '0');
signal level_b_reg :        std_logic := '0';
signal v_reg :              std_logic := '0';
signal v_last :             std_logic := '0';
signal fa :                 std_logic;
signal fa_dly :             FA_DLY_TYPE := (others => '0');
signal fa_dly_out :         std_logic;
signal hanc_counter :       HANC_CNTR_TYPE := (others => '0');
signal hanc_counter_save :  HANC_CNTR_TYPE := (others => '0');
signal first_active_line :  LINE_CNT_TYPE := (others => '0');
signal is_1080p :           std_logic;
signal hanc_counter_en :    std_logic := '0';
signal mode_3GA :           std_logic;
signal locked :             std_logic := '0';
signal rom_address :        ROM_ADDR_TYPE;
signal rom_out :            ROM_OUT_TYPE;
signal family :             FAMILY_TYPE;
signal rate :               RATE_INT_TYPE;
signal scan :               std_logic;
signal bit_rate_reg :       std_logic := '0';
signal rate_rom_address :   std_logic_vector(RATE_INT_TYPE'length downto 0);    -- 1 more bit than RAT_INT_TYPE

begin

-- -----------------------------------------------------------------------------
-- Input registers
--
process(clk)
begin
    if rising_edge(clk) then
        if ce = '1' then
            if rst = '1' then
                eav_reg <= '0';
            else
                eav_reg <= eav;
            end if;
        end if;
    end if;
end process;

process(clk)
begin
    if rising_edge(clk) then
        if ce = '1' then
            if rst = '1' then
                sav_reg <= '0';
            else
                sav_reg <= sav;
            end if;
        end if;
    end if;
end process;

process(clk)
begin
    if rising_edge(clk) then
        if ce = '1' then
            if rst = '1' then
                mode_reg <= (others => '0');
            else
                mode_reg <= mode;
            end if;
        end if;
    end if;
end process;

process(clk)
begin
    if rising_edge(clk) then
        if ce = '1' then
            if rst = '1' then
                level_b_reg <= '0';
            else
                level_b_reg <= level_b;
            end if;
        end if;
    end if;
end process;

mode_3GA <= '1' when (mode = "10") and (level_b_reg = '0') else '0';

process(clk)
begin
    if rising_edge(clk) then
        if ce = '1' then
            if rst = '1' then
                v_reg <= '0';
            else
                v_reg <= vid_7;
            end if;
        end if;
    end if;
end process;

process(clk)
begin
    if rising_edge(clk) then
        if ce = '1' then
            if rst = '1' then
                bit_rate_reg <= '0';
            else
                bit_rate_reg <= bit_rate;
            end if;
        end if;
    end if;
end process;

--------------------------------------------------------------------------------
-- HANC counter
--
-- The HANC counter is a modulo 63 counter that counts the duration of the
-- HANC interval. It begins counting when the eav input is asserted and stops
-- when sav is asserted.
--
process(clk)
begin
    if rising_edge(clk) then
        if ce = '1' then
            if rst = '1' or sav_reg = '1' then
                hanc_counter_en <= '0';
            elsif eav_reg = '1' then
                hanc_counter_en <= '1';
            end if;
        end if;
    end if;
end process;

process(clk)
begin
    if rising_edge(clk) then
        if ce = '1' then
            if rst = '1' then
                hanc_counter <= to_unsigned(63, hanc_counter'length);
            elsif eav_reg = '1' then
                hanc_counter <= (others => '0');
            elsif hanc_counter_en = '1' then
                if hanc_counter = HANC_TC then
                    hanc_counter <= (others => '0');
                else
                    hanc_counter <= hanc_counter + to_unsigned(1, hanc_counter'length);
                end if;
            end if;
        end if;
    end if;
end process;

process(clk)
begin
    if rising_edge(clk) then
        if ce = '1' then
            if rst = '1' then
                hanc_counter_save <= to_unsigned(63, hanc_counter_save'length);
            elsif hanc_counter_en = '0' then
                hanc_counter_save <= hanc_counter;
            end if;
        end if;
    end if;
end process;

--------------------------------------------------------------------------------
-- Detect first active video line
--
-- A delay is used to delay the capture of the line number of the first active
-- line several samples after the EAV in order to insure that the line number
-- on the ln input port has been updated with the new current line number.
--
process(clk)
begin
    if rising_edge(clk) then
        if ce = '1' then
            if rst = '1' then
                v_last <= '0';
            elsif eav_reg = '1' then
                v_last <= v_reg;
            end if;
        end if;
    end if;
end process;

fa <= (not v_reg) and v_last and eav_reg;

process(clk)
begin
    if rising_edge(clk) then
        if ce = '1' then
            fa_dly <= (fa_dly(FA_DLY_MSB-1 downto 0) & fa);
        end if;
    end if;
end process;

fa_dly_out <= fa_dly(FA_DLY_MSB - 2);

process(clk)
begin
    if rising_edge(clk) then
        if ce = '1' then
            if fa_dly_out = '1' then
                first_active_line <= ln;
            end if;
        end if;
    end if;
end process;
    
is_1080p <= '1' when 
    first_active_line = std_logic_vector(to_unsigned(42, first_active_line'length)) 
    else '0';

--------------------------------------------------------------------------------
-- Transport family code ROM
--
process(clk)
begin
    if rising_edge(clk) then
        if ce = '1' then
            rom_address(HCNT_MSB downto 0) <= std_logic_vector(hanc_counter_save);
            rom_address(HCNT_MSB+1) <= is_1080p;
            rom_address(HCNT_MSB+2) <= mode_3GA;
        end if;
    end if;
end process;

with rom_address select
    rom_out <= ('0' & RATE_30 & FAM_NTSC)      when X"14",  -- SD:      NTSC
               ('0' & RATE_25 & FAM_PAL)       when X"20",  -- SD:      PAL
               ('0' & RATE_30 & FAM_1920_1080) when X"18",  -- HD/3GB:  1080i60
               ('0' & RATE_25 & FAM_1920_1080) when X"17",  -- HD/3GB:  1080i50
               ('1' & RATE_30 & FAM_1920_1080) when X"58",  -- HD/3GB:  1080p30
               ('1' & RATE_25 & FAM_1920_1080) when X"57",  -- HD/3GB:  1080p25
               ('1' & RATE_24 & FAM_1920_1080) when X"47",  -- HD/3GB:  1080p24
               ('0' & RATE_24 & FAM_1920_1080) when X"07",  -- HD/3GB:  1080psF24
               ('1' & RATE_60 & FAM_1280_720)  when X"33",  -- HD:      720p60
               ('1' & RATE_50 & FAM_1280_720)  when X"03",  -- HD:      720p50
               ('1' & RATE_30 & FAM_1280_720)  when X"00",  -- HD:      720p30
               ('1' & RATE_25 & FAM_1280_720)  when X"1E",  -- HD:      720p25
               ('1' & RATE_24 & FAM_1280_720)  when X"06",  -- HD:      720p24
               ('1' & RATE_30 & FAM_2048_1080) when X"56",  -- HD/3GB:  2Kx1080p30
               ('1' & RATE_25 & FAM_2048_1080) when X"55",  -- HD/3GB:  2Kx1080p25
               ('1' & RATE_24 & FAM_2048_1080) when X"45",  -- HD/3GB:  2Kx1080p24
               ('0' & RATE_30 & FAM_2048_1080) when X"16",  -- HD/3GB:  2Kx1080psF30
               ('0' & RATE_25 & FAM_2048_1080) when X"15",  -- HD/3GB:  2Kx1080psF25
               ('0' & RATE_24 & FAM_2048_1080) when X"05",  -- HD/3GB:  2Kx1080psF24
               ('1' & RATE_60 & FAM_1920_1080) when X"D8",  -- 3GA:     1080p60
               ('1' & RATE_50 & FAM_1920_1080) when X"D7",  -- 3GA:     1080p50
               ('1' & RATE_60 & FAM_2048_1080) when X"D6",  -- 3GA:     2Kx1080p60
               ('1' & RATE_50 & FAM_2048_1080) when X"D5",  -- 3GA:     2Kx1080p50
               ('1' & RATE_48 & FAM_2048_1080) when X"C5",  -- 3GA:     2Kx1080p48
               ('0' & RATE_30 & FAM_1920_1080) when X"B4",  -- 3GA:     1080i60
               ('0' & RATE_25 & FAM_1920_1080) when X"B2",  -- 3GA:     1080i50
               ('1' & RATE_30 & FAM_1920_1080) when X"F4",  -- 3GA:     1080p30
               ('1' & RATE_25 & FAM_1920_1080) when X"F2",  -- 3GA:     1080p25
               ('1' & RATE_24 & FAM_1920_1080) when X"D2",  -- 3GA:     1080p24
               ('0' & RATE_24 & FAM_1920_1080) when X"92",  -- 3GA:     1080psF24
               ('1' & RATE_30 & FAM_2048_1080) when X"F0",  -- 3GA:     2Kx1080p30
               ('1' & RATE_25 & FAM_2048_1080) when X"EE",  -- 3GA:     2Kx1080p25
               ('1' & RATE_24 & FAM_2048_1080) when X"CE",  -- 3GA:     2Kx1080p24
               ('0' & RATE_30 & FAM_2048_1080) when X"B0",  -- 3GA:     2Kx1080psF30
               ('0' & RATE_25 & FAM_2048_1080) when X"AE",  -- 3GA:     2Kx1080psF25
               ('0' & RATE_24 & FAM_2048_1080) when X"8E",  -- 3GA:     2Kx1080psF24
               ('1' & RATE_60 & FAM_1280_720)  when X"AB",  -- 3GA:     720p60
               ('1' & RATE_50 & FAM_1280_720)  when X"8A",  -- 3GA:     720p50
               ('1' & RATE_30 & FAM_1280_720)  when X"84",  -- 3GA:     720p30
               ('1' & RATE_25 & FAM_1280_720)  when X"81",  -- 3GA:     720p25
               ('1' & RATE_24 & FAM_1280_720)  when X"90",  -- 3GA:     720p24
               ('0' & RATE_25 & FAM_ST295)     when X"0B",  -- HD:      ST 295
               ('0' & RATE_UNKNOWN & FAM_UNKNOWN) when others;

family <= rom_out(3 downto 0);
rate   <= rom_out(6 downto 4);
scan   <= rom_out(7);

process(clk)
begin
    if rising_edge(clk) then
        if ce = '1' then
            if rst = '1' then
                transport_family <= FAM_UNKNOWN;
            elsif ((family = FAM_PAL) or (family = FAM_NTSC)) and (mode_reg /= "01") then
                transport_family <= FAM_UNKNOWN;
            else
                transport_family <= family;
            end if;
        end if;
    end if;
end process;

rate_rom_address <= (rate & bit_rate_reg);

process(clk)
begin
    if rising_edge(clk) then
        if ce = '1' then
            if rst = '1' then
                transport_rate <= SMPTE_RATE_NONE;
            elsif (family = FAM_NTSC) then
                transport_rate <= SMPTE_RATE_30M;
            else 
                case (rate_rom_address) is
                    when "0000" => 
                        transport_rate <= SMPTE_RATE_24;
                    when "0001" => 
                        transport_rate <= SMPTE_RATE_24M;
                    when "0010" | "0011" => 
                        transport_rate <= SMPTE_RATE_25;
                    when "0100" => 
                        transport_rate <= SMPTE_RATE_30;
                    when "0101" => 
                        transport_rate <= SMPTE_RATE_30M;
                    when "0110" => 
                        transport_rate <= SMPTE_RATE_48;
                    when "0111" => 
                        transport_rate <= SMPTE_RATE_48M;
                    when "1000" | "1001" => 
                        transport_rate <= SMPTE_RATE_50;
                    when "1010" => 
                        transport_rate <= SMPTE_RATE_60;
                    when "1011" => 
                        transport_rate <= SMPTE_RATE_60M;
                    when others => 
                        transport_rate <= SMPTE_RATE_NONE;
                end case;
            end if;
        end if;
    end if;
end process;

process(clk)
begin
    if rising_edge(clk) then
        if ce = '1' then
            if rst = '1' then
                transport_scan <= '0';
            else
                transport_scan <= scan;
            end if;
        end if;
    end if;
end process;


--------------------------------------------------------------------------------
-- Transport locked detection
--
process(clk)
begin
    if rising_edge(clk) then
        if ce = '1' then
            if rst = '1' or mode_locked = '0' then 
                locked <= '0';
            elsif mode_locked = '1' and mode = "01" then
                if rate /= RATE_UNKNOWN and family /= FAM_UNKNOWN then
                    locked <= '1';
                else
                    locked <= '0';
                end if;
            elsif fa_dly(FA_DLY_MSB) = '1' then
                if rate /= RATE_UNKNOWN and family /= FAM_UNKNOWN then
                    locked <= '1';
                else
                    locked <= '0';
                end if;
            end if;
        end if;
    end if;
end process;

transport_locked <= locked;

end rtl;