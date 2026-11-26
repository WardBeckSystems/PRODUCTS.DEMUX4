-------------------------------------------------------------------------------- 
-- Copyright (c) 2007 Xilinx, Inc. 
-- All Rights Reserved 
-------------------------------------------------------------------------------- 
--   ____  ____ 
--  /   /\/   / 
-- /___/  \  /   Vendor: Xilinx 
-- \   \   \/    Author: Reed P.Tidwell, Advanced Product Division, Xilinx, Inc.
--  \   \        Filename: $RCSfile: fifo_28x16.vhd,v $
--  /   /        Date Last Modified:  $Date: 2007-10-25 15:25:13-06 $
-- /___/   /\    Date Created: October 2, 2007
-- \   \  /  \ 
--  \___\/\___\ 
-- 
--
-- Revision History: 
-- $Log: fifo_28x16.vhd,v $
-- Revision 1.2  2007-10-25 15:25:13-06  reedt
-- Initial release.
--
--
-------------------------------------------------------------------------------- 
--
-- LIMITED WARRANTY AND DISCLAMER. These designs are provided to you "as is" or 
-- as a template to make your own working designs exclusively with Xilinx
-- products. Xilinx and its licensors make and you receive no warranties or 
-- conditions, express, implied, statutory or otherwise, and Xilinx specifically
-- disclaims any implied warranties of merchantability, non-infringement, or 
-- fitness for a particular purpose. Xilinx does not warrant that the functions
-- contained in these designs will meet your requirements, or that the operation
-- of these designs will be uninterrupted or error free, or that defects in the 
-- Designs will be corrected. Furthermore, Xilinx does not warrant or make any 
-- representations regarding use or the results of the use of the designs in 
-- terms of correctness, accuracy, reliability, or otherwise. The designs are 
-- not covered by any other agreement that you may have with Xilinx. 
--
-- LIMITATION OF LIABILITY. In no event will Xilinx or its licensors be liable 
-- for any damages, including without limitation direct, indirect, incidental, 
-- special, reliance or consequential damages arising from the use or operation 
-- of the designs or accompanying documentation, however caused and on any 
-- theory of liability. This limitation will apply even if Xilinx has been 
-- advised of the possibility of such damage. This limitation shall apply 
-- not-withstanding the failure of the essential purpose of any limited 
-- remedies herein.
-------------------------------------------------------------------------------- 
--
--  This module infers a 28 x 16 Distributed RAM and uses it in a FIFO.
--  This is an asynchronous FIFO and is designed to be used in systems where 
--  where neither reading, nor writing is done in bursts.  Therefore, the 
--  updating of the flags and levels is not instantaneous.  They are however, 
--  synchronized between domains for glitch-free operation.
--
--------------------------------------------------------------------------------
library IEEE;
library UNISIM;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;
use IEEE.STD_LOGIC_ARITH.ALL;
use UNISIM.VComponents.all;
use IEEE.STD_LOGIC_SIGNED.ALL;

entity fifo_28x16 is
  port(	
    wr_clk:	  in std_logic;	   -- write clock
    rd_clk:    in std_logic;   -- read clock 
    rst:       in std_logic;   -- async_reset
    sync_en:   in std_logic;   -- enables synchronous operation (if wr_clk = rd_clk)
    wr_ce:     in std_logic;   -- write clock enable
    rd_ce:     in std_logic;   -- read clock enable
    wr_en:     in std_logic;   -- write enable
    rd_en:     in std_logic;   -- read enable
    din:       in std_logic_vector(27 downto 0);  -- data_in
   
    dout:      out std_logic_vector(27 downto 0);  -- output data
    empty:     out std_logic;
    underflow: out std_logic;
    full:      out std_logic;
    overflow:  out std_logic;
    level:     out std_logic_vector(3 downto 0)

);
end entity fifo_28x16;

architecture fifo_28x16_arch of fifo_28x16 is
   constant  RAM_WIDTH: integer  :=28;
   constant  RAM_ADDR_BITS: integer := 4;
   constant  RAM_ADDR_MSB: integer := 2**RAM_ADDR_BITS -1;

   type memory is array (RAM_ADDR_MSB downto 0) of std_logic_vector(RAM_WIDTH-1 downto 0);
   signal fifo_ram: memory ; -- RAM storage

   signal ram_out:                           std_logic_vector(RAM_WIDTH-1 downto 0);   -- RAM output

   signal rd_ptr, wr_ptr, last_wr:           std_logic_vector(RAM_ADDR_BITS+1 downto 0); -- FIFO Pointers
   signal rd_addr, wr_addr:                  std_logic_vector(RAM_ADDR_BITS-1 downto 0); -- ram_addresses
   signal rd_index, wr_index:                integer;
   signal rd_ptr_wr_dom_1, rd_ptr_wr_dom_2:  std_logic_vector(RAM_ADDR_BITS+1 downto 0); -- synchronizing regs
   signal last_wr_rd_dom_1, last_wr_rd_dom_2:std_logic_vector(RAM_ADDR_BITS+1 downto 0); -- synchronizing regs
   signal rd_rev_wr_dom, wr_rev:             std_logic_vector(1 downto 0);               -- revolution counters


   signal ptr_diff_rd_dom:                   std_logic_vector(RAM_ADDR_BITS+1 downto 0);
   signal sync_empty:                        std_logic;        -- 2 versions of empty flag depending on
   signal async_empty:                       std_logic;        -- if FIFO is in synchronous mode or not

   begin
--                                                         
-- infer RAM
--   
   process (wr_clk) is
   begin 
     if (wr_clk'event and wr_clk = '1') then
       if (wr_en = '1' and wr_ce = '1') then
          fifo_ram(wr_index) <= din;
       end if;
     end if;
   end process;

   ram_out <= fifo_ram(rd_index);  

-- 
-- pointers and flags
--
   -- parse pointers into addresses and revolutuion numbers 
   wr_addr <= wr_ptr(RAM_ADDR_BITS-1 downto 0);
   rd_addr <= rd_ptr(RAM_ADDR_BITS-1 downto 0);
   wr_index <= conv_integer(wr_addr);    
   rd_index <= conv_integer(rd_addr);
   sync_empty <=  '1' when rd_ptr = last_wr else '0';  
   empty <= sync_empty when sync_en = '1' else async_empty;
-- create revolution numbers as GRAY codes
-- revolution numbers are used in the write-clock  domain only
   process (rd_ptr_wr_dom_2, wr_ptr) is
   begin
     case (rd_ptr_wr_dom_2(RAM_ADDR_BITS+1 downto  RAM_ADDR_BITS))is 
       when b"00" => rd_rev_wr_dom <=      b"00";  -- rev is a Gray code
       when b"01" => rd_rev_wr_dom <=      b"01";
       when b"10" => rd_rev_wr_dom <=      b"11";
       when others => rd_rev_wr_dom <=     b"10";
     end case;
     
     case (wr_ptr(RAM_ADDR_BITS+1 downto  RAM_ADDR_BITS)) is
       when b"00" => wr_rev <=        b"00";  -- rev is a Gray code
       when b"01" => wr_rev <=        b"01";
       when b"10" => wr_rev <=        b"11";
       when others => wr_rev <=       b"10";
     end case;
   end process;
    
-- Create and synchronize flags
   level <= ptr_diff_rd_dom(RAM_ADDR_BITS-1 downto 0);

--   
--  Move pointers
--
   -- Write-clock domain 
   process (wr_clk) is   
   begin 
     if (wr_clk'event and wr_clk = '1') then
       if (wr_ce = '1') then
         if (wr_en = '1') then
           wr_ptr <= wr_ptr+1;
           last_wr <= wr_ptr;
         end if;  
         rd_ptr_wr_dom_1 <= rd_ptr;
         rd_ptr_wr_dom_2 <= rd_ptr_wr_dom_1;
       
         -- if revs are different and addresses match, it is full
         if (wr_rev /= rd_rev_wr_dom and wr_addr = rd_ptr_wr_dom_2(RAM_ADDR_BITS-1 downto 0)) then
           full <= '1';
         else
           full <= '0';
         end if;
         if (wr_rev(1) /= rd_rev_wr_dom(1) and wr_rev(0) /= rd_rev_wr_dom(0))then
           overflow<= '1';
         else
           overflow <='0';
         end if;
       end if; -- if (wr_ce)
     end if;
   end process;
   
   -- Read-clock domain
   process(rd_clk) is
   begin
     if (rd_clk'event and rd_clk = '1') then
       if (rd_ce = '1') then
         dout <= ram_out;
         if (rd_en ='1' and  (sync_en and sync_empty) /= '1' ) then-- if in sync mode, dont move if empty
           rd_ptr <= rd_ptr + '1';
         end if;
         -- synchonize write pointer into read clock domain   
         last_wr_rd_dom_1 <= last_wr;
         last_wr_rd_dom_2 <= last_wr_rd_dom_1;
       
         ptr_diff_rd_dom <= rd_ptr - last_wr_rd_dom_2;
         -- if pointers (revs and addresses) match, it is empty
         if  (rd_ptr = last_wr_rd_dom_2) then
           async_empty <= '1';
         else
           async_empty <= '0';
         end if;  
         -- if the pointer subtract is negative, there is an underflow
         underflow <= ptr_diff_rd_dom(RAM_ADDR_BITS+1);    
       end if;-- if (rd_ce)
     end if;    
		end process;			
end architecture fifo_28x16_arch;
