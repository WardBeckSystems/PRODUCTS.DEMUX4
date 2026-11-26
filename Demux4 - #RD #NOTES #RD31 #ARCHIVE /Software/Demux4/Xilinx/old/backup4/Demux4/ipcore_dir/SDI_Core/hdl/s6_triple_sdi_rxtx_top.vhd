-- $Revision: 1.2 $ $Date: 2011/04/22 17:37:46 $
-------------------------------------------------------------------------------
--  (c) Copyright 2011 Xilinx, Inc. All rights reserved.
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
-- This is the top level wrapper file for Spartan-6 triple SDI RX and TX. 
-- The RX and TX  must connect the RX and TX in the same GTP transceiver 
-- RX/TX pair.
--
--------------------------------------------------------------------------------

library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

use work.hdsdi_pkg.all;

entity s6_triple_sdi_rxtx_top is
generic (
    DRPCLK_FREQ :       integer := 50000000);                       -- DRP CLK frequency
port (
-- RX ports
    transceiver_id:     in  std_logic;                              -- Specifies which transciever of the pair is used
    rxpipeclk:          in  std_logic;                              -- RX pipeline clock 1/20 the serial bit rate
    rx_rst:             in  std_logic;                              -- sync reset input
    rx_frame_en:        in  std_logic;                              -- 1 = enable framer position update
    rx_mode_in :        in  std_logic_vector(1 downto 0);            -- RX Mode input from secondary channel 00=HD, 01=SD, 10=3G
    rx_mode_en:         in  std_logic_vector(2 downto 0);           -- SDI mode enables (3G, SD, HD) 1=enabled, 0=disabled
    rx_mode:            out std_logic_vector(1 downto 0);           -- 00=HD, 01=SD, 10=3G
    rx_mode_HD:         out std_logic;                              -- 1 = HD mode
    rx_mode_SD:         out std_logic;                              -- 1 = SD mode
    rx_mode_3G:         out std_logic;                              -- 1 = 3G mode
    rx_mode_locked:     out std_logic;                              -- auto mode detection locked
    rx_bit_rate:        out std_logic;                              -- 1 if RX bit rate is /1.001
    rx_t_locked:        out std_logic;                              -- transport format detection locked
    rx_t_family:        out std_logic_vector(3 downto 0);           -- transport format family
    rx_t_rate:          out std_logic_vector(3 downto 0);           -- transport frame rate
    rx_t_scan:          out std_logic;                              -- transport scan: 0=inerlaced, 1=progressive
    rx_level_b_3G:      out std_logic;                              -- 0=A, 1=B
    rx_ce_sd:           out std_logic;                              -- clock enables for SD, always 1 for HD & 3G
    rx_nsp:             out std_logic;                              -- framer new start position
    rx_line_a:          out std_logic_vector(10 downto 0);          -- line number for HD & 3G (link A for 3GB)
    rx_a_vpid:          out std_logic_vector(31 downto 0);          -- VPID data from ds1 for 3G and HD
    rx_a_vpid_valid:    out std_logic;                              -- 1 = a_vpid is valid
    rx_b_vpid:          out std_logic_vector(31 downto 0);          -- VPID data from ds2 for 3G and HD
    rx_b_vpid_valid:    out std_logic;                              -- 1 = b_vpid is valid
    rx_crc_err_a:       out std_logic;                              -- CRC error HD & 3G
    rx_ds1a:            out std_logic_vector(9 downto 0);           -- SD=Y/C, HD=Y, 3GA=ds1, 3GB= Y link A
    rx_ds2a:            out std_logic_vector(9 downto 0);           -- HD=C, 3GA=ds2, 3GB=C link A
    rx_eav:             out std_logic;                              -- EAV
    rx_sav:             out std_logic;                              -- SAV
    rx_trs:             out std_logic;                              -- TRS
    rx_line_b:          out std_logic_vector(10 downto 0);          -- line number of 3GB link B
    rx_dout_rdy_3G:     out std_logic_vector (1 downto 0);          -- 1 for level A, asserted every other clock for level B
    rx_crc_err_b:       out std_logic;                              -- CRC error for data sream 2
    rx_ds1b:            out std_logic_vector(9 downto 0);           -- Y link B
    rx_ds2b:            out std_logic_vector(9 downto 0);           -- C link B
    rx_edh_errcnt_en:   in  std_logic_vector(15 downto 0);          -- enables various error to increment rx_edh_errcnt
    rx_edh_clr_errcnt:  in  std_logic;                              -- clears rx_edh_errcnt
    rx_edh_ap:          out std_logic;                              -- 1 = AP CRC error detected previous field
    rx_edh_ff:          out std_logic;                              -- 1 = FF CRC error detected previous field
    rx_edh_anc:         out std_logic;                              -- 1 = ANC packet checksum error detected
    rx_edh_ap_flags:    out std_logic_vector(4 downto 0);           -- EDH AP flags received in last EDH packet
    rx_edh_ff_flags:    out std_logic_vector(4 downto 0);           -- EDH FF flags received in last EDH packet
    rx_edh_anc_flags:   out std_logic_vector(4 downto 0);           -- EDH ANC flags received in last EDH packet
    rx_edh_packet_flags:out std_logic_vector(3 downto 0);           -- EDH packet error condition flags
    rx_edh_errcnt:      out std_logic_vector(15 downto 0);          -- EDH error counter

    txpipeclk:          in  std_logic;                              -- TX pipeline clock 1/20 the serial bit rate
    tx_rst:             in  std_logic;                              -- sync reset input
    tx_ce:              in  std_logic_vector(2 downto 0);           -- clock enable
    tx_din_rdy:         in  std_logic;                              -- data input ready for level B,
    tx_mode0:           in  std_logic_vector(1 downto 0);           -- Transciever 0 TX mode 00 = HD, 01 = SD, 10 = 3G 
    tx_mode1:           in  std_logic_vector(1 downto 0);           -- Transceiver 1 TX mode    
    tx_bit_rate:        in  std_logic;                              -- TX bit rate is /1.001 when this input is 1
    tx_level_b_3G:      in  std_logic;                              -- 0=A, 1=B
    tx_insert_crc:      in  std_logic;                              -- 1 = insert CRC for HD and 3G
    tx_insert_ln:       in  std_logic;                              -- 1 = insert LN for HD or 3G
    tx_insert_edh:      in  std_logic;                              -- 1 = generate & insert EDH for SD
    tx_insert_vpid:     in  std_logic;                              -- 1 = enabled ST352 VPID packet insertion
    tx_overwrite_vpid:  in  std_logic;                              -- 1 = overwrite existing VPID packets
    tx_video_a_y_in:    in  std_logic_vector(9 downto 0);           -- SD in, HD & 3GA Y in 3GB A Y in
    tx_video_a_c_in:    in  std_logic_vector(9 downto 0);           -- HD & 3GA C in, 3GB A C in
    tx_video_b_y_in:    in  std_logic_vector(9 downto 0);           -- 3GB only, B Y in
    tx_video_b_c_in:    in  std_logic_vector(9 downto 0);           -- 3GB only, B Y in
    tx_line_a:          in  std_logic_vector(10 downto 0);          -- current line number for link A
    tx_line_b:          in  std_logic_vector(10 downto 0);          -- current line number for link B
    tx_vpid_byte1:      in  std_logic_vector(7 downto 0);           -- VPID byte 1
    tx_vpid_byte2:      in  std_logic_vector(7 downto 0);           -- VPID byte 2
    tx_vpid_byte3:      in  std_logic_vector(7 downto 0);           -- VPID byte 3
    tx_vpid_byte4a:     in  std_logic_vector(7 downto 0);           -- VPID byte 4 for link A
    tx_vpid_byte4b:     in  std_logic_vector(7 downto 0);           -- VPID byte 4 for link B
    tx_vpid_line_f1:    in  std_logic_vector(10 downto 0);          -- VPID line for field 1
    tx_vpid_line_f2:    in  std_logic_vector(10 downto 0);          -- VPID line for field 2
    tx_vpid_line_f2_en: in  std_logic;                              -- enable VPID insertion on line_f2
    
    --
    -- The data stream outputs of the VPID inserter are output here as dsxx_out.
    -- If use_din is Low, these output and the dsxx_in ports can be ignored and
    -- the transmitter will output the data streams from the VPID inserter directly.
    -- If ancillary data insertion needs to be done, then use_dsin must be High.
    -- The modules that embed the ancillary data can use the data streams outputs
    -- dsxx_out from this module. Then the modified data streams from the
    -- embedding modules must be connected to the dsxx_in ports of this module.
    --
    tx_ds1a_out:        out std_logic_vector(9 downto 0)            -- data stream 1, link A out
                            := (others => '0');                     
    tx_ds2a_out:        out std_logic_vector(9 downto 0)            -- data stream 2, link A out
                            := (others => '0');                     
    tx_ds1b_out:        out std_logic_vector(9 downto 0)            -- data stream 1, link B out
                            := (others => '0');                     
    tx_ds2b_out:        out std_logic_vector(9 downto 0)            -- data stream 2, link B out
                            := (others => '0');                     

    tx_use_dsin:        in std_logic;                               -- 0=use output of VPID inserter, 1=use dsxx_in ports    
    tx_ds1a_in:         in std_logic_vector(9 downto 0);            -- SD Y/C, HD Y, 3G Y, dual-link A Y
    tx_ds2a_in:         in std_logic_vector(9 downto 0);            -- HD C, 3G C, dual-link A C
    tx_ds1b_in:         in std_logic_vector(9 downto 0);            -- dual-link B Y
    tx_ds2b_in:         in std_logic_vector(9 downto 0);            -- dual-link B C
    tx_ce_align_err:    out std_logic := '0';                       --  1 if ce 5/6/5/6 cadence is broken
    tx_slew:            out std_logic;                              -- slew rate control signal for SDI cable driver


    gtp_bufgtpclk:      in std_logic_vector (1 downto 0);           -- Connect to BUFIOs sourced by GTPCLKOUT port of GTP 
    gtp_rxusrclk:       out std_logic;                              -- Connect to RXUSRCLK of GTP
    gtp_rxusrclk2:      out std_logic;                              -- Connect to RXUSRCLK2 of GTP
    gtp_txusrclk:       out std_logic;                              -- Connect to TXUSRCLK of GTP
    gtp_txusrclk2:      out std_logic;                              -- Connect to TXUSRCLK2 of GTP
    gtp_rxreset:        out std_logic;                              -- Connect to RXRESET port of GTP
    gtp_resetdone:      in  std_logic;                              -- Connect to RESETDONE port of GTP
    gtp_rxbufstatus2:   in  std_logic;                              -- Connect to RXBUFSTATUS[2] port of GTP
    gtp_rxcdrreset:     out std_logic := '0';                       -- Connect to RXCDRRESET port of GTP
    gtp_rxbufreset:     out std_logic;                              -- Connect to RXBUFRESET port of GTP
    gtp_rxdata:         in  std_logic_vector(19 downto 0);          -- Connect to RXDATA port of GTP
    gtp_gtpreset_in:    in  std_logic;                              -- A 1 on this input will assert the gtp_reset output
    gtp_gtpreset:       out std_logic;                              -- Connect to GTPRESET port of GTP
    gtp_txbufstatus1:   in  std_logic;                              -- Connect to TXBUFSTATUS[1] of GTP
    gtp_plllkdet:       in  std_logic;                              -- Connect to PLLLKDET of GTP
    gtp_txreset:        out std_logic;                              -- Connect to TXRESET port of GTP
    gtp_txdata:         out std_logic_vector(19 downto 0);          -- Connect to TXDATA port of GTP
    gtp_drpclk:         in  std_logic;                              -- Connecto to clock that drives GTP DCLK
    gtp_drpdo:          in  std_logic_vector(15 downto 0);          -- Connect to DRPDO port on GTP
    gtp_drdy:           in  std_logic;                              -- Connect to DRDY port on GTP
    gtp_daddr:          out std_logic_vector(7 downto 0);           -- Connect to DADDR port on GTP
    gtp_di:             out std_logic_vector(15 downto 0);          -- Connect to DI port on GTP
    gtp_den:            out std_logic;                              -- Connect to DEN port on GTP
    gtp_dwe:            out std_logic;                              -- Connect to DWE port on GTP

--
-- Misc signals
--
    rxusrclk_locked:    out std_logic;                              -- locked signal from  RX usrclk PLL
    txusrclk_locked:    out std_logic;                              -- locked signal from  TX usrclk PLL
   
--
-- Test signals
--
    rx_mode_test:       in  std_logic_vector(1 downto 0);           -- Used to test GTP control module
    test:               in  std_logic_vector(2 downto 0));          -- Used for simulation, for normal operation, set to "000"
end s6_triple_sdi_rxtx_top;                                         -- When test(0) is 1, test(1) is used for the RX bit rate
                                                                    -- detection control instead of the built in RX rate 
                                                                    -- detector. When testing the GTP control function, test(2)
                                                                    -- is set to 1 so that rx_mode_test port can control the 
                                                                    -- rx_mode input of the GTP control module
architecture rtl of s6_triple_sdi_rxtx_top is

--
-- Local constants
--
--
-- The following 3 parameters control the behavior of the SDI mode detector.
-- ERRCNT_WIDTH controls the width of the counter used for the other two
-- parameters. Thus, the default width of 4 is big enough to handle values of
-- up to 15 in the other two parameters. MAX_ERRS_LOCKED specifies how many
-- consecutive received lines with errors are allowed to occur before the RX
-- determines that it is no longer locked to the SDI signal and begins looking
-- for a new SDI mode. MAX_ERRS_UNLOCKED specifies the number of video line
-- times to pause in each SDI mode during search for lock before moving on to the
-- next SDI mode.
--
constant ERRCNT_WIDTH : integer := 4;       -- width of counter tracking lines with errors
constant MAX_ERRS_LOCKED : integer := 15;   -- max lines w/errs when locked
constant MAX_ERRS_UNLOCKED : integer := 2;  -- max lines w/errs during SDI mode search
    
constant NUM_SD_CE : integer := 2;          -- Number of external SD clock enable outputs
constant EDH_ERR_WIDTH : integer := 16;     -- Number of bits in EDH error counter
constant NUM_3G_DRDY : integer   := 2;                -- number of dout_rdy_3G outputs

--
-- Local signals
--
signal tx_mode :            std_logic_vector(1 downto 0);
signal rx_rst_int :         std_logic_vector(0 downto 0);
signal rx_mode_int :        std_logic_vector(1 downto 0);
signal rx_mode0 :           std_logic_vector(1 downto 0);
signal rx_mode1 :           std_logic_vector(1 downto 0);
signal rx_mode_mux0 :       std_logic_vector(1 downto 0);
signal rx_mode_mux1 :       std_logic_vector(1 downto 0);
signal rx_bit_rate_int:     std_logic;
signal rx_m_int :           std_logic;
signal rx_ce_int :          std_logic_vector(1 downto 0);
signal rx_ds1a_int :        std_logic_vector(9 downto 0);
signal rx_ap_flags :        std_logic_vector(4 downto 0);
signal rx_ff_flags :        std_logic_vector(4 downto 0);
signal rx_anc_flags :       std_logic_vector(4 downto 0);
signal tx_rst_int :         std_logic_vector(1 downto 0);
signal tx_out_mode :        std_logic_vector(1 downto 0);
signal tx_eav :             std_logic;
signal tx_sav :             std_logic;
signal tx_eav_mux :         std_logic;
signal tx_sav_mux :         std_logic;
signal tx_eav_int :         std_logic;
signal tx_sav_int :         std_logic;
signal tx_ds1a_mux :        std_logic_vector(9 downto 0);
signal tx_ds1b_mux :        std_logic_vector(9 downto 0);
signal tx_ds2a_mux :        std_logic_vector(9 downto 0);
signal tx_ds2b_mux :        std_logic_vector(9 downto 0);
signal tx_ds1a_int :        std_logic_vector(9 downto 0);
signal tx_ds1b_int :        std_logic_vector(9 downto 0);
signal tx_ds2a_int :        std_logic_vector(9 downto 0);
signal tx_ds2b_int :        std_logic_vector(9 downto 0);
signal tx_ds1a_reg :        std_logic_vector(9 downto 0) := (others => '0');
signal tx_ds1b_reg :        std_logic_vector(9 downto 0) := (others => '0');
signal tx_ds2a_reg :        std_logic_vector(9 downto 0) := (others => '0');
signal tx_ds2b_reg :        std_logic_vector(9 downto 0) := (others => '0');
signal tx_ce_alerr :        std_logic;
signal txpll_reset :        std_logic;
signal tx_bitrate_1 :       std_logic;
signal tx_bitrate_2 :       std_logic;
signal tx_bitrate_3 :       std_logic;
signal tx_bitrate_4 :       std_logic;
signal tx_bitrate_5 :       std_logic;
signal tx_bitrate_6 :       std_logic;
signal tx_bitrate_7 :       std_logic;
signal tx_bitrate_8 :       std_logic;
signal tx_rate_change :     std_logic;
signal tx_rate_change_del : std_logic;
signal tx_fabric_reset :    std_logic;
signal rx_fabric_reset :    std_logic;
signal gtpreset:            std_logic;
signal tx0_slew:            std_logic;
signal tx1_slew:            std_logic;
signal rx0_m_int:           std_logic;
signal rx1_m_int:           std_logic;
signal rx0_fabric_reset:    std_logic;
signal rx1_fabric_reset:    std_logic;
signal tx0_fabric_reset:    std_logic;
signal tx1_fabric_reset:    std_logic;
signal gtp_tr0_reset:       std_logic;
signal gtp_tr1_reset:       std_logic;
signal gtp_tr0_rxreset:     std_logic;
signal gtp_tr1_rxreset:     std_logic;
signal gtp_tr0_rxbufreset:  std_logic;
signal gtp_tr1_rxbufreset:  std_logic;
signal gtp_tr0_rxcdrreset:  std_logic;
signal gtp_tr1_rxcdrreset:  std_logic;
signal gtp_tr0_txreset:     std_logic;
signal gtp_tr1_txreset:     std_logic;
signal triple_rx_reset :    std_logic;

begin

    txpll_reset <=  '0' when gtp_plllkdet = '1' else '1';
    
--------------------------------------------------------------------------------
-- RX Section
--
-- GTP RX user clock generator 

    gtp_usrclk_gen_pll_rx: entity work.gtp_usrclk_gen_pll  
        port map(
           gtpoutclk        => gtp_bufgtpclk(1),     
           pll_reset_in     => '0',

           usrclk           => gtp_rxusrclk,         
           usrclk2          => gtp_rxusrclk2,        
           pipe_clk         => open,       
           pll_locked_out   => rxusrclk_locked 
     );
     
    RSTMOD0 : entity work.triple_sdi_reset
        generic map (
            NUM_OUTS    => 1)
        port map (
            clk         => rxpipeclk,
            rst_in      => rx_rst,
            rst_out     => rx_rst_int);
            
    rx_bit_rate_int <= test(1) when test(0) = '1' else rx_m_int;
    triple_rx_reset <= '1' when rx_fabric_reset = '1' or rx_rst_int(0) = '1' else '0'; 

    SDIRX1 : entity work.triple_sdi_rx_s6gtp
        generic map (
            NUM_SD_CE           => NUM_SD_CE,
            NUM_3G_DRDY         => NUM_3G_DRDY)
        port map(
            clk                 => rxpipeclk,
            rst                 => triple_rx_reset,
            data_in             => gtp_rxdata,
            frame_en            => '1',
            bit_rate            => rx_bit_rate_int,
            mode_enable         => rx_mode_en, 
            mode                => rx_mode_int,
            mode_HD             => rx_mode_HD,
            mode_SD             => rx_mode_SD,
            mode_3G             => rx_mode_3G,
            mode_locked         => rx_mode_locked,
            t_locked            => rx_t_locked,
            t_family            => rx_t_family,
            t_rate              => rx_t_rate ,
            t_scan              => rx_t_scan ,
            level_b_3G          => rx_level_b_3G,
            ce_sd               => rx_ce_int,
            nsp                 => rx_nsp,
            ln_a                => rx_line_a,
            a_vpid              => rx_a_vpid,
            a_vpid_valid        => rx_a_vpid_valid,
            b_vpid              => rx_b_vpid,
            b_vpid_valid        => rx_b_vpid_valid,
            crc_err_a           => rx_crc_err_a,
            ds1_a                => rx_ds1a_int,
            ds2_a                => rx_ds2a,
            eav                 => rx_eav,
            sav                 => rx_sav,
            trs                 => rx_trs,
            ln_b                => rx_line_b,
            dout_rdy_3G         => rx_dout_rdy_3G,
            crc_err_b           => rx_crc_err_b,
            ds1_b                => rx_ds1b,
            ds2_b                => rx_ds2b);

    rx_mode <= rx_mode_int;
    rx_ce_sd <= rx_ce_int(1);
    rx_ds1a <= rx_ds1a_int;
    
--
-- SD-SDI EDH processor
--
    EDH : entity work.edh_processor
        generic map (
            ERROR_COUNT_WIDTH   => EDH_ERR_WIDTH)
        port map (
            clk                 => rxpipeclk,
            ce                  => rx_ce_int(0),
            rst                 => rx_rst_int(0),
            vid_in              => rx_ds1a_int,
            reacquire           => '0',
            en_sync_switch      => '1',
            en_trs_blank        => '0',
            anc_idh_local       => '0',
            anc_ues_local       => '0',
            ap_idh_local        => '0',
            ff_idh_local        => '0',
            errcnt_flg_en       => rx_edh_errcnt_en,
            clr_errcnt          => rx_edh_clr_errcnt,
            receive_mode        => '1',
            vid_out             => open,
            std                 => open,
            std_locked          => open,
            trs                 => open,
            field               => open,
            v_blank             => open,
            h_blank             => open,
            horz_count          => open,
            vert_count          => open,
            sync_switch         => open,
            locked              => open,
            eav_next            => open,
            sav_next            => open,
            xyz_word            => open,
            anc_next            => open,
            edh_next            => open,
            rx_ap_flags         => rx_edh_ap_flags,
            rx_ff_flags         => rx_edh_ff_flags,
            rx_anc_flags        => rx_edh_anc_flags,
            ap_flags            => rx_ap_flags,
            ff_flags            => rx_ff_flags,
            anc_flags           => rx_anc_flags,
            packet_flags        => rx_edh_packet_flags,
            errcnt              => rx_edh_errcnt,
            edh_packet          => open);

    rx_edh_ap <= rx_ap_flags(0);
    rx_edh_ff <= rx_ff_flags(0);
    rx_edh_anc <= rx_anc_flags(0);

--------------------------------------------------------------------------------
-- TX Section
--
-- GTP TX user clock generator.
  gtp_usrclk_gen_pll_tx : entity work.gtp_usrclk_gen_pll   
  port map(
    gtpoutclk       => gtp_bufgtpclk(0),      
    pll_reset_in    => txpll_reset, 

    usrclk          => gtp_txusrclk,         
    usrclk2         => gtp_txusrclk2,        
    pipe_clk        => open,       
    pll_locked_out  => txusrclk_locked 
  );
  
    RSTMOD1 : entity work.triple_sdi_reset
        generic map (
            NUM_OUTS    => 2)
        port map (
            clk         => txpipeclk,
            rst_in      => tx_fabric_reset,
            rst_out     => tx_rst_int);


--
-- SMPTE 352 VPID packet insertion module
--
    VPIDINS : entity work.triple_sdi_vpid_insert
    port map (
        clk             => txpipeclk,
        ce              => tx_ce(0),
        din_rdy         => tx_din_rdy,
        rst             => tx_rst_int(0),
        sdi_mode        => tx_mode,
        level           => tx_level_b_3G,
        enable          => tx_insert_vpid,
        overwrite       => tx_overwrite_vpid,
        byte1           => tx_vpid_byte1,
        byte2           => tx_vpid_byte2,
        byte3           => tx_vpid_byte3,
        byte4a          => tx_vpid_byte4a,
        byte4b          => tx_vpid_byte4b,
        ln_a            => tx_line_a,
        ln_b            => tx_line_b,
        line_f1         => tx_vpid_line_f1,
        line_f2         => tx_vpid_line_f2,
        line_f2_en      => tx_vpid_line_f2_en,
        a_y_in          => tx_video_a_y_in,
        a_c_in          => tx_video_a_c_in,
        b_y_in          => tx_video_b_y_in,
        b_c_in          => tx_video_b_c_in,
        ds1a_out        => tx_ds1a_int,
        ds2a_out        => tx_ds2a_int,
        ds1b_out        => tx_ds1b_int,
        ds2b_out        => tx_ds2b_int,
        eav_out         => tx_eav_int,
        sav_out         => tx_sav_int,
        out_mode        => tx_out_mode);

    process(txpipeclk)
    begin
        if rising_edge(txpipeclk) then
            if tx_ce(0) = '1' and tx_din_rdy = '1' then
                tx_ds1a_out <= tx_ds1a_int;
                tx_ds2a_out <= tx_ds2a_int;
                tx_ds1b_out <= tx_ds1b_int;
                tx_ds2b_out <= tx_ds2b_int;
            end if;
        end if;
    end process;

--
-- Input registers for data streams
--
    process(txpipeclk)
    begin
        if rising_edge(txpipeclk) then
            if tx_ce(0) = '1' and tx_din_rdy = '1' then
                tx_ds1a_reg <= tx_ds1a_in;
                tx_ds2a_reg <= tx_ds2a_in;
                tx_ds1b_reg <= tx_ds1b_in;
                tx_ds2b_reg <= tx_ds2b_in;
            end if;
        end if;
    end process;

--
-- This module generates the eav and sav timing signals from the input data streams.
--
    TRS : entity work.trsgen
    port map (
        clk             => txpipeclk,
        ce              => tx_ce(1),
        din_rdy         => tx_din_rdy,
        video           => tx_ds1a_reg,
        eav             => tx_eav,
        sav             => tx_sav);

--
-- This mux selects the internal data stream and timing signals when use_dsin=0
-- or the input data streams and timing signals generates by the trsgen module
-- when use_dsin=1.
--
    process(tx_use_dsin, tx_eav_int, tx_eav, tx_sav_int, tx_sav, tx_ds1a_int, tx_ds1a_reg, 
            tx_ds1b_int, tx_ds1b_reg, tx_ds2a_int, tx_ds2a_reg, tx_ds2b_int, tx_ds2b_reg)
    begin
        if tx_use_dsin = '1' then
            tx_eav_mux  <= tx_eav;
            tx_sav_mux  <= tx_sav;
            tx_ds1a_mux <= tx_ds1a_reg;
            tx_ds2a_mux <= tx_ds2a_reg;
            tx_ds1b_mux <= tx_ds1b_reg;
            tx_ds2b_mux <= tx_ds2b_reg;
        else
            tx_eav_mux  <= tx_eav_int;
            tx_sav_mux  <= tx_sav_int;
            tx_ds1a_mux <= tx_ds1a_int;
            tx_ds2a_mux <= tx_ds2a_int;
            tx_ds1b_mux <= tx_ds1b_int;
            tx_ds2b_mux <= tx_ds2b_int;
        end if;
    end process;

--
-- This is the SDI TX output module. It optionally inserts line numbers,
-- CRC values, and EDH packets then scrambles the data. For SD-SDI, it does an
-- 11X bit replication to transmit the 270 Mb/s data at 2.97 Mb/s.
--
    TXOUT : entity work.triple_sdi_tx_output_20b
    port map (
        clk             => txpipeclk,
        din_rdy         => tx_din_rdy,
        ce              => tx_ce(2 downto 1),
        rst             => tx_rst_int(1),
        mode            => tx_out_mode,
        ds1a            => tx_ds1a_mux,
        ds2a            => tx_ds2a_mux,
        ds1b            => tx_ds1b_mux,
        ds2b            => tx_ds2b_mux,
        insert_crc      => tx_insert_crc,
        insert_ln       => tx_insert_ln,
        insert_edh      => tx_insert_edh,
        ln_a            => tx_line_a,
        ln_b            => tx_line_b,
        eav             => tx_eav_mux,
        sav             => tx_sav_mux,
        txdata          => gtp_txdata,
        ce_align_err    => tx_ce_alerr);


    process(txpipeclk)
    begin
        if rising_edge(txpipeclk) then
            tx_ce_align_err <= tx_ce_alerr;
        end if;
    end process;

-- rate change pulse delay for gtp_reset
   process (txpipeclk)
   begin
        if rising_edge(txpipeclk) then
             tx_bitrate_1 <= tx_bit_rate;
             tx_bitrate_2 <= tx_bitrate_1;
             tx_bitrate_3 <= tx_bitrate_2;
             tx_bitrate_4 <= tx_bitrate_3; 
             tx_bitrate_5 <= tx_bitrate_4; 
             tx_bitrate_6 <= tx_bitrate_5; 
             tx_bitrate_7 <= tx_bitrate_6; 
             tx_bitrate_8 <= tx_bitrate_7;
             if tx_bitrate_7 /= tx_bitrate_2 then
                 tx_rate_change <= '1';
             else
                 tx_rate_change <= '0';
             end if; 
             if tx_bitrate_8  /= tx_bitrate_7 then
                 tx_rate_change_del  <=  '1';
             else
                 tx_rate_change_del  <=  '0';
             end if;
         end if;
    end process;
    gtp_gtpreset <= '1' when gtpreset = '1' or tx_rate_change_del = '1' else '0';
   

--------------------------------------------------------------------------------
-- GTP Control Section
--
--
-- Assign control module inputs and outputs based on the transciever_id 
--   
-- rx_mode_in is from secondary channel
-- rx_mode_int is from this channel 
-- rx_mode is this channel's mode output
-- rx_mode0 is tranceiver 0's mode
-- rx_mode1 is tranceiver 1's mode  
    process (transceiver_id, rx_mode_in, rx_mode_int, tx_mode1, tx1_slew, 
             rx1_m_int, rx1_fabric_reset, tx1_fabric_reset, gtp_tr1_reset, 
             gtp_tr1_rxreset, gtp_tr1_rxbufreset, gtp_tr1_rxcdrreset, gtp_tr1_txreset, 
             tx_mode0, tx0_slew, rx0_m_int, rx0_fabric_reset, tx0_fabric_reset,   
             gtp_tr0_reset, gtp_tr0_rxreset, gtp_tr0_rxbufreset, gtp_tr0_rxcdrreset, 
             gtp_tr0_txreset)               
    begin
      if transceiver_id = '1' then
        rx_mode0  <= rx_mode_in ;
        rx_mode1  <= rx_mode_int;
        tx_mode   <= tx_mode1;
        tx_slew         <= tx1_slew          ;
        rx_m_int        <= rx1_m_int         ;
        rx_fabric_reset <= rx1_fabric_reset  ;
        tx_fabric_reset <= tx1_fabric_reset  ;
        gtpreset        <= gtp_tr1_reset     ;   
        gtp_rxreset     <= gtp_tr1_rxreset   ;  
        gtp_rxbufreset  <= gtp_tr1_rxbufreset; 
        gtp_rxcdrreset  <= gtp_tr1_rxcdrreset; 
        gtp_txreset     <= gtp_tr1_txreset   ;   
      else
        rx_mode0  <=  rx_mode_int;
        rx_mode1  <=  rx_mode_in ;
        tx_mode   <=  tx_mode0;
        tx_slew         <= tx0_slew            ;
        rx_m_int        <= rx0_m_int           ;
        rx_fabric_reset <= rx0_fabric_reset    ;
        tx_fabric_reset <= tx0_fabric_reset    ;
        gtpreset        <= gtp_tr0_reset       ;
        gtp_rxreset     <= gtp_tr0_rxreset     ;
        gtp_rxbufreset  <= gtp_tr0_rxbufreset  ;
        gtp_rxcdrreset  <= gtp_tr0_rxcdrreset  ;
        gtp_txreset     <= gtp_tr0_txreset     ; 
      end if;
    end process;

    rx_mode_mux0 <= rx_mode_test when test(2) = '1' else rx_mode0;
    rx_mode_mux1 <= rx_mode_test when test(2) = '1' else rx_mode1;

    GTPCTRL : entity work.s6gtp_sdi_control
        generic map (
            RATE_REFCLK_FREQ    => DRPCLK_FREQ)
        port map (
            dclk               => gtp_drpclk,
            rate_refclk        => gtp_drpclk,
            rx0_usrclk         => rxpipeclk,
            rx1_usrclk         => rxpipeclk,
            tx0_usrclk         => txpipeclk,
            tx1_usrclk         => txpipeclk,   
            drst               => '0',
    
            rx0_mode           => rx_mode_mux0,            
            rx1_mode           => rx_mode_mux1,
            tx0_mode           => tx_mode0,
            tx1_mode           => tx_mode1,

            tx0_slew           => tx0_slew,
            tx1_slew           => tx1_slew, 

            rx0_rate           => rx0_m_int,
            rx1_rate           => rx1_m_int,

            gtp_reset0_in      => gtp_gtpreset_in,
            gtp_reset1_in      => gtp_gtpreset_in,
            clocks_stable      => '1',

            rx0_pcs_reset      => '0',
            rx0_cdr_reset      => '0',
            rx0_fabric_reset   => rx0_fabric_reset,

            rx1_pcs_reset      => '0',
            rx1_cdr_reset      => '0',
            rx1_fabric_reset   => rx1_fabric_reset,

            tx0_reset          => tx_rst,
            tx0_fabric_reset   => tx0_fabric_reset,
            tx1_reset          => tx_rst,
            tx1_fabric_reset   => tx1_fabric_reset,   
    
            daddr              => gtp_daddr,
            den                => gtp_den,
            di                 => gtp_di,
            drpo               => gtp_drpdo,
            drdy               => gtp_drdy,
            dwe                => gtp_dwe,

            txbufstatus0_b1    => gtp_txbufstatus1,
            txbufstatus1_b1    => gtp_txbufstatus1,
            rxbufstatus0_b2    => gtp_rxbufstatus2,
            rxbufstatus1_b2    => gtp_rxbufstatus2,

            gtpreset0          => gtp_tr0_reset,
            gtpreset1          => gtp_tr1_reset,

            resetdone0         => gtp_resetdone,
            rxreset0           => gtp_tr0_rxreset   ,
            rxbufreset0        => gtp_tr0_rxbufreset,
            rxcdrreset0        => gtp_tr0_rxcdrreset,
    
            resetdone1         => gtp_resetdone,
            rxreset1           => gtp_tr1_rxreset   ,
            rxbufreset1        => gtp_tr1_rxbufreset,
            rxcdrreset1        => gtp_tr1_rxcdrreset,

            txreset0           => gtp_tr0_txreset,
            txreset1           => gtp_tr1_txreset
   );

    rx_bit_rate <= rx_m_int;

end rtl;

