LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY sd_fifo_latch IS
		PORT(
		input1			: in	STD_LOGIC_VECTOR(29 DOWNTO 0);
		input2			: in	STD_LOGIC_VECTOR(29 DOWNTO 0);
		
		audio_clk		: in	STD_LOGIC;
		mute		: in	STD_LOGIC;
		output1			: out STD_LOGIC_VECTOR(23 DOWNTO 0);
		output2			: out STD_LOGIC_VECTOR(23 DOWNTO 0));
		
		
END sd_fifo_latch;

ARCHITECTURE a OF sd_fifo_latch IS
		
		
		
BEGIN
	process (audio_clk)
	BEGIN
	if mute='0' then
	output1(23 downto 0)<="000000000000000000000000";
	output2(23 downto 0)<="000000000000000000000000";
	
	
	elsif rising_edge(audio_clk) THEN
		output1(23 DOWNTO 19)<=input1(4 DOWNTO 0);
		output1(18 DOWNTO 10)<=input1(18 DOWNTO 10);
		output1(9 DOWNTO 4)<=input1(28 DOWNTO 23);
		output1(3 DOWNTO 0)<="0000";
	
		output2(23 DOWNTO 19)<=input2(4 DOWNTO 0);
		output2(18 DOWNTO 10)<=input2(18 DOWNTO 10);
		output2(9 DOWNTO 4)<=input2(28 DOWNTO 23);
		output2(3 DOWNTO 0)<="0000";
	
	
	end if;
	end process;	
END a;



