LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY sd656_decoder IS
		PORT(
		clock					: IN	STD_LOGIC;
		video_data_in			: IN	STD_LOGIC_VECTOR(9 DOWNTO 0);
		--hanc_data_in			: IN	STD_LOGIC_VECTOR(9 DOWNTO 0);
		--vanc_data_in			: IN	STD_LOGIC_VECTOR(9 DOWNTO 0);
		--hanc_bypass				: IN	STD_LOGIC;
		--vanc_bypass				: IN	STD_LOGIC;
		sd_lock				: IN	STD_LOGIC;
		reset				: IN	STD_LOGIC;
		
		video_data_out			: out	STD_LOGIC_VECTOR(9 DOWNTO 0);
		hanc_data_out			: out	STD_LOGIC_VECTOR(9 DOWNTO 0);
		vanc_data_out			: out	STD_LOGIC_VECTOR(9 DOWNTO 0);
		
		Video_line				: out	STD_LOGIC_VECTOR(9 DOWNTO 0);--line count
		horizontal				: out	STD_LOGIC;--hblanking for 272 core
		h_switch				: out	STD_LOGIC;--hblanking for 272 core
		vertical				: out	STD_LOGIC;
		field					: buffer	STD_LOGIC;
		PAL_lock					: buffer	STD_LOGIC;	--locked to pal
		NTSC_lock					: buffer STD_LOGIC;	--locked to ntsc	
		test1	: out	STD_LOGIC;	
		test2	: out	STD_LOGIC;
		hanc_test :out STD_LOGIC_VECTOR(8 DOWNTO 0)
		);
END sd656_decoder;
--
ARCHITECTURE a OF sd656_decoder IS
	
	SIGNAL x1 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x2 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x3 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL x4 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL hanc_counter : STD_LOGIC_VECTOR(8 DOWNTO 0);
	SIGNAL h_int : STD_LOGIC;
	SIGNAL h_int_1 : STD_LOGIC;
	SIGNAL h_int_2 : STD_LOGIC;
	SIGNAL h_int_3 : STD_LOGIC;
	SIGNAL h_int_4 : STD_LOGIC;
	SIGNAL h_int_5 : STD_LOGIC;
	SIGNAL h_int_6 : STD_LOGIC;
	SIGNAL h_int_7 : STD_LOGIC;
	SIGNAL h_int_8 : STD_LOGIC;
	
	SIGNAL v_int : STD_LOGIC;
	SIGNAL f_int : STD_LOGIC;
	SIGNAL line_counter : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL line1N : STD_LOGIC;--line 1 flag for NTSC
	SIGNAL line1P : STD_LOGIC;--line 1 flag for PAL
	SIGNAL PAL : STD_LOGIC;--lock flag
	SIGNAL NTSC : STD_LOGIC;--lock flag
BEGIN
	process (clock)
	BEGIN
	If sd_lock='0' then
		PAL<='0';
		ntsc<='0';
		line_counter<="0000000001";
		hanc_counter<="000000000";
	
	else
	--latch input data and outputs on rising edge
	if rising_edge(clock) THEN
		x4<=x3;
		x3<=x2;
		x2<=x1;
		X1<=video_data_in ;
		
		video_data_out<=x4;--delay video by 4 pclks to line up properly with horizontal for vc_272
		if h_int='1'then
		hanc_data_out<=x1;
		end if;
		
		horizontal<=h_int_1;--h_blanking for pug
		h_switch<=h_int and h_int_4;--h_blanking for pug
		h_int_1<=h_int; --delayed hint
		h_int_2<=h_int_1; --delayed hint
		h_int_3<=h_int_2; --delayed hint
		h_int_4<=h_int_3; --delayed hint
		h_int_5<=h_int_4; --delayed hint
		h_int_6<=h_int_5; --delayed hint
		h_int_7<=h_int_6; --delayed hint
		h_int_8<=h_int_7; --delayed hint
			
		vertical<=v_int;
		field<=F_int;
		Video_line<=line_counter;
	end if;
	
	--process input data on falling edge
	if falling_edge(clock) THEN
		if h_int<='1' then
		hanc_counter<=hanc_counter+1;
		end if;	
	
	
		if(x4(9 DOWNTO 2) = "11111111" and x3(9 DOWNTO 2) = "00000000" and x2(9 DOWNTO 2) = "00000000") then
		v_int<=x1(7);--vertical space flag
		h_int<=x1(6);--horizontal space flag
		f_int<=x1(8);--field flag
		hanc_counter<="000000000";
		test1<='1';
		test2<='1';

--		elsif hanc_counter="100010100" then-- hanc width for PAL 
--			if PAL_lock='1' then
--			h_int<='0';
--			test2<='0';
--			end if;	
--		
--		elsif hanc_counter="100001011" then-- hanc width for ntsc 
--			if( NTSC_lock='1')then-- or (NTSC='0' and PAL='0'
--			h_int<='0';
--			test1<='0';
--			end if;
	
		end if;	--for 8 and 10 bit
	end if;
	
		
	if rising_edge(v_int) then
		if line_counter<"1000010010" then
		 line1N<=f_int;
		end if;
	end if;
	
	if falling_edge(F_int) then
		if line_counter>"1000010010" then
		 line1P<='1';
		end if;
	end if;
			
	if (line1N='1' or line1P='1') then
		line_counter<="0000000001";
		line1N<='0';
		line1P<='0';
	elsif rising_edge(h_int) then
		line_counter<=line_counter+1;
	end if;
	
	if rising_edge(field) then
			if line_counter = "0100111001" then --pal is equal 313 lines at F2
				PAL<='1';
			else
				PAL<='0';
			end if;
			
			if line_counter = "0100001010" then --ntsc is equal to266 lines at F2
				NTSC<='1';
			else
				NTSC<='0';
			end if;
	end if;
	
	end if;
	end process;
	pal_lock<=PAL and sd_lock;
	ntsc_lock<=NTSC and sd_lock;
	
	hanc_test<=hanc_counter;
	
END a;
