LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

--atmel shifts 10 x 32 bit words through fpga to sharc
--first 6 pass through to sharc, second 4 are picked up in fpga
--sharc outputs data back to atmel, last word is available in fpga

ENTITY cntrl_tdm_if IS
		PORT(
		fsin			: in	STD_LOGIC;--from atmel
		sclkin			: in	STD_LOGIC;--from atmel
		datain			: in	STD_LOGIC;--from atmel
		
			
		fsout		: out	STD_LOGIC;--to sharc
		sclkout		: out	STD_LOGIC;--to sharc
		dataout		: out	STD_LOGIC;--to sharc
		test		: out	STD_LOGIC;
		
		datain2			: in	STD_LOGIC;--from sharc
		dataout2		: out	STD_LOGIC;--to atmel from sharc
		
		p1		: in	STD_LOGIC_vector(31 downto 0);
		p2		: in	STD_LOGIC_vector(31 downto 0);
		p3		: in	STD_LOGIC_vector(31 downto 0);
		p4		: in	STD_LOGIC_vector(31 downto 0);
		J1		: out	STD_LOGIC_vector(31 downto 0));
		
		
END cntrl_tdm_if;

ARCHITECTURE a OF cntrl_tdm_if IS

		SIGNAL counter 			: STD_LOGIC_VECTOR(8 DOWNTO 0);
		SIGNAL shifter 			: STD_LOGIC_VECTOR(127 DOWNTO 0);
		SIGNAL shifter_data		: STD_LOGIC;
		SIGNAL output_latch		: STD_LOGIC_VECTOR(31 DOWNTO 0);
		
BEGIN
	
	process (fsin,sclkin)--create output fsynch, fsout needs one pos edge of clock while high
		BEGIN
		if fsin='1' then
		fsout<='1';
		elsif falling_edge(sclkin)then
		fsout<='0';
		end if;

	--bit counter and shifter
		if fsin='1' then
		counter<="000000000";
		
		--latch data
			shifter(127 downto 96)<=p1(31 downto 0);
			shifter(95 downto 64)<=p2(31 downto 0);
			shifter(63 downto 32)<=p3(31 downto 0);
			shifter(31 downto 0)<=p4(31 downto 0);
			
		j1<=output_latch(31 downto 0);
			
		elsif falling_edge(sclkin)then
				counter<=counter+1;
				if counter>="010111111" then 
				shifter_data<=shifter(127);
				shifter(127 downto 1)<=shifter(126 downto 0);
				end if;	
				output_latch(0)<=datain2;
				output_latch(31 downto 1)<=	output_latch(30 downto 0);				
		end if;

			
		if counter<"011000000" then 
			dataout<=datain;
			test<='1';
		else
			dataout<=shifter_data;
			test<='0';
		end if;						
	end process;
	
	
	sclkout<=sclkin;			
	dataout2<=datain2;
	
END a;	