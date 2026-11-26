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
-- This module is the top-level module of the multi-rate HD/SD-SDI encoder. For
-- HD-SDI this module encodes 20 bits of data, 10 bits of chroma (C) and 10 bits
-- of luma (Y), per clock cycle. For SD-SDI, 10 bits are encoded per clock 
-- cycle.
-- 
-- This module instantiates the smpte_encoder module twice, with one module 
-- encoding the C data and the other the Y data. The two modules are cross 
-- connected so that the results from one encoder affects the encoding of the 
-- bits in the other encoder, as required by the HD-SDI encoding scheme. When 
-- encoding SD-SDI, only the Y channel SMPTE encoder is used
-- 
-- The q output is a 20-bit encoded value. Note that this value must be bit-
-- swapped before it can be connected to the 20-bit input of the RocketIO 
-- transmitter. For SD-SDI, only the LS 10-bits of the output are valid.
-- 
-- Note that this module does not make multiple copies of each encoded bit for
-- SD-SDI as required to run the RocketIO MGT in oversampled mode for the slow
-- SD-SDI bit rates. This bit replication must be done externally to this 
-- module.
-- 
--------------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;
use ieee.numeric_std.all;

use work.hdsdi_pkg.all;

entity multi_sdi_encoder is
    port (
        clk:        in  std_logic;      -- word rate clock (74.25 MHz)
        ce:         in  std_logic;      -- clock enable \
        hd_sd:      in  std_logic;      -- 0 = HD, 1 = SD
        nrzi:       in  std_logic;      -- 1 enables NRZ-to-NRZI conversion
        scram:      in  std_logic;      -- 1 enables SDI scrambler
        c:          in  hd_video_type;  -- C channel input data port
        y:          in  hd_video_type;  -- Y channel input data port
        q:          out hd_vid20_type); -- output data port
end multi_sdi_encoder;

architecture rtl of multi_sdi_encoder is

-- Internal signal definitions
signal c_in_reg :       hd_video_type := (others => '0');  
                                        -- C channel input register
signal y_in_reg :       hd_video_type := (others => '0');  
                                        -- Y channel input register
signal c_i_scram :                      -- C channel intermediate scrambled data
                        std_logic_vector(8 downto 0);
signal y_i_scram_q:                     -- Y channel intermediate scrambled data
                        std_logic_vector(8 downto 0);
signal c_i_nrzi:        std_logic;      -- C channel intermediate nrzi data
signal c_out :          hd_video_type;  -- output of C scrambler
signal y_out :          hd_video_type;  -- output of Y scrambler
signal y_p_scram_mux :                  -- p_scram input MUX for Y encoder
                        std_logic_vector(8 downto 0);
signal y_p_nrzi_mux :   std_logic;      -- p_nrzi input MUX for Y encoder
signal hd_ce :          std_logic;      -- clock enable for C channel, negated during SD
 
begin

    hd_ce <= not hd_sd and ce;

    --
    -- Instantiate encoder modules for C and Y channels
    --
    C_scram : entity work.smpte_encoder
        port map (
            clk         => clk,
            ce          => hd_ce,
            nrzi        => nrzi,
            scram       => scram,
            d           => c_in_reg,
            p_scram     => y_i_scram_q,
            p_nrzi      => y_out(9),
            q           => c_out,
            i_scram     => c_i_scram,
            i_scram_q   => open,
            i_nrzi      => c_i_nrzi);

    Y_scram : entity work.smpte_encoder
        port map (
            clk         => clk,
            ce          => ce,
            nrzi        => nrzi,
            scram       => scram,
            d           => y_in_reg,
            p_scram     => y_p_scram_mux,
            p_nrzi      => y_p_nrzi_mux,
            q           => y_out,
            i_scram     => open,
            i_scram_q   => y_i_scram_q,
            i_nrzi      => open);

    --
    -- These MUXes control whether the two smpte_scrambler modules are configured
    -- for HD-SDI or SD-SDI. In HD-SDI, the C and Y channel scramblers are
    -- cross connected to encode a 20-bit word every clock cycle. In SD-SDI mode,
    -- only the Y channel scrambler is used and it's output is feedback to its
    -- inputs to allow the sequential scrambling of the data 10-bits at a time.
    --
    y_p_scram_mux <= y_i_scram_q when hd_sd = '1' else c_i_scram;
    y_p_nrzi_mux <= y_out(9) when hd_sd = '1' else c_i_nrzi;

    --
    -- Input registers
    --
    process(clk)
    begin
        if clk'event and clk = '1' then
            if ce = '1' then
                y_in_reg <= y;
            end if;
        end if;
    end process;

    process(clk)
    begin
        if clk'event and clk = '1' then
            if ce = '1' and hd_sd = '0'then
                c_in_reg <= c;
            end if;
        end if;
    end process;
    
    --
    -- Output assignment
    --
    q <= (y_out & c_out);

end rtl;