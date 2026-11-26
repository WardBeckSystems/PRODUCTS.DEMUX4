LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;
--shift in 4 x 64 bit words from ams81-1, save in based on mux bit data1-4



ENTITY shift_in_out64 IS
		PORT(
		
		sel0						: in	STD_LOGIC;
		sel1						: in	STD_LOGIC;
		
		output_clock				: in	STD_LOGIC;
		output_strobe				: in	STD_LOGIC;
		
		input_data					: in	STD_LOGIC;
		input_clock					: in	STD_LOGIC;
		input_strobe				: in	STD_LOGIC;
		
		
		output_data					: out	STD_LOGIC);
		
		
END shift_in_out64;

ARCHITECTURE a OF shift_in_out64 IS
		SIGNAL shift_in : STD_LOGIC_VECTOR(63 DOWNTO 0);
		SIGNAL data1 : STD_LOGIC_VECTOR(63 DOWNTO 0);
		SIGNAL data2 : STD_LOGIC_VECTOR(63 DOWNTO 0);
		SIGNAL data3 : STD_LOGIC_VECTOR(63 DOWNTO 0);
		SIGNAL data4 : STD_LOGIC_VECTOR(63 DOWNTO 0);
		SIGNAL shift_out : STD_LOGIC_VECTOR(63 DOWNTO 0);
begin
process (input_clock,input_strobe)--bit 0 is first in
	BEGIN
	IF rising_edge(input_clock)  THEN
		shift_in (0)<=input_data;	
		shift_in(63 downto 1)<=shift_in(62 downto 0);
				
	end if;
	
	
	
	IF (input_strobe='1' and shift_in(63)='1')  THEN
			data1(63 downto 0)<=shift_in(63 downto 0);
	end if;
	
	IF (input_strobe='1' and shift_in(62)='1')  THEN
			data2(63 downto 0)<=shift_in(63 downto 0);
	end if;
	
	IF (input_strobe='1' and shift_in(61)='1')  THEN
			data3(63 downto 0)<=shift_in(63 downto 0);
	end if;
	
	IF (input_strobe='1' and shift_in(60)='1')  THEN
			data4(63 downto 0)<=shift_in(63 downto 0);
	end if;
	
	
	end process;
	

process (output_clock,output_strobe)--bit 0 is first in
	BEGIN
	IF rising_edge(output_clock)  THEN
		shift_out(63 downto 1)<=shift_out(62 downto 0);
		shift_out (0)<='0';	
		--output_data	<=shift_out(0);	
	end if;
	
	IF (output_strobe='1' and sel0='0' and sel1='0')  THEN
			shift_out(63 downto 0)<=data1(63 downto 0);
	end if;
	
	IF (output_strobe='1' and sel0='1' and sel1='0')  THEN
			shift_out(63 downto 0)<=data2(63 downto 0);
	end if;
	
	IF (output_strobe='1' and sel0='0' and sel1='1')  THEN
			shift_out(63 downto 0)<=data3(63 downto 0);
	end if;
	
	IF (output_strobe='1' and sel0='1' and sel1='1')  THEN
			shift_out(63 downto 0)<=data4(63 downto 0);
	end if;
	
	end process;

	
	output_data<=shift_out(63);
	
	
	
	
			
END a;