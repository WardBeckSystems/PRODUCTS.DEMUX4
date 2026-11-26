LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;

--pwm_template0,generate 64 '0' shift pulses for output data followed by 8 periods of zero.
--pwm_template1,generate 64 '1' shift pulses for output data followed by 8 periods of zero.
--use pos edge to modulate data and neg edge to shift data out.
--generate 2 bit counter for data send select on 'shift_in_out64'.
 
ENTITY pwm_control IS
		PORT(
		sel0						: out	STD_LOGIC;
		sel1						: out	STD_LOGIC;
		mclk						: in	STD_LOGIC;
		--pwm_template0				: in	STD_LOGIC;--
		--pwm_template1				: in	STD_LOGIC;--
		output_clock0				: out	STD_LOGIC;
		output_clock1				: out	STD_LOGIC;
		output_strobe				: out	STD_LOGIC);
		
END pwm_control;

ARCHITECTURE a OF pwm_control IS
		
		signal pulse_counter  : STD_LOGIC_VECTOR(6 DOWNTO 0);
		signal sel_counter  : STD_LOGIC_VECTOR(1 DOWNTO 0);
		signal counter  : STD_LOGIC_VECTOR(1 DOWNTO 0);--template counter
		signal	pwm_template0				: STD_LOGIC	;--
		signal	pwm_template1				: STD_LOGIC	;--
		
	begin
		
	process (pwm_template1)
		BEGIN
		if falling_edge(pwm_template1) THEN
				if pulse_counter<"1001000"  THEN
					pulse_counter<=pulse_counter+1;
					else 
					pulse_counter<="0000000";
					sel_counter<=sel_counter+1;
					end if;
	
		end if;		
	
		--output_clock this is template up to 64
		--output_strobe high from 65-68
		--sel0 updates at zero
		--sel1
		
		
		case pulse_counter is
	
		
		when  "1000000" => output_clock0<='0';-- outputs 64 to 72 are zero for frame detection
							output_clock1<='0';
							output_strobe<='0';	
			
		when  "1000001" => output_clock0<='0';
							output_clock1<='0';		
							output_strobe<='0';	
		
		when "1000010" => output_clock0<='0';
							output_clock1<='0';		
							output_strobe<='1';
									
		when  "1000011" => output_clock0<='0';
							output_clock1<='0';		
						output_strobe<='0';	
									
		when  "1000100" => output_clock0<='0';
							output_clock1<='0';		
						output_strobe<='0';	
						
		when  "1000101" => output_clock0<='0';
							output_clock1<='0';		
						output_strobe<='0';	
											
		when "1000110" => output_clock0<='0';
							output_clock1<='0';		
							output_strobe<='0';
									
		when "1000111" => output_clock0<='0';
							output_clock1<='0';		
							output_strobe<='0';							
									
		when "1001000" => output_clock0<='0';
							output_clock1<='0';		
							output_strobe<='0';	
								
							
																		
		when others => output_clock0<=pwm_template0;
							output_clock1<=pwm_template1;		
						output_strobe<='0';
		end case;
	
			
	end process;
	
	sel0<=sel_counter(0);
	sel1<=sel_counter(1);
	
	process (mclk)
		BEGIN
		if rising_edge(mclk) THEN
					counter<=counter+1;
		end if;	
		
		--if rising_edge(mclk) THEN	
			case counter is
				when "00" => pwm_template0<='1';
							pwm_template1<='1';
				when "01" => pwm_template0<='0';
							pwm_template1<='1';
				when "10" => pwm_template0<='0';
							pwm_template1<='1';
				when "11" => pwm_template0<='0';
							pwm_template1<='0';
											
				when others => pwm_template0<='0';
								pwm_template1<='0';
			end case;
			
			
			--end if; 
	end process;
	
END a;

