LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
--USE ieee.std_logic_unsigned.all;

ENTITY latch8 IS
		PORT(
		in0				: IN	STD_LOGIC;
		in1				: IN	STD_LOGIC;
		in2				: IN	STD_LOGIC;
		in3				: IN	STD_LOGIC;
		in4				: IN	STD_LOGIC;
		in5				: IN	STD_LOGIC;
		in6				: IN	STD_LOGIC;
		in7				: IN	STD_LOGIC;
		le				: IN	STD_LOGIC;
		clk				: IN	STD_LOGIC;
		out0			: out	STD_LOGIC;
		out1			: out	STD_LOGIC;
		out2			: out	STD_LOGIC;
		out3			: out	STD_LOGIC;
		out4			: out	STD_LOGIC;
		out5			: out	STD_LOGIC;
		out6			: out	STD_LOGIC;
		out7			: out	STD_LOGIC);
		
END latch8;

ARCHITECTURE a OF latch8 IS
	--SIGNAL counter : STD_LOGIC_VECTOR(7 DOWNTO 0);

BEGIN
	process (clk)
	BEGIN
	
	IF rising_edge(clk) and le='0' THEN
		
			out0<=in0; 
			out1<=in1; 
			out2<=in2; 
			out3<=in3; 
			out4<=in4; 
			out5<=in5; 
			out6<=in6; 
			out7<=in7; 
	end if;
	end process;
	
END a;
