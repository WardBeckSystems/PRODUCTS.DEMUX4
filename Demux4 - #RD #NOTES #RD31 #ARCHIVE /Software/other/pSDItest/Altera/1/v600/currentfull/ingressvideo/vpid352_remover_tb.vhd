LIBRARY ieee  ; 
USE ieee.std_logic_1164.all  ; 
USE ieee.std_logic_unsigned.all  ; 
ENTITY vpid352_remover_tb  IS 
END ; 
 
ARCHITECTURE vpid352_remover_tb_arch OF vpid352_remover_tb IS
   COMPONENT vpid352_remover  
    PORT ( 
      y_data_in  : in std_logic_vector (9 downto 0) ; 
      clock  : in std_logic ; 
      c_vpid_det  : out std_logic ; 
      y_data_out  : buffer std_logic_vector (9 downto 0) ; 
      c_data_in  : in std_logic_vector (9 downto 0) ; 
      test3  : out std_logic ; 
      y_vpid_det  : out std_logic ; 
      c_data_out  : buffer std_logic_vector (9 downto 0) ; 
      reset  : in std_logic ); 
  END COMPONENT ; 
  
  SIGNAL y_data_in   :  std_logic_vector (9 downto 0)  ; 
  SIGNAL clock   :  std_logic := '0'  ; 
  SIGNAL c_vpid_det   :  std_logic  ; 
  SIGNAL y_data_out   :  std_logic_vector (9 downto 0)  ; 
  SIGNAL c_data_in   :  std_logic_vector (9 downto 0)  ; 
  SIGNAL test3   :  std_logic  ; 
  SIGNAL y_vpid_det   :  std_logic  ; 
  SIGNAL c_data_out   :  std_logic_vector (9 downto 0)  ; 
  SIGNAL reset   :  std_logic  ; 
  
BEGIN
  DUT  : vpid352_remover  
    PORT MAP ( 
      y_data_in   => y_data_in  ,
      clock   => clock  ,
      c_vpid_det   => c_vpid_det  ,
      y_data_out   => y_data_out  ,
      c_data_in   => c_data_in  ,
      test3   => test3  ,
      y_vpid_det   => y_vpid_det  ,
      c_data_out   => c_data_out  ,
      reset   => reset   ) ; 

  clock_gen: PROCESS
  BEGIN
    
    wait for 3 ns; 
    clock <= not clock;
   
  END PROCESS clock_gen;
  
  reset_gen: PROCESS
  BEGIN
    
    reset <= '0';
    wait for 3 ns;
    wait for 6 ns;
    wait for 6 ns;
    reset <= '1';
    wait; 
    
  END PROCESS reset_gen;
  
  
  y_data_in_gen: PROCESS
  BEGIN
    
    wait for 3 ns; 
    y_data_in <= "0000000000"; --ADF1
    wait for 6 ns; 
    y_data_in <= "1111111111"; --ADF2
    wait for 6 ns; 
    y_data_in <= "1111111111"; --ADF3
    wait for 6 ns; 
    y_data_in <= "1001000001"; --DID
    wait for 6 ns; 
    y_data_in <= "0100000001"; --SDID
    wait for 6 ns;
    y_data_in <= "0000011111"; --DC
    wait for 6 ns; 
    y_data_in <= "0000011111"; --word1
    wait for 6 ns; 
    y_data_in <= "0000011111"; --word2
    wait for 6 ns; 
    y_data_in <= "0000011111"; --word3
    wait for 6 ns;
    y_data_in <= "0000011111"; --word4
    wait for 6 ns; 
    y_data_in <= "0000011111"; --cs
    
    
    wait for 6 ns;
    y_data_in <= "0000000001";  --1
    wait for 6 ns; 
    y_data_in <= "0000000010";  --2
    wait for 6 ns; 
    y_data_in <= "0000000011";  --3
    wait for 6 ns; 
    y_data_in <= "0000000100";  --4
    wait for 6 ns;
    y_data_in <= "0000000101";  --5
    wait for 6 ns; 
    y_data_in <= "0000000111";  --6
    wait for 6 ns; 
    y_data_in <= "0000001000";  --7
    wait for 6 ns; 
    y_data_in <= "0000001001";  --8
    wait for 6 ns; 
    y_data_in <= "0000001010";  --9
    wait for 6 ns; 
    y_data_in <= "0000001011";  --10
    
    wait for 3 ns;
   
  END PROCESS y_data_in_gen;
  
  
END vpid352_remover_tb_arch; 

