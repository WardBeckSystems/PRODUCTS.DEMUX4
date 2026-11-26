LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY SD_HD_SEL IS
		PORT(
		MCLK1				: IN	STD_LOGIC;
		LRCLK1				: IN	STD_LOGIC;
		SCLK1				: IN	STD_LOGIC;
		AUD1_1				: IN	STD_LOGIC;
		AUD1_2				: IN	STD_LOGIC;
		
		MCLK2				: IN	STD_LOGIC;
		LRCLK2				: IN	STD_LOGIC;
		SCLK2				: IN	STD_LOGIC;
		AUD2_1				: IN	STD_LOGIC;
		AUD2_2				: IN	STD_LOGIC;
		
		SD_HD				: IN	STD_LOGIC;
						
		MCLK				: out	STD_LOGIC;
		LRCLK				: out	STD_LOGIC;
		SCLK				: out	STD_LOGIC;
		AUD1				: out	STD_LOGIC;
		AUD2				: out	STD_LOGIC);
		
END SD_HD_SEL;

ARCHITECTURE a OF SD_HD_SEL IS
	
BEGIN
	
	MCLK<= (MCLK1 and not SD_HD) or (MCLK2 and  SD_HD);
	SCLK<= (SCLK1 and not SD_HD) or (SCLK2 and  SD_HD);
	LRCLK<= (LRCLK1 and not SD_HD) or (LRCLK2 and  SD_HD);
	AUD1<= (AUD1_1 and not SD_HD) or (AUD2_1 and  SD_HD);
	AUD2<= (AUD1_2 and not SD_HD) or (AUD2_2 and  SD_HD);
		
END a;
