LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
--USE ieee.std_logic_unsigned.all;

ENTITY lock59 IS
	
	PORT
	(
		lock59				: in	STD_LOGIC;
		rc_bypass59			: in	STD_LOGIC;
		smpte_bypass59		: in	STD_LOGIC;
		SD_HD				: in	STD_LOGIC;
		lock				: OUT	STD_LOGIC;--lock sd or hd
		SD_lock				: OUT	STD_LOGIC;
		HD_lock				: OUT	STD_LOGIC
		
	);
END lock59;


ARCHITECTURE a OF lock59 IS
	
	
	
BEGIN

lock<=lock59 and rc_bypass59 and smpte_bypass59;	
SD_lock<=lock59 and rc_bypass59 and smpte_bypass59 and SD_HD;
HD_lock<=lock59 and rc_bypass59 and smpte_bypass59 and not SD_HD;
	
END a;
