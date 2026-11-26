LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY shift_in IS
		PORT(
		data_in				: IN	STD_LOGIC;
		clock				: in	STD_LOGIC;
		strobe				: in	STD_LOGIC;
		q0					: out	STD_LOGIC;
		q1					: out	STD_LOGIC;
		q2					: out	STD_LOGIC;
		q3					: out	STD_LOGIC;
		q4					: out	STD_LOGIC;
		q5					: out	STD_LOGIC;
		q6					: out	STD_LOGIC;
		q7					: out	STD_LOGIC;
		q8					: out	STD_LOGIC;
		q9					: out	STD_LOGIC;
		q10					: out	STD_LOGIC;
		q11					: out	STD_LOGIC;
		q12					: out	STD_LOGIC;
		q13					: out	STD_LOGIC;
		q14					: out	STD_LOGIC;
		q15					: out	STD_LOGIC;
		shift_out			: out	STD_LOGIC);
END shift_in;

ARCHITECTURE a OF shift_in IS
	--SIGNAL counter : STD_LOGIC_VECTOR(3 DOWNTO 0);
	SIGNAL data : STD_LOGIC_VECTOR(15 DOWNTO 0);
begin
process (clock,strobe)
	BEGIN
	IF strobe='1'  THEN
			--counter<="0000";
			q0<=data(0);
			q1<=data(1);
			q2<=data(2);
			q3<=data(3);
			q4<=data(4);
			q5<=data(5);
			q6<=data(6);
			q7<=data(7);
			q8<=data(8);
			q9<=data(9);
			q10<=data(10);
			q11<=data(11);
			q12<=data(12);
			q13<=data(13);
			q14<=data(14);
			q15<=data(15);
			
	elsIF rising_edge(clock)  THEN
						
			data(0)<=data_in;
			data(15 downto 1)<=data(14 downto 0);	
							
			
			
			end if;
	end process;
	shift_out<=data(15);
END a;