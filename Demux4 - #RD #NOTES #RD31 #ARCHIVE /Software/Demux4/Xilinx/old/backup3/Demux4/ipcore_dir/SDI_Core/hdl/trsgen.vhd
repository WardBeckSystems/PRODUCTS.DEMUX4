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
--------------------------------------------------------------------------------
-- Module Description:
-- 
-- This module generates the EAV and SAV timing signals required at the input of 
-- the SDI transmitter module.
--------------------------------------------------------------------------------

library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;
use ieee.numeric_std.all;

entity trsgen is
    port (
        clk :       in  std_logic;                      -- clock
        ce :        in  std_logic;                      -- clock enable
        din_rdy :   in  std_logic;                      -- data ready
        video :     in  std_logic_vector(9 downto 0);   -- video input
        eav :       out std_logic;                      -- 1 during XYZ word of EAV
        sav :       out std_logic);                     -- 1 during XYZ word of SAV
end trsgen;

architecture rtl of trsgen is

signal ones_in :    std_logic;
signal ones_reg :   std_logic_vector(1 downto 0) := (others => '0');
signal zeros_reg :  std_logic := '0';
signal zeros_in :   std_logic;
signal trs :        std_logic := '0';

begin

    ones_in <= '1' when video = (video'range => '1') else '0';

    process(clk)
    begin
        if rising_edge(clk) then
            if ce = '1' and din_rdy = '1' then
                ones_reg <= (ones_reg(0) & ones_in);
            end if;
        end if;
    end process;

    zeros_in <= '1' when video = (video'range => '0') else '0';


    process(clk)
    begin
        if rising_edge(clk) then
            if ce = '1' and din_rdy = '1' then
                zeros_reg <= zeros_in;
            end if;
        end if;
    end process;

    process(clk)
    begin
        if rising_edge(clk) then
            if ce = '1' and din_rdy = '1'then
                trs <= ones_reg(1) and zeros_reg and zeros_in;
            end if;
        end if;
    end process;

    eav <= trs and video(6);
    sav <= trs and not video(6);

end rtl;