LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY switch16x1 IS
		PORT(
		in1			: in	STD_LOGIC;
		in2			: in	STD_LOGIC;
		in3			: in	STD_LOGIC;
		in4			: in	STD_LOGIC;
		in5			: in	STD_LOGIC;
		in6			: in	STD_LOGIC;
		in7			: in	STD_LOGIC;
		in8			: in	STD_LOGIC;
		in9			: in	STD_LOGIC;
		in10			: in	STD_LOGIC;
		in11			: in	STD_LOGIC;
		in12			: in	STD_LOGIC;
		in13			: in	STD_LOGIC;
		in14			: in	STD_LOGIC;
		in15			: in	STD_LOGIC;
		in16			: in	STD_LOGIC;
		
		
		
		sel			: in	STD_LOGIC_vector(3 downto 0);
		out1		: out	STD_LOGIC);
		
END switch16x1;

ARCHITECTURE a OF switch16x1 IS

	
BEGIN
	
	with sel select
		out1<=
		in1 when "0000",
		in2 when "0001",
		in3 when "0010",
		in4 when "0011",
		in5 when "0100",
		in6 when "0101",
		in7 when "0110",
		in8 when "0111",	
		
		in9 when "1000",
		in10 when "1001",
		in11 when "1010",
		in12 when "1011",
		in13 when "1100",
		in14 when "1101",
		in15 when "1110",
		in16 when "1111";	
		
		
		
END a;	