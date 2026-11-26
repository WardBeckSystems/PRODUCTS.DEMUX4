LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY hd_fifo_ctl IS
		PORT(
		group_pres					: in	STD_LOGIC;
		group_clock					: in	STD_LOGIC;
		
		full_1					: in	STD_LOGIC;
		full_2					: in	STD_LOGIC;
		
		reset					: in	STD_LOGIC;
		
		read_en				: out	STD_LOGIC;
		aclr				: out	STD_LOGIC
		);
END hd_fifo_ctl;

ARCHITECTURE a OF hd_fifo_ctl IS
	
	signal counter :STD_LOGIC_VECTOR(4 DOWNTO 0);
	

	
BEGIN

process (group_clock)
	BEGIN
	
	if (group_pres='0' or full_1='1' or full_2='1' or reset='0') then
	aclr<='1';
	counter<="00000";
	elsif falling_edge(group_clock) then
	counter<=counter+1;
	aclr<='0';
	end if;
	
	if (group_pres='0' or full_1='1' or full_2='1' or reset='0') then
	read_en<='0';
	elsif rising_edge(counter(3)) then
	read_en<='1';
	end if;
	
	
end process;	
	
END a;

	
	
	
	
