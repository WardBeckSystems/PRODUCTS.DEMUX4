LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

ENTITY quad_aes_Generator IS
		PORT(
		FS256X				: IN	STD_LOGIC;
		SCLK				: out	STD_LOGIC;
		FSYNCH				: out	STD_LOGIC;
		pre_x				: out	STD_LOGIC;
		pre_y				: out	STD_LOGIC;
		pre_z				: out	STD_LOGIC);
		
END quad_aes_Generator;

ARCHITECTURE a OF quad_aes_Generator IS
	SIGNAL counter : STD_LOGIC_VECTOR(15 DOWNTO 0);

BEGIN
	process (FS256X)
	BEGIN
	IF rising_edge(FS256X) THEN
	counter<=counter+1;
	
			case counter is
				when "0000000010000000" => pre_z<='1';--z
				when "0000000010000001" => pre_z<='1';
				when "0000000010000010" => pre_z<='1';
				when "0000000010000011" => pre_z<='0';
				when "0000000010000100" => pre_z<='1';
				when "0000000010000101" => pre_z<='0';
				when "0000000010000110" => pre_z<='0';
				when "0000000010000111" => pre_z<='0';
				when others => pre_z<='0';
			end case;

			case counter(7 downto 0) is
				when "10000000" => pre_x<='1';--x
				when "10000001" => pre_x<='1';
				when "10000010" => pre_x<='1';
				when "10000011" => pre_x<='0';
				when "10000100" => pre_x<='0';
				when "10000101" => pre_x<='0';
				when "10000110" => pre_x<='1';
				when "10000111" => pre_x<='0';
					
				when others => pre_x<='0';
			end case;
			
			case counter(7 downto 0) is			
				when "00000000" => pre_z<='1';--y
				when "00000001" => pre_z<='1';
				when "00000010" => pre_z<='1';
				when "00000011" => pre_z<='0';
				when "00000100" => pre_z<='0';
				when "00000101" => pre_z<='1';
				when "00000110" => pre_z<='0';
				when "00000111" => pre_z<='0';
			
				when others => pre_z<='0';
				end case;
		if counter(7)='1' then
		FSYNCH<='1';
		else
		FSYNCH<='0';
		end if;
		
		if counter(1)='1' then
		SCLK<='1';
		else
		SCLK<='0';
		end if;
		
	end if;
	end process;
	
END a;
