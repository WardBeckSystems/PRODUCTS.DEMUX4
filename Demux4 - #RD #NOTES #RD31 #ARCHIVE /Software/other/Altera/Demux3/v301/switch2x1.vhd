LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY switch2x1 IS
		PORT(
		in1			: in	STD_LOGIC;
		in2			: in	STD_LOGIC;
		sel			: in	STD_LOGIC;
		out1		: out	STD_LOGIC);
		
END switch2x1;

ARCHITECTURE a OF switch2x1 IS

	
BEGIN
	
	with sel select
		out1<=in1 when '0',
				in2 when '1';		
		
								
				
	
END a;	