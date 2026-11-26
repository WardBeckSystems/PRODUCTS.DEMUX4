-- $Revision: 1.1 $ $Date: 2011/05/09 18:58:15 $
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
--Module Description:
--
-- This module emulates the NI-DRU for faster simulation of SD-SDI. Because the
-- simulation will have no jitter, this emulation of the DRU always uses a fixed
-- sampling point, passing through every 5th or 6th  sample in a 5/6/5/6 pattern.
--

library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;
use ieee.numeric_std.all;

entity dru is
    port (
        DT_IN:          in  std_logic_vector(19 downto 0);
        CENTER_F:       in  std_logic_vector(36 downto 0);
        G1:             in  std_logic_vector(4 downto 0);
        G1_P:           in  std_logic_vector(4 downto 0);
        G2:             in  std_logic_vector(4 downto 0);
        CLK:            in  std_logic;
        RST:            in  std_logic;
        RST_FREQ:       in  std_logic;
        VER:            out std_logic_vector(7 downto 0);
        EN:             in  std_logic;
        INTEG:          out std_logic_vector(31 downto 0);
        DIRECT:         out std_logic_vector(31 downto 0);
        CTRL:           out std_logic_vector(31 downto 0);
        PH_OUT:         out std_logic_vector(20 downto 0);
        RECCLK:         out std_logic_vector(19 downto 0);
        SAMV:           out std_logic_vector(3 downto 0);
        SAM:            out std_logic_vector(9 downto 0));
end dru;

architecture rtl of dru is

subtype CNTR_TYPE is unsigned(4 downto 0);


signal cycle :      std_logic_vector(4 downto 0) := "00000";
signal index0 :     CNTR_TYPE ;
signal index1 :     CNTR_TYPE ;
signal index2 :     CNTR_TYPE ;
signal index3 :     CNTR_TYPE ;
signal samv_reg :   std_logic_vector(3 downto 0) := (others => '0');
signal sam_reg :    std_logic_vector(9 downto 0) := (others => '0');
signal in_reg :     std_logic_vector(19 downto 0) := (others => '0');
signal bitslip :    std_logic := '0';
signal samv_int:    std_logic_vector(3 downto 0) ;


begin

process(CLK)
begin
    if rising_edge(CLK) then
        in_reg <= DT_IN;
    end if;
end process;

process(CLK)
begin
    if rising_edge(CLK) then
      bitslip  <= '0';
      if rst = '0' then
          cycle <= "00000";
      elsif cycle = "01010" then
          cycle <= "00000";
      elsif cycle = "00011"  and 
           (in_reg(0) /= in_reg(5) or in_reg(11) /= in_reg(16))
        then 
          bitslip <= '1';
          cycle <= "01010";
      else
          cycle <= cycle + "00001";
      end if;
    end if;
end process;

process(cycle)
begin
  case (cycle) is 
    when "00000" => 
      samv_int <= "0100";
      index0 <= "00000";
      index1 <= "00101";
      index2 <= "01011";
      index3 <= "10000";
    when "00001" => 
      samv_int <= "0100";
      index0 <= "00010";
      index1 <= "00111";
      index2 <= "01101";
      index3 <= "10010";
    when "00010" => 
      samv_int <= "0011";
      index0 <= "00100";
      index1 <= "01001";
      index2 <= "01111";
      index3 <= "00000";
    when "00011" => 
      samv_int <= "0100";
      index0 <= "00000";
      index1 <= "00110";
      index2 <= "01011";
      index3 <= "10001";
    when "00100"=> 
      samv_int <=  "0100";
      index0 <= "00010";
      index1 <= "01000";
      index2 <= "01101";
      index3 <= "10011";
    when "00101" => 
      samv_int <= "0011";
      index0 <= "00100";
      index1 <= "01010";
      index2 <= "01111";
      index3 <= "00000";
    when "00110" => 
      samv_int <=  "0100";
      index0 <= "00001";
      index1 <= "00110";
      index2 <= "01100";
      index3 <= "10001";
    when "00111" => 
      samv_int <= "0100";
      index0 <= "00011";
      index1 <= "01000";
      index2 <= "01110";
      index3 <= "10011";
    when "01000" => 
      samv_int <= "0011";
      index0 <= "00101";
      index1 <= "01010";
      index2 <= "10000";
      index3 <= "00000";
    when "01001" => 
      samv_int <= "0100";
      index0 <= "00001";
      index1 <= "00111";
      index2 <= "01100";
      index3 <= "10010";
    when "01010" => 
      samv_int <= "0011";
      index0 <= "00011";
      index1 <= "01001";
      index2 <= "01110";
      index3 <= "00000";
    when others => 
      samv_int <= "0000";
      index0 <= "00000";
      index1 <= "00000";
      index2 <= "00000";
      index3 <= "00000";
  end case;

end process;

process(CLK)
begin
    if rising_edge(CLK) then
      sam_reg <= ("000000" &
                   in_reg(to_integer(index3)) & in_reg(to_integer(index2)) &
                   in_reg(to_integer(index1)) & in_reg(to_integer(index0))
      );
    end if;
end process;

process(CLK)
begin
    if rising_edge(CLK) then
       samv_reg <= samv_int;
    end if;
end process;

SAM <= sam_reg;
SAMV <= samv_reg;
RECCLK <= (others => '0');
PH_OUT <= (others => '0');
CTRL <= (others => '0');
DIRECT <= (others => '0');
INTEG <= (others => '0');
VER <= (others => '0');

end rtl;
