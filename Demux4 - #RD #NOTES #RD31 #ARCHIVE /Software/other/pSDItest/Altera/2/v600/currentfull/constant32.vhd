LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;
ENTITY constant32 IS
	
	PORT
	(
		
		output32				: OUT	STD_LOGIC_VECTOR(31 DOWNTO 0)
		
		
	);
END constant32;


ARCHITECTURE a OF constant32 IS
	
	constant constant_out	:STD_LOGIC_VECTOR(31 DOWNTO 0):=x"12345678";
	
BEGIN

	
output32<=constant_out;

	
END a;
