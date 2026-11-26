LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY group_detector IS
		PORT(
		clock					: IN	STD_LOGIC;
		data					: IN	STD_LOGIC_VECTOR(9 DOWNTO 0);
		audio_data				: OUT	STD_LOGIC_VECTOR(29 DOWNTO 0);
		audio_data_frame		: OUT	STD_LOGIC;
		
		group1					: out	STD_LOGIC;
		group2					: out	STD_LOGIC;
		group3					: out	STD_LOGIC;
		group4					: out	STD_LOGIC;
		vertical				: out	STD_LOGIC;
		horizontal				: out	STD_LOGIC;
		chnl_detect				: out	STD_LOGIC_VECTOR(15 DOWNTO 0)
		
		);
END group_detector;
--
ARCHITECTURE a OF group_detector IS
	SIGNAL x : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x1 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x2 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x3 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x4 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x5 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x6 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	--SIGNAL x7 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	--SIGNAL x8 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	--SIGNAL x9 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	
	signal datacount1 :STD_LOGIC_VECTOR(9 DOWNTO 0);
	signal datacount2 :STD_LOGIC_VECTOR(9 DOWNTO 0);
	signal datacount3 :STD_LOGIC_VECTOR(9 DOWNTO 0);
	signal datacount4 :STD_LOGIC_VECTOR(9 DOWNTO 0);
	signal byte_count :STD_LOGIC_VECTOR(1 DOWNTO 0);
	
	--SIGNAL	datacount	: INTEGER RANGE 0 TO 1023;
BEGIN
	process (clock)
	BEGIN
	IF rising_edge(clock) THEN
	
	--x9<=x8 and "1111111100";
	--x8<=x7;
	--x7<=x6;
	x6<=x5;
	x5<=x4;
	x4<=x3;
	x3<=x2;
	x2<=x1;
	x1<=x;
	X<=DATA ;
	end if;
	end process;
	
	process (clock)
	BEGIN
	IF falling_edge(clock) THEN
		if(x6 = "1111111111" and x5 = "0000000000" and x4 = "0000000000") then
		vertical<=x3(7);--vertical space flag
		horizontal<=not x3(6);--vertical space flag
		end if;	--for 10 bit
	if(x6 = "1111111100" and x5 = "0000000000" and x4 = "0000000000") then
		vertical<=x3(7);--vertical space flag
		horizontal<=not x3(6);--vertical space flag
		end if;	--for 8 bit
		
	----Group 1 detect
	
		if(x6 = "0000000000" and x5 = "1111111111" and x4 = "1111111111" and x3 = "1011111111") then
		datacount1<=x1 and "0011111111";
		byte_count<="01";
		group1<='1';
		audio_data_frame<='0';
		audio_data(29 DOWNTO 20)<=x;
		--chnl_detect(0)<=not x(1) and not x(0);
		--chnl_detect(1)<=not x(1) and  x(0);
		
		
		elsif datacount1 > "1" then
		datacount1<=datacount1-1;
			case byte_count is
				when "00" => byte_count<="01";
						audio_data_frame<='0';
						audio_data(29 DOWNTO 20)<=x;
						chnl_detect(0)<=not x(2) and not x(1);
						chnl_detect(1)<=not x(2) and  x(1);
						chnl_detect(2)<= x(2) and not x(1);
						chnl_detect(3)<= x(2) and  x(1);
				when "01" => byte_count<="10";
						audio_data_frame<='0';
						audio_data(19 DOWNTO 10)<=x;
				when "10" => byte_count<="00";
						audio_data_frame<='1';
						audio_data(9 DOWNTO 0)<=x;
				when others => byte_count<="00";
						audio_data_frame<='0';
			end case;
		elsif datacount1="1" then
		group1<='0';
		byte_count<="00";
		audio_data(9 DOWNTO 0)<=x;
		datacount1<="0000000000";
		end if;	
	
		
	----Group 2 detect		
	if(x6 = "0000000000" and x5 = "1111111111" and x4 = "1111111111" and x3 = "0111111101") then
		datacount2<=x1 and "0011111111";
		byte_count<="01";
		group2<='1';
		audio_data_frame<='0';
		audio_data(29 DOWNTO 20)<=x;
		
		elsif datacount2 > "1" then
		datacount2<=datacount2-1;
			case byte_count is
				when "00" => byte_count<="01";
						audio_data_frame<='0';
						audio_data(29 DOWNTO 20)<=x;
		chnl_detect(4)<=not x(2) and not x(1);
		chnl_detect(5)<=not x(2) and  x(1);
		chnl_detect(6)<= x(2) and not x(1);
		chnl_detect(7)<= x(2) and  x(1);
				when "01" => byte_count<="10";
						audio_data_frame<='0';
						audio_data(19 DOWNTO 10)<=x;
				when "10" => byte_count<="00";
						audio_data_frame<='1';
						audio_data(9 DOWNTO 0)<=x;
				when others => byte_count<="00";
						audio_data_frame<='0';
			end case;
		elsif datacount2="1" then
		group2<='0';
		byte_count<="00";
		audio_data(9 DOWNTO 0)<=x;
		datacount2<="0000000000";
		end if;	
			
		-----Group 3 detect	
		
		if(x6 = "0000000000" and x5 = "1111111111" and x4 = "1111111111" and x3 = "0111111011") then
		datacount3<=x1 and "0011111111";
		byte_count<="01";
		group3<='1';
		audio_data_frame<='0';
		audio_data(29 DOWNTO 20)<=x;
		
		elsif datacount3 > "1" then
		datacount3<=datacount3-1;
			case byte_count is
				when "00" => byte_count<="01";
						audio_data_frame<='0';
						audio_data(29 DOWNTO 20)<=x;
						chnl_detect(8)<=not x(2) and not x(1);
		chnl_detect(9)<=not x(2) and  x(1);
		chnl_detect(10)<= x(2) and not x(1);
		chnl_detect(11)<= x(2) and  x(1);
				when "01" => byte_count<="10";
						audio_data_frame<='0';
						audio_data(19 DOWNTO 10)<=x;
				when "10" => byte_count<="00";
						audio_data_frame<='1';
						audio_data(9 DOWNTO 0)<=x;
				when others => byte_count<="00";
						audio_data_frame<='0';
			end case;
		elsif datacount3="1" then
		group3<='0';
		byte_count<="00";
		audio_data(9 DOWNTO 0)<=x;
		datacount3<="0000000000";
		end if;	
		-----Group 4 detect
		
		if(x6 = "0000000000" and x5 = "1111111111" and x4 = "1111111111" and x3 = "1011111001") then
		datacount4<=x1 and "0011111111";
		byte_count<="01";
		group4<='1';
		audio_data_frame<='0';
		audio_data(29 DOWNTO 20)<=x;
		
		elsif datacount4 > "1" then
		datacount4<=datacount4-1;
			case byte_count is
				when "00" => byte_count<="01";
						audio_data_frame<='0';
						audio_data(29 DOWNTO 20)<=x;
						chnl_detect(12)<=not x(2) and not x(1);
		chnl_detect(13)<=not x(2) and  x(1);
		chnl_detect(14)<= x(2) and not x(1);
		chnl_detect(15)<= x(2) and  x(1);
				when "01" => byte_count<="10";
						audio_data_frame<='0';
						audio_data(19 DOWNTO 10)<=x;
				when "10" => byte_count<="00";
						audio_data_frame<='1';
						audio_data(9 DOWNTO 0)<=x;
				when others => byte_count<="00";
						audio_data_frame<='0';
			end case;
		elsif datacount4="1" then
		group4<='0';
		byte_count<="00";
		audio_data(9 DOWNTO 0)<=x;
		datacount4<="0000000000";
		end if;	
		
	END IF;
	end process;
	
--equal <='0' when X = x"3FF" else '1';
END a;
