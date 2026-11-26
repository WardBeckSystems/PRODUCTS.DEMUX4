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
-- This module examines the input video stream for TRS symbols and ancillary 
-- data packets. It does some decoding of the TRS symbols and ANC packets to 
-- generate a variety of outputs.
-- 
-- This input video stream is passed through a four register pipeline, delaying 
-- the video by four clock cycles. This allows the pipeline to contain the 
-- entire TRS symbol or the ancillary data flag plus DID word to allow them to 
-- be decoded before the video emerges from the module.
-- 
-- This module has the following inputs:
-- 
-- clk: clock input
-- 
-- ce: clock enable
-- 
-- rst: synchronous reset input
-- 
-- vid_in: input video stream port
-- 
-- This module generates the following outputs:
-- 
-- vid_out: This is the output video stream. It is identical to the input video
-- stream, but delayed by four clock cycles.
-- 
-- rx_trs: This output is asserted only when the first word of a TRS symbol is
-- present on vid_out.
-- 
-- rx_eav: This output is asserted only when the first word of an EAV symbol is
-- present on vid_out.
-- 
-- rx_sav: This output is asserted only when the first word of an SAV symbol is
-- present on vid_out.
-- 
-- rx_f: This is the field indicator bit F latched from the XYZ word of the last
-- received TRS symbol.
-- 
-- rx_v: This is the vertical blanking interval bit V latched from the XYZ word 
-- of the last received TRS symbol.
-- 
-- rx_h: This is the horizontal blanking interval bit H latched from the XYZ 
-- word of the last received TRS symbol.
-- 
-- rx_xyz: This output is asserted when the XYZ word of a TRS symbol is present
-- on vid_out.
-- 
-- rx_xyz_err: This output is asserted when the received XYZ word contains an
-- error. It is only asserted when the XYZ word appears on vid_out. This signal 
-- is only valid for the 4:2:2 video standards.
-- 
-- rx_xyz_err_4444: This output is asserted when the received XYZ word contains 
-- an error. It is only asserted when the XYZ word appears on vid_out. This 
-- signals is only valid for the 4:4:4:4 video standards.
-- 
-- rx_anc: This output is asserted when the first word of an ANC packet (the 
-- first word of the ancillary data flag) is present on vid_out.
-- 
-- rx_edh: This output is asserted when the first word of an EDH packet (the 
-- first word of the ancillary data flag) is present on vid_out.
--

library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;
use ieee.numeric_std.all;

entity trs_detect is
    port (
        clk:            in  std_logic;                     -- clock input
        ce:             in  std_logic;                     -- clock enable
        rst:            in  std_logic;                     -- sync reset input
        vid_in:         in  std_logic_vector(9 downto 0);  -- video input
        vid_out:        out std_logic_vector(9 downto 0);  -- delayed and clipped video output
        rx_trs:         out std_logic;                     -- asserted during first word of TRS symbol
        rx_eav:         out std_logic;                     -- asserted during first word of an EAV symbol
        rx_sav:         out std_logic;                     -- asserted during first word of an SAV symbol
        rx_f:           out std_logic;                     -- field bit from last received TRS symbol
        rx_v:           out std_logic;                     -- vertical blanking interval bit from last TRS symbol
        rx_h:           out std_logic;                     -- horizontal blanking interval bit from last TRS symbol
        rx_xyz:         out std_logic;                     -- asserted during TRS XYZ word
        rx_xyz_err:     out std_logic;                     -- XYZ error flag for non-4444 standards
        rx_xyz_err_4444:out std_logic;                     -- XYZ error flag for 4444 standards
        rx_anc:         out std_logic;                     -- asserted during first word of ADF
        rx_edh:         out std_logic                      -- asserted during first word of ADF if it is an EDH packet
    );
end trs_detect;

         
architecture rtl of trs_detect is

subtype video is std_logic_vector(9 downto 0);

-- internal signals
signal in_reg:               video              -- input register
    := (others => '0');
signal pipe1_vid:            video              -- first pipeline register
    := (others => '0');
signal pipe1_ones:           std_logic := '0';  -- asserted if pipe1_vid[9:2] is all 1s
signal pipe1_zeros:          std_logic := '0';  -- asserted if pipe1_vid[9:2] is all 0s
signal pipe2_vid:            video              -- second pipeline register
    := (others => '0');
signal pipe2_ones:           std_logic := '0';  -- asserted if pipe2_vid[9:2] is all 1s 
signal pipe2_zeros:          std_logic := '0';  -- asserted if pipe2_vid[9:2] is all 0s
signal out_reg_vid:          video              -- output register - video stream
    := (others => '0');
signal out_reg_anc:          std_logic := '0';  -- output register - rx_anc signal
signal out_reg_edh:          std_logic := '0';  -- output register - rx_edh signal
signal out_reg_trs:          std_logic := '0';  -- output register - rx_trs signal
signal out_reg_eav:          std_logic := '0';  -- output register - rx_eav signal
signal out_reg_sav:          std_logic := '0';  -- output register - rx_sav signal
signal out_reg_xyz:          std_logic := '0';  -- output register - rx_xyz signal
signal out_reg_xyz_err:      std_logic := '0';  -- output register - rx_xyz_err signal
signal out_reg_xyz_err_4444: std_logic := '0';  -- output register - rx_xyz_err_4444 signal
signal out_reg_f:            std_logic := '0';  -- output register - rx_f signal
signal out_reg_v:            std_logic := '0';  -- output register - rx_v signal
signal out_reg_h:            std_logic := '0';  -- output register - rx_h signal
signal xyz:                  std_logic;         -- XYZ detect input to out_reg
signal xyz_err:              std_logic;         -- XYZ error detect input to out_reg
signal xyz_err_4444:         std_logic;         -- XYZ 4444 error detect input to out_reg
signal anc:                  std_logic;         -- anc input to out_reg
signal trs:                  std_logic;         -- trs input to out_reg
signal eav:                  std_logic;         -- eav input to out_reg
signal sav:                  std_logic;         -- sav input to out_reg
signal edh_in:               std_logic;         -- asserted when in_reg = 0x1f4 (EDH DID)
signal all_ones_in:          std_logic;         -- asserted when in_reg is all ones
signal all_zeros_in:         std_logic;         -- asserted when in_reg is all zeros
signal f:                    std_logic;         -- internal version of rx_f
signal v:                    std_logic;         -- internal version of rx_v
signal h:                    std_logic;         -- internal version of rx_h
signal trs_delay:                               -- delay register used to assert xyz signal
    std_logic_vector(1 downto 0) := (others => '0');           

begin
    
    --
    -- in_reg
    --
    -- The input register loads the value on the vid_in port.
    --
    process(clk)
    begin
        if clk'event and clk = '1' then
            if ce = '1' then
                if rst = '1' then
                    in_reg <= (others => '0');
                else
                    in_reg <= vid_in;
                end if;
            end if;
        end if;
    end process;

    --
    -- all ones and all zeros detectors
    --
    -- This logic determines if the input video word is all ones or all zeros. 
    -- To provide compatibility with 8-bit video equipment, the LS two bits are
    -- ignored.  
    -- 
    all_ones_in  <= in_reg(9) and in_reg(8) and in_reg(7) and in_reg(6) and
                    in_reg(5) and in_reg(4) and in_reg(3) and in_reg(2);

    all_zeros_in <= not(in_reg(9) or in_reg(8) or in_reg(7) or in_reg(6) or
                        in_reg(5) or in_reg(4) or in_reg(3) or in_reg(2));


    --
    -- DID detector decoder
    --
    -- The edh_in signal is asserted if the in_reg contains a value of 0x1f4.
    -- This is the value of the DID word for an EDH packet. 
    --
    edh_in <= '1' when (vid_in = "0111110100") else '0';

    --
    -- pipe1
    --
    -- The pipe1 register holds the inut video and the outputs of the all zeros
    -- and all ones detectors.
    --
    process(clk)
    begin
        if clk'event and clk ='1' then
            if ce = '1' then
                if rst = '1' then
                    pipe1_vid   <= (others => '0');
                    pipe1_ones  <= '0';
                    pipe1_zeros <= '0';
                else    
                    pipe1_vid   <= in_reg;
                    pipe1_ones  <= all_ones_in;
                    pipe1_zeros <= all_zeros_in;
                end if;
            end if;
        end if; 
    end process;

    --
    -- pipe2_reg
    --
    -- The pipe2 register delays the contents of the pipe1 register for one more
    -- clock cycle.
    --
    process(clk)
    begin
        if clk'event and clk ='1' then
            if ce = '1' then
                if rst = '1' then
                    pipe2_vid   <= (others => '0');
                    pipe2_ones  <= '0';
                    pipe2_zeros <= '0';
                else    
                    pipe2_vid   <= pipe1_vid;
                    pipe2_ones  <= pipe1_ones;
                    pipe2_zeros <= pipe1_zeros;
                end if;
            end if;
        end if; 
    end process;

    --
    -- TRS & ANC detector
    --
    -- The trs signal when the sequence 3ff, 000, 000 is stored in the pipe2, 
    -- pipe1, and in_reg registers, respectively. The anc signal is asserted 
    -- when these same registers hold the sequence 000, 3ff, 3ff.
    --
    trs <= all_zeros_in and pipe1_zeros and pipe2_ones;
    anc <= all_ones_in and pipe1_ones and pipe2_zeros;
    eav <= trs and vid_in(6);
    sav <= trs and not vid_in(6);


    --
    -- f, v, and h flag generation
    --
    f <= vid_in(8) when (trs = '1') else out_reg_f;
    v <= vid_in(7) when (trs = '1') else out_reg_v;
    h <= vid_in(6) when (trs = '1') else out_reg_h;

    --
    -- XYZ and XYZ error logic
    --
    -- The xyz signal is asserted when the pipe2 register holds the XYZ word of 
    -- a TRS symbol. The xyz_err signal is asserted if an error is detected in 
    -- the format of the XYZ word stored in pipe2. This signal is not valid for 
    -- the 4444 component digital video formats. The xyz_err_4444 signal is 
    -- asserted for XYZ word format errors.
    --
    xyz <= trs_delay(1);

    xyz_err <= 
        xyz and 
        ((pipe2_vid(5) xor pipe2_vid(7) xor pipe2_vid(6)) or                   -- P3 = V ^ H
         (pipe2_vid(4) xor pipe2_vid(8) xor pipe2_vid(6)) or                   -- P2 = F ^ H
         (pipe2_vid(3) xor pipe2_vid(8) xor pipe2_vid(7)) or                   -- P1 = F ^ V
         (pipe2_vid(2) xor pipe2_vid(8) xor pipe2_vid(7) xor pipe2_vid(6)) or  -- P0 = F ^ V ^ H
         not pipe2_vid(9));

    xyz_err_4444 <= 
        xyz and
        ((pipe2_vid(4) xor pipe2_vid(8) xor pipe2_vid(7) xor pipe2_vid(6)) or  -- P4 = F ^ V ^ H
         (pipe2_vid(3) xor pipe2_vid(8) xor pipe2_vid(7) xor pipe2_vid(5)) or  -- P3 = F ^ V ^ S
         (pipe2_vid(2) xor pipe2_vid(7) xor pipe2_vid(6) xor pipe2_vid(5)) or  -- P2 = V ^ H ^ S
         (pipe2_vid(1) xor pipe2_vid(8) xor pipe2_vid(6) xor pipe2_vid(5)) or  -- P1 = F ^ H ^ S
         not pipe2_vid(9));

    --
    -- output reg
    --
    -- The output register holds the the output video data and various flags.
    -- 
    process(clk)
    begin
        if clk'event and clk ='1' then
            if ce = '1' then
                if rst = '1' then
                    out_reg_vid <= (others => '0');
                    out_reg_trs <= '0';
                    out_reg_eav <= '0';
                    out_reg_sav <= '0';
                    out_reg_anc <= '0';
                    out_reg_edh <= '0';
                    out_reg_xyz <= '0';
                    out_reg_xyz_err <= '0';
                    out_reg_xyz_err_4444 <= '0';
                    out_reg_f <= '0';
                    out_reg_v <= '0';
                    out_reg_h <= '0';
                else
                    out_reg_vid <= pipe2_vid;
                    out_reg_trs <= trs;
                    out_reg_eav <= eav;
                    out_reg_sav <= sav;
                    out_reg_anc <= anc;
                    out_reg_edh <= anc and edh_in;
                    out_reg_xyz <= xyz;
                    out_reg_xyz_err <= xyz_err;
                    out_reg_xyz_err_4444 <= xyz_err_4444;
                    out_reg_f <= f;
                    out_reg_v <= v;
                    out_reg_h <= h;
                end if;
            end if;
        end if; 
    end process;

    --
    -- trs_delay register
    --
    -- Used to assert the xyz signal when pipe2 contains the XYZ word of a TRS
    -- symbol.
    process(clk)
    begin
        if clk'event and clk = '1' then
            if ce = '1' then
                if rst = '1' then
                    trs_delay <= (others => '0');
                else    
                    trs_delay <= (trs_delay(0) & out_reg_trs);
                end if;
            end if;
        end if;
    end process;

    --
    -- assign the outputs
    --
    vid_out <= out_reg_vid;
    rx_trs <= out_reg_trs;
    rx_eav <= out_reg_eav;
    rx_sav <= out_reg_sav;
    rx_anc <= out_reg_anc;
    rx_xyz <= out_reg_xyz;
    rx_xyz_err <= out_reg_xyz_err;
    rx_xyz_err_4444 <= out_reg_xyz_err_4444;
    rx_edh <= out_reg_edh;
    rx_f <= out_reg_f;
    rx_v <= out_reg_v;
    rx_h <= out_reg_h;
            
end rtl;