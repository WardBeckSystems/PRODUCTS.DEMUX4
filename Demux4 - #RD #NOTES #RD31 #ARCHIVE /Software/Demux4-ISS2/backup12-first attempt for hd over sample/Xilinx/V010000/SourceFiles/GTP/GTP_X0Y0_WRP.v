`timescale 1ns / 1ps
module GTP_X0Y0_WRP
(
    //------------------------------- PLL Ports --------------------------------
    input           CLK00_IN_P,
    input           CLK00_IN_N,
    input           CLK01_IN_P,
    input           CLK01_IN_N,
    input           GTPRESET0_IN,
    input           GTPRESET1_IN,
    output          PLLLKDET0_OUT,
    output          PLLLKDET1_OUT,
    output          RESETDONE0_OUT,
    output          RESETDONE1_OUT,
    //----------------- Receive Ports - RX Data Path interface -----------------
    output  [19:0]  RXDATA1_OUT,
    output          RXRECCLK0_OUT,
    output          RXRECCLK1_OUT,
    input           RXRESET1_IN,
    input           RXUSRCLK0_IN,
    input           RXUSRCLK1_IN,
    input           RXUSRCLK20_IN,
    input           RXUSRCLK21_IN,
    //----- Receive Ports - RX Driver,OOB signalling,Coupling and Eq.,CDR ------
    input           RXCDRRESET1_IN,
    input           RXN1_IN,
    input           RXP1_IN,
    //--------- Receive Ports - RX Elastic Buffer and Phase Alignment ----------
    input           RXBUFRESET1_IN,
    output  [2:0]   RXBUFSTATUS1_OUT,
    //----------- Shared Ports - Dynamic Reconfiguration Port (DRP) ------------
    input   [7:0]   DADDR_IN,
    input           DCLK_IN,
    input           DEN_IN,
    input   [15:0]  DI_IN,
    output          DRDY_OUT,
    output  [15:0]  DRPDO_OUT,
    input           DWE_IN,
    //-------------------------- TX/RX Datapath Ports --------------------------
    output  [1:0]   GTPCLKOUT0_OUT,
    output  [1:0]   GTPCLKOUT1_OUT,
    //------------- Transmit Ports - TX Buffer and Phase Alignment -------------
    output  [1:0]   TXBUFSTATUS0_OUT,
    //---------------- Transmit Ports - TX Data Path interface -----------------
    input   [19:0]  TXDATA0_IN,
    output          TXOUTCLK0_OUT,
    input           TXRESET0_IN,
    input           TXUSRCLK0_IN,
    input           TXUSRCLK1_IN,
    input           TXUSRCLK20_IN,
    input           TXUSRCLK21_IN,
    //------------- Transmit Ports - TX Driver and OOB signalling --------------
//Ali-Add Start
	input			PLLCLK00_IN,
	input			GCLK00_IN,
	input	[2:0]	REFSELDYPLL0_IN,
//Ali-Add End
    output          TXN0_OUT,
    output          TXP0_OUT
);
	wire			tile0_gtp0_refclk_i;
	wire			tile0_gtp1_refclk_i;

    //--------------------------- The GTP Wrapper -----------------------------


    GTP_X0Y0 #
    (
        .WRAPPER_SIM_GTPRESET_SPEEDUP   (0),      // Set this to 1 for simulation
        .WRAPPER_SIMULATION             (0)       // Set this to 1 for simulation
    )
    GTP_X0Y0_i
    (
    
        //_____________________________________________________________________
        //_____________________________________________________________________
        //TILE0  (X0_Y0)
 
        //------------------------------- PLL Ports --------------------------------
        .TILE0_CLK00_IN                 (tile0_gtp0_refclk_i),
        .TILE0_CLK01_IN                 (tile0_gtp1_refclk_i),
        .TILE0_GTPRESET0_IN             (GTPRESET0_IN),
        .TILE0_GTPRESET1_IN             (GTPRESET1_IN),
        .TILE0_PLLLKDET0_OUT            (PLLLKDET0_OUT),
        .TILE0_PLLLKDET1_OUT            (PLLLKDET1_OUT),
        .TILE0_RESETDONE0_OUT           (RESETDONE0_OUT),
        .TILE0_RESETDONE1_OUT           (RESETDONE1_OUT),
        //----------------- Receive Ports - RX Data Path interface -----------------
        .TILE0_RXDATA1_OUT              (RXDATA1_OUT),
        .TILE0_RXRECCLK0_OUT            (RXRECCLK0_OUT),
        .TILE0_RXRECCLK1_OUT            (RXRECCLK1_OUT),
        .TILE0_RXRESET1_IN              (RXRESET1_IN),
        .TILE0_RXUSRCLK0_IN             (RXUSRCLK0_IN),
        .TILE0_RXUSRCLK1_IN             (RXUSRCLK1_IN),
        .TILE0_RXUSRCLK20_IN            (RXUSRCLK20_IN),
        .TILE0_RXUSRCLK21_IN            (RXUSRCLK21_IN),
        //----- Receive Ports - RX Driver,OOB signalling,Coupling and Eq.,CDR ------
        .TILE0_RXCDRRESET1_IN           (RXCDRRESET1_IN),
        .TILE0_RXN1_IN                  (RXN1_IN),
        .TILE0_RXP1_IN                  (RXP1_IN),
        //--------- Receive Ports - RX Elastic Buffer and Phase Alignment ----------
        .TILE0_RXBUFRESET1_IN           (RXBUFRESET1_IN),
        .TILE0_RXBUFSTATUS1_OUT         (RXBUFSTATUS1_OUT),
        //----------- Shared Ports - Dynamic Reconfiguration Port (DRP) ------------
        .TILE0_DADDR_IN                 (DADDR_IN),
        .TILE0_DCLK_IN                  (DCLK_IN),
        .TILE0_DEN_IN                   (DEN_IN),
        .TILE0_DI_IN                    (DI_IN),
        .TILE0_DRDY_OUT                 (DRDY_OUT),
        .TILE0_DRPDO_OUT                (DRPDO_OUT),
        .TILE0_DWE_IN                   (DWE_IN),
        //-------------------------- TX/RX Datapath Ports --------------------------
        .TILE0_GTPCLKOUT0_OUT           (GTPCLKOUT0_OUT),
        .TILE0_GTPCLKOUT1_OUT           (GTPCLKOUT1_OUT),
        //------------- Transmit Ports - TX Buffer and Phase Alignment -------------
        .TILE0_TXBUFSTATUS0_OUT         (TXBUFSTATUS0_OUT),
        //---------------- Transmit Ports - TX Data Path interface -----------------
        .TILE0_TXDATA0_IN               (TXDATA0_IN),
        .TILE0_TXOUTCLK0_OUT            (TXOUTCLK0_OUT),
        .TILE0_TXRESET0_IN              (TXRESET0_IN),
        .TILE0_TXUSRCLK0_IN             (TXUSRCLK0_IN),
        .TILE0_TXUSRCLK1_IN             (TXUSRCLK1_IN),
        .TILE0_TXUSRCLK20_IN            (TXUSRCLK20_IN),
        .TILE0_TXUSRCLK21_IN            (TXUSRCLK21_IN),
        //------------- Transmit Ports - TX Driver and OOB signalling --------------
//Ali-Add Start
		.TILE0_PLLCLK00_IN				(PLLCLK00_IN),
		.TILE0_GCLK00_IN				(GCLK00_IN),				
		.TILE0_REFSELDYPLL0_IN			(REFSELDYPLL0_IN),
//Ali-Add End 
        .TILE0_TXN0_OUT                 (TXN0_OUT),
        .TILE0_TXP0_OUT                 (TXP0_OUT)
    );
    

    //---------------------Dedicated GTP Reference Clock Inputs ---------------
    // Each dedicated refclk you are using in your design will need its own IBUFDS instance
    
    IBUFDS tile0_gtp0_refclk_ibufds_i
    (
        .O                              (tile0_gtp0_refclk_i),
        .I                              (CLK00_IN_P),  // Connect to package pin A10
        .IB                             (CLK00_IN_N)   // Connect to package pin B10
    );

    IBUFDS tile0_gtp1_refclk_ibufds_i
    (
        .O                              (tile0_gtp1_refclk_i),
        .I                              (CLK01_IN_P),  // Connect to package pin C11
        .IB                             (CLK01_IN_N)   // Connect to package pin D11
    );
endmodule
