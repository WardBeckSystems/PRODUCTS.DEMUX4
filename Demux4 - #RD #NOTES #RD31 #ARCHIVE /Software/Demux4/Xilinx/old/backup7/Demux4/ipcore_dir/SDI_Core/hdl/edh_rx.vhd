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
-- This module processes a received EDH packet. It examines the vcnt and hcnt
-- values from the video flywheel to determine when an EDH packet should occur. 
-- If there is no EDH packet then, the missing EDH packet flag is asserted. If 
-- an EDH packet occurs somewhere other than where it is expected, the misplaced
-- EDH packet flag is asserted.
-- 
-- When an EDH packet at the expected location if found, it is checked to make
-- sure all the words of the packet are correct, that the parity of the payload
-- data words are correct, and that the checksum for the packet is correct.
-- 
-- The active picture and full field CRCs and flags are extracted and stored in
-- registers.
--
-------------------------------------------------------------------------------- 

library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;
use ieee.numeric_std.all;

use work.anc_edh_pkg.all;

entity edh_rx is
    port (
        clk:            in  std_logic;          -- clock input
        ce:             in  std_logic;          -- clock enable
        rst:            in  std_logic;          -- sync reset input
        rx_edh_next:    in  std_logic;          -- indicates the next word is the first word of a received EDH packet
        vid_in:         in  video_type;         -- video data
        edh_next:       in  std_logic;          -- EDH packet begins on next sample
        reg_flags:      in  std_logic;          -- 1 = register flag words, 0 = feed vid_in through
        ap_crc_valid:   out std_logic := '0';   -- valid bit for active picture CRC
        ap_crc:         out crc16_type;         -- active picture CRC
        ff_crc_valid:   out std_logic := '0';   -- valid bit for full field CRC
        ff_crc:         out crc16_type;         -- full field CRC
        edh_missing:    out std_logic := '0';   -- asserted when last expected EDH packet was missing
        edh_parity_err: out std_logic := '0';   -- asserted when a parity error occurs in EDH packet
        edh_chksum_err: out std_logic := '0';   -- asserted when a checksum error occurs in EDH packet
        edh_format_err: out std_logic := '0';   -- asserted when a format error is found in EDH packet
        in_ap_flags:    out edh_flgset_type;    -- received AP flag word to edh_flags module
        in_ff_flags:    out edh_flgset_type;    -- received FF flag word to edh_flags module
        in_anc_flags:   out edh_flgset_type;    -- received ANC flag word to edh_flags module
        rx_ap_flags:    out edh_flgset_type;    -- received & registered AP flags for external inspection
        rx_ff_flags:    out edh_flgset_type;    -- received & registered FF flags for external inspection
        rx_anc_flags:   out edh_flgset_type);   -- received & registered ANC flags for external inspection
end;        

architecture rtl of edh_rx is

-------------------------------------------------------------------------------
-- Constant definitions
--      

--
-- This group of constants defines the fixed values of some of the words in
-- the EDH packet.
--
constant EDH_DID :      video_type := "0111110100"; --h1f4;
constant EDH_DBN :      video_type := "1000000000"; --h200;
constant EDH_DC  :      video_type := "0100010000"; --h110;

type STATE_TYPE is (S_WAIT, S_ADF1, S_ADF2, S_ADF3, S_DID, S_DBN, S_DC, S_AP1,
                    S_AP2, S_AP3, S_FF1, S_FF2, S_FF3, S_ANCFLG, S_APFLG,
                    S_FFFLG, S_RSV1, S_RSV2, S_RSV3, S_RSV4, S_RSV5,
                    S_RSV6, S_RSV7, S_CHK, S_ERRM, S_ERRF, S_ERRC);

-------------------------------------------------------------------------------
-- Signal definitions
--
signal current_state:   STATE_TYPE := S_WAIT;               -- FSM current state
signal next_state:      STATE_TYPE;                         -- FSM next state
signal parity_err:      std_logic;                          -- detects parity errors on EDH words
signal parity:          std_logic;                          -- used to generate parity_err
signal checksum:        cksum_type := (others => '0');      -- checksum for EDH packet
signal ld_ap1:          std_logic;                          -- loads bits 5:0 of active picture crc
signal ld_ap2:          std_logic;                          -- loads bits 11:6 of active picture crc
signal ld_ap3:          std_logic;                          -- loads bits 15:12 of active picture crc
signal ld_ff1:          std_logic;                          -- loads bits 5:0 of full field crc
signal ld_ff2:          std_logic;                          -- loads bits 11:6 of full field crc
signal ld_ff3:          std_logic;                          -- loads bits 15:12 of full field crc
signal ld_ap_flags:     std_logic;                          -- loads the rx_ap_flags register
signal ld_ff_flags:     std_logic;                          -- loads the rx_ff_flags register
signal ld_anc_flags:    std_logic;                          -- loads the rx_anc_flags register
signal clr_checksum:    std_logic;                          -- asserted to clear the checksum
signal clr_errors:      std_logic;                          -- asserted to clear the EDH packet errs
signal ap_crc_reg:      crc16_type := (others => '0');      -- active picture CRC register
signal ff_crc_reg:      crc16_type := (others => '0');      -- full field CRC register                  
signal missing_err:     std_logic;                          -- asserted when EDH packet is missing
signal format_err:      std_logic;                          -- asserted when format error in EDH packet is detected
signal check_parity:    std_logic;                          -- asserted when parity error in EDH packet is detected
signal checksum_err:    std_logic;                          -- asserted when checksum error in EDH packet is detected
signal rx_edh:          std_logic := '0';                   -- asserted when current word is first word of received EDH
signal rx_ap_flg_reg:   edh_flgset_type := (others => '0'); -- holds the received AP flags
signal rx_ff_flg_reg:   edh_flgset_type := (others => '0'); -- holds the received FF flags
signal rx_anc_flg_reg:  edh_flgset_type := (others => '0'); -- holds the received ANC flags

begin
    
    --
    -- delay flip-flop for rx_edh_next
    --
    -- The resulting signal, rx_edh, is asserted during the first word of a
    -- received EDH packet.
    --
    process(clk)
    begin
        if clk'event and clk = '1' then
            if ce = '1' then
                if rst = '1' then
                    rx_edh <= '0';
                else    
                    rx_edh <= rx_edh_next;
                end if;
            end if;
        end if;
    end process;

    --
    -- FSM: current_state register
    --
    -- This code implements the current state register. 
    --
    process(clk)
    begin
        if clk'event and clk = '1' then
            if ce = '1' then
                if rst = '1' then
                    current_state <= S_WAIT;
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
    process(current_state, edh_next, rx_edh, vid_in, parity_err, checksum)
    begin
        case current_state is
      
            when S_WAIT =>
                if edh_next = '1' then
                    next_state <= S_ADF1;
                else
                    next_state <= S_WAIT;
                end if;

            when S_ADF1 =>
                if rx_edh = '1' then
                    next_state <= S_ADF2;
                else
                    next_state <= S_ERRM;
                end if;

            when S_ADF2 =>
                next_state <= S_ADF3;

            when S_ADF3 =>
                next_state <= S_DID;

            when S_DID =>
                next_state <= S_DBN;

            when S_DBN =>
                if vid_in(9 downto 2) = EDH_DBN(9 downto 2) then
                    next_state <= S_DC;
                else
                    next_state <= S_ERRF;
                end if;

            when S_DC =>
                if vid_in(9 downto 0) = EDH_DC(9 downto 0) then
                    next_state <= S_AP1;
                else
                    next_state <= S_ERRF;
                end if;

            when S_AP1 =>
                next_state <= S_AP2;

            when S_AP2 =>
                next_state <= S_AP3;

            when S_AP3 =>
                next_state <= S_FF1;

            when S_FF1 =>
                next_state <= S_FF2;

            when S_FF2 =>
                next_state <= S_FF3;

            when S_FF3 =>
                next_state <= S_ANCFLG;

            when S_ANCFLG =>    
                next_state <= S_APFLG;

            when S_APFLG => 
                next_state <= S_FFFLG;
                        
            when S_FFFLG => 
                next_state <= S_RSV1;

            when S_RSV1 =>
                next_state <= S_RSV2;

            when S_RSV2 =>
                next_state <= S_RSV3;

            when S_RSV3 =>
                next_state <= S_RSV4;

            when S_RSV4 =>
                next_state <= S_RSV5;

            when S_RSV5 =>
                next_state <= S_RSV6;

            when S_RSV6 =>
                next_state <= S_RSV7;

            when S_RSV7 =>
                next_state <= S_CHK;

            when S_CHK =>
                if checksum = vid_in(8 downto 0) and checksum(8) = not vid_in(9) then
                    next_state <= S_WAIT;
                else
                    next_state <= S_ERRC;
                end if;

            when S_ERRM =>
                next_state <= S_WAIT;

            when S_ERRF =>
                next_state <= S_WAIT;

            when S_ERRC =>
                next_state <= S_WAIT;

            when others => 
                next_state <= S_WAIT;

        end case;   
    end process;
            
    --
    -- FSM: outputs
    --
    -- This block decodes the current state to generate the various outputs of 
    -- the FSM.
    --
    process(current_state)
    begin   
        -- Unless specifically assigned in the case statement, all FSM outputs
        -- default to the values below.
        ld_ap1          <='0';
        ld_ap2          <='0';
        ld_ap3          <='0';
        ld_ff1          <='0';
        ld_ff2          <='0';
        ld_ff3          <='0';
        ld_ap_flags     <='0';
        ld_ff_flags     <='0';
        ld_anc_flags    <='0';
        clr_checksum    <='0';
        clr_errors      <='0';
        missing_err     <='0';
        format_err      <='0';
        check_parity    <='0';
        checksum_err    <='0';
                                    
        case current_state is
            when S_ADF1 =>      clr_errors <= '1';

            when S_ADF3 =>      clr_checksum <= '1';

            when S_AP1 =>       ld_ap1 <= '1';
                                check_parity <= '1';

            when S_AP2 =>       ld_ap2 <= '1';
                                check_parity <= '1';

            when S_AP3 =>       ld_ap3 <= '1';
                                check_parity <= '1';

            when S_FF1 =>       ld_ff1 <= '1';
                                check_parity <= '1';

            when S_FF2 =>       ld_ff2 <= '1';
                                check_parity <= '1';

            when S_FF3 =>       ld_ff3 <= '1';
                                check_parity <= '1';

            when S_ANCFLG =>    ld_anc_flags <= '1';
                                check_parity <= '1';

            when S_APFLG =>     ld_ap_flags <= '1';
                                check_parity <= '1';

            when S_FFFLG =>     ld_ff_flags <= '1';
                                check_parity <= '1';

            when S_ERRM =>      missing_err <= '1';

            when S_ERRF =>      format_err <= '1';

            when S_ERRC =>      checksum_err <= '1';

            when others =>

        end case;
    end process;

    --
    -- parity error detection
    --
    -- This code calculates the parity of bits 7:0 of the video word. The 
    -- calculated parity bit is compared to bit 8 and the complement of bit 9 to
    -- determine if a parity error has occured. If a parity error is detected, 
    -- the parity_err signal is asserted. Parity is only valid on the payload 
    -- portion of the EDH packet (user data words).
    --
    parity <= vid_in(7) xor vid_in(6) xor vid_in(5) xor vid_in(4) xor
              vid_in(3) xor vid_in(2) xor vid_in(1) xor vid_in(0);

    parity_err <= (parity xor vid_in(8)) or (parity xor not vid_in(9));


    --
    -- checksum calculator
    --
    -- This code generates a checksum for the EDH packet. The checksum is 
    -- cleared to zero prior to beginning the checksum calculation by the FSM 
    -- asserting the clr_checksum signal. The vid_in word is added to the 
    -- current checksum when the FSM asserts the do_checksum signal. The 
    -- checksum is a 9-bit value and is computed by summing all but the MSB of 
    -- the vid_in word with the current checksum value and ignoring any carry 
    -- bits.
    --
    process(clk)
    begin
        if clk'event and clk = '1' then
            if ce = '1' then
                if rst = '1' or clr_checksum = '1' then
                    checksum <= (others => '0');
                else
                    checksum <= std_logic_vector(unsigned(checksum) + unsigned(vid_in(8 downto 0)));
                end if;
            end if;
        end if;
    end process;

    --
    -- Active-picture CRC and valid bit register
    --
    -- This code captures the AP CRC word and valid bit. The CRC word is carried
    -- in three different words in the EDH packet and is assembled into a 
    -- complete 16-bit checkword plus a valid bit by this logic.
    --
    process(clk)
    begin
        if clk'event and clk = '1' then
            if ce = '1' then
                if rst = '1' then
                    ap_crc_valid <= '0';
                    ap_crc_reg <= (others => '0');
                elsif ld_ap1 = '1' then
                    ap_crc_reg <= (ap_crc_reg(15 downto 6) & vid_in(7 downto 2));
                elsif ld_ap2 = '1' then
                    ap_crc_reg <= (ap_crc_reg(15 downto 12) & vid_in(7 downto 2) & ap_crc_reg(5 downto 0));
                elsif ld_ap3 = '1' then
                    ap_crc_reg <= (vid_in(5 downto 2) & ap_crc_reg(11 downto 0));
                    ap_crc_valid <= vid_in(7);
                end if;
            end if;
        end if;
    end process;

    --
    -- Full-field CRC and valid bit register
    --
    -- This code captures the FF CRC word and valid bit. The CRC word is carried
    -- in three different words in the EDH packet and is assembled into a 
    -- complete 16-bit checkword plus a valid bit by this logic.
    --
    process(clk)
    begin
        if clk'event and clk = '1' then
            if ce = '1' then
                if rst = '1' then
                    ff_crc_valid <= '0';
                    ff_crc_reg <= (others => '0');
                elsif ld_ff1 = '1' then
                    ff_crc_reg <= (ff_crc_reg(15 downto 6) & vid_in(7 downto 2));
                elsif ld_ff2 = '1' then
                    ff_crc_reg <= (ff_crc_reg(15 downto 12) & vid_in(7 downto 2) & ff_crc_reg(5 downto 0));
                elsif ld_ff3 = '1' then
                    ff_crc_reg <= (vid_in(5 downto 2) & ff_crc_reg(11 downto 0));
                    ff_crc_valid <= vid_in(7);
                end if;
            end if;
        end if;
    end process;

    --
    -- EDH packet error flags
    --
    -- This code implements registers for each of the four different EDH packet
    -- error flags. These flags are captured as an EDH packet is received and
    -- remain asserted until the start of the next EDH packet.
    --
    process(clk)
    begin
        if clk'event and clk = '1' then
            if ce = '1' then
                if rst = '1' or clr_errors = '1' then
                    edh_missing     <= '0';
                    edh_parity_err  <= '0';
                    edh_chksum_err  <= '0';
                    edh_format_err  <= '0';
                else
                    if missing_err = '1' then
                        edh_missing <= '1';
                    end if;
                    
                    if format_err = '1' then
                        edh_format_err <= '1';
                    end if;
                    
                    if checksum_err = '1' then
                        edh_chksum_err <= '1';
                    end if;

                    if check_parity = '1' and parity_err = '1' then
                        edh_parity_err <= '1';
                    end if;
                end if; 
            end if;
        end if;
    end process;

    --
    -- received flags registers
    --
    -- These registers capture the three sets of error status flags (ap, ff, and
    -- anc) from the received EDH packet. These flags remain in the registers 
    -- until overwritten by the next EDH packet.
    --
    process(clk)
    begin
        if clk'event and clk = '1' then
            if ce = '1' then
                if rst = '1' then
                    rx_ap_flg_reg <= (others => '0');
                elsif ld_ap_flags = '1' then
                    rx_ap_flg_reg <= vid_in(6 downto 2);
                end if;
            end if;
        end if;
    end process;

    in_ap_flags <= rx_ap_flg_reg when reg_flags = '1' else vid_in(6 downto 2);

    process(clk)
    begin
        if clk'event and clk = '1' then
            if ce = '1' then
                if rst = '1' then
                    rx_ff_flg_reg <= (others => '0');
                elsif ld_ff_flags = '1' then    
                    rx_ff_flg_reg <= vid_in(6 downto 2);
                end if; 
            end if;
        end if;
    end process;

    in_ff_flags <= rx_ff_flg_reg when reg_flags = '1' else vid_in(6 downto 2);

    process(clk)
    begin
        if clk'event and clk = '1' then
            if ce = '1'  then
                rx_anc_flg_reg <= (others => '0');
            elsif ld_anc_flags = '1' then
                rx_anc_flg_reg <= vid_in(6 downto 2);
            end if;
        end if;
    end process;
                                
    in_anc_flags <= rx_anc_flg_reg when reg_flags = '1' else vid_in(6 downto 2);

    --
    -- outputs assignments
    --
    ap_crc <= ap_crc_reg;
    ff_crc <= ff_crc_reg;
        
    rx_ap_flags <= rx_ap_flg_reg;
    rx_ff_flags <= rx_ff_flg_reg;
    rx_anc_flags <= rx_anc_flg_reg;
                    
end rtl;