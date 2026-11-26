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
-- This module captures the SMPTE 352M video payload ID packet. The payload
-- output port is only updated when the packet does not have a checksum error. 
-- The vpid_valid output is asserted as long at least one valid packet has 
-- been detected in the last VPID_TIMEOUT_VBLANKS vertical blanking intervals.
--
--------------------------------------------------------------------------------

library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;
use ieee.numeric_std.all;

--library unisim; 
--use unisim.vcomponents.all; 

use work.hdsdi_pkg.all;

entity SMPTE352_vpid_capture is
    generic (
        VPID_TIMEOUT_VBLANKS:   integer := 4);
    port (
        clk:        in  std_logic;                                          -- clock input
        ce:         in  std_logic;                                          -- clock enable
        rst:        in  std_logic;                                          -- sync reset input
        sav:        in  std_logic;                                          -- asserted on XYZ word of SAV
        vid_in:     in  xavb_10b_vcomp_type;                                -- video data input
        payload:    out std_logic_vector(31 downto 0) := (others => '0');   -- (byte4 & byte3 & byte2 & byte1)
        valid:      out std_logic := '0');                                  -- 1 when payload is valid
end SMPTE352_vpid_capture;

architecture rtl of SMPTE352_vpid_capture is

type STATE_TYPE is (STATE_START, STATE_ADF2, STATE_ADF3, STATE_DID, STATE_SDID, 
                    STATE_DC, STATE_UDW0, STATE_UDW1, STATE_UDW2, STATE_UDW3, STATE_CS);

type MUXSEL_TYPE is (MUX_SEL_000, MUX_SEL_3FF, MUX_SEL_DID, MUX_SEL_SDID, MUX_SEL_DC, MUX_SEL_CS);

constant SR_MSB :       integer     := VPID_TIMEOUT_VBLANKS - 1;

signal current_state :      STATE_TYPE := STATE_START;
signal next_state :         STATE_TYPE;
signal checksum :           std_logic_vector(8 downto 0) := "000000000";
signal old_v :              std_logic := '0';
signal v :                  std_logic := '0';
signal v_fall :             std_logic;
signal v_rise :             std_logic;
signal packet_rx :          std_logic := '0';
signal packet_det :         std_logic_vector(SR_MSB downto 0) := (others => '0');
signal byte1 :              std_logic_vector(7 downto 0) := "00000000";
signal byte2 :              std_logic_vector(7 downto 0) := "00000000";
signal byte3 :              std_logic_vector(7 downto 0) := "00000000";
signal byte4 :              std_logic_vector(7 downto 0) := "00000000";
signal ld_byte1 :           std_logic;
signal ld_byte2 :           std_logic;
signal ld_byte3 :           std_logic;
signal ld_byte4 :           std_logic;
signal ld_cs_err :          std_logic;
signal clr_cs :             std_logic;
signal cmp_mux_sel :        MUXSEL_TYPE;
signal cmp_mux :            std_logic_vector(9 downto 0);
signal cmp_equal :          std_logic;
signal packet_ok :          std_logic;
signal valid_d :            std_logic;

begin

    --
    -- FSM: current_state register
    --
    -- This code implements the current state register. 
    --
    process(clk)
    begin
        if rising_edge(clk) then
            if ce = '1' then
                if rst = '1' then
                    current_state <= STATE_START;
                else    
                    current_state <= next_state;
                end if;
            end if;
        end if;
    end process;

    --
    -- FSM: next_state logic
    --
    -- This case statement generates the next_state value for the FSM based on
    -- the current_state and the various FSM inputs.
    --
    process(current_state, cmp_equal)
    begin
        case current_state is
        
            when STATE_START => 
                if cmp_equal = '1' then
                    next_state <= STATE_ADF2;
                else
                    next_state <= STATE_START;
                end if;

            when STATE_ADF2 => 
                if cmp_equal = '1' then
                    next_state <= STATE_ADF3;
                else
                    next_state <= STATE_START;
                end if;

            when STATE_ADF3 => 
                if cmp_equal = '1' then
                    next_state <= STATE_DID;
                else
                    next_state <= STATE_START;
                end if;

            when STATE_DID => 
                if cmp_equal = '1' then
                    next_state <= STATE_SDID;
                else
                    next_state <= STATE_START;
                end if;
        
            when STATE_SDID => 
                if cmp_equal = '1' then
                    next_state <= STATE_DC;
                else
                    next_state <= STATE_START;
                end if;

            when STATE_DC => 
                if cmp_equal = '1' then
                    next_state <= STATE_UDW0;
                else
                    next_state <= STATE_START;
                end if;

            when STATE_UDW0 => 
                next_state <= STATE_UDW1;

            when STATE_UDW1 => 
                next_state <= STATE_UDW2;

            when STATE_UDW2 => 
                next_state <= STATE_UDW3;

            when STATE_UDW3 => 
                next_state <= STATE_CS;

            when STATE_CS => 
                next_state <= STATE_START;

            when others => 
                next_state <= STATE_START;

        end case;
    end process;
            
    --
    -- FSM: outputs
    --
    -- This block decodes the current state to generate the various outputs of the
    -- FSM.
    --
    process(current_state)
    begin
        ld_byte1        <= '0';
        ld_byte2        <= '0';
        ld_byte3        <= '0';
        ld_byte4        <= '0';
        ld_cs_err       <= '0';
        clr_cs          <= '0';
        cmp_mux_sel     <= MUX_SEL_000;

        case current_state is
            
            when STATE_START => clr_cs <= '1';
            
            when STATE_ADF2 =>
                cmp_mux_sel <= MUX_SEL_3FF;
                clr_cs <= '1';

            when STATE_ADF3 => 
                cmp_mux_sel <= MUX_SEL_3FF;
                clr_cs <= '1';

            when STATE_DID  => cmp_mux_sel <= MUX_SEL_DID;
            
            when STATE_SDID => cmp_mux_sel <= MUX_SEL_SDID;
            
            when STATE_DC =>   cmp_mux_sel <= MUX_SEL_DC;
            
            when STATE_UDW0 => ld_byte1 <= '1';
            
            when STATE_UDW1 => ld_byte2 <= '1';
            
            when STATE_UDW2 => ld_byte3 <= '1';
            
            when STATE_UDW3 => ld_byte4 <= '1';
            
            when STATE_CS => 
                cmp_mux_sel <= MUX_SEL_CS;
                ld_cs_err <= '1';  
        
            when others =>
        end case;
    end process;

    --
    -- Comparator
    --
    -- Compares the expected value of each word, except the user data words, to the
    -- received value.
    --
    process(cmp_mux_sel, checksum)
    begin
        case cmp_mux_sel is
            when MUX_SEL_000  => cmp_mux <= "0000000000";
            when MUX_SEL_3FF  => cmp_mux <= "1111111111";
            when MUX_SEL_DID  => cmp_mux <= "1001000001";   -- 241
            when MUX_SEL_SDID => cmp_mux <= "0100000001";   -- 101
            when MUX_SEL_DC   => cmp_mux <= "0100000100";   -- 104
            when MUX_SEL_CS   => cmp_mux <= (not checksum(8) & checksum);
            when others       => cmp_mux <= "0000000000";
        end case;
    end process;

    cmp_equal <= '1' when cmp_mux = vid_in else '0';

    --
    -- User data word registers
    --
    process(clk)
    begin
        if rising_edge(clk) then
            if ce = '1' and ld_byte1 = '1' then
                byte1 <= vid_in(7 downto 0);
            end if;
        end if;
    end process;

    process(clk)
    begin
        if rising_edge(clk) then
            if ce = '1' and ld_byte2 = '1' then
                byte2 <= vid_in(7 downto 0);
            end if;
        end if;
    end process;

    process(clk)
    begin
        if rising_edge(clk) then
            if ce = '1' and ld_byte3 = '1' then
                byte3 <= vid_in(7 downto 0);
            end if;
        end if;
    end process;

    process(clk)
    begin
        if rising_edge(clk) then
            if ce = '1' and ld_byte4 = '1' then
                byte4 <= vid_in(7 downto 0);
            end if;
        end if;
    end process;

    --
    -- Checksum generation and error flag
    --
    process(clk)
    begin
        if rising_edge(clk) then
            if ce = '1' then
                if clr_cs = '1' then
                    checksum <= (others => '0');
                else
                    checksum <= std_logic_vector(unsigned(checksum) + unsigned(vid_in(8 downto 0)));
                end if;
            end if;
        end if;
    end process;

    process(clk)
    begin
        if rising_edge(clk) then
            if ce = '1' then
                packet_ok <= ld_cs_err and cmp_equal;
            end if;
        end if;
    end process;

    --
    -- Packet valid signal generation
    --
    -- The valid output is updated immediatly if a packet is received. Once a
    -- packet has been detected in any of the last VPID_TIMEOUT_VBLANKS blanking 
    -- intervals, the valid output will be asserted.
    --
    process(clk)
    begin
        if rising_edge(clk) then
            if ce = '1' and sav = '1' then
                v <= vid_in(7);
                old_v <= v;
            end if;
        end if;
    end process;

    v_fall <= old_v and not v;
    v_rise <= not old_v and v;

    process(clk)
    begin
        if rising_edge(clk) then
            if ce = '1' then
                if packet_ok = '1' then
                    packet_rx <= '1';
                elsif v_rise = '1' then
                    packet_rx <= '0';
                end if;
            end if;
        end if;
    end process;

    process(clk)
    begin
        if rising_edge(clk) then
            if ce = '1' and v_fall = '1' then
                    packet_det <= (packet_det(SR_MSB - 1 downto 0) & packet_rx);
            end if;
        end if;
    end process;

    process(clk)
    begin
        if rising_edge(clk) then
            if ce = '1' then
                valid <= valid_d;
            end if;
        end if;
    end process;

    valid_d <= '1' when (packet_rx = '1') or 
                        (packet_det /= (packet_det'range => '0')) else '0';
             
    --
    -- Output registers
    --
    -- The payload register is loaded from the captured bytes at the same time that
    -- packet_rx is set -- when packet_ok is asserted.
    --
    process(clk)
    begin
        if rising_edge(clk) then
            if ce = '1' and packet_ok = '1' then
                payload <= (byte4 & byte3 & byte2 & byte1);
            end if;
        end if;
    end process;

end rtl;
