LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY eq7 IS
		PORT(
		input1			: IN	STD_LOGIC_VECTOR(6 DOWNTO 0);
		input2			: IN	STD_LOGIC_VECTOR(6 DOWNTO 0);
		EQ				: out	STD_LOGIC;
		zero			: out	STD_LOGIC);
		
END eq7;

ARCHITECTURE a OF eq7 IS
		signal sig1			: STD_LOGIC;
		signal sig2			: STD_LOGIC;
BEGIN
			
		sig1<='1' when input1=input2 	else  '0' ;
		sig2<='1' when (input1="0000000" and input2="0000000") 	else '0' ;
		EQ<=sig1 and not sig2;
		zero<=sig2;
END a;
