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
-- This module instances and interconnects the various modules that make up the
-- error detection and handling (EDH) packet processor. This processor includes
-- an ANC packet checksum checker, but does not include any ANC packet mux or
-- demux functions.
-- 
-- EDH packets for digital component video are defined by the standards 
-- ITU-R BT.1304 and SMPTE RP 165-1994. The documents define a standard method
-- of generating and inserting checkwords into the video stream. These 
-- checkwords are not used for error correction. They are used to determine if 
-- the video data is being corrupted somewhere in the chain of video equipment 
-- processing the data. The nature of the EDH packets allows the malfunctioning 
-- piece of equipment to be quickly located.
-- 
-- Two checkwords are defined, one for the field of active picture (AP) video 
-- data words and the other for the full field (FF) of video data. Three sets of
-- flags are defined to feed forward information regarding detected errors. One 
-- of flags is associated with the AP checkword, one set with the FF checkword. 
-- The third set of flags identify errors detected in the ancillary data 
-- checksums within the field. Implementation of this third set is optional in 
-- the standards.
-- 
-- The two checkwords and three sets of flags for each field are combined into 
-- an ancillary data packet, commonly called the EDH packet. The EDH packet 
-- occurs at a fixed location, always immediately before the SAV symbol on the 
-- line before the synchronous switching line. The synchronous switching lines 
-- for NTSC are lines 10 and 273. For 625-line PAL they are lines 6 and 319.
-- 
-- Three sets of error flags outputs are provided. One set consists of the 12
-- error flags received in the last EDH packet in the input video stream. The
-- second set consists of the twelve flags sent in the last EDH packet in the
-- output video stream. A third set contains error flags related to the 
-- processing of the received EDH packet such as packet_missing errors.
--

library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;
use ieee.numeric_std.all;

use work.anc_edh_pkg.all;

entity edh_processor is
    generic (
        ERROR_COUNT_WIDTH: integer := 24);
    port (
        clk:            in  std_logic;                      -- clock input
        ce:             in  std_logic;                      -- clock enable
        rst:            in  std_logic;                      -- sync reset input

        -- video decoder inputs
        vid_in:         in  video_type;                     -- input video
        reacquire:      in  std_logic;                      -- forces autodetect to reacquire the video standard
        en_sync_switch: in  std_logic;                      -- enables synchronous switching
        en_trs_blank:   in  std_logic;                      -- enables TRS blanking when asserted

        -- EDH flag inputs
        anc_idh_local:  in  std_logic;                      -- ANC IDH flag input
        anc_ues_local:  in  std_logic;                      -- ANC UES flag input
        ap_idh_local:   in  std_logic;                      -- AP IDH flag input
        ff_idh_local:   in  std_logic;                      -- FF IDH flag input
        errcnt_flg_en:  in  edh_allflg_type;                -- selects which error flags increment the error counter
        clr_errcnt:     in  std_logic;                      -- clears the error counter
        receive_mode:   in  std_logic;                      -- 1 enables receiver, 0 for generate only

        -- video and decoded video timing outputs
        vid_out:        out video_type := (others => '0');  -- output video stream with EDH packets inserted
        std:            out vidstd_type := (others => '0'); -- video standard code
        std_locked:     out std_logic := '0';               -- video standard detector is locked
        trs:            out std_logic := '0';               -- asserted during flywheel generated TRS symbol
        field:          out std_logic := '0';               -- field indicator
        v_blank:        out std_logic := '0';               -- vertical blanking indicator
        h_blank:        out std_logic := '0';               -- horizontal blanking indicator
        horz_count:     out hpos_type := (others => '0');   -- horizontal position
        vert_count:     out vpos_type := (others => '0');   -- vertical position
        sync_switch:    out std_logic := '0';               -- asserted on lines where synchronous switching is allowed
        locked:         out std_logic := '0';               -- asserted when flywheel is synchronized to video
        eav_next:       out std_logic := '0';               -- next word is first word of EAV
        sav_next:       out std_logic := '0';               -- next word is first word of SAV
        xyz_word:       out std_logic := '0';               -- current word is the XYZ word of a TRS
        anc_next:       out std_logic := '0';               -- next word is first word of a received ANC packet
        edh_next:       out std_logic := '0';               -- next word is first word of a received EDH packet

        -- EDH flag outputs
        rx_ap_flags:    out edh_flgset_type;                -- AP error flags received from last EDH packet
        rx_ff_flags:    out edh_flgset_type;                -- FF error flags received from last EDH packet
        rx_anc_flags:   out edh_flgset_type;                -- ANC error flags freceived from last EDH packet
        ap_flags:       out edh_flgset_type;                -- transmitted AP error flags from last field
        ff_flags:       out edh_flgset_type;                -- transmitted FF error flags from last field
        anc_flags:      out edh_flgset_type;                -- transmitted ANC error flags from last field
        packet_flags:   out edh_pktflg_type;                -- error flags related to the received packet processing
        errcnt:         out                                 -- number of fields with EDH errors
            std_logic_vector(ERROR_COUNT_WIDTH-1 downto 0);
        edh_packet:     out std_logic := '0');              -- asserted during all words of a generated EDH packet
end;

architecture rtl of edh_processor is

-------------------------------------------------------------------------------
-- Signal definitions
--
signal dec_std:         vidstd_type;            -- video_decode std output
signal dec_std_locked:  std_logic;              -- video_decode std locked output
signal dec_vid:         video_type;             -- video_decode video output
signal dec_trs:         std_logic;              -- video_decode trs output
signal dec_f:           std_logic;              -- video_decode field output
signal dec_v:           std_logic;              -- video_decode v_blank output
signal dec_h:           std_logic;              -- video_decode h_blank output
signal dec_hcnt:        hpos_type;              -- video_decode horz_count output
signal dec_vcnt:        vpos_type;              -- video_decode vert_count output
signal dec_sync_switch: std_logic;              -- video_decode sync_switch output
signal dec_locked:      std_logic;              -- video_decode locked output
signal dec_eav_next:    std_logic;              -- video_decode eav_next output
signal dec_sav_next:    std_logic;              -- video_decode sav_next output
signal dec_xyz_word:    std_logic;              -- video_decode xyz_word output
signal dec_anc_next:    std_logic;              -- video_decode anc_next output
signal dec_edh_next:    std_logic;              -- video_decode edh_next output
signal ap_crc:          crc16_type;             -- calculated active pic CRC
signal ap_crc_valid:    std_logic;              -- calculated active pic CRC valid signal
signal ff_crc:          crc16_type;             -- calculated full field CRC
signal ff_crc_valid:    std_logic;              -- calculated full field CRC valid signal
signal edh_missing:     std_logic;              -- EDH packet missing error flag
signal edh_parity_err:  std_logic;              -- EDH packet parity error flag
signal edh_chksum_err:  std_logic;              -- EDH packet checksum error flag
signal edh_format_err:  std_logic;              -- EDH packet format error flag
signal tx_edh_next:     std_logic;              -- generated EDH packet begins on next word
signal flag_bus:        edh_flgset_type;        -- flag bus between EDH_FLAGS and EDH_TX
signal ap_flag_word:    std_logic;              -- selects AP flags for flag bus
signal ff_flag_word:    std_logic;              -- selects FF flags for flag bus
signal anc_flag_word:   std_logic;              -- selects ANC flags for flag bus
signal rx_ap_crc_valid: std_logic;              -- received active pic CRC valid signal
signal rx_ap_crc:       crc16_type;             -- received active pic CRC
signal rx_ff_crc_valid: std_logic;              -- received full field CRC valid signal
signal rx_ff_crc:       crc16_type;             -- received full field CRC
signal in_ap_flags:     edh_flgset_type;        -- received AP flags to edh_flags
signal in_ff_flags:     edh_flgset_type;        -- received FF flags to edh_flags
signal in_anc_flags:    edh_flgset_type;        -- received ACN flags to edh_flags
signal errcnt_en:       std_logic := '0';       -- enables error counter
signal anc_edh_local:   std_logic;              -- ANC EDH signal
signal tx_vid_out:      video_type;             -- video out of edh_gen
signal tx_edh_packet:   std_logic;              -- asserted when edh packet is to be generated
signal edh_all_flags :  edh_allflg_type;        -- flag vector for edh_errcnt module
signal anc_flags_int :  edh_flgset_type;        -- internal version of anc_flags output
signal ap_flags_int :   edh_flgset_type;        -- internal version of ap_flags output
signal ff_flags_int :   edh_flgset_type;        -- internal version of ff_flags output

begin
    
    --
    -- Instantiate video decoder module from XAPP625
    --
    DEC : entity work.video_decode
        port map (
            clk             => clk,
            ce              => ce,
            rst             => rst,
            vid_in          => vid_in,
            reacquire       => reacquire,
            en_sync_switch  => en_sync_switch,
            en_trs_blank    => en_trs_blank,
            std             => dec_std,
            std_locked      => dec_std_locked,
            trs             => dec_trs,
            vid_out         => dec_vid,
            field           => dec_f,
            v_blank         => dec_v,
            h_blank         => dec_h,
            horz_count      => dec_hcnt,
            vert_count      => dec_vcnt,
            sync_switch     => dec_sync_switch,
            locked          => dec_locked,
            eav_next        => dec_eav_next,
            sav_next        => dec_sav_next,
            xyz_word        => dec_xyz_word,
            anc_next        => dec_anc_next,
            edh_next        => dec_edh_next);

    --
    -- edh_crc module
    --
    -- This module computes the CRC values for the incoming video stream, vid_in.
    -- Also, the module generates valid signals for both CRC values based on the
    -- locked signal. If locked rises during a field, the CRC is considered to 
    -- be invalid.
    --
    CRC : entity work.edh_crc
        port map (
            clk             => clk,
            ce              => ce,
            rst             => rst,
            f               => dec_f,
            h               => dec_h,
            eav_next        => dec_eav_next,
            xyz_word        => dec_xyz_word,
            vid_in          => dec_vid,
            vcnt            => dec_vcnt,
            std             => dec_std,
            locked          => dec_locked,
            ap_crc          => ap_crc,
            ap_crc_valid    => ap_crc_valid,
            ff_crc          => ff_crc,
            ff_crc_valid    => ff_crc_valid);

    --
    -- edh_rx module
    --
    -- This module processes EDH packets found in the incoming video stream. The
    -- CRC words and valid flags are captured from the packet. Various error 
    -- flags related to errors found in the packet are generated.
    --
    EDHRX : entity work.edh_rx
        port map (
            clk             => clk,
            ce              => ce,
            rst             => rst,
            rx_edh_next     => dec_edh_next,
            vid_in          => dec_vid,
            edh_next        => tx_edh_next,
            reg_flags       => '0',
            ap_crc_valid    => rx_ap_crc_valid,
            ap_crc          => rx_ap_crc,
            ff_crc_valid    => rx_ff_crc_valid,
            ff_crc          => rx_ff_crc,
            edh_missing     => edh_missing,
            edh_parity_err  => edh_parity_err,
            edh_chksum_err  => edh_chksum_err,
            edh_format_err  => edh_format_err,
            in_ap_flags     => in_ap_flags,
            in_ff_flags     => in_ff_flags,
            in_anc_flags    => in_anc_flags,
            rx_ap_flags     => rx_ap_flags,
            rx_ff_flags     => rx_ff_flags,
            rx_anc_flags    => rx_anc_flags);

    --
    -- edh_loc module
    --
    -- This module locates the beginning of an EDH packet in the incoming video
    -- stream. It asserts the tx_edh_next siganl the sample before the EDH 
    -- packet begins on vid_in.
    --
    LOC : entity work.edh_loc
        port map (
            clk             => clk,
            ce              => ce,
            rst             => rst,
            f               => dec_f,
            vcnt            => dec_vcnt,
            hcnt            => dec_hcnt,
            std             => dec_std,
            edh_next        => tx_edh_next);

    --
    -- anc_rx module
    --
    -- This module calculates checksums for every ANC packet in the input video
    -- stream and compares the calculated checksums against the CS word of each
    -- packet. It also checks the parity bits of all parity protected words in 
    -- the ANC packets. An error in any ANC packet will assert the anc_edh_local
    -- signal. This output will remain asserted until after the next EDH packet 
    -- is sent in the output video stream.
    --
    ANCRX : entity work.anc_rx
        port map (
            clk             => clk,
            ce              => ce,
            rst             => rst,
            locked          => dec_locked,
            rx_anc_next     => dec_anc_next,
            rx_edh_next     => dec_edh_next,
            edh_packet      => tx_edh_packet,
            vid_in          => dec_vid,
            anc_edh_local   => anc_edh_local);

    --
    -- edh_tx module
    --
    -- This module generates a new EDH packet based on the calculated CRC words
    -- and the incoming and local flags.
    --
    TX : entity work.edh_tx
        port map (
            clk             => clk,
            ce              => ce,
            rst             => rst,
            vid_in          => dec_vid,
            edh_next        => tx_edh_next,
            edh_missing     => edh_missing,
            ap_crc_valid    => ap_crc_valid,
            ap_crc          => ap_crc,
            ff_crc_valid    => ff_crc_valid,
            ff_crc          => ff_crc,
            flags_in        => flag_bus,
            ap_flag_word    => ap_flag_word,
            ff_flag_word    => ff_flag_word,
            anc_flag_word   => anc_flag_word,
            edh_packet      => tx_edh_packet,
            edh_vid         => tx_vid_out);


    --
    -- edh_flags module
    --
    -- This module creates the error flags that are included in the new
    -- EDH packet created by the GEN module. It also captures those flags until 
    -- the next EDH packet and provides them as outputs.
    --
    FLAGS : entity work.edh_flags 
        port map (
            clk                 => clk,
            ce                  => ce,
            rst                 => rst,
            receive_mode        => receive_mode,
            ap_flag_word        => ap_flag_word,
            ff_flag_word        => ff_flag_word,
            anc_flag_word       => anc_flag_word,
            edh_missing         => edh_missing,
            edh_parity_err      => edh_parity_err,
            edh_format_err      => edh_format_err,
            rx_ap_crc_valid     => rx_ap_crc_valid,
            rx_ap_crc           => rx_ap_crc,
            rx_ff_crc_valid     => rx_ff_crc_valid,
            rx_ff_crc           => rx_ff_crc,
            rx_ap_flags         => in_ap_flags,
            rx_ff_flags         => in_ff_flags,
            rx_anc_flags        => in_anc_flags,
            anc_edh_local       => anc_edh_local,
            anc_idh_local       => anc_idh_local,
            anc_ues_local       => anc_ues_local,
            ap_idh_local        => ap_idh_local,
            ff_idh_local        => ff_idh_local,
            calc_ap_crc_valid   => ap_crc_valid,
            calc_ap_crc         => ap_crc,
            calc_ff_crc_valid   => ff_crc_valid,
            calc_ff_crc         => ff_crc,
            flags               => flag_bus,
            ap_flags            => ap_flags_int,
            ff_flags            => ff_flags_int,
            anc_flags           => anc_flags_int);

    ap_flags <= ap_flags_int;
    ff_flags <= ff_flags_int;
    anc_flags <= anc_flags_int;

        
    --
    -- edh_errcnt module
    --
    -- This counter increments once for every field that contains an enabled 
    -- error. The error counter is disabled until after the video decoder is 
    -- locked to the
    -- video stream for the first time and the first EDH packet has been received.
    --

    edh_all_flags <= (edh_chksum_err & ap_flags_int & ff_flags_int & anc_flags_int);

    ERRCNTR : entity work.edh_errcnt
        generic map (
            COUNTER_WIDTH       => ERROR_COUNT_WIDTH)
        port map (
            clk                 => clk,
            ce                  => ce,
            rst                 => rst,
            clr_errcnt          => clr_errcnt,
            count_en            => errcnt_en,
            flag_enables        => errcnt_flg_en,
            flags               => edh_all_flags,
            edh_next            => tx_edh_next,
            errcnt              => errcnt);



    process(clk)
    begin
        if clk'event and clk = '1' then
            if ce = '1' then
                if rst = '1' then
                    errcnt_en <= '0';
                elsif dec_locked = '1' and dec_edh_next = '1' then
                    errcnt_en <= '1';
                end if;
            end if;
        end if;
    end process;


    --
    -- packet_flags
    --
    -- This statement combines the four EDH packet flags into a vector.
    --
    packet_flags <= (edh_format_err & edh_chksum_err & edh_parity_err & edh_missing);

    --
    -- output registers
    --
    -- This code implements an output register for the video path and all video
    -- timing signals.
    --
    process(clk)
    begin
        if clk'event and clk = '1' then
            if ce = '1' then
                if rst = '1' then
                    vid_out <= (others => '0');
                    std <= (others => '0');
                    std_locked <= '0';
                    trs <= '0';
                    field <= '0';
                    v_blank <= '0';
                    h_blank <= '0';
                    horz_count <= (others => '0');
                    vert_count <= (others => '0');
                    sync_switch <= '0';
                    locked <= '0';
                    eav_next <= '0';
                    sav_next <= '0';
                    xyz_word <= '0';
                    anc_next <= '0';
                    edh_next <= '0';
                    edh_packet <= '0';
                else
                    vid_out <= tx_vid_out;
                    std <= dec_std;
                    std_locked <= dec_std_locked;
                    trs <= dec_trs;
                    field <= dec_f;
                    v_blank <= dec_v;
                    h_blank <= dec_h;
                    horz_count <= dec_hcnt;
                    vert_count <= dec_vcnt;
                    sync_switch <= dec_sync_switch;
                    locked <= dec_locked;
                    eav_next <= dec_eav_next;
                    sav_next <= dec_sav_next;
                    xyz_word <= dec_xyz_word;
                    anc_next <= dec_anc_next;
                    edh_next <= dec_edh_next;
                    edh_packet <= tx_edh_packet;
                end if;
            end if; 
        end if;
    end process;

end rtl;
