LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY hd_group_detect IS
		PORT(
	
		group_det			: out	STD_LOGIC;
		group_pulse				: in	STD_LOGIC;
		vertical				: in	STD_LOGIC
		);
		
END hd_group_detect;

ARCHITECTURE a OF hd_group_detect IS
	signal detect_count1	:STD_LOGIC_VECTOR(3 DOWNTO 0);

	
BEGIN
	process (group_pulse,vertical)
	BEGIN
			
		
		
		-------------- group1
		if detect_count1(3)='1' then
			group_det<='0';
		elsif falling_edge(group_pulse) THEN
			group_det<='1';
		end if;

		if group_pulse='0' then
			detect_count1<="0000";
		elsif rising_edge(vertical) THEN
			detect_count1<=detect_count1+1;
		end if;
	
		
	end process;
	
	
	
END a;	