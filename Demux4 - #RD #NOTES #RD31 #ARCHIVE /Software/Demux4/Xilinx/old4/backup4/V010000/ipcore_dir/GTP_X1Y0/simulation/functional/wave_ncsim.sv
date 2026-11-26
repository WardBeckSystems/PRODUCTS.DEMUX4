
###############################################################################
## wave_ncsim.sv
###############################################################################

  window new WaveWindow  -name  "Waves for Spartan-6 GTP Wizard Example Design"
  waveform  using  "Waves for Spartan-6 GTP Wizard Example Design"
  
  waveform  add  -label FRAME_CHECK_MODULE -comment tile0_frame_check0
  waveform  add  -signals  DEMO_TB.gtp_x1y0_top_i+delimiter+tile0_frame_check0.begin_r
  waveform  add  -signals  DEMO_TB.gtp_x1y0_top_i+delimiter+tile0_frame_check0.track_data_r
  waveform  add  -siganls  DEMO_TB.gtp_x1y0_top_i+delimiter+tile0_frame_check0.data_error_detected_r
  wavefrom  add  -siganls  DEMO_TB.gtp_x1y0_top_i+delimiter+tile0_frame_check0.start_of_packet_detected_r
  waveform  add  -signals  DEMO_TB.gtp_x1y0_top_i+delimiter+tile0_frame_check0.RX_DATA
  waveform  add  -signals  DEMO_TB.gtp_x1y0_top_i+delimiter+tile0_frame_check0.ERROR_COUNT

  waveform  add  -label TILE0_GTP_X1Y0 -comment TILE0_GTP_X1Y0
  waveform  add  -label PLL_Ports  -comment  PLL_Ports
  waveform  add  -signals  DEMO_TB.GTP_X1Y0_top_i.GTP_X1Y0_i.tile0_GTP_X1Y0_i.CLK00_IN
  waveform  add  -signals  DEMO_TB.GTP_X1Y0_top_i.GTP_X1Y0_i.tile0_GTP_X1Y0_i.GTPRESET0_IN
  waveform  add  -signals  DEMO_TB.GTP_X1Y0_top_i.GTP_X1Y0_i.tile0_GTP_X1Y0_i.PLLLKDET0_OUT
  waveform  add  -signals  DEMO_TB.GTP_X1Y0_top_i.GTP_X1Y0_i.tile0_GTP_X1Y0_i.RESETDONE0_OUT
  waveform  add  -label Receive_Ports_-_RX_Data_Path_interface  -comment  Receive_Ports_-_RX_Data_Path_interface
  waveform  add  -signals  DEMO_TB.GTP_X1Y0_top_i.GTP_X1Y0_i.tile0_GTP_X1Y0_i.RXDATA0_OUT
  waveform  add  -signals  DEMO_TB.GTP_X1Y0_top_i.GTP_X1Y0_i.tile0_GTP_X1Y0_i.RXRECCLK0_OUT
  waveform  add  -signals  DEMO_TB.GTP_X1Y0_top_i.GTP_X1Y0_i.tile0_GTP_X1Y0_i.RXRECCLK1_OUT
  waveform  add  -signals  DEMO_TB.GTP_X1Y0_top_i.GTP_X1Y0_i.tile0_GTP_X1Y0_i.RXRESET0_IN
  waveform  add  -signals  DEMO_TB.GTP_X1Y0_top_i.GTP_X1Y0_i.tile0_GTP_X1Y0_i.RXUSRCLK0_IN
  waveform  add  -signals  DEMO_TB.GTP_X1Y0_top_i.GTP_X1Y0_i.tile0_GTP_X1Y0_i.RXUSRCLK20_IN
  waveform  add  -label Receive_Ports_-_RX_Driver,OOB_signalling,Coupling_and_Eq.,CDR  -comment  Receive_Ports_-_RX_Driver,OOB_signalling,Coupling_and_Eq.,CDR
  waveform  add  -signals  DEMO_TB.GTP_X1Y0_top_i.GTP_X1Y0_i.tile0_GTP_X1Y0_i.RXCDRRESET0_IN
  waveform  add  -signals  DEMO_TB.GTP_X1Y0_top_i.GTP_X1Y0_i.tile0_GTP_X1Y0_i.RXN0_IN
  waveform  add  -signals  DEMO_TB.GTP_X1Y0_top_i.GTP_X1Y0_i.tile0_GTP_X1Y0_i.RXP0_IN
  waveform  add  -label Receive_Ports_-_RX_Elastic_Buffer_and_Phase_Alignment  -comment  Receive_Ports_-_RX_Elastic_Buffer_and_Phase_Alignment
  waveform  add  -signals  DEMO_TB.GTP_X1Y0_top_i.GTP_X1Y0_i.tile0_GTP_X1Y0_i.RXBUFRESET0_IN
  waveform  add  -signals  DEMO_TB.GTP_X1Y0_top_i.GTP_X1Y0_i.tile0_GTP_X1Y0_i.RXBUFSTATUS0_OUT
  waveform  add  -label Shared_Ports_-_Dynamic_Reconfiguration_Port_(DRP)  -comment  Shared_Ports_-_Dynamic_Reconfiguration_Port_(DRP)
  waveform  add  -signals  DEMO_TB.GTP_X1Y0_top_i.GTP_X1Y0_i.tile0_GTP_X1Y0_i.DADDR_IN
  waveform  add  -signals  DEMO_TB.GTP_X1Y0_top_i.GTP_X1Y0_i.tile0_GTP_X1Y0_i.DCLK_IN
  waveform  add  -signals  DEMO_TB.GTP_X1Y0_top_i.GTP_X1Y0_i.tile0_GTP_X1Y0_i.DEN_IN
  waveform  add  -signals  DEMO_TB.GTP_X1Y0_top_i.GTP_X1Y0_i.tile0_GTP_X1Y0_i.DI_IN
  waveform  add  -signals  DEMO_TB.GTP_X1Y0_top_i.GTP_X1Y0_i.tile0_GTP_X1Y0_i.DRDY_OUT
  waveform  add  -signals  DEMO_TB.GTP_X1Y0_top_i.GTP_X1Y0_i.tile0_GTP_X1Y0_i.DRPDO_OUT
  waveform  add  -signals  DEMO_TB.GTP_X1Y0_top_i.GTP_X1Y0_i.tile0_GTP_X1Y0_i.DWE_IN
  waveform  add  -label TX/RX_Datapath_Ports  -comment  TX/RX_Datapath_Ports
  waveform  add  -signals  DEMO_TB.GTP_X1Y0_top_i.GTP_X1Y0_i.tile0_GTP_X1Y0_i.GTPCLKOUT0_OUT
  waveform  add  -label Transmit_Ports_-_TX_Data_Path_interface  -comment  Transmit_Ports_-_TX_Data_Path_interface
  waveform  add  -signals  DEMO_TB.GTP_X1Y0_top_i.GTP_X1Y0_i.tile0_GTP_X1Y0_i.TXUSRCLK0_IN
  waveform  add  -signals  DEMO_TB.GTP_X1Y0_top_i.GTP_X1Y0_i.tile0_GTP_X1Y0_i.TXUSRCLK20_IN

  console submit -using simulator -wait no "run 50 us"

