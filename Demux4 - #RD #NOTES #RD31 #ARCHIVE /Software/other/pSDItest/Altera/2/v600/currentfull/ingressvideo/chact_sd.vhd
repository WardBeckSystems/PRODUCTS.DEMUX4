LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;
ENTITY chact_sd IS
		PORT(
		chnl_detects			: in	STD_LOGIC_VECTOR(15 DOWNTO 0);
		audio_clk				: in	STD_LOGIC;
		output1					: out STD_LOGIC_VECTOR(15 DOWNTO 0));
		
		
END chact_sd;

ARCHITECTURE a OF chact_sd IS
	signal chnl			: STD_LOGIC_VECTOR(15 DOWNTO 0);	
	signal counter			: STD_LOGIC_VECTOR(5 DOWNTO 0);		
		
BEGIN
	process (audio_clk,chnl_detects)
	BEGIN
	if counter="00000" then
		chnl(15 downto 0)<="0000000000000000";
	elsif counter="11111" then
		output1<=chnl;
	else
		if rising_edge(chnl_detects(0)) THEN
		chnl(0)<='1';
		end if;
		if rising_edge(chnl_detects(1)) THEN
		chnl(1)<='1';
		end if;
		if rising_edge(chnl_detects(2)) THEN
		chnl(2)<='1';
		end if;
		if rising_edge(chnl_detects(3)) THEN
		chnl(3)<='1';
		end if;
	
		if rising_edge(chnl_detects(4)) THEN
		chnl(4)<='1';
		end if;
		if rising_edge(chnl_detects(5)) THEN
		chnl(5)<='1';
		end if;
		if rising_edge(chnl_detects(6)) THEN
		chnl(6)<='1';
		end if;
		if rising_edge(chnl_detects(7)) THEN
		chnl(7)<='1';
		end if;
	
	
		if rising_edge(chnl_detects(8)) THEN
		chnl(8)<='1';
		end if;
		if rising_edge(chnl_detects(9)) THEN
		chnl(9)<='1';
		end if;
		if rising_edge(chnl_detects(10)) THEN
		chnl(10)<='1';
		end if;
		if rising_edge(chnl_detects(11)) THEN
		chnl(11)<='1';
		end if;
	
		if rising_edge(chnl_detects(12)) THEN
		chnl(12)<='1';
		end if;
		if rising_edge(chnl_detects(13)) THEN
		chnl(13)<='1';
		end if;
		if rising_edge(chnl_detects(14)) THEN
		chnl(14)<='1';
		end if;
		if rising_edge(chnl_detects(15)) THEN
		chnl(15)<='1';
		end if;
	end if;
	
	if rising_edge(audio_clk) then
	counter<=counter+1;
	end if;
	
	end process;	
END a;



