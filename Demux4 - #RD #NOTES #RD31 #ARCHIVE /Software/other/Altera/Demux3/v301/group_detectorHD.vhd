LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY group_detectorHD IS
		PORT(
		clock					: in	STD_LOGIC;
		data					: in	STD_LOGIC_VECTOR(9 DOWNTO 0);
		lrclk					: in	STD_LOGIC;
		sclk					: in	STD_LOGIC;
		didin					: in	STD_LOGIC_VECTOR(9 DOWNTO 0);
		didin2					: in	STD_LOGIC_VECTOR(9 DOWNTO 0);
		audio1					: out	STD_LOGIC_VECTOR(63 DOWNTO 0);
		audio2					: out	STD_LOGIC_VECTOR(63 DOWNTO 0);
		group1					: out	STD_LOGIC;
		group2					: out	STD_LOGIC;
		
		vertical				: out	STD_LOGIC;
		horizontal				: out	STD_LOGIC;
		srclock1				: out	STD_LOGIC;
		srclock2				: out	STD_LOGIC);
END group_detectorHD;

ARCHITECTURE a OF group_detectorHD IS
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
				
		if(x23 = "1111111100" and x22 = "0000000000" and x21 = "0000000000") then
		vertical<=x20(7);--vertical space flag
		horizontal<=not x20(6);--vertical space flag
		end if;		--for 8 bit
		
	if hcount_reset='1' then
		hcount_reset<='0';
		hcount<="00001101001000";
		else
		hcount<=hcount-1;
		end if;
	

--Group 1 detect
	
		if(x23 = "0000000000" and x22 = "1111111111" and x21 = "1111111111" and x20 = didin(9 DOWNTO 0)) then --"1011100111"
			
	
				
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
		
	--END IF;
	
	
	
	--Group 2 detect
	
		if(x23 = "0000000000" and x22 = "1111111111" and x21 = "1111111111" and x20 = didin2(9 DOWNTO 0)) then --"1011100111"
			
	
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
				
	END IF;
	
	
end process;

END a;