-- $Revision: 1.2.10.1 $ $Date: 2011/05/27 15:56:08 $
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
-------------------------------------------------------------------------------- 


library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use ieee.std_logic_unsigned.all;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;

--***********************************Entity Declaration*******************************
entity usrclk_pll is
generic
(
    MULT                : integer           := 2;
    DIVIDE              : integer           := 2;    
    OUT0_DIVIDE         : integer           := 2;
    OUT1_DIVIDE         : integer           := 2;
    OUT2_DIVIDE         : integer           := 2;
    OUT3_DIVIDE         : integer           := 2  
);
port
( 
    CLK0_OUT           : out std_logic;       --
    CLK1_OUT           : out std_logic;       --
    CLK2_OUT           : out std_logic;       --
    CLK3_OUT           : out std_logic;       --
    CLK1_SEL           : in  std_logic;       --
    CLK_IN             : in  std_logic;       --
    CLKFB_IN           : in  std_logic;       --
    CLKFB_OUT          : out std_logic;       --
    PLL_LOCKED_OUT     : out std_logic;       --
    PLL_RESET_IN       : in  std_logic        --
);


end usrclk_pll;

architecture RTL of usrclk_pll is
--*********************************Wire Declarations**********************************

    signal   tied_to_ground_vec_i :   std_logic_vector(15 downto 0);
    signal   tied_to_ground_i     :   std_logic;
    signal   tied_to_vcc_i        :   std_logic;
    signal   clkout0_i            :   std_logic;
    signal   clkout1_i            :   std_logic;
    signal   clkout2_i            :   std_logic;
    signal   clkout3_i            :   std_logic;    

begin

--*********************************** Beginning of Code *******************************

    --  Static signal Assigments    
    tied_to_ground_i         <= '0';
    tied_to_ground_vec_i     <= (others=>'0');
    tied_to_vcc_i            <= '1';

    -- Instantiate a PLL module to divide the reference clock. Uses internal feedback
    -- for improved jitter performance, and to avoid consuming an additional BUFG
    pll_base_i  : PLL_BASE
    generic map
    (
         BANDWIDTH           =>  "OPTIMIZED",        
         CLKFBOUT_MULT       =>  MULT,
         CLKFBOUT_PHASE      =>  0.0,
         CLKIN_PERIOD        =>  6.734006,

         CLKOUT0_DIVIDE      =>  OUT0_DIVIDE,
         CLKOUT1_DIVIDE      =>  OUT1_DIVIDE,
         CLKOUT2_DIVIDE      =>  OUT2_DIVIDE,
         CLKOUT3_DIVIDE      =>  OUT3_DIVIDE,
         CLKOUT4_DIVIDE      =>  1,
         CLKOUT5_DIVIDE      =>  1,

         CLKOUT0_DUTY_CYCLE  =>  0.5,
         CLKOUT1_DUTY_CYCLE  =>  0.5,
         CLKOUT2_DUTY_CYCLE  =>  0.5,
         CLKOUT3_DUTY_CYCLE  =>  0.5,
         CLKOUT4_DUTY_CYCLE  =>  0.5,
         CLKOUT5_DUTY_CYCLE  =>  0.5,

         CLKOUT0_PHASE       =>  0.0,
         CLKOUT1_PHASE       =>  0.0,
         CLKOUT2_PHASE       =>  0.0,
         CLKOUT3_PHASE       =>  0.0,        
         CLKOUT4_PHASE       =>  0.0,
         CLKOUT5_PHASE       =>  0.0,
         CLK_FEEDBACK        =>  "CLKFBOUT",          
         COMPENSATION        =>  "INTERNAL",
         DIVCLK_DIVIDE       =>  DIVIDE,
         REF_JITTER          =>  0.1,                 
         RESET_ON_LOSS_OF_LOCK => FALSE        
    )
    port map
    (
         CLKFBOUT  =>  CLKFB_OUT,
         CLKOUT0   =>  clkout0_i,
         CLKOUT1   =>  clkout1_i,
         CLKOUT2   =>  clkout2_i,
         CLKOUT3   =>  clkout3_i,
         CLKOUT4   =>  open,
         CLKOUT5   =>  open,
         LOCKED    =>  PLL_LOCKED_OUT,
         CLKFBIN   =>  CLKFB_IN,
         CLKIN     =>  CLK_IN,
         RST       =>  PLL_RESET_IN
    );
    
    
    clkout0_bufg_i  :  BUFG   
    port map
    (
        O      =>    CLK0_OUT, 
        I      =>    clkout0_i
    ); 


    clkout1_bufgmux_i  :  BUFGMUX
    generic map(
      CLK_SEL_TYPE => "SYNC"
    )   
    port map
    (
        O      =>    CLK1_OUT,
        I0     =>    clkout1_i,
        I1     =>    clkout0_i,
        S      =>    CLK1_SEL
    );
    
    
    clkout2_bufg_i  :  BUFG   
    port map
    (
        O      =>    CLK2_OUT, 
        I      =>    clkout2_i
    ); 

end RTL;
 
