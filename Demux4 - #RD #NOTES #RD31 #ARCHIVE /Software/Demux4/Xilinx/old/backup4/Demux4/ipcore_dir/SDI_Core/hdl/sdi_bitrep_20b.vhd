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
-- Description of module:
-- 
-- This module performs the bit replication of the incoming data, 11 times and 
-- sends out 20 bits on every clock cycle. This module requires an alternating
-- cadence of 5/6/5/6 on the clock enable (ce) input. The state machine 
-- automatically aligns itself regardless of whether the first step of the 
-- cadence is 5 or 6 when it starts up. If the 5/6/5/6 cadence gets out of step,
-- the state machine will realign itself and will also assert the align_err
-- output for one clock cycle.
--------------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;
use ieee.numeric_std.all;

entity sdi_bitrep_20b is
    port (
        clk:        in  std_logic;                                       -- clock input
        rst:        in  std_logic;                                       -- sync reset
        ce:         in  std_logic;                                       -- clock enable
        d:          in  std_logic_vector(9 downto 0);                    -- input data 
        q:          out std_logic_vector(19 downto 0) := (others => '0');-- output data 
        align_err:  out std_logic := '0'                                 -- 1 on ce cadence error
    );
end sdi_bitrep_20b;

architecture rtl of sdi_bitrep_20b is

function rep (n: natural; v: std_logic) return std_logic_vector is
    variable result: std_logic_vector(0 to n-1);
begin
    for i in 0 to n-1 loop
        result(i) := v;
    end loop;
    return result;
end;

attribute fsm_encoding : string;
 
type STATE is (s0, s1, s2, s3, s4, s5, s6, s7, s8, s9, s10, s5X, START);

----------------------------------------------------------------------
-- Signal definitions
--

signal current_state :  STATE := START;

signal next_state:      STATE;
signal in_reg :         std_logic_vector(9 downto 0) := (others => '0');
signal d_reg :          std_logic_vector(9 downto 0) := (others => '0');
signal b9_save :        std_logic := '0';
signal ce_dly :         std_logic := '0';
signal q_int :          std_logic_vector(19 downto 0);

signal d0 :             std_logic_vector(19 downto 0);
signal d1 :             std_logic_vector(19 downto 0);
signal d2 :             std_logic_vector(19 downto 0);
signal d3 :             std_logic_vector(19 downto 0);
signal d4 :             std_logic_vector(19 downto 0);
signal d5 :             std_logic_vector(19 downto 0);
signal d6 :             std_logic_vector(19 downto 0);
signal d7 :             std_logic_vector(19 downto 0);
signal d8 :             std_logic_vector(19 downto 0);
signal d9 :             std_logic_vector(19 downto 0);
signal d10 :            std_logic_vector(19 downto 0);
signal d11 :            std_logic_vector(19 downto 0);

signal mux_sel :        std_logic_vector(3 downto 0);

begin

--
-- Input registers
--
process(clk)
begin
    if rising_edge(clk) then
        if ce = '1' then
            in_reg <= d;
        end if;
    end if;
end process;

process(clk)
begin
    if rising_edge(clk) then
        ce_dly <= ce;
    end if;
end process;        
    
process(clk)
begin
    if rising_edge(clk) then
        if ce_dly = '1' then
            d_reg <= in_reg;
        end if;
    end if;
end process;

process(clk)
begin
    if rising_edge(clk) then
        if ce_dly = '1' then
            b9_save <= d_reg(9);
        end if;
    end if;
end process;

--
-- FSM: current_state register
--
-- This code implements the current state register. It loads with the S0
-- state on reset and the next_state value with each rising clock edge.
--
process(clk)
begin
    if rising_edge(clk) then
        if rst = '1' then
            current_state <= START;
        else
            current_state <= next_state;
        end if;
    end if;
end process;


-- FSM: next_state logic
--
-- This case statement generates the next_state value for the FSM based on
-- the current_state and the various FSM inputs.
--        
process(current_state, ce_dly)
begin
    case current_state is
        when START =>   if ce_dly = '1' then
                            next_state <= s0;
                        else
                            next_state <= START;
                        end if;

        when s0 =>      next_state <= s1;

        when s1 =>      next_state <= s2;

        when s2 =>      next_state <= s3;

        when s3 =>      next_state <= s4;

        when s4 =>      if ce_dly = '1' then
                            next_state <= s5;
                        else
                            next_state <= s5X;
                        end if;

        when s5 =>      next_state <= s6;

        when s5X =>     next_state <= s6;

        when s6 =>      next_state <= s7;

        when s7 =>      next_state <= s8;

        when s8 =>      next_state <= s9;

        when s9 =>      next_state <= s10;

        when s10 =>     if ce_dly = '1' then
                            next_state <= s0;
                        else
                            next_state <= START;
                        end if;

        when others =>  next_state <= START;
    end case;
end process;

--
-- Output mux
--
-- Use the current state encoding to select the output bits.
--
with current_state select
    mux_sel <=  X"0" when s0,
                X"1" when s1,
                X"2" when s2,
                X"3" when s3,
                X"4" when s4,
                X"5" when s5,
                X"6" when s6,
                X"7" when s7,
                X"8" when s8,
                X"9" when s9,
                X"A" when s10,
                X"B" when s5x,
                X"0" when others;

d0  <= (rep(9, d_reg(1))  & rep(11, d_reg(0)));
d1  <= (rep(7, d_reg(3))  & rep(11, d_reg(2)) & rep(2, d_reg(1)));
d2  <= (rep(5, d_reg(5))  & rep(11, d_reg(4)) & rep(4, d_reg(3)));
d3  <= (rep(3, d_reg(7))  & rep(11, d_reg(6)) & rep(6, d_reg(5)));
d4  <= (       d_reg(9)   & rep(11, d_reg(8)) & rep(8, d_reg(7)));
d5  <= (rep(10,d_reg(0))  & rep(10, b9_save));
d6  <= (rep(8, d_reg(2))  & rep(11, d_reg(1)) &           d_reg(0));
d7  <= (rep(6, d_reg(4))  & rep(11, d_reg(3)) & rep(3, d_reg(2)));
d8  <= (rep(4, d_reg(6))  & rep(11, d_reg(5)) & rep(5, d_reg(4)));
d9  <= (rep(2, d_reg(8))  & rep(11, d_reg(7)) & rep(7, d_reg(6)));
d10 <= (rep(11,d_reg(9))  & rep(9,  d_reg(8)));
d11 <= (rep(10,in_reg(0)) & rep(10, d_reg(9)));

OUTMUX : entity work.mux12_wide
generic map (
    WIDTH   => 20)
port map (
    d0      => d0,
    d1      => d1,
    d2      => d2,
    d3      => d3,
    d4      => d4,
    d5      => d5,
    d6      => d6,
    d7      => d7,
    d8      => d8,
    d9      => d9,
    d10     => d10,
    d11     => d11,
    sel     => mux_sel,
    y       => q_int);

process(clk)
begin
    if rising_edge(clk) then
        q <= q_int;
    end if;
end process;
    
process(clk)
begin
    if rising_edge(clk) then
        if (current_state = s10 or current_state = s5X) and ce_dly = '0' then
            align_err <= '1';
        else
            align_err <= '0';
        end if;
    end if;
end process;        

end rtl;