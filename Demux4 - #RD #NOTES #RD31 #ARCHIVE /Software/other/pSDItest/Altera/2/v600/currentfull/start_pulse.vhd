LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY start_pulse IS
		PORT(
		vertical				: IN	STD_LOGIC;
		horizontal				: in	STD_LOGIC;
		ntsc					: out	STD_LOGIC;
		pal						: out	STD_LOGIC;
		start					: out	STD_LOGIC);
		
END start_pulse;

ARCHITECTURE a OF start_pulse IS
	SIGNAL start_counter : STD_LOGIC_VECTOR(3 DOWNTO 0);
	SIGNAL line_counter : STD_LOGIC_VECTOR(8 DOWNTO 0);
BEGIN
	process (horizontal)
	BEGIN
	IF rising_edge(horizontal)  THEN
	
		if vertical='0' then
			start_counter<="0000";
			start<='0';
		else
			start_counter<=start_counter+1;
				if start_counter="0111" then 
				start<='1';
				else
				start<='0';
				end if;
		end if;
		
	end if;
	end process;
	

	
	process (horizontal,vertical)
	BEGIN
		if vertical='1' then
			line_counter<="000000000";	
		
		elsif	rising_edge(horizontal)  THEN			
		line_counter<=line_counter+1;
		
	end if;
	end process;
	

END a;
