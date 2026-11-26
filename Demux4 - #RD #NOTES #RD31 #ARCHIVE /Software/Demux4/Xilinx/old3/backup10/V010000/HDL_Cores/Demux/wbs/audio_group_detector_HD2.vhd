LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY audio_group_detector_HD2 IS
PORT
(
	clock					: in	STD_LOGIC;
	data					: in	STD_LOGIC_VECTOR(9 DOWNTO 0);
	eav						: in	STD_LOGIC;
		
	group_sel				: in	STD_LOGIC_VECTOR(1 DOWNTO 0);

	audio1					: out	STD_LOGIC_VECTOR(63 DOWNTO 0);
	audio2					: out	STD_LOGIC_VECTOR(63 DOWNTO 0);
			
	group1					: out	STD_LOGIC;
	group1_pres				: out	STD_LOGIC
);

END audio_group_detector_HD2;

ARCHITECTURE a OF audio_group_detector_HD2 IS

	SIGNAL x   : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x1  : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x2  : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x3  : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x4  : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x5  : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x6  : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x7  : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x8  : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x9  : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x10 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x11 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x12 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x13 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x14 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x15 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x16 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x17 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x18 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x19 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x20 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x21 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x22 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x23 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	
	signal detect_count1 :STD_LOGIC_VECTOR(3 DOWNTO 0);
	
	signal group1_int	 :STD_LOGIC;
	signal group_did	 :STD_LOGIC_VECTOR(9 DOWNTO 0);
	
	constant group1_ID	:STD_LOGIC_VECTOR(9 DOWNTO 0):="1011100111";
	constant group2_ID	:STD_LOGIC_VECTOR(9 DOWNTO 0):="0111100110";
	constant group3_ID	:STD_LOGIC_VECTOR(9 DOWNTO 0):="0111100101";
	constant group4_ID	:STD_LOGIC_VECTOR(9 DOWNTO 0):="1011100100";

	
BEGIN
	
	group1 <= group1_int;
	
	with group_sel select
		group_did <= group1_ID when "00",
					 group2_ID when "01",		
					 group3_ID when "10",
					 group4_ID when "11",
					 group1_ID when others;		
	
	process (clock)
	BEGIN
		if rising_edge(clock) THEN
			x23<=x22;
			x22<=x21;
			x21<=x20;
			x20<=x19;
			x19<=x18;
			x18<=x17;
			x17<=x16;
			x16<=x15;
			x15<=x14;
			x14<=x13;
			x13<=x12;
			x12<=x11;
			x11<=x10;
			x10<=x9;
			x9<=x8;
			x8<=x7;
			x7<=x6;
			x6<=x5;
			x5<=x4;
			x4<=x3;
			x3<=x2;
			x2<=x1;
			x1<=x;
			x<=data ;
			
			--Group 1 detect
			if(x23 = "0000000000" and x22 = "1111111111" and x21 = "1111111111" and x20 = group_did) then 
				group1_int<='0';
	
				audio1(63)<='0';
				audio1(62 downto 59)<=x12(3 downto 0);--udw5--msb
				audio1(58 downto 51)<=x13(7 downto 0);--udw4
				audio1(50 downto 43)<=x14(7 downto 0);--udw3
				audio1(42 downto 39)<=x15(7 downto 4);--udw2--lsb
				audio1(38 downto 31)<="00000000";
		
				audio1(30 downto 27)<=x8(3 downto 0);--udw9
				audio1(26 downto 19)<=x9(7 downto 0);--udw8
				audio1(18 downto 11)<=x10(7 downto 0);--udw7
				audio1(10 downto 7)<=x11(7 downto 4);--udw6
				audio1(6 downto 0)<="0000000";
				
				audio2(63)<='0';
				audio2(62 downto 59)<=x4(3 downto 0);
				audio2(58 downto 51)<=x5(7 downto 0);
				audio2(50 downto 43)<=x6(7 downto 0);
				audio2(42 downto 39)<=x7(7 downto 4);--udw10
				audio2(38 downto 31)<="00000000";
		
				audio2(30 downto 27)<=x(3 downto 0);
				audio2(26 downto 19)<=x1(7 downto 0);
				audio2(18 downto 11)<=x2(7 downto 0);
				audio2(10 downto 7)<=x3(7 downto 4);--udw14
				audio2(6 downto 0)<="0000000";
			else
				group1_int<='1';
			end if;	
		END IF;
	end process;

	process (eav)-- group presence detect
	BEGIN
		-------------- group1
		if detect_count1(3)='1' then
			group1_pres<='0';
		elsif falling_edge(group1_int) THEN
			group1_pres<='1';
		end if;

		if group1_int='0' then
			detect_count1<="0000";
		elsif rising_edge(eav) THEN
			detect_count1<=detect_count1+1;
		end if;
	end process;	

END a;

	
	
	
	
