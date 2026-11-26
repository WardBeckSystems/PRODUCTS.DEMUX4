library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

library UNISIM;
use UNISIM.VComponents.all;

entity GTP_X0Y0_INST is
	port
	(
		 --------------------------------- PLL Ports --------------------------------
		 GTP00_CLK00_IN_P                        : in   std_logic;
		 GTP00_CLK00_IN_N                        : in   std_logic;
		 GTP00_CLK01_IN_P                        : in   std_logic;
		 GTP00_CLK01_IN_N                        : in   std_logic;
		 GTP00_GTPRESET0_IN                      : in   std_logic;
		 GTP00_GTPRESET1_IN                      : in   std_logic;
		 GTP00_PLLLKDET0_OUT                     : out  std_logic;
		 GTP00_PLLLKDET1_OUT                     : out  std_logic;
		 GTP00_RESETDONE0_OUT                    : out  std_logic;
		 GTP00_RESETDONE1_OUT                    : out  std_logic;
		 ------------------- Receive Ports - RX Data Path interface -----------------
		 GTP00_RXDATA1_OUT                       : out  std_logic_vector(19 downto 0);
		 GTP00_RXRECCLK0_OUT                     : out  std_logic;
		 GTP00_RXRECCLK1_OUT                     : out  std_logic;
		 GTP00_RXRESET1_IN                       : in   std_logic;
		 GTP00_RXUSRCLK0_IN                      : in   std_logic;
		 GTP00_RXUSRCLK1_IN                      : in   std_logic;
		 GTP00_RXUSRCLK20_IN                     : in   std_logic;
		 GTP00_RXUSRCLK21_IN                     : in   std_logic;
		 ------- Receive Ports - RX Driver,OOB signalling,Coupling and Eq.,CDR ------
		 GTP00_RXCDRRESET1_IN                    : in   std_logic;
		 GTP00_RXN1_IN                           : in   std_logic;
		 GTP00_RXP1_IN                           : in   std_logic;
		 ----------- Receive Ports - RX Elastic Buffer and Phase Alignment ----------
		 GTP00_RXBUFRESET1_IN                    : in   std_logic;
		 GTP00_RXBUFSTATUS1_OUT                  : out  std_logic_vector(2 downto 0);
		 ------------- Shared Ports - Dynamic Reconfiguration Port (DRP) ------------
		 GTP00_DADDR_IN                          : in   std_logic_vector(7 downto 0);
		 GTP00_DCLK_IN                           : in   std_logic;
		 GTP00_DEN_IN                            : in   std_logic;
		 GTP00_DI_IN                             : in   std_logic_vector(15 downto 0);
		 GTP00_DRDY_OUT                          : out  std_logic;
		 GTP00_DRPDO_OUT                         : out  std_logic_vector(15 downto 0);
		 GTP00_DWE_IN                            : in   std_logic;
		 ---------------------------- TX/RX Datapath Ports --------------------------
		 GTP00_GTPCLKOUT0_OUT                    : out  std_logic_vector(1 downto 0);
		 GTP00_GTPCLKOUT1_OUT                    : out  std_logic_vector(1 downto 0);
		 --------------- Transmit Ports - TX Buffer and Phase Alignment -------------
		 GTP00_TXBUFSTATUS0_OUT                  : out  std_logic_vector(1 downto 0);
		 ------------------ Transmit Ports - TX Data Path interface -----------------
		 GTP00_TXDATA0_IN                        : in   std_logic_vector(19 downto 0);
		 GTP00_TXOUTCLK0_OUT                     : out  std_logic;
		 GTP00_TXRESET0_IN                       : in   std_logic;
		 GTP00_TXUSRCLK0_IN                      : in   std_logic;
		 GTP00_TXUSRCLK1_IN                      : in   std_logic;
		 GTP00_TXUSRCLK20_IN                     : in   std_logic;
		 GTP00_TXUSRCLK21_IN                     : in   std_logic;
		 --------------- Transmit Ports - TX Driver and OOB signalling --------------
		 GTP00_TXN0_OUT                          : out  std_logic;
		 GTP00_TXP0_OUT                          : out  std_logic
	);

end GTP_X0Y0_INST;

architecture Behavioral of GTP_X0Y0_INST is
	signal	tile0_gtp0_refclk_i : std_logic;
	signal	tile0_gtp1_refclk_i : std_logic;

component GTP_X0Y0 
generic
(
    -- Simulation attributes  
    WRAPPER_SIM_GTPRESET_SPEEDUP    : integer   := 0; -- Set to 1 to speed up sim reset
    WRAPPER_SIMULATION              : integer   := 0  -- Set to 1 for simulation  
);
port
(
    
    --_________________________________________________________________________
    --_________________________________________________________________________
    --TILE0  (X0_Y0)

 
    --------------------------------- PLL Ports --------------------------------
    TILE0_CLK00_IN                          : in   std_logic;
    TILE0_CLK01_IN                          : in   std_logic;
    TILE0_GTPRESET0_IN                      : in   std_logic;
    TILE0_GTPRESET1_IN                      : in   std_logic;
    TILE0_PLLLKDET0_OUT                     : out  std_logic;
    TILE0_PLLLKDET1_OUT                     : out  std_logic;
    TILE0_RESETDONE0_OUT                    : out  std_logic;
    TILE0_RESETDONE1_OUT                    : out  std_logic;
    ------------------- Receive Ports - RX Data Path interface -----------------
    TILE0_RXDATA1_OUT                       : out  std_logic_vector(19 downto 0);
    TILE0_RXRECCLK0_OUT                     : out  std_logic;
    TILE0_RXRECCLK1_OUT                     : out  std_logic;
    TILE0_RXRESET1_IN                       : in   std_logic;
    TILE0_RXUSRCLK0_IN                      : in   std_logic;
    TILE0_RXUSRCLK1_IN                      : in   std_logic;
    TILE0_RXUSRCLK20_IN                     : in   std_logic;
    TILE0_RXUSRCLK21_IN                     : in   std_logic;
    ------- Receive Ports - RX Driver,OOB signalling,Coupling and Eq.,CDR ------
    TILE0_RXCDRRESET1_IN                    : in   std_logic;
    TILE0_RXN1_IN                           : in   std_logic;
    TILE0_RXP1_IN                           : in   std_logic;
    ----------- Receive Ports - RX Elastic Buffer and Phase Alignment ----------
    TILE0_RXBUFRESET1_IN                    : in   std_logic;
    TILE0_RXBUFSTATUS1_OUT                  : out  std_logic_vector(2 downto 0);
    ------------- Shared Ports - Dynamic Reconfiguration Port (DRP) ------------
    TILE0_DADDR_IN                          : in   std_logic_vector(7 downto 0);
    TILE0_DCLK_IN                           : in   std_logic;
    TILE0_DEN_IN                            : in   std_logic;
    TILE0_DI_IN                             : in   std_logic_vector(15 downto 0);
    TILE0_DRDY_OUT                          : out  std_logic;
    TILE0_DRPDO_OUT                         : out  std_logic_vector(15 downto 0);
    TILE0_DWE_IN                            : in   std_logic;
    ---------------------------- TX/RX Datapath Ports --------------------------
    TILE0_GTPCLKOUT0_OUT                    : out  std_logic_vector(1 downto 0);
    TILE0_GTPCLKOUT1_OUT                    : out  std_logic_vector(1 downto 0);
    --------------- Transmit Ports - TX Buffer and Phase Alignment -------------
    TILE0_TXBUFSTATUS0_OUT                  : out  std_logic_vector(1 downto 0);
    ------------------ Transmit Ports - TX Data Path interface -----------------
    TILE0_TXDATA0_IN                        : in   std_logic_vector(19 downto 0);
    TILE0_TXOUTCLK0_OUT                     : out  std_logic;
    TILE0_TXRESET0_IN                       : in   std_logic;
    TILE0_TXUSRCLK0_IN                      : in   std_logic;
    TILE0_TXUSRCLK1_IN                      : in   std_logic;
    TILE0_TXUSRCLK20_IN                     : in   std_logic;
    TILE0_TXUSRCLK21_IN                     : in   std_logic;
    --------------- Transmit Ports - TX Driver and OOB signalling --------------
    TILE0_TXN0_OUT                          : out  std_logic;
    TILE0_TXP0_OUT                          : out  std_logic


);
end component;


begin
    ----------------------------- The GTP Wrapper -----------------------------


    GTP_X0Y0_i : GTP_X0Y0
    generic map
    (
        WRAPPER_SIM_GTPRESET_SPEEDUP    =>      0,    --// Set this to 1 for simulation
        WRAPPER_SIMULATION              =>      0    --// Set this to 1 for simulation
    )
    port map
    (
        --_____________________________________________________________________
        --_____________________________________________________________________
        --TILE0  (X0_Y0)
 
        --------------------------------- PLL Ports --------------------------------
        TILE0_CLK00_IN                  =>      tile0_gtp0_refclk_i,
        TILE0_CLK01_IN                  =>      tile0_gtp1_refclk_i,
        TILE0_GTPRESET0_IN              =>      GTP00_GTPRESET0_IN,
        TILE0_GTPRESET1_IN              =>      GTP00_GTPRESET1_IN,
        TILE0_PLLLKDET0_OUT             =>      GTP00_PLLLKDET0_OUT,
        TILE0_PLLLKDET1_OUT             =>      GTP00_PLLLKDET1_OUT,
        TILE0_RESETDONE0_OUT            =>      GTP00_RESETDONE0_OUT,
        TILE0_RESETDONE1_OUT            =>      GTP00_RESETDONE1_OUT,
        ------------------- Receive Ports - RX Data Path interface -----------------
        TILE0_RXDATA1_OUT               =>      GTP00_RXDATA1_OUT,
        TILE0_RXRECCLK0_OUT             =>      GTP00_RXRECCLK0_OUT,
        TILE0_RXRECCLK1_OUT             =>      GTP00_RXRECCLK1_OUT,
        TILE0_RXRESET1_IN               =>      GTP00_RXRESET1_IN,
        TILE0_RXUSRCLK0_IN              =>      GTP00_RXUSRCLK0_IN,
        TILE0_RXUSRCLK1_IN              =>      GTP00_RXUSRCLK1_IN,
        TILE0_RXUSRCLK20_IN             =>      GTP00_RXUSRCLK20_IN,
        TILE0_RXUSRCLK21_IN             =>      GTP00_RXUSRCLK21_IN,
        ------- Receive Ports - RX Driver,OOB signalling,Coupling and Eq.,CDR ------
        TILE0_RXCDRRESET1_IN            =>      GTP00_RXCDRRESET1_IN,
        TILE0_RXN1_IN                   =>      GTP00_RXN1_IN,
        TILE0_RXP1_IN                   =>      GTP00_RXP1_IN,
        ----------- Receive Ports - RX Elastic Buffer and Phase Alignment ----------
        TILE0_RXBUFRESET1_IN            =>      GTP00_RXBUFRESET1_IN,
        TILE0_RXBUFSTATUS1_OUT          =>      GTP00_RXBUFSTATUS1_OUT,
        ------------- Shared Ports - Dynamic Reconfiguration Port (DRP) ------------
        TILE0_DADDR_IN                  =>      GTP00_DADDR_IN,
        TILE0_DCLK_IN                   =>      GTP00_DCLK_IN,
        TILE0_DEN_IN                    =>      GTP00_DEN_IN,
        TILE0_DI_IN                     =>      GTP00_DI_IN,
        TILE0_DRDY_OUT                  =>      GTP00_DRDY_OUT,
        TILE0_DRPDO_OUT                 =>      GTP00_DRPDO_OUT,
        TILE0_DWE_IN                    =>      GTP00_DWE_IN,
        ---------------------------- TX/RX Datapath Ports --------------------------
        TILE0_GTPCLKOUT0_OUT            =>      GTP00_GTPCLKOUT0_OUT,
        TILE0_GTPCLKOUT1_OUT            =>      GTP00_GTPCLKOUT1_OUT,
        --------------- Transmit Ports - TX Buffer and Phase Alignment -------------
        TILE0_TXBUFSTATUS0_OUT          =>      GTP00_TXBUFSTATUS0_OUT,
        ------------------ Transmit Ports - TX Data Path interface -----------------
        TILE0_TXDATA0_IN                =>      GTP00_TXDATA0_IN,
        TILE0_TXOUTCLK0_OUT             =>      GTP00_TXOUTCLK0_OUT,
        TILE0_TXRESET0_IN               =>      GTP00_TXRESET0_IN,
        TILE0_TXUSRCLK0_IN              =>      GTP00_TXUSRCLK0_IN,
        TILE0_TXUSRCLK1_IN              =>      GTP00_TXUSRCLK1_IN,
        TILE0_TXUSRCLK20_IN             =>      GTP00_TXUSRCLK20_IN,
        TILE0_TXUSRCLK21_IN             =>      GTP00_TXUSRCLK21_IN,
        --------------- Transmit Ports - TX Driver and OOB signalling --------------
        TILE0_TXN0_OUT                  =>      GTP00_TXN0_OUT,
        TILE0_TXP0_OUT                  =>      GTP00_TXP0_OUT


    );

    -----------------------Dedicated GTP Reference Clock Inputs ---------------
    -- Each dedicated refclk you are using in your design will need its own IBUFDS instance
    
    tile0_refclk0_ibufds_i : IBUFDS
    port map
    (
        O                               =>      tile0_gtp0_refclk_i,
        I                               =>      GTP00_CLK00_IN_P,  -- Connect to package pin A10
        IB                              =>      GTP00_CLK00_IN_N   -- Connect to package pin B10
    );

    tile0_refclk1_ibufds_i : IBUFDS
    port map
    (
        O                               =>      tile0_gtp1_refclk_i,
        I                               =>      GTP00_CLK01_IN_P,  -- Connect to package pin C11
        IB                              =>      GTP00_CLK01_IN_N   -- Connect to package pin D11
    );


end Behavioral;

