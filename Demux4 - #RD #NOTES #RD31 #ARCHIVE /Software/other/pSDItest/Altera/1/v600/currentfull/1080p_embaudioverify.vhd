LIBRARY ieee;
USE ieee.std_logic_1164.ALL;
USE ieee.std_logic_unsigned.all;
ENTITY p1080_embaudioverify IS
  
  PORT(
    reset	       : IN	STD_LOGIC;
    clock	       : IN	STD_LOGIC;
    y_data_in	    : IN	STD_LOGIC_VECTOR(9 DOWNTO 0);
    c_data_in	    : IN	STD_LOGIC_VECTOR(9 DOWNTO 0);
    y_data_out	   : OUT	STD_LOGIC_VECTOR(9 DOWNTO 0);
    c_data_out    : OUT	STD_LOGIC_VECTOR(9 DOWNTO 0);
 
    
    ext_linenum   : IN	STD_LOGIC_VECTOR(10 DOWNTO 0); -- ext_linenum needs to reach this core one clock before embedded EAV Ln1 to do a proper comparison between line counts
    ok_ext_linenum : out STD_LOGIC;  -- 1 ok, 0 error
    ext_linenum_out: out STD_LOGIC_VECTOR (10 DOWNTO 0);
    emb_linenum    : out STD_LOGIC_VECTOR(10 DOWNTO 0);
    ok_emb_linenum : out STD_LOGIC;  -- 1 ok, 0 error
    
    ok_60_audsamplecount  : out STD_LOGIC; --1ok, 0error
    group1_count  : OUT STD_LOGIC_VECTOR (11 DOWNTO 0); --audio sample count / 1frame video
    group2_count  : OUT STD_LOGIC_VECTOR (11 DOWNTO 0); 
    group3_count  : OUT STD_LOGIC_VECTOR (11 DOWNTO 0);
    group4_count  : OUT STD_LOGIC_VECTOR (11 DOWNTO 0);
    line1         : OUT STD_LOGIC; -- line 1 indicator
    eo5th         : OUT STD_LOGIC; -- end of 5th frame flag
    
    group1_5fr_count  : OUT STD_LOGIC_VECTOR (13 DOWNTO 0); --audio sample count /5frame video
    group2_5fr_count  : OUT STD_LOGIC_VECTOR (13 DOWNTO 0);
    group3_5fr_count  : OUT STD_LOGIC_VECTOR (13 DOWNTO 0);
    group4_5fr_count  : OUT STD_LOGIC_VECTOR (13 DOWNTO 0);
    
    group1_fr1_count  : OUT STD_LOGIC_VECTOR (11 DOWNTO 0);
    group1_fr2_count  : OUT STD_LOGIC_VECTOR (11 DOWNTO 0);
    group1_fr3_count  : OUT STD_LOGIC_VECTOR (11 DOWNTO 0);
    group1_fr4_count  : OUT STD_LOGIC_VECTOR (11 DOWNTO 0);
    group1_fr5_count  : OUT STD_LOGIC_VECTOR (11 DOWNTO 0);
    
    group2_fr1_count  : OUT STD_LOGIC_VECTOR (11 DOWNTO 0);
    group2_fr2_count  : OUT STD_LOGIC_VECTOR (11 DOWNTO 0);
    group2_fr3_count  : OUT STD_LOGIC_VECTOR (11 DOWNTO 0);
    group2_fr4_count  : OUT STD_LOGIC_VECTOR (11 DOWNTO 0);
    group2_fr5_count  : OUT STD_LOGIC_VECTOR (11 DOWNTO 0);
    
    group3_fr1_count  : OUT STD_LOGIC_VECTOR (11 DOWNTO 0);
    group3_fr2_count  : OUT STD_LOGIC_VECTOR (11 DOWNTO 0);
    group3_fr3_count  : OUT STD_LOGIC_VECTOR (11 DOWNTO 0);
    group3_fr4_count  : OUT STD_LOGIC_VECTOR (11 DOWNTO 0);
    group3_fr5_count  : OUT STD_LOGIC_VECTOR (11 DOWNTO 0);
    
    group4_fr1_count  : OUT STD_LOGIC_VECTOR (11 DOWNTO 0);
    group4_fr2_count  : OUT STD_LOGIC_VECTOR (11 DOWNTO 0);
    group4_fr3_count  : OUT STD_LOGIC_VECTOR (11 DOWNTO 0);
    group4_fr4_count  : OUT STD_LOGIC_VECTOR (11 DOWNTO 0);
    group4_fr5_count  : OUT STD_LOGIC_VECTOR (11 DOWNTO 0)
    
    );
    
END p1080_embaudioverify;
--
ARCHITECTURE a OF p1080_embaudioverify IS
	
	-- EAV data bytes
	SIGNAL y1 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL y2 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL y3 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL y4 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL ya : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL yb : STD_LOGIC_VECTOR(9 DOWNTO 0);
	
	
	SIGNAL c1 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL c2 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL c3 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL c4 : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL ca : STD_LOGIC_VECTOR(9 DOWNTO 0);
	SIGNAL cb : STD_LOGIC_VECTOR(9 DOWNTO 0);
	
	
	-- ancillary data bytes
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
	
	-- counters
	SIGNAL counter_emblinenum : STD_LOGIC_VECTOR(10 DOWNTO 0):= "00000000010"; --init to 2
	SIGNAL current_emblinenum : STD_LOGIC_VECTOR(10 DOWNTO 0);
	SIGNAL group1_counter : STD_LOGIC_VECTOR(11 DOWNTO 0);
	SIGNAL group2_counter : STD_LOGIC_VECTOR(11 DOWNTO 0);
	SIGNAL group3_counter : STD_LOGIC_VECTOR(11 DOWNTO 0);
	SIGNAL group4_counter : STD_LOGIC_VECTOR(11 DOWNTO 0);
	
	SIGNAL fiveframe_counter : STD_LOGIC_VECTOR (2 DOWNTO 0):="000"; -- counts up to 5 video frames
	
	SIGNAL group1_5fr_counter  : STD_LOGIC_VECTOR (13 DOWNTO 0); -- audio samples / 5video frame counters
	SIGNAL group2_5fr_counter  : STD_LOGIC_VECTOR (13 DOWNTO 0);
  SIGNAL group3_5fr_counter  : STD_LOGIC_VECTOR (13 DOWNTO 0);
  SIGNAL group4_5fr_counter  : STD_LOGIC_VECTOR (13 DOWNTO 0);
	
	SIGNAL det_line1first  : STD_LOGIC;
	
	SIGNAL group1_fr1_counter  : STD_LOGIC_VECTOR (11 DOWNTO 0);
  SIGNAL group1_fr2_counter  : STD_LOGIC_VECTOR (11 DOWNTO 0);
  SIGNAL group1_fr3_counter  : STD_LOGIC_VECTOR (11 DOWNTO 0);
  SIGNAL group1_fr4_counter  : STD_LOGIC_VECTOR (11 DOWNTO 0);
  SIGNAL group1_fr5_counter  : STD_LOGIC_VECTOR (11 DOWNTO 0);
	
	--flags
	SIGNAL hanc_flag     : STD_LOGIC;
	
	-- constants
	constant ADF1		:STD_LOGIC_VECTOR(9 DOWNTO 0):="0000000000"; --H000 ADF1
	constant ADF2		:STD_LOGIC_VECTOR(9 DOWNTO 0):="1111111111";	--H3FF ADF2
	constant ADF3		:STD_LOGIC_VECTOR(9 DOWNTO 0):="1111111111"; --H3FF ADF3
	constant GROUP1_DID		:STD_LOGIC_VECTOR(9 DOWNTO 0):="1011100111"; --GROUP 1 AUDIO DID
	constant GROUP2_DID		:STD_LOGIC_VECTOR(9 DOWNTO 0):="0111100110"; --G 2 AUDIO DID
	constant GROUP3_DID		:STD_LOGIC_VECTOR(9 DOWNTO 0):="0111100101"; --G 3 AUDIO DID
	constant GROUP4_DID		:STD_LOGIC_VECTOR(9 DOWNTO 0):="1011100100"; --G 4 AUDIO DID
	
	constant CBLANK	:STD_LOGIC_VECTOR(9 DOWNTO 0):="1000000000"; -- h200
	constant YBLANK	:STD_LOGIC_VECTOR(9 DOWNTO 0):="0001000000"; -- h040
	
	BEGIN
	process (clock)
	BEGIN
	
		if reset = '0' then
		  counter_emblinenum <= "00000000010"; --init to 2
	    line1 <= '0';
	    fiveframe_counter <= "000";
	    
	    c_data_out <= CBLANK; -- output c data
			c4<= CBLANK;
			c3<= CBLANK;
			c2<= CBLANK;
			c1<= CBLANK;
			ca<= CBLANK;			
			cb<= CBLANK;	
	    
	    y_data_out <= YBLANK; -- output y data
			y4<= YBLANK;
			y3<= YBLANK;
			y2<= YBLANK;
			y1<= YBLANK;
			ya<= YBLANK;			
			yb<= YBLANK;
	    
		
		elsif rising_edge(clock) THEN 
			
			-- buffer C data
			c_data_out <= c4; -- output c data
			c4<=c3;
			c3<=c2;
			c2<=c1;
			c1<=ca;
			ca<=cb;			
			cb<=c_data_in;	
			
			-- buffer Y data
			y_data_out <= y4; -- output y data
			y4<=y3;
			y3<=y2;
			y2<=y1;
			y1<=ya;
			ya<=yb;			
			yb<=y_data_in;	
			
			--ok_ext_linenum <= '1'; -- goes back to high every clock cycle
			line1 <= '0';  -- line1 flag set low after every rising clock edge.  high for only one clock pulse.
			eo5th <= '0'; -- end of 5th frame output flag set low after 1 pclk.
			ext_linenum_out <= ext_linenum;
			
			-- EAV detected
		 	if (c4(9 DOWNTO 2) = "11111111" and c3(9 DOWNTO 2) = "00000000" and c2(9 DOWNTO 2) = "00000000") then
			   -- check for HANC space
			   if (c1(6) = '1') then   
			       
			       hanc_flag <= '1'; -- indicate HANC space
			       
			       -- output line number data embedded into EAV
			       emb_linenum(10 downto 0) <= cb(5 downto 2) & ca(8 downto 2);
			       
			       -- compare external line number input to embedded line number
			       if (ext_linenum = (cb(5 downto 2) & ca(8 downto 2))) then
			           -- set output flag high when they match
			           ok_ext_linenum <= '1';
			       else
			           ok_ext_linenum <= '0';
			       end if;
			       
			       -- line 1 detected
			       if ((cb(5 downto 2) & ca(8 downto 2)) = "00000000001") then
			           
			           -- count audio samples for 5 frames of video       
			           -- first frame
			           if fiveframe_counter = "000" then
			              group1_5fr_count <= group1_5fr_counter; -- output sum of audio sample count for 5 frames of video
			              group2_5fr_count <= group2_5fr_counter;
			              group3_5fr_count <= group3_5fr_counter;
			              group4_5fr_count <= group4_5fr_counter;
			           
			              fiveframe_counter <= fiveframe_counter + '1';
			             
			              group1_5fr_counter <= "00000000000000";
			              group2_5fr_counter <= "00000000000000";
			              group3_5fr_counter <= "00000000000000";
			              group4_5fr_counter <= "00000000000000";
			              
			              
			              group1_fr5_count <= group1_counter; -- buffer 5th frame count for 5 frames.  remembers count for all 5 individual frames.
			              group2_fr5_count <= group2_counter;
			              group3_fr5_count <= group3_counter;
			              group4_fr5_count <= group4_counter;
			       
			              
			              eo5th <= '1'; -- 1 indicates that end of 5th frame has occured.
			           
			           -- 2nd frame
			           elsif fiveframe_counter = "001" then
			              fiveframe_counter <= fiveframe_counter + '1';
			              group1_fr1_count <= group1_counter; -- buffer 2nd frame count
			              group2_fr1_count <= group2_counter;
			              group3_fr1_count <= group3_counter;
			              group4_fr1_count <= group4_counter;
			           
			           --3rd frame
			           elsif fiveframe_counter = "010" then
			              fiveframe_counter <= fiveframe_counter + '1';
			              group1_fr2_count <= group1_counter; 
			              group2_fr2_count <= group2_counter;
			              group3_fr2_count <= group3_counter;
			              group4_fr2_count <= group4_counter;   
			           
			           --4th frame  
			           elsif fiveframe_counter = "011" then
			              fiveframe_counter <= fiveframe_counter + '1';
			              group1_fr3_count <= group1_counter; 
			              group2_fr3_count <= group2_counter;
			              group3_fr3_count <= group3_counter;
			              group4_fr3_count <= group4_counter;      
        			               
			           -- 5th frame
			           else
			             fiveframe_counter <= "000";
			             group1_fr4_count <= group1_counter;
			             group2_fr4_count <= group2_counter;
			             group3_fr4_count <= group3_counter;
			             group4_fr4_count <= group4_counter;
		      
			           end if; -- if fiveframe_counter = "000" then
			           
			           
			           line1 <='1'; -- output: line1 indicator rise when line 1
			           counter_emblinenum <= "00000000010"; -- reset emb line counter = 2
			       
			           group1_count <= group1_counter; -- output group1 audio sample count for previous frame
			           group2_count <= group2_counter; -- output group2 audio sample count for previous frame
			           group3_count <= group3_counter; -- output group3 audio sample count for previous frame
			           group4_count <= group4_counter; -- output group4 audio sample count for previous frame
			       
			           group1_counter <= "000000000000"; --reset audio group counters
			           group2_counter <= "000000000000";
			           group3_counter <= "000000000000";
			           group4_counter <= "000000000000";
			   
			       -- embedded line count does not match expected embedded line count
			       elsif ((cb(5 downto 2) & ca(8 downto 2)) /= counter_emblinenum) then
			           ok_emb_linenum <= '0'; -- stays low until next video frame
			       else
			           counter_emblinenum <= (counter_emblinenum + '1'); --increment counter check as means of comparison     
			           ok_emb_linenum <= '1'; -- EAV embedded line # matches expected line #.  set flag high. 
			
			       end if;
			   
			   else
			       hanc_flag<= '0'; -- exiting HANC space
			   
			   end if; --if (c1(6) = '1') then
			end if; --if (c4(9 DOWNTO 2) = "11111111" and c3(9 DOWNTO 2) = "00000000" and c2(9 DOWNTO 2) = "00000000") then
			 
			 
			   -- Ancillary data
			   --    checks for hanc space flag indicating we can now check for ANC data. 
			   --    1) audio groups1-4 
			if (hanc_flag = '1') then -- hanc_flag indicator delayed by one clock cycle but won't cause problems
			     
			   if ((c4 = ADF1) and (c3 = ADF2) and (c2 = ADF3) and (c1(9 downto 0) = GROUP1_DID)) then 
			        group1_counter <= group1_counter + '1';
			        group1_5fr_counter <= group1_5fr_counter + '1';   
			   elsif ((c4 = ADF1) and (c3 = ADF2) and (c2 = ADF3) and (c1(9 downto 0) = GROUP2_DID)) then 
			        group2_counter <= group2_counter + '1';
			        group2_5fr_counter <= group2_5fr_counter + '1'; 
			   elsif ((c4 = ADF1) and (c3 = ADF2) and (c2 = ADF3) and (c1(9 downto 0) = GROUP3_DID)) then 
			        group3_counter <= group3_counter + '1';
			        group3_5fr_counter <= group3_5fr_counter + '1'; 
			   elsif ((c4 = ADF1) and (c3 = ADF2) and (c2 = ADF3) and (c1(9 downto 0) = GROUP4_DID)) then 
				      group4_counter <= group4_counter + '1';
				      group4_5fr_counter <= group4_5fr_counter + '1'; 
				 else
				       -- do nothing
				 end if;
			
			-- not in HANC space
	    else 
			   -- do nothing
			
			end if; --end of hanc space check
	  
	  
	  
	  end if; --if rising_edge(clock) THEN
end process;

END a;
