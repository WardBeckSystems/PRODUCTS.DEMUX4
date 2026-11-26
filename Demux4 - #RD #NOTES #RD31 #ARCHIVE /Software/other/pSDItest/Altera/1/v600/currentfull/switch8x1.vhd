LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY switch8x1 IS
		PORT(
		in1			: in	STD_LOGIC;
		in2			: in	STD_LOGIC;
		in3			: in	STD_LOGIC;
		in4			: in	STD_LOGIC;
		in5			: in	STD_LOGIC;
		in6			: in	STD_LOGIC;
		in7			: in	STD_LOGIC;
		in8			: in	STD_LOGIC;
		
		
		
		
		sel			: in	STD_LOGIC_vector(2 downto 0);
		out1		: out	STD_LOGIC);
		
END switch8x1;

ARCHITECTURE a OF switch8x1 IS

	
BEGIN
	
	with sel select
		out1<=
		in1 when "000",
		in2 when "001",
		in3 when "010",
		in4 when "011",
		in5 when "100",
		in6 when "101",
		in7 when "110",
		in8 when "111";
		
		
		
END a;	