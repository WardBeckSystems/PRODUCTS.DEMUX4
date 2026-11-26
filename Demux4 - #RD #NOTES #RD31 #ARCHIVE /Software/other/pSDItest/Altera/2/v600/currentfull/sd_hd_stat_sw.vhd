LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;
ENTITY sd_hd_stat_sw IS
	
	PORT
	(
		input32				: in	STD_LOGIC_VECTOR(31 DOWNTO 0);
		HD1					: in	STD_LOGIC;
		HD2					: in	STD_LOGIC;
		HD3					: in	STD_LOGIC;
		HD4					: in	STD_LOGIC;
		out29				: in 	STD_LOGIC;--insert sync flag audio here
		
		output32			: OUT	STD_LOGIC_VECTOR(31 DOWNTO 0));
		
		
	
END sd_hd_stat_sw;


ARCHITECTURE a OF sd_hd_stat_sw IS
	
	
	
BEGIN

	
output32(31 downto 30) <=input32(31 downto 30);
output32(28 downto 8) <=input32(28 downto 8);
output32(29) <=out29;--audio TDM sync flag

output32(7) <=((input32(31) and input32(7)) or (not input32(31) and HD4))and input32(30);--switch hd status in
output32(6) <=((input32(31) and input32(6)) or (not input32(31) and HD4))and input32(30);--switch hd status in
output32(5) <=((input32(31) and input32(5)) or (not input32(31) and HD3))and input32(30);--switch hd status in
output32(4) <=((input32(31) and input32(4)) or (not input32(31) and HD3))and input32(30);--switch hd status in
output32(3) <=((input32(31) and input32(3)) or (not input32(31) and HD2))and input32(30);--switch hd status in
output32(2) <=((input32(31) and input32(2)) or (not input32(31) and HD2))and input32(30);--switch hd status in
output32(1) <=((input32(31) and input32(1)) or (not input32(31) and HD1))and input32(30);--switch hd status in
output32(0) <=((input32(31) and input32(0)) or (not input32(31) and HD1))and input32(30);--switch hd status in	

END a; 
