LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;
ENTITY hd274_296_decoder IS
  
  PORT(
    clock	     : IN	STD_LOGIC;
    y_data_in	     : IN	STD_LOGIC_VECTOR(9 DOWNTO 0);
    c_data_in	     : IN	STD_LOGIC_VECTOR(9 DOWNTO 0);
    
    hd_lock	     : IN	STD_LOGIC;
    reset	     : IN	STD_LOGIC;--reset error flags
    
    y_data_out	     : buffer	STD_LOGIC_VECTOR(9 DOWNTO 0);
    c_data_out	     : buffer	STD_LOGIC_VECTOR(9 DOWNTO 0);
    
    
    video_line	     : out	STD_LOGIC_VECTOR(10 DOWNTO 0);--line count
    video_line_3g		: out	STD_LOGIC_VECTOR(10 DOWNTO 0); -- 3g line count plo
	 horizontal	     : out	STD_LOGIC;--hblanking for hd mux core
    c_hanc_data	     : out	STD_LOGIC_VECTOR(9 DOWNTO 0);
    hanc_switch	     : out	STD_LOGIC;--switch for hanc insertion
    hanc_space	     : buffer	STD_LOGIC;--hanc space flag
    vanc_space	     : buffer STD_LOGIC;--vanc space flag
    vanc_meta_flag   : out	STD_LOGIC;--delete current line vance data
    y_vanc_data	     : out	STD_LOGIC_VECTOR(9 DOWNTO 0);
    vertical	     : out	STD_LOGIC;--vertical synch
    field	     : out	STD_LOGIC;
    fr24_lock	     : out	STD_LOGIC;	--
    fr25_lock	     : out	STD_LOGIC;	--
    fr30_lock	     : out STD_LOGIC;	--
    fr50_lock	     : out	STD_LOGIC;	--locked to pal
    fr60_lock	     : out STD_LOGIC;	--locked to ntsc
    lock_1080	     : buffer STD_LOGIC;
    lock_720	     : buffer STD_LOGIC;			
    error1	     : out	STD_LOGIC;	--line count error
    eav		     : out	STD_LOGIC;	
    vanc_meta_detect : out	STD_LOGIC;
    test_vector      : out STD_LOGIC_VECTOR(11 DOWNTO 0);
    line1	     : out	STD_LOGIC;
    sample_counter_out : out STD_LOGIC_VECTOR(11 DOWNTO 0);
    test1	       : out	STD_LOGIC;
    test2	       : out	STD_LOGIC;	
    test3	       : out	STD_LOGIC
    );
END hd274_296_decoder;
--
ARCHITECTURE a OF hd274_296_decoder IS
	
	SIGNAL y1 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL y2 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL y3 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL y4 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL yln0 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL yln1 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	
	
	SIGNAL c1 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL c2 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL c3 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL c4 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL cln0 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL cln1 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	
	SIGNAL hanc_counter : STD_LOGIC_VECTOR(11 DOWNTO 0);
	SIGNAL sample_counter : STD_LOGIC_VECTOR(11 DOWNTO 0);
	SIGNAL act_line_sample_count : STD_LOGIC_VECTOR(11 DOWNTO 0);
	SIGNAL total_line_sample_count : STD_LOGIC_VECTOR(11 DOWNTO 0);
	SIGNAL h_int : STD_LOGIC;
	SIGNAL h_int_1 : STD_LOGIC;
	SIGNAL h_int_2 : STD_LOGIC;
	SIGNAL h_int_3 : STD_LOGIC;
	SIGNAL h_int_4 : STD_LOGIC;
	SIGNAL h_int_5 : STD_LOGIC;
	SIGNAL h_int_6 : STD_LOGIC;
	SIGNAL h_int_7 : STD_LOGIC;
	SIGNAL h_int_8 : STD_LOGIC;
	
	SIGNAL v1 : STD_LOGIC;
	
	SIGNAL det30 : STD_LOGIC;
	SIGNAL det30_count : STD_LOGIC_VECTOR(3 DOWNTO 0);
	
	SIGNAL v_int : STD_LOGIC;
	SIGNAL f_int : STD_LOGIC;
	SIGNAL sav_flag : STD_LOGIC;
	SIGNAL eav_flag : STD_LOGIC;
	SIGNAL line_counter : STD_LOGIC_VECTOR(10 DOWNTO 0);
	SIGNAL line_counter_r : STD_LOGIC_VECTOR(10 DOWNTO 0);
	SIGNAL line_counter_stds : STD_LOGIC_VECTOR(10 DOWNTO 0);
	
	SIGNAL line1_720 : STD_LOGIC;--line 1 flag for 720
	SIGNAL line1_1080 : STD_LOGIC;--line 1 flag for 1080
	--SIGNAL line1 : STD_LOGIC;--line 1 flag for 720
	SIGNAL count746 : STD_LOGIC_VECTOR(4 DOWNTO 0);
	SIGNAL line_746 : STD_LOGIC;
	SIGNAL meta_int : STD_LOGIC;
	SIGNAL meta_delete: STD_LOGIC;
	
BEGIN
	process (clock,h_int)
	BEGIN
	--If (hd_lock='0' or reset='0')then
			--line_counter<="00000000001";
	--else
	--latch outputs on rising edge
		if rising_edge(clock) THEN
			y4<=y3;
			y3<=y2;
			y2<=y1;
			y1<=yln0 ;
			yln0<=yln1;			-- line num data 3g
			yln1<=y_data_in; 	-- line num data 3g
			
			c4<=c3;
			c3<=c2;
			c2<=c1;
			c1<=cln0 ;
			cln0<=cln1;			-- line num data 3g
			cln1<=c_data_in;	-- line num data 3g
			
			y_data_out<=y4;--delay video by 4 pclks 
			c_data_out<=c4;--delay video by 4 pclks 
			
			h_int_1<=h_int; --delayed hint
			h_int_2<=h_int_1; --delayed hint
			h_int_3<=h_int_2; --delayed hint
			h_int_4<=h_int_3; --delayed hint
			h_int_5<=h_int_4; --delayed hint
			h_int_6<=h_int_5; --delayed hint
			h_int_7<=h_int_6; --delayed hint
			h_int_8<=h_int_7; --delayed hint
			
			test2 <=h_int_4; --test plo
			vertical<=v_int;
			field<=F_int;
			--Video_line<=line_counter;
			
			
			test_vector<=hanc_counter;
			sample_counter_out<=sample_counter;
	
	
			if(c4(9 DOWNTO 2) = "11111111" and c3(9 DOWNTO 2) = "00000000" and c2(9 DOWNTO 2) = "00000000") then
				v_int<=c1(7);--vertical space flag
				h_int<=c1(6);--horizontal space flag
				f_int<=c1(8);--field flag
				--	hanc_counter<="000000000000";
				eav_flag<=c1(6);--eav flag=1
				sav_flag<=not c1(6);--sav flag=1
				video_line_3g(10 downto 7) <= cln1(5 downto 2);
				video_line_3g(6 downto 0) <= cln0(8 downto 2);
				test1 <= '1';
			
			else
				sav_flag<='0';--sav flag	=0
				eav_flag<='0';--eav flag=1
				test1 <= '0';
				--	hanc_counter<=hanc_counter+1;
			end if;
			
---------------AUDIO META DATA DETECTION ------------------
	
			if line_counter="0000111000" then
				meta_int<='0';
				
			elsif (y4(9 DOWNTO 0) = "0000000000" and y3(9 DOWNTO 0) = "1111111111" and y2(9 DOWNTO 0) = "1111111111" and y1(9 DOWNTO 0) = x"145") then
					
				if v_int='1' then
					meta_int<='1';
					meta_delete<='1';
				end if;
				--elsif v_int='0' then
			end if;
				
			--used for standard detection	
			if sav_flag='1' then
				sample_counter<="000000000000";
			else
				sample_counter<=sample_counter+1;
			end if;	
		
		
		end if;	-- end if rising_edge(clock) THEN.   for 8 and 10 bit
			
		if falling_edge(v_int) then
			if f_int='0' then
				vanc_meta_detect<=meta_int;
			end if;
		end if;
			
		if h_int_2='1' then
			meta_delete<='0';
		end if;
-------------------------------------------------------------

--------------------standards detection ---------------------------------------------
		
		
		if rising_edge(h_int) then
			act_line_sample_count<=sample_counter;
			--test1<= h_int; --plo test
		end if;

----detect 30p form 1080
		if v_int='1' then
			line_counter_stds<="00000000000";--
		elsif rising_edge(h_int) then
			line_counter_stds<=line_counter_stds+1;
		end if;
	
		if falling_edge(h_int) then
			if line_counter_stds>"01011111000" then--760
				v1<='1';--detect 1080 progressive
			else
				v1<='0';
			end if; 
		end if;
	
	
		if v1='1' then
			det30_count<="0000";
		elsif rising_edge(v_int) then
			det30_count<=det30_count+1;
		end if;
	
		if det30_count>"0100" then
			det30<='0';
		elsif rising_edge(v1) then
			det30<='1';
		end if;
----------------------------------------------			
			
		if falling_edge(h_int) then
			total_line_sample_count<=sample_counter;
		end if;
		
		if (act_line_sample_count=x"783" or act_line_sample_count=x"782")then--1923dec
			lock_1080<='1';
		else
			lock_1080<='0';
		end if;	
			
		if (act_line_sample_count=x"503" or act_line_sample_count=x"502") then--1283dec
			lock_720<='1';
		else
			lock_720<='0';
		end if;	

		if lock_1080='1' then
			
			if total_line_sample_count>x"a5a" then -- 2700 
			
				fr24_lock<='1';
				fr25_lock<='0';
				fr30_lock<='0';
				fr50_lock<='0';
				fr60_lock<='0';
			
			elsif total_line_sample_count>x"a28" then -- 2600 
				fr24_lock<='0';
				fr30_lock<='0';
				fr60_lock<='0';
				
				if det30='1' then
					fr25_lock<='1';
					fr50_lock<='0';
				else
					fr25_lock<='0';
					fr50_lock<='1';
				end if;
			
			else 	--elsif 	total_line_sample_count=x"897" then 
				fr24_lock<='0';
				fr50_lock<='0';
				fr25_lock<='0';

				if det30='1' then
					fr30_lock<='1';
					fr60_lock<='0';
				else
					fr30_lock<='0';
					fr60_lock<='1';
				end if;
			end if;
	
		elsif lock_720='1' then
			
			if total_line_sample_count>x"bb8" then --3000 total_line_sample_count=x"7bb" then 
				fr24_lock<='0';
				fr30_lock<='1';
				fr50_lock<='0';--720p/50
				fr60_lock<='0';
				fr25_lock<='0';
			elsif total_line_sample_count>x"f3c" then --3900 total_line_sample_count=x"7bb" then 
				fr24_lock<='0';
				fr30_lock<='0';
				fr50_lock<='0';--720p/50
				fr60_lock<='0';	
				fr25_lock<='1';
			elsif total_line_sample_count>x"7a0" then --1952 total_line_sample_count=x"7bb" then 
				fr24_lock<='0';--720p/50
				fr30_lock<='0';
				fr50_lock<='1';--720p/50
				fr60_lock<='0';
				fr25_lock<='0';
			elsif total_line_sample_count>x"640" then --1600 
			
				fr24_lock<='0';
				fr30_lock<='0';
				fr50_lock<='0';--720p/50
				fr60_lock<='1';
				fr25_lock<='0';			
			else--counter should roll over for 24
				fr24_lock<='1';
				fr30_lock<='0';
				fr50_lock<='0';--720p/50
				fr60_lock<='0';
				fr25_lock<='0';
			end if;
		
		else
			fr60_lock<='0';--720p/60
			fr50_lock<='0';	
		end if;
	
--------------------------------------------------------------------------
		
------------------------line counter--------------------------------------
		if lock_720='1' then
			if rising_edge(v_int) then
				line_746<='1';--vertical goes high at line 746 in 720
			end if;
		end if;
		
		if line_746='1' then
			count746<="00000";
			line_746<='0';
		elsif (falling_edge(h_int) and v_int='1') then
			count746<=count746+1;
		end if;
		
		if count746="00101"   then
			if rising_edge(h_int) then
				line1_720<='1';
			end if;
		end if;
		
		
	--if lock_1080='1' then	
	
		if sav_flag ='1' then
			line1_720<='0';
			line1_1080<='0';

		elsif falling_edge(F_int) then
			 line1_1080<=lock_1080;
		end if;
		--end if;
	
		--if rising_edge(h_int) then	
		if (((line1_720 and lock_720)='1') or ((line1_1080 and lock_1080)='1')) then--if (line1_720='1' or line1_1080='1') then
			line_counter<="00000000001";	
		elsif rising_edge(h_int) then
			line_counter<=line_counter+1;
		end if;
			--end if;
		
		if rising_edge(h_int_4) then
			video_line<=line_counter;
		end if;
		--end if;	

		horizontal<=h_int and h_int_5;
		hanc_switch<=h_int and h_int_8;
		hanc_space<=h_int and h_int_4;				
		vanc_space<=not (h_int or h_int_4) and v_int;		
		eav<=eav_flag;
		vanc_meta_flag<=(vanc_space and meta_delete);	--use to capture data and delete audio meta data if detected
		line1<=(line1_720 and lock_720) or (line1_1080 and lock_1080);	
			
		if vanc_space='1' then
			y_vanc_data<=y_data_out;
		else
			y_vanc_data<="0010101010";
		end if;			
						
		if hanc_space='1' then
			c_hanc_data<=c_data_out;
		else
			c_hanc_data<="0010101010";
		end if;					
 
		--test1<=v1;
		--test2<=v4;
		test3<=det30;

end process;

END a;


		
