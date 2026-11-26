LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY I2S_64_par_ser_reva IS
		PORT(
		data					: out	STD_LOGIC;
		lrclk_out				: out	STD_LOGIC;
		sclk_out				: out	STD_LOGIC;
		lrclk					: in	STD_LOGIC;
		sclk					: in	STD_LOGIC;
		audio1					: in	STD_LOGIC_VECTOR(63 DOWNTO 0));
		--reset					: in	STD_LOGIC);
		
END I2S_64_par_ser_reva;

ARCHITECTURE a OF I2S_64_par_ser_reva IS
	signal audio1_latch	:STD_LOGIC_VECTOR(63 DOWNTO 0);
	signal reset	:STD_LOGIC;
	signal reset_reset	:STD_LOGIC;
	
BEGIN
	process (sclk,lrclk)
	BEGIN
			
		if rising_edge(sclk) THEN
			--IF reset='1' THEN
			--audio1_latch<=audio1;
			--else  
			data<=audio1_latch(63);
			audio1_latch(63 DOWNTO 1)<=audio1_latch(62 DOWNTO 0);
			lrclk_out<=lrclk;
			--reset_reset<=reset;
			--end if;	
		end if;
		
		if falling_edge(lrclk) then
		reset<='1';
		end if;
		
		if reset='1' then
		audio1_latch<=audio1;
		reset<='0';
		end if;
		
		--if reset_reset='1' then
		--reset<='0';
		--reset_reset<='0';
		--end if;
		
	end process;
	
	sclk_out<=not sclk;
	
END a;	