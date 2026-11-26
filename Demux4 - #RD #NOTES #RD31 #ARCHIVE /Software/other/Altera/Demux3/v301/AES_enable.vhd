LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY AES_enable IS
		PORT(
		AES1			: in	STD_LOGIC;
		AES2			: in	STD_LOGIC;
		SD_HD			: in	STD_LOGIC;
		enable			: in	STD_LOGIC;--aes enable for hd
		sd_off1			: in	STD_LOGIC;--aes1 enable for sd mode
		sd_off2			: in	STD_LOGIC;--aes2 enable for sd mode
		AES_OUT1		: out	STD_LOGIC;
		AES_OUT2		: out	STD_LOGIC);
		
END AES_enable;

ARCHITECTURE a OF AES_enable IS

	
BEGIN
		AES_OUT1<=(AES1 and not SD_HD and enable) or (AES1 and SD_HD and sd_off1);
		AES_OUT2<=(AES2 and not SD_HD and enable) or (AES2 and SD_HD and sd_off2);
END a;	