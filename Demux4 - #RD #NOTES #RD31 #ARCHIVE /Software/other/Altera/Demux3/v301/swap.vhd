LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY swap IS
		PORT(
		AES1			: in	STD_LOGIC;
		AES2			: in	STD_LOGIC;
		swap			: in	STD_LOGIC;
		AES_OUT1		: out	STD_LOGIC;
		AES_OUT2		: out	STD_LOGIC);
		
END swap;

ARCHITECTURE a OF swap IS

	
BEGIN
	
	with swap select
		AES_OUT1<=AES1 when '0',
				AES2 when '1';		
		
		with swap select
		AES_OUT2<=AES2 when '0',
				AES1 when '1';								
				
	
END a;	