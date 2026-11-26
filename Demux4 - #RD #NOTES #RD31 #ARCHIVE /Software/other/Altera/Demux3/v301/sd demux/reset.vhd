LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY reset IS
		PORT(
		ResIN1				: IN	STD_LOGIC;
		ResIN2				: IN	STD_LOGIC;
		ResIN3				: IN	STD_LOGIC;
		ResIN4				: IN	STD_LOGIC;
		ResING				: IN	STD_LOGIC;
		Resout1				: out	STD_LOGIC;
		Resout2				: out	STD_LOGIC;
		Resout3				: out	STD_LOGIC;
		Resout4				: out	STD_LOGIC);
	
		
END reset;

ARCHITECTURE a OF reset IS
--	SIGNAL counter : STD_LOGIC_VECTOR(7 DOWNTO 0);

BEGIN
		Resout1 <= ResIN1 and ResING; --reset 1 is reset1 and reset global
		Resout2 <= ResIN2 and ResING;
		Resout3 <= ResIN3 and ResING;
		Resout4 <= ResIN4 and ResING;
	
END a;