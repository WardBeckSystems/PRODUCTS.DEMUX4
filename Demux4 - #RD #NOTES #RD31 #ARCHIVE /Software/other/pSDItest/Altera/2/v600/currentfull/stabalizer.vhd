LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY stabalizer IS
		PORT(
		FS				: IN	STD_LOGIC;
		FS256			: IN	STD_LOGIC;
		output			: out	STD_LOGIC);
		
END stabalizer;
--this process generates srclock pulses to add for missing pulses
-- to stabalize the PLL.
ARCHITECTURE a OF stabalizer IS
	SIGNAL counter 	: STD_LOGIC_VECTOR(7 DOWNTO 0);
	SIGNAL reset 	: STD_LOGIC;
BEGIN

	process (FS256)
	BEGIN
	
--	if falling_edge(FS) then
--	reset<='1';
--	end if;
	
	IF rising_edge(FS256) THEN
		if fs='1' then
		counter<="00000000";
		--reset<='0';
		else 
			counter<=counter+1;
		end if;
		
			if (counter < "10000001" or counter >"11100000") then
				output<='0';
				else
				output<='1';
			end if;
	end if;
	
	end process;
	
END a;
