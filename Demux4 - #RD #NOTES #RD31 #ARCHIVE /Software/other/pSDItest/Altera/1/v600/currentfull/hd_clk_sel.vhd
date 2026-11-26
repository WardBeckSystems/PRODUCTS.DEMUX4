LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;
ENTITY hd_clk_sel IS
	
	PORT
	(
		clk1				: in	STD_LOGIC;
		clk2				: in	STD_LOGIC;
		clk3				: in	STD_LOGIC;
		clk4				: in	STD_LOGIC;
		clk_out				: out	STD_LOGIC;
		HD1					: in	STD_LOGIC;
		HD2					: in	STD_LOGIC;
		HD3					: in	STD_LOGIC;
		HD4					: in	STD_LOGIC		);
		
		
	
END hd_clk_sel;


ARCHITECTURE a OF hd_clk_sel IS
	
	
	
BEGIN

	
clk_out <=(clk1 and HD1) or
			 (clk2 and not HD1 and HD2) or 
			(clk3 and not HD1 and not HD2 and HD3) or 
			(clk4 and not HD1 and not HD2 and not HD3 and HD4);

END a; 
