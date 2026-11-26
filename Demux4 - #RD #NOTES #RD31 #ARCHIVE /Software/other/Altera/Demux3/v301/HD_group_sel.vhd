LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY HD_group_sel IS
		PORT(
		sel					: in	STD_LOGIC_VECTOR(2 DOWNTO 0);
		group_DID			: out	STD_LOGIC_VECTOR(9 DOWNTO 0);--for HD
		grpsel				: out	STD_LOGIC_VECTOR(1 DOWNTO 0);--for SD
		swap				: out	STD_LOGIC);--for SD and HD
		
END HD_group_sel;

ARCHITECTURE a OF HD_group_sel IS

	constant group1_ID	:STD_LOGIC_VECTOR(9 DOWNTO 0):="1011100111";
	constant group2_ID	:STD_LOGIC_VECTOR(9 DOWNTO 0):="0111100110";
	constant group3_ID	:STD_LOGIC_VECTOR(9 DOWNTO 0):="0111100101";
	constant group4_ID	:STD_LOGIC_VECTOR(9 DOWNTO 0):="1011100100";
	

BEGIN
	
	with sel select
		group_DID<=group1_ID when "000",
					group1_ID when "001",		
					group2_ID when "010",		
					group2_ID when "011",	
					group3_ID when "100",
					group3_ID when "101",		
					group4_ID when "110",		
					group4_ID when "111";	
					
					
		with sel select
		swap<='0' when "000",
					'1' when "001",		
					'0' when "010",		
					'1' when "011",	
					'0' when "100",
					'1' when "101",		
					'0' when "110",		
					'1' when "111";				
						
		with sel select
					grpsel<="00" when "000",
					"00" when "001",		
					"01" when "010",		
					"01" when "011",	
					"10" when "100",
					"10" when "101",		
					"11" when "110",		
					"11" when "111";					
				
				--when others => audio_data_out<='0';
	
	
END a;	