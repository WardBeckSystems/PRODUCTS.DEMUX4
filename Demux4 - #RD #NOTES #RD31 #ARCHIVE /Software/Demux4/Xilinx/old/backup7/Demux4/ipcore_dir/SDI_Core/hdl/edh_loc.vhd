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
-- This module examines the vcnt and hcnt values to determine when it is time 
-- for an EDH packet to appear in the video stream. The signal edh_next is 
-- asserted during the sample before the first location of the first ADF word of
-- the EDH packet.
-- 
-- The output of this module is used to determine if EDH packets are missing 
-- from the input video stream and to determine when to insert EDH packets into
-- the output video stream.
--
-------------------------------------------------------------------------------- 

library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;
use ieee.numeric_std.all;

use work.anc_edh_pkg.all;

entity edh_loc is
    port (
        clk:            in  std_logic;          -- clock input
        ce:             in  std_logic;          -- clock enable
        rst:            in  std_logic;          -- sync reset input
        f:              in  std_logic;          -- field bit
        vcnt:           in  vpos_type;          -- vertical line count
        hcnt:           in  hpos_type;          -- horizontal position
        std:            in  vidstd_type;        -- video standards
        edh_next:       out std_logic := '0');  -- EDH packet should begin on next sample
end;

architecture rtl of edh_loc is
        
-------------------------------------------------------------------------------
-- Signal definitions
--
signal ntsc:            std_logic;      -- 1 = NTSC, 0 = PAL
signal edh_line_num:    vpos_type;      -- EDH occurs on this line number
signal edh_line:        std_logic;      -- asserted when vcnt == edh_line_num
signal edh_hcnt:        hpos_type;      -- EDH begins sample after this value
signal edh_next_d:      std_logic;      -- asserted when next sample begins EDH

begin
    --
    -- EDH vertical position detector
    -- 
    -- The following code determines when the current video line number (vcnt)
    -- matches the line where the next EDH packet location occurs. The line 
    -- numbers for the EDH packets are different for NTSC and PAL video 
    -- standards. Also, there is one EDH per field, so the field bit (f) is used
    -- to determine the line number of the next EDH packet.
    --
    ntsc <= '1' when (std = NTSC_422) or (std = NTSC_INVALID) or
                     (std = NTSC_422_WIDE) or (std = NTSC_4444) else
            '0';

    process(ntsc, f)
    begin
        if ntsc = '1' then
            if f = '0' then
                edh_line_num <= NTSC_FLD2_EDH_LINE;
            else
                edh_line_num <= NTSC_FLD1_EDH_LINE;
            end if;
        else
            if f = '0' then
                edh_line_num <= PAL_FLD2_EDH_LINE;
            else
                edh_line_num <= PAL_FLD1_EDH_LINE;
            end if;
        end if;
    end process;
                
    edh_line <= '1' when vcnt = edh_line_num else '0';

    --
    -- EDH horizontal position detector
    --
    -- This code matches the current horizontal count (hcnt) with the word count
    -- of the next EDH location. The location of the EDH packet is immediately 
    -- before the SAV. edh_next_d is asserted when both the vcnt and hcnt match
    -- the EDH packet location (actually two words before the start of the EDH).
    --
    process(std)
    begin
        case std is
            when NTSC_422       => edh_hcnt <= EDH_NTSC_422 - 2;
            when NTSC_422_WIDE  => edh_hcnt <= EDH_NTSC_422_WIDE - 2;
            when NTSC_4444      => edh_hcnt <= EDH_NTSC_4444 - 2;
            when PAL_422        => edh_hcnt <= EDH_PAL_422 - 2;
            when PAL_422_WIDE   => edh_hcnt <= EDH_PAL_422_WIDE - 2;
            when PAL_4444       => edh_hcnt <= EDH_PAL_4444 - 2;
            when others         => edh_hcnt <= EDH_NTSC_422 - 2;
        end case;
    end process;

    process(edh_line, edh_hcnt, hcnt)
    begin
        if edh_line = '1' and edh_hcnt = hcnt then
            edh_next_d <= '1';
        else
            edh_next_d <= '0';
        end if;
    end process;

    --
    -- output register
    --
    process(clk)
    begin
        if clk'event and clk = '1' then
            if ce = '1' then
                if rst = '1' then
                    edh_next <= '0';
                else
                    edh_next <= edh_next_d;
                end if;
            end if;
        end if;
    end process;

end rtl;