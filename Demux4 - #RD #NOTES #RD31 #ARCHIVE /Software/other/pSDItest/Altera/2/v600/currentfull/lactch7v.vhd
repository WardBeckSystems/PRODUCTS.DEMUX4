LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY latch7 IS
		PORT(
		input			: IN	STD_LOGIC_VECTOR(6 DOWNTO 0);
		clk				: IN	STD_LOGIC;
		output			: out	STD_LOGIC_VECTOR(6 DOWNTO 0));
		
END latch7;

ARCHITECTURE a OF latch7 IS
	--SIGNAL counter : STD_LOGIC_VECTOR(7 DOWNTO 0);

BEGIN
	process (clk)
	BEGIN
	
	IF rising_edge(clk) THEN
		output(6 DOWNTO 0)<=input(6 DOWNTO 0);
			
	end if;
	end process;
	
END a;
