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
-- This module keeps a running count of the number of video fields that contain
-- an EDH error. By default, the counter is a 24-bit counter, but the counter
-- width can be modified by changing the ERRFLD_WIDTH constant.
-- 
-- A 16-bit wide error flag input vector, flags, allows up to sixteen different 
-- error flags to be monitored by the error counter. Each of the 16 error flags
-- has an associated flag_enable signal. If a flag_enable signal is low, the
-- corresponding error flag is ignored by the counter. If any enabled error flag
-- is asserted at the next EDH packet (edh_next asserted), the error counter is
-- incremented. There is no latching mechanism on the error flags -- they must
-- remain asserted until edh_next is asserted in order to increment the counter.
-- 
-- The error counter will saturate and will not roll over when it reaches the
-- maximum count. The counter is cleared on reset and when clr_errcnt is 
-- asserted.
-- 
-- A count enable input, count_en, is also provided to enable and disable the
-- error counter. This can be used to disable the counter when the video decoder
-- is not synchronized to the video stream. 
--
-------------------------------------------------------------------------------- 

library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;
use ieee.numeric_std.all;

use work.anc_edh_pkg.all;

entity edh_errcnt is
    generic (
        COUNTER_WIDTH:  integer := 24);
    port (
        -- inputs
        clk:            in    std_logic;                                    -- clock input
        ce:             in    std_logic;                                    -- clock enable
        rst:            in    std_logic;                                    -- sync reset input
        clr_errcnt:     in    std_logic;                                    -- clears the error counter
        count_en:       in    std_logic;                                    -- enables error counter when high
        flag_enables:   in    edh_allflg_type;                              -- specifies which flags increment counter
        flags:          in    edh_allflg_type;                              -- error flag inputs
        edh_next:       in    std_logic;                                    -- counter increment on edh_next asserted
        errcnt:         out   std_logic_vector(COUNTER_WIDTH-1 downto 0));  -- errored field counter
end;

architecture rtl of edh_errcnt is
         
subtype edh_errcnt_type is unsigned(COUNTER_WIDTH-1 downto 0);

constant EDH_ERRCNT_TC : edh_errcnt_Type := (others => '0');

-------------------------------------------------------------------------------
-- Signal definitions
--
signal enabled_flags:   edh_allflg_type;                    -- error flags after ANDing with enables
signal err_in_field:    std_logic;                          -- OR of all enabled error flags
signal errcnt_tc:       std_logic;                          -- asserted when errcnt reaches terminal count
signal next_count:      edh_errcnt_type;                    -- current error count + 1
signal cntr:            edh_errcnt_type := (others => '0'); -- actual error counter

begin
    --
    -- flag enabling logic
    --
    enabled_flags <= flags and flag_enables;
    err_in_field <= '0' when (enabled_flags = EDH_ALL_FLAGS_LOW) 
                    else '1';

    --
    -- error counter
    --
    next_count <= cntr + to_unsigned(1, cntr'length);
    errcnt_tc <= '1' when (next_count = EDH_ERRCNT_TC) else '0';
        
    process(clk)
    begin
        if clk'event and clk = '1' then
            if ce = '1' then
                if rst = '1' or clr_errcnt = '1' then
                    cntr <= (others => '0');
                elsif edh_next = '1' and errcnt_tc = '0' and err_in_field = '1' and count_en = '1' then
                    cntr <= next_count;
                end if;
            end if;
        end if;
    end process;
            
    --
    -- output assignment
    --
    errcnt <= std_logic_vector(cntr);
             
end rtl;
