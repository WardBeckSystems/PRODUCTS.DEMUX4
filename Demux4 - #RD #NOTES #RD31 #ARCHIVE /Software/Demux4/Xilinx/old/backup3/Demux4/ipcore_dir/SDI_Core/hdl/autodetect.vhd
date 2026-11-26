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
-- This module examines a digital video stream and determines which of six
-- supported video standards matches the video stream. The supported video 
-- standards are:
-- 
-- Video Format                            Corresponding Standards
-- ------------------------------------------------------------------------------
-- NTSC 4:2:2 component video              SMPTE 125M,ITU-R BT.601,ITU-R BT.656
-- NTSC 4:2:2 16x9 component video         SMPTE 267M
-- NTSC 4:4:4 component 13.5MHz sample     SMPTE RP 174
-- PAL 4:2:2 component video               ITU-R BT.656
-- PAL 4:2:2 16x9 component video          ITU-R BT.601
-- PAL 4:4:4 component 13.5MHz sample      ITU-R BT.799    
-- 
-- The autodetect module is a finite state machine (FSM) that looks for TRS
-- symbols and measures the number of samples per line of video based on the
-- positions of the TRS symbols.
-- 
-- The FSM executes two main loops, the ACQUIRE loop and the LOCKED loop. In the 
-- ACQUIRE loop, the FSM attempts to find eight consecutive lines with the same
-- number of samples. Once it does this, the FSM then compares the number of
-- samples per video line to that of each of the six known standards. If a
-- a matching standard is found, the FSM sets the locked output and also outputs
-- a 3-bit code representing the video standard on the std output port then
-- it advances to the LOCKED loop.
-- 
-- In the LOCKED loop, the FSM continuously compares the number of samples of 
-- each received video line to the correct number for the current video 
-- standard. If the number of consecutive lines with the incorrect number of 
-- samples exceeds the MAX_ERR_CNT value, then the locked output is negated and 
-- the FSM returns to the ACQUIRE loop.
-- 
-- The autodetect module has the following inputs:
-- 
-- clk: Input clock running at the video word rate.
-- 
-- ce: Clock enable input.
-- 
-- rst: Synchronous reset input.
-- 
-- reacquire: Forces the autodetect unit to redetect the video format when
-- asserted high. This is essentially a synchronous reset to the FSM. The FSM
-- will not start the reacquire loop until the reacquire input goes low.
-- 
-- vid_in: This is the video data input port. If eight bit video is being used, 
-- the LS 2-bits of the vid_in input port should be grounded.
-- 
-- rx_trs: This input must be asserted on the first word of every TRS symbol
-- present in the input video stream.
-- 
-- rx_xyz: This input must be asserted during the XYZ word of every TRS symbol
-- present in the input video stream.
-- 
-- rx_xyz_err: This input must be asserted during when the XYZ word contains an
-- error according to the 4:2:2 format.
-- 
-- rx_xyz_err_4444: This input identifies errors in XYZ words for the 4:4:4:4 
-- formats.
-- 
-- The autodetect module has the following outputs.
-- 
-- std: A 3-bit output port that indicates which standard has been detected. 
-- This code is not valid unless the locked output is asserted. The std code 
-- values are:
-- 
-- 000:    NTSC 4:2:2 component video
-- 001:    invalid
-- 010:    NTSC 4:2:2 16x9 component video
-- 011:    NTSC 4:4:4 13.5MHz component video
-- 100:    PAL 4:2:2 component video
-- 101:    invalid
-- 110:    PAL 4:2:2 16x9 component video
-- 111:    PAL 4:4:4 13.5MHz component video
-- 
-- locked: Asserted high when the autodetect unit is locked to the incoming 
-- video standard.
-- 
-- xyz_err: This signal indicates the detection of an XYZ word error. This 
-- output is generated by multiplexing the rx_xyz_err and rx_xyz_err_4444 inputs
-- together and using the detected video standard as the control for the MUX.
-- 
-- s4444: For the 4444 component video standards, this signal reflects the S 
-- bits in the TRS word. The S bit is 1 for YCbCr and 0 for RGB.
--
-------------------------------------------------------------------------------- 

library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;
use ieee.numeric_std.all;

entity autodetect is
    port (
        clk:            in    std_logic;                       -- clock input
        ce:             in    std_logic;                       -- clock enable
        rst:            in    std_logic;                       -- sync reset input
        reacquire:      in    std_logic;                       -- forces autodetect to reacquire standard
        vid_in:         in    std_logic_vector(9 downto 0);    -- video data input
        rx_trs:         in    std_logic;                       -- must be 1 on first word of TRS
        rx_xyz:         in    std_logic;                       -- must be 1 during the TRS XYZ word
        rx_xyz_err:     in    std_logic;                       -- XYZ word error input for all but 4444
        rx_xyz_err_4444:in    std_logic;                       -- XYZ word error for 4444 standards
        vid_std:        out   std_logic_vector(2 downto 0);    -- video standard code
        locked:         out   std_logic;                       -- asserted when synced to input video
        xyz_err:        out   std_logic;                       -- asserted when XYZ word contain an error
        s4444:          out   std_logic);                      -- status of the S-bit in 4444 XYZ word
end;

architecture rtl of autodetect is

subtype hposition   is unsigned(11 downto 0);
subtype stdcode     is std_logic_vector(2 downto 0);
subtype ecnt_type   is unsigned(3 downto 0);
subtype loops_type  is unsigned(2 downto 0);
    
type STATE is (ACQ0, ACQ1, ACQ2, ACQ3, ACQ4, ACQ5, ACQ6, ACQ7,
               LCK0, LCK1, LCK2, LCK3, ERR0, ERR1, ERR2);


-------------------------------------------------------------------------------
-- Constant definitions
--

--
-- This constant controls the maximum number of allowable consecutive errors 
-- before the FSM begins to reacquire the video standard. Be sure to size
-- error counter's width appropriately with the ERRCNT_WIDTH parameter if this 
-- value is changed.
--
constant MAX_ERR_CNT :      ecnt_type := "1000";

--
-- This group of constants defines the total number of clocks per line 
-- for the various supported video standards.
--
constant CNT_NTSC_422:      hposition := to_unsigned(1716, hposition'length);
constant CNT_NTSC_422_WIDE: hposition := to_unsigned(2288, hposition'length);
constant CNT_NTSC_4444:     hposition := to_unsigned(3432, hposition'length);
constant CNT_PAL_422:       hposition := to_unsigned(1728, hposition'length);
constant CNT_PAL_422_WIDE:  hposition := to_unsigned(2304, hposition'length);
constant CNT_PAL_4444:      hposition := to_unsigned(3456, hposition'length);

--
-- This group of constants defines the encoding of the std variable.
--
constant NTSC_422:          stdcode := "000";
constant NTSC_INVALID:      stdcode := "001";
constant NTSC_422_WIDE:     stdcode := "010";
constant NTSC_4444:         stdcode := "011";
constant PAL_422:           stdcode := "100";
constant PAL_INVALID:       stdcode := "101";
constant PAL_422_WIDE:      stdcode := "110";
constant PAL_4444:          stdcode := "111";

-------------------------------------------------------------------------------
-- Signal definitions
--

-- counters and registers
signal hcnt :           hposition := to_unsigned(1, hposition'length);  -- horizontal counter
signal saved_hcnt :     hposition := (others => '0');                   -- saves the hcnt value of a line
signal current_state :  STATE := ACQ0;                                  -- FSM current state
signal next_state :     STATE;                                          -- FSM next state
signal loops :          loops_type := (others => '0');                  -- iteration counter
signal ecnt :           ecnt_type := (others => '0');                   -- error counter
signal std :            stdcode := (others => '0');                     -- internal vid_std register

-- FSM inputs
signal composite :      std_logic;                                      -- 1 = composite, 0 = component
signal eav :            std_logic;                                      -- asserted when EAV received
signal sav :            std_logic;                                      -- asserted when SAV received
signal loops_eq_0 :     std_logic;                                      -- asserted when loops = 0
signal loops_eq_7 :     std_logic;                                      -- asserted when loops = 7
signal loops_eq_1 :     std_logic;                                      -- asserted when loops = 1
signal match :          std_logic;                                      -- comparator output
signal int_xyz_err :    std_logic;                                      -- error in XYZ protection bits
signal max_errs :       std_logic;                                      -- asserted when ecnt reaches max

-- FSM outputs
signal clr_loops :      std_logic;                                      -- clears loops counter
signal inc_loops :      std_logic;                                      -- increments loops counter
signal clr_ecnt :       std_logic;                                      -- clears the error counter
signal inc_ecnt :       std_logic;                                      -- increments the error counter
signal clr_locked :     std_logic;                                      -- clears the locked output
signal set_locked :     std_logic;                                      -- sets the locked output
signal clr_hcnt :       std_logic;                                      -- clears the hcnt counter
signal match_code :     std_logic_vector(1 downto 0);                   -- comparator control bits
signal ld_std :         std_logic;                                      -- loads the vid std output reg
signal ld_saved_hcnt :  std_logic;                                      -- loads the saved hcnt register
signal ld_s4444 :       std_logic;                                      -- loads the s4444 flip-flop

-- other signals
signal cmp_a :          hposition;                                      -- A input to comparator
signal cmp_b :          hposition;                                      -- B input to comparator
signal samples :        hposition;                                      -- output of samples ROM
signal samples_adr :    std_logic_vector(2 downto 0);                   -- address inputs for samples ROM

begin

    --
    -- hcnt: horizontal counter
    --
    -- The horizontal counter increments every clock cycle to keep track of the
    -- current horizontal position. If clr_hcnt is asserted by the FSM, hcnt is
    -- reloaded with a value of 1. A value of 1 is used because of the latency
    -- involved in detected the TRS symbol and deciding whether to clear hcnt or
    -- not.
    --
    process(clk)
    begin
        if clk'event and clk = '1' then
            if ce = '1' then
                if clr_hcnt = '1' then
                    hcnt <= to_unsigned(1, hcnt'length);
                else
                    hcnt <= hcnt + to_unsigned(1, hcnt'length);
                end if;
            end if;
        end if;
    end process;

    --
    -- saved_hcnt
    --
    -- This register loads the current value of the hcnt counter when 
    -- ld_saved_hcnt is asserted.
    --
    process(clk)
    begin
        if clk'event and clk = '1' then
            if ce = '1' then
                if ld_saved_hcnt = '1' then
                    saved_hcnt <= hcnt;
                end if;
            end if;
        end if;
    end process;

    --
    -- error counter
    --
    -- This counter increments when inc_ecnt is asserted by the FSM. It clears
    -- when the FSM asserts clr_ecnt. When the error counter reaches the 
    -- MAX_ERR_CNT value, max_errs is asserted.
    --
    process(clk)
    begin
        if clk'event and clk = '1' then
            if ce = '1' then
                if rst = '1' or clr_ecnt = '1' then
                    ecnt <= (others => '0');
                elsif inc_ecnt = '1' then
                    ecnt <= ecnt + to_unsigned(1, ecnt'length);
                end if;
            end if;
        end if;
    end process;

    max_errs <= '1' when ecnt = MAX_ERR_CNT else '0';

    --
    -- loops
    --
    -- This iteration counter is used by the FSM for two purposes. First, it is
    -- used to count the number of consecutive times that the SAV occurs at the 
    -- same hcnt value. Second, it is used to index through the samples ROM to 
    -- search for a matching video standard.
    --
    process(clk)
    begin
        if clk'event and clk = '1' then
            if ce = '1' then
                if rst = '1' or clr_loops = '1' then
                    loops <= (others => '0');
                elsif inc_loops = '1' then
                    loops <= loops + to_unsigned(1, loops'length);
                end if;
            end if;
        end if;
    end process;

    --
    -- std
    --
    -- This register holds the code representing the video standard found by the
    -- FSM. If the FSM asserted ld_std, the register loads the current value of 
    -- the loops iteration counter.
    --
    process(clk, rst)
    begin
        if clk'event and clk = '1' then
            if ce = '1' then
                if ld_std = '1' then
                    std <= std_logic_vector(loops);
                end if;
            end if;
        end if;
    end process;

    -------------------------------------------------------------------------------
    -- FSM
    --
    -- The finite state machine is implemented in three processes, one for the
    -- current_state register, one to generate the next_state value, and the
    -- third to decode the current_state to generate the outputs.
     
    --
    -- FSM: current_state register
    --
    -- This code implements the current state register. It loads with the ACQ0
    -- state on reset and the next_state value with each rising clock edge.
    --
    process(clk)
    begin
        if clk'event and clk = '1' then
            if ce = '1' then
                if rst = '1' or reacquire = '1' then
                    current_state <= ACQ0;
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
    process(current_state, rx_trs, eav, sav, int_xyz_err, composite, loops_eq_0,
            loops_eq_1, loops_eq_7, match, max_errs)
    begin
        case current_state is
            when ACQ0 =>    
                next_state <= ACQ1;

            when ACQ1 =>    
                if rx_trs = '1' then
                    next_state <= ACQ2;
                else
                    next_state <= ACQ1;
                end if;

            when ACQ2 =>   
                if eav = '1' or (sav = '1' and composite = '1') then
                    next_state <= ACQ1;
                elsif sav = '0' then
                    next_state <= ACQ2;
                else
                    if loops_eq_0 = '1' then
                        next_state <= ACQ3;
                    elsif loops_eq_1 = '1' then
                        next_state <= ACQ4;
                    elsif loops_eq_7 = '1' then
                        next_state <= ACQ5;
                    else
                        next_state <= ACQ7;
                    end if;
                end if;
                            
            when ACQ3 =>   
                next_state <= ACQ1;

            when ACQ4 =>   
                next_state <= ACQ1;

            when ACQ5 =>   
                if match = '1' then
                    next_state <= ACQ6;
                else
                    next_state <= ACQ0;
                end if;

            when ACQ6 =>   
                if match = '1' then
                    next_state <= LCK0;
                elsif loops_eq_7 = '1' then
                    next_state <= ACQ0;
                else
                    next_state <= ACQ6;
                end if;

            when ACQ7 =>   
                if match = '1' then
                    next_state <= ACQ1;
                else
                    next_state <= ACQ0;
                end if;

            when LCK0 =>   
                if rx_trs = '1' then
                    next_state <= LCK1;
                else
                    next_state <= LCK0;
                end if;

            when LCK1 =>   
                if eav = '1' then
                    next_state <= LCK0;
                elsif sav = '1' and int_xyz_err = '1' then
                    next_state <= ERR0;
                elsif sav = '1' and int_xyz_err = '0' then
                    next_state <= LCK2;
                else
                    next_state <= LCK1;
                end if;

            when LCK2 =>   
                if match = '1' then
                    next_state <= LCK3;
                else
                    next_state <= ERR1;
                end if;

            when LCK3 =>   
                next_state <= LCK0;
                    
            when ERR0 =>   
                next_state <= ERR1;

            when ERR1 =>   
                next_state <= ERR2;

            when ERR2 =>   
                if max_errs = '1' then
                    next_state <= ACQ0;
                else
                    next_state <= LCK0;
                end if;

            when others =>
                next_state <= ACQ0;
        end case;
    end process;
            
    --
    -- FSM: outputs
    --
    -- This block decodes the current state to generate the various outputs of 
    -- the FSM.
    --
    process(current_state, std, rx_xyz)
    begin
        -- Unless specifically assigned in the case statement, all FSM outputs
        -- are low.
        clr_loops     <= '0';
        inc_loops     <= '0';
        clr_ecnt      <= '0';
        inc_ecnt      <= '0';
        clr_locked    <= '0';
        set_locked    <= '0';
        clr_hcnt      <= '0';
        ld_saved_hcnt <= '0';
        match_code    <= "00";
        ld_std        <= '0';
        ld_s4444      <= '0';
        
        case current_state is
            when ACQ0 =>
                clr_locked <= '1';
                clr_ecnt <= '1';
                clr_loops <= '1';

            when ACQ2 =>
                if rx_xyz = '1' then
                    ld_s4444 <= '1';
                else
                    ld_s4444 <= '0';
                end if;

            when ACQ3 =>   
                inc_loops <= '1';
                clr_hcnt <= '1';

            when ACQ4 =>
                ld_saved_hcnt <= '1';
                clr_hcnt <= '1';
                inc_loops <= '1';

            when ACQ5 =>
                match_code <= "00";
                inc_loops <= '1';
                clr_hcnt <= '1';

            when ACQ6 =>
                inc_loops <= '1';
                ld_std <= '1';
                match_code <= "01";

            when ACQ7 =>
                match_code <= "00";
                clr_hcnt <= '1';
                inc_loops <= '1';

            when LCK0 =>   
                set_locked <= '1';

            when LCK1 =>   
                if rx_xyz = '1' and (std = PAL_4444 or std = NTSC_4444) then
                    ld_s4444 <= '1';
                else
                    ld_s4444 <= '0';
                end if;

            when LCK2 => 
                match_code <= "10";
                clr_hcnt <= '1';

            when LCK3 =>
                clr_ecnt <= '1';

            when ERR0 =>   
                clr_hcnt <= '1';

            when ERR1 =>   
                inc_ecnt <= '1';

            when others =>

        end case;            
    end process;

    --
    -- locked flip-flop
    --
    -- The locked signal is generated by the FSM to indicate when it is properly
    -- synchronized with the incoming video stream. This flip-flop is set when 
    -- the set_locked signal is asserted by the FSM and cleared when the 
    -- clr_locked signal is asserted by the FSM.
    --
    process(clk)
    begin
        if clk'event and clk = '1' then
            if ce = '1' then
                if rst = '1' or clr_locked = '1' then
                    locked <= '0';
                elsif set_locked = '1' then
                    locked <= '1';
                end if;
            end if;
        end if;
    end process;

    --
    -- These statements generate the composite, eav, sav, and int_xyz_err sigals.
    --
    composite <= not vid_in(9);
    eav <= vid_in(6) and rx_xyz;
    sav <= not vid_in(6) and rx_xyz;
    int_xyz_err <= rx_xyz_err_4444 when (std = NTSC_4444) or (std = PAL_4444) 
                   else rx_xyz_err; 

    --
    -- These statements decode the loops interation counter.
    --
    loops_eq_0 <= '1' when loops = "000" else '0';
    loops_eq_1 <= '1' when loops = "001" else '0';
    loops_eq_7 <= '1' when loops = "111" else '0';

    --
    -- This is the samples ROM. It contains the total number of samples on a 
    -- video line for each of the eight supported video standards.
    --
    process(samples_adr)
    begin
        case samples_adr is
            when NTSC_422 =>       samples <= CNT_NTSC_422;
            when NTSC_422_WIDE =>  samples <= CNT_NTSC_422_WIDE;
            when NTSC_4444 =>      samples <= CNT_NTSC_4444;
            when PAL_422 =>        samples <= CNT_PAL_422;
            when PAL_422_WIDE =>   samples <= CNT_PAL_422_WIDE;
            when PAL_4444 =>       samples <= CNT_PAL_4444;
            when others =>         samples <= (others => '0');
        end case;   
    end process;

    --
    -- This code implements a MUX to generate the address into the samples 
    -- counter. This address can come from either the loops counter or the std 
    -- register depending on the MSB of the match_code from the FSM.
    --
    samples_adr <= std when match_code(1) = '1' else std_logic_vector(loops);

    --
    -- This code implements the comparator that generates the match input to the
    -- FSM. It can compare hcnt to saved_hcnt, hcnt to the output of the samples
    -- ROM, or saved_hcnt to the output of the samples ROM depending the 
    -- match_code value.
    --
    cmp_a <= samples when match_code(0) = '1' else hcnt;
    cmp_b <= samples when match_code(1) = '1' else saved_hcnt;
    match <= '1' when cmp_a = cmp_b else '0';

     
    --
    -- Output register for s4444 signal
    --
    process(clk)
    begin
        if clk'event and clk = '1' then
            if ce = '1' then
                if ld_s4444 = '1' and int_xyz_err = '0' then
                    s4444 <= vid_in(5);
                end if;
            end if;
        end if;
    end process;

    --
    -- vid_std output register
    --
    process(clk)
    begin
        if clk'event and clk = '1' then
            if ce = '1' then
                if set_locked = '1' then
                    vid_std <= std;
                end if;
            end if;
        end if;
    end process;

    xyz_err <= int_xyz_err;

end rtl;