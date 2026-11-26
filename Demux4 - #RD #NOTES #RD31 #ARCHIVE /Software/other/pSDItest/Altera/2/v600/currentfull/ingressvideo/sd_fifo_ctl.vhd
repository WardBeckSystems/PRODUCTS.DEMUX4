LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;
ENTITY sd_fifo_ctl IS
		PORT(
		input1			: in	STD_LOGIC_VECTOR(7 DOWNTO 0);
		input2			: in	STD_LOGIC_VECTOR(7 DOWNTO 0);
		h_space			: in	STD_LOGIC;
		audio_clk		: in	STD_LOGIC;
		fifo_wr			: in	STD_LOGIC;
		reset			: in	STD_LOGIC;
		read_en				: buffer	STD_LOGIC;
		read_clk				: out	STD_LOGIC;
		EQ				: out	STD_LOGIC;
		fifo_reset			: out	STD_LOGIC;
		zero			: out	STD_LOGIC);
END sd_fifo_ctl;

ARCHITECTURE a OF sd_fifo_ctl IS
		signal sig1			: STD_LOGIC;
		signal sig2			: STD_LOGIC;
		signal latch1			: STD_LOGIC_VECTOR(7 DOWNTO 0);
		signal latch2			: STD_LOGIC_VECTOR(7 DOWNTO 0);
		signal counter			: STD_LOGIC_VECTOR(7 DOWNTO 0);
		signal sig3				: STD_LOGIC;
		signal read_en_int		: STD_LOGIC;
		signal eq_1		: STD_LOGIC;
		signal eq_2		: STD_LOGIC;
BEGIN
	process (h_space)
	BEGIN
	
	IF falling_edge(h_space) THEN
		latch1(7 DOWNTO 0)<=input1(7 DOWNTO 0);
		latch2(7 DOWNTO 0)<=input2(7 DOWNTO 0);	
		EQ<=eq_1 or eq_2;--sig1 and not sig2;
	end if;
	
	IF rising_edge(h_space) THEN
		eq_1<=sig1 and not sig2;--eq_1 or eq_2;--sig1 and not sig2;
		eq_2<=eq_1;
	end if;
	
	IF falling_edge(audio_clk) THEN
		read_en<=read_en_int;
	end if;
	if reset='0' then
	counter<="00000000";
	elsif falling_edge(fifo_wr) then
		--if read_en_int='0' then
		counter<=counter+1;
		--end if;
	end if;
	
	
	if reset='0' then
		read_en_int<='0';
		read_en<='0';
	elsif rising_edge(counter(6)) then
		read_en_int<='1';
	end if;	
	
	if reset='0' then
	fifo_reset<='1';	
	elsif falling_edge(h_space) THEN
	fifo_reset<='0';	
	end if;	
	
	end process;	
		read_clk<=audio_clk ;
		sig1<='1' when latch1=latch2 	else  '0' ;
		sig2<='1' when (input1="0000000" and input2="0000000") 	else '0' ;
		
		zero<=sig2;
		
END a;



