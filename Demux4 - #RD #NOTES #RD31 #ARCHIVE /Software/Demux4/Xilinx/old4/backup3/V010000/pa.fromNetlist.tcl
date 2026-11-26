
# PlanAhead Launch Script for Post-Synthesis pin planning, created by Project Navigator

create_project -name Demux4 -dir "C:/Ali/Projects/RD31-Demux4/Software/Xilinx/V010000/planAhead_run_1" -part xc6slx45tfgg484-3
set_property design_mode GateLvl [get_property srcset [current_run -impl]]
set_property edif_top_file "C:/Ali/Projects/RD31-Demux4/Software/Xilinx/V010000/Demux4.ngc" [ get_property srcset [ current_run ] ]
add_files -norecurse { {C:/Ali/Projects/RD31-Demux4/Software/Xilinx/V010000} {ipcore_dir/SDI_Core/dru} }
set_param project.pinAheadLayout  yes
set_property target_constrs_file "C:/Ali/Projects/RD31-Demux4/Software/Xilinx/V010000/Demux4.ucf" [current_fileset -constrset]
add_files [list {Demux4.ucf}] -fileset [get_property constrset [current_run]]
add_files [list {C:/Ali/Projects/RD31-Demux4/Software/Xilinx/V010000/ipcore_dir/SDI_Core/ucf/s6_triple_sdi_rxtx_top.ucf}] -fileset [get_property constrset [current_run]]
add_files [list {C:/Ali/Projects/RD31-Demux4/Software/Xilinx/V010000/ipcore_dir/GTP_X0Y0/example_design/gtp_attributes.ucf}] -fileset [get_property constrset [current_run]]
add_files [list {C:/Ali/Projects/RD31-Demux4/Software/Xilinx/V010000/ipcore_dir/GTP_X0Y0/example_design/GTP_X0Y0_top.ucf}] -fileset [get_property constrset [current_run]]
add_files [list {C:/Ali/Projects/RD31-Demux4/Software/Xilinx/V010000/HDL_Cores/Demux/Xilinx/3G_audio_demux.ucf}] -fileset [get_property constrset [current_run]]
link_design
