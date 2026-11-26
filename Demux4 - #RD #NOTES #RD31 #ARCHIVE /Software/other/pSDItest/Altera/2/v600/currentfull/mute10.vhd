LIBRARY ieee;
USE ieee.std_logic_1164.ALL;


ENTITY mute10 IS
		PORT(
		
		in1					: in	STD_LOGIC;
		in2					: in	STD_LOGIC;
		in3					: in	STD_LOGIC;
		in4					: in	STD_LOGIC;
		in5					: in	STD_LOGIC;
		in6					: in	STD_LOGIC;
		in7					: in	STD_LOGIC;
		in8					: in	STD_LOGIC;
		in9					: in	STD_LOGIC;
		in10				: in	STD_LOGIC;
		mute				: in	STD_LOGIC;
		out1				: out	STD_LOGIC;
		out2				: out	STD_LOGIC;
		out3				: out	STD_LOGIC;
		out4				: out	STD_LOGIC;
		out5				: out	STD_LOGIC;
		out6				: out	STD_LOGIC;
		out7				: out	STD_LOGIC;
		out8				: out	STD_LOGIC;
		out9				: out	STD_LOGIC;
		out10				: out	STD_LOGIC);
		
END mute10;

ARCHITECTURE a OF mute10 IS
	
	
BEGIN
	out1<=in1 and not mute;
	out2<=in2 and not mute;
	out3<=in3 and not mute;
	out4<=in4 and not mute;
	out5<=in5 and not mute;
	out6<=in6 and not mute;
	out7<=in7 and not mute;
	out8<=in8 and not mute;
	out9<=in9 and not mute;
	out10<=in10 and not mute;
	
	
END a;	