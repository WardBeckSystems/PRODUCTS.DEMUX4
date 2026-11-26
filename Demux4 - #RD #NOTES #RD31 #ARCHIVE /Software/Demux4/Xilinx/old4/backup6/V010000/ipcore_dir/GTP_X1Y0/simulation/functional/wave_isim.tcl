###############################################################################
## isim_wave.tcl
###############################################################################
onerror {resume}

wcfg new
divider add "FRAME CHECK MODULE tile0_frame_check0"
wave add /DEMO_TB/GTP_X1Y0_top_i/TILE0_frame_check0/begin_r
wave add /DEMO_TB/GTP_X1Y0_top_i/TILE0_frame_check0/track_data_r
wave add /DEMO_TB/GTP_X1Y0_top_i/TILE0_frame_check0/data_error_detected_r
wave add /DEMO_TB/GTP_X1Y0_top_i/TILE0_frame_check0/start_of_packet_detected_r
wave add /DEMO_TB/GTP_X1Y0_top_i/TILE0_frame_check0/RX_DATA
wave add /DEMO_TB/GTP_X1Y0_top_i/TILE0_frame_check0/ERROR_COUNT
divider add "PLL Ports"
wave add /DEMO_TB/GTP_X1Y0_top_i/GTP_X1Y0_i/tile0_GTP_X1Y0_i/CLK00_IN
wave add /DEMO_TB/GTP_X1Y0_top_i/GTP_X1Y0_i/tile0_GTP_X1Y0_i/GTPRESET0_IN
wave add /DEMO_TB/GTP_X1Y0_top_i/GTP_X1Y0_i/tile0_GTP_X1Y0_i/PLLLKDET0_OUT
wave add /DEMO_TB/GTP_X1Y0_top_i/GTP_X1Y0_i/tile0_GTP_X1Y0_i/RESETDONE0_OUT
divider add "Receive Ports - RX Data Path interface"
wave add /DEMO_TB/GTP_X1Y0_top_i/GTP_X1Y0_i/tile0_GTP_X1Y0_i/RXDATA0_OUT
wave add /DEMO_TB/GTP_X1Y0_top_i/GTP_X1Y0_i/tile0_GTP_X1Y0_i/RXRECCLK0_OUT
wave add /DEMO_TB/GTP_X1Y0_top_i/GTP_X1Y0_i/tile0_GTP_X1Y0_i/RXRECCLK1_OUT
wave add /DEMO_TB/GTP_X1Y0_top_i/GTP_X1Y0_i/tile0_GTP_X1Y0_i/RXRESET0_IN
wave add /DEMO_TB/GTP_X1Y0_top_i/GTP_X1Y0_i/tile0_GTP_X1Y0_i/RXUSRCLK0_IN
wave add /DEMO_TB/GTP_X1Y0_top_i/GTP_X1Y0_i/tile0_GTP_X1Y0_i/RXUSRCLK20_IN
divider add "Receive Ports - RX Driver,OOB signalling,Coupling and Eq.,CDR"
wave add /DEMO_TB/GTP_X1Y0_top_i/GTP_X1Y0_i/tile0_GTP_X1Y0_i/RXCDRRESET0_IN
wave add /DEMO_TB/GTP_X1Y0_top_i/GTP_X1Y0_i/tile0_GTP_X1Y0_i/RXN0_IN
wave add /DEMO_TB/GTP_X1Y0_top_i/GTP_X1Y0_i/tile0_GTP_X1Y0_i/RXP0_IN
divider add "Receive Ports - RX Elastic Buffer and Phase Alignment"
wave add /DEMO_TB/GTP_X1Y0_top_i/GTP_X1Y0_i/tile0_GTP_X1Y0_i/RXBUFRESET0_IN
wave add /DEMO_TB/GTP_X1Y0_top_i/GTP_X1Y0_i/tile0_GTP_X1Y0_i/RXBUFSTATUS0_OUT
divider add "Shared Ports - Dynamic Reconfiguration Port (DRP)"
wave add /DEMO_TB/GTP_X1Y0_top_i/GTP_X1Y0_i/tile0_GTP_X1Y0_i/DADDR_IN
wave add /DEMO_TB/GTP_X1Y0_top_i/GTP_X1Y0_i/tile0_GTP_X1Y0_i/DCLK_IN
wave add /DEMO_TB/GTP_X1Y0_top_i/GTP_X1Y0_i/tile0_GTP_X1Y0_i/DEN_IN
wave add /DEMO_TB/GTP_X1Y0_top_i/GTP_X1Y0_i/tile0_GTP_X1Y0_i/DI_IN
wave add /DEMO_TB/GTP_X1Y0_top_i/GTP_X1Y0_i/tile0_GTP_X1Y0_i/DRDY_OUT
wave add /DEMO_TB/GTP_X1Y0_top_i/GTP_X1Y0_i/tile0_GTP_X1Y0_i/DRPDO_OUT
wave add /DEMO_TB/GTP_X1Y0_top_i/GTP_X1Y0_i/tile0_GTP_X1Y0_i/DWE_IN
divider add "TX/RX Datapath Ports"
wave add /DEMO_TB/GTP_X1Y0_top_i/GTP_X1Y0_i/tile0_GTP_X1Y0_i/GTPCLKOUT0_OUT
divider add "Transmit Ports - TX Data Path interface"
wave add /DEMO_TB/GTP_X1Y0_top_i/GTP_X1Y0_i/tile0_GTP_X1Y0_i/TXUSRCLK0_IN
wave add /DEMO_TB/GTP_X1Y0_top_i/GTP_X1Y0_i/tile0_GTP_X1Y0_i/TXUSRCLK20_IN


run 50 us
quit




