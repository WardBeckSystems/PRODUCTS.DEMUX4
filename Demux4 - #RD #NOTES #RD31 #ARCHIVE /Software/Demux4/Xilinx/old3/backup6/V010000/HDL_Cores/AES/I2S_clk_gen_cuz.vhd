LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY I2S_clk_gen_cuz IS
		PORT(
		FS256X				: IN	STD_LOGIC;
		reset				: IN	STD_LOGIC;
		FSYNCH				: buffer	STD_LOGIC;
		FSYNCH2				: out	STD_LOGIC; --Ali-Add
		SCLK				: out	STD_LOGIC;
		C				: out	STD_LOGIC;
		U				: out	STD_LOGIC;
		Z				: out	STD_LOGIC);
		
		
		
END I2S_clk_gen_cuz;

ARCHITECTURE a OF I2S_clk_gen_cuz IS
	SIGNAL counter : STD_LOGIC_VECTOR(7 DOWNTO 0);
	signal tcb_counter		:STD_LOGIC_VECTOR(7 DOWNTO 0);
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

--Ali-Add Start
			if counter(6)='1' then
			FSYNCH2<='1';
			else
			FSYNCH2<='0';
		end if;
--Ali-Add End		
	end if;
		if counter(1)='1' then
		SCLK<='1';
		else
		SCLK<='0';
		end if;
	end if;
	end process;
	
	process (FSYNCH)
	BEGIN
	if falling_edge(FSYNCH) then
			if tcb_counter="10111111" then --if 191 
			tcb_counter<="00000000";
			Z<='1';--tcb
			c<='1';--pro mode
					
			else
			tcb_counter<=tcb_counter+1;
			Z<='0';--tcb
					if tcb_counter="10111000"  then--manually setting crc
									c<='1';
					elsif tcb_counter="10111100"  then--manually setting crc
									c<='1';
					elsif tcb_counter="10111011"  then--manually setting crc
									c<='1';
					else
						c<='0';
					end if; 
			end if;
	end if;
	end process;
	
END a;
