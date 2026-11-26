--------------------------------------------------------------------------------
--    This file is owned and controlled by Xilinx and must be used solely     --
--    for design, simulation, implementation and creation of design files     --
--    limited to Xilinx devices or technologies. Use with non-Xilinx          --
--    devices or technologies is expressly prohibited and immediately         --
--    terminates your license.                                                --
--                                                                            --
--    XILINX IS PROVIDING THIS DESIGN, CODE, OR INFORMATION "AS IS" SOLELY    --
--    FOR USE IN DEVELOPING PROGRAMS AND SOLUTIONS FOR XILINX DEVICES.  BY    --
--    PROVIDING THIS DESIGN, CODE, OR INFORMATION AS ONE POSSIBLE             --
--    IMPLEMENTATION OF THIS FEATURE, APPLICATION OR STANDARD, XILINX IS      --
--    MAKING NO REPRESENTATION THAT THIS IMPLEMENTATION IS FREE FROM ANY      --
--    CLAIMS OF INFRINGEMENT, AND YOU ARE RESPONSIBLE FOR OBTAINING ANY       --
--    RIGHTS YOU MAY REQUIRE FOR YOUR IMPLEMENTATION.  XILINX EXPRESSLY       --
--    DISCLAIMS ANY WARRANTY WHATSOEVER WITH RESPECT TO THE ADEQUACY OF THE   --
--    IMPLEMENTATION, INCLUDING BUT NOT LIMITED TO ANY WARRANTIES OR          --
--    REPRESENTATIONS THAT THIS IMPLEMENTATION IS FREE FROM CLAIMS OF         --
--    INFRINGEMENT, IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A   --
--    PARTICULAR PURPOSE.                                                     --
--                                                                            --
--    Xilinx products are not intended for use in life support appliances,    --
--    devices, or systems.  Use in such applications are expressly            --
--    prohibited.                                                             --
--                                                                            --
--    (c) Copyright 1995-2013 Xilinx, Inc.                                    --
--    All rights reserved.                                                    --
--------------------------------------------------------------------------------

--------------------------------------------------------------------------------
--    Generated from core with identifier:                                    --
--    xilinx.com:ip:v_triple_sdi_spartan_6:1.0                                --
--                                                                            --
--    Triple-rate SDI RX/TX interface supporting SD-SDI, HD-SDI, and 3G-SDI   --
--------------------------------------------------------------------------------
-- Source Code Wrapper
-- This file is provided to wrap around the source code (if appropriate)

LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

LIBRARY work;
USE work.s6_triple_sdi_rxtx_top;

ENTITY SDI_Core IS
  PORT (
    transceiver_id : IN STD_LOGIC;
    rxpipeclk : IN STD_LOGIC;
    rx_rst : IN STD_LOGIC;
    rx_frame_en : IN STD_LOGIC;
    rx_mode_in : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
    rx_mode_en : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
    rx_mode : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
    rx_mode_HD : OUT STD_LOGIC;
    rx_mode_SD : OUT STD_LOGIC;
    rx_mode_3G : OUT STD_LOGIC;
    rx_mode_locked : OUT STD_LOGIC;
    rx_bit_rate : OUT STD_LOGIC;
    rx_t_locked : OUT STD_LOGIC;
    rx_t_family : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    rx_t_rate : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    rx_t_scan : OUT STD_LOGIC;
    rx_level_b_3G : OUT STD_LOGIC;
    rx_ce_sd : OUT STD_LOGIC;
    rx_nsp : OUT STD_LOGIC;
    rx_line_a : OUT STD_LOGIC_VECTOR(10 DOWNTO 0);
    rx_a_vpid : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
    rx_a_vpid_valid : OUT STD_LOGIC;
    rx_b_vpid : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
    rx_b_vpid_valid : OUT STD_LOGIC;
    rx_crc_err_a : OUT STD_LOGIC;
    rx_ds1a : OUT STD_LOGIC_VECTOR(9 DOWNTO 0);
    rx_ds2a : OUT STD_LOGIC_VECTOR(9 DOWNTO 0);
    rx_eav : OUT STD_LOGIC;
    rx_sav : OUT STD_LOGIC;
    rx_trs : OUT STD_LOGIC;
    rx_line_b : OUT STD_LOGIC_VECTOR(10 DOWNTO 0);
    rx_dout_rdy_3G : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
    rx_crc_err_b : OUT STD_LOGIC;
    rx_ds1b : OUT STD_LOGIC_VECTOR(9 DOWNTO 0);
    rx_ds2b : OUT STD_LOGIC_VECTOR(9 DOWNTO 0);
    rx_edh_errcnt_en : IN STD_LOGIC_VECTOR(15 DOWNTO 0);
    rx_edh_clr_errcnt : IN STD_LOGIC;
    rx_edh_ap : OUT STD_LOGIC;
    rx_edh_ff : OUT STD_LOGIC;
    rx_edh_anc : OUT STD_LOGIC;
    rx_edh_ap_flags : OUT STD_LOGIC_VECTOR(4 DOWNTO 0);
    rx_edh_ff_flags : OUT STD_LOGIC_VECTOR(4 DOWNTO 0);
    rx_edh_anc_flags : OUT STD_LOGIC_VECTOR(4 DOWNTO 0);
    rx_edh_packet_flags : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
    rx_edh_errcnt : OUT STD_LOGIC_VECTOR(15 DOWNTO 0);
    txpipeclk : IN STD_LOGIC;
    tx_rst : IN STD_LOGIC;
    tx_ce : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
    tx_din_rdy : IN STD_LOGIC;
    tx_mode0 : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
    tx_mode1 : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
    tx_bit_rate : IN STD_LOGIC;
    tx_level_b_3G : IN STD_LOGIC;
    tx_insert_crc : IN STD_LOGIC;
    tx_insert_ln : IN STD_LOGIC;
    tx_insert_edh : IN STD_LOGIC;
    tx_insert_vpid : IN STD_LOGIC;
    tx_overwrite_vpid : IN STD_LOGIC;
    tx_video_a_y_in : IN STD_LOGIC_VECTOR(9 DOWNTO 0);
    tx_video_a_c_in : IN STD_LOGIC_VECTOR(9 DOWNTO 0);
    tx_video_b_y_in : IN STD_LOGIC_VECTOR(9 DOWNTO 0);
    tx_video_b_c_in : IN STD_LOGIC_VECTOR(9 DOWNTO 0);
    tx_line_a : IN STD_LOGIC_VECTOR(10 DOWNTO 0);
    tx_line_b : IN STD_LOGIC_VECTOR(10 DOWNTO 0);
    tx_vpid_byte1 : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
    tx_vpid_byte2 : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
    tx_vpid_byte3 : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
    tx_vpid_byte4a : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
    tx_vpid_byte4b : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
    tx_vpid_line_f1 : IN STD_LOGIC_VECTOR(10 DOWNTO 0);
    tx_vpid_line_f2 : IN STD_LOGIC_VECTOR(10 DOWNTO 0);
    tx_vpid_line_f2_en : IN STD_LOGIC;
    tx_ds1a_out : OUT STD_LOGIC_VECTOR(9 DOWNTO 0);
    tx_ds2a_out : OUT STD_LOGIC_VECTOR(9 DOWNTO 0);
    tx_ds1b_out : OUT STD_LOGIC_VECTOR(9 DOWNTO 0);
    tx_ds2b_out : OUT STD_LOGIC_VECTOR(9 DOWNTO 0);
    tx_use_dsin : IN STD_LOGIC;
    tx_ds1a_in : IN STD_LOGIC_VECTOR(9 DOWNTO 0);
    tx_ds2a_in : IN STD_LOGIC_VECTOR(9 DOWNTO 0);
    tx_ds1b_in : IN STD_LOGIC_VECTOR(9 DOWNTO 0);
    tx_ds2b_in : IN STD_LOGIC_VECTOR(9 DOWNTO 0);
    tx_ce_align_err : OUT STD_LOGIC;
    tx_slew : OUT STD_LOGIC;
    gtp_bufgtpclk : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
    gtp_rxusrclk : OUT STD_LOGIC;
    gtp_rxusrclk2 : OUT STD_LOGIC;
    gtp_txusrclk : OUT STD_LOGIC;
    gtp_txusrclk2 : OUT STD_LOGIC;
    gtp_rxreset : OUT STD_LOGIC;
    gtp_resetdone : IN STD_LOGIC;
    gtp_rxbufstatus2 : IN STD_LOGIC;
    gtp_rxcdrreset : OUT STD_LOGIC;
    gtp_rxbufreset : OUT STD_LOGIC;
    gtp_rxdata : IN STD_LOGIC_VECTOR(19 DOWNTO 0);
    gtp_gtpreset_in : IN STD_LOGIC;
    gtp_gtpreset : OUT STD_LOGIC;
    gtp_txbufstatus1 : IN STD_LOGIC;
    gtp_plllkdet : IN STD_LOGIC;
    gtp_txreset : OUT STD_LOGIC;
    gtp_txdata : OUT STD_LOGIC_VECTOR(19 DOWNTO 0);
    gtp_drpclk : IN STD_LOGIC;
    gtp_drpdo : IN STD_LOGIC_VECTOR(15 DOWNTO 0);
    gtp_drdy : IN STD_LOGIC;
    gtp_daddr : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
    gtp_di : OUT STD_LOGIC_VECTOR(15 DOWNTO 0);
    gtp_den : OUT STD_LOGIC;
    gtp_dwe : OUT STD_LOGIC;
    rxusrclk_locked : OUT STD_LOGIC;
    txusrclk_locked : OUT STD_LOGIC;
    rx_mode_test : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
    test : IN STD_LOGIC_VECTOR(2 DOWNTO 0)
  );
END SDI_Core;

ARCHITECTURE spartan6 OF SDI_Core IS

  COMPONENT s6_triple_sdi_rxtx_top IS
    GENERIC (
      DRPCLK_FREQ : INTEGER
    );
    PORT (
      transceiver_id : IN STD_LOGIC;
      rxpipeclk : IN STD_LOGIC;
      rx_rst : IN STD_LOGIC;
      rx_frame_en : IN STD_LOGIC;
      rx_mode_in : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
      rx_mode_en : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
      rx_mode : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
      rx_mode_HD : OUT STD_LOGIC;
      rx_mode_SD : OUT STD_LOGIC;
      rx_mode_3G : OUT STD_LOGIC;
      rx_mode_locked : OUT STD_LOGIC;
      rx_bit_rate : OUT STD_LOGIC;
      rx_t_locked : OUT STD_LOGIC;
      rx_t_family : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
      rx_t_rate : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
      rx_t_scan : OUT STD_LOGIC;
      rx_level_b_3G : OUT STD_LOGIC;
      rx_ce_sd : OUT STD_LOGIC;
      rx_nsp : OUT STD_LOGIC;
      rx_line_a : OUT STD_LOGIC_VECTOR(10 DOWNTO 0);
      rx_a_vpid : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
      rx_a_vpid_valid : OUT STD_LOGIC;
      rx_b_vpid : OUT STD_LOGIC_VECTOR(31 DOWNTO 0);
      rx_b_vpid_valid : OUT STD_LOGIC;
      rx_crc_err_a : OUT STD_LOGIC;
      rx_ds1a : OUT STD_LOGIC_VECTOR(9 DOWNTO 0);
      rx_ds2a : OUT STD_LOGIC_VECTOR(9 DOWNTO 0);
      rx_eav : OUT STD_LOGIC;
      rx_sav : OUT STD_LOGIC;
      rx_trs : OUT STD_LOGIC;
      rx_line_b : OUT STD_LOGIC_VECTOR(10 DOWNTO 0);
      rx_dout_rdy_3G : OUT STD_LOGIC_VECTOR(1 DOWNTO 0);
      rx_crc_err_b : OUT STD_LOGIC;
      rx_ds1b : OUT STD_LOGIC_VECTOR(9 DOWNTO 0);
      rx_ds2b : OUT STD_LOGIC_VECTOR(9 DOWNTO 0);
      rx_edh_errcnt_en : IN STD_LOGIC_VECTOR(15 DOWNTO 0);
      rx_edh_clr_errcnt : IN STD_LOGIC;
      rx_edh_ap : OUT STD_LOGIC;
      rx_edh_ff : OUT STD_LOGIC;
      rx_edh_anc : OUT STD_LOGIC;
      rx_edh_ap_flags : OUT STD_LOGIC_VECTOR(4 DOWNTO 0);
      rx_edh_ff_flags : OUT STD_LOGIC_VECTOR(4 DOWNTO 0);
      rx_edh_anc_flags : OUT STD_LOGIC_VECTOR(4 DOWNTO 0);
      rx_edh_packet_flags : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
      rx_edh_errcnt : OUT STD_LOGIC_VECTOR(15 DOWNTO 0);
      txpipeclk : IN STD_LOGIC;
      tx_rst : IN STD_LOGIC;
      tx_ce : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
      tx_din_rdy : IN STD_LOGIC;
      tx_mode0 : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
      tx_mode1 : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
      tx_bit_rate : IN STD_LOGIC;
      tx_level_b_3G : IN STD_LOGIC;
      tx_insert_crc : IN STD_LOGIC;
      tx_insert_ln : IN STD_LOGIC;
      tx_insert_edh : IN STD_LOGIC;
      tx_insert_vpid : IN STD_LOGIC;
      tx_overwrite_vpid : IN STD_LOGIC;
      tx_video_a_y_in : IN STD_LOGIC_VECTOR(9 DOWNTO 0);
      tx_video_a_c_in : IN STD_LOGIC_VECTOR(9 DOWNTO 0);
      tx_video_b_y_in : IN STD_LOGIC_VECTOR(9 DOWNTO 0);
      tx_video_b_c_in : IN STD_LOGIC_VECTOR(9 DOWNTO 0);
      tx_line_a : IN STD_LOGIC_VECTOR(10 DOWNTO 0);
      tx_line_b : IN STD_LOGIC_VECTOR(10 DOWNTO 0);
      tx_vpid_byte1 : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
      tx_vpid_byte2 : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
      tx_vpid_byte3 : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
      tx_vpid_byte4a : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
      tx_vpid_byte4b : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
      tx_vpid_line_f1 : IN STD_LOGIC_VECTOR(10 DOWNTO 0);
      tx_vpid_line_f2 : IN STD_LOGIC_VECTOR(10 DOWNTO 0);
      tx_vpid_line_f2_en : IN STD_LOGIC;
      tx_ds1a_out : OUT STD_LOGIC_VECTOR(9 DOWNTO 0);
      tx_ds2a_out : OUT STD_LOGIC_VECTOR(9 DOWNTO 0);
      tx_ds1b_out : OUT STD_LOGIC_VECTOR(9 DOWNTO 0);
      tx_ds2b_out : OUT STD_LOGIC_VECTOR(9 DOWNTO 0);
      tx_use_dsin : IN STD_LOGIC;
      tx_ds1a_in : IN STD_LOGIC_VECTOR(9 DOWNTO 0);
      tx_ds2a_in : IN STD_LOGIC_VECTOR(9 DOWNTO 0);
      tx_ds1b_in : IN STD_LOGIC_VECTOR(9 DOWNTO 0);
      tx_ds2b_in : IN STD_LOGIC_VECTOR(9 DOWNTO 0);
      tx_ce_align_err : OUT STD_LOGIC;
      tx_slew : OUT STD_LOGIC;
      gtp_bufgtpclk : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
      gtp_rxusrclk : OUT STD_LOGIC;
      gtp_rxusrclk2 : OUT STD_LOGIC;
      gtp_txusrclk : OUT STD_LOGIC;
      gtp_txusrclk2 : OUT STD_LOGIC;
      gtp_rxreset : OUT STD_LOGIC;
      gtp_resetdone : IN STD_LOGIC;
      gtp_rxbufstatus2 : IN STD_LOGIC;
      gtp_rxcdrreset : OUT STD_LOGIC;
      gtp_rxbufreset : OUT STD_LOGIC;
      gtp_rxdata : IN STD_LOGIC_VECTOR(19 DOWNTO 0);
      gtp_gtpreset_in : IN STD_LOGIC;
      gtp_gtpreset : OUT STD_LOGIC;
      gtp_txbufstatus1 : IN STD_LOGIC;
      gtp_plllkdet : IN STD_LOGIC;
      gtp_txreset : OUT STD_LOGIC;
      gtp_txdata : OUT STD_LOGIC_VECTOR(19 DOWNTO 0);
      gtp_drpclk : IN STD_LOGIC;
      gtp_drpdo : IN STD_LOGIC_VECTOR(15 DOWNTO 0);
      gtp_drdy : IN STD_LOGIC;
      gtp_daddr : OUT STD_LOGIC_VECTOR(7 DOWNTO 0);
      gtp_di : OUT STD_LOGIC_VECTOR(15 DOWNTO 0);
      gtp_den : OUT STD_LOGIC;
      gtp_dwe : OUT STD_LOGIC;
      rxusrclk_locked : OUT STD_LOGIC;
      txusrclk_locked : OUT STD_LOGIC;
      rx_mode_test : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
      test : IN STD_LOGIC_VECTOR(2 DOWNTO 0)
    );
  END COMPONENT s6_triple_sdi_rxtx_top;

BEGIN

  U0 : s6_triple_sdi_rxtx_top
    GENERIC MAP (
      DRPCLK_FREQ => 27000000
    )
    PORT MAP (
      transceiver_id => transceiver_id,
      rxpipeclk => rxpipeclk,
      rx_rst => rx_rst,
      rx_frame_en => rx_frame_en,
      rx_mode_in => rx_mode_in,
      rx_mode_en => rx_mode_en,
      rx_mode => rx_mode,
      rx_mode_HD => rx_mode_HD,
      rx_mode_SD => rx_mode_SD,
      rx_mode_3G => rx_mode_3G,
      rx_mode_locked => rx_mode_locked,
      rx_bit_rate => rx_bit_rate,
      rx_t_locked => rx_t_locked,
      rx_t_family => rx_t_family,
      rx_t_rate => rx_t_rate,
      rx_t_scan => rx_t_scan,
      rx_level_b_3G => rx_level_b_3G,
      rx_ce_sd => rx_ce_sd,
      rx_nsp => rx_nsp,
      rx_line_a => rx_line_a,
      rx_a_vpid => rx_a_vpid,
      rx_a_vpid_valid => rx_a_vpid_valid,
      rx_b_vpid => rx_b_vpid,
      rx_b_vpid_valid => rx_b_vpid_valid,
      rx_crc_err_a => rx_crc_err_a,
      rx_ds1a => rx_ds1a,
      rx_ds2a => rx_ds2a,
      rx_eav => rx_eav,
      rx_sav => rx_sav,
      rx_trs => rx_trs,
      rx_line_b => rx_line_b,
      rx_dout_rdy_3G => rx_dout_rdy_3G,
      rx_crc_err_b => rx_crc_err_b,
      rx_ds1b => rx_ds1b,
      rx_ds2b => rx_ds2b,
      rx_edh_errcnt_en => rx_edh_errcnt_en,
      rx_edh_clr_errcnt => rx_edh_clr_errcnt,
      rx_edh_ap => rx_edh_ap,
      rx_edh_ff => rx_edh_ff,
      rx_edh_anc => rx_edh_anc,
      rx_edh_ap_flags => rx_edh_ap_flags,
      rx_edh_ff_flags => rx_edh_ff_flags,
      rx_edh_anc_flags => rx_edh_anc_flags,
      rx_edh_packet_flags => rx_edh_packet_flags,
      rx_edh_errcnt => rx_edh_errcnt,
      txpipeclk => txpipeclk,
      tx_rst => tx_rst,
      tx_ce => tx_ce,
      tx_din_rdy => tx_din_rdy,
      tx_mode0 => tx_mode0,
      tx_mode1 => tx_mode1,
      tx_bit_rate => tx_bit_rate,
      tx_level_b_3G => tx_level_b_3G,
      tx_insert_crc => tx_insert_crc,
      tx_insert_ln => tx_insert_ln,
      tx_insert_edh => tx_insert_edh,
      tx_insert_vpid => tx_insert_vpid,
      tx_overwrite_vpid => tx_overwrite_vpid,
      tx_video_a_y_in => tx_video_a_y_in,
      tx_video_a_c_in => tx_video_a_c_in,
      tx_video_b_y_in => tx_video_b_y_in,
      tx_video_b_c_in => tx_video_b_c_in,
      tx_line_a => tx_line_a,
      tx_line_b => tx_line_b,
      tx_vpid_byte1 => tx_vpid_byte1,
      tx_vpid_byte2 => tx_vpid_byte2,
      tx_vpid_byte3 => tx_vpid_byte3,
      tx_vpid_byte4a => tx_vpid_byte4a,
      tx_vpid_byte4b => tx_vpid_byte4b,
      tx_vpid_line_f1 => tx_vpid_line_f1,
      tx_vpid_line_f2 => tx_vpid_line_f2,
      tx_vpid_line_f2_en => tx_vpid_line_f2_en,
      tx_ds1a_out => tx_ds1a_out,
      tx_ds2a_out => tx_ds2a_out,
      tx_ds1b_out => tx_ds1b_out,
      tx_ds2b_out => tx_ds2b_out,
      tx_use_dsin => tx_use_dsin,
      tx_ds1a_in => tx_ds1a_in,
      tx_ds2a_in => tx_ds2a_in,
      tx_ds1b_in => tx_ds1b_in,
      tx_ds2b_in => tx_ds2b_in,
      tx_ce_align_err => tx_ce_align_err,
      tx_slew => tx_slew,
      gtp_bufgtpclk => gtp_bufgtpclk,
      gtp_rxusrclk => gtp_rxusrclk,
      gtp_rxusrclk2 => gtp_rxusrclk2,
      gtp_txusrclk => gtp_txusrclk,
      gtp_txusrclk2 => gtp_txusrclk2,
      gtp_rxreset => gtp_rxreset,
      gtp_resetdone => gtp_resetdone,
      gtp_rxbufstatus2 => gtp_rxbufstatus2,
      gtp_rxcdrreset => gtp_rxcdrreset,
      gtp_rxbufreset => gtp_rxbufreset,
      gtp_rxdata => gtp_rxdata,
      gtp_gtpreset_in => gtp_gtpreset_in,
      gtp_gtpreset => gtp_gtpreset,
      gtp_txbufstatus1 => gtp_txbufstatus1,
      gtp_plllkdet => gtp_plllkdet,
      gtp_txreset => gtp_txreset,
      gtp_txdata => gtp_txdata,
      gtp_drpclk => gtp_drpclk,
      gtp_drpdo => gtp_drpdo,
      gtp_drdy => gtp_drdy,
      gtp_daddr => gtp_daddr,
      gtp_di => gtp_di,
      gtp_den => gtp_den,
      gtp_dwe => gtp_dwe,
      rxusrclk_locked => rxusrclk_locked,
      txusrclk_locked => txusrclk_locked,
      rx_mode_test => rx_mode_test,
      test => test
    );

END spartan6;
