#3g 6.734
create_clock	-period 6.734 \
					-name RECEIVER_PCLK_PLL_3G \
					[get_ports {RCVR_PCLK}]

#SD clock 37.04
create_clock [get_ports {RCVR_PCLK}] \
				-add \
				-period 37 \
				-name RECEIVER_PCLK_PLL_SD
					
					
					
									 
##### audio clocks 3G-SDI	##########			
		# mclk
#create_clock	-period 81.38 \
					-name PLL1705_AUDIO_CLOCK \
					[get_ports {PLL1705_AUDIO_CLOCK}]

			
create_generated_clock [get_ports {AUDIO_CLOCK}] \
		-name PLL1705_AUDIO_CLOCK_3G \
		-source [get_ports {RCVR_PCLK}] \
		-divide_by 12 \
		-duty_cycle 50 \
		-master_clock [get_clocks {RECEIVER_PCLK_PLL_3G}]			
		
		# lrclk
create_generated_clock [get_nets {inst10|i2s_clk_gen_cuz_inst|FSYNCH}] \
		-name lrclk_3G \
		-source [get_ports {AUDIO_CLOCK}] \
		-divide_by 256 \
		-duty_cycle 50 \
		-master_clock [get_clocks {PLL1705_AUDIO_CLOCK_3G}]

		# lrclk IngressVideo group detect
create_generated_clock [get_nets {inst10|i2s_clk_gen_cuz_audiostatus_inst|FSYNCH}] \
		-name lrclk_groupdet_3G \
		-source [get_ports {AUDIO_CLOCK}] \
		-divide_by 256 \
		-duty_cycle 50 \
		-master_clock [get_clocks {PLL1705_AUDIO_CLOCK_3G}]

		# sclk
create_generated_clock [get_nets {inst10|i2s_clk_gen_cuz_inst|SCLK}] \
		-name sclk_3G \
		-divide_by 4 \
		-source [get_ports {AUDIO_CLOCK}] \
		-duty_cycle 50 \
		-master_clock [get_clocks {PLL1705_AUDIO_CLOCK_3G}]

##### audio clocks SD-SDI	##########			
		# mclk
#create_clock	-period 81.38 \
					-name PLL1705_AUDIO_CLOCK \
					[get_ports {PLL1705_AUDIO_CLOCK}]

			
create_generated_clock [get_ports {AUDIO_CLOCK}] \
		-add \
		-name PLL1705_AUDIO_CLOCK_SD \
		-source [get_ports {RCVR_PCLK}] \
		-divide_by 2 \
		-duty_cycle 50 \
		-master_clock [get_clocks {RECEIVER_PCLK_PLL_SD}]			
		
		# lrclk
create_generated_clock [get_nets {inst10|i2s_clk_gen_cuz_inst|FSYNCH}] \
		-add \
		-name lrclk_SD \
		-source [get_ports {AUDIO_CLOCK}] \
		-divide_by 256 \
		-duty_cycle 50 \
		-master_clock [get_clocks {PLL1705_AUDIO_CLOCK_SD}]

		# lrclk IngressVideo Group Detect
create_generated_clock [get_nets {inst10|i2s_clk_gen_cuz_audiostatus_inst|FSYNCH}] \
		-add \
		-name lrclk_groupdet_SD \
		-source [get_ports {AUDIO_CLOCK}] \
		-divide_by 256 \
		-duty_cycle 50 \
		-master_clock [get_clocks {PLL1705_AUDIO_CLOCK_SD}]

		
		
		# sclk
create_generated_clock [get_nets {inst10|i2s_clk_gen_cuz_inst|SCLK}] \
		-add \
		-name sclk_SD \
		-divide_by 4 \
		-source [get_ports {AUDIO_CLOCK}] \
		-duty_cycle 50 \
		-master_clock [get_clocks {PLL1705_AUDIO_CLOCK_SD}]

##### end of audio clocks #######

set_clock_groups \
	-exclusive \
	-group [get_clocks {RECEIVER_PCLK_PLL_3G lrclk_3G lrclk_groupdet_3G sclk_3G PLL1705_AUDIO_CLOCK_3G}] \
	-group [get_clocks {RECEIVER_PCLK_PLL_SD lrclk_SD lrclk_groupdet_SD sclk_SD PLL1705_AUDIO_CLOCK_SD}]
				 
				 
# set false path for 3G pclk to sd audio demux block
set_false_path -from [get_clocks {RECEIVER_PCLK_PLL_3G}] \
					-to [get_registers {demux16:inst13*}]

set_false_path -from [get_clocks {RECEIVER_PCLK_PLL_3G}] \
					-to [get_registers {IngressVideo:inst10|sd_demux:sd_demux_inst*}]				
