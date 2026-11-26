LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY i2s_sync IS
	
	PORT
	(
		LRCLK, SCLK,I2S_1,I2S_2,I2S_3,I2S_4,I2S_5		: IN	STD_LOGIC;
		LRCLK_out, SCLK_out								: IN	STD_LOGIC;
		out_1,out_2,out_3,out_4,out_5					: out	STD_LOGIC
		
		
	);
END i2s_sync;


ARCHITECTURE a OF i2s_sync IS
	
	SIGNAL shift_in_1 : STD_LOGIC_VECTOR(63 DOWNTO 0);
	SIGNAL shift_in_2 : STD_LOGIC_VECTOR(63 DOWNTO 0);
	SIGNAL shift_in_3 : STD_LOGIC_VECTOR(63 DOWNTO 0);
	SIGNAL shift_in_4 : STD_LOGIC_VECTOR(63 DOWNTO 0);
	SIGNAL shift_in_5 : STD_LOGIC_VECTOR(63 DOWNTO 0);
	
	SIGNAL buffer_1 : STD_LOGIC_VECTOR(63 DOWNTO 0);
	SIGNAL buffer_2 : STD_LOGIC_VECTOR(63 DOWNTO 0);
	SIGNAL buffer_3 : STD_LOGIC_VECTOR(63 DOWNTO 0);
	SIGNAL buffer_4 : STD_LOGIC_VECTOR(63 DOWNTO 0);
	SIGNAL buffer_5 : STD_LOGIC_VECTOR(63 DOWNTO 0);
	
	SIGNAL shift_out_1 : STD_LOGIC_VECTOR(63 DOWNTO 0);
	SIGNAL shift_out_2 : STD_LOGIC_VECTOR(63 DOWNTO 0);
	SIGNAL shift_out_3 : STD_LOGIC_VECTOR(63 DOWNTO 0);
	SIGNAL shift_out_4 : STD_LOGIC_VECTOR(63 DOWNTO 0);
	SIGNAL shift_out_5 : STD_LOGIC_VECTOR(63 DOWNTO 0);
	
		SIGNAL reset1 : STD_LOGIC;
		SIGNAL reset2 : STD_LOGIC;
	
BEGIN
PROCESS (LRCLK, SCLK)
BEGIN
	
	if rising_edge(sclk) then
		shift_in_1(0)<=I2S_1;
		shift_in_1(63 downto 1)<=shift_in_1(62 downto 0);
		shift_in_2(0)<=I2S_2;
		shift_in_2(63 downto 1)<=shift_in_2(62 downto 0);
		shift_in_3(0)<=I2S_3;
		shift_in_3(63 downto 1)<=shift_in_3(62 downto 0);
		shift_in_4(0)<=I2S_4;
		shift_in_4(63 downto 1)<=shift_in_4(62 downto 0);
		shift_in_5(0)<=I2S_5;
		shift_in_5(63 downto 1)<=shift_in_5(62 downto 0);
	
	end if;
	
	if falling_edge(LRCLK) then
	buffer_1<=shift_in_1;
	buffer_2<=shift_in_2;
	buffer_3<=shift_in_3;
	buffer_4<=shift_in_4;
	buffer_5<=shift_in_5;
	end if;
	
	if reset2='1' then
	reset1<='0';
	elsif falling_edge(LRCLK_out) then
	reset1<='1';
	end if;
	
	if rising_edge(sCLK_out) then
	reset2<=reset1;
	end if;
	
	
		if reset1='1' then
		shift_out_1<=buffer_1;
		shift_out_2<=buffer_2;
		shift_out_3<=buffer_3;
		shift_out_4<=buffer_4;
		shift_out_5<=buffer_5;
			
		elsif falling_edge(sCLK_out) then
		out_1<=shift_out_1(62);
		shift_out_1(62 downto 1)<=shift_out_1(61 downto 0);
		
		out_2<=shift_out_2(62);
		shift_out_2(62 downto 1)<=shift_out_2(61 downto 0);
		
		out_3<=shift_out_3(62);
		shift_out_3(62 downto 1)<=shift_out_3(61 downto 0);
		
		out_4<=shift_out_4(62);
		shift_out_4(62 downto 1)<=shift_out_4(61 downto 0);
		
		out_5<=shift_out_5(62);
		shift_out_5(62 downto 1)<=shift_out_5(61 downto 0);
		
		end if;
	
	
	END PROCESS ;
	
	
END a;


