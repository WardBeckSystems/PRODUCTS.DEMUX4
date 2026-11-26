--------------------------------------------------------------------------------
-- Copyright (c) 1995-2012 Xilinx, Inc.  All rights reserved.
--------------------------------------------------------------------------------
--   ____  ____ 
--  /   /\/   / 
-- /___/  \  /    Vendor: Xilinx 
-- \   \   \/     Version : 14.1
--  \   \         Application : sch2hdl
--  /   /         Filename : main.vhf
-- /___/   /\     Timestamp : 01/17/2013 16:51:42
-- \   \  /  \ 
--  \___\/\___\ 
--
--Command: sch2hdl -intstyle ise -family spartan6 -flat -suppress -vhdl H:/Engineering/RD/RD31-Demux4/Software/Xilinx/Demux4/main.vhf -w H:/Engineering/RD/RD31-Demux4/Software/Xilinx/Demux4/main.sch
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
          ALTERA3        : in    std_logic; 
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
begin
end BEHAVIORAL;


