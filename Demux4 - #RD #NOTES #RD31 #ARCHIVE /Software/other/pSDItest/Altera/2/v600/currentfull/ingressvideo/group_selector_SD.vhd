LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY group_selector_SD IS
		PORT(
		sample_frame		: IN	STD_LOGIC;
		data21				: IN	STD_LOGIC;
		data22				: IN	STD_LOGIC;
		g1					: IN	STD_LOGIC;
		g2					: IN	STD_LOGIC;
		g3					: IN	STD_LOGIC;
		g4					: IN	STD_LOGIC;
--		swap1				: IN	STD_LOGIC;
--		swap2				: IN	STD_LOGIC;
--		gsel1_0				: IN	STD_LOGIC;
--		gsel1_1				: IN	STD_LOGIC;
--		gsel2_0				: IN	STD_LOGIC;
--		gsel2_1				: IN	STD_LOGIC;
		fifo_write0			: out	STD_LOGIC;
		fifo_write1			: out	STD_LOGIC;
		fifo_write2			: out	STD_LOGIC;
		fifo_write3			: out	STD_LOGIC;
		fifo_write4			: out	STD_LOGIC;
		fifo_write5			: out	STD_LOGIC;
		fifo_write6			: out	STD_LOGIC;
		fifo_write7			: out	STD_LOGIC;
		fifo_write8			: out	STD_LOGIC;
		fifo_write9			: out	STD_LOGIC;
		fifo_write10		: out	STD_LOGIC;
		fifo_write11		: out	STD_LOGIC;
		fifo_write12		: out	STD_LOGIC;
		fifo_write13		: out	STD_LOGIC;
		fifo_write14		: out	STD_LOGIC;
		fifo_write15		: out	STD_LOGIC);
--		group_select		: out STD_LOGIC_VECTOR(3 DOWNTO 0);
--		fifo_write			: out STD_LOGIC_VECTOR(7 DOWNTO 0));
END group_selector_SD;

ARCHITECTURE a OF group_selector_SD IS
	SIGNAL chan : STD_LOGIC_VECTOR(1 DOWNTO 0);

BEGIN
	process (sample_frame)
	BEGIN
	IF rising_edge(sample_frame) THEN
		chan(0)<=data21;
		chan(1)<=data22;
		end if;
end process;


fifo_write0 <=   not (chan(0)) and not (chan(1)) and sample_frame 
	and (g1) ;

fifo_write1 <= chan(0) and not (chan(1)) and sample_frame
 and (g1 );
fifo_write2 <= not (chan(0)) and chan(1) and sample_frame
 and (g1) ;
fifo_write3 <= chan(0) and chan(1) and sample_frame 
and (g1 );
				 
				 
				 
----------------------------------------------------------------			
				
	fifo_write4 <=   not (chan(0)) and not (chan(1)) and sample_frame 
	and (g2) ;

fifo_write5 <= chan(0) and not (chan(1)) and sample_frame
 and (g2 );
fifo_write6 <= not (chan(0)) and chan(1) and sample_frame
 and (g2) ;
fifo_write7 <= chan(0) and chan(1) and sample_frame 
and (g2	 );			
----------------------------------------------------------------------------
fifo_write8 <=   not (chan(0)) and not (chan(1)) and sample_frame 
	and (g3) ;

fifo_write9 <= chan(0) and not (chan(1)) and sample_frame
 and (g3 );
fifo_write10 <= not (chan(0)) and chan(1) and sample_frame
 and (g3) ;
fifo_write11 <= chan(0) and chan(1) and sample_frame 
and (g3 );
				 
				 
				 
----------------------------------------------------------------			
				
	fifo_write12 <=   not (chan(0)) and not (chan(1)) and sample_frame 
	and (g4) ;

fifo_write13 <= chan(0) and not (chan(1)) and sample_frame
 and (g4 );
fifo_write14 <= not (chan(0)) and chan(1) and sample_frame
 and (g4) ;
fifo_write15 <= chan(0) and chan(1) and sample_frame 
and (g4	 );			




END a;
