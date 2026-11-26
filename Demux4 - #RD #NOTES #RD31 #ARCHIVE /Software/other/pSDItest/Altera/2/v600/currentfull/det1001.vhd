LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY det1001 IS
		PORT(
		refclk			: in	STD_LOGIC;--avg 12286600
		pclk			: in	STD_LOGIC;--divided by 4 prescale
		out1			: out	STD_LOGIC;
		out2			: out	STD_LOGIC);
		
END det1001;

ARCHITECTURE a OF det1001 IS
signal counter1 : STD_LOGIC_VECTOR(23 DOWNTO 0);
signal counter2 : STD_LOGIC_VECTOR(23 DOWNTO 0);
signal gate : STD_LOGIC;
signal detect : STD_LOGIC;
signal detect_l : STD_LOGIC;
signal g_1 : STD_LOGIC;
signal g_2 : STD_LOGIC;
signal g_3 : STD_LOGIC;
signal g_4 : STD_LOGIC;

	
BEGIN
	
	process (refclk,pclk)
	begin
	if rising_edge(refclk) then
		--if (counter1="010111011011110101000100") then --  6143300
 		if (counter1="110011011111111001100000") then   -- 13500000
         
		counter1<="000000000000000000000000";
		gate<=not gate;
		else
		counter1<=counter1+1;
		end if;
	end if;
	
	
	if 	rising_edge(pclk) then
		
		if gate='0' then
		counter2<="000000000000000000000000";
		detect<='0';
		else
		counter2<=counter2+1;
		end if;
	
		if counter2="100011011000110011100111" then
			detect<='1';
		end if;
		
	end if;
	
	
	if g_4='1' then
		detect_l<='0';
	elsif rising_edge(detect) then
		detect_l<='1';
	end if;
	
	if detect='1' then
	g_1<='0';
	g_2<='0';
	g_3<='0';
	g_4<='0';
	
	elsif rising_edge(gate) then
	g_1<='1';
	g_2<=g_1;
	g_3<=g_2;
	g_4<=g_3;
	end if;
		
	end process;
		
		out2<=gate;
		out1<=detect_l;						
	
END a;	
