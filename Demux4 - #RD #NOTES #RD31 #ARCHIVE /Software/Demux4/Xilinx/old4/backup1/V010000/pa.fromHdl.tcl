
# PlanAhead Launch Script for Pre-Synthesis Floorplanning, created by Project Navigator

create_project -name Demux4 -dir "C:/Ali/Projects/RD31-Demux4/Software/Xilinx/V010000/planAhead_run_1" -part xc6slx45tfgg484-3
set_param project.pinAheadLayout yes
set srcset [get_property srcset [current_run -impl]]
set_property target_constrs_file "C:/Ali/Projects/RD31-Demux4/Software/Xilinx/V010000/Demux4.ucf" [current_fileset -constrset]
set hdlfile [add_files [list {HDL_Cores/SDISERDES/hdl/fly_vert.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/SDISERDES/hdl/fly_horz.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/SDISERDES/hdl/fly_fsm.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/SDISERDES/hdl/fly_field.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/SDISERDES/hdl/trs_detect.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/SDISERDES/hdl/flywheel.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/SDISERDES/hdl/edh_crc16.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/SDISERDES/hdl/autodetect.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/SDISERDES/hdl/video_decode.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/SDISERDES/hdl/smpte_encoder.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/SDISERDES/hdl/mux12_wide.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/SDISERDES/hdl/hdsdi_crc2.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/SDISERDES/hdl/edh_tx.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/SDISERDES/hdl/edh_rx.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/SDISERDES/hdl/edh_loc.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/SDISERDES/hdl/edh_flags.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/SDISERDES/hdl/edh_errcnt.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/SDISERDES/hdl/edh_crc.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/SDISERDES/hdl/dru_rot20.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/SDISERDES/hdl/dru_maskencoder.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/SDISERDES/hdl/dru_control.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/SDISERDES/hdl/anc_rx.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
add_files [list {ipcore_dir/SDI_Core/dru/dru.ngc}]
set hdlfile [add_files [list {HDL_Cores/SDISERDES/hdl/v6gtx_sdi_rate_detect.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/SDISERDES/hdl/usrclk_pll.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/SDISERDES/hdl/triple_sdi_transport_detect.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/SDISERDES/hdl/triple_sdi_rx_autorate.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/SDISERDES/hdl/SMPTE425_B_demux2.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/SDISERDES/hdl/SMPTE352_vpid_insert.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/SDISERDES/hdl/SMPTE352_vpid_capture.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/SDISERDES/hdl/sdi_bitrep_20b.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/SDISERDES/hdl/s6gtp_sdi_rx_reset.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/SDISERDES/hdl/s6gtp_sdi_drp_control.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/SDISERDES/hdl/multi_sdi_framer.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/SDISERDES/hdl/multi_sdi_encoder.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/SDISERDES/hdl/multi_sdi_decoder.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/SDISERDES/hdl/hdsdi_rx_crc.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/SDISERDES/hdl/hdsdi_insert_ln.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/SDISERDES/hdl/hdsdi_insert_crc.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/SDISERDES/hdl/edh_processor.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/SDISERDES/hdl/dru_bshift10to10.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/SDISERDES/hdl/dru.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/Demux/Xilinx/Verilog/sync_one_shot.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/Demux/Xilinx/Verilog/fifo_28x16.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/SDISERDES/hdl/trsgen.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/SDISERDES/hdl/triple_sdi_vpid_insert.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/SDISERDES/hdl/triple_sdi_tx_output_20b.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/SDISERDES/hdl/triple_sdi_rx_s6gtp.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/SDISERDES/hdl/triple_sdi_reset.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/SDISERDES/hdl/s6gtp_sdi_control.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/SDISERDES/hdl/gtp_usrclk_gen_pll.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/GTP/gtp_x0y0_tile.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/Demux/Xilinx/Verilog/demux_tim.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/Demux/Xilinx/Verilog/data_extr.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/Demux/Xilinx/Verilog/aud_fifos.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/Demux/Xilinx/Verilog/audio_det.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/SDISERDES/hdl/s6_triple_sdi_rxtx_top.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/GTP/gtp_x0y0.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/Demux/Xilinx/Verilog/hd_audio_demux_data.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/Demux/Xilinx/Verilog/hd_audio_demux_contr.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/SDISERDES/SDI_Core.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/SDI/sdi_tx_control.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/GTP/GTP_X0Y0_WRP.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/Demux/Xilinx/Verilog/hd_demux_xlx.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/Control/spi.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/AES/mclkSync.v}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/AES/I2S_clk_gen_cuz.vhd}]]
set_property file_type VHDL $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/AES/I2S_48_par_ser_reva.vhd}]]
set_property file_type VHDL $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {HDL_Cores/AES/i2sx4_aes.vhd}]]
set_property file_type VHDL $hdlfile
set_property library work $hdlfile
set hdlfile [add_files [list {Demux4.vf}]]
set_property file_type Verilog $hdlfile
set_property library work $hdlfile
set_property top Demux4 $srcset
add_files [list {Demux4.ucf}] -fileset [get_property constrset [current_run]]
add_files [list {C:/Ali/Projects/RD31-Demux4/Software/Xilinx/V010000/ipcore_dir/SDI_Core/ucf/s6_triple_sdi_rxtx_top.ucf}] -fileset [get_property constrset [current_run]]
add_files [list {C:/Ali/Projects/RD31-Demux4/Software/Xilinx/V010000/ipcore_dir/GTP_X0Y0/example_design/gtp_attributes.ucf}] -fileset [get_property constrset [current_run]]
add_files [list {C:/Ali/Projects/RD31-Demux4/Software/Xilinx/V010000/ipcore_dir/GTP_X0Y0/example_design/GTP_X0Y0_top.ucf}] -fileset [get_property constrset [current_run]]
add_files [list {C:/Ali/Projects/RD31-Demux4/Software/Xilinx/V010000/HDL_Cores/Demux/Xilinx/3G_audio_demux.ucf}] -fileset [get_property constrset [current_run]]
open_rtl_design -part xc6slx45tfgg484-3
