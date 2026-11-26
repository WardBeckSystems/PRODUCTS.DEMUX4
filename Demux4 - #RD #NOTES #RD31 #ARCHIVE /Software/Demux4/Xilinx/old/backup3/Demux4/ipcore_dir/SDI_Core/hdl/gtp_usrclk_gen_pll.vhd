-- $Revision: 1.1.12.1 $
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


library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;
use ieee.numeric_std.all;


entity gtp_usrclk_gen_pll is
  port(
    gtpoutclk:       in  std_logic;                  --input clock to PLL on dedicated clock routing
    pll_reset_in:    in  std_logic;                 -- reset for PLL

    usrclk:          out std_logic;                 -- output user clock at input clock rate
    usrclk2:         out std_logic;                 -- output user clock at input clock /4
    pipe_clk:        out std_logic;                 -- output clock for SDI pipeline
    pll_locked_out:  out std_logic                  -- locked indicator from PLL
  );                                                 
end gtp_usrclk_gen_pll;

architecture gtp_usrclk_gen_pll_arch of gtp_usrclk_gen_pll is    
--************************** Signal Declarations ****************************
signal       pll_fb:           std_logic;
signal       usrclk2_int:      std_logic;

begin
   pipe_clk <= usrclk2_int;
   usrclk2  <= usrclk2_int;
--   PLL    
    usrclk_pll_inst : entity work.usrclk_pll 
      generic map(
          MULT          =>   3,
          DIVIDE        =>   1,
          OUT0_DIVIDE   =>   3,
          OUT1_DIVIDE   =>   3,
          OUT2_DIVIDE   =>   6,
          OUT3_DIVIDE   =>   66
      )
      port map(
          CLK0_OUT        =>    usrclk,      
          CLK1_OUT        =>    open,
          CLK2_OUT        =>    usrclk2_int,       
          CLK3_OUT        =>    open,
          CLK1_SEL        =>    '0',
          CLK_IN          =>    gtpoutclk,   
          CLKFB_IN        =>    pll_fb,       
          CLKFB_OUT       =>    pll_fb,
          PLL_LOCKED_OUT  =>    pll_locked_out,  
          PLL_RESET_IN    =>    pll_reset_in
      );

       
end gtp_usrclk_gen_pll_arch;
