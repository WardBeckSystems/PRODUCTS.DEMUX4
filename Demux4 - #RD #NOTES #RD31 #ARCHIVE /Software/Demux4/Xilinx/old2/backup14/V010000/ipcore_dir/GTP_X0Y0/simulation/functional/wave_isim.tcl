###############################################################################
## isim_wave.tcl
###############################################################################
onerror {resume}

wcfg new
divider add "FRAME CHECK MODULE tile0_frame_check1"
wave add /DEMO_TB/GTP_X0Y0_top_i/TILE0_frame_check1/begin_r
wave add /DEMO_TB/GTP_X0Y0_top_i/TILE0_frame_check1/track_data_r
wave add /DEMO_TB/GTP_X0Y0_top_i/TILE0_frame_check1/data_error_detected_r
wave add /DEMO_TB/GTP_X0Y0_top_i/TILE0_frame_check1/start_of_packet_detected_r
wave add /DEMO_TB/GTP_X0Y0_top_i/TILE0_frame_check1/RX_DATA
wave add /DEMO_TB/GTP_X0Y0_top_i/TILE0_frame_check1/ERROR_COUNT
divider add "PLL Ports"
wave add /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/CLK00_IN
wave add /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/CLK01_IN
wave add /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/GTPRESET0_IN
wave add /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/GTPRESET1_IN
wave add /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/PLLLKDET0_OUT
wave add /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/PLLLKDET1_OUT
wave add /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/RESETDONE0_OUT
wave add /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/RESETDONE1_OUT
divider add "Receive Ports - RX Data Path interface"
wave add /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/RXDATA1_OUT
wave add /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/RXRECCLK0_OUT
wave add /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/RXRECCLK1_OUT
wave add /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/RXRESET1_IN
wave add /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/RXUSRCLK0_IN
wave add /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/RXUSRCLK1_IN
wave add /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/RXUSRCLK20_IN
wave add /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/RXUSRCLK21_IN
divider add "Receive Ports - RX Driver,OOB signalling,Coupling and Eq.,CDR"
wave add /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/RXCDRRESET1_IN
wave add /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/RXN1_IN
wave add /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/RXP1_IN
divider add "Receive Ports - RX Elastic Buffer and Phase Alignment"
wave add /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/RXBUFRESET1_IN
wave add /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/RXBUFSTATUS1_OUT
divider add "Shared Ports - Dynamic Reconfiguration Port (DRP)"
wave add /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/DADDR_IN
wave add /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/DCLK_IN
wave add /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/DEN_IN
wave add /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/DI_IN
wave add /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/DRDY_OUT
wave add /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/DRPDO_OUT
wave add /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/DWE_IN
divider add "TX/RX Datapath Ports"
wave add /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/GTPCLKOUT0_OUT
wave add /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/GTPCLKOUT1_OUT
divider add "Transmit Ports - TX Buffer and Phase Alignment"
wave add /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/TXBUFSTATUS0_OUT
divider add "Transmit Ports - TX Data Path interface"
wave add /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/TXDATA0_IN
wave add /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/TXOUTCLK0_OUT
wave add /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/TXRESET0_IN
wave add /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/TXUSRCLK0_IN
wave add /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/TXUSRCLK1_IN
wave add /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/TXUSRCLK20_IN
wave add /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/TXUSRCLK21_IN
divider add "Transmit Ports - TX Driver and OOB signalling"
wave add /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/TXN0_OUT
wave add /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/TXP0_OUT


run 50 us
quit




