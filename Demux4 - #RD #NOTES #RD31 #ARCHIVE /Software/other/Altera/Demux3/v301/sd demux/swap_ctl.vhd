LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
--USE ieee.std_logic_unsigned.all;

ENTITY swap_ctl IS
		PORT(
		in0				: IN	STD_LOGIC;
		in1				: IN	STD_LOGIC;
		swap			: IN	STD_LOGIC;
		in1_off			: IN	STD_LOGIC;
		in2_off			: IN	STD_LOGIC;
		out0			: out	STD_LOGIC;
		out1			: out	STD_LOGIC);
		
		
END swap_ctl;

ARCHITECTURE a OF swap_ctl IS
	--SIGNAL counter : STD_LOGIC_VECTOR(7 DOWNTO 0);

BEGIN

out0 <= (in0 and not swap and not in1_off) or (in1 and swap and not in2_off);
out1 <= (in0 and  swap and not in1_off) or (in1 and not swap and not in2_off);

END a;
