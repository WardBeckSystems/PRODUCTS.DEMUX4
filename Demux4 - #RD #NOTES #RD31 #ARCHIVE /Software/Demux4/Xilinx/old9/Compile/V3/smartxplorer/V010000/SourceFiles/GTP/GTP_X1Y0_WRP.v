`timescale 1ns / 1ps
module GTP_X1Y0_WRP
(
    //------------------------------- PLL Ports --------------------------------
    input           CLK00_IN_P,
	input			CLK00_IN_N,
    input           GTPRESET0_IN,
    output          PLLLKDET0_OUT,
    output          RESETDONE0_OUT,
    //----------------- Receive Ports - RX Data Path interface -----------------
    output  [19:0]  RXDATA0_OUT,
    output          RXRECCLK0_OUT,
    output          RXRECCLK1_OUT,
    input           RXRESET0_IN,
    input           RXUSRCLK0_IN,
    input           RXUSRCLK20_IN,
    //----- Receive Ports - RX Driver,OOB signalling,Coupling and Eq.,CDR ------
    input           RXCDRRESET0_IN,
    input           RXN0_IN,
    input           RXP0_IN,
    //--------- Receive Ports - RX Elastic Buffer and Phase Alignment ----------
    input           RXBUFRESET0_IN,
    output  [2:0]   RXBUFSTATUS0_OUT,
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
    //---------------- Transmit Ports - TX Data Path interface -----------------
    input           TXUSRCLK0_IN,
    input           TXUSRCLK20_IN


);
	wire			tile0_gtp0_refclk_i;

    //--------------------------- The GTP Wrapper -----------------------------


    GTP_X1Y0 #
    (
        .WRAPPER_SIM_GTPRESET_SPEEDUP   (0),      // Set this to 1 for simulation
        .WRAPPER_SIMULATION             (0)       // Set this to 1 for simulation
    )
    GTP_X1Y0_i
    (
    
        //_____________________________________________________________________
        //_____________________________________________________________________
        //TILE0  (X1_Y0)
 
        //------------------------------- PLL Ports --------------------------------
        .TILE0_CLK00_IN                 (tile0_gtp1_refclk_i),
        .TILE0_GTPRESET0_IN             (GTPRESET0_IN),
        .TILE0_PLLLKDET0_OUT            (PLLLKDET0_OUT),
        .TILE0_RESETDONE0_OUT           (RESETDONE0_OUT),
        //----------------- Receive Ports - RX Data Path interface -----------------
        .TILE0_RXDATA0_OUT              (RXDATA0_OUT),
        .TILE0_RXRECCLK0_OUT            (RXRECCLK0_OUT),
        .TILE0_RXRECCLK1_OUT            (RXRECCLK1_OUT),
        .TILE0_RXRESET0_IN              (RXRESET0_IN),
        .TILE0_RXUSRCLK0_IN             (RXUSRCLK0_IN),
        .TILE0_RXUSRCLK20_IN            (RXUSRCLK20_IN),
        //----- Receive Ports - RX Driver,OOB signalling,Coupling and Eq.,CDR ------
        .TILE0_RXCDRRESET0_IN           (RXCDRRESET0_IN),
        .TILE0_RXN0_IN                  (RXN0_IN),
        .TILE0_RXP0_IN                  (RXP0_IN),
        //--------- Receive Ports - RX Elastic Buffer and Phase Alignment ----------
        .TILE0_RXBUFRESET0_IN           (RXBUFRESET0_IN),
        .TILE0_RXBUFSTATUS0_OUT         (RXBUFSTATUS0_OUT),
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
        //---------------- Transmit Ports - TX Data Path interface -----------------
        .TILE0_TXUSRCLK0_IN             (TXUSRCLK0_IN),
        .TILE0_TXUSRCLK20_IN            (TXUSRCLK20_IN)


    );
    



    //---------------------Dedicated GTP Reference Clock Inputs ---------------
    // Each dedicated refclk you are using in your design will need its own IBUFDS instance
    
    IBUFDS tile0_gtp1_refclk_ibufds_i
    (
        .O                              (tile0_gtp1_refclk_i),
        .I                              (CLK00_IN_P),  // Connect to package pin E12
        .IB                             (CLK00_IN_N)   // Connect to package pin F12
    );
endmodule
