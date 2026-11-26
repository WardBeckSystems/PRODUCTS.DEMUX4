--------------------------------------------------------------------------------
-- Copyright (c) 1995-2012 Xilinx, Inc.  All rights reserved.
--------------------------------------------------------------------------------
--   ____  ____ 
--  /   /\/   / 
-- /___/  \  /    Vendor: Xilinx 
-- \   \   \/     Version : 14.1
--  \   \         Application : sch2hdl
--  /   /         Filename : main.vhf
-- /___/   /\     Timestamp : 01/22/2013 15:41:28
-- \   \  /  \ 
--  \___\/\___\ 
--
--Command: sch2hdl -sympath H:/Engineering/RD/RD31-Demux4/Software/Xilinx/Demux4/ipcore_dir/GTP_X0Y0/implement -sympath H:/Engineering/RD/RD31-Demux4/Software/Xilinx/Demux4/ipcore_dir/SDI_Core/dru -sympath H:/Engineering/RD/RD31-Demux4/Software/Xilinx/Demux4/ipcore_dir -intstyle ise -family spartan6 -flat -suppress -vhdl H:/Engineering/RD/RD31-Demux4/Software/Xilinx/Demux4/main.vhf -w H:/Engineering/RD/RD31-Demux4/Software/Xilinx/Demux4/main.sch
--Design Name: main
--Device: spartan6
--Purpose:
--    This vhdl netlist is translated from an ECS schematic. It can be 
--    synthesized and simulated, but it should not be modified. 
--

library ieee;
use ieee.std_logic_1164.ALL;
use ieee.numeric_std.ALL;
library UNISIM;
use UNISIM.Vcomponents.ALL;

entity main is
   port ( ALTERA0        : in    std_logic; 
          ALTERA1        : in    std_logic; 
          ALTERA2        : in    std_logic; 
          ALTERA4        : in    std_logic; 
          ALTERA5        : in    std_logic; 
          ALTERA6        : in    std_logic; 
          ALTERA7        : in    std_logic; 
          ALTERA8        : in    std_logic; 
          ALTERA9        : in    std_logic; 
          ALTERA10       : in    std_logic; 
          ALTERA11       : in    std_logic; 
          AUDIO_CLK      : in    std_logic; 
          CLK_27M        : in    std_logic; 
          CLK_135M_N     : in    std_logic; 
          CLK_135M_P     : in    std_logic; 
          EX_AES_IN1     : in    std_logic; 
          EX_AES_IN3     : in    std_logic; 
          HDCLK          : in    std_logic; 
          RCVRD_CLK1_N   : in    std_logic; 
          RCVRD_CLK1_P   : in    std_logic; 
          RX_REF_CLK1_N  : in    std_logic; 
          RX_REF_CLK1_P  : in    std_logic; 
          RX_REF_CLK2_N  : in    std_logic; 
          RX_REF_CLK2_P  : in    std_logic; 
          SDI_EQ1_CD     : in    std_logic; 
          SDI_EQ1_N      : in    std_logic; 
          SDI_EQ1_P      : in    std_logic; 
          SDI_EQ2_CD     : in    std_logic; 
          SDI_EQ2_N      : in    std_logic; 
          SDI_EQ2_P      : in    std_logic; 
          Si5324_1_C1B   : in    std_logic; 
          Si5324_1_MISO  : in    std_logic; 
          Si5335_LOS     : in    std_logic; 
          TX_REF_CLK1_N  : in    std_logic; 
          TX_REF_CLK1_P  : in    std_logic; 
          AES_GR1_IN_EN  : out   std_logic; 
          AES_GR1_OUT_EN : out   std_logic; 
          AES_GR2_IN_EN  : out   std_logic; 
          AES_GR2_OUT_EN : out   std_logic; 
          ALTERA3        : out   std_logic; 
          EX_AES_OUT1    : out   std_logic; 
          EX_AES_OUT3    : out   std_logic; 
          FPGA_TP1       : out   std_logic; 
          FPGA_TP2       : out   std_logic; 
          FPGA_TP3       : out   std_logic; 
          FPGA_TP4       : out   std_logic; 
          FPGA_TP5       : out   std_logic; 
          FPGA_TP6       : out   std_logic; 
          FPGA_TP7       : out   std_logic; 
          ICS662_REF_IN  : out   std_logic; 
          ICS662_SEL3    : out   std_logic; 
          INT_AES_OUT1   : out   std_logic; 
          INT_AES_OUT2   : out   std_logic; 
          INT_AES_OUT3   : out   std_logic; 
          INT_AES_OUT4   : out   std_logic; 
          INT_AES_OUT5   : out   std_logic; 
          INT_AES_OUT6   : out   std_logic; 
          INT_AES_OUT7   : out   std_logic; 
          INT_AES_OUT8   : out   std_logic; 
          PLL1705_SR     : out   std_logic; 
          PLL1705_XT1    : out   std_logic; 
          Q2_ON          : out   std_logic; 
          Q4_ON          : out   std_logic; 
          SDI_CD1_EQ_EN  : out   std_logic; 
          SDI_CD1_N      : out   std_logic; 
          SDI_CD1_P      : out   std_logic; 
          SDI_CD1_SDHD   : out   std_logic; 
          Si5324_1_CS    : out   std_logic; 
          Si5324_1_IN1_N : out   std_logic; 
          Si5324_1_IN1_P : out   std_logic; 
          Si5324_1_MOSI  : out   std_logic; 
          Si5324_1_RST   : out   std_logic; 
          Si5324_1_SCLK  : out   std_logic; 
          Si5335_FS1     : out   std_logic; 
          Si5335_OEB0    : out   std_logic; 
          Si5335_OEB2    : out   std_logic; 
          Si5335_OEB3    : out   std_logic; 
          Si5335_RESET   : out   std_logic);
end main;

architecture BEHAVIORAL of main is
   attribute BOX_TYPE      : string ;
   attribute DIVIDE        : string ;
   attribute DIVIDE_BYPASS : string ;
   attribute I_INVERT      : string ;
   attribute USE_DOUBLER   : string ;
   signal CLK_27M_BUF                             : std_logic;
   signal DRP00_ADDR                              : std_logic_vector (7 downto 
         0);
   signal DRP00_D_IN                              : std_logic_vector (15 downto 
         0);
   signal DRP00_D_OUT                             : std_logic_vector (15 downto 
         0);
   signal DRP00_D_READY                           : std_logic;
   signal DRP00_EN                                : std_logic;
   signal DRP00_W_EN                              : std_logic;
   signal GLOBAL_RESET_N                          : std_logic;
   signal GTP00_BUFGTPCLK0                        : std_logic_vector (1 downto 
         0);
   signal GTP00_BUFGTPCLK1                        : std_logic_vector (1 downto 
         0);
   signal GTP00_GTPCLKOUT0                        : std_logic_vector (1 downto 
         0);
   signal GTP00_GTPCLKOUT1                        : std_logic_vector (1 downto 
         0);
   signal GTP00_RXBUFSTATUS                       : std_logic_vector (2 downto 
         0);
   signal GTP00_TXBUFSTATUS                       : std_logic_vector (1 downto 
         0);
   signal LOGIC_0_VECTOR                          : std_logic_vector (31 downto 
         0);
   signal LOGIC_1_VECTOR                          : std_logic_vector (31 downto 
         0);
   signal RX1_CE_SD                               : std_logic;
   signal RX1_CRC_ERROR                           : std_logic;
   signal RX1_DATA                                : std_logic_vector (19 downto 
         0);
   signal RX1_EAV                                 : std_logic;
   signal RX1_FORMAT                              : std_logic_vector (3 downto 
         0);
   signal RX1_FORMAT_DETECTED                     : std_logic;
   signal RX1_GTP_GTPRESET                        : std_logic;
   signal RX1_GTP_RESETDONE                       : std_logic;
   signal RX1_GTP_RXBUFRESET                      : std_logic;
   signal RX1_GTP_RXCDRRESET                      : std_logic;
   signal RX1_GTP_RXDATA                          : std_logic_vector (19 downto 
         0);
   signal RX1_GTP_RXRESET                         : std_logic;
   signal RX1_HD_LOCKED                           : std_logic;
   signal RX1_LN                                  : std_logic_vector (10 downto 
         0);
   signal RX1_LOCKED                              : std_logic;
   signal RX1_M                                   : std_logic;
   signal RX1_RATE                                : std_logic_vector (3 downto 
         0);
   signal RX1_RESET                               : std_logic;
   signal RX1_SAV                                 : std_logic;
   signal RX1_SCAN                                : std_logic;
   signal RX1_SD_LOCKED                           : std_logic;
   signal RX1_TRS                                 : std_logic;
   signal RX1_USRCLK                              : std_logic;
   signal RX1_USRCLK2                             : std_logic;
   signal RX1_VPID                                : std_logic_vector (31 downto 
         0);
   signal RX1_VPID_VALID                          : std_logic;
   signal RX1_3G_B                                : std_logic;
   signal RX1_3G_LOCKED                           : std_logic;
   signal SECONDARY_MODE                          : std_logic_vector (1 downto 
         0);
   signal SPI_CS                                  : std_logic;
   signal SPI_MOSI                                : std_logic;
   signal SPI_SCLK                                : std_logic;
   signal TX1_CE_SD                               : std_logic_vector (2 downto 
         0);
   signal TX1_CE_SD_ERR                           : std_logic;
   signal TX1_DATA                                : std_logic_vector (19 downto 
         0);
   signal TX1_GTP_GTPRESET                        : std_logic;
   signal TX1_GTP_GTPRESET_IN                     : std_logic;
   signal TX1_GTP_PLLLKDET                        : std_logic;
   signal TX1_GTP_RESETDONE                       : std_logic;
   signal TX1_GTP_TXDATA                          : std_logic_vector (19 downto 
         0);
   signal TX1_GTP_TXRESET                         : std_logic;
   signal TX1_M                                   : std_logic;
   signal TX1_MODE                                : std_logic_vector (1 downto 
         0);
   signal TX1_RESET                               : std_logic;
   signal TX1_USRCLK                              : std_logic;
   signal TX1_USRCLK2                             : std_logic;
   signal GTP_X0Y0_GTP00_RXUSRCLK0_IN_openSignal  : std_logic;
   signal GTP_X0Y0_GTP00_RXUSRCLK20_IN_openSignal : std_logic;
   signal GTP_X0Y0_GTP00_TXDATA0_IN_openSignal    : std_logic_vector (19 downto 
         0);
   signal GTP_X0Y0_GTP00_TXUSRCLK1_IN_openSignal  : std_logic;
   signal GTP_X0Y0_GTP00_TXUSRCLK21_IN_openSignal : std_logic;
   signal TX1_CORE_gtp_drpdo_openSignal           : std_logic_vector (15 downto 
         0);
   signal TX1_CORE_tx_mode1_openSignal            : std_logic_vector (1 downto 
         0);
   signal TX1_CORE_tx_vpid_line_f1_openSignal     : std_logic_vector (10 downto 
         0);
   signal TX1_CORE_tx_vpid_line_f2_openSignal     : std_logic_vector (10 downto 
         0);
   signal TX1_CORE_tx_vpid_line_f2_en_openSignal  : std_logic;
   component GTP_X0Y0_INST
      port ( GTP00_RXN1_IN          : in    std_logic; 
             GTP00_RXP1_IN          : in    std_logic; 
             GTP00_TXN0_OUT         : out   std_logic; 
             GTP00_TXP0_OUT         : out   std_logic; 
             GTP00_CLK00_IN_P       : in    std_logic; 
             GTP00_CLK00_IN_N       : in    std_logic; 
             GTP00_CLK01_IN_P       : in    std_logic; 
             GTP00_CLK01_IN_N       : in    std_logic; 
             GTP00_DCLK_IN          : in    std_logic; 
             GTP00_RXUSRCLK0_IN     : in    std_logic; 
             GTP00_RXUSRCLK20_IN    : in    std_logic; 
             GTP00_RXRECCLK0_OUT    : out   std_logic; 
             GTP00_RESETDONE0_OUT   : out   std_logic; 
             GTP00_TXUSRCLK1_IN     : in    std_logic; 
             GTP00_TXUSRCLK21_IN    : in    std_logic; 
             GTP00_PLLLKDET1_OUT    : out   std_logic; 
             GTP00_RXRECCLK1_OUT    : out   std_logic; 
             GTP00_RXUSRCLK21_IN    : in    std_logic; 
             GTP00_RXUSRCLK1_IN     : in    std_logic; 
             GTP00_GTPCLKOUT1_OUT   : out   std_logic_vector (1 downto 0); 
             GTP00_RXDATA1_OUT      : out   std_logic_vector (19 downto 0); 
             GTP00_RXRESET1_IN      : in    std_logic; 
             GTP00_RESETDONE1_OUT   : out   std_logic; 
             GTP00_RXBUFSTATUS1_OUT : out   std_logic_vector (2 downto 0); 
             GTP00_RXCDRRESET1_IN   : in    std_logic; 
             GTP00_RXBUFRESET1_IN   : in    std_logic; 
             GTP00_DRPDO_OUT        : out   std_logic_vector (15 downto 0); 
             GTP00_DI_IN            : in    std_logic_vector (15 downto 0); 
             GTP00_DRDY_OUT         : out   std_logic; 
             GTP00_DEN_IN           : in    std_logic; 
             GTP00_DADDR_IN         : in    std_logic_vector (7 downto 0); 
             GTP00_DWE_IN           : in    std_logic; 
             GTP00_GTPRESET1_IN     : in    std_logic; 
             GTP00_GTPCLKOUT0_OUT   : out   std_logic_vector (1 downto 0); 
             GTP00_TXDATA0_IN       : in    std_logic_vector (19 downto 0); 
             GTP00_TXRESET0_IN      : in    std_logic; 
             GTP00_GTPRESET0_IN     : in    std_logic; 
             GTP00_TXBUFSTATUS0_OUT : out   std_logic_vector (1 downto 0); 
             GTP00_PLLLKDET0_OUT    : out   std_logic; 
             GTP00_TXUSRCLK20_IN    : in    std_logic; 
             GTP00_TXUSRCLK0_IN     : in    std_logic; 
             GTP00_TXOUTCLK0_OUT    : out   std_logic);
   end component;
   
   component SDI_Core
      port ( transceiver_id      : in    std_logic; 
             gtp_gtpreset_in     : in    std_logic; 
             rx_rst              : in    std_logic; 
             rx_frame_en         : in    std_logic; 
             rx_mode_in          : in    std_logic_vector (1 downto 0); 
             rx_mode_en          : in    std_logic_vector (2 downto 0); 
             rx_edh_clr_errcnt   : in    std_logic; 
             rx_edh_errcnt_en    : in    std_logic_vector (15 downto 0); 
             rxpipeclk           : in    std_logic; 
             gtp_bufgtpclk       : in    std_logic_vector (1 downto 0); 
             gtp_rxdata          : in    std_logic_vector (19 downto 0); 
             gtp_rxreset         : out   std_logic; 
             gtp_resetdone       : in    std_logic; 
             gtp_rxbufstatus2    : in    std_logic; 
             gtp_rxcdrreset      : out   std_logic; 
             gtp_rxbufreset      : out   std_logic; 
             gtp_drpdo           : in    std_logic_vector (15 downto 0); 
             gtp_di              : out   std_logic_vector (15 downto 0); 
             gtp_drdy            : in    std_logic; 
             gtp_den             : out   std_logic; 
             gtp_daddr           : out   std_logic_vector (7 downto 0); 
             gtp_dwe             : out   std_logic; 
             gtp_txdata          : out   std_logic_vector (19 downto 0); 
             gtp_txreset         : out   std_logic; 
             gtp_gtpreset        : out   std_logic; 
             gtp_txbufstatus1    : in    std_logic; 
             gtp_plllkdet        : in    std_logic; 
             txpipeclk           : in    std_logic; 
             gtp_drpclk          : in    std_logic; 
             tx_rst              : in    std_logic; 
             tx_ce               : in    std_logic_vector (2 downto 0); 
             tx_din_rdy          : in    std_logic; 
             tx_mode0            : in    std_logic_vector (1 downto 0); 
             tx_mode1            : in    std_logic_vector (1 downto 0); 
             tx_bit_rate         : in    std_logic; 
             tx_level_b_3g       : in    std_logic; 
             tx_insert_crc       : in    std_logic; 
             tx_insert_ln        : in    std_logic; 
             tx_insert_edh       : in    std_logic; 
             tx_insert_vpid      : in    std_logic; 
             gtp_rxusrclk        : out   std_logic; 
             gtp_rxusrclk2       : out   std_logic; 
             rx_mode_locked      : out   std_logic; 
             rx_mode             : out   std_logic_vector (1 downto 0); 
             rx_mode_3g          : out   std_logic; 
             rx_mode_hd          : out   std_logic; 
             rx_mode_sd          : out   std_logic; 
             rx_level_b_3g       : out   std_logic; 
             rx_bit_rate         : out   std_logic; 
             rx_nsp              : out   std_logic; 
             rx_t_locked         : out   std_logic; 
             rx_t_family         : out   std_logic_vector (3 downto 0); 
             rx_t_rate           : out   std_logic_vector (3 downto 0); 
             rx_t_scan           : out   std_logic; 
             rx_ce_sd            : out   std_logic; 
             rx_line_a           : out   std_logic_vector (10 downto 0); 
             rx_line_b           : out   std_logic_vector (10 downto 0); 
             rx_ds1a             : out   std_logic_vector (9 downto 0); 
             rx_ds1b             : out   std_logic_vector (9 downto 0); 
             rx_ds2a             : out   std_logic_vector (9 downto 0); 
             rx_ds2b             : out   std_logic_vector (9 downto 0); 
             rx_dout_rdy_3g      : out   std_logic_vector (1 downto 0); 
             rx_eav              : out   std_logic; 
             rx_sav              : out   std_logic; 
             rx_trs              : out   std_logic; 
             rx_crc_err_a        : out   std_logic; 
             rx_crc_err_b        : out   std_logic; 
             rx_a_vpid           : out   std_logic_vector (31 downto 0); 
             rx_a_vpid_valid     : out   std_logic; 
             rx_b_vpid           : out   std_logic_vector (31 downto 0); 
             rx_b_vpid_valid     : out   std_logic; 
             tx_use_dsin         : in    std_logic; 
             tx_video_a_c_in     : in    std_logic_vector (9 downto 0); 
             tx_video_a_y_in     : in    std_logic_vector (9 downto 0); 
             tx_video_b_y_in     : in    std_logic_vector (9 downto 0); 
             tx_video_b_c_in     : in    std_logic_vector (9 downto 0); 
             tx_line_a           : in    std_logic_vector (10 downto 0); 
             tx_line_b           : in    std_logic_vector (10 downto 0); 
             tx_vpid_byte1       : in    std_logic_vector (7 downto 0); 
             tx_vpid_byte2       : in    std_logic_vector (7 downto 0); 
             tx_vpid_byte3       : in    std_logic_vector (7 downto 0); 
             tx_vpid_byte4a      : in    std_logic_vector (7 downto 0); 
             tx_vpid_byte4b      : in    std_logic_vector (7 downto 0); 
             tx_vpid_line_f1     : in    std_logic_vector (10 downto 0); 
             tx_vpid_line_f2     : in    std_logic_vector (10 downto 0); 
             tx_vpid_line_f2_en  : in    std_logic; 
             tx_overwrite_vpid   : in    std_logic; 
             test                : in    std_logic_vector (2 downto 0); 
             rx_mode_test        : in    std_logic_vector (1 downto 0); 
             rx_edh_ap_flags     : out   std_logic_vector (4 downto 0); 
             rx_edh_ff_flags     : out   std_logic_vector (4 downto 0); 
             rx_edh_anc_flags    : out   std_logic_vector (4 downto 0); 
             rx_edh_packet_flags : out   std_logic_vector (3 downto 0); 
             rx_edh_errcnt       : out   std_logic_vector (15 downto 0); 
             rx_edh_ap           : out   std_logic; 
             rx_edh_ff           : out   std_logic; 
             rx_edh_anc          : out   std_logic; 
             tx_ce_align_err     : out   std_logic; 
             tx_ds1a_out         : out   std_logic_vector (9 downto 0); 
             tx_ds1b_out         : out   std_logic_vector (9 downto 0); 
             tx_ds2a_out         : out   std_logic_vector (9 downto 0); 
             tx_ds2b_out         : out   std_logic_vector (9 downto 0); 
             tx_ds1a_in          : in    std_logic_vector (9 downto 0); 
             tx_ds1b_in          : in    std_logic_vector (9 downto 0); 
             tx_ds2a_in          : in    std_logic_vector (9 downto 0); 
             tx_ds2b_in          : in    std_logic_vector (9 downto 0); 
             rxusrclk_locked     : out   std_logic; 
             txusrclk_locked     : out   std_logic; 
             gtp_txusrclk2       : out   std_logic; 
             gtp_txusrclk        : out   std_logic; 
             tx_slew             : out   std_logic);
   end component;
   
   component BUFG
      port ( I : in    std_logic; 
             O : out   std_logic);
   end component;
   attribute BOX_TYPE of BUFG : component is "BLACK_BOX";
   
   component GND
      port ( G : out   std_logic);
   end component;
   attribute BOX_TYPE of GND : component is "BLACK_BOX";
   
   component VCC
      port ( P : out   std_logic);
   end component;
   attribute BOX_TYPE of VCC : component is "BLACK_BOX";
   
   component BUFIO2
      -- synopsys translate_off
      generic( DIVIDE : integer :=  1;
               DIVIDE_BYPASS : boolean :=  TRUE;
               I_INVERT : boolean :=  FALSE;
               USE_DOUBLER : boolean :=  FALSE);
      -- synopsys translate_on
      port ( I            : in    std_logic; 
             DIVCLK       : out   std_logic; 
             IOCLK        : out   std_logic; 
             SERDESSTROBE : out   std_logic);
   end component;
   attribute DIVIDE of BUFIO2 : component is "1";
   attribute DIVIDE_BYPASS of BUFIO2 : component is "TRUE";
   attribute I_INVERT of BUFIO2 : component is "FALSE";
   attribute USE_DOUBLER of BUFIO2 : component is "FALSE";
   attribute BOX_TYPE of BUFIO2 : component is "BLACK_BOX";
   
   component spi
      port ( reset_n        : in    std_logic; 
             sclk           : in    std_logic; 
             mosi           : in    std_logic; 
             cs             : in    std_logic; 
             si5324_1_miso  : in    std_logic; 
             si5324_1_c1b   : in    std_logic; 
             si5335_los     : in    std_logic; 
             eq_1_cd        : in    std_logic; 
             eq_2_cd        : in    std_logic; 
             miso           : out   std_logic; 
             si5324_1_reset : out   std_logic; 
             si5324_1_sclk  : out   std_logic; 
             si5324_1_cs    : out   std_logic; 
             si5324_1_mosi  : out   std_logic; 
             si5335_reset   : out   std_logic; 
             si5335_oeb0    : out   std_logic; 
             si5335_oeb2    : out   std_logic; 
             si5335_oeb3    : out   std_logic; 
             si5335_fs1     : out   std_logic; 
             cd_1_eq_en     : out   std_logic; 
             q2_on          : out   std_logic; 
             q4_on          : out   std_logic; 
             grp_1_in_en    : out   std_logic; 
             grp_2_in_en    : out   std_logic; 
             grp_1_out_en   : out   std_logic; 
             grp_2_out_en   : out   std_logic);
   end component;
   
   component BUF
      port ( I : in    std_logic; 
             O : out   std_logic);
   end component;
   attribute BOX_TYPE of BUF : component is "BLACK_BOX";
   
begin
   GTP_X0Y0 : GTP_X0Y0_INST
      port map (GTP00_CLK00_IN_N=>TX_REF_CLK1_N,
                GTP00_CLK00_IN_P=>TX_REF_CLK1_P,
                GTP00_CLK01_IN_N=>RX_REF_CLK1_N,
                GTP00_CLK01_IN_P=>RX_REF_CLK1_P,
                GTP00_DADDR_IN(7 downto 0)=>DRP00_ADDR(7 downto 0),
                GTP00_DCLK_IN=>CLK_27M_BUF,
                GTP00_DEN_IN=>DRP00_EN,
                GTP00_DI_IN(15 downto 0)=>DRP00_D_IN(15 downto 0),
                GTP00_DWE_IN=>DRP00_W_EN,
                GTP00_GTPRESET0_IN=>TX1_GTP_GTPRESET,
                GTP00_GTPRESET1_IN=>RX1_GTP_GTPRESET,
                GTP00_RXBUFRESET1_IN=>RX1_GTP_RXBUFRESET,
                GTP00_RXCDRRESET1_IN=>RX1_GTP_RXCDRRESET,
                GTP00_RXN1_IN=>SDI_EQ1_N,
                GTP00_RXP1_IN=>SDI_EQ1_P,
                GTP00_RXRESET1_IN=>RX1_GTP_RXRESET,
                GTP00_RXUSRCLK0_IN=>GTP_X0Y0_GTP00_RXUSRCLK0_IN_openSignal,
                GTP00_RXUSRCLK1_IN=>RX1_USRCLK,
                GTP00_RXUSRCLK20_IN=>GTP_X0Y0_GTP00_RXUSRCLK20_IN_openSignal,
                GTP00_RXUSRCLK21_IN=>RX1_USRCLK2,
                GTP00_TXDATA0_IN(19 downto 
            0)=>GTP_X0Y0_GTP00_TXDATA0_IN_openSignal(19 downto 0),
                GTP00_TXRESET0_IN=>TX1_GTP_TXRESET,
                GTP00_TXUSRCLK0_IN=>TX1_USRCLK,
                GTP00_TXUSRCLK1_IN=>GTP_X0Y0_GTP00_TXUSRCLK1_IN_openSignal,
                GTP00_TXUSRCLK20_IN=>TX1_USRCLK2,
                GTP00_TXUSRCLK21_IN=>GTP_X0Y0_GTP00_TXUSRCLK21_IN_openSignal,
                GTP00_DRDY_OUT=>DRP00_D_READY,
                GTP00_DRPDO_OUT(15 downto 0)=>DRP00_D_OUT(15 downto 0),
                GTP00_GTPCLKOUT0_OUT(1 downto 0)=>GTP00_GTPCLKOUT0(1 downto 0),
                GTP00_GTPCLKOUT1_OUT(1 downto 0)=>GTP00_GTPCLKOUT1(1 downto 0),
                GTP00_PLLLKDET0_OUT=>TX1_GTP_PLLLKDET,
                GTP00_PLLLKDET1_OUT=>open,
                GTP00_RESETDONE0_OUT=>TX1_GTP_RESETDONE,
                GTP00_RESETDONE1_OUT=>RX1_GTP_RESETDONE,
                GTP00_RXBUFSTATUS1_OUT(2 downto 0)=>GTP00_RXBUFSTATUS(2 downto 
            0),
                GTP00_RXDATA1_OUT(19 downto 0)=>RX1_GTP_RXDATA(19 downto 0),
                GTP00_RXRECCLK0_OUT=>open,
                GTP00_RXRECCLK1_OUT=>open,
                GTP00_TXBUFSTATUS0_OUT(1 downto 0)=>GTP00_TXBUFSTATUS(1 downto 
            0),
                GTP00_TXN0_OUT=>SDI_CD1_N,
                GTP00_TXOUTCLK0_OUT=>open,
                GTP00_TXP0_OUT=>SDI_CD1_P);
   
   RX1_CORE : SDI_Core
      port map (gtp_bufgtpclk(1 downto 0)=>GTP00_BUFGTPCLK1(1 downto 0),
                gtp_drdy=>DRP00_D_READY,
                gtp_drpclk=>CLK_27M_BUF,
                gtp_drpdo(15 downto 0)=>DRP00_D_OUT(15 downto 0),
                gtp_gtpreset_in=>LOGIC_0_VECTOR(0),
                gtp_plllkdet=>LOGIC_0_VECTOR(0),
                gtp_resetdone=>RX1_GTP_RESETDONE,
                gtp_rxbufstatus2=>GTP00_RXBUFSTATUS(2),
                gtp_rxdata(19 downto 0)=>RX1_GTP_RXDATA(19 downto 0),
                gtp_txbufstatus1=>LOGIC_0_VECTOR(0),
                rxpipeclk=>RX1_USRCLK2,
                rx_edh_clr_errcnt=>LOGIC_0_VECTOR(0),
                rx_edh_errcnt_en(15 downto 0)=>LOGIC_0_VECTOR(15 downto 0),
                rx_frame_en=>LOGIC_1_VECTOR(0),
                rx_mode_en(2 downto 0)=>LOGIC_1_VECTOR(2 downto 0),
                rx_mode_in(1 downto 0)=>SECONDARY_MODE(1 downto 0),
                rx_mode_test(1 downto 0)=>LOGIC_0_VECTOR(1 downto 0),
                rx_rst=>RX1_RESET,
                test(2 downto 0)=>LOGIC_0_VECTOR(2 downto 0),
                transceiver_id=>LOGIC_1_VECTOR(0),
                txpipeclk=>LOGIC_0_VECTOR(0),
                tx_bit_rate=>LOGIC_0_VECTOR(0),
                tx_ce(2 downto 0)=>LOGIC_0_VECTOR(2 downto 0),
                tx_din_rdy=>LOGIC_0_VECTOR(0),
                tx_ds1a_in(9 downto 0)=>LOGIC_0_VECTOR(9 downto 0),
                tx_ds1b_in(9 downto 0)=>LOGIC_0_VECTOR(9 downto 0),
                tx_ds2a_in(9 downto 0)=>LOGIC_0_VECTOR(9 downto 0),
                tx_ds2b_in(9 downto 0)=>LOGIC_0_VECTOR(9 downto 0),
                tx_insert_crc=>LOGIC_0_VECTOR(0),
                tx_insert_edh=>LOGIC_0_VECTOR(0),
                tx_insert_ln=>LOGIC_0_VECTOR(0),
                tx_insert_vpid=>LOGIC_0_VECTOR(0),
                tx_level_b_3g=>LOGIC_0_VECTOR(0),
                tx_line_a(10 downto 0)=>LOGIC_0_VECTOR(10 downto 0),
                tx_line_b(10 downto 0)=>LOGIC_0_VECTOR(10 downto 0),
                tx_mode0(1 downto 0)=>LOGIC_0_VECTOR(1 downto 0),
                tx_mode1(1 downto 0)=>LOGIC_0_VECTOR(1 downto 0),
                tx_overwrite_vpid=>LOGIC_0_VECTOR(0),
                tx_rst=>LOGIC_0_VECTOR(0),
                tx_use_dsin=>LOGIC_0_VECTOR(0),
                tx_video_a_c_in(9 downto 0)=>LOGIC_0_VECTOR(9 downto 0),
                tx_video_a_y_in(9 downto 0)=>LOGIC_0_VECTOR(9 downto 0),
                tx_video_b_c_in(9 downto 0)=>LOGIC_0_VECTOR(9 downto 0),
                tx_video_b_y_in(9 downto 0)=>LOGIC_0_VECTOR(9 downto 0),
                tx_vpid_byte1(7 downto 0)=>LOGIC_0_VECTOR(7 downto 0),
                tx_vpid_byte2(7 downto 0)=>LOGIC_0_VECTOR(7 downto 0),
                tx_vpid_byte3(7 downto 0)=>LOGIC_0_VECTOR(7 downto 0),
                tx_vpid_byte4a(7 downto 0)=>LOGIC_0_VECTOR(7 downto 0),
                tx_vpid_byte4b(7 downto 0)=>LOGIC_0_VECTOR(7 downto 0),
                tx_vpid_line_f1(10 downto 0)=>LOGIC_0_VECTOR(10 downto 0),
                tx_vpid_line_f2(10 downto 0)=>LOGIC_0_VECTOR(10 downto 0),
                tx_vpid_line_f2_en=>LOGIC_0_VECTOR(0),
                gtp_daddr(7 downto 0)=>DRP00_ADDR(7 downto 0),
                gtp_den=>DRP00_EN,
                gtp_di(15 downto 0)=>DRP00_D_IN(15 downto 0),
                gtp_dwe=>DRP00_W_EN,
                gtp_gtpreset=>RX1_GTP_GTPRESET,
                gtp_rxbufreset=>RX1_GTP_RXBUFRESET,
                gtp_rxcdrreset=>RX1_GTP_RXCDRRESET,
                gtp_rxreset=>RX1_GTP_RXRESET,
                gtp_rxusrclk=>RX1_USRCLK,
                gtp_rxusrclk2=>RX1_USRCLK2,
                gtp_txdata=>open,
                gtp_txreset=>open,
                gtp_txusrclk=>open,
                gtp_txusrclk2=>open,
                rxusrclk_locked=>open,
                rx_a_vpid(31 downto 0)=>RX1_VPID(31 downto 0),
                rx_a_vpid_valid=>RX1_VPID_VALID,
                rx_bit_rate=>RX1_M,
                rx_b_vpid=>open,
                rx_b_vpid_valid=>open,
                rx_ce_sd=>RX1_CE_SD,
                rx_crc_err_a=>RX1_CRC_ERROR,
                rx_crc_err_b=>open,
                rx_dout_rdy_3g=>open,
                rx_ds1a(9 downto 0)=>RX1_DATA(9 downto 0),
                rx_ds1b(9 downto 0)=>RX1_DATA(19 downto 10),
                rx_ds2a=>open,
                rx_ds2b=>open,
                rx_eav=>RX1_EAV,
                rx_edh_anc=>open,
                rx_edh_anc_flags=>open,
                rx_edh_ap=>open,
                rx_edh_ap_flags=>open,
                rx_edh_errcnt=>open,
                rx_edh_ff=>open,
                rx_edh_ff_flags=>open,
                rx_edh_packet_flags=>open,
                rx_level_b_3g=>RX1_3G_B,
                rx_line_a(10 downto 0)=>RX1_LN(10 downto 0),
                rx_line_b=>open,
                rx_mode=>open,
                rx_mode_hd=>RX1_HD_LOCKED,
                rx_mode_locked=>RX1_LOCKED,
                rx_mode_sd=>RX1_SD_LOCKED,
                rx_mode_3g=>RX1_3G_LOCKED,
                rx_nsp=>open,
                rx_sav=>RX1_SAV,
                rx_trs=>RX1_TRS,
                rx_t_family(3 downto 0)=>RX1_FORMAT(3 downto 0),
                rx_t_locked=>RX1_FORMAT_DETECTED,
                rx_t_rate(3 downto 0)=>RX1_RATE(3 downto 0),
                rx_t_scan=>RX1_SCAN,
                txusrclk_locked=>open,
                tx_ce_align_err=>TX1_CE_SD_ERR,
                tx_ds1a_out=>open,
                tx_ds1b_out=>open,
                tx_ds2a_out=>open,
                tx_ds2b_out=>open,
                tx_slew=>open);
   
   TX1_CORE : SDI_Core
      port map (gtp_bufgtpclk(1 downto 0)=>GTP00_BUFGTPCLK0(1 downto 0),
                gtp_drdy=>LOGIC_0_VECTOR(0),
                gtp_drpclk=>LOGIC_0_VECTOR(0),
                gtp_drpdo(15 downto 0)=>TX1_CORE_gtp_drpdo_openSignal(15 downto 
            0),
                gtp_gtpreset_in=>TX1_GTP_GTPRESET_IN,
                gtp_plllkdet=>TX1_GTP_PLLLKDET,
                gtp_resetdone=>TX1_GTP_RESETDONE,
                gtp_rxbufstatus2=>LOGIC_0_VECTOR(0),
                gtp_rxdata(19 downto 0)=>LOGIC_0_VECTOR(19 downto 0),
                gtp_txbufstatus1=>GTP00_TXBUFSTATUS(1),
                rxpipeclk=>LOGIC_0_VECTOR(0),
                rx_edh_clr_errcnt=>LOGIC_0_VECTOR(0),
                rx_edh_errcnt_en(15 downto 0)=>LOGIC_0_VECTOR(15 downto 0),
                rx_frame_en=>LOGIC_0_VECTOR(0),
                rx_mode_en(2 downto 0)=>LOGIC_0_VECTOR(2 downto 0),
                rx_mode_in(1 downto 0)=>LOGIC_0_VECTOR(1 downto 0),
                rx_mode_test(1 downto 0)=>LOGIC_0_VECTOR(1 downto 0),
                rx_rst=>LOGIC_0_VECTOR(0),
                test(2 downto 0)=>LOGIC_0_VECTOR(2 downto 0),
                transceiver_id=>LOGIC_0_VECTOR(0),
                txpipeclk=>TX1_USRCLK2,
                tx_bit_rate=>TX1_M,
                tx_ce(2 downto 0)=>TX1_CE_SD(2 downto 0),
                tx_din_rdy=>LOGIC_1_VECTOR(0),
                tx_ds1a_in(9 downto 0)=>LOGIC_0_VECTOR(9 downto 0),
                tx_ds1b_in(9 downto 0)=>LOGIC_0_VECTOR(9 downto 0),
                tx_ds2a_in(9 downto 0)=>LOGIC_0_VECTOR(9 downto 0),
                tx_ds2b_in(9 downto 0)=>LOGIC_0_VECTOR(9 downto 0),
                tx_insert_crc=>LOGIC_0_VECTOR(0),
                tx_insert_edh=>LOGIC_0_VECTOR(0),
                tx_insert_ln=>LOGIC_0_VECTOR(0),
                tx_insert_vpid=>LOGIC_0_VECTOR(0),
                tx_level_b_3g=>LOGIC_0_VECTOR(0),
                tx_line_a(10 downto 0)=>LOGIC_0_VECTOR(10 downto 0),
                tx_line_b(10 downto 0)=>LOGIC_0_VECTOR(10 downto 0),
                tx_mode0(1 downto 0)=>TX1_MODE(1 downto 0),
                tx_mode1(1 downto 0)=>TX1_CORE_tx_mode1_openSignal(1 downto 0),
                tx_overwrite_vpid=>LOGIC_0_VECTOR(0),
                tx_rst=>TX1_RESET,
                tx_use_dsin=>LOGIC_0_VECTOR(0),
                tx_video_a_c_in(9 downto 0)=>TX1_DATA(19 downto 10),
                tx_video_a_y_in(9 downto 0)=>TX1_DATA(9 downto 0),
                tx_video_b_c_in(9 downto 0)=>LOGIC_0_VECTOR(9 downto 0),
                tx_video_b_y_in(9 downto 0)=>LOGIC_0_VECTOR(9 downto 0),
                tx_vpid_byte1(7 downto 0)=>LOGIC_0_VECTOR(7 downto 0),
                tx_vpid_byte2(7 downto 0)=>LOGIC_0_VECTOR(7 downto 0),
                tx_vpid_byte3(7 downto 0)=>LOGIC_0_VECTOR(7 downto 0),
                tx_vpid_byte4a(7 downto 0)=>LOGIC_0_VECTOR(7 downto 0),
                tx_vpid_byte4b(7 downto 0)=>LOGIC_0_VECTOR(7 downto 0),
                tx_vpid_line_f1(10 downto 
            0)=>TX1_CORE_tx_vpid_line_f1_openSignal(10 downto 0),
                tx_vpid_line_f2(10 downto 
            0)=>TX1_CORE_tx_vpid_line_f2_openSignal(10 downto 0),
                tx_vpid_line_f2_en=>TX1_CORE_tx_vpid_line_f2_en_openSignal,
                gtp_daddr=>open,
                gtp_den=>open,
                gtp_di(15 downto 0)=>LOGIC_0_VECTOR(15 downto 0),
                gtp_dwe=>open,
                gtp_gtpreset=>TX1_GTP_GTPRESET,
                gtp_rxbufreset=>open,
                gtp_rxcdrreset=>open,
                gtp_rxreset=>open,
                gtp_rxusrclk=>open,
                gtp_rxusrclk2=>open,
                gtp_txdata(19 downto 0)=>TX1_GTP_TXDATA(19 downto 0),
                gtp_txreset=>TX1_GTP_TXRESET,
                gtp_txusrclk=>TX1_USRCLK,
                gtp_txusrclk2=>TX1_USRCLK2,
                rxusrclk_locked=>open,
                rx_a_vpid=>open,
                rx_a_vpid_valid=>open,
                rx_bit_rate=>open,
                rx_b_vpid=>open,
                rx_b_vpid_valid=>open,
                rx_ce_sd=>open,
                rx_crc_err_a=>open,
                rx_crc_err_b=>open,
                rx_dout_rdy_3g=>open,
                rx_ds1a=>open,
                rx_ds1b=>open,
                rx_ds2a=>open,
                rx_ds2b=>open,
                rx_eav=>open,
                rx_edh_anc=>open,
                rx_edh_anc_flags=>open,
                rx_edh_ap=>open,
                rx_edh_ap_flags=>open,
                rx_edh_errcnt=>open,
                rx_edh_ff=>open,
                rx_edh_ff_flags=>open,
                rx_edh_packet_flags=>open,
                rx_level_b_3g=>open,
                rx_line_a=>open,
                rx_line_b=>open,
                rx_mode=>open,
                rx_mode_hd=>open,
                rx_mode_locked=>open,
                rx_mode_sd=>open,
                rx_mode_3g=>open,
                rx_nsp=>open,
                rx_sav=>open,
                rx_trs=>open,
                rx_t_family=>open,
                rx_t_locked=>open,
                rx_t_rate=>open,
                rx_t_scan=>open,
                txusrclk_locked=>open,
                tx_ce_align_err=>open,
                tx_ds1a_out=>open,
                tx_ds1b_out=>open,
                tx_ds2a_out=>open,
                tx_ds2b_out=>open,
                tx_slew=>SDI_CD1_SDHD);
   
   XLXI_1 : BUFG
      port map (I=>CLK_27M,
                O=>CLK_27M_BUF);
   
   XLXI_3 : GND
      port map (G=>LOGIC_0_VECTOR(31));
   
   XLXI_4 : GND
      port map (G=>LOGIC_0_VECTOR(30));
   
   XLXI_5 : GND
      port map (G=>LOGIC_0_VECTOR(29));
   
   XLXI_6 : GND
      port map (G=>LOGIC_0_VECTOR(28));
   
   XLXI_7 : GND
      port map (G=>LOGIC_0_VECTOR(27));
   
   XLXI_8 : GND
      port map (G=>LOGIC_0_VECTOR(26));
   
   XLXI_9 : GND
      port map (G=>LOGIC_0_VECTOR(25));
   
   XLXI_10 : GND
      port map (G=>LOGIC_0_VECTOR(24));
   
   XLXI_11 : GND
      port map (G=>LOGIC_0_VECTOR(23));
   
   XLXI_12 : GND
      port map (G=>LOGIC_0_VECTOR(22));
   
   XLXI_13 : GND
      port map (G=>LOGIC_0_VECTOR(21));
   
   XLXI_14 : GND
      port map (G=>LOGIC_0_VECTOR(20));
   
   XLXI_15 : GND
      port map (G=>LOGIC_0_VECTOR(19));
   
   XLXI_16 : GND
      port map (G=>LOGIC_0_VECTOR(18));
   
   XLXI_17 : GND
      port map (G=>LOGIC_0_VECTOR(17));
   
   XLXI_18 : GND
      port map (G=>LOGIC_0_VECTOR(16));
   
   XLXI_19 : GND
      port map (G=>LOGIC_0_VECTOR(15));
   
   XLXI_20 : GND
      port map (G=>LOGIC_0_VECTOR(14));
   
   XLXI_21 : GND
      port map (G=>LOGIC_0_VECTOR(13));
   
   XLXI_22 : GND
      port map (G=>LOGIC_0_VECTOR(12));
   
   XLXI_23 : GND
      port map (G=>LOGIC_0_VECTOR(11));
   
   XLXI_24 : GND
      port map (G=>LOGIC_0_VECTOR(10));
   
   XLXI_25 : GND
      port map (G=>LOGIC_0_VECTOR(9));
   
   XLXI_26 : GND
      port map (G=>LOGIC_0_VECTOR(8));
   
   XLXI_27 : GND
      port map (G=>LOGIC_0_VECTOR(7));
   
   XLXI_28 : GND
      port map (G=>LOGIC_0_VECTOR(6));
   
   XLXI_29 : GND
      port map (G=>LOGIC_0_VECTOR(5));
   
   XLXI_30 : GND
      port map (G=>LOGIC_0_VECTOR(4));
   
   XLXI_31 : GND
      port map (G=>LOGIC_0_VECTOR(3));
   
   XLXI_32 : GND
      port map (G=>LOGIC_0_VECTOR(2));
   
   XLXI_33 : GND
      port map (G=>LOGIC_0_VECTOR(1));
   
   XLXI_34 : GND
      port map (G=>LOGIC_0_VECTOR(0));
   
   XLXI_131 : VCC
      port map (P=>LOGIC_1_VECTOR(31));
   
   XLXI_132 : VCC
      port map (P=>LOGIC_1_VECTOR(30));
   
   XLXI_133 : VCC
      port map (P=>LOGIC_1_VECTOR(29));
   
   XLXI_134 : VCC
      port map (P=>LOGIC_1_VECTOR(28));
   
   XLXI_135 : VCC
      port map (P=>LOGIC_1_VECTOR(27));
   
   XLXI_136 : VCC
      port map (P=>LOGIC_1_VECTOR(26));
   
   XLXI_137 : VCC
      port map (P=>LOGIC_1_VECTOR(25));
   
   XLXI_138 : VCC
      port map (P=>LOGIC_1_VECTOR(24));
   
   XLXI_139 : VCC
      port map (P=>LOGIC_1_VECTOR(23));
   
   XLXI_140 : VCC
      port map (P=>LOGIC_1_VECTOR(22));
   
   XLXI_141 : VCC
      port map (P=>LOGIC_1_VECTOR(21));
   
   XLXI_142 : VCC
      port map (P=>LOGIC_1_VECTOR(20));
   
   XLXI_143 : VCC
      port map (P=>LOGIC_1_VECTOR(19));
   
   XLXI_144 : VCC
      port map (P=>LOGIC_1_VECTOR(18));
   
   XLXI_145 : VCC
      port map (P=>LOGIC_1_VECTOR(17));
   
   XLXI_146 : VCC
      port map (P=>LOGIC_1_VECTOR(16));
   
   XLXI_147 : VCC
      port map (P=>LOGIC_1_VECTOR(15));
   
   XLXI_148 : VCC
      port map (P=>LOGIC_1_VECTOR(14));
   
   XLXI_149 : VCC
      port map (P=>LOGIC_1_VECTOR(13));
   
   XLXI_150 : VCC
      port map (P=>LOGIC_1_VECTOR(12));
   
   XLXI_151 : VCC
      port map (P=>LOGIC_1_VECTOR(11));
   
   XLXI_152 : VCC
      port map (P=>LOGIC_1_VECTOR(10));
   
   XLXI_153 : VCC
      port map (P=>LOGIC_1_VECTOR(9));
   
   XLXI_154 : VCC
      port map (P=>LOGIC_1_VECTOR(8));
   
   XLXI_155 : VCC
      port map (P=>LOGIC_1_VECTOR(7));
   
   XLXI_156 : VCC
      port map (P=>LOGIC_1_VECTOR(6));
   
   XLXI_157 : VCC
      port map (P=>LOGIC_1_VECTOR(5));
   
   XLXI_158 : VCC
      port map (P=>LOGIC_1_VECTOR(4));
   
   XLXI_159 : VCC
      port map (P=>LOGIC_1_VECTOR(3));
   
   XLXI_160 : VCC
      port map (P=>LOGIC_1_VECTOR(2));
   
   XLXI_161 : VCC
      port map (P=>LOGIC_1_VECTOR(1));
   
   XLXI_162 : VCC
      port map (P=>LOGIC_1_VECTOR(0));
   
   XLXI_165 : BUFIO2
      port map (I=>GTP00_GTPCLKOUT1(1),
                DIVCLK=>GTP00_BUFGTPCLK1(1),
                IOCLK=>open,
                SERDESSTROBE=>open);
   
   XLXI_168 : BUFIO2
      port map (I=>GTP00_GTPCLKOUT0(0),
                DIVCLK=>GTP00_BUFGTPCLK0(0),
                IOCLK=>open,
                SERDESSTROBE=>open);
   
   XLXI_174 : GND
      port map (G=>GTP00_BUFGTPCLK1(0));
   
   XLXI_175 : GND
      port map (G=>GTP00_BUFGTPCLK0(1));
   
   XLXI_176 : spi
      port map (cs=>SPI_CS,
                eq_1_cd=>SDI_EQ1_CD,
                eq_2_cd=>SDI_EQ2_CD,
                mosi=>SPI_MOSI,
                reset_n=>GLOBAL_RESET_N,
                sclk=>SPI_SCLK,
                si5324_1_c1b=>Si5324_1_C1B,
                si5324_1_miso=>Si5324_1_MISO,
                si5335_los=>Si5335_LOS,
                cd_1_eq_en=>SDI_CD1_EQ_EN,
                grp_1_in_en=>AES_GR1_IN_EN,
                grp_1_out_en=>AES_GR1_OUT_EN,
                grp_2_in_en=>AES_GR2_IN_EN,
                grp_2_out_en=>AES_GR2_OUT_EN,
                miso=>open,
                q2_on=>Q2_ON,
                q4_on=>Q4_ON,
                si5324_1_cs=>Si5324_1_CS,
                si5324_1_mosi=>Si5324_1_MOSI,
                si5324_1_reset=>Si5324_1_RST,
                si5324_1_sclk=>Si5324_1_SCLK,
                si5335_fs1=>Si5335_FS1,
                si5335_oeb0=>Si5335_OEB0,
                si5335_oeb2=>Si5335_OEB2,
                si5335_oeb3=>Si5335_OEB3,
                si5335_reset=>Si5335_RESET);
   
   XLXI_177 : BUF
      port map (I=>ALTERA0,
                O=>GLOBAL_RESET_N);
   
   XLXI_179 : BUF
      port map (I=>ALTERA1,
                O=>SPI_CS);
   
   XLXI_180 : BUF
      port map (I=>ALTERA2,
                O=>SPI_MOSI);
   
   XLXI_182 : BUFG
      port map (I=>ALTERA8,
                O=>SPI_SCLK);
   
end BEHAVIORAL;


