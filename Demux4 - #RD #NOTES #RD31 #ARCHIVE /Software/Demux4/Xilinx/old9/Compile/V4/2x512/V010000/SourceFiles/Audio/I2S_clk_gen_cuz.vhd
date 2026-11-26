LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY I2S_clk_gen_cuz IS
		PORT(
		FS256X				: IN	STD_LOGIC;
		reset				: IN	STD_LOGIC;
		FSYNCH				: buffer	STD_LOGIC;
		SCLK				: out	STD_LOGIC;
		C				: out	STD_LOGIC;
		U				: out	STD_LOGIC;
		Z				: out	STD_LOGIC);
		
		
		
END I2S_clk_gen_cuz;

ARCHITECTURE a OF I2S_clk_gen_cuz IS

	attribute keep : string; --Ali-Add
	attribute equivalent_register_removal : string; --Ali-Add

	SIGNAL counter : STD_LOGIC_VECTOR(7 DOWNTO 0);

BEGIN
	process (FS256X,reset)
	BEGIN
	
	IF rising_edge(FS256X) THEN
		if reset='0' then
			counter<="00000000";
		else
			 counter<=counter+1;
			if counter(7)='1' then
			FSYNCH<='1';
			else
			FSYNCH<='0';
		end if;
	end if;
		if counter(1)='1' then
		SCLK<='1';
		else
		SCLK<='0';
		end if;
	end if;
	end process;
END a;
