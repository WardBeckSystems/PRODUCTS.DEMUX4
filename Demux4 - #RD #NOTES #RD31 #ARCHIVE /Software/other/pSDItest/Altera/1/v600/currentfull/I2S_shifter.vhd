LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY I2S_shifter IS
		PORT(
		shift_data_A 		: in STD_LOGIC_VECTOR(29 DOWNTO 0);
		shift_data_b 		: in STD_LOGIC_VECTOR(29 DOWNTO 0);
		audio_data_out		: out	STD_LOGIC;
		FSYNCH				: in	STD_LOGIC;
		shift_count_reset  	: in STD_LOGIC;
		SCLK				: in	STD_LOGIC);
		
END I2S_shifter;

ARCHITECTURE a OF I2S_shifter IS
		signal shifter  		: STD_LOGIC_VECTOR(63 DOWNTO 0);
		signal load  			: STD_LOGIC;
		signal load_reset 		: STD_LOGIC;
		
	begin
	process (FSYNCH,sclk)
		BEGIN
		IF load='1' THEN
		shifter(31)<='0';--I2S offset
		shifter(30 DOWNTO 26)<=shift_data_B(4 downto 0);--bits 19 .. 15
		shifter(25 DOWNTO 17)<=shift_data_B(18 downto 10);--bits 14 .. 6
		shifter(16 DOWNTO 11)<=shift_data_B(28 downto 23);--bits 5 .. 0
		shifter(10 DOWNTO 0)<="00000000000";--I2S 0 fill
		
		shifter(63)<='0';--I2S offset
		shifter(62 DOWNTO 58)<=shift_data_A(4 downto 0);--bits 19 .. 15
		shifter(57 DOWNTO 49)<=shift_data_A(18 downto 10);--bits 14 .. 6
		shifter(48 DOWNTO 43)<=shift_data_A(28 downto 23);--bits 5 .. 0
		shifter(42 DOWNTO 32)<="00000000000";--I2S 0 fill
		audio_data_out<='0';
		
		elsif falling_edge(SCLK) THEN
		audio_data_out<=shifter(62);
		shifter(62 downto 1)<=shifter(61 downto 0);
		end if;
		
		---generate load pulse 
			if falling_edge(FSYNCH) THEN
		 	load<='1';
			end if;	
		
			if FSYNCH='1' then
			load_reset<='0';
			elsif rising_edge(sclk) and load='1' THEN
		 	load_reset<='1';
			end if;
			
			if load_reset='1' then
			load<='0';
			end if;
end process;

END a;