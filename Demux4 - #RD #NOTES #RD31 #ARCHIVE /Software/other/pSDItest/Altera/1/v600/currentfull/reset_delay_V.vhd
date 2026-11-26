LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY reset_delay_V IS
		PORT(
		clk				: IN	STD_LOGIC;
		reset				: IN	STD_LOGIC;
		resout				: out	STD_LOGIC);
		
		
END reset_delay_V;

ARCHITECTURE a OF reset_delay_V IS
	SIGNAL counter : STD_LOGIC_VECTOR(5 DOWNTO 0);

BEGIN
	process (clk,reset)
	BEGIN
	
	IF rising_edge(clk) THEN
		if reset='0' then
		counter<="000000";
		else
			 counter<=counter+1;
			if counter(5)='1' then
			resout<='1';
			else
			resout<='0';
			end if;
		end if;
			
	end if;
	end process;
	
END a;
