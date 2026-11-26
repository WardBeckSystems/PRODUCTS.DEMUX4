LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY audio_group_detector_HD IS
		PORT(
		clock					: in	STD_LOGIC;
		data					: in	STD_LOGIC_VECTOR(9 DOWNTO 0);
		eav						: in	STD_LOGIC;
		
		audio1					: out	STD_LOGIC_VECTOR(63 DOWNTO 0);
		audio2					: out	STD_LOGIC_VECTOR(63 DOWNTO 0);
			
--Ali-Rem Start
--		group1					: buffer	STD_LOGIC;
--		group2					: buffer	STD_LOGIC;
--		group3					: buffer	STD_LOGIC;
--		group4					: buffer	STD_LOGIC;
--Ali-Rem End

--Ali-Add Start		
		group1					: out	STD_LOGIC;
		group2					: out	STD_LOGIC;
		group3					: out	STD_LOGIC;
		group4					: out	STD_LOGIC;
--Ali-Add End

		group1_pres				: out	STD_LOGIC;
		group2_pres				: out	STD_LOGIC;
		group3_pres				: out	STD_LOGIC;
		group4_pres				: out	STD_LOGIC;
		
		clock_phase1			: out STD_LOGIC_VECTOR(12 DOWNTO 0);
		clock_phase2			: out STD_LOGIC_VECTOR(12 DOWNTO 0);
		clock_phase3			: out STD_LOGIC_VECTOR(12 DOWNTO 0);
		clock_phase4			: out STD_LOGIC_VECTOR(12 DOWNTO 0)
		);
END audio_group_detector_HD;

ARCHITECTURE a OF audio_group_detector_HD IS
	SIGNAL x : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x1 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x2 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x3 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x4 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x5 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x6 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x7 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x8 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x9 : STD_LOGIC_VECTOR(9 DOWNTO 0);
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
	
	signal hcount_reset	 :STD_LOGIC;	
	signal hcount	 :STD_LOGIC_VECTOR(13 DOWNTO 0);
	
--	signal sample_count1 :STD_LOGIC_VECTOR(13 DOWNTO 0);
--	signal sample_count2 :STD_LOGIC_VECTOR(13 DOWNTO 0);
--	signal sample_count3 :STD_LOGIC_VECTOR(13 DOWNTO 0);
--	signal sample_count4 :STD_LOGIC_VECTOR(13 DOWNTO 0);
--	signal sample_count5 :STD_LOGIC_VECTOR(13 DOWNTO 0);
--	signal sample_count6 :STD_LOGIC_VECTOR(13 DOWNTO 0);
--	signal sample_count7 :STD_LOGIC_VECTOR(13 DOWNTO 0);
--	signal sample_count8 :STD_LOGIC_VECTOR(13 DOWNTO 0);
	--signal sr1width	 :STD_LOGIC_VECTOR(12 DOWNTO 0);
	signal pulsecount1 :STD_LOGIC_VECTOR(9 DOWNTO 0);
	
	--signal sr2width	 :STD_LOGIC_VECTOR(12 DOWNTO 0);
	signal pulsecount2 :STD_LOGIC_VECTOR(9 DOWNTO 0);
	
	signal detect_grp1	 :STD_LOGIC;	
	signal detect_count1 :STD_LOGIC_VECTOR(3 DOWNTO 0);
	
	signal detect_grp2	 :STD_LOGIC;	
	signal detect_count2 :STD_LOGIC_VECTOR(3 DOWNTO 0);
	
	signal detect_grp3	 :STD_LOGIC;	
	signal detect_count3 :STD_LOGIC_VECTOR(3 DOWNTO 0);
	
	signal detect_grp4	 :STD_LOGIC;	
	signal detect_count4 :STD_LOGIC_VECTOR(3 DOWNTO 0);

--Ali-Add Start
	signal group1_int		:STD_LOGIC;
	signal group2_int		:STD_LOGIC;
	signal group3_int		:STD_LOGIC;
	signal group4_int		:STD_LOGIC;
--Ali-Add End	
	
	constant group1_ID	:STD_LOGIC_VECTOR(9 DOWNTO 0):="1011100111";
	constant group2_ID	:STD_LOGIC_VECTOR(9 DOWNTO 0):="0111100110";
	constant group3_ID	:STD_LOGIC_VECTOR(9 DOWNTO 0):="0111100101";
	constant group4_ID	:STD_LOGIC_VECTOR(9 DOWNTO 0):="1011100100";

	
BEGIN

--Ali-Add Start
    group1 <= group1_int;
    group2 <= group2_int;
    group3 <= group3_int;
    group4 <= group4_int;
--Ali-Add End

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
	
		if(x23 = "0000000000" and x22 = "1111111111" and x21 = "1111111111" and x20 = group1_ID) then --"1011100111"
		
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
		
		pulsecount1<="0000001111";	
		
		clock_phase1(7 downto 0)<=x17(7 downto 0);
		clock_phase1(12 downto 8)<=x16(4 downto 0);
		
		elsif pulsecount1 > "1" then
		pulsecount1<=pulsecount1-1;
		else
		group1_int<='1';
		end if;	


	
	
	
	--Group 2 detect
	
		if(x23 = "0000000000" and x22 = "1111111111" and x21 = "1111111111" and x20 = group2_ID) then --"1011100111"
			
		group2_int<='0';
	
		audio1(63)<='0';
		audio1(62 downto 59)<=x12(3 downto 0);
		audio1(58 downto 51)<=x13(7 downto 0);
		audio1(50 downto 43)<=x14(7 downto 0);
		audio1(42 downto 39)<=x15(7 downto 4);
		audio1(38 downto 31)<="00000000";
		audio1(30 downto 27)<=x8(3 downto 0);
		audio1(26 downto 19)<=x9(7 downto 0);
		audio1(18 downto 11)<=x10(7 downto 0);
		audio1(10 downto 7)<=x11(7 downto 4);
		audio1(6 downto 0)<="0000000";
				
		audio2(63)<='0';
		audio2(62 downto 59)<=x4(3 downto 0);
		audio2(58 downto 51)<=x5(7 downto 0);
		audio2(50 downto 43)<=x6(7 downto 0);
		audio2(42 downto 39)<=x7(7 downto 4);
		audio2(38 downto 31)<="00000000";
		audio2(30 downto 27)<=x(3 downto 0);
		audio2(26 downto 19)<=x1(7 downto 0);
		audio2(18 downto 11)<=x2(7 downto 0);
		audio2(10 downto 7)<=x3(7 downto 4);
		audio2(6 downto 0)<="0000000";
			
		
		pulsecount2<="0000001111";	
		
		
		elsif pulsecount2 > "1" then
		pulsecount2<=pulsecount2-1;
		else
		group2_int<='1';
		end if;	
	
				
	
	
	--Group 3 detect
	
		if(x23 = "0000000000" and x22 = "1111111111" and x21 = "1111111111" and x20 = group3_ID) then --"1011100111"
		
		
		
		group3_int<='0';
	
		audio1(63)<='0';
		audio1(62 downto 59)<=x12(3 downto 0);
		audio1(58 downto 51)<=x13(7 downto 0);
		audio1(50 downto 43)<=x14(7 downto 0);
		audio1(42 downto 39)<=x15(7 downto 4);
		audio1(38 downto 31)<="00000000";
		
		audio1(30 downto 27)<=x8(3 downto 0);
		audio1(26 downto 19)<=x9(7 downto 0);
		audio1(18 downto 11)<=x10(7 downto 0);
		audio1(10 downto 7)<=x11(7 downto 4);
		audio1(6 downto 0)<="0000000";
				
		audio2(63)<='0';
		audio2(62 downto 59)<=x4(3 downto 0);
		audio2(58 downto 51)<=x5(7 downto 0);
		audio2(50 downto 43)<=x6(7 downto 0);
		audio2(42 downto 39)<=x7(7 downto 4);
		audio2(38 downto 31)<="00000000";
		
		audio2(30 downto 27)<=x(3 downto 0);
		audio2(26 downto 19)<=x1(7 downto 0);
		audio2(18 downto 11)<=x2(7 downto 0);
		audio2(10 downto 7)<=x3(7 downto 4);
		audio2(6 downto 0)<="0000000";
			
		
		else
		group3_int<='1';
		end if;	
		
		
	--Group 4 detect
	
		if(x23 = "0000000000" and x22 = "1111111111" and x21 = "1111111111" and x20 = group4_ID) then --"1011100111"
			
		group4_int<='0';
	
		audio1(63)<='0';
		audio1(62 downto 59)<=x12(3 downto 0);
		audio1(58 downto 51)<=x13(7 downto 0);
		audio1(50 downto 43)<=x14(7 downto 0);
		audio1(42 downto 39)<=x15(7 downto 4);
		audio1(38 downto 31)<="00000000";
		
		audio1(30 downto 27)<=x8(3 downto 0);
		audio1(26 downto 19)<=x9(7 downto 0);
		audio1(18 downto 11)<=x10(7 downto 0);
		audio1(10 downto 7)<=x11(7 downto 4);
		audio1(6 downto 0)<="0000000";
				
		audio2(63)<='0';
		audio2(62 downto 59)<=x4(3 downto 0);
		audio2(58 downto 51)<=x5(7 downto 0);
		audio2(50 downto 43)<=x6(7 downto 0);
		audio2(42 downto 39)<=x7(7 downto 4);
		audio2(38 downto 31)<="00000000";
		
		audio2(30 downto 27)<=x(3 downto 0);
		audio2(26 downto 19)<=x1(7 downto 0);
		audio2(18 downto 11)<=x2(7 downto 0);
		audio2(10 downto 7)<=x3(7 downto 4);
		audio2(6 downto 0)<="0000000";
				
		else
		group4_int<='1';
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


-------------- group2
		if detect_count2(3)='1' then
		group2_pres<='0';
	elsif falling_edge(group2_int) THEN
		group2_pres<='1';
	end if;

	if group2_int='0' then
		detect_count2<="0000";
	elsif rising_edge(eav) THEN
		detect_count2<=detect_count2+1;
	end if;


-------------- group3
		if detect_count3(3)='1' then
		group3_pres<='0';
	elsif falling_edge(group3_int) THEN
		group3_pres<='1';
	end if;

	if group3_int='0' then
		detect_count3<="0000";
	elsif rising_edge(eav) THEN
		detect_count3<=detect_count3+1;
	end if;

-------------- group4
		if detect_count4(3)='1' then
		group4_pres<='0';
	elsif falling_edge(group4_int) THEN
		group4_pres<='1';
	end if;

	if group4_int='0' then
		detect_count4<="0000";
	elsif rising_edge(eav) THEN
		detect_count4<=detect_count4+1;
	end if;



end process;	

END a;

	
	
	
	
