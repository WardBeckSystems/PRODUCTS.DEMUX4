LIBRARY ieee  ; 
USE ieee.std_logic_1164.all  ; 
USE ieee.std_logic_unsigned.all  ; 
ENTITY vpid352_remover_tb  IS 
END ; 
 
ARCHITECTURE vpid352_remover_tb_arch OF vpid352_remover_tb IS
  SIGNAL y_data_in   :  std_logic_vector (9 downto 0)  ; 
  SIGNAL clock   :  std_logic  ; 
  SIGNAL c_vpid_det   :  std_logic  ; 
  SIGNAL y_data_out   :  std_logic_vector (9 downto 0)  ; 
  SIGNAL c_data_in   :  std_logic_vector (9 downto 0)  ; 
  SIGNAL test3   :  std_logic  ; 
  SIGNAL y_vpid_det   :  std_logic  ; 
  SIGNAL c_data_out   :  std_logic_vector (9 downto 0)  ; 
  SIGNAL reset   :  std_logic  ; 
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

  tb: PROCESS
  BEGIN
    
    wait for 100 ns;
    
    signal clock: BIT := '0';
    clock <= not clock after 3 ns;
   
    
    wait;

END ; 

