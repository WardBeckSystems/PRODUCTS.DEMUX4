LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;
--sift out 48 bits, 40 external status inputs and 8 for ID'A1.000'
ENTITY shifter_out_48bit IS
		PORT(
		shift_data			: in STD_LOGIC_VECTOR(39 DOWNTO 0);
		audio_data_out		: out	STD_LOGIC;
		strobe			  	: in STD_LOGIC;
		SCLK				: in	STD_LOGIC);
		
END shifter_out_48bit;

ARCHITECTURE a OF shifter_out_48bit IS
		--signal shifter  : STD_LOGIC_VECTOR(47 DOWNTO 0);
		signal shift_count  : STD_LOGIC_VECTOR(5 DOWNTO 0);
		
		begin
		
	process (SCLK,strobe)
		BEGIN
		if strobe='1' then
			shift_count<="000000";
		elsif rising_edge(SCLK) THEN
			shift_count<=shift_count+1;
			case shift_count is
				when "000000" => audio_data_out<=shift_data(0);
				when "000001" => audio_data_out<=shift_data(1);
				when "000010" => audio_data_out<=shift_data(2);
				when "000011" => audio_data_out<=shift_data(3);
				when "000100" => audio_data_out<=shift_data(4);
				when "000101" => audio_data_out<=shift_data(5);
				when "000110" => audio_data_out<=shift_data(6);
				when "000111" => audio_data_out<=shift_data(7);
				
				when "001000" => audio_data_out<=shift_data(8);
				when "001001" => audio_data_out<=shift_data(9);
				when "001010" => audio_data_out<=shift_data(10);
				when "001011" => audio_data_out<=shift_data(11);
				when "001100" => audio_data_out<=shift_data(12);
				when "001101" => audio_data_out<=shift_data(13);
				when "001110" => audio_data_out<=shift_data(14);
				when "001111" => audio_data_out<=shift_data(15);
				
				when "010000" => audio_data_out<=shift_data(16);
				when "010001" => audio_data_out<=shift_data(17);
				when "010010" => audio_data_out<=shift_data(18);
				when "010011" => audio_data_out<=shift_data(19);
				when "010100" => audio_data_out<=shift_data(20);
				when "010101" => audio_data_out<=shift_data(21);
				when "010110" => audio_data_out<=shift_data(22);
				when "010111" => audio_data_out<=shift_data(23);
				
				when "011000" => audio_data_out<=shift_data(24);
				when "011001" => audio_data_out<=shift_data(25);
				when "011010" => audio_data_out<=shift_data(26);
				when "011011" => audio_data_out<=shift_data(27);
				when "011100" => audio_data_out<=shift_data(28);
				when "011101" => audio_data_out<=shift_data(29);
				when "011110" => audio_data_out<=shift_data(30);
				when "011111" => audio_data_out<=shift_data(31);
				
				when "100000" => audio_data_out<=shift_data(32);
				when "100001" => audio_data_out<=shift_data(33);
				when "100010" => audio_data_out<=shift_data(34);
				when "100011" => audio_data_out<=shift_data(35);
				when "100100" => audio_data_out<=shift_data(36);
				when "100101" => audio_data_out<=shift_data(37);
				when "100110" => audio_data_out<=shift_data(38);
				when "100111" => audio_data_out<=shift_data(39);
				
				when "101000" => audio_data_out<='1';
				when "101001" => audio_data_out<='0';
				when "101010" =>audio_data_out<='1';
				when "101011" => audio_data_out<='0';
				when "101100" => audio_data_out<='1';
				when "101101" => audio_data_out<='0';
				when "101110" => audio_data_out<='0';
				when "101111" => audio_data_out<='0';
							
				when others => audio_data_out<='0';
			end case;
			
			
			end if; 
	end process;
END a;
