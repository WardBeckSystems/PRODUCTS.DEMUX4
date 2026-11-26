###############################################################################
## wave_mti.do
###############################################################################
onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -divider {FRAME CHECK MODULE tile0_frame_check1 }
add wave -noupdate -format Logic /DEMO_TB/GTP_X0Y0_top_i/tile0_frame_check1/begin_r
add wave -noupdate -format Logic /DEMO_TB/GTP_X0Y0_top_i/tile0_frame_check1/track_data_r
add wave -noupdate -format Logic /DEMO_TB/GTP_X0Y0_top_i/tile0_frame_check1/data_error_detected_r
add wave -noupdate -format Logic /DEMO_TB/GTP_X0Y0_top_i/tile0_frame_check1/start_of_packet_detected_r
add wave -noupdate -format Logic -radix hexadecimal /DEMO_TB/GTP_X0Y0_top_i/tile0_frame_check1/RX_DATA
add wave -noupdate -format Logic -radix hexadecimal /DEMO_TB/GTP_X0Y0_top_i/tile0_frame_check1/ERROR_COUNT
add wave -noupdate -divider {TILE0_GTP_X0Y0 }
add wave -noupdate -divider {PLL Ports }
add wave -noupdate -format Logic /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/CLK00_IN
add wave -noupdate -format Logic /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/CLK01_IN
add wave -noupdate -format Logic /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/GTPRESET0_IN
add wave -noupdate -format Logic /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/GTPRESET1_IN
add wave -noupdate -format Logic /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/PLLLKDET0_OUT
add wave -noupdate -format Logic /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/PLLLKDET1_OUT
add wave -noupdate -format Logic /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/RESETDONE0_OUT
add wave -noupdate -format Logic /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/RESETDONE1_OUT
add wave -noupdate -divider {Receive Ports - RX Data Path interface }
add wave -noupdate -format Literal -radix hexadecimal /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/RXDATA1_OUT
add wave -noupdate -format Logic /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/RXRECCLK0_OUT
add wave -noupdate -format Logic /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/RXRECCLK1_OUT
add wave -noupdate -format Logic /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/RXRESET1_IN
add wave -noupdate -format Logic /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/RXUSRCLK0_IN
add wave -noupdate -format Logic /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/RXUSRCLK1_IN
add wave -noupdate -format Logic /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/RXUSRCLK20_IN
add wave -noupdate -format Logic /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/RXUSRCLK21_IN
add wave -noupdate -divider {Receive Ports - RX Driver,OOB signalling,Coupling and Eq.,CDR }
add wave -noupdate -format Logic /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/RXCDRRESET1_IN
add wave -noupdate -format Logic /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/RXN1_IN
add wave -noupdate -format Logic /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/RXP1_IN
add wave -noupdate -divider {Receive Ports - RX Elastic Buffer and Phase Alignment }
add wave -noupdate -format Logic /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/RXBUFRESET1_IN
add wave -noupdate -format Literal -radix hexadecimal /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/RXBUFSTATUS1_OUT
add wave -noupdate -divider {Shared Ports - Dynamic Reconfiguration Port (DRP) }
add wave -noupdate -format Literal -radix hexadecimal /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/DADDR_IN
add wave -noupdate -format Logic /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/DCLK_IN
add wave -noupdate -format Logic /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/DEN_IN
add wave -noupdate -format Literal -radix hexadecimal /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/DI_IN
add wave -noupdate -format Logic /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/DRDY_OUT
add wave -noupdate -format Literal -radix hexadecimal /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/DRPDO_OUT
add wave -noupdate -format Logic /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/DWE_IN
add wave -noupdate -divider {TX/RX Datapath Ports }
add wave -noupdate -format Literal -radix hexadecimal /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/GTPCLKOUT0_OUT
add wave -noupdate -format Literal -radix hexadecimal /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/GTPCLKOUT1_OUT
add wave -noupdate -divider {Transmit Ports - TX Buffer and Phase Alignment }
add wave -noupdate -format Literal -radix hexadecimal /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/TXBUFSTATUS0_OUT
add wave -noupdate -divider {Transmit Ports - TX Data Path interface }
add wave -noupdate -format Literal -radix hexadecimal /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/TXDATA0_IN
add wave -noupdate -format Logic /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/TXOUTCLK0_OUT
add wave -noupdate -format Logic /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/TXRESET0_IN
add wave -noupdate -format Logic /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/TXUSRCLK0_IN
add wave -noupdate -format Logic /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/TXUSRCLK1_IN
add wave -noupdate -format Logic /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/TXUSRCLK20_IN
add wave -noupdate -format Logic /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/TXUSRCLK21_IN
add wave -noupdate -divider {Transmit Ports - TX Driver and OOB signalling }
add wave -noupdate -format Logic /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/TXN0_OUT
add wave -noupdate -format Logic /DEMO_TB/GTP_X0Y0_top_i/GTP_X0Y0_i/tile0_GTP_X0Y0_i/TXP0_OUT

TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {0 ps} 0}
configure wave -namecolwidth 282
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 1
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
update
WaveRestoreZoom {0 ps} {5236 ps}
