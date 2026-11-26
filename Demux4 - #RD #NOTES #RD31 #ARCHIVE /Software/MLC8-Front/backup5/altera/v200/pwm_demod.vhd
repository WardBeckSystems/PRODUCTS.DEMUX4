LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

--demodulate data in 
--25% duty cycle indicates 0(64 cycles followed by 8 inactive (0) for framing)
--75% duty cycle indicates 1(64 cycles followed by 8 inactive (0) for framing)

ENTITY pwm_demod IS
		PORT(
		
		mclk							: in	STD_LOGIC;--25% duty cycle indicates 0
		pwm_data						: in	STD_LOGIC;--75% duty cycle indicates 1
		output_strobe					: out	STD_LOGIC;
		output_clk						: out	STD_LOGIC;
		output_data						: out	STD_LOGIC;
		blanking						: out	STD_LOGIC);

END pwm_demod;


ARCHITECTURE a OF pwm_demod IS
	SIGNAL sample_clk_edge : STD_LOGIC;
	SIGNAL sample_clk_reset : STD_LOGIC;
	SIGNAL sample_clk_enable : STD_LOGIC;
	SIGNAL sample_clk_counter : STD_LOGIC_vector(11 downto 0);
	SIGNAL latch_counter : STD_LOGIC_vector(12 downto 0);
	
begin
	process (pwm_data,mclk,sample_clk_edge)
		BEGIN

------data strobe generation

			IF (pwm_data='1') then
				latch_counter<="0000000000000";
				else 
					if rising_edge(mclk)  then
					latch_counter<=latch_counter+1;
					end if;
			end if;
				
			if ((latch_counter>"0001111111111") and (latch_counter<"0011000000000")) then
				output_strobe<='1';
				else
				output_strobe<='0';
			end if;
		
		if ((latch_counter>"0001111000000") and (latch_counter<"0100000011111")) then
				blanking<='0';
				else
				blanking<='1';
			end if;
		
-------sample clock generation		

		if  rising_edge(mclk) then
			sample_clk_edge<=pwm_data;
			
		end if;
		if rising_edge(sample_clk_edge) then
				sample_clk_enable<='1';
				end if;
					
			IF (rising_edge(mclk)) then
				 if (sample_clk_enable='1') then
					sample_clk_counter<=sample_clk_counter+1;
				else 
				sample_clk_counter<="000000000000";
				end if;
			end if;
			
			
				-- if (pwm_data='0') then---
				if (sample_clk_counter="000100000111") then---
					sample_clk_enable<='0';
				end if;		
				
			output_clk<=not sample_clk_enable;
	end process;
	
		output_data<=pwm_data;
END a;