LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;
--lengthen strobe pulse for blanking
ENTITY blanking_pulse IS
		PORT(
		
		pulse_in							: in	STD_LOGIC;
		mclk							: in	STD_LOGIC;
		pulse_out						: out	STD_LOGIC);

END blanking_pulse;


ARCHITECTURE a OF blanking_pulse IS
	
	SIGNAL counter : STD_LOGIC_vector(11 downto 0);
	
	
begin
	process (pulse_in,mclk)
		BEGIN

			IF (pulse_in='1') then
				counter<="000010000000";
				elsif ((rising_edge(mclk)) and (counter/="000000000000"))then
					counter<=counter-1;
			end if;
			
			IF (counter="000000000000") then
				pulse_out<='0';
				else 
				pulse_out<='1';
			end if;
			
		
	end process;
	
		
END a;