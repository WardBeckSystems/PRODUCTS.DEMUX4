LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY group_detectorHD4 IS
		PORT(
		clock					: in	STD_LOGIC;
		data					: in	STD_LOGIC_VECTOR(9 DOWNTO 0);
		
		audio1					: out	STD_LOGIC_VECTOR(63 DOWNTO 0);
		audio2					: out	STD_LOGIC_VECTOR(63 DOWNTO 0);
			
		group1					: out	STD_LOGIC;
		group2					: out	STD_LOGIC;
		group3					: out	STD_LOGIC;
		group4					: out	STD_LOGIC;
		vertical				: out	STD_LOGIC;
		horizontal				: out	STD_LOGIC;
		srclock1				: out	STD_LOGIC;
		srclock2				: out	STD_LOGIC;
		srclock3				: out	STD_LOGIC;
		srclock4				: out	STD_LOGIC);
END group_detectorHD4;

ARCHITECTURE a OF group_detectorHD4 IS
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
	
	signal sample_count1 :STD_LOGIC_VECTOR(13 DOWNTO 0);
	signal sample_count2 :STD_LOGIC_VECTOR(13 DOWNTO 0);
	signal sample_count3 :STD_LOGIC_VECTOR(13 DOWNTO 0);
	signal sample_count4 :STD_LOGIC_VECTOR(13 DOWNTO 0);
	signal sample_count5 :STD_LOGIC_VECTOR(13 DOWNTO 0);
	signal sample_count6 :STD_LOGIC_VECTOR(13 DOWNTO 0);
	signal sample_count7 :STD_LOGIC_VECTOR(13 DOWNTO 0);
	signal sample_count8 :STD_LOGIC_VECTOR(13 DOWNTO 0);
	signal sr1width	 :STD_LOGIC_VECTOR(12 DOWNTO 0);
	signal pulsecount1 :STD_LOGIC_VECTOR(9 DOWNTO 0);
	
	
	signal sample_count21 :STD_LOGIC_VECTOR(13 DOWNTO 0);
	signal sample_count22 :STD_LOGIC_VECTOR(13 DOWNTO 0);
	signal sample_count23 :STD_LOGIC_VECTOR(13 DOWNTO 0);
	signal sample_count24 :STD_LOGIC_VECTOR(13 DOWNTO 0);
	signal sample_count25 :STD_LOGIC_VECTOR(13 DOWNTO 0);
	signal sample_count26 :STD_LOGIC_VECTOR(13 DOWNTO 0);
	signal sample_count27 :STD_LOGIC_VECTOR(13 DOWNTO 0);
	signal sample_count28 :STD_LOGIC_VECTOR(13 DOWNTO 0);
	signal sr2width	 :STD_LOGIC_VECTOR(12 DOWNTO 0);
	signal pulsecount2 :STD_LOGIC_VECTOR(9 DOWNTO 0);
	
	signal sample_count31 :STD_LOGIC_VECTOR(13 DOWNTO 0);
	signal sample_count32 :STD_LOGIC_VECTOR(13 DOWNTO 0);
	signal sample_count33 :STD_LOGIC_VECTOR(13 DOWNTO 0);
	signal sample_count34 :STD_LOGIC_VECTOR(13 DOWNTO 0);
	signal sample_count35 :STD_LOGIC_VECTOR(13 DOWNTO 0);
	signal sample_count36 :STD_LOGIC_VECTOR(13 DOWNTO 0);
	signal sample_count37 :STD_LOGIC_VECTOR(13 DOWNTO 0);
	signal sample_count38 :STD_LOGIC_VECTOR(13 DOWNTO 0);
	signal sr3width	 :STD_LOGIC_VECTOR(12 DOWNTO 0);
	signal pulsecount3 :STD_LOGIC_VECTOR(9 DOWNTO 0);
	
	signal sample_count41 :STD_LOGIC_VECTOR(13 DOWNTO 0);
	signal sample_count42 :STD_LOGIC_VECTOR(13 DOWNTO 0);
	signal sample_count43 :STD_LOGIC_VECTOR(13 DOWNTO 0);
	signal sample_count44 :STD_LOGIC_VECTOR(13 DOWNTO 0);
	signal sample_count45 :STD_LOGIC_VECTOR(13 DOWNTO 0);
	signal sample_count46 :STD_LOGIC_VECTOR(13 DOWNTO 0);
	signal sample_count47 :STD_LOGIC_VECTOR(13 DOWNTO 0);
	signal sample_count48 :STD_LOGIC_VECTOR(13 DOWNTO 0);
	signal sr4width	 :STD_LOGIC_VECTOR(12 DOWNTO 0);
	signal pulsecount4 :STD_LOGIC_VECTOR(9 DOWNTO 0);
	
	constant group1_ID	:STD_LOGIC_VECTOR(9 DOWNTO 0):="1011100111";
	constant group2_ID	:STD_LOGIC_VECTOR(9 DOWNTO 0):="0111100110";
	constant group3_ID	:STD_LOGIC_VECTOR(9 DOWNTO 0):="0111100101";
	constant group4_ID	:STD_LOGIC_VECTOR(9 DOWNTO 0):="1011100100";

	
BEGIN
	process (clock)
	BEGIN
	IF falling_edge(clock) THEN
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
	X<=DATA ;
	
	end if;

IF rising_edge(clock) THEN
	
		if(x23 = "1111111111" and x22 = "0000000000" and x21 = "0000000000") or (x23 = "1111111100" and x22 = "0000000000" and x21 = "0000000000")then
		vertical<= not x20(7);--vertical space flag(7 is fieldx20(8) and
		horizontal<=not x20(6)  ;
		hcount_reset<='1';	
		end if;	--for 10 bit
				
	--	if(x23 = "1111111100" and x22 = "0000000000" and x21 = "0000000000") then
	--	vertical<=x20(7);--vertical space flag
	--	horizontal<=not x20(6);--vertical space flag
	--	end if;		--for 8 bit
		
		if hcount_reset='1' then
		hcount_reset<='0';
		hcount<="00001101001000";
		else
		hcount<=hcount-1;
		end if;
	

--Group 1 detect
	
		if(x23 = "0000000000" and x22 = "1111111111" and x21 = "1111111111" and x20 = group1_ID) then --"1011100111"
			
				if sample_count1(13 downto 0)="00000000000000" then
					if x16(4)='1' then
					sample_count1(13 downto 0)<=	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0);--+ "01000000011000";
					else
					sample_count1(13 downto 0)<=	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0)+ "00100010011000";
					end if;
							
				elsif sample_count2(13 downto 0)="00000000000000" then
					if x16(4)='1' then
					sample_count2(13 downto 0)<=	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0);--+ "01000000011000";
					else
					sample_count2(13 downto 0)<=	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0)+ "00100010011000";
					end if;	
									
				elsif sample_count3(13 downto 0)="00000000000000" then
					if x16(4)='1' then
					sample_count3(13 downto 0)<= 	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0);--+ "01000000011000";
					else
					sample_count3(13 downto 0)<=	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0)+ "00100010011000";
					end if;
					
				elsif sample_count4(13 downto 0)="00000000000000" then
					if x16(4)='1' then
					sample_count4(13 downto 0)<=	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0);--+ "01000000011000";
					else
					sample_count4(13 downto 0)<=	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0)+ "00100010011000";
					end if;
				
				elsif sample_count5(13 downto 0)="00000000000000" then
					if x16(4)='1' then
					sample_count5(13 downto 0)<=	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0);--+ "01000000011000";
					else
					sample_count5(13 downto 0)<=	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0)+ "00100010011000";
					end if;
			
				elsif sample_count6(13 downto 0)="00000000000000" then
					if x16(4)='1' then
					sample_count6(13 downto 0)<=	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0);--+ "01000000011000";
					else
					sample_count6(13 downto 0)<=	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0)+ "00100010011000";
					end if;
			
				elsif sample_count7(13 downto 0)="00000000000000" then
					if x16(4)='1' then
					sample_count7(13 downto 0)<=	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0);--+ "01000000011000";
					else
					sample_count7(13 downto 0)<=	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0)+ "00100010011000";
					end if;
			
				elsif sample_count8(13 downto 0)="00000000000000" then
					if x16(4)='1' then
					sample_count8(13 downto 0)<=	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0);--+ "01000000011000";
					else
					sample_count8(13 downto 0)<=	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0)+ "00100010011000";
					end if;
				end if;
		
			
		pulsecount1<="0000001111";
		group1<='0';
	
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
			
		elsif pulsecount1 > "1" then
		pulsecount1<=pulsecount1-1;
		else
		group1<='1';
		end if;	
	
	if (sample_count1 /= "0") then
	sample_count1<=sample_count1-1;
	end if;
	if (sample_count2 /= "0") then
	sample_count2<=sample_count2-1;
	end if;
	if(sample_count3 /= "0") then
	sample_count3<=sample_count3-1;
	end if;
	if (sample_count4 /= "0") then
	sample_count4<=sample_count4-1;
	end if;
	if (sample_count5 /= "0") then
	sample_count5<=sample_count5-1;
	end if;
	if (sample_count6 /= "0") then
	sample_count6<=sample_count6-1;
	end if;
	if (sample_count7 /= "0") then
	sample_count7<=sample_count7-1;
	end if;
	if (sample_count8 /= "0") then
	sample_count8<=sample_count8-1;
	end if;
	
	if (sample_count1 = "00000000000011" or sample_count2= "00000000000011" or sample_count3= "00000000000011" or sample_count4= "00000000000011" or sample_count5= "00000000000011" or sample_count6= "0000000000011" or sample_count7= "0000000000011"or sample_count8= "0000000000011") then
	sr1width<="0001100000101";--"0000100000101";--
	end if;
	
	if (sr1width /= "0") then
	sr1width<=sr1width-1;
	srclock1<='1';
	
	else
	srclock1<='0';
	
	end if;
		
	
	
	
	
	--Group 2 detect
	
		if(x23 = "0000000000" and x22 = "1111111111" and x21 = "1111111111" and x20 = group2_ID) then --"1011100111"
			
	
				--group3<=x16(4);--='1' 
					if sample_count21(13 downto 0)="00000000000000" then
					if x16(4)='1' then
					sample_count21(13 downto 0)<=	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0);--+ "01000000011000";
					else
					sample_count21(13 downto 0)<=	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0)+ "00100010011000";
					end if;
							
					elsif sample_count22(13 downto 0)="00000000000000" then
					if x16(4)='1' then
					sample_count22(13 downto 0)<=	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0);--+ "01000000011000";
					else
					sample_count22(13 downto 0)<=	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0)+ "00100010011000";
					end if;	
									
					elsif sample_count23(13 downto 0)="00000000000000" then
					if x16(4)='1' then
					sample_count23(13 downto 0)<= 	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0);--+ "01000000011000";
					else
					sample_count23(13 downto 0)<=	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0)+ "00100010011000";
					end if;
					elsif sample_count24(13 downto 0)="00000000000000" then
					if x16(4)='1' then
					sample_count24(13 downto 0)<=	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0);--+ "01000000011000";
					else
					sample_count24(13 downto 0)<=	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0)+ "00100010011000";
					end if;
				
					elsif sample_count25(13 downto 0)="00000000000000" then
					if x16(4)='1' then
					sample_count25(13 downto 0)<=	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0);--+ "01000000011000";
					else
					sample_count25(13 downto 0)<=	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0)+ "00100010011000";
					end if;
			
					elsif sample_count26(13 downto 0)="00000000000000" then
					if x16(4)='1' then
					sample_count26(13 downto 0)<=	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0);--+ "01000000011000";
					else
					sample_count26(13 downto 0)<=	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0)+ "00100010011000";
					end if;
			
					elsif sample_count27(13 downto 0)="00000000000000" then
					if x16(4)='1' then
					sample_count27(13 downto 0)<=	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0);--+ "01000000011000";
					else
					sample_count27(13 downto 0)<=	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0)+ "00100010011000";
					end if;
			
					elsif sample_count28(13 downto 0)="00000000000000" then
					if x16(4)='1' then
					sample_count28(13 downto 0)<=	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0);--+ "01000000011000";
					else
					sample_count28(13 downto 0)<=	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0)+ "00100010011000";
					end if;
				end if;
		
			
		pulsecount2<="0000001111";
		group2<='0';
	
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
			
		elsif pulsecount2 > "1" then
		pulsecount2<=pulsecount2-1;
		else
		group2<='1';
		end if;	
	
	if (sample_count21 /= "0") then
	sample_count21<=sample_count21-1;
	end if;
	if (sample_count22 /= "0") then
	sample_count22<=sample_count22-1;
	end if;
	if(sample_count23 /= "0") then
	sample_count23<=sample_count23-1;
	end if;
	if (sample_count24 /= "0") then
	sample_count24<=sample_count24-1;
	end if;
	if (sample_count25 /= "0") then
	sample_count25<=sample_count25-1;
	end if;
	if (sample_count26 /= "0") then
	sample_count26<=sample_count26-1;
	end if;
	if (sample_count27 /= "0") then
	sample_count27<=sample_count27-1;
	end if;
	if (sample_count28 /= "0") then
	sample_count28<=sample_count28-1;
	end if;
	
	if (sample_count21 = "00000000000011" or sample_count22= "00000000000011" or sample_count23= "00000000000011" or sample_count24= "00000000000011" or sample_count25= "00000000000011" or sample_count26= "0000000000011" or sample_count27= "0000000000011"or sample_count28= "0000000000011") then
	sr2width<="0001100000101";--"0000100000101";--
	end if;
	
	if (sr2width /= "0") then
	sr2width<=sr2width-1;
	srclock2<='1';
	else
	srclock2<='0';
	end if;
				
	
	
	--Group 3 detect
	
		if(x23 = "0000000000" and x22 = "1111111111" and x21 = "1111111111" and x20 = group3_ID) then --"1011100111"
		
		if sample_count31(13 downto 0)="00000000000000" then
					if x16(4)='1' then
					sample_count31(13 downto 0)<=	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0);--+ "01000000011000";
					else
					sample_count31(13 downto 0)<=	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0)+ "00100010011000";
					end if;
							
				elsif sample_count32(13 downto 0)="00000000000000" then
					if x16(4)='1' then
					sample_count32(13 downto 0)<=	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0);--+ "01000000011000";
					else
					sample_count32(13 downto 0)<=	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0)+ "00100010011000";
					end if;	
									
				elsif sample_count33(13 downto 0)="00000000000000" then
					if x16(4)='1' then
					sample_count33(13 downto 0)<= 	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0);--+ "01000000011000";
					else
					sample_count33(13 downto 0)<=	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0)+ "00100010011000";
					end if;
					
				elsif sample_count34(13 downto 0)="00000000000000" then
					if x16(4)='1' then
					sample_count34(13 downto 0)<=	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0);--+ "01000000011000";
					else
					sample_count34(13 downto 0)<=	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0)+ "00100010011000";
					end if;
				
				elsif sample_count35(13 downto 0)="00000000000000" then
					if x16(4)='1' then
					sample_count35(13 downto 0)<=	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0);--+ "01000000011000";
					else
					sample_count35(13 downto 0)<=	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0)+ "00100010011000";
					end if;
			
				elsif sample_count36(13 downto 0)="00000000000000" then
					if x16(4)='1' then
					sample_count36(13 downto 0)<=	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0);--+ "01000000011000";
					else
					sample_count36(13 downto 0)<=	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0)+ "00100010011000";
					end if;
			
				elsif sample_count37(13 downto 0)="00000000000000" then
					if x16(4)='1' then
					sample_count37(13 downto 0)<=	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0);--+ "01000000011000";
					else
					sample_count37(13 downto 0)<=	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0)+ "00100010011000";
					end if;
			
				elsif sample_count38(13 downto 0)="00000000000000" then
					if x16(4)='1' then
					sample_count38(13 downto 0)<=	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0);--+ "01000000011000";
					else
					sample_count38(13 downto 0)<=	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0)+ "00100010011000";
					end if;
				end if;
		
		
		pulsecount3<="0000001111";
		group3<='0';
	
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
			
		elsif pulsecount3 > "1" then
		pulsecount3<=pulsecount3-1;
		else
		group3<='1';
		end if;	
		
	if (sample_count31 /= "0") then
	sample_count31<=sample_count31-1;
	end if;
	if (sample_count32 /= "0") then
	sample_count32<=sample_count32-1;
	end if;
	if(sample_count33 /= "0") then
	sample_count33<=sample_count33-1;
	end if;
	if (sample_count34 /= "0") then
	sample_count34<=sample_count34-1;
	end if;
	if (sample_count35 /= "0") then
	sample_count35<=sample_count35-1;
	end if;
	if (sample_count36 /= "0") then
	sample_count36<=sample_count36-1;
	end if;
	if (sample_count37 /= "0") then
	sample_count37<=sample_count37-1;
	end if;
	if (sample_count38 /= "0") then
	sample_count38<=sample_count38-1;
	end if;
	
	if (sample_count31 = "00000000000011" or sample_count32= "00000000000011" or
	 sample_count33= "00000000000011" or sample_count34= "00000000000011" or
	 sample_count35= "00000000000011" or sample_count36= "0000000000011" or 
	sample_count37= "0000000000011"or sample_count38= "0000000000011") then
	
	
	sr3width<="0001100000101";--"0000100000101";--
	end if;
	
	if (sr3width /= "0") then
	sr3width<=sr3width-1;
	
	srclock3<='1';
	
	else
	
	srclock3<='0';
	
	end if;
		
		
		
		
		--Group 4 detect
	
		if(x23 = "0000000000" and x22 = "1111111111" and x21 = "1111111111" and x20 = group4_ID) then --"1011100111"
		
			if sample_count41(13 downto 0)="00000000000000" then
					if x16(4)='1' then
					sample_count41(13 downto 0)<=	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0);--+ "01000000011000";
					else
					sample_count41(13 downto 0)<=	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0)+ "00100010011000";
					end if;
							
				elsif sample_count42(13 downto 0)="00000000000000" then
					if x16(4)='1' then
					sample_count42(13 downto 0)<=	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0);--+ "01000000011000";
					else
					sample_count42(13 downto 0)<=	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0)+ "00100010011000";
					end if;	
									
				elsif sample_count43(13 downto 0)="00000000000000" then
					if x16(4)='1' then
					sample_count43(13 downto 0)<= 	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0);--+ "01000000011000";
					else
					sample_count43(13 downto 0)<=	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0)+ "00100010011000";
					end if;
					
				elsif sample_count44(13 downto 0)="00000000000000" then
					if x16(4)='1' then
					sample_count44(13 downto 0)<=	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0);--+ "01000000011000";
					else
					sample_count44(13 downto 0)<=	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0)+ "00100010011000";
					end if;
				
				elsif sample_count45(13 downto 0)="00000000000000" then
					if x16(4)='1' then
					sample_count45(13 downto 0)<=	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0);--+ "01000000011000";
					else
					sample_count45(13 downto 0)<=	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0)+ "00100010011000";
					end if;
			
				elsif sample_count46(13 downto 0)="00000000000000" then
					if x16(4)='1' then
					sample_count46(13 downto 0)<=	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0);--+ "01000000011000";
					else
					sample_count46(13 downto 0)<=	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0)+ "00100010011000";
					end if;
			
				elsif sample_count47(13 downto 0)="00000000000000" then
					if x16(4)='1' then
					sample_count47(13 downto 0)<=	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0);--+ "01000000011000";
					else
					sample_count47(13 downto 0)<=	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0)+ "00100010011000";
					end if;
			
				elsif sample_count48(13 downto 0)="00000000000000" then
					if x16(4)='1' then
					sample_count48(13 downto 0)<=	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0);--+ "01000000011000";
					else
					sample_count48(13 downto 0)<=	("00" & x16(3 downto 0) & x17(7 downto 0))+ hcount(13 downto 0)+ "00100010011000";
					end if;
				end if;
		
		pulsecount4<="0000001111";
		
		group4<='0';
	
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
			
		elsif pulsecount4 > "1" then
		pulsecount4<=pulsecount4-1;
		else
		group4<='1';
		end if;	
		
		if (sample_count41 /= "0") then
	sample_count41<=sample_count41-1;
	end if;
	if (sample_count42 /= "0") then
	sample_count42<=sample_count42-1;
	end if;
	if(sample_count43 /= "0") then
	sample_count43<=sample_count43-1;
	end if;
	if (sample_count44 /= "0") then
	sample_count44<=sample_count44-1;
	end if;
	if (sample_count45 /= "0") then
	sample_count45<=sample_count45-1;
	end if;
	if (sample_count46 /= "0") then
	sample_count46<=sample_count46-1;
	end if;
	if (sample_count47 /= "0") then
	sample_count47<=sample_count47-1;
	end if;
	if (sample_count48 /= "0") then
	sample_count48<=sample_count48-1;
	end if;
		
		
		
	if (sample_count41 = "00000000000011" or sample_count42= "00000000000011" or 
	sample_count43= "00000000000011" or sample_count44= "00000000000011" or 
	sample_count45= "00000000000011" or sample_count46= "0000000000011" or 
	sample_count47= "0000000000011"or sample_count48= "0000000000011") then
	sr4width<="0001100000101";--"0000100000101";--
	end if;
	
	if (sr4width /= "0") then
	sr4width<=sr4width-1;
	srclock4<='1';
	else
	srclock4<='0';
	end if;
		
	END IF;
end process;

END a;

	
	
	
	