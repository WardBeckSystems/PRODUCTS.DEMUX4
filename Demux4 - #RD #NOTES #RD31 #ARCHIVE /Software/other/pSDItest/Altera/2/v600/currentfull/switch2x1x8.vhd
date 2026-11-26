LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY switch2x1x8 IS
		PORT(
		in11			: in	STD_LOGIC;
		in12			: in	STD_LOGIC;
		in13			: in	STD_LOGIC;
		in14			: in	STD_LOGIC;
		in15			: in	STD_LOGIC;
		in16			: in	STD_LOGIC;
		in17			: in	STD_LOGIC;
		in18			: in	STD_LOGIC;
		
		
		lrclk1			: in	STD_LOGIC;
		sclk1			: in	STD_LOGIC;	
		
		in21			: in	STD_LOGIC;
		in22			: in	STD_LOGIC;
		in23			: in	STD_LOGIC;
		in24			: in	STD_LOGIC;
		in25			: in	STD_LOGIC;
		in26			: in	STD_LOGIC;
		in27			: in	STD_LOGIC;
		in28			: in	STD_LOGIC;
		
		lrclk2			: in	STD_LOGIC;
		sclk2			: in	STD_LOGIC;
		
		sel			: in	STD_LOGIC;
		
		out1		: out	STD_LOGIC;
		out2		: out	STD_LOGIC;
		out3		: out	STD_LOGIC;
		out4		: out	STD_LOGIC;
		out5		: out	STD_LOGIC;
		out6		: out	STD_LOGIC;
		out7		: out	STD_LOGIC;
		out8		: out	STD_LOGIC;
		lrclk		: out	STD_LOGIC;
		sclk		: out	STD_LOGIC);
		
		
		
END switch2x1x8;

ARCHITECTURE a OF switch2x1x8 IS

	
BEGIN
	
	with sel select
		out1<=in11 when '0',
				in21 when '1';		
		with sel select	
		out2<=in12 when '0',
				in22 when '1';	
				
			with sel select		
		out3<=in13 when '0',
				in23 when '1';			
				
			with sel select		
				
		out4<=in14 when '0',
				in24 when '1';			
			with sel select		
				
		out5<=in15 when '0',
				in25 when '1';			
				
		with sel select			
		out6<=in16 when '0',
				in26 when '1';	
				
			with sel select		
		out7<=in17 when '0',
				in27 when '1';	
					
			with sel select		
		out8<=in18 when '0',
				in28 when '1';									
				
		with sel select		
		lrclk<=lrclk1 when '0',
				lrclk2 when '1';		
				
		with sel select		
		sclk<=sclk1 when '0',
				sclk2 when '1';					
				
END a;	