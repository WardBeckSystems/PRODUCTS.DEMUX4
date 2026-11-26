LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

--modulate data in with pulsew0 and w1 by switching between the 2 based on data in value
--25% duty cycle indicates 0(64 cycles followed by 8 inactive (0) for framing)
--75% duty cycle indicates 1(64 cycles followed by 8 inactive (0) for framing)
ENTITY pwm_mod IS
		PORT(
		
		pulsew0						: in	STD_LOGIC;--25% duty cycle indicates 0
		pulsew1						: in	STD_LOGIC;--75% duty cycle indicates 1
		input_data					: in	STD_LOGIC;
		output_data					: out	STD_LOGIC);
		
		
END pwm_mod;


ARCHITECTURE a OF pwm_mod IS
	SIGNAL sel : STD_LOGIC;
begin

	process (pulsew0)
		BEGIN
			IF rising_edge(pulsew0)  THEN
					if input_data='0' then
					sel<='0';
					else
					sel<='1';
					end if;
					
					
	
					
					
			end if;
	end process;
	
		output_data<=(pulsew0 and not sel) or (pulsew1 and  sel);
			
	
	
		END a;