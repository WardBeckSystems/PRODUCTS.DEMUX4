LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;
ENTITY vpid352_remover IS
  
  PORT(
    clock	       : IN	STD_LOGIC;
    y_data_in	    : IN	STD_LOGIC_VECTOR(9 DOWNTO 0);
    c_data_in	    : IN	STD_LOGIC_VECTOR(9 DOWNTO 0);
    
    reset	       : IN	STD_LOGIC;
	 
    y_data_out	    : buffer	STD_LOGIC_VECTOR(9 DOWNTO 0);
    c_data_out	    : buffer	STD_LOGIC_VECTOR(9 DOWNTO 0);
    
    
    y_vpid_det	       : out	STD_LOGIC;
    c_vpid_det	       : out	STD_LOGIC;	
    
	 test3	       : out	STD_LOGIC
    );
END vpid352_remover;
--
ARCHITECTURE a OF vpid352_remover IS
	
	SIGNAL y_adf1 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL y_adf2 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL y_adf3 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL y_did : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL y_sdid : STD_LOGIC_VECTOR(9 DOWNTO 0);

	SIGNAL c_adf1 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL c_adf2 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL c_adf3 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL c_did : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL c_sdid : STD_LOGIC_VECTOR(9 DOWNTO 0);

	SIGNAL cbyte_counter : STD_LOGIC_VECTOR (3 DOWNTO 0);
	SIGNAL ybyte_counter : STD_LOGIC_VECTOR (3 DOWNTO 0);
	
	
	constant ADF1		:STD_LOGIC_VECTOR(9 DOWNTO 0):="0000000000"; --H000 ADF1
	constant ADF2		:STD_LOGIC_VECTOR(9 DOWNTO 0):="1111111111";	--H3FF ADF2
	constant ADF3		:STD_LOGIC_VECTOR(9 DOWNTO 0):="1111111111"; --H3FF ADF3
	constant DID		:STD_LOGIC_VECTOR(7 DOWNTO 0):="01000001"; --H041 VPID DID
	constant SDID		:STD_LOGIC_VECTOR(7 DOWNTO 0):="00000001"; --H001 VPID SDID
	constant CBLANK	:STD_LOGIC_VECTOR(9 DOWNTO 0):="1000000000"; -- h200
	constant YBLANK	:STD_LOGIC_VECTOR(9 DOWNTO 0):="0001000000"; -- h040
	
	constant INIT_COUNT	:STD_LOGIC_VECTOR(3 DOWNTO 0):="1010"; -- # OF words for (VPID352 data - 1)
	
	
	
	
	BEGIN
	process (clock, reset)
	BEGIN
	--If (hd_lock='0' or reset='0')then
			--line_counter<="00000000001";
	--else
	--latch outputs on rising edge
		if (reset = '0') then
			cbyte_counter <="0000";
			ybyte_counter <="0000";
			
			y_adf1<="0001000000";
			y_adf2<="0001000000";
			y_adf3<="0001000000";
			y_did<="0001000000";
			y_sdid<="0001000000";
			y_vpid_det <='0';
			
			c_adf1<="1000000000";
			c_adf2<="1000000000";
			c_adf3<="1000000000";
			c_did<="1000000000";
			c_sdid<="1000000000";
			c_vpid_det <='0';
			
			y_data_out <= y_adf1;
			c_data_out <= c_adf1;
		
		
		elsif rising_edge(clock) THEN 
			
			y_adf1<=y_adf2;
			y_adf2<=y_adf3;
			y_adf3<=y_did;
			y_did<=y_sdid ;
			y_sdid<=y_data_in;
			
			if ((y_adf1 = ADF1) and (y_adf2 = ADF2) and (y_adf3 = ADF3) and (y_did(7 downto 0) = DID)) then 
				y_data_out<= YBLANK;
				y_vpid_det <= '1';
				ybyte_counter <= INIT_COUNT;
			elsif (ybyte_counter = "0000") then
				y_data_out <= y_adf1;
				y_vpid_det <= '0';
			else
				y_data_out <= YBLANK;
				ybyte_counter <= ybyte_counter - 1;
			end if;		
		 
			c_adf1<=c_adf2;
			c_adf2<=c_adf3;
			c_adf3<=c_did;
			c_did<=c_sdid ;
			c_sdid<=c_data_in;
			
			if ((c_adf1 = ADF1) and (c_adf2 = ADF2) and (c_adf3 = ADF3) and (c_did(7 downto 0) = DID)) then 
				c_data_out <= CBLANK;
				c_vpid_det <= '1';
				cbyte_counter <= INIT_COUNT;
			elsif (cbyte_counter = "0000") then
				c_data_out <= c_adf1;	
				c_vpid_det <= '0';
			else
				c_data_out <= CBLANK;
				cbyte_counter <= cbyte_counter - 1;
			end if;		
		end if; 
		
end process;

END a;
