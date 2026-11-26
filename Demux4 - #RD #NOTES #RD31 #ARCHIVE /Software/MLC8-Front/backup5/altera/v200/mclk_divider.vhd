LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;
--devide down 12.288 Meg oscillator for PWM rate.

ENTITY mclk_divider IS
		PORT(
		
		mclk						: in	STD_LOGIC;
		output_clock				: out	STD_LOGIC);
		
END mclk_divider;

ARCHITECTURE a OF mclk_divider IS
		
		
		signal counter  : STD_LOGIC_VECTOR(6 DOWNTO 0);
		
		
	begin
		
	process (mclk)
		BEGIN
		if rising_edge(mclk) THEN
				--if counter<"0000000"  THEN
					counter<=counter+1;
				--else 
				--counter<="0000000";
				--end if;
		end if;	
		output_clock<=counter(6);
	
	end process;
	
END a;

