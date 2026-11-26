LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY I2S_64_par_ser IS
		PORT(
		data					: out	STD_LOGIC;
		lrclk_out				: out	STD_LOGIC;
		sclk_out				: out	STD_LOGIC;
		lrclk					: in	STD_LOGIC;
		sclk					: in	STD_LOGIC;
		audio1					: in	STD_LOGIC_VECTOR(63 DOWNTO 0);
		reset					: in	STD_LOGIC);
		--group1					: out	STD_LOGIC;
		--group2					: out	STD_LOGIC;
		--group3					: out	STD_LOGIC;
		--group4					: out	STD_LOGIC;
		--vertical				: out	STD_LOGIC;
		--horizontal				: out	STD_LOGIC);
END I2S_64_par_ser;

ARCHITECTURE a OF I2S_64_par_ser IS
	signal audio1_latch	:STD_LOGIC_VECTOR(63 DOWNTO 0);
	--signal audio1_latch	:STD_LOGIC_VECTOR(63 DOWNTO 0);
BEGIN
	process (sclk)
	BEGIN
			
		if rising_edge(sclk) THEN
			IF reset='1' THEN
			audio1_latch<=audio1;
			else  
			data<=audio1_latch(63);
			audio1_latch(63 DOWNTO 1)<=audio1_latch(62 DOWNTO 0);
			lrclk_out<=lrclk;
			end if;	
		end if;
		
	end process;
	
	sclk_out<=not sclk;
	
END a;	