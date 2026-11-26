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
-------------------------------------------------------------------------------- 
-- 
-- This packet generates a new EDH packet and inserts it into the output video
-- stream.
-- 
-- The module is controlled by a finite state machine. The FSM waits for the
-- edh_next signal to be asserted by the edh_loc module. This signal indicates
-- that the next word is beginning of the area where an EDH packet should be
-- inserted.
-- 
-- The FSM then generates all the words of the EDH packet, assembling the 
-- payload of the packet from the CRC and error flag inputs. The three sets of 
-- error flags enter the module sequentially on the flags_in port. The module 
-- generates three outputs (ap_flag_word, ff_flag_word, and anc_flag_word) to 
-- indicate which flag set it needs on the flags_in port.
-- 
-- The module generates an output signal, edh_packet, that is asserted during 
-- all the entire time that a generated EDH packet is being inserted into the 
-- video stream. This signal is used by various other modules to determine when 
-- an EDH packet has been sent.
--
-------------------------------------------------------------------------------- 

library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;
use ieee.numeric_std.all;

use work.anc_edh_pkg.all;

entity edh_tx is
    port (
        clk:            in  std_logic;          -- clock input
        ce:             in  std_logic;          -- clock enable
        rst:            in  std_logic;          -- async reset input
        vid_in:         in  video_type;         -- input video port
        edh_next:       in  std_logic;          -- asserted when next sample begins EDH packet
        edh_missing:    in  std_logic;          -- receved EDh packet is missing
        ap_crc_valid:   in  std_logic;          -- asserted when AP CRC is valid
        ap_crc:         in  crc16_type;         -- calculated active picture CRC
        ff_crc_valid:   in  std_logic;          -- asserted when FF CRC is valid
        ff_crc:         in  crc16_type;         -- calculated full-frame CRC
        flags_in:       in  edh_flgset_type;    -- bus that carries AP, FF, and ANC flags
        ap_flag_word:   out std_logic;          -- asserted during AP flag word in EDH packet
        ff_flag_word:   out std_logic;          -- asserted during FF flag word in EDH packet
        anc_flag_word:  out std_logic;          -- asserted during ANC flag word in EDH packet
        edh_packet:     out std_logic := '0';   -- asserted during all words of EDH packet
        edh_vid:        out video_type);        -- generated EDH packet data
end;
        
architecture rtl of edh_tx is

-------------------------------------------------------------------------------
-- Constant definitions
--      

--
-- This group of constants defines the fixed values of some of the words in
-- the EDH packet.
--
constant EDH_ADF1 : video_type := (others => '0');  -- 0x000
constant EDH_ADF2 : video_type := (others => '1');  -- 0x3ff
constant EDH_ADF3 : video_type := (others => '1');  -- 0x3ff;
constant EDH_DID  : video_type := "0111110100";     -- 0x1f4;
constant EDH_DBN  : video_type := "1000000000";     -- 0x200;
constant EDH_DC   : video_type := "0100010000";     -- 0x110;
constant EDH_RSVD : video_type := "1000000000";     -- 0x200;

type STATE is (S_WAIT, S_ADF1, S_ADF2, S_ADF3, S_DID, S_DBN, S_DC, S_AP1, S_AP2,
               S_AP3, S_FF1, S_FF2, S_FF3, S_ANCFLG, S_APFLG, S_FFFLG, S_RSV1,
               S_RSV2, S_RSV3, S_RSV4, S_RSV5, S_RSV6, S_RSV7, S_CHK);
                
-------------------------------------------------------------------------------
-- Signal definitions
--
signal current_state:   STATE := S_WAIT;                -- FSM current state register
signal next_state:      STATE;                          -- FSM next state value
signal parity:          std_logic;                      -- used to generate parity bit for EDH packet words
signal checksum:        cksum_type := (others => '0');  -- used to calculated EDH packet CS word
signal clr_checksum:    std_logic;                      -- clears the checksum register
signal vid:             video_type;                     -- internal version of edh_vid output port
signal end_packet:      std_logic;                      -- FSM output that clears the edh_packet signal

begin

    --
    -- FSM: current_state register
    --
    -- This code implements the current state register. It loads with the HSYNC1
    -- state on reset and the next_state value with each rising clock edge.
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
    process(current_state, edh_next)
    begin
        case current_state is
            when S_WAIT =>      if edh_next = '1' then
                                    next_state <= S_ADF1;
                                else
                                    next_state <= S_WAIT;
                                end if;

            when S_ADF1 =>      next_state <= S_ADF2;

            when S_ADF2 =>      next_state <= S_ADF3;

            when S_ADF3 =>      next_state <= S_DID;

            when S_DID =>       next_state <= S_DBN;

            when S_DBN =>       next_state <= S_DC;

            when S_DC =>        next_state <= S_AP1;

            when S_AP1 =>       next_state <= S_AP2;

            when S_AP2 =>       next_state <= S_AP3;

            when S_AP3 =>       next_state <= S_FF1;

            when S_FF1 =>       next_state <= S_FF2;

            when S_FF2 =>       next_state <= S_FF3;

            when S_FF3 =>       next_state <= S_ANCFLG;

            when S_ANCFLG =>    next_state <= S_APFLG;

            when S_APFLG =>     next_state <= S_FFFLG;
                        
            when S_FFFLG =>     next_state <= S_RSV1;

            when S_RSV1 =>      next_state <= S_RSV2;

            when S_RSV2 =>      next_state <= S_RSV3;

            when S_RSV3 =>      next_state <= S_RSV4;

            when S_RSV4 =>      next_state <= S_RSV5;

            when S_RSV5 =>      next_state <= S_RSV6;

            when S_RSV6 =>      next_state <= S_RSV7;

            when S_RSV7 =>      next_state <= S_CHK;

            when S_CHK =>       next_state <= S_WAIT;

            when others =>      next_state <= S_WAIT;

        end case;
    end process;
            
    --
    -- FSM: outputs
    --
    -- This block decodes the current state to generate the various outputs of 
    -- the FSM.
    --
    process(current_state, parity, ap_crc, ff_crc, ap_crc_valid,
            ff_crc_valid, flags_in, checksum, vid_in, edh_missing)
    begin   
        -- Unless specifically assigned in the case statement, all FSM outputs
        -- default to the values below.
        vid             <= vid_in;
        clr_checksum    <= '0';
        end_packet      <= '0';
        ap_flag_word    <= '0';
        ff_flag_word    <= '0';
        anc_flag_word   <= '0';
                                    
        case current_state is

            when S_ADF1 =>      
                vid <= EDH_ADF1;

            when S_ADF2 =>      
                vid <= EDH_ADF2;

            when S_ADF3 =>      
                vid <= EDH_ADF3;
                clr_checksum <= '1';

            when S_DID =>       
                vid <= EDH_DID;

            when S_DBN =>       
                vid <= EDH_DBN;

            when S_DC =>        
                vid <= EDH_DC;

            when S_AP1 =>       
                vid <= (not parity & parity & ap_crc(5 downto 0) & "00");

            when S_AP2 =>       
                vid <= (not parity & parity & ap_crc(11 downto 6) & "00");

            when S_AP3 =>       
                vid <= (not parity & parity & ap_crc_valid & '0' & 
                        ap_crc(15 downto 12) & "00");

            when S_FF1 =>       
                vid <= (not parity & parity & ff_crc(5 downto 0) & "00");

            when S_FF2 =>       
                vid <= (not parity & parity & ff_crc(11 downto 6) & "00");

            when S_FF3 =>
                vid <= (not parity & parity & ff_crc_valid & '0' & 
                        ff_crc(15 downto 12) & "00");

            when S_ANCFLG =>   
                vid <= (not parity & parity & '0' & flags_in & "00");
                anc_flag_word <= '1';

            when S_APFLG =>
                vid <= (not parity & parity & '0' & flags_in & "00");
                ap_flag_word <= '1';

            when S_FFFLG =>   
                vid <= (not parity & parity & '0' & flags_in & "00");
                ff_flag_word <= '1';

            when S_RSV1 =>      
                vid <= EDH_RSVD;

            when S_RSV2 =>      
                vid <= EDH_RSVD;

            when S_RSV3 =>      
                vid <= EDH_RSVD;

            when S_RSV4 =>      
                vid <= EDH_RSVD;

            when S_RSV5 =>
                vid <= EDH_RSVD;

            when S_RSV6 =>
                vid <= EDH_RSVD;

            when S_RSV7 =>  
                vid <= EDH_RSVD;

            when S_CHK =>
                vid <= (not checksum(8) & checksum);
                end_packet <= '1';

            when others =>

        end case;
    end process;

    --
    -- parity bit generation
    --
    -- This code calculates the parity of bits 7:0 of the video word. The parity
    -- bit is inserted into bit 8 of parity protected words of the EDH packet. 
    -- The complement of the parity bit is inserted into bit 9 of those same 
    -- words.
    --
    parity <= vid(7) xor vid(6) xor vid(5) xor vid(4) xor
              vid(3) xor vid(2) xor vid(1) xor vid(0);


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
                    checksum <= std_logic_vector(unsigned(checksum) + unsigned(vid(8 downto 0)));
                end if;
            end if;
        end if;
    end process;


    --
    -- edh_packet signal
    --
    -- The edh_packet signal becomes asserted at the beginning of an EDH packet
    -- and remains asserted through the last word of the EDH packet.
    --
    process(clk)
    begin
        if clk'event and clk = '1' then
            if ce = '1' then
                if rst = '1' then
                    edh_packet <= '0';
                elsif edh_next = '1' then
                    edh_packet <= '1';
                elsif end_packet = '1' then
                    edh_packet <= '0';
                end if;
            end if;
        end if;
    end process;

    --
    -- output assignments
    --
    edh_vid <= vid;

end rtl;