	.module mode5.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\AMS8-5\v2200\mode5.c
	.dbfunc e MODE5_SOURCE_INCREMENT _MODE5_SOURCE_INCREMENT fV
	.area  func_lit(rom, con, rel)
L278:
	.word `L5
	.word `L18
	.word `L31
	.word `L44
	.word `L57
	.word `L70
	.word `L83
	.word `L96
	.word `L109
	.word `L122
	.word `L135
	.word `L148
	.word `L161
	.word `L174
	.word `L187
	.word `L200
	.word `L213
	.word `L226
	.word `L239
	.word `L252
	.word `L265
	.area text(rom, con, rel)
	.even
_MODE5_SOURCE_INCREMENT::
	.dbline -1
	.dbline 74
; #include "common.h"
; 
; unsigned char SAVE_MODE5_SOURCE(unsigned char data);
; unsigned char MODE5_SOURCE_CHANGE(unsigned char input_source);
; 
; extern unsigned char mode5_input_source;
; extern unsigned char source;
; extern unsigned char aes75_enabled, aes110_enabled, analog_enabled;
; extern unsigned char sdi12_enabled, sdi34_enabled;
; extern unsigned char sdi56_enabled, sdi78_enabled;//Ali-Add
; extern unsigned char inputs_enabled;
; extern unsigned char refresh;
; extern unsigned char screen, screen_display;
; extern unsigned char audio_source_max, audio_source_min;
; extern unsigned char analog_available;
; extern unsigned char mode;
; extern unsigned char mode5_setup;
; extern unsigned char input_refresh;
; extern unsigned int activity_counter;
; extern unsigned char communication_mode;
; extern unsigned char preset;
; extern unsigned char input;
; extern unsigned char preset_tally;
; extern unsigned char input_number;
; extern unsigned char preset_selector;
; extern unsigned int communication_monitor_counter;
; extern unsigned char preset_index;
; extern unsigned char command1, command2;
; extern unsigned char mix_channelsA_Ldata;
; extern unsigned char mix_channelsB_Ldata;
; extern unsigned char mix_channelsC_Ldata;
; extern unsigned char mix_channelsD_Ldata;
; extern unsigned char mix_channelsA_Rdata;
; extern unsigned char mix_channelsB_Rdata;
; extern unsigned char mix_channelsC_Rdata;
; extern unsigned char mix_channelsD_Rdata;
; extern unsigned char user_change;
; extern unsigned char s_input_number;
; extern unsigned char information_refresh;
; extern unsigned char communication_refresh;
; extern unsigned char HD_SD;
; 
; extern char InputSources[];
; extern char presets[];
; extern char line2[];
; 
; extern void STORE_MIX_CHANNELS_VALUESA_L(unsigned char data1);
; extern void STORE_MIX_CHANNELS_VALUESB_L(unsigned char data1);
; extern void STORE_MIX_CHANNELS_VALUESC_L(unsigned char data1);
; extern void STORE_MIX_CHANNELS_VALUESD_L(unsigned char data1);
; 
; extern void STORE_MIX_CHANNELS_VALUESA_R(unsigned char data1);
; extern void STORE_MIX_CHANNELS_VALUESB_R(unsigned char data1);
; extern void STORE_MIX_CHANNELS_VALUESC_R(unsigned char data1);
; extern void STORE_MIX_CHANNELS_VALUESD_R(unsigned char data1);
; 
; extern void REFRESH_MIX_OUTPUT_LEDSA_L(void);
; extern void REFRESH_MIX_OUTPUT_LEDSB_L(void);
; extern void REFRESH_MIX_OUTPUT_LEDSC_L(void);
; extern void REFRESH_MIX_OUTPUT_LEDSD_L(void);
; 
; extern void REFRESH_MIX_OUTPUT_LEDSA_R(void);
; extern void REFRESH_MIX_OUTPUT_LEDSB_R(void);
; extern void REFRESH_MIX_OUTPUT_LEDSC_R(void);
; extern void REFRESH_MIX_OUTPUT_LEDSD_R(void);
; 
; extern void SAVE_INPUT_SOURCE_INFORMATION(void);
; extern void PROCESS_AUDIO_SOURCE(unsigned char audio_source1);
; extern void PROCESS_PRESET_SOURCES(void);
; extern unsigned char OUTPUT_LEDS(unsigned char data, unsigned char mask);
; 		 			
; /***************************************************************************/
; void MODE5_SOURCE_INCREMENT(void)
; {
	.dbline 75
;  preset_tally = 0;				 // no presets
	clr R2
	sts _preset_tally,R2
	.dbline 77
;  
;  switch(source){
	lds R16,_source
	clr R17
	cpi R16,10
	ldi R30,0
	cpc R17,R30
	brge X219
	xjmp L2
X219:
X0:
	ldi R24,30
	ldi R25,0
	cp R24,R16
	cpc R25,R17
	brge X220
	xjmp L2
X220:
X1:
	ldi R24,<L278
	ldi R25,>L278
	movw R30,R16
	sbiw R30,10
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	elpm R2,Z+
	elpm R3,Z
	movw R30,R2
	 ijmp
X2:
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\AMS8-5\v2200\mode5.c
	.dbline 77
L5:
	.dbline 79
;  	 case SET1_ANALOG:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L6
X3:
	.dbline 79
	.dbline 80
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 81
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 82
; 			 }
	xjmp L3
L6:
	.dbline 83
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L8
X4:
	.dbline 83
	.dbline 84
; 		 	 source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 85
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 86
; 			 }
	xjmp L3
L8:
	.dbline 88
; //Ali-Rem		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L10
X5:
	lds R24,_audio_source_max
	cpi R24,7
	brne L10
X6:
	.dbline 88
	.dbline 89
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 90
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 91
; 			  }
	xjmp L3
L10:
	.dbline 93
; //Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L12
X7:
	lds R24,_audio_source_max
	cpi R24,7
	brne L12
X8:
	.dbline 93
	.dbline 94
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 95
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 96
; 			  }
	xjmp L3
L12:
	.dbline 98
; //Ali-Add Start
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L14
X9:
	lds R24,_audio_source_max
	cpi R24,7
	brne L14
X10:
	.dbline 98
	.dbline 99
; 		 	  source = SET1_SDI56;
	ldi R24,15
	sts _source,R24
	.dbline 100
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 101
; 			  }
	xjmp L3
L14:
	.dbline 102
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L16
X11:
	lds R24,_audio_source_max
	cpi R24,7
	brne L16
X12:
	.dbline 102
	.dbline 103
; 		 	  source = SET1_SDI78;
	ldi R24,16
	sts _source,R24
	.dbline 104
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 105
; 			  }
	xjmp L3
L16:
	.dbline 107
; //Ali-Add end
; 		 else{
	.dbline 108
; 	        source = SET2_ANALOG;
	ldi R24,17
	sts _source,R24
	.dbline 109
; 			mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 110
; 			}
	.dbline 111
; 		 break;
	xjmp L3
L18:
	.dbline 114
; 
; 	  case SET1_AES75:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L19
X13:
	.dbline 114
	.dbline 115
; 		 	source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 116
; 			mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 117
; 			}
	xjmp L3
L19:
	.dbline 119
; //Ali-Rem		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L21
X14:
	lds R24,_audio_source_max
	cpi R24,7
	brne L21
X15:
	.dbline 119
	.dbline 120
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 121
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 122
; 			 }
	xjmp L3
L21:
	.dbline 124
; //Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L23
X16:
	lds R24,_audio_source_max
	cpi R24,7
	brne L23
X17:
	.dbline 124
	.dbline 125
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 126
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 127
; 			 }
	xjmp L3
L23:
	.dbline 129
; //Ali-Add Start
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L25
X18:
	lds R24,_audio_source_max
	cpi R24,7
	brne L25
X19:
	.dbline 129
	.dbline 130
; 		 	  source = SET1_SDI56;
	ldi R24,15
	sts _source,R24
	.dbline 131
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 132
; 			  }
	xjmp L3
L25:
	.dbline 133
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L27
X20:
	lds R24,_audio_source_max
	cpi R24,7
	brne L27
X21:
	.dbline 133
	.dbline 134
; 		 	  source = SET1_SDI78;
	ldi R24,16
	sts _source,R24
	.dbline 135
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 136
; 			  }
	xjmp L3
L27:
	.dbline 138
; //Ali-Add end
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L29
X22:
	lds R24,_analog_available
	cpi R24,1
	brne L29
X23:
	.dbline 138
	.dbline 139
; 		 	  source = SET2_ANALOG;
	ldi R24,17
	sts _source,R24
	.dbline 140
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 141
; 			 }
	xjmp L3
L29:
	.dbline 142
; 		 else{
	.dbline 143
; 		 	  source = SET2_AES75;
	ldi R24,18
	sts _source,R24
	.dbline 144
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 145
; 			  }
	.dbline 146
; 		 break;
	xjmp L3
L31:
	.dbline 150
; 
; 	 case SET1_AES110:
; //Ali-Rem		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L32
X24:
	lds R24,_audio_source_max
	cpi R24,7
	brne L32
X25:
	.dbline 150
	.dbline 151
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 152
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 153
; 			  }
	xjmp L3
L32:
	.dbline 155
; //Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L34
X26:
	lds R24,_audio_source_max
	cpi R24,7
	brne L34
X27:
	.dbline 155
	.dbline 156
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 157
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 158
; 			  }
	xjmp L3
L34:
	.dbline 160
; //Ali-Add Start
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L36
X28:
	lds R24,_audio_source_max
	cpi R24,7
	brne L36
X29:
	.dbline 160
	.dbline 161
; 		 	  source = SET1_SDI56;
	ldi R24,15
	sts _source,R24
	.dbline 162
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 163
; 			  }
	xjmp L3
L36:
	.dbline 164
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L38
X30:
	lds R24,_audio_source_max
	cpi R24,7
	brne L38
X31:
	.dbline 164
	.dbline 165
; 		 	  source = SET1_SDI78;
	ldi R24,16
	sts _source,R24
	.dbline 166
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 167
; 			  }
	xjmp L3
L38:
	.dbline 169
; //Ali-Add end
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L40
X32:
	lds R24,_analog_available
	cpi R24,1
	brne L40
X33:
	.dbline 169
	.dbline 170
; 		 	  source = SET2_ANALOG;
	ldi R24,17
	sts _source,R24
	.dbline 171
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 172
; 			  }
	xjmp L3
L40:
	.dbline 173
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L42
X34:
	.dbline 173
	.dbline 174
; 		 	  source = SET2_AES75;
	ldi R24,18
	sts _source,R24
	.dbline 175
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 176
; 			  }
	xjmp L3
L42:
	.dbline 177
; 		 else{
	.dbline 178
; 		 	 source = SET2_AES110;
	ldi R24,19
	sts _source,R24
	.dbline 179
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 180
; 			 }
	.dbline 181
; 		 break;
	xjmp L3
L44:
	.dbline 185
; 		 
; 	 case SET1_SDI12:
; //Ali-Rem		 if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L45
X35:
	lds R24,_audio_source_max
	cpi R24,7
	brne L45
X36:
	.dbline 185
	.dbline 186
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 187
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 188
; 			  }
	xjmp L3
L45:
	.dbline 190
; //Ali-Add Start
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L47
X37:
	lds R24,_audio_source_max
	cpi R24,7
	brne L47
X38:
	.dbline 190
	.dbline 191
; 		 	  source = SET1_SDI56;
	ldi R24,15
	sts _source,R24
	.dbline 192
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 193
; 			  }
	xjmp L3
L47:
	.dbline 194
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L49
X39:
	lds R24,_audio_source_max
	cpi R24,7
	brne L49
X40:
	.dbline 194
	.dbline 195
; 		 	  source = SET1_SDI78;
	ldi R24,16
	sts _source,R24
	.dbline 196
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 197
; 			  }
	xjmp L3
L49:
	.dbline 199
; //Ali-Add end
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L51
X41:
	lds R24,_analog_available
	cpi R24,1
	brne L51
X42:
	.dbline 199
	.dbline 200
; 		 	  source = SET2_ANALOG;
	ldi R24,17
	sts _source,R24
	.dbline 201
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 202
; 			  }
	xjmp L3
L51:
	.dbline 203
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L53
X43:
	.dbline 203
	.dbline 204
; 		 	 source = SET2_AES75;
	ldi R24,18
	sts _source,R24
	.dbline 205
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 206
; 			 }
	xjmp L3
L53:
	.dbline 207
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L55
X44:
	.dbline 207
	.dbline 208
; 		 	  source = SET2_AES110;
	ldi R24,19
	sts _source,R24
	.dbline 209
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 210
; 			  }
	xjmp L3
L55:
	.dbline 211
; 		 else{
	.dbline 212
; 		 	  source = SET2_SDI12;
	ldi R24,20
	sts _source,R24
	.dbline 213
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 214
; 			  }
	.dbline 215
; 		 break;
	xjmp L3
L57:
	.dbline 219
; 
; 	 case SET1_SDI34:
; //Ali-Add Start
; 		 if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L58
X45:
	lds R24,_audio_source_max
	cpi R24,7
	brne L58
X46:
	.dbline 219
	.dbline 220
; 		 	  source = SET1_SDI56;
	ldi R24,15
	sts _source,R24
	.dbline 221
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 222
; 			  }
	xjmp L3
L58:
	.dbline 223
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L60
X47:
	lds R24,_audio_source_max
	cpi R24,7
	brne L60
X48:
	.dbline 223
	.dbline 224
; 		 	  source = SET1_SDI78;
	ldi R24,16
	sts _source,R24
	.dbline 225
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 226
; 			  }
	xjmp L3
L60:
	.dbline 229
; //Ali-Add end
; //Ali-Rem		 if ((analog_enabled == YES) && (analog_available == YES)){
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){ //Ali-Add
	lds R24,_analog_enabled
	cpi R24,1
	brne L62
X49:
	lds R24,_analog_available
	cpi R24,1
	brne L62
X50:
	.dbline 229
	.dbline 230
; 		 	  source = SET2_ANALOG;
	ldi R24,17
	sts _source,R24
	.dbline 231
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 232
; 			  }
	xjmp L3
L62:
	.dbline 233
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L64
X51:
	.dbline 233
	.dbline 234
; 		 	 source = SET2_AES75;
	ldi R24,18
	sts _source,R24
	.dbline 235
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 236
; 			 }
	xjmp L3
L64:
	.dbline 237
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L66
X52:
	.dbline 237
	.dbline 238
; 		 	  source = SET2_AES110;
	ldi R24,19
	sts _source,R24
	.dbline 239
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 240
; 			  }
	xjmp L3
L66:
	.dbline 242
; //Ali-Rem		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L68
X53:
	lds R24,_audio_source_max
	cpi R24,7
	brne L68
X54:
	.dbline 242
	.dbline 243
; 		 	  source = SET2_SDI12;
	ldi R24,20
	sts _source,R24
	.dbline 244
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 245
; 			  }
	xjmp L3
L68:
	.dbline 246
; 		 else{
	.dbline 247
; 		 	  source = SET2_SDI34;
	ldi R24,21
	sts _source,R24
	.dbline 248
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 249
; 			  }
	.dbline 250
; 		 break;
	xjmp L3
L70:
	.dbline 254
; 
; //Ali-Add Start
; 	 case SET1_SDI56:
; 		 if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L71
X55:
	lds R24,_audio_source_max
	cpi R24,7
	brne L71
X56:
	.dbline 254
	.dbline 255
; 		 	  source = SET1_SDI78;
	ldi R24,16
	sts _source,R24
	.dbline 256
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 257
; 			  }
	xjmp L3
L71:
	.dbline 258
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L73
X57:
	lds R24,_analog_available
	cpi R24,1
	brne L73
X58:
	.dbline 258
	.dbline 259
; 		 	  source = SET2_ANALOG;
	ldi R24,17
	sts _source,R24
	.dbline 260
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 261
; 			  }
	xjmp L3
L73:
	.dbline 262
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L75
X59:
	.dbline 262
	.dbline 263
; 		 	 source = SET2_AES75;
	ldi R24,18
	sts _source,R24
	.dbline 264
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 265
; 			 }
	xjmp L3
L75:
	.dbline 266
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L77
X60:
	.dbline 266
	.dbline 267
; 		 	  source = SET2_AES110;
	ldi R24,19
	sts _source,R24
	.dbline 268
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 269
; 			  }
	xjmp L3
L77:
	.dbline 270
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L79
X61:
	lds R24,_audio_source_max
	cpi R24,7
	brne L79
X62:
	.dbline 270
	.dbline 271
; 		 	  source = SET2_SDI12;
	ldi R24,20
	sts _source,R24
	.dbline 272
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 273
; 			  }
	xjmp L3
L79:
	.dbline 274
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L81
X63:
	lds R24,_audio_source_max
	cpi R24,7
	brne L81
X64:
	.dbline 274
	.dbline 275
; 		 	  source = SET2_SDI34;
	ldi R24,21
	sts _source,R24
	.dbline 276
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 277
; 			  }
	xjmp L3
L81:
	.dbline 278
; 		 else{
	.dbline 279
; 		 	  source = SET2_SDI56;
	ldi R24,22
	sts _source,R24
	.dbline 280
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 281
; 			  }
	.dbline 282
; 		 break;
	xjmp L3
L83:
	.dbline 285
; 
; 	 case SET1_SDI78:
; 		 if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L84
X65:
	lds R24,_analog_available
	cpi R24,1
	brne L84
X66:
	.dbline 285
	.dbline 286
; 		 	  source = SET2_ANALOG;
	ldi R24,17
	sts _source,R24
	.dbline 287
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 288
; 			  }
	xjmp L3
L84:
	.dbline 289
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L86
X67:
	.dbline 289
	.dbline 290
; 		 	 source = SET2_AES75;
	ldi R24,18
	sts _source,R24
	.dbline 291
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 292
; 			 }
	xjmp L3
L86:
	.dbline 293
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L88
X68:
	.dbline 293
	.dbline 294
; 		 	  source = SET2_AES110;
	ldi R24,19
	sts _source,R24
	.dbline 295
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 296
; 			  }
	xjmp L3
L88:
	.dbline 297
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L90
X69:
	lds R24,_audio_source_max
	cpi R24,7
	brne L90
X70:
	.dbline 297
	.dbline 298
; 		 	  source = SET2_SDI12;
	ldi R24,20
	sts _source,R24
	.dbline 299
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 300
; 			  }
	xjmp L3
L90:
	.dbline 301
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L92
X71:
	lds R24,_audio_source_max
	cpi R24,7
	brne L92
X72:
	.dbline 301
	.dbline 302
; 		 	  source = SET2_SDI34;
	ldi R24,21
	sts _source,R24
	.dbline 303
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 304
; 			  }
	xjmp L3
L92:
	.dbline 305
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L94
X73:
	lds R24,_audio_source_max
	cpi R24,7
	brne L94
X74:
	.dbline 305
	.dbline 306
; 		 	  source = SET2_SDI56;
	ldi R24,22
	sts _source,R24
	.dbline 307
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 308
; 			  }
	xjmp L3
L94:
	.dbline 309
; 		 else{
	.dbline 310
; 		 	  source = SET2_SDI78;
	ldi R24,23
	sts _source,R24
	.dbline 311
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 312
; 			  }
	.dbline 313
; 		 break;
	xjmp L3
L96:
	.dbline 317
; //Ali-Add End
; 
;      case SET2_ANALOG:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L97
X75:
	.dbline 317
	.dbline 318
; 		 	 source = SET2_AES75;
	ldi R24,18
	sts _source,R24
	.dbline 319
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 320
; 			 }
	xjmp L3
L97:
	.dbline 321
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L99
X76:
	.dbline 321
	.dbline 322
; 		 	  source = SET2_AES110;
	ldi R24,19
	sts _source,R24
	.dbline 323
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 324
; 			  }			  
	xjmp L3
L99:
	.dbline 326
; //Ali-Rem		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L101
X77:
	lds R24,_audio_source_max
	cpi R24,7
	brne L101
X78:
	.dbline 326
	.dbline 327
; 		 	  source = SET2_SDI12;
	ldi R24,20
	sts _source,R24
	.dbline 328
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 329
; 			  }
	xjmp L3
L101:
	.dbline 331
; //Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L103
X79:
	lds R24,_audio_source_max
	cpi R24,7
	brne L103
X80:
	.dbline 331
	.dbline 332
; 		 	  source = SET2_SDI34;
	ldi R24,21
	sts _source,R24
	.dbline 333
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 334
; 			  }
	xjmp L3
L103:
	.dbline 336
; //Ali-Add Start
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L105
X81:
	lds R24,_audio_source_max
	cpi R24,7
	brne L105
X82:
	.dbline 336
	.dbline 337
; 		 	  source = SET2_SDI56;
	ldi R24,22
	sts _source,R24
	.dbline 338
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 339
; 			  }
	xjmp L3
L105:
	.dbline 340
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L107
X83:
	lds R24,_audio_source_max
	cpi R24,7
	brne L107
X84:
	.dbline 340
	.dbline 341
; 		 	  source = SET2_SDI78;
	ldi R24,23
	sts _source,R24
	.dbline 342
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 343
; 			  }
	xjmp L3
L107:
	.dbline 345
; //Ali-Add End
; 		 else{
	.dbline 346
; 	          source = SET3_ANALOG;
	ldi R24,24
	sts _source,R24
	.dbline 347
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 348
; 			  }
	.dbline 349
; 		 break;
	xjmp L3
L109:
	.dbline 352
; 
; 	  case SET2_AES75:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L110
X85:
	.dbline 352
	.dbline 353
; 		 	 source = SET2_AES110;
	ldi R24,19
	sts _source,R24
	.dbline 354
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 355
; 			 }
	xjmp L3
L110:
	.dbline 357
; //Ali-Rem		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L112
X86:
	lds R24,_audio_source_max
	cpi R24,7
	brne L112
X87:
	.dbline 357
	.dbline 358
; 		 	  source = SET2_SDI12;
	ldi R24,20
	sts _source,R24
	.dbline 359
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 360
; 			  }
	xjmp L3
L112:
	.dbline 362
; //Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L114
X88:
	lds R24,_audio_source_max
	cpi R24,7
	brne L114
X89:
	.dbline 362
	.dbline 363
; 		 	  source = SET2_SDI34;
	ldi R24,21
	sts _source,R24
	.dbline 364
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 365
; 			  }
	xjmp L3
L114:
	.dbline 367
; //Ali-Add Start
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L116
X90:
	lds R24,_audio_source_max
	cpi R24,7
	brne L116
X91:
	.dbline 367
	.dbline 368
; 		 	  source = SET2_SDI56;
	ldi R24,22
	sts _source,R24
	.dbline 369
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 370
; 			  }
	xjmp L3
L116:
	.dbline 371
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L118
X92:
	lds R24,_audio_source_max
	cpi R24,7
	brne L118
X93:
	.dbline 371
	.dbline 372
; 		 	  source = SET2_SDI78;
	ldi R24,23
	sts _source,R24
	.dbline 373
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 374
; 			  }
	xjmp L3
L118:
	.dbline 376
; //Ali-Add End
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L120
X94:
	lds R24,_analog_available
	cpi R24,1
	brne L120
X95:
	.dbline 376
	.dbline 377
; 		 	  source = SET3_ANALOG;
	ldi R24,24
	sts _source,R24
	.dbline 378
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 379
; 			  }
	xjmp L3
L120:
	.dbline 380
; 		 else{
	.dbline 381
; 		 	  source = SET3_AES75;
	ldi R24,25
	sts _source,R24
	.dbline 382
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 383
; 			  }
	.dbline 384
; 		 break;
	xjmp L3
L122:
	.dbline 388
; 
; 	 case SET2_AES110:
; //Ali-Rem		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L123
X96:
	lds R24,_audio_source_max
	cpi R24,7
	brne L123
X97:
	.dbline 388
	.dbline 389
; 		 	  source = SET2_SDI12;
	ldi R24,20
	sts _source,R24
	.dbline 390
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 391
; 			  }
	xjmp L3
L123:
	.dbline 393
; //Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L125
X98:
	lds R24,_audio_source_max
	cpi R24,7
	brne L125
X99:
	.dbline 393
	.dbline 394
; 		 	  source = SET2_SDI34;
	ldi R24,21
	sts _source,R24
	.dbline 395
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 396
; 			  }
	xjmp L3
L125:
	.dbline 398
; //Ali-Add Start
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L127
X100:
	lds R24,_audio_source_max
	cpi R24,7
	brne L127
X101:
	.dbline 398
	.dbline 399
; 		 	  source = SET2_SDI56;
	ldi R24,22
	sts _source,R24
	.dbline 400
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 401
; 			  }
	xjmp L3
L127:
	.dbline 402
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L129
X102:
	lds R24,_audio_source_max
	cpi R24,7
	brne L129
X103:
	.dbline 402
	.dbline 403
; 		 	  source = SET2_SDI78;
	ldi R24,23
	sts _source,R24
	.dbline 404
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 405
; 			  }
	xjmp L3
L129:
	.dbline 407
; //Ali-Add End
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L131
X104:
	lds R24,_analog_available
	cpi R24,1
	brne L131
X105:
	.dbline 407
	.dbline 408
; 		 	  source = SET3_ANALOG;
	ldi R24,24
	sts _source,R24
	.dbline 409
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 410
; 			  }
	xjmp L3
L131:
	.dbline 411
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L133
X106:
	.dbline 411
	.dbline 412
; 		 	  source = SET3_AES75;
	ldi R24,25
	sts _source,R24
	.dbline 413
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 414
; 			  }
	xjmp L3
L133:
	.dbline 415
; 		 else{
	.dbline 416
; 		 	 source = SET3_AES110;
	ldi R24,26
	sts _source,R24
	.dbline 417
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 418
; 			 }
	.dbline 419
; 		 break;
	xjmp L3
L135:
	.dbline 424
; 	
; 	 
; 	 case SET2_SDI12:
; //Ali-Rem		 if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L136
X107:
	lds R24,_audio_source_max
	cpi R24,7
	brne L136
X108:
	.dbline 424
	.dbline 425
; 		 	  source = SET2_SDI34;
	ldi R24,21
	sts _source,R24
	.dbline 426
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 427
; 			  }
	xjmp L3
L136:
	.dbline 429
; //Ali-Add Start
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L138
X109:
	lds R24,_audio_source_max
	cpi R24,7
	brne L138
X110:
	.dbline 429
	.dbline 430
; 		 	  source = SET2_SDI56;
	ldi R24,22
	sts _source,R24
	.dbline 431
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 432
; 			  }
	xjmp L3
L138:
	.dbline 433
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L140
X111:
	lds R24,_audio_source_max
	cpi R24,7
	brne L140
X112:
	.dbline 433
	.dbline 434
; 		 	  source = SET2_SDI78;
	ldi R24,23
	sts _source,R24
	.dbline 435
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 436
; 			  }
	xjmp L3
L140:
	.dbline 438
; //Ali-Add End
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L142
X113:
	lds R24,_analog_available
	cpi R24,1
	brne L142
X114:
	.dbline 438
	.dbline 439
; 		 	  source = SET3_ANALOG;
	ldi R24,24
	sts _source,R24
	.dbline 440
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 441
; 			  }
	xjmp L3
L142:
	.dbline 442
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L144
X115:
	.dbline 442
	.dbline 443
; 		 	 source = SET3_AES75;
	ldi R24,25
	sts _source,R24
	.dbline 444
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 445
; 			 }
	xjmp L3
L144:
	.dbline 446
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L146
X116:
	.dbline 446
	.dbline 447
; 		 	 source = SET3_AES110;
	ldi R24,26
	sts _source,R24
	.dbline 448
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 449
; 			 }
	xjmp L3
L146:
	.dbline 450
; 		 else{
	.dbline 451
; 		 	  source = SET3_SDI12;
	ldi R24,27
	sts _source,R24
	.dbline 452
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 453
; 			  }
	.dbline 454
; 		 break;
	xjmp L3
L148:
	.dbline 458
; 
; 	 case SET2_SDI34:
; //Ali-Add Start
; 		 if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L149
X117:
	lds R24,_audio_source_max
	cpi R24,7
	brne L149
X118:
	.dbline 458
	.dbline 459
; 		 	  source = SET2_SDI56;
	ldi R24,22
	sts _source,R24
	.dbline 460
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 461
; 			  }
	xjmp L3
L149:
	.dbline 462
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L151
X119:
	lds R24,_audio_source_max
	cpi R24,7
	brne L151
X120:
	.dbline 462
	.dbline 463
; 		 	  source = SET2_SDI78;
	ldi R24,23
	sts _source,R24
	.dbline 464
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 465
; 			  }
	xjmp L3
L151:
	.dbline 468
; //Ali-Add End
; //Ali-Rem		 if ((analog_enabled == YES) && (analog_available == YES)){
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){ //Ali-Add
	lds R24,_analog_enabled
	cpi R24,1
	brne L153
X121:
	lds R24,_analog_available
	cpi R24,1
	brne L153
X122:
	.dbline 468
	.dbline 469
; 		 	  source = SET3_ANALOG;
	ldi R24,24
	sts _source,R24
	.dbline 470
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 471
; 			  }
	xjmp L3
L153:
	.dbline 472
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L155
X123:
	.dbline 472
	.dbline 473
; 		 	  source = SET3_AES75;
	ldi R24,25
	sts _source,R24
	.dbline 474
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 475
; 			  }
	xjmp L3
L155:
	.dbline 476
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L157
X124:
	.dbline 476
	.dbline 477
; 		 	  source = SET3_AES110;
	ldi R24,26
	sts _source,R24
	.dbline 478
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 479
; 			  }
	xjmp L3
L157:
	.dbline 481
; //Ali-Rem		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L159
X125:
	lds R24,_audio_source_max
	cpi R24,7
	brne L159
X126:
	.dbline 481
	.dbline 482
; 		 	  source = SET3_SDI12;
	ldi R24,27
	sts _source,R24
	.dbline 483
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 484
; 			  }
	xjmp L3
L159:
	.dbline 485
; 		 else{
	.dbline 486
; 		 	  source = SET3_SDI34;
	ldi R24,28
	sts _source,R24
	.dbline 487
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 488
; 			  }
	.dbline 489
; 		 break;
	xjmp L3
L161:
	.dbline 493
; 
; //Ali-Add Start
; 	 case SET2_SDI56:
; 		 if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L162
X127:
	lds R24,_audio_source_max
	cpi R24,7
	brne L162
X128:
	.dbline 493
	.dbline 494
; 		 	  source = SET2_SDI78;
	ldi R24,23
	sts _source,R24
	.dbline 495
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 496
; 			  }
	xjmp L3
L162:
	.dbline 497
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L164
X129:
	lds R24,_analog_available
	cpi R24,1
	brne L164
X130:
	.dbline 497
	.dbline 498
; 		 	  source = SET3_ANALOG;
	ldi R24,24
	sts _source,R24
	.dbline 499
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 500
; 			  }
	xjmp L3
L164:
	.dbline 501
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L166
X131:
	.dbline 501
	.dbline 502
; 		 	  source = SET3_AES75;
	ldi R24,25
	sts _source,R24
	.dbline 503
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 504
; 			  }
	xjmp L3
L166:
	.dbline 505
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L168
X132:
	.dbline 505
	.dbline 506
; 		 	  source = SET3_AES110;
	ldi R24,26
	sts _source,R24
	.dbline 507
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 508
; 			  }
	xjmp L3
L168:
	.dbline 509
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L170
X133:
	lds R24,_audio_source_max
	cpi R24,7
	brne L170
X134:
	.dbline 509
	.dbline 510
; 		 	  source = SET3_SDI12;
	ldi R24,27
	sts _source,R24
	.dbline 511
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 512
; 			  }
	xjmp L3
L170:
	.dbline 513
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L172
X135:
	lds R24,_audio_source_max
	cpi R24,7
	brne L172
X136:
	.dbline 513
	.dbline 514
; 		 	  source = SET3_SDI34;
	ldi R24,28
	sts _source,R24
	.dbline 515
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 516
; 			  }
	xjmp L3
L172:
	.dbline 517
; 		 else{
	.dbline 518
; 		 	  source = SET3_SDI56;
	ldi R24,29
	sts _source,R24
	.dbline 519
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 520
; 			  }
	.dbline 521
; 		 break;
	xjmp L3
L174:
	.dbline 524
; 
; 	 case SET2_SDI78:
; 		 if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L175
X137:
	lds R24,_analog_available
	cpi R24,1
	brne L175
X138:
	.dbline 524
	.dbline 525
; 		 	  source = SET3_ANALOG;
	ldi R24,24
	sts _source,R24
	.dbline 526
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 527
; 			  }
	xjmp L3
L175:
	.dbline 528
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L177
X139:
	.dbline 528
	.dbline 529
; 		 	  source = SET3_AES75;
	ldi R24,25
	sts _source,R24
	.dbline 530
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 531
; 			  }
	xjmp L3
L177:
	.dbline 532
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L179
X140:
	.dbline 532
	.dbline 533
; 		 	  source = SET3_AES110;
	ldi R24,26
	sts _source,R24
	.dbline 534
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 535
; 			  }
	xjmp L3
L179:
	.dbline 536
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L181
X141:
	lds R24,_audio_source_max
	cpi R24,7
	brne L181
X142:
	.dbline 536
	.dbline 537
; 		 	  source = SET3_SDI12;
	ldi R24,27
	sts _source,R24
	.dbline 538
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 539
; 			  }
	xjmp L3
L181:
	.dbline 540
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L183
X143:
	lds R24,_audio_source_max
	cpi R24,7
	brne L183
X144:
	.dbline 540
	.dbline 541
; 		 	  source = SET3_SDI34;
	ldi R24,28
	sts _source,R24
	.dbline 542
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 543
; 			  }
	xjmp L3
L183:
	.dbline 544
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L185
X145:
	lds R24,_audio_source_max
	cpi R24,7
	brne L185
X146:
	.dbline 544
	.dbline 545
; 		 	  source = SET3_SDI56;
	ldi R24,29
	sts _source,R24
	.dbline 546
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 547
; 			  }
	xjmp L3
L185:
	.dbline 548
; 		 else{
	.dbline 549
; 		 	  source = SET3_SDI78;
	ldi R24,30
	sts _source,R24
	.dbline 550
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 551
; 			  }
	.dbline 552
; 		 break;
	xjmp L3
L187:
	.dbline 556
; //Ali-Add End
; 
; 	 case SET3_ANALOG:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L188
X147:
	.dbline 556
	.dbline 557
; 		 	 source = SET3_AES75;
	ldi R24,25
	sts _source,R24
	.dbline 558
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 559
; 			 }
	xjmp L3
L188:
	.dbline 560
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L190
X148:
	.dbline 560
	.dbline 561
; 		 	  source = SET3_AES110;
	ldi R24,26
	sts _source,R24
	.dbline 562
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 563
; 			  }
	xjmp L3
L190:
	.dbline 565
; //Ali-Rem		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L192
X149:
	lds R24,_audio_source_max
	cpi R24,7
	brne L192
X150:
	.dbline 565
	.dbline 566
; 		 	  source = SET3_SDI12;
	ldi R24,27
	sts _source,R24
	.dbline 567
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 568
; 			  }
	xjmp L3
L192:
	.dbline 570
; //Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L194
X151:
	lds R24,_audio_source_max
	cpi R24,7
	brne L194
X152:
	.dbline 570
	.dbline 571
; 		 	  source = SET3_SDI34;
	ldi R24,28
	sts _source,R24
	.dbline 572
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 573
; 			  }
	xjmp L3
L194:
	.dbline 575
; //Ali-Add Start
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L196
X153:
	lds R24,_audio_source_max
	cpi R24,7
	brne L196
X154:
	.dbline 575
	.dbline 576
; 		 	  source = SET3_SDI56;
	ldi R24,29
	sts _source,R24
	.dbline 577
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 578
; 			  }
	xjmp L3
L196:
	.dbline 579
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L198
X155:
	lds R24,_audio_source_max
	cpi R24,7
	brne L198
X156:
	.dbline 579
	.dbline 580
; 		 	  source = SET3_SDI78;
	ldi R24,30
	sts _source,R24
	.dbline 581
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 582
; 			  }
	xjmp L3
L198:
	.dbline 584
; //Ali-Add End
; 		 else{
	.dbline 585
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 586
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 587
; 			  }
	.dbline 588
; 		 break;
	xjmp L3
L200:
	.dbline 591
; 
; 	 case SET3_AES75:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L201
X157:
	.dbline 591
	.dbline 592
; 		 	 source = SET3_AES110;
	ldi R24,26
	sts _source,R24
	.dbline 593
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 594
; 			 }
	xjmp L3
L201:
	.dbline 596
; //Ali-Rem		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L203
X158:
	lds R24,_audio_source_max
	cpi R24,7
	brne L203
X159:
	.dbline 596
	.dbline 597
; 		 	  source = SET3_SDI12;
	ldi R24,27
	sts _source,R24
	.dbline 598
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 599
; 			  }
	xjmp L3
L203:
	.dbline 601
; //Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L205
X160:
	lds R24,_audio_source_max
	cpi R24,7
	brne L205
X161:
	.dbline 601
	.dbline 602
; 		 	  source = SET3_SDI34;
	ldi R24,28
	sts _source,R24
	.dbline 603
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 604
; 			  }
	xjmp L3
L205:
	.dbline 606
; //Ali-Add Start
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L207
X162:
	lds R24,_audio_source_max
	cpi R24,7
	brne L207
X163:
	.dbline 606
	.dbline 607
; 		 	  source = SET3_SDI56;
	ldi R24,29
	sts _source,R24
	.dbline 608
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 609
; 			  }
	xjmp L3
L207:
	.dbline 610
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L209
X164:
	lds R24,_audio_source_max
	cpi R24,7
	brne L209
X165:
	.dbline 610
	.dbline 611
; 		 	  source = SET3_SDI78;
	ldi R24,30
	sts _source,R24
	.dbline 612
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 613
; 			  }
	xjmp L3
L209:
	.dbline 615
; //Ali-Add End
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L211
X166:
	lds R24,_analog_available
	cpi R24,1
	brne L211
X167:
	.dbline 615
	.dbline 616
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 617
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 618
; 			  }
	xjmp L3
L211:
	.dbline 619
; 		 else{
	.dbline 620
; 		 	  source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 621
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 622
; 			  }
	.dbline 623
; 		 break;
	xjmp L3
L213:
	.dbline 627
; 
; 	 case SET3_AES110:
; //Ali-Rem		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L214
X168:
	lds R24,_audio_source_max
	cpi R24,7
	brne L214
X169:
	.dbline 627
	.dbline 628
; 		 	  source = SET3_SDI12;
	ldi R24,27
	sts _source,R24
	.dbline 629
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 630
; 			  }
	xjmp L3
L214:
	.dbline 632
; //Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L216
X170:
	lds R24,_audio_source_max
	cpi R24,7
	brne L216
X171:
	.dbline 632
	.dbline 633
; 		 	  source = SET3_SDI34;
	ldi R24,28
	sts _source,R24
	.dbline 634
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 635
; 			  }
	xjmp L3
L216:
	.dbline 637
; //Ali-Add Start
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L218
X172:
	lds R24,_audio_source_max
	cpi R24,7
	brne L218
X173:
	.dbline 637
	.dbline 638
; 		 	  source = SET3_SDI56;
	ldi R24,29
	sts _source,R24
	.dbline 639
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 640
; 			  }
	xjmp L3
L218:
	.dbline 641
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L220
X174:
	lds R24,_audio_source_max
	cpi R24,7
	brne L220
X175:
	.dbline 641
	.dbline 642
; 		 	  source = SET3_SDI78;
	ldi R24,30
	sts _source,R24
	.dbline 643
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 644
; 			  }
	xjmp L3
L220:
	.dbline 646
; //Ali-Add End
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L222
X176:
	lds R24,_analog_available
	cpi R24,1
	brne L222
X177:
	.dbline 646
	.dbline 647
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 648
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 649
; 			  }
	xjmp L3
L222:
	.dbline 650
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L224
X178:
	.dbline 650
	.dbline 651
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 652
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 653
; 			 }
	xjmp L3
L224:
	.dbline 654
; 		 else{ 
	.dbline 655
; 		 	 source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 656
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 657
; 			 }
	.dbline 658
; 		 break;
	xjmp L3
L226:
	.dbline 663
; 	
; 	 
; 	 case SET3_SDI12:
; //Ali-Rem		 if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L227
X179:
	lds R24,_audio_source_max
	cpi R24,7
	brne L227
X180:
	.dbline 663
	.dbline 664
; 		 	  source = SET3_SDI34;
	ldi R24,28
	sts _source,R24
	.dbline 665
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 666
; 			  }
	xjmp L3
L227:
	.dbline 668
; //Ali-Add Start
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L229
X181:
	lds R24,_audio_source_max
	cpi R24,7
	brne L229
X182:
	.dbline 668
	.dbline 669
; 		 	  source = SET3_SDI56;
	ldi R24,29
	sts _source,R24
	.dbline 670
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 671
; 			  }
	xjmp L3
L229:
	.dbline 672
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L231
X183:
	lds R24,_audio_source_max
	cpi R24,7
	brne L231
X184:
	.dbline 672
	.dbline 673
; 		 	  source = SET3_SDI78;
	ldi R24,30
	sts _source,R24
	.dbline 674
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 675
; 			  }
	xjmp L3
L231:
	.dbline 677
; //Ali-Add End
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L233
X185:
	lds R24,_analog_available
	cpi R24,1
	brne L233
X186:
	.dbline 677
	.dbline 678
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 679
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 680
; 			  }
	xjmp L3
L233:
	.dbline 681
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L235
X187:
	.dbline 681
	.dbline 682
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 683
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 684
; 			 }
	xjmp L3
L235:
	.dbline 685
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L237
X188:
	.dbline 685
	.dbline 686
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 687
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 688
; 			  }
	xjmp L3
L237:
	.dbline 689
; 		 else{
	.dbline 690
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 691
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 692
; 			  }
	.dbline 693
; 		 break;
	xjmp L3
L239:
	.dbline 697
; 
; 	 case SET3_SDI34:
; //Ali-Add Start
; 		 if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L240
X189:
	lds R24,_audio_source_max
	cpi R24,7
	brne L240
X190:
	.dbline 697
	.dbline 698
; 		 	  source = SET3_SDI56;
	ldi R24,29
	sts _source,R24
	.dbline 699
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 700
; 			  }
	xjmp L3
L240:
	.dbline 701
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L242
X191:
	lds R24,_audio_source_max
	cpi R24,7
	brne L242
X192:
	.dbline 701
	.dbline 702
; 		 	  source = SET3_SDI78;
	ldi R24,30
	sts _source,R24
	.dbline 703
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 704
; 			  }
	xjmp L3
L242:
	.dbline 707
; //Ali-Add End
; //Ali-Rem		 if ((analog_enabled == YES) && (analog_available == YES)){
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){ //Ali-Add
	lds R24,_analog_enabled
	cpi R24,1
	brne L244
X193:
	lds R24,_analog_available
	cpi R24,1
	brne L244
X194:
	.dbline 707
	.dbline 708
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 709
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 710
; 			  }
	xjmp L3
L244:
	.dbline 711
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L246
X195:
	.dbline 711
	.dbline 712
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 713
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 714
; 			 }
	xjmp L3
L246:
	.dbline 715
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L248
X196:
	.dbline 715
	.dbline 716
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 717
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 718
; 			  }
	xjmp L3
L248:
	.dbline 720
; //Ali-Rem		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L250
X197:
	lds R24,_audio_source_max
	cpi R24,7
	brne L250
X198:
	.dbline 720
	.dbline 721
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 722
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 723
; 			  }
	xjmp L3
L250:
	.dbline 724
; 		 else{
	.dbline 725
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 726
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 727
; 			  }
	.dbline 728
; 		 break;
	xjmp L3
L252:
	.dbline 732
; 		 
; //Ali-Add Start
; 	 case SET3_SDI56:
; 		 if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L253
X199:
	lds R24,_audio_source_max
	cpi R24,7
	brne L253
X200:
	.dbline 732
	.dbline 733
; 		 	  source = SET3_SDI78;
	ldi R24,30
	sts _source,R24
	.dbline 734
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 735
; 			  }
	xjmp L3
L253:
	.dbline 736
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L255
X201:
	lds R24,_analog_available
	cpi R24,1
	brne L255
X202:
	.dbline 736
	.dbline 737
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 738
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 739
; 			  }
	xjmp L3
L255:
	.dbline 740
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L257
X203:
	.dbline 740
	.dbline 741
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 742
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 743
; 			 }
	xjmp L3
L257:
	.dbline 744
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L259
X204:
	.dbline 744
	.dbline 745
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 746
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 747
; 			  }
	xjmp L3
L259:
	.dbline 748
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L261
X205:
	lds R24,_audio_source_max
	cpi R24,7
	brne L261
X206:
	.dbline 748
	.dbline 749
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 750
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 751
; 			  }
	xjmp L3
L261:
	.dbline 752
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L263
X207:
	lds R24,_audio_source_max
	cpi R24,7
	brne L263
X208:
	.dbline 752
	.dbline 753
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 754
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 755
; 			  }
	xjmp L3
L263:
	.dbline 756
; 		 else{
	.dbline 757
; 		 	  source = SET1_SDI56;
	ldi R24,15
	sts _source,R24
	.dbline 758
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 759
; 			  }
	.dbline 760
; 		 break;
	xjmp L3
L265:
	.dbline 763
; 
; 	 case SET3_SDI78:
; 		 if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L266
X209:
	lds R24,_analog_available
	cpi R24,1
	brne L266
X210:
	.dbline 763
	.dbline 764
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 765
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 766
; 			  }
	xjmp L3
L266:
	.dbline 767
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L268
X211:
	.dbline 767
	.dbline 768
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 769
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 770
; 			 }
	xjmp L3
L268:
	.dbline 771
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L270
X212:
	.dbline 771
	.dbline 772
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 773
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 774
; 			  }
	xjmp L3
L270:
	.dbline 775
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L272
X213:
	lds R24,_audio_source_max
	cpi R24,7
	brne L272
X214:
	.dbline 775
	.dbline 776
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 777
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 778
; 			  }
	xjmp L3
L272:
	.dbline 779
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L274
X215:
	lds R24,_audio_source_max
	cpi R24,7
	brne L274
X216:
	.dbline 779
	.dbline 780
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 781
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 782
; 			  }
	xjmp L3
L274:
	.dbline 783
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L276
X217:
	lds R24,_audio_source_max
	cpi R24,7
	brne L276
X218:
	.dbline 783
	.dbline 784
; 		 	  source = SET1_SDI56;
	ldi R24,15
	sts _source,R24
	.dbline 785
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 786
; 			  }
	xjmp L3
L276:
	.dbline 787
; 		 else{
	.dbline 788
; 		 	  source = SET1_SDI78;
	ldi R24,16
	sts _source,R24
	.dbline 789
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 790
; 			  }
	.dbline 791
; 		 break;
	xjmp L3
L2:
	.dbline 794
; //Ali-Add End	 
; 	 default:
; 			NOP();
	nop
	.dbline 795
; 			}
L3:
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e MODE5_SOURCE_DECREMENT _MODE5_SOURCE_DECREMENT fV
	.area  func_lit(rom, con, rel)
L556:
	.word `L283
	.word `L296
	.word `L309
	.word `L322
	.word `L335
	.word `L348
	.word `L361
	.word `L374
	.word `L387
	.word `L400
	.word `L413
	.word `L426
	.word `L439
	.word `L452
	.word `L465
	.word `L478
	.word `L491
	.word `L504
	.word `L517
	.word `L530
	.word `L543
	.area text(rom, con, rel)
	.even
_MODE5_SOURCE_DECREMENT::
	.dbline -1
	.dbline 799
; 	}
; 	/*****************************************************************/
; 	void MODE5_SOURCE_DECREMENT(void)
; 	{
	.dbline 800
; 	 preset_tally = 0;				 // no presets
	clr R2
	sts _preset_tally,R2
	.dbline 802
;   
; 	 switch(source){
	lds R16,_source
	clr R17
	cpi R16,10
	ldi R30,0
	cpc R17,R30
	brge X440
	xjmp L280
X440:
X221:
	ldi R24,30
	ldi R25,0
	cp R24,R16
	cpc R25,R17
	brge X441
	xjmp L280
X441:
X222:
	ldi R24,<L556
	ldi R25,>L556
	movw R30,R16
	sbiw R30,10
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	elpm R2,Z+
	elpm R3,Z
	movw R30,R2
	 ijmp
X223:
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\AMS8-5\v2200\mode5.c
	.dbline 802
L283:
	.dbline 805
;  	 case SET1_ANALOG:
; //Ali-Add Start
; 		 if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){ 
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L284
X224:
	lds R24,_audio_source_max
	cpi R24,7
	brne L284
X225:
	.dbline 805
	.dbline 806
; 		 	  source = SET3_SDI78;
	ldi R24,30
	sts _source,R24
	.dbline 807
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 808
; 			  }
	xjmp L281
L284:
	.dbline 809
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){ 
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L286
X226:
	lds R24,_audio_source_max
	cpi R24,7
	brne L286
X227:
	.dbline 809
	.dbline 810
; 		 	  source = SET3_SDI56;
	ldi R24,29
	sts _source,R24
	.dbline 811
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 812
; 			  }
	xjmp L281
L286:
	.dbline 815
; //Ali-Add End
; //Ali-Rem		 if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L288
X228:
	lds R24,_audio_source_max
	cpi R24,7
	brne L288
X229:
	.dbline 815
	.dbline 816
; 		 	  source = SET3_SDI34;
	ldi R24,28
	sts _source,R24
	.dbline 817
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 818
; 			  }
	xjmp L281
L288:
	.dbline 820
; //Ali-Rem		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L290
X230:
	lds R24,_audio_source_max
	cpi R24,7
	brne L290
X231:
	.dbline 820
	.dbline 821
; 		 	  source = SET3_SDI12;
	ldi R24,27
	sts _source,R24
	.dbline 822
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 823
; 			  }
	xjmp L281
L290:
	.dbline 824
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L292
X232:
	.dbline 824
	.dbline 825
; 		 	  source = SET3_AES110;
	ldi R24,26
	sts _source,R24
	.dbline 826
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 827
; 			  }
	xjmp L281
L292:
	.dbline 828
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L294
X233:
	.dbline 828
	.dbline 829
; 		 	 source = SET3_AES75;
	ldi R24,25
	sts _source,R24
	.dbline 830
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 831
; 			 }
	xjmp L281
L294:
	.dbline 832
; 		 else{
	.dbline 833
; 	          source = SET3_ANALOG;
	ldi R24,24
	sts _source,R24
	.dbline 834
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 835
; 			  }
	.dbline 836
; 		 break;
	xjmp L281
L296:
	.dbline 839
; 
; 	  case SET1_AES75:
; 		 if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L297
X234:
	lds R24,_analog_available
	cpi R24,1
	brne L297
X235:
	.dbline 839
	.dbline 840
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 841
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 842
; 			  }
	xjmp L281
L297:
	.dbline 844
; //Ali-Add Start
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){ 
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L299
X236:
	lds R24,_audio_source_max
	cpi R24,7
	brne L299
X237:
	.dbline 844
	.dbline 845
; 		 	  source = SET3_SDI78;
	ldi R24,30
	sts _source,R24
	.dbline 846
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 847
; 			  }
	xjmp L281
L299:
	.dbline 848
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){ 
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L301
X238:
	lds R24,_audio_source_max
	cpi R24,7
	brne L301
X239:
	.dbline 848
	.dbline 849
; 		 	  source = SET3_SDI56;
	ldi R24,29
	sts _source,R24
	.dbline 850
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 851
; 			  }
	xjmp L281
L301:
	.dbline 854
; //Ali-Add End
; //Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L303
X240:
	lds R24,_audio_source_max
	cpi R24,7
	brne L303
X241:
	.dbline 854
	.dbline 855
; 		 	  source = SET3_SDI34;
	ldi R24,28
	sts _source,R24
	.dbline 856
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 857
; 			  }
	xjmp L281
L303:
	.dbline 859
; //Ali-Rem		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L305
X242:
	lds R24,_audio_source_max
	cpi R24,7
	brne L305
X243:
	.dbline 859
	.dbline 860
; 		 	  source = SET3_SDI12;
	ldi R24,27
	sts _source,R24
	.dbline 861
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 862
; 			  }
	xjmp L281
L305:
	.dbline 863
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L307
X244:
	.dbline 863
	.dbline 864
; 		 	  source = SET3_AES110;
	ldi R24,26
	sts _source,R24
	.dbline 865
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 866
; 			  }
	xjmp L281
L307:
	.dbline 867
; 		 else{
	.dbline 868
; 		 	  source = SET3_AES75;
	ldi R24,25
	sts _source,R24
	.dbline 869
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 870
; 			  }
	.dbline 871
; 		 break;
	xjmp L281
L309:
	.dbline 874
; 
; 	 case SET1_AES110:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L310
X245:
	.dbline 874
	.dbline 875
; 		 	  source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 876
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 877
; 			  }
	xjmp L281
L310:
	.dbline 878
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L312
X246:
	lds R24,_analog_available
	cpi R24,1
	brne L312
X247:
	.dbline 878
	.dbline 879
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 880
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 881
; 			  }
	xjmp L281
L312:
	.dbline 883
; //Ali-Add Start
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){ 
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L314
X248:
	lds R24,_audio_source_max
	cpi R24,7
	brne L314
X249:
	.dbline 883
	.dbline 884
; 		 	  source = SET3_SDI78;
	ldi R24,30
	sts _source,R24
	.dbline 885
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 886
; 			  }
	xjmp L281
L314:
	.dbline 887
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){ 
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L316
X250:
	lds R24,_audio_source_max
	cpi R24,7
	brne L316
X251:
	.dbline 887
	.dbline 888
; 		 	  source = SET3_SDI56;
	ldi R24,29
	sts _source,R24
	.dbline 889
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 890
; 			  }
	xjmp L281
L316:
	.dbline 893
; //Ali-Add End
; //Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L318
X252:
	lds R24,_audio_source_max
	cpi R24,7
	brne L318
X253:
	.dbline 893
	.dbline 894
; 		 	  source = SET3_SDI34;
	ldi R24,28
	sts _source,R24
	.dbline 895
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 896
; 			  }
	xjmp L281
L318:
	.dbline 898
; //Ali-Rem		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L320
X254:
	lds R24,_audio_source_max
	cpi R24,7
	brne L320
X255:
	.dbline 898
	.dbline 899
; 		 	  source = SET3_SDI12;
	ldi R24,27
	sts _source,R24
	.dbline 900
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 901
; 			  }
	xjmp L281
L320:
	.dbline 902
; 		 else{
	.dbline 903
; 		 	 source = SET3_AES110;
	ldi R24,26
	sts _source,R24
	.dbline 904
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 905
; 			 }
	.dbline 906
; 		 break;
	xjmp L281
L322:
	.dbline 909
; 		 
; 	 case SET1_SDI12:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L323
X256:
	.dbline 909
	.dbline 910
; 		 	 source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 911
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 912
; 			 }
	xjmp L281
L323:
	.dbline 913
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L325
X257:
	.dbline 913
	.dbline 914
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 915
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 916
; 			 }
	xjmp L281
L325:
	.dbline 917
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L327
X258:
	lds R24,_analog_available
	cpi R24,1
	brne L327
X259:
	.dbline 917
	.dbline 918
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 919
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 920
; 			  }
	xjmp L281
L327:
	.dbline 922
; //Ali-Add Start
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){ 
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L329
X260:
	lds R24,_audio_source_max
	cpi R24,7
	brne L329
X261:
	.dbline 922
	.dbline 923
; 		 	  source = SET3_SDI78;
	ldi R24,30
	sts _source,R24
	.dbline 924
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 925
; 			  }
	xjmp L281
L329:
	.dbline 926
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){ 
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L331
X262:
	lds R24,_audio_source_max
	cpi R24,7
	brne L331
X263:
	.dbline 926
	.dbline 927
; 		 	  source = SET3_SDI56;
	ldi R24,29
	sts _source,R24
	.dbline 928
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 929
; 			  }
	xjmp L281
L331:
	.dbline 932
; //Ali-Add End
; //Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L333
X264:
	lds R24,_audio_source_max
	cpi R24,7
	brne L333
X265:
	.dbline 932
	.dbline 933
; 		 	  source = SET3_SDI34;
	ldi R24,28
	sts _source,R24
	.dbline 934
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 935
; 			  }
	xjmp L281
L333:
	.dbline 936
; 		 else{
	.dbline 937
; 		 	  source = SET3_SDI12;
	ldi R24,27
	sts _source,R24
	.dbline 938
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 939
; 			  }
	.dbline 940
; 		 break;
	xjmp L281
L335:
	.dbline 944
; 
; 	 case SET1_SDI34:
; //Ali-Rem		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L336
X266:
	lds R24,_audio_source_max
	cpi R24,7
	brne L336
X267:
	.dbline 944
	.dbline 945
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 946
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 947
; 			  }
	xjmp L281
L336:
	.dbline 948
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L338
X268:
	.dbline 948
	.dbline 949
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 950
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 951
; 			  }
	xjmp L281
L338:
	.dbline 952
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L340
X269:
	.dbline 952
	.dbline 953
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 954
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 955
; 			 }
	xjmp L281
L340:
	.dbline 956
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L342
X270:
	lds R24,_analog_available
	cpi R24,1
	brne L342
X271:
	.dbline 956
	.dbline 957
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 958
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 959
; 			  }
	xjmp L281
L342:
	.dbline 961
; //Ali-Add Start
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){ 
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L344
X272:
	lds R24,_audio_source_max
	cpi R24,7
	brne L344
X273:
	.dbline 961
	.dbline 962
; 		 	  source = SET3_SDI78;
	ldi R24,30
	sts _source,R24
	.dbline 963
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 964
; 			  }
	xjmp L281
L344:
	.dbline 965
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){ 
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L346
X274:
	lds R24,_audio_source_max
	cpi R24,7
	brne L346
X275:
	.dbline 965
	.dbline 966
; 		 	  source = SET3_SDI56;
	ldi R24,29
	sts _source,R24
	.dbline 967
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 968
; 			  }
	xjmp L281
L346:
	.dbline 970
; //Ali-Add End
; 		 else{
	.dbline 971
; 		 	  source = SET3_SDI34;
	ldi R24,28
	sts _source,R24
	.dbline 972
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 973
; 			  }
	.dbline 974
; 		 break;
	xjmp L281
L348:
	.dbline 978
; 		 
; //Ali-Add Start
; 	 case SET1_SDI56:
; 		 if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L349
X276:
	lds R24,_audio_source_max
	cpi R24,7
	brne L349
X277:
	.dbline 978
	.dbline 979
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 980
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 981
; 			  }
	xjmp L281
L349:
	.dbline 982
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L351
X278:
	lds R24,_audio_source_max
	cpi R24,7
	brne L351
X279:
	.dbline 982
	.dbline 983
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 984
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 985
; 			  }
	xjmp L281
L351:
	.dbline 986
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L353
X280:
	.dbline 986
	.dbline 987
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 988
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 989
; 			  }
	xjmp L281
L353:
	.dbline 990
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L355
X281:
	.dbline 990
	.dbline 991
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 992
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 993
; 			 }
	xjmp L281
L355:
	.dbline 994
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L357
X282:
	lds R24,_analog_available
	cpi R24,1
	brne L357
X283:
	.dbline 994
	.dbline 995
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 996
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 997
; 			  }
	xjmp L281
L357:
	.dbline 998
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L359
X284:
	lds R24,_audio_source_max
	cpi R24,7
	brne L359
X285:
	.dbline 998
	.dbline 999
; 		 	  source = SET3_SDI78;
	ldi R24,30
	sts _source,R24
	.dbline 1000
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1001
; 			  }
	xjmp L281
L359:
	.dbline 1002
; 		 else{
	.dbline 1003
; 		 	  source = SET3_SDI56;
	ldi R24,29
	sts _source,R24
	.dbline 1004
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1005
; 			  }
	.dbline 1006
; 		 break;
	xjmp L281
L361:
	.dbline 1009
; 
; 	 case SET1_SDI78:
; 		 if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L362
X286:
	lds R24,_audio_source_max
	cpi R24,7
	brne L362
X287:
	.dbline 1009
	.dbline 1010
; 		 	  source = SET1_SDI56;
	ldi R24,15
	sts _source,R24
	.dbline 1011
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1012
; 			  }
	xjmp L281
L362:
	.dbline 1013
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L364
X288:
	lds R24,_audio_source_max
	cpi R24,7
	brne L364
X289:
	.dbline 1013
	.dbline 1014
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 1015
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1016
; 			  }
	xjmp L281
L364:
	.dbline 1017
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L366
X290:
	lds R24,_audio_source_max
	cpi R24,7
	brne L366
X291:
	.dbline 1017
	.dbline 1018
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 1019
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1020
; 			  }
	xjmp L281
L366:
	.dbline 1021
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L368
X292:
	.dbline 1021
	.dbline 1022
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 1023
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1024
; 			  }
	xjmp L281
L368:
	.dbline 1025
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L370
X293:
	.dbline 1025
	.dbline 1026
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 1027
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1028
; 			 }
	xjmp L281
L370:
	.dbline 1029
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L372
X294:
	lds R24,_analog_available
	cpi R24,1
	brne L372
X295:
	.dbline 1029
	.dbline 1030
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 1031
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1032
; 			  }
	xjmp L281
L372:
	.dbline 1033
; 		 else{
	.dbline 1034
; 		 	  source = SET3_SDI78;
	ldi R24,30
	sts _source,R24
	.dbline 1035
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1036
; 			  }
	.dbline 1037
; 		 break;
	xjmp L281
L374:
	.dbline 1041
; //Ali-Add End
;      case SET2_ANALOG:
; //Ali-Add Start
; 		 if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L375
X296:
	lds R24,_audio_source_max
	cpi R24,7
	brne L375
X297:
	.dbline 1041
	.dbline 1042
; 		 	  source = SET1_SDI78;
	ldi R24,16
	sts _source,R24
	.dbline 1043
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1044
; 			  }
	xjmp L281
L375:
	.dbline 1045
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L377
X298:
	lds R24,_audio_source_max
	cpi R24,7
	brne L377
X299:
	.dbline 1045
	.dbline 1046
; 		 	  source = SET1_SDI56;
	ldi R24,15
	sts _source,R24
	.dbline 1047
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1048
; 			  }
	xjmp L281
L377:
	.dbline 1051
; //Ali-Add End			  
; //Ali-Rem		 if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L379
X300:
	lds R24,_audio_source_max
	cpi R24,7
	brne L379
X301:
	.dbline 1051
	.dbline 1052
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 1053
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1054
; 			  }
	xjmp L281
L379:
	.dbline 1056
; //Ali-Rem		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L381
X302:
	lds R24,_audio_source_max
	cpi R24,7
	brne L381
X303:
	.dbline 1056
	.dbline 1057
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 1058
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1059
; 			  }
	xjmp L281
L381:
	.dbline 1060
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L383
X304:
	.dbline 1060
	.dbline 1061
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 1062
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1063
; 			  }
	xjmp L281
L383:
	.dbline 1064
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L385
X305:
	.dbline 1064
	.dbline 1065
; 		 	  source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 1066
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1067
; 			  }
	xjmp L281
L385:
	.dbline 1068
; 		 else{
	.dbline 1069
; 	          source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 1070
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1071
; 			  }
	.dbline 1072
; 		 break;
	xjmp L281
L387:
	.dbline 1075
; 
; 	  case SET2_AES75:
; 		 if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L388
X306:
	lds R24,_analog_available
	cpi R24,1
	brne L388
X307:
	.dbline 1075
	.dbline 1076
; 		 	  source = SET2_ANALOG;
	ldi R24,17
	sts _source,R24
	.dbline 1077
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1078
; 			  }
	xjmp L281
L388:
	.dbline 1080
; //Ali-Add Start
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L390
X308:
	lds R24,_audio_source_max
	cpi R24,7
	brne L390
X309:
	.dbline 1080
	.dbline 1081
; 		 	  source = SET1_SDI78;
	ldi R24,16
	sts _source,R24
	.dbline 1082
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1083
; 			  }
	xjmp L281
L390:
	.dbline 1084
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L392
X310:
	lds R24,_audio_source_max
	cpi R24,7
	brne L392
X311:
	.dbline 1084
	.dbline 1085
; 		 	  source = SET1_SDI56;
	ldi R24,15
	sts _source,R24
	.dbline 1086
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1087
; 			  }
	xjmp L281
L392:
	.dbline 1090
; //Ali-Add End			  
; //Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L394
X312:
	lds R24,_audio_source_max
	cpi R24,7
	brne L394
X313:
	.dbline 1090
	.dbline 1091
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 1092
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1093
; 			  }
	xjmp L281
L394:
	.dbline 1095
; //Ali-Rem		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L396
X314:
	lds R24,_audio_source_max
	cpi R24,7
	brne L396
X315:
	.dbline 1095
	.dbline 1096
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 1097
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1098
; 			  }
	xjmp L281
L396:
	.dbline 1099
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L398
X316:
	.dbline 1099
	.dbline 1100
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 1101
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1102
; 			  }
	xjmp L281
L398:
	.dbline 1103
; 		 else{
	.dbline 1104
; 		 	  source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 1105
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1106
; 			  }
	.dbline 1107
; 		 break;
	xjmp L281
L400:
	.dbline 1110
; 
; 	 case SET2_AES110:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L401
X317:
	.dbline 1110
	.dbline 1111
; 		 	  source = SET2_AES75;
	ldi R24,18
	sts _source,R24
	.dbline 1112
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1113
; 			  }
	xjmp L281
L401:
	.dbline 1114
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L403
X318:
	lds R24,_analog_available
	cpi R24,1
	brne L403
X319:
	.dbline 1114
	.dbline 1115
; 		 	  source = SET2_ANALOG;
	ldi R24,17
	sts _source,R24
	.dbline 1116
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1117
; 			  }
	xjmp L281
L403:
	.dbline 1119
; //Ali-Add Start
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L405
X320:
	lds R24,_audio_source_max
	cpi R24,7
	brne L405
X321:
	.dbline 1119
	.dbline 1120
; 		 	  source = SET1_SDI78;
	ldi R24,16
	sts _source,R24
	.dbline 1121
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1122
; 			  }
	xjmp L281
L405:
	.dbline 1123
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L407
X322:
	lds R24,_audio_source_max
	cpi R24,7
	brne L407
X323:
	.dbline 1123
	.dbline 1124
; 		 	  source = SET1_SDI56;
	ldi R24,15
	sts _source,R24
	.dbline 1125
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1126
; 			  }
	xjmp L281
L407:
	.dbline 1129
; //Ali-Add End			  
; //Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L409
X324:
	lds R24,_audio_source_max
	cpi R24,7
	brne L409
X325:
	.dbline 1129
	.dbline 1130
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 1131
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1132
; 			  }
	xjmp L281
L409:
	.dbline 1134
; //Ali-Rem		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L411
X326:
	lds R24,_audio_source_max
	cpi R24,7
	brne L411
X327:
	.dbline 1134
	.dbline 1135
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 1136
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1137
; 			  }
	xjmp L281
L411:
	.dbline 1138
; 		 else{
	.dbline 1139
; 		 	 source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 1140
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1141
; 			 }
	.dbline 1142
; 		 break;
	xjmp L281
L413:
	.dbline 1146
; 	
; 	 
; 	 case SET2_SDI12:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L414
X328:
	.dbline 1146
	.dbline 1147
; 		 	 source = SET2_AES110;
	ldi R24,19
	sts _source,R24
	.dbline 1148
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1149
; 			 }
	xjmp L281
L414:
	.dbline 1150
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L416
X329:
	.dbline 1150
	.dbline 1151
; 		 	 source = SET2_AES75;
	ldi R24,18
	sts _source,R24
	.dbline 1152
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1153
; 			 }
	xjmp L281
L416:
	.dbline 1154
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L418
X330:
	lds R24,_analog_available
	cpi R24,1
	brne L418
X331:
	.dbline 1154
	.dbline 1155
; 		 	  source = SET2_ANALOG;
	ldi R24,17
	sts _source,R24
	.dbline 1156
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1157
; 			  }
	xjmp L281
L418:
	.dbline 1159
; //Ali-Add Start
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L420
X332:
	lds R24,_audio_source_max
	cpi R24,7
	brne L420
X333:
	.dbline 1159
	.dbline 1160
; 		 	  source = SET1_SDI78;
	ldi R24,16
	sts _source,R24
	.dbline 1161
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1162
; 			  }
	xjmp L281
L420:
	.dbline 1163
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L422
X334:
	lds R24,_audio_source_max
	cpi R24,7
	brne L422
X335:
	.dbline 1163
	.dbline 1164
; 		 	  source = SET1_SDI56;
	ldi R24,15
	sts _source,R24
	.dbline 1165
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1166
; 			  }
	xjmp L281
L422:
	.dbline 1169
; //Ali-Add End			  
; //Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L424
X336:
	lds R24,_audio_source_max
	cpi R24,7
	brne L424
X337:
	.dbline 1169
	.dbline 1170
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 1171
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1172
; 			  }
	xjmp L281
L424:
	.dbline 1173
; 		 else{
	.dbline 1174
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 1175
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1176
; 			  }
	.dbline 1177
; 		 break;
	xjmp L281
L426:
	.dbline 1181
; 
; 	 case SET2_SDI34:
; //Ali-Rem		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L427
X338:
	lds R24,_audio_source_max
	cpi R24,7
	brne L427
X339:
	.dbline 1181
	.dbline 1182
; 		 	  source = SET2_SDI12;
	ldi R24,20
	sts _source,R24
	.dbline 1183
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1184
; 			  }
	xjmp L281
L427:
	.dbline 1185
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L429
X340:
	.dbline 1185
	.dbline 1186
; 		 	  source = SET2_AES110;
	ldi R24,19
	sts _source,R24
	.dbline 1187
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1188
; 			  }
	xjmp L281
L429:
	.dbline 1189
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L431
X341:
	.dbline 1189
	.dbline 1190
; 		 	  source = SET2_AES75;
	ldi R24,18
	sts _source,R24
	.dbline 1191
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1192
; 			  }
	xjmp L281
L431:
	.dbline 1193
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L433
X342:
	lds R24,_analog_available
	cpi R24,1
	brne L433
X343:
	.dbline 1193
	.dbline 1194
; 		 	  source = SET2_ANALOG;
	ldi R24,17
	sts _source,R24
	.dbline 1195
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1196
; 			  }
	xjmp L281
L433:
	.dbline 1198
; //Ali-Add Start
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L435
X344:
	lds R24,_audio_source_max
	cpi R24,7
	brne L435
X345:
	.dbline 1198
	.dbline 1199
; 		 	  source = SET1_SDI78;
	ldi R24,16
	sts _source,R24
	.dbline 1200
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1201
; 			  }
	xjmp L281
L435:
	.dbline 1202
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L437
X346:
	lds R24,_audio_source_max
	cpi R24,7
	brne L437
X347:
	.dbline 1202
	.dbline 1203
; 		 	  source = SET1_SDI56;
	ldi R24,15
	sts _source,R24
	.dbline 1204
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1205
; 			  }
	xjmp L281
L437:
	.dbline 1207
; //Ali-Add End			  
; 		 else{
	.dbline 1208
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 1209
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1210
; 			  }
	.dbline 1211
; 		 break;
	xjmp L281
L439:
	.dbline 1215
; 
; //Ali-Add Start
; 	 case SET2_SDI56:
; 		 if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L440
X348:
	lds R24,_audio_source_max
	cpi R24,7
	brne L440
X349:
	.dbline 1215
	.dbline 1216
; 		 	  source = SET2_SDI34;
	ldi R24,21
	sts _source,R24
	.dbline 1217
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1218
; 			  }
	xjmp L281
L440:
	.dbline 1219
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L442
X350:
	lds R24,_audio_source_max
	cpi R24,7
	brne L442
X351:
	.dbline 1219
	.dbline 1220
; 		 	  source = SET2_SDI12;
	ldi R24,20
	sts _source,R24
	.dbline 1221
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1222
; 			  }
	xjmp L281
L442:
	.dbline 1223
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L444
X352:
	.dbline 1223
	.dbline 1224
; 		 	  source = SET2_AES110;
	ldi R24,19
	sts _source,R24
	.dbline 1225
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1226
; 			  }
	xjmp L281
L444:
	.dbline 1227
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L446
X353:
	.dbline 1227
	.dbline 1228
; 		 	  source = SET2_AES75;
	ldi R24,18
	sts _source,R24
	.dbline 1229
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1230
; 			  }
	xjmp L281
L446:
	.dbline 1231
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L448
X354:
	lds R24,_analog_available
	cpi R24,1
	brne L448
X355:
	.dbline 1231
	.dbline 1232
; 		 	  source = SET2_ANALOG;
	ldi R24,17
	sts _source,R24
	.dbline 1233
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1234
; 			  }
	xjmp L281
L448:
	.dbline 1235
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L450
X356:
	lds R24,_audio_source_max
	cpi R24,7
	brne L450
X357:
	.dbline 1235
	.dbline 1236
; 		 	  source = SET1_SDI78;
	ldi R24,16
	sts _source,R24
	.dbline 1237
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1238
; 			  }
	xjmp L281
L450:
	.dbline 1239
; 		 else{
	.dbline 1240
; 		 	  source = SET1_SDI56;
	ldi R24,15
	sts _source,R24
	.dbline 1241
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1242
; 			  }
	.dbline 1243
; 		 break;
	xjmp L281
L452:
	.dbline 1246
; 
; 	 case SET2_SDI78:
; 		 if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L453
X358:
	lds R24,_audio_source_max
	cpi R24,7
	brne L453
X359:
	.dbline 1246
	.dbline 1247
; 		 	  source = SET2_SDI56;
	ldi R24,22
	sts _source,R24
	.dbline 1248
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1249
; 			  }
	xjmp L281
L453:
	.dbline 1250
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L455
X360:
	lds R24,_audio_source_max
	cpi R24,7
	brne L455
X361:
	.dbline 1250
	.dbline 1251
; 		 	  source = SET2_SDI34;
	ldi R24,21
	sts _source,R24
	.dbline 1252
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1253
; 			  }
	xjmp L281
L455:
	.dbline 1254
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L457
X362:
	lds R24,_audio_source_max
	cpi R24,7
	brne L457
X363:
	.dbline 1254
	.dbline 1255
; 		 	  source = SET2_SDI12;
	ldi R24,20
	sts _source,R24
	.dbline 1256
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1257
; 			  }
	xjmp L281
L457:
	.dbline 1258
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L459
X364:
	.dbline 1258
	.dbline 1259
; 		 	  source = SET2_AES110;
	ldi R24,19
	sts _source,R24
	.dbline 1260
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1261
; 			  }
	xjmp L281
L459:
	.dbline 1262
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L461
X365:
	.dbline 1262
	.dbline 1263
; 		 	  source = SET2_AES75;
	ldi R24,18
	sts _source,R24
	.dbline 1264
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1265
; 			  }
	xjmp L281
L461:
	.dbline 1266
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L463
X366:
	lds R24,_analog_available
	cpi R24,1
	brne L463
X367:
	.dbline 1266
	.dbline 1267
; 		 	  source = SET2_ANALOG;
	ldi R24,17
	sts _source,R24
	.dbline 1268
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1269
; 			  }
	xjmp L281
L463:
	.dbline 1270
; 		 else{
	.dbline 1271
; 		 	  source = SET1_SDI78;
	ldi R24,16
	sts _source,R24
	.dbline 1272
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1273
; 			  }
	.dbline 1274
; 		 break;
	xjmp L281
L465:
	.dbline 1279
; //Ali-Add End
; 
; 	 case SET3_ANALOG:
; //Ali-Add Start
; 		 if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L466
X368:
	lds R24,_audio_source_max
	cpi R24,7
	brne L466
X369:
	.dbline 1279
	.dbline 1280
; 		 	  source = SET2_SDI78;
	ldi R24,23
	sts _source,R24
	.dbline 1281
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1282
; 			  }
	xjmp L281
L466:
	.dbline 1283
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L468
X370:
	lds R24,_audio_source_max
	cpi R24,7
	brne L468
X371:
	.dbline 1283
	.dbline 1284
; 		 	  source = SET2_SDI56;
	ldi R24,22
	sts _source,R24
	.dbline 1285
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1286
; 			  }
	xjmp L281
L468:
	.dbline 1289
; //Ali-Add End
; //Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L470
X372:
	lds R24,_audio_source_max
	cpi R24,7
	brne L470
X373:
	.dbline 1289
	.dbline 1290
; 		 	  source = SET2_SDI34;
	ldi R24,21
	sts _source,R24
	.dbline 1291
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1292
; 			  }
	xjmp L281
L470:
	.dbline 1294
; //Ali-Rem		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L472
X374:
	lds R24,_audio_source_max
	cpi R24,7
	brne L472
X375:
	.dbline 1294
	.dbline 1295
; 		 	  source = SET2_SDI12;
	ldi R24,20
	sts _source,R24
	.dbline 1296
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1297
; 			  }
	xjmp L281
L472:
	.dbline 1298
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L474
X376:
	.dbline 1298
	.dbline 1299
; 		 	  source = SET2_AES110;
	ldi R24,19
	sts _source,R24
	.dbline 1300
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1301
; 			  }
	xjmp L281
L474:
	.dbline 1302
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L476
X377:
	.dbline 1302
	.dbline 1303
; 		 	  source = SET2_AES75;
	ldi R24,18
	sts _source,R24
	.dbline 1304
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1305
; 			  }
	xjmp L281
L476:
	.dbline 1306
; 		 else{
	.dbline 1307
; 		 	  source = SET2_ANALOG;
	ldi R24,17
	sts _source,R24
	.dbline 1308
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1309
; 			  }
	.dbline 1310
; 		 break;
	xjmp L281
L478:
	.dbline 1313
; 
; 	 case SET3_AES75:
; 		 if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L479
X378:
	lds R24,_analog_available
	cpi R24,1
	brne L479
X379:
	.dbline 1313
	.dbline 1314
; 		 	  source = SET3_ANALOG;
	ldi R24,24
	sts _source,R24
	.dbline 1315
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1316
; 			  }
	xjmp L281
L479:
	.dbline 1318
; //Ali-Add Start
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L481
X380:
	lds R24,_audio_source_max
	cpi R24,7
	brne L481
X381:
	.dbline 1318
	.dbline 1319
; 		 	  source = SET2_SDI78;
	ldi R24,23
	sts _source,R24
	.dbline 1320
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1321
; 			  }
	xjmp L281
L481:
	.dbline 1322
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L483
X382:
	lds R24,_audio_source_max
	cpi R24,7
	brne L483
X383:
	.dbline 1322
	.dbline 1323
; 		 	  source = SET2_SDI56;
	ldi R24,22
	sts _source,R24
	.dbline 1324
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1325
; 			  }
	xjmp L281
L483:
	.dbline 1328
; //Ali-Add End
; //Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L485
X384:
	lds R24,_audio_source_max
	cpi R24,7
	brne L485
X385:
	.dbline 1328
	.dbline 1329
; 		 	  source = SET2_SDI34;
	ldi R24,21
	sts _source,R24
	.dbline 1330
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1331
; 			  }
	xjmp L281
L485:
	.dbline 1333
; //Ali-Rem		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L487
X386:
	lds R24,_audio_source_max
	cpi R24,7
	brne L487
X387:
	.dbline 1333
	.dbline 1334
; 		 	  source = SET2_SDI12;
	ldi R24,20
	sts _source,R24
	.dbline 1335
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1336
; 			  }
	xjmp L281
L487:
	.dbline 1337
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L489
X388:
	.dbline 1337
	.dbline 1338
; 		 	  source = SET2_AES110;
	ldi R24,19
	sts _source,R24
	.dbline 1339
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1340
; 			  }
	xjmp L281
L489:
	.dbline 1341
; 		 else{
	.dbline 1342
; 		 	  source = SET2_AES75;
	ldi R24,18
	sts _source,R24
	.dbline 1343
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1344
; 			  } 
	.dbline 1345
; 		 break;
	xjmp L281
L491:
	.dbline 1348
; 
; 	 case SET3_AES110:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L492
X389:
	.dbline 1348
	.dbline 1349
; 		 	 source = SET3_AES75;
	ldi R24,25
	sts _source,R24
	.dbline 1350
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1351
; 			 }
	xjmp L281
L492:
	.dbline 1352
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L494
X390:
	lds R24,_analog_available
	cpi R24,1
	brne L494
X391:
	.dbline 1352
	.dbline 1353
; 		 	  source = SET3_ANALOG;
	ldi R24,24
	sts _source,R24
	.dbline 1354
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1355
; 			  }
	xjmp L281
L494:
	.dbline 1357
; //Ali-Add Start
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L496
X392:
	lds R24,_audio_source_max
	cpi R24,7
	brne L496
X393:
	.dbline 1357
	.dbline 1358
; 		 	  source = SET2_SDI78;
	ldi R24,23
	sts _source,R24
	.dbline 1359
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1360
; 			  }
	xjmp L281
L496:
	.dbline 1361
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L498
X394:
	lds R24,_audio_source_max
	cpi R24,7
	brne L498
X395:
	.dbline 1361
	.dbline 1362
; 		 	  source = SET2_SDI56;
	ldi R24,22
	sts _source,R24
	.dbline 1363
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1364
; 			  }
	xjmp L281
L498:
	.dbline 1367
; //Ali-Add End
; //Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L500
X396:
	lds R24,_audio_source_max
	cpi R24,7
	brne L500
X397:
	.dbline 1367
	.dbline 1368
; 		 	  source = SET2_SDI34;
	ldi R24,21
	sts _source,R24
	.dbline 1369
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1370
; 			  }
	xjmp L281
L500:
	.dbline 1372
; //Ali-Rem		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L502
X398:
	lds R24,_audio_source_max
	cpi R24,7
	brne L502
X399:
	.dbline 1372
	.dbline 1373
; 		 	  source = SET2_SDI12;
	ldi R24,20
	sts _source,R24
	.dbline 1374
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1375
; 			  }
	xjmp L281
L502:
	.dbline 1376
; 		 else{ 
	.dbline 1377
; 		 	   source = SET2_AES110;
	ldi R24,19
	sts _source,R24
	.dbline 1378
; 			   mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1379
; 			   }
	.dbline 1380
; 		 break;
	xjmp L281
L504:
	.dbline 1384
; 	
; 	 
; 	 case SET3_SDI12:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L505
X400:
	.dbline 1384
	.dbline 1385
; 		 	 source = SET3_AES110;
	ldi R24,26
	sts _source,R24
	.dbline 1386
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1387
; 			 }
	xjmp L281
L505:
	.dbline 1388
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L507
X401:
	.dbline 1388
	.dbline 1389
; 		 	 source = SET3_AES75;
	ldi R24,25
	sts _source,R24
	.dbline 1390
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1391
; 			 }
	xjmp L281
L507:
	.dbline 1392
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L509
X402:
	lds R24,_analog_available
	cpi R24,1
	brne L509
X403:
	.dbline 1392
	.dbline 1393
; 		 	  source = SET3_ANALOG;
	ldi R24,24
	sts _source,R24
	.dbline 1394
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1395
; 			  }
	xjmp L281
L509:
	.dbline 1397
; //Ali-Add Start
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L511
X404:
	lds R24,_audio_source_max
	cpi R24,7
	brne L511
X405:
	.dbline 1397
	.dbline 1398
; 		 	  source = SET2_SDI78;
	ldi R24,23
	sts _source,R24
	.dbline 1399
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1400
; 			  }
	xjmp L281
L511:
	.dbline 1402
; 
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L513
X406:
	lds R24,_audio_source_max
	cpi R24,7
	brne L513
X407:
	.dbline 1402
	.dbline 1403
; 		 	  source = SET2_SDI56;
	ldi R24,22
	sts _source,R24
	.dbline 1404
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1405
; 			  }
	xjmp L281
L513:
	.dbline 1408
; //Ali-Add End
; //Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L515
X408:
	lds R24,_audio_source_max
	cpi R24,7
	brne L515
X409:
	.dbline 1408
	.dbline 1409
; 		 	  source = SET2_SDI34;
	ldi R24,21
	sts _source,R24
	.dbline 1410
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1411
; 			  }
	xjmp L281
L515:
	.dbline 1412
; 		 else{
	.dbline 1413
; 		 	  source = SET2_SDI12;
	ldi R24,20
	sts _source,R24
	.dbline 1414
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1415
; 			  }
	.dbline 1416
; 		 break;
	xjmp L281
L517:
	.dbline 1420
; 
; 	 case SET3_SDI34:
; //Ali-Rem		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L518
X410:
	lds R24,_audio_source_max
	cpi R24,7
	brne L518
X411:
	.dbline 1420
	.dbline 1421
; 		 	  source = SET3_SDI12;
	ldi R24,27
	sts _source,R24
	.dbline 1422
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1423
; 			  }
	xjmp L281
L518:
	.dbline 1424
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L520
X412:
	.dbline 1424
	.dbline 1425
; 		 	  source = SET3_AES110;
	ldi R24,26
	sts _source,R24
	.dbline 1426
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1427
; 			  }
	xjmp L281
L520:
	.dbline 1428
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L522
X413:
	.dbline 1428
	.dbline 1429
; 		 	 source = SET3_AES75;
	ldi R24,25
	sts _source,R24
	.dbline 1430
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1431
; 			 }
	xjmp L281
L522:
	.dbline 1432
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L524
X414:
	lds R24,_analog_available
	cpi R24,1
	brne L524
X415:
	.dbline 1432
	.dbline 1433
; 		 	  source = SET3_ANALOG;
	ldi R24,24
	sts _source,R24
	.dbline 1434
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1435
; 			  }
	xjmp L281
L524:
	.dbline 1437
; //Ali-Add Start
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L526
X416:
	lds R24,_audio_source_max
	cpi R24,7
	brne L526
X417:
	.dbline 1437
	.dbline 1438
; 		 	  source = SET2_SDI78;
	ldi R24,23
	sts _source,R24
	.dbline 1439
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1440
; 		 	  }
	xjmp L281
L526:
	.dbline 1442
; 		 
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L528
X418:
	lds R24,_audio_source_max
	cpi R24,7
	brne L528
X419:
	.dbline 1442
	.dbline 1443
; 		 	  source = SET2_SDI56;
	ldi R24,22
	sts _source,R24
	.dbline 1444
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1445
; 			  }
	xjmp L281
L528:
	.dbline 1447
; //Ali-Add End
; 		 else{
	.dbline 1448
; 		 	  source = SET2_SDI34;
	ldi R24,21
	sts _source,R24
	.dbline 1449
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1450
; 			  }
	.dbline 1451
; 		 break;
	xjmp L281
L530:
	.dbline 1454
; //Ali-Add Start
; 	 case SET3_SDI56:
; 		 if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L531
X420:
	lds R24,_audio_source_max
	cpi R24,7
	brne L531
X421:
	.dbline 1454
	.dbline 1455
; 		 	  source = SET3_SDI34;
	ldi R24,28
	sts _source,R24
	.dbline 1456
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1457
; 			  }
	xjmp L281
L531:
	.dbline 1458
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L533
X422:
	lds R24,_audio_source_max
	cpi R24,7
	brne L533
X423:
	.dbline 1458
	.dbline 1459
; 		 	  source = SET3_SDI12;
	ldi R24,27
	sts _source,R24
	.dbline 1460
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1461
; 			  }
	xjmp L281
L533:
	.dbline 1462
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L535
X424:
	.dbline 1462
	.dbline 1463
; 		 	  source = SET3_AES110;
	ldi R24,26
	sts _source,R24
	.dbline 1464
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1465
; 			  }
	xjmp L281
L535:
	.dbline 1466
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L537
X425:
	.dbline 1466
	.dbline 1467
; 		 	 source = SET3_AES75;
	ldi R24,25
	sts _source,R24
	.dbline 1468
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1469
; 			 }
	xjmp L281
L537:
	.dbline 1470
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L539
X426:
	lds R24,_analog_available
	cpi R24,1
	brne L539
X427:
	.dbline 1470
	.dbline 1471
; 		 	  source = SET3_ANALOG;
	ldi R24,24
	sts _source,R24
	.dbline 1472
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1473
; 			  }
	xjmp L281
L539:
	.dbline 1474
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L541
X428:
	lds R24,_audio_source_max
	cpi R24,7
	brne L541
X429:
	.dbline 1474
	.dbline 1475
; 		 	  source = SET2_SDI78;
	ldi R24,23
	sts _source,R24
	.dbline 1476
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1477
; 			  }
	xjmp L281
L541:
	.dbline 1478
; 		 else{
	.dbline 1479
; 		 	  source = SET2_SDI56;
	ldi R24,22
	sts _source,R24
	.dbline 1480
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1481
; 			  }
	.dbline 1482
; 		 break;
	xjmp L281
L543:
	.dbline 1485
; 
; 	 case SET3_SDI78:
; 		 if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L544
X430:
	lds R24,_audio_source_max
	cpi R24,7
	brne L544
X431:
	.dbline 1485
	.dbline 1486
; 		 	  source = SET3_SDI56;
	ldi R24,29
	sts _source,R24
	.dbline 1487
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1488
; 			  }
	xjmp L281
L544:
	.dbline 1489
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L546
X432:
	lds R24,_audio_source_max
	cpi R24,7
	brne L546
X433:
	.dbline 1489
	.dbline 1490
; 		 	  source = SET3_SDI34;
	ldi R24,28
	sts _source,R24
	.dbline 1491
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1492
; 			  }
	xjmp L281
L546:
	.dbline 1493
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L548
X434:
	lds R24,_audio_source_max
	cpi R24,7
	brne L548
X435:
	.dbline 1493
	.dbline 1494
; 		 	  source = SET3_SDI12;
	ldi R24,27
	sts _source,R24
	.dbline 1495
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1496
; 			  }
	xjmp L281
L548:
	.dbline 1497
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L550
X436:
	.dbline 1497
	.dbline 1498
; 		 	  source = SET3_AES110;
	ldi R24,26
	sts _source,R24
	.dbline 1499
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1500
; 			  }
	xjmp L281
L550:
	.dbline 1501
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L552
X437:
	.dbline 1501
	.dbline 1502
; 		 	 source = SET3_AES75;
	ldi R24,25
	sts _source,R24
	.dbline 1503
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1504
; 			 }
	xjmp L281
L552:
	.dbline 1505
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L554
X438:
	lds R24,_analog_available
	cpi R24,1
	brne L554
X439:
	.dbline 1505
	.dbline 1506
; 		 	  source = SET3_ANALOG;
	ldi R24,24
	sts _source,R24
	.dbline 1507
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1508
; 			  }
	xjmp L281
L554:
	.dbline 1510
; 
; 		 else{
	.dbline 1511
; 		 	  source = SET2_SDI78;
	ldi R24,23
	sts _source,R24
	.dbline 1512
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1513
; 			  }
	.dbline 1514
; 		 break;
	xjmp L281
L280:
	.dbline 1518
; //Ali-Add End		 
; 	 
; 	 default:
; 			NOP();
	nop
	.dbline 1519
; 			}
L281:
	.dbline -2
L279:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e MODE5_TRANSLATE_PUSHBUTTONS _MODE5_TRANSLATE_PUSHBUTTONS fV
;          data1 -> R10
	.even
_MODE5_TRANSLATE_PUSHBUTTONS::
	xcall push_xgset300C
	mov R10,R16
	.dbline -1
	.dbline 1523
; 	}
; /**************************************************************************/
; void MODE5_TRANSLATE_PUSHBUTTONS(unsigned char data1)
; {
	.dbline 1524
;  if ((mode5_setup == SET2) || (mode5_setup == SET1)){
	lds R2,_mode5_setup
	mov R24,R2
	cpi R24,2
	breq L560
X442:
	cpi R24,1
	breq X707
	xjmp L558
X707:
X443:
L560:
	.dbline 1524
	.dbline 1525
;  	if (input_refresh == YES){
	lds R24,_input_refresh
	cpi R24,1
	breq X708
	xjmp L559
X708:
X444:
	.dbline 1525
	.dbline 1526
;  	   switch (screen){
	lds R20,_screen
	clr R21
	cpi R20,11
	ldi R30,0
	cpc R21,R30
	brne X709
	xjmp L658
X709:
X445:
	cpi R20,12
	ldi R30,0
	cpc R21,R30
	brne X710
	xjmp L672
X710:
X446:
	ldi R24,12
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brlt L716
X447:
L715:
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	breq L566
X448:
	cpi R20,3
	ldi R30,0
	cpc R21,R30
	brne X711
	xjmp L601
X711:
X449:
	xjmp L563
L716:
	cpi R20,100
	ldi R30,0
	cpc R21,R30
	brne X712
	xjmp L564
X712:
X450:
	cpi R20,101
	ldi R30,0
	cpc R21,R30
	brne X713
	xjmp L564
X713:
X451:
	cpi R20,102
	ldi R30,0
	cpc R21,R30
	brne X714
	xjmp L564
X714:
X452:
	cpi R20,103
	ldi R30,0
	cpc R21,R30
	brne X715
	xjmp L564
X715:
X453:
	cpi R20,104
	ldi R30,0
	cpc R21,R30
	brne X716
	xjmp L564
X716:
X454:
	xjmp L563
L566:
	.dbline 1528
; 	   case SOURCE_SCREEN:			// different source inputs
; 		 activity_counter = 0;		//reset the counter for supplementary screens
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 1530
; 		 
; 		 communication_mode = SOURCE_SCREEN;
	ldi R24,1
	sts _communication_mode,R24
	.dbline 1532
; 		 
;  		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R10,1
	rjmp L567
X455:
	.dbline 1532
	.dbline 1533
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	sts _refresh,R24
	.dbline 1535
; 		 
; 			preset = 0;
	sts _preset,R2
	.dbline 1536
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1537
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1539
; 			
; 			if ((input & 0x40) == 0){
	sbrc R24,6
	rjmp L569
X456:
	.dbline 1539
	.dbline 1540
; 			   input |=  0x40;	 // turn on input 4
	ori R24,64
	sts _input,R24
	.dbline 1541
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 1542
; 			   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 1543
; 			   s_input_number = NO4;
	sts _s_input_number,R24
	.dbline 1547
; 			   //if ((source == SDI12) || (source == SDI34)){
; 			   //	  s_input_number = NO2;
; 				  
; 			}
L569:
	.dbline 1548
; 		 }
L567:
	.dbline 1550
;  		 
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R10,3
	rjmp L571
X457:
	.dbline 1550
	.dbline 1551
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1553
; 		 
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1554
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1555
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1557
; 			
; 			if ((input & 0x10) == 0){
	sbrc R24,4
	rjmp L573
X458:
	.dbline 1557
	.dbline 1558
; 			   input |= 0x10;	 // turn on input 3
	ori R24,16
	sts _input,R24
	.dbline 1559
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 1560
; 			   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 1561
; 			   s_input_number = NO3;
	sts _s_input_number,R24
	.dbline 1565
; 			   //if ((source == SDI12) || (source == SDI34)){
; 			   //	  s_input_number = NO1;
; 				  
; 			}
L573:
	.dbline 1566
; 		  }
L571:
	.dbline 1568
;  		 
; 		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R10,5
	rjmp L575
X459:
	.dbline 1568
	.dbline 1569
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1571
; 		 
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1572
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1573
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1575
; 			
; 			if ((input & 0x04) == 0){
	sbrc R24,2
	rjmp L577
X460:
	.dbline 1575
	.dbline 1576
; 			   input |= 0x04;	 // turn on input 2
	ori R24,4
	sts _input,R24
	.dbline 1577
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 1578
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 1579
; 			   s_input_number = NO2;
	sts _s_input_number,R24
	.dbline 1581
; 			   
; 			}
L577:
	.dbline 1582
; 		 }
L575:
	.dbline 1584
;  		 
; 		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R10,6
	rjmp L579
X461:
	.dbline 1584
	.dbline 1585
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1587
; 		 
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1588
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1589
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1591
; 			
; 			if ((input & 0x02) == 0){
	sbrc R24,1
	rjmp L581
X462:
	.dbline 1591
	.dbline 1592
; 			   input |= 0x02;	 // turn on input 1
	ori R24,2
	sts _input,R24
	.dbline 1593
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 1594
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 1595
; 			   s_input_number = NO1;
	sts _s_input_number,R24
	.dbline 1596
; 			}
L581:
	.dbline 1597
; 		 }
L579:
	.dbline 1601
;  		 
; 		 // PRESET CHANGES
; 		 
; 		 if (mode5_setup != SET1){
	lds R24,_mode5_setup
	cpi R24,1
	brne X717
	xjmp L583
X717:
X463:
	.dbline 1601
	.dbline 1602
; 			if ((data1 & 0x01) != 0){	 // preset D
	sbrs R10,0
	rjmp L585
X464:
	.dbline 1602
	.dbline 1603
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1604
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1605
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1607
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 1609
; 		 
; 		 	   if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L587
X465:
	.dbline 1609
	.dbline 1610
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 1611
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1612
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1613
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1614
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1615
; 			   	  }
L587:
	.dbline 1616
; 		 	}
L585:
	.dbline 1618
; 		 	
; 			if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R10,2
	rjmp L589
X466:
	.dbline 1618
	.dbline 1619
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1620
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1622
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1624
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 1626
; 		 
; 		 	   if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L591
X467:
	.dbline 1626
	.dbline 1627
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 1628
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1629
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1630
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1631
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1632
; 			   	  }
L591:
	.dbline 1633
; 		 	}
L589:
	.dbline 1635
; 		 	
; 			if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R10,4
	rjmp L593
X468:
	.dbline 1635
	.dbline 1636
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1637
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1639
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1641
; 		 
; 		 	   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 1643
; 		 
; 		 	   if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L595
X469:
	.dbline 1643
	.dbline 1644
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 1645
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1646
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1647
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1648
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1649
; 			   	  }
L595:
	.dbline 1650
; 		 	}
L593:
	.dbline 1652
; 		 	
; 			if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R10,7
	rjmp L597
X470:
	.dbline 1652
	.dbline 1653
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1654
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1656
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1658
; 		 
; 		 	   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 1660
; 		 
; 		 	   if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L599
X471:
	.dbline 1660
	.dbline 1661
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 1662
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1663
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1664
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1665
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1666
; 			   	  }
L599:
	.dbline 1667
; 		    }
L597:
	.dbline 1668
; 		   }
L583:
	.dbline 1670
; 		   
; 		 SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 1671
; 		 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 1673
; 		 
; 		 break;
	xjmp L564
L601:
	.dbline 1676
; 		 
; 	case PRESET_SCREEN:			// different mix inputs
; 		 activity_counter = 0;
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 1677
; 		 screen_display = PRESET_SCREEN;	 // display the source screen
	ldi R24,3
	sts _screen_display,R24
	.dbline 1680
;  		 //information_refresh = YES; // send preset information
; 		 
; 		 communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1681
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 1683
; 		 
;  		 if ((data1 & 0x01) != 0){	 // preset D
	sbrs R10,0
	rjmp L602
X472:
	.dbline 1683
	.dbline 1684
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1685
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1686
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1687
;  	   	 	   if (((input & 0x80) != 0) && (preset_selector == LEFT)){
	lds R2,_input
	sbrs R2,7
	rjmp L604
X473:
	lds R2,_preset_selector
	tst R2
	brne L604
X474:
	.dbline 1687
	.dbline 1688
; 			   	  input |=  0x80;	  	 // turn on preset D
	lds R24,_input
	ori R24,128
	sts _input,R24
	.dbline 1689
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1690
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1691
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1692
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 1693
; 			   	  }
	xjmp L605
L604:
	.dbline 1694
; 			   else if (((input & 0x80) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,7
	rjmp L606
X475:
	lds R24,_preset_selector
	cpi R24,1
	brne L606
X476:
	.dbline 1694
	.dbline 1695
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 1696
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1697
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1698
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1699
; 			   	  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1700
; 			 	  }
	xjmp L607
L606:
	.dbline 1701
; 			   else if (((input & 0x80) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,7
	rjmp L608
X477:
	lds R24,_preset_selector
	cpi R24,2
	brne L608
X478:
	.dbline 1701
	.dbline 1702
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 1703
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1704
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1705
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1706
; 			   	  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 1707
; 			 	  }
	xjmp L609
L608:
	.dbline 1708
; 			   else if (((input & 0x80) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,7
	rjmp L610
X479:
	lds R24,_preset_selector
	cpi R24,3
	brne L610
X480:
	.dbline 1708
	.dbline 1709
; 			   	  input &= ~0x80;		// turn off preset D
	mov R24,R2
	andi R24,127
	sts _input,R24
	.dbline 1710
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1711
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1712
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 1713
; 			   	  }
	xjmp L611
L610:
	.dbline 1714
; 			   else{
	.dbline 1715
; 			   	  input |=  0x80;	  	 // turn on preset D
	lds R24,_input
	ori R24,128
	sts _input,R24
	.dbline 1716
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1717
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1718
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1719
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1720
; 			   	  }
L611:
L609:
L607:
L605:
	.dbline 1721
; 		 	}
L602:
	.dbline 1722
; 		 	if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R10,2
	rjmp L612
X481:
	.dbline 1722
	.dbline 1723
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1724
; 		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1725
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1727
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   if (((input & 0x20) != 0) && (preset_selector == LEFT)){
	lds R2,_input
	sbrs R2,5
	rjmp L614
X482:
	lds R2,_preset_selector
	tst R2
	brne L614
X483:
	.dbline 1727
	.dbline 1728
; 			   	  input |=  0x20;	  	 // turn on preset C
	lds R24,_input
	ori R24,32
	sts _input,R24
	.dbline 1729
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1730
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1731
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1732
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 1733
; 			   	  }
	xjmp L615
L614:
	.dbline 1734
; 			   else if (((input & 0x20) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,5
	rjmp L616
X484:
	lds R24,_preset_selector
	cpi R24,1
	brne L616
X485:
	.dbline 1734
	.dbline 1735
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 1736
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1737
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1738
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1739
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1740
; 			   	  }
	xjmp L617
L616:
	.dbline 1741
; 			   else if (((input & 0x20) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,5
	rjmp L618
X486:
	lds R24,_preset_selector
	cpi R24,2
	brne L618
X487:
	.dbline 1741
	.dbline 1742
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 1743
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1744
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1745
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1746
; 				  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 1747
; 			   	  }
	xjmp L619
L618:
	.dbline 1748
; 			   else if (((input & 0x20) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,5
	rjmp L620
X488:
	lds R24,_preset_selector
	cpi R24,3
	brne L620
X489:
	.dbline 1748
	.dbline 1749
; 			   	  input &= ~0x20;		// turn off preset C
	mov R24,R2
	andi R24,223
	sts _input,R24
	.dbline 1750
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1751
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1752
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 1753
; 			   	  }
	xjmp L621
L620:
	.dbline 1754
; 			   else{
	.dbline 1755
; 			   	  input |=  0x20;	  	 // turn on preset C
	lds R24,_input
	ori R24,32
	sts _input,R24
	.dbline 1756
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1757
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1758
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1759
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1760
; 			   	  }
L621:
L619:
L617:
L615:
	.dbline 1761
; 		 	}
L612:
	.dbline 1762
; 		 	if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R10,4
	rjmp L622
X490:
	.dbline 1762
	.dbline 1763
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1764
; 		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1765
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1767
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   if (((input & 0x08) != 0) && (preset_selector == LEFT)){
	lds R2,_input
	sbrs R2,3
	rjmp L624
X491:
	lds R2,_preset_selector
	tst R2
	brne L624
X492:
	.dbline 1767
	.dbline 1768
; 			   	  input |=  0x08;	  	 // turn on preset B
	lds R24,_input
	ori R24,8
	sts _input,R24
	.dbline 1769
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1770
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1771
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1772
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 1773
; 			   	  }
	xjmp L625
L624:
	.dbline 1774
; 			   else if (((input & 0x08) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,3
	rjmp L626
X493:
	lds R24,_preset_selector
	cpi R24,1
	brne L626
X494:
	.dbline 1774
	.dbline 1775
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 1776
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1777
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1778
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1779
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1780
; 			   	  }
	xjmp L627
L626:
	.dbline 1781
; 			   else if (((input & 0x08) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,3
	rjmp L628
X495:
	lds R24,_preset_selector
	cpi R24,2
	brne L628
X496:
	.dbline 1781
	.dbline 1782
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 1783
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1784
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1785
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1786
; 				  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 1787
; 			   	  }
	xjmp L629
L628:
	.dbline 1788
; 			   else if (((input & 0x08) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,3
	rjmp L630
X497:
	lds R24,_preset_selector
	cpi R24,3
	brne L630
X498:
	.dbline 1788
	.dbline 1789
; 			   	  input &= ~0x08;		// turn off preset B
	mov R24,R2
	andi R24,247
	sts _input,R24
	.dbline 1790
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1791
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1792
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 1793
; 			   	  }
	xjmp L631
L630:
	.dbline 1794
; 			   else{
	.dbline 1795
; 			   	  input |=  0x08;	  	 // turn on preset B
	lds R24,_input
	ori R24,8
	sts _input,R24
	.dbline 1796
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1797
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1798
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1799
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1800
; 			   	  }
L631:
L629:
L627:
L625:
	.dbline 1801
; 		 	}
L622:
	.dbline 1802
; 		 	if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R10,7
	rjmp L632
X499:
	.dbline 1802
	.dbline 1803
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1804
; 		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1805
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1807
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   if (((input & 0x01) != 0) && (preset_selector == LEFT)){
	lds R2,_input
	sbrs R2,0
	rjmp L634
X500:
	lds R2,_preset_selector
	tst R2
	brne L634
X501:
	.dbline 1807
	.dbline 1808
; 			   	  input |=  0x01;	  	 // turn on preset A
	lds R24,_input
	ori R24,1
	sts _input,R24
	.dbline 1809
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1810
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1811
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1812
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 1813
; 			   	  }
	xjmp L635
L634:
	.dbline 1814
; 			   else if (((input & 0x01) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,0
	rjmp L636
X502:
	lds R24,_preset_selector
	cpi R24,1
	brne L636
X503:
	.dbline 1814
	.dbline 1815
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 1816
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1817
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1818
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1819
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1820
; 			   	  }
	xjmp L637
L636:
	.dbline 1821
; 			   else if (((input & 0x01) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,0
	rjmp L638
X504:
	lds R24,_preset_selector
	cpi R24,2
	brne L638
X505:
	.dbline 1821
	.dbline 1822
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 1823
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1824
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1825
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1826
; 				  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 1827
; 			   	  }
	xjmp L639
L638:
	.dbline 1828
; 			   else if (((input & 0x01) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,0
	rjmp L640
X506:
	lds R24,_preset_selector
	cpi R24,3
	brne L640
X507:
	.dbline 1828
	.dbline 1829
; 			   	  input &= ~0x01;		// turn off preset A
	mov R24,R2
	andi R24,254
	sts _input,R24
	.dbline 1830
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1831
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1832
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 1833
; 			   	  }
	xjmp L641
L640:
	.dbline 1834
; 			   else{
	.dbline 1835
; 			   	  input |=  0x01;	  	 // turn on preset A
	lds R24,_input
	ori R24,1
	sts _input,R24
	.dbline 1836
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1837
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1838
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1839
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1840
; 			   	  }
L641:
L639:
L637:
L635:
	.dbline 1841
; 		    }
L632:
	.dbline 1845
; 		 
; 		 // SOURCE CHANGES
; 		 
; 		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R10,1
	rjmp L642
X508:
	.dbline 1845
	.dbline 1847
;  	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1848
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 1849
; 		 	preset = 0;
	sts _preset,R2
	.dbline 1850
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1851
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1852
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1854
; 		 
; 		 	communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1856
; 		 
; 			if ((input & 0x40) == 0){
	lds R2,_input
	sbrc R2,6
	rjmp L644
X509:
	.dbline 1856
	.dbline 1857
; 			   input |=  0x40;	 // turn on input 4
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 1858
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 1859
; 			   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 1860
; 			   s_input_number = NO4;
	sts _s_input_number,R24
	.dbline 1861
; 			   }
L644:
	.dbline 1862
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1863
; 		 }
L642:
	.dbline 1864
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R10,3
	rjmp L646
X510:
	.dbline 1864
	.dbline 1866
;  	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1867
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 1868
; 		 	preset = 0;
	sts _preset,R2
	.dbline 1869
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1870
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1871
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1873
; 		 
; 		 	communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1875
; 		 
; 			if ((input & 0x10) == 0){
	lds R2,_input
	sbrc R2,4
	rjmp L648
X511:
	.dbline 1875
	.dbline 1876
; 			   input |= 0x10;	 // turn on input 3
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 1877
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 1878
; 			   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 1879
; 			   s_input_number = NO3;
	sts _s_input_number,R24
	.dbline 1880
; 			   }
L648:
	.dbline 1881
; 		  PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1882
; 		 }
L646:
	.dbline 1883
;  		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R10,5
	rjmp L650
X512:
	.dbline 1883
	.dbline 1885
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1886
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 1887
; 		 	preset = 0;
	sts _preset,R2
	.dbline 1888
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1889
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1890
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1892
; 		    
; 			communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1894
; 		 
; 			if ((input & 0x04) == 0){
	lds R2,_input
	sbrc R2,2
	rjmp L652
X513:
	.dbline 1894
	.dbline 1895
; 			   input |= 0x04;	 // turn on input 2
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 1896
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 1897
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 1898
; 			   s_input_number = NO2;
	sts _s_input_number,R24
	.dbline 1899
; 			   }
L652:
	.dbline 1900
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1901
; 		 }
L650:
	.dbline 1902
;  		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R10,6
	rjmp L654
X514:
	.dbline 1902
	.dbline 1904
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		    screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1905
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 1906
; 		 	preset = 0;
	sts _preset,R2
	.dbline 1907
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1908
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1909
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1911
; 		 
; 		    communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1913
; 		 
; 			if ((input & 0x02) == 0){
	lds R2,_input
	sbrc R2,1
	rjmp L656
X515:
	.dbline 1913
	.dbline 1914
; 			   input |= 0x02;	 // turn on input 1
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 1915
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 1916
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 1917
; 			   s_input_number = NO1;
	sts _s_input_number,R24
	.dbline 1918
; 			   }
L656:
	.dbline 1919
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1920
; 		 }
L654:
	.dbline 1921
; 		 SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 1922
; 	  	 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 1924
; 		 
; 		 break;
	xjmp L564
L658:
	.dbline 1927
; 	
; 	case LEFT_MIX_SCREEN:
; 		 refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1929
; 		 
; 		 communication_mode = LEFT_MIX_SCREEN;
	ldi R24,11
	sts _communication_mode,R24
	.dbline 1931
; 		 
; 		 if (preset_index == PRESETA){
	lds R2,_preset_index
	tst R2
	brne L659
X516:
	.dbline 1931
	.dbline 1932
; 			STORE_MIX_CHANNELS_VALUESA_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESA_L
	.dbline 1933
; 			REFRESH_MIX_OUTPUT_LEDSA_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSA_L
	.dbline 1934
; 			command1 = mix_channelsA_Ldata;
	lds R2,_mix_channelsA_Ldata
	sts _command1,R2
	.dbline 1935
; 			}
L659:
	.dbline 1937
; 		 
; 		 if (preset_index == PRESETB){
	lds R24,_preset_index
	cpi R24,1
	brne L661
X517:
	.dbline 1937
	.dbline 1938
; 		 	STORE_MIX_CHANNELS_VALUESB_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESB_L
	.dbline 1939
; 			REFRESH_MIX_OUTPUT_LEDSB_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSB_L
	.dbline 1940
; 			command1 = mix_channelsB_Ldata;
	lds R2,_mix_channelsB_Ldata
	sts _command1,R2
	.dbline 1941
; 			}
L661:
	.dbline 1943
; 		 
; 		 if (preset_index == PRESETC){
	lds R24,_preset_index
	cpi R24,2
	brne L663
X518:
	.dbline 1943
	.dbline 1944
; 		 	STORE_MIX_CHANNELS_VALUESC_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESC_L
	.dbline 1945
; 			REFRESH_MIX_OUTPUT_LEDSC_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSC_L
	.dbline 1946
; 			command1 = mix_channelsC_Ldata;
	lds R2,_mix_channelsC_Ldata
	sts _command1,R2
	.dbline 1947
; 			}
L663:
	.dbline 1949
; 		 
; 		 if (preset_index == PRESETD){
	lds R24,_preset_index
	cpi R24,3
	brne L665
X519:
	.dbline 1949
	.dbline 1950
; 		 	STORE_MIX_CHANNELS_VALUESD_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESD_L
	.dbline 1951
; 			REFRESH_MIX_OUTPUT_LEDSD_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSD_L
	.dbline 1952
; 			command1 = mix_channelsD_Ldata;
	lds R2,_mix_channelsD_Ldata
	sts _command1,R2
	.dbline 1953
; 			}
L665:
	.dbline 1955
; 			
; 		 user_change = YES;		   // do not show the MIX SETUP window
	ldi R24,1
	sts _user_change,R24
	.dbline 1957
; 		 		  
; 		 break;
	xjmp L564
L672:
	.dbline 1980
; 	
; 	case SETUP_SCREEN:
; 		 // if in SETUP the pushbuttons will do nothing
; 		 break;
; 	
; 	case SYSTEM_SETUP_SCREEN:
; 		 // if in SYSTEM SETUP the pushbuttons will do nothing
; 		 break;
; 	
; 	case ASSIGN_SETUP_SCREEN:
; 		 // if in ASSIGN SETUP the pushbuttons will do nothing
; 		 break;
; 		 
; 	case VERSION_SCREEN:
; 		 // if in VERSION the pushbuttons will do nothing
; 		 break;
; 	
; 	case INPUT_SCREEN:
; 		 // if in INPUT the pushbuttons will do nothing
; 		 break;
; 		 	 
; 	case RIGHT_MIX_SCREEN:
; 		 refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1982
; 		 
; 		 communication_mode = RIGHT_MIX_SCREEN;
	ldi R24,12
	sts _communication_mode,R24
	.dbline 1984
; 		 
; 		 if (preset_index == PRESETA){
	lds R2,_preset_index
	tst R2
	brne L673
X520:
	.dbline 1984
	.dbline 1985
; 			STORE_MIX_CHANNELS_VALUESA_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESA_R
	.dbline 1986
; 			REFRESH_MIX_OUTPUT_LEDSA_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSA_R
	.dbline 1987
; 			command2 = mix_channelsA_Rdata;
	lds R2,_mix_channelsA_Rdata
	sts _command2,R2
	.dbline 1988
; 			}
L673:
	.dbline 1989
; 		 if (preset_index == PRESETB){
	lds R24,_preset_index
	cpi R24,1
	brne L675
X521:
	.dbline 1989
	.dbline 1990
; 		    STORE_MIX_CHANNELS_VALUESB_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESB_R
	.dbline 1991
; 			REFRESH_MIX_OUTPUT_LEDSB_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSB_R
	.dbline 1992
; 			command2 = mix_channelsB_Rdata;
	lds R2,_mix_channelsB_Rdata
	sts _command2,R2
	.dbline 1993
; 			}
L675:
	.dbline 1994
; 		 if (preset_index == PRESETC){
	lds R24,_preset_index
	cpi R24,2
	brne L677
X522:
	.dbline 1994
	.dbline 1995
; 		 	STORE_MIX_CHANNELS_VALUESC_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESC_R
	.dbline 1996
; 			REFRESH_MIX_OUTPUT_LEDSC_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSC_R
	.dbline 1997
; 			command2 = mix_channelsC_Rdata;
	lds R2,_mix_channelsC_Rdata
	sts _command2,R2
	.dbline 1998
; 			}
L677:
	.dbline 1999
; 		 if (preset_index == PRESETD){
	lds R24,_preset_index
	cpi R24,3
	brne L679
X523:
	.dbline 1999
	.dbline 2000
; 		 	STORE_MIX_CHANNELS_VALUESD_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESD_R
	.dbline 2001
; 			REFRESH_MIX_OUTPUT_LEDSD_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSD_R
	.dbline 2002
; 			command2 = mix_channelsD_Rdata;
	lds R2,_mix_channelsD_Rdata
	sts _command2,R2
	.dbline 2003
; 			}
L679:
	.dbline 2005
; 			
; 		 user_change = YES;		   // do not show the MIX SETUP window
	ldi R24,1
	sts _user_change,R24
	.dbline 2007
; 		 		  
; 		 break;
	xjmp L564
L563:
	.dbline 2011
; 		 
; 	default:			// different source inputs
;  		 //refresh = YES;	   //you must update the screen to acknowledge the change
; 		 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 2012
; 		 activity_counter = 0;		//reset the counter for supplementary screens
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 2014
; 
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 2016
; 		 		   
; 		 if (mode5_setup != SET1){
	lds R24,_mode5_setup
	cpi R24,1
	brne X718
	xjmp L681
X718:
X524:
	.dbline 2016
	.dbline 2017
; 			if ((data1 & 0x01) != 0){	 // preset D
	sbrs R10,0
	rjmp L683
X525:
	.dbline 2017
	.dbline 2018
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2019
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2021
;  	   	 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2023
; 		 
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2024
; 		 	   if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L685
X526:
	.dbline 2024
	.dbline 2025
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 2026
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 2027
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 2028
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2029
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2030
; 			   	  }
L685:
	.dbline 2031
; 		 	}
L683:
	.dbline 2032
; 		 	if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R10,2
	rjmp L687
X527:
	.dbline 2032
	.dbline 2033
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2034
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2037
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2039
; 		 			   
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2040
; 		 	   if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L689
X528:
	.dbline 2040
	.dbline 2041
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 2042
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 2043
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 2044
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2045
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2046
; 			   	  }
L689:
	.dbline 2047
; 		 	}
L687:
	.dbline 2048
; 		 	if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R10,4
	rjmp L691
X529:
	.dbline 2048
	.dbline 2049
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2050
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2053
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2055
; 		 
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2056
; 		 	   if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L693
X530:
	.dbline 2056
	.dbline 2057
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 2058
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 2059
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 2060
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2061
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2062
; 			   	  }
L693:
	.dbline 2063
; 		 	}
L691:
	.dbline 2064
; 		 	if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R10,7
	rjmp L695
X531:
	.dbline 2064
	.dbline 2065
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2066
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2069
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2071
; 		 
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2072
; 		 	   if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L697
X532:
	.dbline 2072
	.dbline 2073
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 2074
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 2075
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2076
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2077
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2078
; 			   	  }
L697:
	.dbline 2079
; 		    }
L695:
	.dbline 2080
;  		  }
L681:
	.dbline 2082
; 		  
; 		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R10,1
	rjmp L699
X533:
	.dbline 2082
	.dbline 2083
;  	   	 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,4999
	ldi R25,19
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2086
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2087
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2088
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2089
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2091
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2093
; 		    
; 			if ((input & 0x40) == 0){
	lds R2,_input
	sbrc R2,6
	rjmp L701
X534:
	.dbline 2093
	.dbline 2094
; 			   input |=  0x40;	 // turn on input 4
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 2095
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 2096
; 			   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 2097
; 			   s_input_number = NO4;
	sts _s_input_number,R24
	.dbline 2098
; 			   }
L701:
	.dbline 2099
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2100
; 		 }
L699:
	.dbline 2101
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R10,3
	rjmp L703
X535:
	.dbline 2101
	.dbline 2102
;  	   	 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,4999
	ldi R25,19
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2104
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2108
; 						
; 			//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2109
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2110
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2111
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2112
; 		 	if ((input & 0x10) == 0){
	lds R2,_input
	sbrc R2,4
	rjmp L705
X536:
	.dbline 2112
	.dbline 2113
; 			   input |= 0x10;	 // turn on input 3
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 2114
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 2115
; 			   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 2116
; 			   s_input_number = NO3;
	sts _s_input_number,R24
	.dbline 2117
; 			   }
L705:
	.dbline 2118
; 		  PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2119
; 		 }
L703:
	.dbline 2120
;  		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R10,5
	rjmp L707
X537:
	.dbline 2120
	.dbline 2121
; 		 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,4999
	ldi R25,19
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2123
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2127
; 			
; 			//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2128
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2129
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2130
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2131
; 		 	if ((input & 0x04) == 0){
	lds R2,_input
	sbrc R2,2
	rjmp L709
X538:
	.dbline 2131
	.dbline 2132
; 			   input |= 0x04;	 // turn on input 2
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 2133
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 2134
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 2135
; 			   s_input_number = NO2;
	sts _s_input_number,R24
	.dbline 2136
; 			   }
L709:
	.dbline 2137
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2138
; 		 }
L707:
	.dbline 2139
;  		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R10,6
	rjmp L711
X539:
	.dbline 2139
	.dbline 2140
; 		 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,4999
	ldi R25,19
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2142
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2146
; 			
; 			//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		    //screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2147
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2148
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2149
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2150
; 		    if ((input & 0x02) == 0){
	lds R2,_input
	sbrc R2,1
	rjmp L713
X540:
	.dbline 2150
	.dbline 2151
; 			   input |= 0x02;	 // turn on input 1
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 2152
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 2153
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 2154
; 			   s_input_number = NO1;
	sts _s_input_number,R24
	.dbline 2155
; 			   }
L713:
	.dbline 2156
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2157
; 		 }
L711:
	.dbline 2158
; 	  SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 2159
; 	  PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 2160
; 	  }
L564:
	.dbline 2162
;  	 //PORTA = OUTPUT_LEDS(input, 0xFF);
; 	 SHIFT_OUT_LEDS();
	xcall _SHIFT_OUT_LEDS
	.dbline 2163
; 	 input_refresh = NO;
	clr R2
	sts _input_refresh,R2
	.dbline 2164
;  	 }
	.dbline 2165
;    }
	xjmp L559
L558:
	.dbline 2167
;   
;  else if (mode5_setup == SET1){
	lds R24,_mode5_setup
	cpi R24,1
	breq X719
	xjmp L717
X719:
X541:
	.dbline 2167
	.dbline 2168
;   if (input_refresh == YES){
	lds R24,_input_refresh
	cpi R24,1
	breq X720
	xjmp L719
X720:
X542:
	.dbline 2168
	.dbline 2169
;  	switch (screen){
	lds R20,_screen
	clr R21
	cpi R20,11
	ldi R30,0
	cpc R21,R30
	brne X721
	xjmp L790
X721:
X543:
	cpi R20,12
	ldi R30,0
	cpc R21,R30
	brne X722
	xjmp L804
X722:
X544:
	ldi R24,12
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brlt L848
X545:
L847:
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	breq L724
X546:
	cpi R20,3
	ldi R30,0
	cpc R21,R30
	brne X723
	xjmp L757
X723:
X547:
	xjmp L721
L848:
	cpi R20,100
	ldi R30,0
	cpc R21,R30
	brne X724
	xjmp L722
X724:
X548:
	cpi R20,101
	ldi R30,0
	cpc R21,R30
	brne X725
	xjmp L722
X725:
X549:
	cpi R20,102
	ldi R30,0
	cpc R21,R30
	brne X726
	xjmp L722
X726:
X550:
	cpi R20,103
	ldi R30,0
	cpc R21,R30
	brne X727
	xjmp L722
X727:
X551:
	cpi R20,104
	ldi R30,0
	cpc R21,R30
	brne X728
	xjmp L722
X728:
X552:
	xjmp L721
L724:
	.dbline 2172
; 	case SOURCE_SCREEN:			// different source inputs
; 		 //screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 activity_counter = 0;		//reset the counter for supplementary screens
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 2174
; 		 
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 2176
; 		 
;  		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R10,1
	rjmp L725
X553:
	.dbline 2176
	.dbline 2177
;  	   	 	preset = 0;
	sts _preset,R2
	.dbline 2178
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2179
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2181
; 			
; 			if ((input & 0x40) == 0){
	sbrc R24,6
	rjmp L727
X554:
	.dbline 2181
	.dbline 2182
; 			   input |=  0x40;	 // turn on input 4
	ori R24,64
	sts _input,R24
	.dbline 2183
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 2184
; 			   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 2185
; 			   s_input_number = NO4;
	sts _s_input_number,R24
	.dbline 2189
; 			   //if ((source == SDI12) || (source == SDI34)){
; 			   //	  s_input_number = NO2;
; 				//  }
;     		}
L727:
	.dbline 2190
; 		 }
L725:
	.dbline 2191
;  		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R10,3
	rjmp L729
X555:
	.dbline 2191
	.dbline 2192
;  	   	 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2193
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2194
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2196
; 			
; 			if ((input & 0x10) == 0){
	sbrc R24,4
	rjmp L731
X556:
	.dbline 2196
	.dbline 2197
; 			   input |= 0x10;	 // turn on input 3
	ori R24,16
	sts _input,R24
	.dbline 2198
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 2199
; 		   	   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 2200
; 			   s_input_number = NO3;
	sts _s_input_number,R24
	.dbline 2204
; 			   //if ((source == SDI12) || (source == SDI34)){
; 			//	  s_input_number = NO1;
; 			//	  }
; 			}
L731:
	.dbline 2205
; 		  }
L729:
	.dbline 2206
;  		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R10,5
	rjmp L733
X557:
	.dbline 2206
	.dbline 2207
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2208
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2209
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2211
; 			
; 			if ((input & 0x04) == 0){
	sbrc R24,2
	rjmp L735
X558:
	.dbline 2211
	.dbline 2212
; 			   input |= 0x04;	 // turn on input 2
	ori R24,4
	sts _input,R24
	.dbline 2213
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 2214
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 2215
; 			   s_input_number = NO2;
	sts _s_input_number,R24
	.dbline 2216
; 			}
L735:
	.dbline 2217
; 		 }
L733:
	.dbline 2218
;  		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R10,6
	rjmp L737
X559:
	.dbline 2218
	.dbline 2219
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2220
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2221
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2223
; 			
; 			if ((input & 0x02) == 0){
	sbrc R24,1
	rjmp L739
X560:
	.dbline 2223
	.dbline 2224
; 			   input |= 0x02;	 // turn on input 1
	ori R24,2
	sts _input,R24
	.dbline 2225
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 2226
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 2227
; 			   s_input_number = NO1;
	sts _s_input_number,R24
	.dbline 2228
; 			}
L739:
	.dbline 2229
; 		 }
L737:
	.dbline 2235
;  		 
; 		 // PRESET CHANGES
; 		 
; 		 //if (format > PCM){
; 		    
; 			if ((data1 & 0x01) != 0){	 // preset D
	sbrs R10,0
	rjmp L741
X561:
	.dbline 2235
	.dbline 2236
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2237
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2240
;  	   	 	   //information_refresh = YES; // send preset information
; 			   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2242
; 		 
; 		 	   if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L743
X562:
	.dbline 2242
	.dbline 2243
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 2244
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 2245
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 2246
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2247
; 				  preset_index = PRESETD;
	ldi R24,3
	sts _preset_index,R24
	.dbline 2248
; 			   	  }
	xjmp L744
L743:
	.dbline 2249
; 			   else{
	.dbline 2250
; 			   	  input &= ~0x80;		// turn off preset D
	lds R24,_input
	andi R24,127
	sts _input,R24
	.dbline 2251
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2252
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2253
; 			   	  preset_index = PRESETD;
	ldi R24,3
	sts _preset_index,R24
	.dbline 2254
; 			   	  }
L744:
	.dbline 2255
; 		 	}
L741:
	.dbline 2256
; 		 	if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R10,2
	rjmp L745
X563:
	.dbline 2256
	.dbline 2257
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2258
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2261
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2263
; 		 
; 			   if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L747
X564:
	.dbline 2263
	.dbline 2264
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 2265
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 2266
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 2267
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2268
; 			   	  preset_index = PRESETC;
	ldi R24,2
	sts _preset_index,R24
	.dbline 2269
; 			   	  }
	xjmp L748
L747:
	.dbline 2270
; 			   else{
	.dbline 2271
; 			   	  input &= ~0x20;		// turn off preset C
	lds R24,_input
	andi R24,223
	sts _input,R24
	.dbline 2272
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2273
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2274
; 			   	  preset_index = PRESETC;
	ldi R24,2
	sts _preset_index,R24
	.dbline 2275
; 			   	  }
L748:
	.dbline 2276
; 		 	}
L745:
	.dbline 2277
; 		 	if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R10,4
	rjmp L749
X565:
	.dbline 2277
	.dbline 2278
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2279
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2282
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2284
; 		 
; 			   if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L751
X566:
	.dbline 2284
	.dbline 2285
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 2286
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 2287
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 2288
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2289
; 			   	  preset_index = PRESETB;
	ldi R24,1
	sts _preset_index,R24
	.dbline 2290
; 			   	  }
	xjmp L752
L751:
	.dbline 2291
; 			   else{
	.dbline 2292
; 			   	  input &= ~0x08;		// turn off preset B
	lds R24,_input
	andi R24,247
	sts _input,R24
	.dbline 2293
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2294
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2295
; 			   	  preset_index = PRESETB;
	ldi R24,1
	sts _preset_index,R24
	.dbline 2296
; 			   	  }
L752:
	.dbline 2297
; 		 	}
L749:
	.dbline 2298
; 		 	if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R10,7
	rjmp L753
X567:
	.dbline 2298
	.dbline 2299
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2300
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2303
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2305
; 		 
; 			   if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L755
X568:
	.dbline 2305
	.dbline 2306
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 2307
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 2308
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2309
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2310
; 			   	  preset_index = PRESETA;
	clr R2
	sts _preset_index,R2
	.dbline 2311
; 			   	  }
	xjmp L756
L755:
	.dbline 2312
; 			   else{
	.dbline 2313
; 			   	  input &= ~0x01;		// turn off preset A
	lds R24,_input
	andi R24,254
	sts _input,R24
	.dbline 2314
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2315
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2316
; 			   	  preset_index = PRESETA;
	sts _preset_index,R2
	.dbline 2317
; 			   	  }
L756:
	.dbline 2318
; 		    }
L753:
	.dbline 2320
; 			
; 		 SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 2321
; 		 break;
	xjmp L722
L757:
	.dbline 2324
; 			 
; 	case PRESET_SCREEN:			// different mix inputs
; 		 activity_counter = 0;
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 2325
; 		 screen_display = PRESET_SCREEN;	 // display the source screen
	ldi R24,3
	sts _screen_display,R24
	.dbline 2329
;  		 //refresh = YES;	   //you must update the screen to acknowledge the change
; 		 //information_refresh = YES; // send preset information
; 		 
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 2330
; 		 communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2332
; 		 
;  		 if ((data1 & 0x01) != 0){	// preset D
	sbrs R10,0
	rjmp L758
X569:
	.dbline 2332
	.dbline 2333
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2334
; 		    if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L760
X570:
	.dbline 2334
	.dbline 2335
; 			   input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 2336
; 			   input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 2337
; 			   preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 2338
; 			   preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2339
; 			   preset_index = PRESETD;
	ldi R24,3
	sts _preset_index,R24
	.dbline 2340
; 			   }
	xjmp L761
L760:
	.dbline 2341
; 			else{
	.dbline 2342
; 			   input &= ~0x80;		// turn off preset D
	lds R24,_input
	andi R24,127
	sts _input,R24
	.dbline 2343
; 			   preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2344
; 			   preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2345
; 			   preset_index = PRESETD;
	ldi R24,3
	sts _preset_index,R24
	.dbline 2346
; 			   }
L761:
	.dbline 2347
; 		 }
L758:
	.dbline 2348
;  		 if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R10,2
	rjmp L762
X571:
	.dbline 2348
	.dbline 2349
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2350
; 		    if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L764
X572:
	.dbline 2350
	.dbline 2351
; 			   input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 2352
; 			   input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 2353
; 			   preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 2354
; 			   preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2355
; 			   preset_index = PRESETC;
	ldi R24,2
	sts _preset_index,R24
	.dbline 2356
; 			   }
	xjmp L765
L764:
	.dbline 2357
; 			else{
	.dbline 2358
; 			   input &= ~0x20;		// turn off preset C
	lds R24,_input
	andi R24,223
	sts _input,R24
	.dbline 2359
; 			   preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2360
; 			   preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2361
; 			   preset_index = PRESETC;
	ldi R24,2
	sts _preset_index,R24
	.dbline 2362
; 			   }
L765:
	.dbline 2363
; 		 }
L762:
	.dbline 2364
;  		 if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R10,4
	rjmp L766
X573:
	.dbline 2364
	.dbline 2365
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2366
; 		    if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L768
X574:
	.dbline 2366
	.dbline 2367
; 			   input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 2368
; 			   input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 2369
; 			   preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 2370
; 			   preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2371
; 			   preset_index = PRESETB;
	ldi R24,1
	sts _preset_index,R24
	.dbline 2372
; 			   }
	xjmp L769
L768:
	.dbline 2373
; 			else{
	.dbline 2374
; 			   input &= ~0x08; 		// turn off preset B
	lds R24,_input
	andi R24,247
	sts _input,R24
	.dbline 2375
; 			   preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2376
; 			   preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2377
; 			   preset_index = PRESETB;
	ldi R24,1
	sts _preset_index,R24
	.dbline 2378
; 			   }
L769:
	.dbline 2379
; 		 }
L766:
	.dbline 2380
;  		 if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R10,7
	rjmp L770
X575:
	.dbline 2380
	.dbline 2381
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2382
; 		    if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L772
X576:
	.dbline 2382
	.dbline 2383
; 			   input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 2384
; 			   input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 2385
; 			   preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2386
; 			   preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2387
; 			   preset_index = PRESETA;
	clr R2
	sts _preset_index,R2
	.dbline 2388
; 			   }
	xjmp L773
L772:
	.dbline 2389
; 			else{
	.dbline 2390
; 			   input &= ~0x01;		// turn off preset A
	lds R24,_input
	andi R24,254
	sts _input,R24
	.dbline 2391
; 			   preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2392
; 			   preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2393
; 			   preset_index = PRESETA;
	sts _preset_index,R2
	.dbline 2394
; 			   }
L773:
	.dbline 2395
; 		 }
L770:
	.dbline 2399
; 		 
; 		 // SOURCE CHANGES
; 		 
; 		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R10,1
	rjmp L774
X577:
	.dbline 2399
	.dbline 2401
;  	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 2403
; 		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2405
; 		    
; 			communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 2407
; 		 
; 			if ((input & 0x40) == 0){
	lds R2,_input
	sbrc R2,6
	rjmp L776
X578:
	.dbline 2407
	.dbline 2408
; 			   input |=  0x40;	 // turn on input 4
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 2409
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 2410
; 		   	   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 2411
; 			   s_input_number = NO4;
	sts _s_input_number,R24
	.dbline 2415
; 			   //if ((source == SDI12) || (source == SDI34)){
; 			//	  s_input_number = NO2;
; 				//  }
; 			   }
L776:
	.dbline 2416
; 		 }
L774:
	.dbline 2417
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R10,3
	rjmp L778
X579:
	.dbline 2417
	.dbline 2419
;  	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 2421
; 		 	
; 			communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 2424
; 		 
; 			//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2425
; 		    if ((input & 0x10) == 0){
	lds R2,_input
	sbrc R2,4
	rjmp L780
X580:
	.dbline 2425
	.dbline 2426
; 			   input |= 0x10;	 // turn on input 3
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 2427
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 2428
; 		   	   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 2429
; 			   s_input_number = NO3;
	sts _s_input_number,R24
	.dbline 2433
; 			   //if ((source == SDI12) || (source == SDI34)){
; 				//  s_input_number = NO1;
; 				 // }
; 			   }
L780:
	.dbline 2434
; 		  }
L778:
	.dbline 2435
;  		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R10,5
	rjmp L782
X581:
	.dbline 2435
	.dbline 2437
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 2439
; 		 	
; 			communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 2442
; 		 
; 			//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2443
; 		    if ((input & 0x04) == 0){
	lds R2,_input
	sbrc R2,2
	rjmp L784
X582:
	.dbline 2443
	.dbline 2444
; 			   input |= 0x04;	 // turn on input 2
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 2445
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 2446
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 2447
; 			   s_input_number = NO2;
	sts _s_input_number,R24
	.dbline 2448
; 			   }
L784:
	.dbline 2449
; 		 }
L782:
	.dbline 2450
;  		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R10,6
	rjmp L786
X583:
	.dbline 2450
	.dbline 2452
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		    screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 2454
; 		 	
; 			communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 2457
; 		 
; 			//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2458
; 		    if ((input & 0x02) == 0){
	lds R2,_input
	sbrc R2,1
	rjmp L788
X584:
	.dbline 2458
	.dbline 2459
; 			   input |= 0x02;	 // turn on input 1
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 2460
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 2461
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 2462
; 			   s_input_number = NO1;
	sts _s_input_number,R24
	.dbline 2463
; 			   }
L788:
	.dbline 2464
; 		 }
L786:
	.dbline 2465
; 		 SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 2466
; 		 break;
	xjmp L722
L790:
	.dbline 2469
; 	
; 	case LEFT_MIX_SCREEN:
; 		 refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2471
; 		 
; 		 communication_mode = LEFT_MIX_SCREEN;
	ldi R24,11
	sts _communication_mode,R24
	.dbline 2473
; 		 
; 		 if (preset_index == PRESETA){
	lds R2,_preset_index
	tst R2
	brne L791
X585:
	.dbline 2473
	.dbline 2474
; 			STORE_MIX_CHANNELS_VALUESA_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESA_L
	.dbline 2475
; 			REFRESH_MIX_OUTPUT_LEDSA_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSA_L
	.dbline 2476
; 			command1 = mix_channelsA_Ldata;
	lds R2,_mix_channelsA_Ldata
	sts _command1,R2
	.dbline 2477
; 			}
L791:
	.dbline 2479
; 		 
; 		 if (preset_index == PRESETB){
	lds R24,_preset_index
	cpi R24,1
	brne L793
X586:
	.dbline 2479
	.dbline 2480
; 		 	STORE_MIX_CHANNELS_VALUESB_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESB_L
	.dbline 2481
; 			REFRESH_MIX_OUTPUT_LEDSB_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSB_L
	.dbline 2482
; 			command1 = mix_channelsB_Ldata;
	lds R2,_mix_channelsB_Ldata
	sts _command1,R2
	.dbline 2483
; 			}
L793:
	.dbline 2485
; 		 
; 		 if (preset_index == PRESETC){
	lds R24,_preset_index
	cpi R24,2
	brne L795
X587:
	.dbline 2485
	.dbline 2486
; 		 	STORE_MIX_CHANNELS_VALUESC_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESC_L
	.dbline 2487
; 			REFRESH_MIX_OUTPUT_LEDSC_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSC_L
	.dbline 2488
; 			command1 = mix_channelsC_Ldata;
	lds R2,_mix_channelsC_Ldata
	sts _command1,R2
	.dbline 2489
; 			}
L795:
	.dbline 2491
; 		 
; 		 if (preset_index == PRESETD){
	lds R24,_preset_index
	cpi R24,3
	brne L797
X588:
	.dbline 2491
	.dbline 2492
; 		 	STORE_MIX_CHANNELS_VALUESD_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESD_L
	.dbline 2493
; 			REFRESH_MIX_OUTPUT_LEDSD_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSD_L
	.dbline 2494
; 			command1 = mix_channelsD_Ldata;
	lds R2,_mix_channelsD_Ldata
	sts _command1,R2
	.dbline 2495
; 			}
L797:
	.dbline 2497
; 			
; 		 user_change = YES;		   // do not show the MIX SETUP window
	ldi R24,1
	sts _user_change,R24
	.dbline 2499
; 		 		  
; 		 break;
	xjmp L722
L804:
	.dbline 2522
; 	
; 	case SETUP_SCREEN:
; 		 // if in SETUP the pushbuttons will do nothing
; 		 break;
; 	
; 	case SYSTEM_SETUP_SCREEN:
; 		 // if in SYSTEM SETUP the pushbuttons will do nothing
; 		 break;
; 	
; 	case ASSIGN_SETUP_SCREEN:
; 		 // if in ASSIGN SETUP the pushbuttons will do nothing
; 		 break;
; 		 
; 	case INPUT_SCREEN:
; 		 // if in INPUT the pushbuttons will do nothing
; 		 break;
; 	
; 	case VERSION_SCREEN:
; 		 // if in VERSION the pushbuttons will do nothing
; 		 break;
; 	
; 	case RIGHT_MIX_SCREEN:
; 		 refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2524
; 		 
; 		 communication_mode = RIGHT_MIX_SCREEN;
	ldi R24,12
	sts _communication_mode,R24
	.dbline 2526
; 		 
; 		 if (preset_index == PRESETA){
	lds R2,_preset_index
	tst R2
	brne L805
X589:
	.dbline 2526
	.dbline 2527
; 			STORE_MIX_CHANNELS_VALUESA_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESA_R
	.dbline 2528
; 			REFRESH_MIX_OUTPUT_LEDSA_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSA_R
	.dbline 2529
; 			command2 = mix_channelsA_Rdata;
	lds R2,_mix_channelsA_Rdata
	sts _command2,R2
	.dbline 2530
; 			}
L805:
	.dbline 2531
; 		 if (preset_index == PRESETB){
	lds R24,_preset_index
	cpi R24,1
	brne L807
X590:
	.dbline 2531
	.dbline 2532
; 		    STORE_MIX_CHANNELS_VALUESB_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESB_R
	.dbline 2533
; 			REFRESH_MIX_OUTPUT_LEDSB_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSB_R
	.dbline 2534
; 			command2 = mix_channelsB_Rdata;
	lds R2,_mix_channelsB_Rdata
	sts _command2,R2
	.dbline 2535
; 			}
L807:
	.dbline 2536
; 		 if (preset_index == PRESETC){
	lds R24,_preset_index
	cpi R24,2
	brne L809
X591:
	.dbline 2536
	.dbline 2537
; 		 	STORE_MIX_CHANNELS_VALUESC_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESC_R
	.dbline 2538
; 			REFRESH_MIX_OUTPUT_LEDSC_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSC_R
	.dbline 2539
; 			command2 = mix_channelsC_Rdata;
	lds R2,_mix_channelsC_Rdata
	sts _command2,R2
	.dbline 2540
; 			}
L809:
	.dbline 2541
; 		 if (preset_index == PRESETD){
	lds R24,_preset_index
	cpi R24,3
	brne L811
X592:
	.dbline 2541
	.dbline 2542
; 		 	STORE_MIX_CHANNELS_VALUESD_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESD_R
	.dbline 2543
; 			REFRESH_MIX_OUTPUT_LEDSD_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSD_R
	.dbline 2544
; 			command2 = mix_channelsD_Rdata;
	lds R2,_mix_channelsD_Rdata
	sts _command2,R2
	.dbline 2545
; 			}
L811:
	.dbline 2547
; 			
; 		 user_change = YES;		   // do not show the MIX SETUP window
	ldi R24,1
	sts _user_change,R24
	.dbline 2549
; 		 		  
; 		 break;
	xjmp L722
L721:
	.dbline 2553
; 		 
; 	default:			// different source inputs
;  		 //refresh = YES;	   //you must update the screen to acknowledge the change
; 		 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 2554
; 		 activity_counter = 0;		//reset the counter for supplementary screens
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 2556
; 		 
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 2560
; 		 
; 		 //if (format > PCM){
; 		    
; 			if ((data1 & 0x01) != 0){	 // preset D
	sbrs R10,0
	rjmp L813
X593:
	.dbline 2560
	.dbline 2561
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2562
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2564
;  	   	 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2566
; 		 
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2567
; 			   information_refresh = YES; // send preset information
	sts _information_refresh,R24
	.dbline 2569
; 		 	   
; 			   if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L815
X594:
	.dbline 2569
	.dbline 2570
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 2571
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 2572
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 2573
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2574
; 			   	  preset_index = PRESETD;
	ldi R24,3
	sts _preset_index,R24
	.dbline 2576
; 				  
; 				  command1 = mix_channelsD_Ldata;
	lds R2,_mix_channelsD_Ldata
	sts _command1,R2
	.dbline 2577
; 				  command2 = mix_channelsD_Rdata;
	lds R2,_mix_channelsD_Rdata
	sts _command2,R2
	.dbline 2578
; 				  }
	xjmp L816
L815:
	.dbline 2579
; 			   else{
	.dbline 2580
; 			   	  input &= ~0x80;		// turn off preset D
	lds R24,_input
	andi R24,127
	sts _input,R24
	.dbline 2581
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2582
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2583
; 			   	  screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2584
; 		 	   	  screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2586
; 				  
; 				  communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2588
; 		 
; 				  }
L816:
	.dbline 2589
; 		 	}
L813:
	.dbline 2590
; 		 	if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R10,2
	rjmp L817
X595:
	.dbline 2590
	.dbline 2591
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2592
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2593
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2594
; 		   	   information_refresh = YES; // send preset information
	sts _information_refresh,R24
	.dbline 2596
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 2597
; 		 	   communication_refresh = YES;
	ldi R24,1
	sts _communication_refresh,R24
	.dbline 2599
; 			   
; 			   if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L819
X596:
	.dbline 2599
	.dbline 2600
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 2601
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 2602
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 2603
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2604
; 			   	  preset_index = PRESETC;
	ldi R24,2
	sts _preset_index,R24
	.dbline 2606
; 				  
; 				  command1 = mix_channelsC_Ldata;
	lds R2,_mix_channelsC_Ldata
	sts _command1,R2
	.dbline 2607
; 				  command2 = mix_channelsC_Rdata;
	lds R2,_mix_channelsC_Rdata
	sts _command2,R2
	.dbline 2608
; 				  }
	xjmp L820
L819:
	.dbline 2609
; 			   else{
	.dbline 2610
; 			   	  input &= ~0x20;		// turn off preset C
	lds R24,_input
	andi R24,223
	sts _input,R24
	.dbline 2611
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2612
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2613
; 			   	  screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2614
; 		 	   	  screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2616
; 				  
; 				  communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2618
; 		 	   
; 				  }
L820:
	.dbline 2619
; 		 	}
L817:
	.dbline 2620
; 		 	if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R10,4
	rjmp L821
X597:
	.dbline 2620
	.dbline 2621
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2622
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2623
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2624
; 		 	   information_refresh = YES; // send preset information
	sts _information_refresh,R24
	.dbline 2626
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 2627
; 		 	   communication_refresh = YES;
	ldi R24,1
	sts _communication_refresh,R24
	.dbline 2629
; 			   
; 			   if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L823
X598:
	.dbline 2629
	.dbline 2630
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 2631
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 2632
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 2633
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2634
; 			   	  preset_index = PRESETB;
	ldi R24,1
	sts _preset_index,R24
	.dbline 2636
; 				  
; 				  command1 = mix_channelsB_Ldata;
	lds R2,_mix_channelsB_Ldata
	sts _command1,R2
	.dbline 2637
; 				  command2 = mix_channelsB_Rdata;
	lds R2,_mix_channelsB_Rdata
	sts _command2,R2
	.dbline 2638
; 				  }
	xjmp L824
L823:
	.dbline 2639
; 			   else{
	.dbline 2640
; 			   	  input &= ~0x08;		// turn off preset B
	lds R24,_input
	andi R24,247
	sts _input,R24
	.dbline 2641
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2642
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2643
; 			   	  screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2644
; 		 	   	  screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2646
; 				  
; 				  communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2648
; 		 	   
; 				  }
L824:
	.dbline 2649
; 		 	}
L821:
	.dbline 2650
; 		 	if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R10,7
	rjmp L825
X599:
	.dbline 2650
	.dbline 2651
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2652
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2653
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2654
; 		 	   information_refresh = YES; // send preset information
	sts _information_refresh,R24
	.dbline 2656
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 2657
; 		 	   communication_refresh = YES;
	ldi R24,1
	sts _communication_refresh,R24
	.dbline 2659
; 			   
; 			   if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L827
X600:
	.dbline 2659
	.dbline 2660
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 2661
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 2662
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2663
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2664
; 			   	  preset_index = PRESETA;
	clr R2
	sts _preset_index,R2
	.dbline 2666
; 				  
; 				  command1 = mix_channelsA_Ldata;
	lds R2,_mix_channelsA_Ldata
	sts _command1,R2
	.dbline 2667
; 				  command2 = mix_channelsA_Rdata;
	lds R2,_mix_channelsA_Rdata
	sts _command2,R2
	.dbline 2668
; 				  }
	xjmp L828
L827:
	.dbline 2669
; 			   else{
	.dbline 2670
; 			   	  input &= ~0x01;		// turn off preset A
	lds R24,_input
	andi R24,254
	sts _input,R24
	.dbline 2671
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2672
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2673
; 			   	  screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2674
; 		 	   	  screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2676
; 				  
; 				  communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2678
; 		 	   
; 				  }
L828:
	.dbline 2679
; 		    }
L825:
	.dbline 2681
;  		 
; 		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R10,1
	rjmp L829
X601:
	.dbline 2681
	.dbline 2682
;  	   	 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,4999
	ldi R25,19
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2683
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2684
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2685
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2686
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2688
; 		 
; 		 	communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2690
; 			   
; 			if ((input & 0x40) == 0){
	lds R2,_input
	sbrc R2,6
	rjmp L831
X602:
	.dbline 2690
	.dbline 2691
; 			   input |=  0x40;	 // turn on input 4
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 2692
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 2693
; 		   	   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 2694
; 			   s_input_number = NO4;			   
	sts _s_input_number,R24
	.dbline 2698
; 			   //if ((source == SDI12) || (source == SDI34)){
; 				//  s_input_number = NO2;
; 				 // }
; 			   }
L831:
	.dbline 2699
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2700
; 		 }
L829:
	.dbline 2701
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R10,3
	rjmp L833
X603:
	.dbline 2701
	.dbline 2702
;  	   	 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,4999
	ldi R25,19
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2704
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2706
; 			
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2707
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2708
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2709
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2711
; 		 
; 			if ((input & 0x10) == 0){
	lds R2,_input
	sbrc R2,4
	rjmp L835
X604:
	.dbline 2711
	.dbline 2712
; 			   input |= 0x10;	 // turn on input 3
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 2713
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 2714
; 		   	   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 2715
; 			   s_input_number = NO3;
	sts _s_input_number,R24
	.dbline 2719
; 			   //if ((source == SDI12) || (source == SDI34)){
; 			//	  s_input_number = NO1;
; 			//	  }
; 			   }
L835:
	.dbline 2720
; 		  PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2721
; 		 }
L833:
	.dbline 2722
;  		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R10,5
	rjmp L837
X605:
	.dbline 2722
	.dbline 2723
; 		 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,4999
	ldi R25,19
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2725
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2727
; 			
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2728
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2729
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2730
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2732
; 		 
; 			if ((input & 0x04) == 0){
	lds R2,_input
	sbrc R2,2
	rjmp L839
X606:
	.dbline 2732
	.dbline 2733
; 			   input |= 0x04;	 // turn on input 2
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 2734
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 2735
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 2736
; 			   s_input_number = NO2;
	sts _s_input_number,R24
	.dbline 2737
; 			   }
L839:
	.dbline 2738
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2739
; 		 }
L837:
	.dbline 2740
;  		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R10,6
	rjmp L841
X607:
	.dbline 2740
	.dbline 2741
; 		 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,4999
	ldi R25,19
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2743
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2745
; 			
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2746
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2747
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2748
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2750
; 		 
; 			if ((input & 0x02) == 0){
	lds R2,_input
	sbrc R2,1
	rjmp L843
X608:
	.dbline 2750
	.dbline 2751
; 			   input |= 0x02;	 // turn on input 1
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 2752
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 2753
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 2754
; 			   s_input_number = NO1;
	sts _s_input_number,R24
	.dbline 2755
; 			   }
L843:
	.dbline 2756
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2757
; 		 }
L841:
	.dbline 2758
; 	  if ((screen != LEFT_MIX_SCREEN) && (screen != RIGHT_MIX_SCREEN))
	lds R2,_screen
	mov R24,R2
	cpi R24,11
	breq L845
X609:
	cpi R24,12
	breq L845
X610:
	.dbline 2759
; 		SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
L845:
	.dbline 2760
; 	  }
L722:
	.dbline 2762
;      //PORTA = OUTPUT_LEDS(input, 0xFF);
; 	 SHIFT_OUT_LEDS();
	xcall _SHIFT_OUT_LEDS
	.dbline 2763
;      input_refresh = NO;
	clr R2
	sts _input_refresh,R2
	.dbline 2764
;      }
L719:
	.dbline 2765
;    }
L717:
L559:
	.dbline 2767
;  
;  if (mode5_setup == SET3){
	lds R24,_mode5_setup
	cpi R24,3
	breq X729
	xjmp L849
X729:
X611:
	.dbline 2767
	.dbline 2768
;  	 	if (input_refresh == YES){
	lds R24,_input_refresh
	cpi R24,1
	breq X730
	xjmp L851
X730:
X612:
	.dbline 2768
	.dbline 2769
;  	   switch (screen){
	lds R20,_screen
	clr R21
	cpi R20,11
	ldi R30,0
	cpc R21,R30
	brne X731
	xjmp L946
X731:
X613:
	cpi R20,12
	ldi R30,0
	cpc R21,R30
	brne X732
	xjmp L960
X732:
X614:
	ldi R24,12
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brlt L1002
X615:
L1001:
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	breq L856
X616:
	cpi R20,3
	ldi R30,0
	cpc R21,R30
	brne X733
	xjmp L889
X733:
X617:
	xjmp L853
L1002:
	cpi R20,100
	ldi R30,0
	cpc R21,R30
	brne X734
	xjmp L854
X734:
X618:
	cpi R20,101
	ldi R30,0
	cpc R21,R30
	brne X735
	xjmp L854
X735:
X619:
	cpi R20,102
	ldi R30,0
	cpc R21,R30
	brne X736
	xjmp L854
X736:
X620:
	cpi R20,103
	ldi R30,0
	cpc R21,R30
	brne X737
	xjmp L854
X737:
X621:
	cpi R20,104
	ldi R30,0
	cpc R21,R30
	brne X738
	xjmp L854
X738:
X622:
	xjmp L853
L856:
	.dbline 2771
; 	   case SOURCE_SCREEN:			// different source inputs
; 		 activity_counter = 0;		//reset the counter for supplementary screens
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 2773
; 		 
; 		 communication_mode = SOURCE_SCREEN;
	ldi R24,1
	sts _communication_mode,R24
	.dbline 2775
; 		 
;  		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R10,1
	rjmp L857
X623:
	.dbline 2775
	.dbline 2776
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	sts _refresh,R24
	.dbline 2778
; 		 
; 			preset = 0;
	sts _preset,R2
	.dbline 2779
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2780
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2782
; 			
; 			if ((input & 0x40) == 0){
	sbrc R24,6
	rjmp L859
X624:
	.dbline 2782
	.dbline 2783
; 			   input |=  0x40;	 // turn on input 4
	ori R24,64
	sts _input,R24
	.dbline 2784
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 2785
; 			   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 2786
; 			}
L859:
	.dbline 2787
; 		 }
L857:
	.dbline 2789
;  		 
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R10,3
	rjmp L861
X625:
	.dbline 2789
	.dbline 2790
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2792
; 		 
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2793
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2794
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2796
; 			
; 			if ((input & 0x10) == 0){
	sbrc R24,4
	rjmp L863
X626:
	.dbline 2796
	.dbline 2797
; 			   input |= 0x10;	 // turn on input 3
	ori R24,16
	sts _input,R24
	.dbline 2798
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 2799
; 			   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 2800
; 			}
L863:
	.dbline 2801
; 		  }
L861:
	.dbline 2803
;  		 
; 		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R10,5
	rjmp L865
X627:
	.dbline 2803
	.dbline 2804
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2806
; 		 
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2807
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2808
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2810
; 			
; 			if ((input & 0x04) == 0){
	sbrc R24,2
	rjmp L867
X628:
	.dbline 2810
	.dbline 2811
; 			   input |= 0x04;	 // turn on input 2
	ori R24,4
	sts _input,R24
	.dbline 2812
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 2813
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 2814
; 			}
L867:
	.dbline 2815
; 		 }
L865:
	.dbline 2817
;  		 
; 		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R10,6
	rjmp L869
X629:
	.dbline 2817
	.dbline 2818
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2820
; 		 
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2821
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2822
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2824
; 			
; 			if ((input & 0x02) == 0){
	sbrc R24,1
	rjmp L871
X630:
	.dbline 2824
	.dbline 2825
; 			   input |= 0x02;	 // turn on input 1
	ori R24,2
	sts _input,R24
	.dbline 2826
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 2827
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 2828
; 			}
L871:
	.dbline 2829
; 		 }
L869:
	.dbline 2835
;  		 
; 		 // PRESET CHANGES
; 		 
; 		 //if (format > PCM){
; 		    
; 			if ((data1 & 0x01) != 0){	 // preset D
	sbrs R10,0
	rjmp L873
X631:
	.dbline 2835
	.dbline 2836
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2837
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2838
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2840
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 2842
; 		 
; 		 	   if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L875
X632:
	.dbline 2842
	.dbline 2843
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 2844
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 2845
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 2846
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2847
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2848
; 			   	  }
L875:
	.dbline 2849
; 		 	}
L873:
	.dbline 2851
; 		 	
; 			if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R10,2
	rjmp L877
X633:
	.dbline 2851
	.dbline 2852
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2853
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2855
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2857
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 2859
; 		 
; 		 	   if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L879
X634:
	.dbline 2859
	.dbline 2860
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 2861
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 2862
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 2863
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2864
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2865
; 			   	  }
L879:
	.dbline 2866
; 		 	}
L877:
	.dbline 2868
; 		 	
; 			if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R10,4
	rjmp L881
X635:
	.dbline 2868
	.dbline 2869
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2870
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2872
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2874
; 		 
; 		 	   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 2876
; 		 
; 		 	   if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L883
X636:
	.dbline 2876
	.dbline 2877
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 2878
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 2879
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 2880
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2881
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2882
; 			   	  }
L883:
	.dbline 2883
; 		 	}
L881:
	.dbline 2885
; 		 	
; 			if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R10,7
	rjmp L885
X637:
	.dbline 2885
	.dbline 2886
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2887
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2889
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2891
; 		 
; 		 	   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 2893
; 		 
; 		 	   if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L887
X638:
	.dbline 2893
	.dbline 2894
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 2895
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 2896
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2897
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2898
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2899
; 			   	  }
L887:
	.dbline 2900
; 		    }
L885:
	.dbline 2902
; 			
; 		 SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 2903
; 		 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 2905
; 		 
; 		 break;
	xjmp L854
L889:
	.dbline 2908
; 		 
; 	case PRESET_SCREEN:			// different mix inputs
; 		 activity_counter = 0;
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 2909
; 		 screen_display = PRESET_SCREEN;	 // display the source screen
	ldi R24,3
	sts _screen_display,R24
	.dbline 2912
;  		 //information_refresh = YES; // send preset information
; 		 
; 		 communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2913
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 2915
; 		 
;  		 if ((data1 & 0x01) != 0){	 // preset D
	sbrs R10,0
	rjmp L890
X639:
	.dbline 2915
	.dbline 2916
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2917
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2918
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2919
;  	   	 	   if (((input & 0x80) != 0) && (preset_selector == LEFT)){
	lds R2,_input
	sbrs R2,7
	rjmp L892
X640:
	lds R2,_preset_selector
	tst R2
	brne L892
X641:
	.dbline 2919
	.dbline 2920
; 			   	  input |=  0x80;	  	 // turn on preset D
	lds R24,_input
	ori R24,128
	sts _input,R24
	.dbline 2921
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 2922
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 2923
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2924
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 2925
; 			   	  }
	xjmp L893
L892:
	.dbline 2926
; 			   else if (((input & 0x80) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,7
	rjmp L894
X642:
	lds R24,_preset_selector
	cpi R24,1
	brne L894
X643:
	.dbline 2926
	.dbline 2927
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 2928
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 2929
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 2930
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2931
; 			   	  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 2932
; 			 	  }
	xjmp L895
L894:
	.dbline 2933
; 			   else if (((input & 0x80) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,7
	rjmp L896
X644:
	lds R24,_preset_selector
	cpi R24,2
	brne L896
X645:
	.dbline 2933
	.dbline 2934
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 2935
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 2936
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 2937
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2938
; 			   	  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 2939
; 			 	  }
	xjmp L897
L896:
	.dbline 2940
; 			   else if (((input & 0x80) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,7
	rjmp L898
X646:
	lds R24,_preset_selector
	cpi R24,3
	brne L898
X647:
	.dbline 2940
	.dbline 2941
; 			   	  input &= ~0x80;		// turn off preset D
	mov R24,R2
	andi R24,127
	sts _input,R24
	.dbline 2942
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2943
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2944
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 2945
; 			   	  }
	xjmp L899
L898:
	.dbline 2946
; 			   else{
	.dbline 2947
; 			   	  input |=  0x80;	  	 // turn on preset D
	lds R24,_input
	ori R24,128
	sts _input,R24
	.dbline 2948
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 2949
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 2950
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2951
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2952
; 			   	  }
L899:
L897:
L895:
L893:
	.dbline 2953
; 		 	}
L890:
	.dbline 2954
; 		 	if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R10,2
	rjmp L900
X648:
	.dbline 2954
	.dbline 2955
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2956
; 		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2957
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2959
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   if (((input & 0x20) != 0) && (preset_selector == LEFT)){
	lds R2,_input
	sbrs R2,5
	rjmp L902
X649:
	lds R2,_preset_selector
	tst R2
	brne L902
X650:
	.dbline 2959
	.dbline 2960
; 			   	  input |=  0x20;	  	 // turn on preset C
	lds R24,_input
	ori R24,32
	sts _input,R24
	.dbline 2961
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 2962
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 2963
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2964
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 2965
; 			   	  }
	xjmp L903
L902:
	.dbline 2966
; 			   else if (((input & 0x20) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,5
	rjmp L904
X651:
	lds R24,_preset_selector
	cpi R24,1
	brne L904
X652:
	.dbline 2966
	.dbline 2967
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 2968
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 2969
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 2970
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2971
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 2972
; 			   	  }
	xjmp L905
L904:
	.dbline 2973
; 			   else if (((input & 0x20) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,5
	rjmp L906
X653:
	lds R24,_preset_selector
	cpi R24,2
	brne L906
X654:
	.dbline 2973
	.dbline 2974
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 2975
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 2976
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 2977
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2978
; 				  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 2979
; 			   	  }
	xjmp L907
L906:
	.dbline 2980
; 			   else if (((input & 0x20) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,5
	rjmp L908
X655:
	lds R24,_preset_selector
	cpi R24,3
	brne L908
X656:
	.dbline 2980
	.dbline 2981
; 			   	  input &= ~0x20;		// turn off preset C
	mov R24,R2
	andi R24,223
	sts _input,R24
	.dbline 2982
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2983
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2984
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 2985
; 			   	  }
	xjmp L909
L908:
	.dbline 2986
; 			   else{
	.dbline 2987
; 			   	  input |=  0x20;	  	 // turn on preset C
	lds R24,_input
	ori R24,32
	sts _input,R24
	.dbline 2988
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 2989
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 2990
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2991
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2992
; 			   	  }
L909:
L907:
L905:
L903:
	.dbline 2993
; 		 	}
L900:
	.dbline 2994
; 		 	if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R10,4
	rjmp L910
X657:
	.dbline 2994
	.dbline 2995
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2996
; 		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2997
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2999
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   if (((input & 0x08) != 0) && (preset_selector == LEFT)){
	lds R2,_input
	sbrs R2,3
	rjmp L912
X658:
	lds R2,_preset_selector
	tst R2
	brne L912
X659:
	.dbline 2999
	.dbline 3000
; 			   	  input |=  0x08;	  	 // turn on preset B
	lds R24,_input
	ori R24,8
	sts _input,R24
	.dbline 3001
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 3002
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 3003
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 3004
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 3005
; 			   	  }
	xjmp L913
L912:
	.dbline 3006
; 			   else if (((input & 0x08) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,3
	rjmp L914
X660:
	lds R24,_preset_selector
	cpi R24,1
	brne L914
X661:
	.dbline 3006
	.dbline 3007
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 3008
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 3009
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 3010
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 3011
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 3012
; 			   	  }
	xjmp L915
L914:
	.dbline 3013
; 			   else if (((input & 0x08) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,3
	rjmp L916
X662:
	lds R24,_preset_selector
	cpi R24,2
	brne L916
X663:
	.dbline 3013
	.dbline 3014
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 3015
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 3016
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 3017
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 3018
; 				  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 3019
; 			   	  }
	xjmp L917
L916:
	.dbline 3020
; 			   else if (((input & 0x08) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,3
	rjmp L918
X664:
	lds R24,_preset_selector
	cpi R24,3
	brne L918
X665:
	.dbline 3020
	.dbline 3021
; 			   	  input &= ~0x08;		// turn off preset B
	mov R24,R2
	andi R24,247
	sts _input,R24
	.dbline 3022
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 3023
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 3024
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 3025
; 			   	  }
	xjmp L919
L918:
	.dbline 3026
; 			   else{
	.dbline 3027
; 			   	  input |=  0x08;	  	 // turn on preset B
	lds R24,_input
	ori R24,8
	sts _input,R24
	.dbline 3028
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 3029
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 3030
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 3031
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 3032
; 			   	  }
L919:
L917:
L915:
L913:
	.dbline 3033
; 		 	}
L910:
	.dbline 3034
; 		 	if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R10,7
	rjmp L920
X666:
	.dbline 3034
	.dbline 3035
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 3036
; 		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 3037
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 3039
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   if (((input & 0x01) != 0) && (preset_selector == LEFT)){
	lds R2,_input
	sbrs R2,0
	rjmp L922
X667:
	lds R2,_preset_selector
	tst R2
	brne L922
X668:
	.dbline 3039
	.dbline 3040
; 			   	  input |=  0x01;	  	 // turn on preset A
	lds R24,_input
	ori R24,1
	sts _input,R24
	.dbline 3041
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 3042
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 3043
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 3044
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 3045
; 			   	  }
	xjmp L923
L922:
	.dbline 3046
; 			   else if (((input & 0x01) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,0
	rjmp L924
X669:
	lds R24,_preset_selector
	cpi R24,1
	brne L924
X670:
	.dbline 3046
	.dbline 3047
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 3048
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 3049
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 3050
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 3051
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 3052
; 			   	  }
	xjmp L925
L924:
	.dbline 3053
; 			   else if (((input & 0x01) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,0
	rjmp L926
X671:
	lds R24,_preset_selector
	cpi R24,2
	brne L926
X672:
	.dbline 3053
	.dbline 3054
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 3055
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 3056
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 3057
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 3058
; 				  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 3059
; 			   	  }
	xjmp L927
L926:
	.dbline 3060
; 			   else if (((input & 0x01) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,0
	rjmp L928
X673:
	lds R24,_preset_selector
	cpi R24,3
	brne L928
X674:
	.dbline 3060
	.dbline 3061
; 			   	  input &= ~0x01;		// turn off preset A
	mov R24,R2
	andi R24,254
	sts _input,R24
	.dbline 3062
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 3063
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 3064
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 3065
; 			   	  }
	xjmp L929
L928:
	.dbline 3066
; 			   else{
	.dbline 3067
; 			   	  input |=  0x01;	  	 // turn on preset A
	lds R24,_input
	ori R24,1
	sts _input,R24
	.dbline 3068
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 3069
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 3070
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 3071
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 3072
; 			   	  }
L929:
L927:
L925:
L923:
	.dbline 3073
; 		    }
L920:
	.dbline 3077
; 		 
; 		 // SOURCE CHANGES
; 		 
; 		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R10,1
	rjmp L930
X675:
	.dbline 3077
	.dbline 3079
;  	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 3080
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 3081
; 		 	preset = 0;
	sts _preset,R2
	.dbline 3082
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 3083
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 3084
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 3086
; 		 
; 		 	communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 3088
; 		 
; 			if ((input & 0x40) == 0){
	lds R2,_input
	sbrc R2,6
	rjmp L932
X676:
	.dbline 3088
	.dbline 3089
; 			   input |=  0x40;	 // turn on input 4
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 3090
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 3091
; 			   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 3092
; 			   }
L932:
	.dbline 3093
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 3094
; 		 }
L930:
	.dbline 3095
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R10,3
	rjmp L934
X677:
	.dbline 3095
	.dbline 3097
;  	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 3098
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 3099
; 		 	preset = 0;
	sts _preset,R2
	.dbline 3100
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 3101
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 3102
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 3104
; 		 
; 		 	communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 3106
; 		 
; 			if ((input & 0x10) == 0){
	lds R2,_input
	sbrc R2,4
	rjmp L936
X678:
	.dbline 3106
	.dbline 3107
; 			   input |= 0x10;	 // turn on input 3
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 3108
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 3109
; 			   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 3110
; 			   }
L936:
	.dbline 3111
; 		  PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 3112
; 		 }
L934:
	.dbline 3113
;  		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R10,5
	rjmp L938
X679:
	.dbline 3113
	.dbline 3115
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 3116
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 3117
; 		 	preset = 0;
	sts _preset,R2
	.dbline 3118
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 3119
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 3120
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 3122
; 		    
; 			communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 3124
; 		 
; 			if ((input & 0x04) == 0){
	lds R2,_input
	sbrc R2,2
	rjmp L940
X680:
	.dbline 3124
	.dbline 3125
; 			   input |= 0x04;	 // turn on input 2
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 3126
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 3127
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 3128
; 			   }
L940:
	.dbline 3129
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 3130
; 		 }
L938:
	.dbline 3131
;  		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R10,6
	rjmp L942
X681:
	.dbline 3131
	.dbline 3133
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		    screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 3134
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 3135
; 		 	preset = 0;
	sts _preset,R2
	.dbline 3136
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 3137
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 3138
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 3140
; 		 
; 		    communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 3142
; 		 
; 			if ((input & 0x02) == 0){
	lds R2,_input
	sbrc R2,1
	rjmp L944
X682:
	.dbline 3142
	.dbline 3143
; 			   input |= 0x02;	 // turn on input 1
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 3144
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 3145
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 3146
; 			   }
L944:
	.dbline 3147
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 3148
; 		 }
L942:
	.dbline 3149
; 		 SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 3150
; 	  	 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 3152
; 		 
; 		 break;
	xjmp L854
L946:
	.dbline 3155
; 	
; 	case LEFT_MIX_SCREEN:
; 		 refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 3157
; 		 
; 		 communication_mode = LEFT_MIX_SCREEN;
	ldi R24,11
	sts _communication_mode,R24
	.dbline 3159
; 		 
; 		 if (preset_index == PRESETA){
	lds R2,_preset_index
	tst R2
	brne L947
X683:
	.dbline 3159
	.dbline 3160
; 			STORE_MIX_CHANNELS_VALUESA_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESA_L
	.dbline 3161
; 			REFRESH_MIX_OUTPUT_LEDSA_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSA_L
	.dbline 3162
; 			command1 = mix_channelsA_Ldata;
	lds R2,_mix_channelsA_Ldata
	sts _command1,R2
	.dbline 3163
; 			}
L947:
	.dbline 3165
; 		 
; 		 if (preset_index == PRESETB){
	lds R24,_preset_index
	cpi R24,1
	brne L949
X684:
	.dbline 3165
	.dbline 3166
; 		 	STORE_MIX_CHANNELS_VALUESB_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESB_L
	.dbline 3167
; 			REFRESH_MIX_OUTPUT_LEDSB_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSB_L
	.dbline 3168
; 			command1 = mix_channelsB_Ldata;
	lds R2,_mix_channelsB_Ldata
	sts _command1,R2
	.dbline 3169
; 			}
L949:
	.dbline 3171
; 		 
; 		 if (preset_index == PRESETC){
	lds R24,_preset_index
	cpi R24,2
	brne L951
X685:
	.dbline 3171
	.dbline 3172
; 		 	STORE_MIX_CHANNELS_VALUESC_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESC_L
	.dbline 3173
; 			REFRESH_MIX_OUTPUT_LEDSC_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSC_L
	.dbline 3174
; 			command1 = mix_channelsC_Ldata;
	lds R2,_mix_channelsC_Ldata
	sts _command1,R2
	.dbline 3175
; 			}
L951:
	.dbline 3177
; 		 
; 		 if (preset_index == PRESETD){
	lds R24,_preset_index
	cpi R24,3
	brne L953
X686:
	.dbline 3177
	.dbline 3178
; 		 	STORE_MIX_CHANNELS_VALUESD_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESD_L
	.dbline 3179
; 			REFRESH_MIX_OUTPUT_LEDSD_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSD_L
	.dbline 3180
; 			command1 = mix_channelsD_Ldata;
	lds R2,_mix_channelsD_Ldata
	sts _command1,R2
	.dbline 3181
; 			}
L953:
	.dbline 3183
; 			
; 		 user_change = YES;		   // do not show the MIX SETUP window
	ldi R24,1
	sts _user_change,R24
	.dbline 3185
; 		 		  
; 		 break;
	xjmp L854
L960:
	.dbline 3208
; 	
; 	case SETUP_SCREEN:
; 		 // if in SETUP the pushbuttons will do nothing
; 		 break;
; 	
; 	case SYSTEM_SETUP_SCREEN:
; 		 // if in SYSTEM SETUP the pushbuttons will do nothing
; 		 break;
; 	
; 	case ASSIGN_SETUP_SCREEN:
; 		 // if in ASSIGN SETUP the pushbuttons will do nothing
; 		 break;
; 		 
; 	case VERSION_SCREEN:
; 		 // if in VERSION the pushbuttons will do nothing
; 		 break;
; 	
; 	case INPUT_SCREEN:
; 		 // if in INPUT the pushbuttons will do nothing
; 		 break;
; 	
; 	case RIGHT_MIX_SCREEN:
; 		 refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 3210
; 		 
; 		 communication_mode = RIGHT_MIX_SCREEN;
	ldi R24,12
	sts _communication_mode,R24
	.dbline 3212
; 		 
; 		 if (preset_index == PRESETA){
	lds R2,_preset_index
	tst R2
	brne L961
X687:
	.dbline 3212
	.dbline 3213
; 			STORE_MIX_CHANNELS_VALUESA_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESA_R
	.dbline 3214
; 			REFRESH_MIX_OUTPUT_LEDSA_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSA_R
	.dbline 3215
; 			command2 = mix_channelsA_Rdata;
	lds R2,_mix_channelsA_Rdata
	sts _command2,R2
	.dbline 3216
; 			}
L961:
	.dbline 3217
; 		 if (preset_index == PRESETB){
	lds R24,_preset_index
	cpi R24,1
	brne L963
X688:
	.dbline 3217
	.dbline 3218
; 		    STORE_MIX_CHANNELS_VALUESB_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESB_R
	.dbline 3219
; 			REFRESH_MIX_OUTPUT_LEDSB_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSB_R
	.dbline 3220
; 			command2 = mix_channelsB_Rdata;
	lds R2,_mix_channelsB_Rdata
	sts _command2,R2
	.dbline 3221
; 			}
L963:
	.dbline 3222
; 		 if (preset_index == PRESETC){
	lds R24,_preset_index
	cpi R24,2
	brne L965
X689:
	.dbline 3222
	.dbline 3223
; 		 	STORE_MIX_CHANNELS_VALUESC_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESC_R
	.dbline 3224
; 			REFRESH_MIX_OUTPUT_LEDSC_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSC_R
	.dbline 3225
; 			command2 = mix_channelsC_Rdata;
	lds R2,_mix_channelsC_Rdata
	sts _command2,R2
	.dbline 3226
; 			}
L965:
	.dbline 3227
; 		 if (preset_index == PRESETD){
	lds R24,_preset_index
	cpi R24,3
	brne L967
X690:
	.dbline 3227
	.dbline 3228
; 		 	STORE_MIX_CHANNELS_VALUESD_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESD_R
	.dbline 3229
; 			REFRESH_MIX_OUTPUT_LEDSD_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSD_R
	.dbline 3230
; 			command2 = mix_channelsD_Rdata;
	lds R2,_mix_channelsD_Rdata
	sts _command2,R2
	.dbline 3231
; 			}
L967:
	.dbline 3233
; 			
; 		 user_change = YES;		   // do not show the MIX SETUP window
	ldi R24,1
	sts _user_change,R24
	.dbline 3235
; 		 		  
; 		 break;
	xjmp L854
L853:
	.dbline 3239
; 		 
; 	default:			// different source inputs
;  		 //refresh = YES;	   //you must update the screen to acknowledge the change
; 		 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 3240
; 		 activity_counter = 0;		//reset the counter for supplementary screens
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 3242
; 
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 3246
; 		 		   
; 		 //if (format > PCM){
; 		    
; 			if ((data1 & 0x01) != 0){	 // preset D
	sbrs R10,0
	rjmp L969
X691:
	.dbline 3246
	.dbline 3247
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 3248
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 3250
;  	   	 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 3252
; 		 
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 3253
; 		 	   if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L971
X692:
	.dbline 3253
	.dbline 3254
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 3255
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 3256
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 3257
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 3258
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 3259
; 			   	  }
L971:
	.dbline 3260
; 		 	}
L969:
	.dbline 3261
; 		 	if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R10,2
	rjmp L973
X693:
	.dbline 3261
	.dbline 3262
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 3263
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 3266
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 3268
; 		 			   
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 3269
; 		 	   if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L975
X694:
	.dbline 3269
	.dbline 3270
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 3271
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 3272
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 3273
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 3274
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 3275
; 			   	  }
L975:
	.dbline 3276
; 		 	}
L973:
	.dbline 3277
; 		 	if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R10,4
	rjmp L977
X695:
	.dbline 3277
	.dbline 3278
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 3279
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 3282
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 3284
; 		 
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 3285
; 		 	   if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L979
X696:
	.dbline 3285
	.dbline 3286
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 3287
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 3288
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 3289
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 3290
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 3291
; 			   	  }
L979:
	.dbline 3292
; 		 	}
L977:
	.dbline 3293
; 		 	if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R10,7
	rjmp L981
X697:
	.dbline 3293
	.dbline 3294
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 3295
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 3298
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 3300
; 		 
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 3301
; 		 	   if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L983
X698:
	.dbline 3301
	.dbline 3302
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 3303
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 3304
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 3305
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 3306
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 3307
; 			   	  }
L983:
	.dbline 3308
; 		    }
L981:
	.dbline 3310
;  		 
; 		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R10,1
	rjmp L985
X699:
	.dbline 3310
	.dbline 3311
;  	   	 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,4999
	ldi R25,19
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 3314
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 3315
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 3316
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 3317
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 3319
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 3321
; 		    
; 			if ((input & 0x40) == 0){
	lds R2,_input
	sbrc R2,6
	rjmp L987
X700:
	.dbline 3321
	.dbline 3322
; 			   input |=  0x40;	 // turn on input 4
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 3323
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 3324
; 			   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 3325
; 			   }
L987:
	.dbline 3326
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 3327
; 		 }
L985:
	.dbline 3328
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R10,3
	rjmp L989
X701:
	.dbline 3328
	.dbline 3329
;  	   	 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,4999
	ldi R25,19
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 3331
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 3335
; 						
; 			//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 3336
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 3337
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 3338
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 3339
; 		 	if ((input & 0x10) == 0){
	lds R2,_input
	sbrc R2,4
	rjmp L991
X702:
	.dbline 3339
	.dbline 3340
; 			   input |= 0x10;	 // turn on input 3
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 3341
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 3342
; 			   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 3343
; 			   }
L991:
	.dbline 3344
; 		  PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 3345
; 		 }
L989:
	.dbline 3346
;  		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R10,5
	rjmp L993
X703:
	.dbline 3346
	.dbline 3347
; 		 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,4999
	ldi R25,19
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 3349
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 3353
; 			
; 			//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 3354
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 3355
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 3356
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 3357
; 		 	if ((input & 0x04) == 0){
	lds R2,_input
	sbrc R2,2
	rjmp L995
X704:
	.dbline 3357
	.dbline 3358
; 			   input |= 0x04;	 // turn on input 2
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 3359
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 3360
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 3361
; 			   }
L995:
	.dbline 3362
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 3363
; 		 }
L993:
	.dbline 3364
;  		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R10,6
	rjmp L997
X705:
	.dbline 3364
	.dbline 3365
; 		 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,4999
	ldi R25,19
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 3367
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 3371
; 			
; 			//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		    //screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 3372
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 3373
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 3374
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 3375
; 		    if ((input & 0x02) == 0){
	lds R2,_input
	sbrc R2,1
	rjmp L999
X706:
	.dbline 3375
	.dbline 3376
; 			   input |= 0x02;	 // turn on input 1
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 3377
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 3378
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 3379
; 			   }
L999:
	.dbline 3380
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 3381
; 		 }
L997:
	.dbline 3382
; 	  SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 3383
; 	  PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 3384
; 	  }
L854:
	.dbline 3386
;  	 //PORTA = OUTPUT_LEDS(input, 0xFF);
; 	 SHIFT_OUT_LEDS();
	xcall _SHIFT_OUT_LEDS
	.dbline 3387
; 	 input_refresh = NO;
	clr R2
	sts _input_refresh,R2
	.dbline 3388
;  	 }
L851:
	.dbline 3389
;    }
L849:
	.dbline -2
L557:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r data1 10 c
	.dbend
	.dbfunc e MODE5_PRESET_SOURCES _MODE5_PRESET_SOURCES fV
	.even
_MODE5_PRESET_SOURCES::
	.dbline -1
	.dbline 3393
; }
; /*************************************************************/
; void MODE5_PRESET_SOURCES(void)
; {
	.dbline 3394
;  	if (input_number == NO1){
	lds R24,_input_number
	cpi R24,49
	brne L1004
X739:
	.dbline 3394
	.dbline 3395
; 	   *(presets + Preset_Offset - 7) = chI;
	ldi R24,73
	sts _presets+7-7,R24
	.dbline 3396
; 	   *(presets + Preset_Offset - 6) = chn;
	ldi R24,110
	sts _presets+7-6,R24
	.dbline 3397
; 	   *(presets + Preset_Offset - 5) = NO1;
	ldi R24,49
	sts _presets+7-5,R24
	.dbline 3398
; 	   }
	xjmp L1005
L1004:
	.dbline 3399
;  	else if (input_number == NO2){
	lds R24,_input_number
	cpi R24,50
	brne L1012
X740:
	.dbline 3399
	.dbline 3400
; 	   *(presets + Preset_Offset - 7) = chI;
	ldi R24,73
	sts _presets+7-7,R24
	.dbline 3401
; 	   *(presets + Preset_Offset - 6) = chn;
	ldi R24,110
	sts _presets+7-6,R24
	.dbline 3402
; 	   *(presets + Preset_Offset - 5) = NO2;
	ldi R24,50
	sts _presets+7-5,R24
	.dbline 3403
; 	   }
	xjmp L1013
L1012:
	.dbline 3404
;     else if (input_number == NO3){
	lds R24,_input_number
	cpi R24,51
	brne L1020
X741:
	.dbline 3404
	.dbline 3405
; 	   *(presets + Preset_Offset - 7) = chI;
	ldi R24,73
	sts _presets+7-7,R24
	.dbline 3406
; 	   *(presets + Preset_Offset - 6) = chn;
	ldi R24,110
	sts _presets+7-6,R24
	.dbline 3407
; 	   *(presets + Preset_Offset - 5) = NO3;
	ldi R24,51
	sts _presets+7-5,R24
	.dbline 3408
; 	   }
	xjmp L1021
L1020:
	.dbline 3409
;     else if (input_number == NO4){
	lds R24,_input_number
	cpi R24,52
	brne L1028
X742:
	.dbline 3409
	.dbline 3410
; 	   *(presets + Preset_Offset - 7) = chI;
	ldi R24,73
	sts _presets+7-7,R24
	.dbline 3411
; 	   *(presets + Preset_Offset - 6) = chn;
	ldi R24,110
	sts _presets+7-6,R24
	.dbline 3412
; 	   *(presets + Preset_Offset - 5) = NO4;
	ldi R24,52
	sts _presets+7-5,R24
	.dbline 3413
; 	   }
L1028:
L1021:
L1013:
L1005:
	.dbline 3415
; 	   
;     if ((input & PRESET_MASK) == 0){
	lds R24,_input
	andi R24,169
	breq X840
	xjmp L1036
X840:
X743:
	.dbline 3415
	.dbline 3416
;  	   *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3417
; 	   *(presets + Preset_Offset - 3) = chL;
	ldi R24,76
	sts _presets+7-3,R24
	.dbline 3418
; 	   *(presets + Preset_Offset - 2) = cho;
	ldi R24,111
	sts _presets+7-2,R24
	.dbline 3419
; 	   *(presets + Preset_Offset - 1) = chR;
	ldi R24,82
	sts _presets+7-1,R24
	.dbline 3420
; 	   *(presets + Preset_Offset - 0) = cho;
	ldi R24,111
	sts _presets+7,R24
	.dbline 3423
; 
; 	   
; 	   if ((source == SET1_AES75) || (source == SET2_AES75) || (source == SET3_AES75)){
	lds R2,_source
	mov R24,R2
	cpi R24,11
	breq L1050
X744:
	cpi R24,18
	breq L1050
X745:
	cpi R24,25
	brne L1047
X746:
L1050:
	.dbline 3423
	.dbline 3424
;  	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3425
; 	   	  *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3426
; 	   	  *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3427
;  	   	  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1053
X747:
	.dbline 3428
; 	   	  	 *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1053:
	.dbline 3429
; 	   	  if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1056
X748:
	.dbline 3430
; 	  	   	 *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1056:
	.dbline 3431
; 	   	  if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1059
X749:
	.dbline 3432
; 	   	   	 *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1059:
	.dbline 3434
; 	
; 	   	  *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3435
; 	   	  *(line2 + Audio_Offset + 5) = NO7;
	ldi R24,55
	sts _line2+5,R24
	.dbline 3436
; 	   	  *(line2 + Audio_Offset + 6) = NO5;
	ldi R24,53
	sts _line2+6,R24
	.dbline 3437
;  	   	  *(line2 + Audio_Offset + 7) = OMEGA;
	ldi R24,18
	sts _line2+7,R24
	.dbline 3438
; 	   	  }
	xjmp L1037
L1047:
	.dbline 3440
; 	   
; 	   else if ((source == SET2_SDI12) || (source == SET3_SDI12)){
	lds R2,_source
	mov R24,R2
	cpi R24,20
	breq L1068
X750:
	cpi R24,27
	brne L1066
X751:
L1068:
	.dbline 3440
	.dbline 3441
; 	   	  if (HD_SD == SD)
	lds R24,_HD_SD
	cpi R24,1
	brne L1069
X752:
	.dbline 3442
; 		  	 *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	xjmp L1070
L1069:
	.dbline 3443
; 		  else if (HD_SD == HD)
	lds R2,_HD_SD
	tst R2
	brne L1071
X753:
	.dbline 3444
; 		     *(line2 + Audio_Offset + 0) = chH;
	ldi R24,72
	sts _line2,R24
L1071:
L1070:
	.dbline 3445
; 		  *(line2 + Audio_Offset + 1) = NO1;
	ldi R24,49
	sts _line2+1,R24
	.dbline 3446
; 		  *(line2 + Audio_Offset + 2) = NO2;
	ldi R24,50
	sts _line2+2,R24
	.dbline 3447
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 3449
; 
; 		  *(line2 + Audio_Offset + 4) = SPACE;
	sts _line2+4,R24
	.dbline 3450
; 	   	  *(line2 + Audio_Offset + 5) = NO1;
	ldi R24,49
	sts _line2+5,R24
	.dbline 3451
; 	   	  *(line2 + Audio_Offset + 6) = DASH;
	ldi R24,45
	sts _line2+6,R24
	.dbline 3452
; 	   	  *(line2 + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _line2+7,R24
	.dbline 3453
; 	      }
	xjmp L1037
L1066:
	.dbline 3454
; 	   else if ((source == SET2_SDI34) || (source == SET3_SDI34)){
	lds R16,_source
	cpi R16,21
	breq L1082
X754:
	cpi R16,28
	brne L1080
X755:
L1082:
	.dbline 3454
	.dbline 3455
; 	   	  if (HD_SD == SD)
	lds R24,_HD_SD
	cpi R24,1
	brne L1083
X756:
	.dbline 3456
; 		  	 *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	xjmp L1084
L1083:
	.dbline 3457
; 		  else if (HD_SD == HD)
	lds R2,_HD_SD
	tst R2
	brne L1085
X757:
	.dbline 3458
; 		     *(line2 + Audio_Offset + 0) = chH;
	ldi R24,72
	sts _line2,R24
L1085:
L1084:
	.dbline 3459
; 		  *(line2 + Audio_Offset + 1) = NO3;
	ldi R24,51
	sts _line2+1,R24
	.dbline 3460
; 		  *(line2 + Audio_Offset + 2) = NO4;
	ldi R24,52
	sts _line2+2,R24
	.dbline 3461
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 3463
; 
; 		  *(line2 + Audio_Offset + 4) = SPACE;
	sts _line2+4,R24
	.dbline 3464
; 	   	  *(line2 + Audio_Offset + 5) = NO5;
	ldi R24,53
	sts _line2+5,R24
	.dbline 3465
; 	   	  *(line2 + Audio_Offset + 6) = DASH;
	ldi R24,45
	sts _line2+6,R24
	.dbline 3466
; 	   	  *(line2 + Audio_Offset + 7) = NO8;
	ldi R24,56
	sts _line2+7,R24
	.dbline 3467
; 	   	  }
	xjmp L1037
L1080:
	.dbline 3469
; //Ali-Add Start
; 	   else if ((source == SET2_SDI56) || (source == SET3_SDI56)){
	lds R16,_source
	cpi R16,22
	breq L1096
X758:
	cpi R16,29
	brne L1094
X759:
L1096:
	.dbline 3469
	.dbline 3470
; 	   	  if (HD_SD == SD)
	lds R24,_HD_SD
	cpi R24,1
	brne L1097
X760:
	.dbline 3471
; 		  	 *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	xjmp L1098
L1097:
	.dbline 3472
; 		  else if (HD_SD == HD)
	lds R2,_HD_SD
	tst R2
	brne L1099
X761:
	.dbline 3473
; 		     *(line2 + Audio_Offset + 0) = chH;
	ldi R24,72
	sts _line2,R24
L1099:
L1098:
	.dbline 3474
; 		  *(line2 + Audio_Offset + 1) = NO5;
	ldi R24,53
	sts _line2+1,R24
	.dbline 3475
; 		  *(line2 + Audio_Offset + 2) = NO6;
	ldi R24,54
	sts _line2+2,R24
	.dbline 3476
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 3478
; 
; 		  *(line2 + Audio_Offset + 4) = SPACE;
	sts _line2+4,R24
	.dbline 3479
; 	   	  *(line2 + Audio_Offset + 5) = NO1;
	ldi R24,49
	sts _line2+5,R24
	.dbline 3480
; 	   	  *(line2 + Audio_Offset + 6) = DASH;
	ldi R24,45
	sts _line2+6,R24
	.dbline 3481
; 	   	  *(line2 + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _line2+7,R24
	.dbline 3482
; 	   	  }
	xjmp L1037
L1094:
	.dbline 3484
; 
; 	   else if ((source == SET2_SDI78) || (source == SET3_SDI78)){
	lds R16,_source
	cpi R16,23
	breq L1110
X762:
	cpi R16,30
	brne L1108
X763:
L1110:
	.dbline 3484
	.dbline 3485
; 	   	  if (HD_SD == SD)
	lds R24,_HD_SD
	cpi R24,1
	brne L1111
X764:
	.dbline 3486
; 		  	 *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	xjmp L1112
L1111:
	.dbline 3487
; 		  else if (HD_SD == HD)
	lds R2,_HD_SD
	tst R2
	brne L1113
X765:
	.dbline 3488
; 		     *(line2 + Audio_Offset + 0) = chH;
	ldi R24,72
	sts _line2,R24
L1113:
L1112:
	.dbline 3489
; 		  *(line2 + Audio_Offset + 1) = NO7;
	ldi R24,55
	sts _line2+1,R24
	.dbline 3490
; 		  *(line2 + Audio_Offset + 2) = NO8;
	ldi R24,56
	sts _line2+2,R24
	.dbline 3491
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 3493
; 
; 		  *(line2 + Audio_Offset + 4) = SPACE;
	sts _line2+4,R24
	.dbline 3494
; 	   	  *(line2 + Audio_Offset + 5) = NO5;
	ldi R24,53
	sts _line2+5,R24
	.dbline 3495
; 	   	  *(line2 + Audio_Offset + 6) = DASH;
	ldi R24,45
	sts _line2+6,R24
	.dbline 3496
; 	   	  *(line2 + Audio_Offset + 7) = NO8;
	ldi R24,56
	sts _line2+7,R24
	.dbline 3497
; 	   	  }
	xjmp L1037
L1108:
	.dbline 3499
; //Ali-Add End
; 	   else if ((source == SET1_AES110) || (source == SET2_AES110) || (source == SET3_AES110)){
	lds R16,_source
	cpi R16,12
	breq L1125
X766:
	cpi R16,19
	breq L1125
X767:
	cpi R16,26
	breq X841
	xjmp L1037
X841:
X768:
L1125:
	.dbline 3499
	.dbline 3500
;  	   		*(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3501
; 	   		*(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3502
; 	   		*(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3503
; 	   		if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1128
X769:
	.dbline 3504
; 	   		   *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1128:
	.dbline 3505
; 	   		if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1131
X770:
	.dbline 3506
; 	   		   *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1131:
	.dbline 3507
; 	   		if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1134
X771:
	.dbline 3508
; 	   		   *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1134:
	.dbline 3510
; 	
; 	   		*(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3511
; 	   		*(line2 + Audio_Offset + 5) = NO1;
	ldi R24,49
	sts _line2+5,R24
	.dbline 3512
; 	   		*(line2 + Audio_Offset + 6) = NO1;
	sts _line2+6,R24
	.dbline 3513
; 	   		*(line2 + Audio_Offset + 7) = NO0;
	ldi R24,48
	sts _line2+7,R24
	.dbline 3514
; 	   		}
	.dbline 3524
; 	   
; 	  
; //	   else{
; //	   	  *(line2 + Audio_Offset + 4) = SPACE;
; //	   	  *(line2 + Audio_Offset + 5) = NO1;
; //	   	  *(line2 + Audio_Offset + 6) = DASH;
; //   	  *(line2 + Audio_Offset + 7) = NO4;
; //	      }
; 		  
; 	   }
	xjmp L1037
L1036:
	.dbline 3525
;     else if (preset == chA){
	lds R24,_preset
	cpi R24,65
	breq X842
	xjmp L1141
X842:
X772:
	.dbline 3525
	.dbline 3527
;  	   
; 	   if ((source == SET2_AES75) || (source == SET3_AES75)){
	lds R16,_source
	cpi R16,18
	breq L1145
X773:
	cpi R16,25
	brne L1143
X774:
L1145:
	.dbline 3527
	.dbline 3528
; 	   	  *(line2 + Audio_Offset + 0) = NO7;
	ldi R24,55
	sts _line2,R24
	.dbline 3529
; 		  *(line2 + Audio_Offset + 1) = NO5;
	ldi R24,53
	sts _line2+1,R24
	.dbline 3530
; 		  *(line2 + Audio_Offset + 2) = OMEGA;
	ldi R24,18
	sts _line2+2,R24
	.dbline 3531
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 3532
; 		  }
	xjmp L1144
L1143:
	.dbline 3533
; 	   else if ((source == SET2_AES110) || (source == SET3_AES110)){
	lds R16,_source
	cpi R16,19
	breq L1151
X775:
	cpi R16,26
	brne L1149
X776:
L1151:
	.dbline 3533
	.dbline 3534
; 	   	  *(line2 + Audio_Offset + 0) = NO1;
	ldi R24,49
	sts _line2,R24
	.dbline 3535
; 		  *(line2 + Audio_Offset + 1) = NO1;
	sts _line2+1,R24
	.dbline 3536
; 		  *(line2 + Audio_Offset + 2) = NO0;
	ldi R24,48
	sts _line2+2,R24
	.dbline 3537
; 		  *(line2 + Audio_Offset + 3) = OMEGA;
	ldi R24,18
	sts _line2+3,R24
	.dbline 3538
; 		  }
	xjmp L1150
L1149:
	.dbline 3539
; 	   else if ((source == SET2_SDI12) || (source == SET3_SDI12)){
	lds R16,_source
	cpi R16,20
	breq L1157
X777:
	cpi R16,27
	brne L1155
X778:
L1157:
	.dbline 3539
	.dbline 3540
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3541
; 		  *(line2 + Audio_Offset + 1) = NO1;
	ldi R24,49
	sts _line2+1,R24
	.dbline 3542
; 		  *(line2 + Audio_Offset + 2) = NO2;
	ldi R24,50
	sts _line2+2,R24
	.dbline 3543
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 3544
; 	      }
	xjmp L1156
L1155:
	.dbline 3546
; 	   
; 	   else if ((source == SET2_SDI34) || (source == SET3_SDI34)){
	lds R16,_source
	cpi R16,21
	breq L1163
X779:
	cpi R16,28
	brne L1161
X780:
L1163:
	.dbline 3546
	.dbline 3547
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3548
; 		  *(line2 + Audio_Offset + 1) = NO3;
	ldi R24,51
	sts _line2+1,R24
	.dbline 3549
; 		  *(line2 + Audio_Offset + 2) = NO4;
	ldi R24,52
	sts _line2+2,R24
	.dbline 3550
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 3551
; 	   	  }
	xjmp L1162
L1161:
	.dbline 3553
; //Ali-Add Start
; 	   else if ((source == SET2_SDI56) || (source == SET3_SDI56)){
	lds R16,_source
	cpi R16,22
	breq L1169
X781:
	cpi R16,29
	brne L1167
X782:
L1169:
	.dbline 3553
	.dbline 3554
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3555
; 		  *(line2 + Audio_Offset + 1) = NO5;
	ldi R24,53
	sts _line2+1,R24
	.dbline 3556
; 		  *(line2 + Audio_Offset + 2) = NO6;
	ldi R24,54
	sts _line2+2,R24
	.dbline 3557
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 3558
; 	   	  }
	xjmp L1168
L1167:
	.dbline 3560
; 	   
; 	   else if ((source == SET2_SDI78) || (source == SET3_SDI78)){
	lds R16,_source
	cpi R16,23
	breq L1175
X783:
	cpi R16,30
	brne L1173
X784:
L1175:
	.dbline 3560
	.dbline 3561
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3562
; 		  *(line2 + Audio_Offset + 1) = NO7;
	ldi R24,55
	sts _line2+1,R24
	.dbline 3563
; 		  *(line2 + Audio_Offset + 2) = NO8;
	ldi R24,56
	sts _line2+2,R24
	.dbline 3564
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 3565
; 	   	  }
L1173:
L1168:
L1162:
L1156:
L1150:
L1144:
	.dbline 3567
; //Ali-Add End	   
; 	   if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L1179
X785:
	.dbline 3567
	.dbline 3568
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3569
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 3570
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 3571
; 	   	  *(presets + Preset_Offset - 1) = NO1;
	ldi R24,49
	sts _presets+7-1,R24
	.dbline 3572
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3574
; 	   
; 		  *(line2 + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _line2+5,R24
	.dbline 3575
; 	   	  *(line2 + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _line2+6,R24
	.dbline 3576
; 	   	  *(line2 + Audio_Offset + 7) = NO1;
	ldi R24,49
	sts _line2+7,R24
	.dbline 3577
; 	   	  }
	xjmp L1142
L1179:
	.dbline 3579
; 	   
; 	   else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	brne L1193
X786:
	.dbline 3579
	.dbline 3580
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3581
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 3582
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 3583
; 	   	  *(presets + Preset_Offset - 1) = NO2;
	ldi R24,50
	sts _presets+7-1,R24
	.dbline 3584
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3586
; 	   	  
; 		  *(line2 + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _line2+5,R24
	.dbline 3587
; 	   	  *(line2 + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _line2+6,R24
	.dbline 3588
; 	   	  *(line2 + Audio_Offset + 7) = NO2;
	ldi R24,50
	sts _line2+7,R24
	.dbline 3589
; 	   	  }
	xjmp L1142
L1193:
	.dbline 3590
; 	   else if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L1207
X787:
	.dbline 3590
	.dbline 3591
; 	      *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3592
; 	   	  *(presets + Preset_Offset - 3) = NO1;
	ldi R24,49
	sts _presets+7-3,R24
	.dbline 3593
; 	   	  *(presets + Preset_Offset - 2) = F_SLASH;
	ldi R24,47
	sts _presets+7-2,R24
	.dbline 3594
; 	   	  *(presets + Preset_Offset - 1) = NO2;
	ldi R24,50
	sts _presets+7-1,R24
	.dbline 3595
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3597
; 	   	  
; 		  *(line2 + Audio_Offset + 5) = NO1;
	ldi R24,49
	sts _line2+5,R24
	.dbline 3598
; 	   	  *(line2 + Audio_Offset + 6) = F_SLASH;
	ldi R24,47
	sts _line2+6,R24
	.dbline 3599
; 	   	  *(line2 + Audio_Offset + 7) = NO2;
	ldi R24,50
	sts _line2+7,R24
	.dbline 3600
; 	   	  }
	xjmp L1142
L1207:
	.dbline 3601
; 	   else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X843
	xjmp L1142
X843:
X788:
	.dbline 3601
	.dbline 3602
; 	      *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3603
; 	   	  *(presets + Preset_Offset - 3) = NO1;
	ldi R24,49
	sts _presets+7-3,R24
	.dbline 3604
; 	   	  *(presets + Preset_Offset - 2) = PLUS;
	ldi R24,43
	sts _presets+7-2,R24
	.dbline 3605
; 	   	  *(presets + Preset_Offset - 1) = NO2;
	ldi R24,50
	sts _presets+7-1,R24
	.dbline 3606
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3608
; 	   	  
; 		  *(line2 + Audio_Offset + 5) = NO1;
	ldi R24,49
	sts _line2+5,R24
	.dbline 3609
; 	   	  *(line2 + Audio_Offset + 6) = PLUS;
	ldi R24,43
	sts _line2+6,R24
	.dbline 3610
; 	   	  *(line2 + Audio_Offset + 7) = NO2;
	ldi R24,50
	sts _line2+7,R24
	.dbline 3611
; 	   	  }
	.dbline 3612
; 	   }
	xjmp L1142
L1141:
	.dbline 3613
;     else if (preset == chB){
	lds R24,_preset
	cpi R24,66
	breq X844
	xjmp L1235
X844:
X789:
	.dbline 3613
	.dbline 3614
;  	   if ((source == SET2_AES75) || (source == SET3_AES75)){
	lds R16,_source
	cpi R16,18
	breq L1239
X790:
	cpi R16,25
	brne L1237
X791:
L1239:
	.dbline 3614
	.dbline 3615
; 	   	  *(line2 + Audio_Offset + 0) = NO7;
	ldi R24,55
	sts _line2,R24
	.dbline 3616
; 		  *(line2 + Audio_Offset + 1) = NO5;
	ldi R24,53
	sts _line2+1,R24
	.dbline 3617
; 		  *(line2 + Audio_Offset + 2) = OMEGA;
	ldi R24,18
	sts _line2+2,R24
	.dbline 3618
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 3619
; 		  }
	xjmp L1238
L1237:
	.dbline 3620
; 	   else if ((source == SET2_AES110) || (source == SET3_AES110)){
	lds R16,_source
	cpi R16,19
	breq L1245
X792:
	cpi R16,26
	brne L1243
X793:
L1245:
	.dbline 3620
	.dbline 3621
; 	   	  *(line2 + Audio_Offset + 0) = NO1;
	ldi R24,49
	sts _line2,R24
	.dbline 3622
; 		  *(line2 + Audio_Offset + 1) = NO1;
	sts _line2+1,R24
	.dbline 3623
; 		  *(line2 + Audio_Offset + 2) = NO0;
	ldi R24,48
	sts _line2+2,R24
	.dbline 3624
; 		  *(line2 + Audio_Offset + 3) = OMEGA;
	ldi R24,18
	sts _line2+3,R24
	.dbline 3625
; 		  }
	xjmp L1244
L1243:
	.dbline 3626
; 	   else if ((source == SET2_SDI12) || (source == SET3_SDI12)){
	lds R16,_source
	cpi R16,20
	breq L1251
X794:
	cpi R16,27
	brne L1249
X795:
L1251:
	.dbline 3626
	.dbline 3627
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3628
; 		  *(line2 + Audio_Offset + 1) = NO1;
	ldi R24,49
	sts _line2+1,R24
	.dbline 3629
; 		  *(line2 + Audio_Offset + 2) = NO2;
	ldi R24,50
	sts _line2+2,R24
	.dbline 3630
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 3631
; 	      }
	xjmp L1250
L1249:
	.dbline 3632
; 	   else if ((source == SET2_SDI34) || (source == SET3_SDI34)){
	lds R16,_source
	cpi R16,21
	breq L1257
X796:
	cpi R16,28
	brne L1255
X797:
L1257:
	.dbline 3632
	.dbline 3633
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3634
; 		  *(line2 + Audio_Offset + 1) = NO3;
	ldi R24,51
	sts _line2+1,R24
	.dbline 3635
; 		  *(line2 + Audio_Offset + 2) = NO4;
	ldi R24,52
	sts _line2+2,R24
	.dbline 3636
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 3637
; 	   	  }
	xjmp L1256
L1255:
	.dbline 3639
; //Ali-Add Start
; 	   else if ((source == SET2_SDI56) || (source == SET3_SDI56)){
	lds R16,_source
	cpi R16,22
	breq L1263
X798:
	cpi R16,29
	brne L1261
X799:
L1263:
	.dbline 3639
	.dbline 3640
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3641
; 		  *(line2 + Audio_Offset + 1) = NO5;
	ldi R24,53
	sts _line2+1,R24
	.dbline 3642
; 		  *(line2 + Audio_Offset + 2) = NO6;
	ldi R24,54
	sts _line2+2,R24
	.dbline 3643
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 3644
; 	   	  }
	xjmp L1262
L1261:
	.dbline 3645
; 	   else if ((source == SET2_SDI78) || (source == SET3_SDI78)){
	lds R16,_source
	cpi R16,23
	breq L1269
X800:
	cpi R16,30
	brne L1267
X801:
L1269:
	.dbline 3645
	.dbline 3646
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3647
; 		  *(line2 + Audio_Offset + 1) = NO7;
	ldi R24,55
	sts _line2+1,R24
	.dbline 3648
; 		  *(line2 + Audio_Offset + 2) = NO8;
	ldi R24,56
	sts _line2+2,R24
	.dbline 3649
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 3650
; 	   	  }
L1267:
L1262:
L1256:
L1250:
L1244:
L1238:
	.dbline 3652
; //Ali-Add End	   
; 	   if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L1273
X802:
	.dbline 3652
	.dbline 3653
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3654
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 3655
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 3656
; 	   	  *(presets + Preset_Offset - 1) = NO3;
	ldi R24,51
	sts _presets+7-1,R24
	.dbline 3657
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3659
; 		  
; 		  *(line2 + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _line2+5,R24
	.dbline 3660
; 	   	  *(line2 + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _line2+6,R24
	.dbline 3661
; 	   	  *(line2 + Audio_Offset + 7) = NO3;
	ldi R24,51
	sts _line2+7,R24
	.dbline 3662
; 	   	  }
	xjmp L1236
L1273:
	.dbline 3663
; 	   else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	brne L1287
X803:
	.dbline 3663
	.dbline 3664
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3665
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 3666
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 3667
; 	   	  *(presets + Preset_Offset - 1) = NO4;
	ldi R24,52
	sts _presets+7-1,R24
	.dbline 3668
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3670
; 		  
; 		  *(line2 + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _line2+5,R24
	.dbline 3671
; 	   	  *(line2 + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _line2+6,R24
	.dbline 3672
; 	   	  *(line2 + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _line2+7,R24
	.dbline 3673
; 	   	  }
	xjmp L1236
L1287:
	.dbline 3674
; 	   else if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L1301
X804:
	.dbline 3674
	.dbline 3675
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3676
; 	   	  *(presets + Preset_Offset - 3) = NO3;
	ldi R24,51
	sts _presets+7-3,R24
	.dbline 3677
; 	   	  *(presets + Preset_Offset - 2) = F_SLASH;
	ldi R24,47
	sts _presets+7-2,R24
	.dbline 3678
; 	   	  *(presets + Preset_Offset - 1) = NO4;
	ldi R24,52
	sts _presets+7-1,R24
	.dbline 3679
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3681
; 		  
; 		  *(line2 + Audio_Offset + 5) = NO3;
	ldi R24,51
	sts _line2+5,R24
	.dbline 3682
; 	   	  *(line2 + Audio_Offset + 6) = F_SLASH;
	ldi R24,47
	sts _line2+6,R24
	.dbline 3683
; 	   	  *(line2 + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _line2+7,R24
	.dbline 3684
; 	   	  }
	xjmp L1236
L1301:
	.dbline 3685
; 	   else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X845
	xjmp L1236
X845:
X805:
	.dbline 3685
	.dbline 3686
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3687
; 	   	  *(presets + Preset_Offset - 3) = NO3;
	ldi R24,51
	sts _presets+7-3,R24
	.dbline 3688
; 	   	  *(presets + Preset_Offset - 2) = PLUS;
	ldi R24,43
	sts _presets+7-2,R24
	.dbline 3689
; 	   	  *(presets + Preset_Offset - 1) = NO4;
	ldi R24,52
	sts _presets+7-1,R24
	.dbline 3690
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3692
; 		  
; 		  *(line2 + Audio_Offset + 5) = NO3;
	ldi R24,51
	sts _line2+5,R24
	.dbline 3693
; 	   	  *(line2 + Audio_Offset + 6) = PLUS;
	ldi R24,43
	sts _line2+6,R24
	.dbline 3694
; 	   	  *(line2 + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _line2+7,R24
	.dbline 3695
; 	   	  }  
	.dbline 3696
; 	   }
	xjmp L1236
L1235:
	.dbline 3697
;     else if (preset == chC){
	lds R24,_preset
	cpi R24,67
	breq X846
	xjmp L1329
X846:
X806:
	.dbline 3697
	.dbline 3698
;  	   if ((source == SET2_AES75) || (source == SET3_AES75)){
	lds R16,_source
	cpi R16,18
	breq L1333
X807:
	cpi R16,25
	brne L1331
X808:
L1333:
	.dbline 3698
	.dbline 3699
; 	   	  *(line2 + Audio_Offset + 0) = NO7;
	ldi R24,55
	sts _line2,R24
	.dbline 3700
; 		  *(line2 + Audio_Offset + 1) = NO5;
	ldi R24,53
	sts _line2+1,R24
	.dbline 3701
; 		  *(line2 + Audio_Offset + 2) = OMEGA;
	ldi R24,18
	sts _line2+2,R24
	.dbline 3702
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 3703
; 		  }
	xjmp L1332
L1331:
	.dbline 3704
; 	   else if ((source == SET2_AES110) || (source == SET3_AES110)){
	lds R16,_source
	cpi R16,19
	breq L1339
X809:
	cpi R16,26
	brne L1337
X810:
L1339:
	.dbline 3704
	.dbline 3705
; 	   	  *(line2 + Audio_Offset + 0) = NO1;
	ldi R24,49
	sts _line2,R24
	.dbline 3706
; 		  *(line2 + Audio_Offset + 1) = NO1;
	sts _line2+1,R24
	.dbline 3707
; 		  *(line2 + Audio_Offset + 2) = NO0;
	ldi R24,48
	sts _line2+2,R24
	.dbline 3708
; 		  *(line2 + Audio_Offset + 3) = OMEGA;
	ldi R24,18
	sts _line2+3,R24
	.dbline 3709
; 		  }
	xjmp L1338
L1337:
	.dbline 3710
; 	   else if ((source == SET2_SDI12) || (source == SET3_SDI12)){
	lds R16,_source
	cpi R16,20
	breq L1345
X811:
	cpi R16,27
	brne L1343
X812:
L1345:
	.dbline 3710
	.dbline 3711
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3712
; 		  *(line2 + Audio_Offset + 1) = NO1;
	ldi R24,49
	sts _line2+1,R24
	.dbline 3713
; 		  *(line2 + Audio_Offset + 2) = NO2;
	ldi R24,50
	sts _line2+2,R24
	.dbline 3714
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 3715
; 	      }
	xjmp L1344
L1343:
	.dbline 3716
; 	   else if ((source == SET2_SDI34) || (source == SET3_SDI34)){
	lds R16,_source
	cpi R16,21
	breq L1351
X813:
	cpi R16,28
	brne L1349
X814:
L1351:
	.dbline 3716
	.dbline 3717
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3718
; 		  *(line2 + Audio_Offset + 1) = NO3;
	ldi R24,51
	sts _line2+1,R24
	.dbline 3719
; 		  *(line2 + Audio_Offset + 2) = NO4;
	ldi R24,52
	sts _line2+2,R24
	.dbline 3720
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 3721
; 	   	  }
	xjmp L1350
L1349:
	.dbline 3723
; //Ali-Add Start
; 	   else if ((source == SET2_SDI56) || (source == SET3_SDI56)){
	lds R16,_source
	cpi R16,22
	breq L1357
X815:
	cpi R16,29
	brne L1355
X816:
L1357:
	.dbline 3723
	.dbline 3724
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3725
; 		  *(line2 + Audio_Offset + 1) = NO5;
	ldi R24,53
	sts _line2+1,R24
	.dbline 3726
; 		  *(line2 + Audio_Offset + 2) = NO6;
	ldi R24,54
	sts _line2+2,R24
	.dbline 3727
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 3728
; 	      }
	xjmp L1356
L1355:
	.dbline 3729
; 	   else if ((source == SET2_SDI78) || (source == SET3_SDI78)){
	lds R16,_source
	cpi R16,23
	breq L1363
X817:
	cpi R16,30
	brne L1361
X818:
L1363:
	.dbline 3729
	.dbline 3730
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3731
; 		  *(line2 + Audio_Offset + 1) = NO7;
	ldi R24,55
	sts _line2+1,R24
	.dbline 3732
; 		  *(line2 + Audio_Offset + 2) = NO8;
	ldi R24,56
	sts _line2+2,R24
	.dbline 3733
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 3734
; 	   	  }
L1361:
L1356:
L1350:
L1344:
L1338:
L1332:
	.dbline 3737
; 		  
; //Ali-Add End		  
; 	   if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L1367
X819:
	.dbline 3737
	.dbline 3738
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3739
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 3740
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 3741
; 	   	  *(presets + Preset_Offset - 1) = NO5;
	ldi R24,53
	sts _presets+7-1,R24
	.dbline 3742
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3744
; 	   	  
; 		  *(line2 + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _line2+5,R24
	.dbline 3745
; 	   	  *(line2 + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _line2+6,R24
	.dbline 3746
; 	   	  *(line2 + Audio_Offset + 7) = NO5;
	ldi R24,53
	sts _line2+7,R24
	.dbline 3747
; 	   	  }
	xjmp L1330
L1367:
	.dbline 3748
; 	   else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	brne L1381
X820:
	.dbline 3748
	.dbline 3749
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3750
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 3751
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 3752
; 	   	  *(presets + Preset_Offset - 1) = NO6;
	ldi R24,54
	sts _presets+7-1,R24
	.dbline 3753
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3755
; 	   	  
; 		  *(line2 + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _line2+5,R24
	.dbline 3756
; 	   	  *(line2 + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _line2+6,R24
	.dbline 3757
; 	   	  *(line2 + Audio_Offset + 7) = NO6;
	ldi R24,54
	sts _line2+7,R24
	.dbline 3758
; 	   	  }
	xjmp L1330
L1381:
	.dbline 3759
; 	   else if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L1395
X821:
	.dbline 3759
	.dbline 3760
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3761
; 	   	  *(presets + Preset_Offset - 3) = NO5;
	ldi R24,53
	sts _presets+7-3,R24
	.dbline 3762
; 	   	  *(presets + Preset_Offset - 2) = F_SLASH;
	ldi R24,47
	sts _presets+7-2,R24
	.dbline 3763
; 	   	  *(presets + Preset_Offset - 1) = NO6;
	ldi R24,54
	sts _presets+7-1,R24
	.dbline 3764
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3766
; 	   	  
; 		  *(line2 + Audio_Offset + 5) = NO5;
	ldi R24,53
	sts _line2+5,R24
	.dbline 3767
; 	   	  *(line2 + Audio_Offset + 6) = F_SLASH;
	ldi R24,47
	sts _line2+6,R24
	.dbline 3768
; 	   	  *(line2 + Audio_Offset + 7) = NO6;
	ldi R24,54
	sts _line2+7,R24
	.dbline 3769
; 	   	  }
	xjmp L1330
L1395:
	.dbline 3770
; 		else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X847
	xjmp L1330
X847:
X822:
	.dbline 3770
	.dbline 3771
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3772
; 	   	  *(presets + Preset_Offset - 3) = NO5;
	ldi R24,53
	sts _presets+7-3,R24
	.dbline 3773
; 	   	  *(presets + Preset_Offset - 2) = PLUS;
	ldi R24,43
	sts _presets+7-2,R24
	.dbline 3774
; 	   	  *(presets + Preset_Offset - 1) = NO6;
	ldi R24,54
	sts _presets+7-1,R24
	.dbline 3775
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3777
; 	   	  
; 		  *(line2 + Audio_Offset + 5) = NO5;
	ldi R24,53
	sts _line2+5,R24
	.dbline 3778
; 	   	  *(line2 + Audio_Offset + 6) = PLUS;
	ldi R24,43
	sts _line2+6,R24
	.dbline 3779
; 	   	  *(line2 + Audio_Offset + 7) = NO6;
	ldi R24,54
	sts _line2+7,R24
	.dbline 3780
; 	   	  }
	.dbline 3781
; 		}
	xjmp L1330
L1329:
	.dbline 3782
;     else if (preset == chD){
	lds R24,_preset
	cpi R24,68
	breq X848
	xjmp L1423
X848:
X823:
	.dbline 3782
	.dbline 3783
;  	   if ((source == SET2_AES75) || (source == SET3_AES75)){
	lds R16,_source
	cpi R16,18
	breq L1427
X824:
	cpi R16,25
	brne L1425
X825:
L1427:
	.dbline 3783
	.dbline 3784
; 	   	  *(line2 + Audio_Offset + 0) = NO7;
	ldi R24,55
	sts _line2,R24
	.dbline 3785
; 		  *(line2 + Audio_Offset + 1) = NO5;
	ldi R24,53
	sts _line2+1,R24
	.dbline 3786
; 		  *(line2 + Audio_Offset + 2) = OMEGA;
	ldi R24,18
	sts _line2+2,R24
	.dbline 3787
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 3788
; 		  }
	xjmp L1426
L1425:
	.dbline 3789
; 	   else if ((source == SET2_AES110) || (source == SET3_AES110)){
	lds R16,_source
	cpi R16,19
	breq L1433
X826:
	cpi R16,26
	brne L1431
X827:
L1433:
	.dbline 3789
	.dbline 3790
; 	   	  *(line2 + Audio_Offset + 0) = NO1;
	ldi R24,49
	sts _line2,R24
	.dbline 3791
; 		  *(line2 + Audio_Offset + 1) = NO1;
	sts _line2+1,R24
	.dbline 3792
; 		  *(line2 + Audio_Offset + 2) = NO0;
	ldi R24,48
	sts _line2+2,R24
	.dbline 3793
; 		  *(line2 + Audio_Offset + 3) = OMEGA;
	ldi R24,18
	sts _line2+3,R24
	.dbline 3794
; 		  }
	xjmp L1432
L1431:
	.dbline 3795
; 	   else if ((source == SET2_SDI12) || (source == SET3_SDI12)){
	lds R16,_source
	cpi R16,20
	breq L1439
X828:
	cpi R16,27
	brne L1437
X829:
L1439:
	.dbline 3795
	.dbline 3796
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3797
; 		  *(line2 + Audio_Offset + 1) = NO1;
	ldi R24,49
	sts _line2+1,R24
	.dbline 3798
; 		  *(line2 + Audio_Offset + 2) = NO2;
	ldi R24,50
	sts _line2+2,R24
	.dbline 3799
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 3800
; 	      }
	xjmp L1438
L1437:
	.dbline 3801
; 	   else if ((source == SET2_SDI34) || (source == SET3_SDI34)){
	lds R16,_source
	cpi R16,21
	breq L1445
X830:
	cpi R16,28
	brne L1443
X831:
L1445:
	.dbline 3801
	.dbline 3802
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3803
; 		  *(line2 + Audio_Offset + 1) = NO3;
	ldi R24,51
	sts _line2+1,R24
	.dbline 3804
; 		  *(line2 + Audio_Offset + 2) = NO4;
	ldi R24,52
	sts _line2+2,R24
	.dbline 3805
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 3806
; 	   	  }
	xjmp L1444
L1443:
	.dbline 3808
; //Ali-Add Start
; 	   else if ((source == SET2_SDI56) || (source == SET3_SDI56)){
	lds R16,_source
	cpi R16,22
	breq L1451
X832:
	cpi R16,29
	brne L1449
X833:
L1451:
	.dbline 3808
	.dbline 3809
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3810
; 		  *(line2 + Audio_Offset + 1) = NO5;
	ldi R24,53
	sts _line2+1,R24
	.dbline 3811
; 		  *(line2 + Audio_Offset + 2) = NO6;
	ldi R24,54
	sts _line2+2,R24
	.dbline 3812
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 3813
; 	   	  }
	xjmp L1450
L1449:
	.dbline 3814
; 	   else if ((source == SET2_SDI78) || (source == SET3_SDI78)){
	lds R16,_source
	cpi R16,23
	breq L1457
X834:
	cpi R16,30
	brne L1455
X835:
L1457:
	.dbline 3814
	.dbline 3815
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3816
; 		  *(line2 + Audio_Offset + 1) = NO7;
	ldi R24,55
	sts _line2+1,R24
	.dbline 3817
; 		  *(line2 + Audio_Offset + 2) = NO8;
	ldi R24,56
	sts _line2+2,R24
	.dbline 3818
; 		  *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 3819
; 	   	  }
L1455:
L1450:
L1444:
L1438:
L1432:
L1426:
	.dbline 3821
; //Ali-Add End		  
; 	   if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L1461
X836:
	.dbline 3821
	.dbline 3822
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3823
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 3824
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 3825
; 	   	  *(presets + Preset_Offset - 1) = NO7;
	ldi R24,55
	sts _presets+7-1,R24
	.dbline 3826
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3828
; 	   	  
; 		  *(line2 + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _line2+5,R24
	.dbline 3829
; 	   	  *(line2 + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _line2+6,R24
	.dbline 3830
; 	   	  *(line2 + Audio_Offset + 7) = NO7;
	ldi R24,55
	sts _line2+7,R24
	.dbline 3831
; 	   	  }
L1461:
	.dbline 3832
; 	   if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	brne L1475
X837:
	.dbline 3832
	.dbline 3833
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3834
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 3835
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 3836
; 	   	  *(presets + Preset_Offset - 1) = NO8;
	ldi R24,56
	sts _presets+7-1,R24
	.dbline 3837
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3839
; 	   	  
; 		  *(line2 + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _line2+5,R24
	.dbline 3840
; 	   	  *(line2 + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _line2+6,R24
	.dbline 3841
; 	   	  *(line2 + Audio_Offset + 7) = NO8;
	ldi R24,56
	sts _line2+7,R24
	.dbline 3842
; 	   	  }
L1475:
	.dbline 3843
; 	   if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L1489
X838:
	.dbline 3843
	.dbline 3844
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3845
; 	   	  *(presets + Preset_Offset - 3) = NO7;
	ldi R24,55
	sts _presets+7-3,R24
	.dbline 3846
; 	   	  *(presets + Preset_Offset - 2) = F_SLASH;
	ldi R24,47
	sts _presets+7-2,R24
	.dbline 3847
; 	   	  *(presets + Preset_Offset - 1) = NO8;
	ldi R24,56
	sts _presets+7-1,R24
	.dbline 3848
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3850
; 	   	  
; 		  *(line2 + Audio_Offset + 5) = NO7;
	ldi R24,55
	sts _line2+5,R24
	.dbline 3851
; 	   	  *(line2 + Audio_Offset + 6) = F_SLASH;
	ldi R24,47
	sts _line2+6,R24
	.dbline 3852
; 	   	  *(line2 + Audio_Offset + 7) = NO8;
	ldi R24,56
	sts _line2+7,R24
	.dbline 3853
; 	   	  }
L1489:
	.dbline 3854
; 		if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	brne L1503
X839:
	.dbline 3854
	.dbline 3855
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3856
; 	   	  *(presets + Preset_Offset - 3) = NO7;
	ldi R24,55
	sts _presets+7-3,R24
	.dbline 3857
; 	   	  *(presets + Preset_Offset - 2) = PLUS;
	ldi R24,43
	sts _presets+7-2,R24
	.dbline 3858
; 	   	  *(presets + Preset_Offset - 1) = NO8;
	ldi R24,56
	sts _presets+7-1,R24
	.dbline 3859
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3861
; 	   	  
; 		  *(line2 + Audio_Offset + 5) = NO7;
	ldi R24,55
	sts _line2+5,R24
	.dbline 3862
; 	   	  *(line2 + Audio_Offset + 6) = PLUS;
	ldi R24,43
	sts _line2+6,R24
	.dbline 3863
; 	   	  *(line2 + Audio_Offset + 7) = NO8;
	ldi R24,56
	sts _line2+7,R24
	.dbline 3864
; 	   	  }
L1503:
	.dbline 3865
; 	}
L1423:
L1330:
L1236:
L1142:
L1037:
	.dbline -2
L1003:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e MODE5_INPUT_SOURCES _MODE5_INPUT_SOURCES fV
	.even
_MODE5_INPUT_SOURCES::
	.dbline -1
	.dbline 3870
; }
; 
; /************************************************************/
; void MODE5_INPUT_SOURCES(void)
; {
	.dbline 3872
; // if (source == SET1_AES75){
;   if ((source == SET1_AES75) || (source == SET2_AES75) || (source == SET3_AES75)){
	lds R2,_source
	mov R24,R2
	cpi R24,11
	breq L1521
X849:
	cpi R24,18
	breq L1521
X850:
	cpi R24,25
	brne L1518
X851:
L1521:
	.dbline 3872
	.dbline 3873
;  	*(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3874
; 	*(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3875
; 	*(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3876
;  	if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1524
X852:
	.dbline 3877
; 	   *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1524:
	.dbline 3878
; 	if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1527
X853:
	.dbline 3879
; 	   *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1527:
	.dbline 3880
; 	if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1530
X854:
	.dbline 3881
; 	   *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1530:
	.dbline 3883
; 	
; 	*(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3884
; 	*(line2 + Audio_Offset + 5) = NO7;
	ldi R24,55
	sts _line2+5,R24
	.dbline 3885
; 	*(line2 + Audio_Offset + 6) = NO5;
	ldi R24,53
	sts _line2+6,R24
	.dbline 3886
;  	*(line2 + Audio_Offset + 7) = OMEGA;
	ldi R24,18
	sts _line2+7,R24
	.dbline 3887
; 	}
	xjmp L1519
L1518:
	.dbline 3901
;  
; // else if ((source == SET2_AES75) || (source == SET3_AES75)){
; //    if (mode5_setup == SET2)
; //		*(line2 + Audio_Offset + 0) = NO2;
; //	else if (mode5_setup == SET3)
; //		*(line2 + Audio_Offset + 0) = NO3;
; 	
; //	*(line2 + Audio_Offset + 1) = NO7;
; //	*(line2 + Audio_Offset + 2) = NO5;
; // 	*(line2 + Audio_Offset + 3) = OMEGA;
; //	}
;  
; // else if (source == SET1_AES110){
;   else if ((source == SET1_AES110) || (source == SET2_AES110) || (source == SET3_AES110)){
	lds R2,_source
	mov R24,R2
	cpi R24,12
	breq L1540
X855:
	cpi R24,19
	breq L1540
X856:
	cpi R24,26
	brne L1537
X857:
L1540:
	.dbline 3901
	.dbline 3902
;  	*(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3903
; 	*(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3904
; 	*(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3905
; 	if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1543
X858:
	.dbline 3906
; 	   *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1543:
	.dbline 3907
; 	if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1546
X859:
	.dbline 3908
; 	   *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1546:
	.dbline 3909
; 	if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1549
X860:
	.dbline 3910
; 	   *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1549:
	.dbline 3912
; 	
; 	*(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3913
; 	*(line2 + Audio_Offset + 5) = NO1;
	ldi R24,49
	sts _line2+5,R24
	.dbline 3914
; 	*(line2 + Audio_Offset + 6) = NO1;
	sts _line2+6,R24
	.dbline 3915
; 	*(line2 + Audio_Offset + 7) = NO0;
	ldi R24,48
	sts _line2+7,R24
	.dbline 3916
; 	}
	xjmp L1538
L1537:
	.dbline 3931
;  
; // else if ((source == SET2_AES110) || (source == SET3_AES110)){
; // 	if (mode5_setup == SET2)
; //		*(line2 + Audio_Offset + 0) = NO2;
; //	else if (mode5_setup == SET3)
; //		*(line2 + Audio_Offset + 0) = NO3;
; 	
; //	*(line2 + Audio_Offset + 1) = NO1;
; //	*(line2 + Audio_Offset + 2) = NO1;
; //	*(line2 + Audio_Offset + 3) = NO0;
; //  //*(line2 + Audio_Offset + 3) = OMEGA;
; //	}
;  
;  //else if (source == SET1_ANALOG){
;  else if ((source == SET1_ANALOG) || (source == SET2_ANALOG) || (source == SET3_ANALOG)){
	lds R16,_source
	cpi R16,10
	breq L1559
X861:
	cpi R16,17
	breq L1559
X862:
	cpi R16,24
	brne L1556
X863:
L1559:
	.dbline 3931
	.dbline 3932
;  	*(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3933
; 	*(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3934
; 	*(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3935
;  	if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1562
X864:
	.dbline 3936
; 	   *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1562:
	.dbline 3937
; 	if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1565
X865:
	.dbline 3938
; 	   *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1565:
	.dbline 3939
; 	if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1568
X866:
	.dbline 3940
; 	   *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1568:
	.dbline 3942
; 	
; 	*(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3943
; 	*(line2 + Audio_Offset + 5) = chA;
	ldi R24,65
	sts _line2+5,R24
	.dbline 3944
; 	*(line2 + Audio_Offset + 6) = chL;
	ldi R24,76
	sts _line2+6,R24
	.dbline 3945
;  	*(line2 + Audio_Offset + 7) = chG;
	ldi R24,71
	sts _line2+7,R24
	.dbline 3946
; 	}
	xjmp L1557
L1556:
	.dbline 3961
; 	
; // else if ((source == SET2_ANALOG) || (source == SET3_ANALOG)){
; // 	if (mode5_setup == SET2)
; //		*(line2 + Audio_Offset + 0) = NO2;
; //	else if (mode5_setup == SET3)
; //		*(line2 + Audio_Offset + 0) = NO3;
; 	
; //	//*(line2 + Audio_Offset + 0) = chA;
; //	*(line2 + Audio_Offset + 1) = chA;
; //	*(line2 + Audio_Offset + 2) = chL;
; // 	*(line2 + Audio_Offset + 3) = chG;
; //	}
;  
;  //else if (source == SET1_SDI12){
;  else if ((source == SET1_SDI12) || (source == SET2_SDI12) || (source == SET3_SDI12)){
	lds R16,_source
	cpi R16,13
	breq L1578
X867:
	cpi R16,20
	breq L1578
X868:
	cpi R16,27
	breq X911
	xjmp L1575
X911:
X869:
L1578:
	.dbline 3961
	.dbline 3962
;  	if (HD_SD == SD){
	lds R24,_HD_SD
	cpi R24,1
	brne L1579
X870:
	.dbline 3962
	.dbline 3963
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3964
; 		  *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3965
; 	   	  *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3966
;  	   	  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1583
X871:
	.dbline 3967
; 	   	  	 *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1583:
	.dbline 3968
; 		  if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1586
X872:
	.dbline 3969
; 	   	  	 *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1586:
	.dbline 3970
; 		  if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1589
X873:
	.dbline 3971
; 	   	  	 *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1589:
	.dbline 3973
; 		  
; 		  *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3974
; 		  *(line2 + Audio_Offset + 5) = chS;
	ldi R24,83
	sts _line2+5,R24
	.dbline 3975
; 	   	  *(line2 + Audio_Offset + 6) = NO1;
	ldi R24,49
	sts _line2+6,R24
	.dbline 3976
;  	   	  *(line2 + Audio_Offset + 7) = NO2;
	ldi R24,50
	sts _line2+7,R24
	.dbline 3977
; 	   	  }
	xjmp L1576
L1579:
	.dbline 3978
; 	else if (HD_SD == HD){
	lds R2,_HD_SD
	tst R2
	breq X912
	xjmp L1576
X912:
X874:
	.dbline 3978
	.dbline 3979
; 	      *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 3980
; 		  *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 3981
; 	   	  *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 3982
;  	   	  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1600
X875:
	.dbline 3983
; 	   	  	 *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1600:
	.dbline 3984
; 		  if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1603
X876:
	.dbline 3985
; 	   	  	 *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1603:
	.dbline 3986
; 		  if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1606
X877:
	.dbline 3987
; 	   	  	 *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1606:
	.dbline 3989
; 	   	  
; 		  *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3990
; 		  *(line2 + Audio_Offset + 5) = chH;
	ldi R24,72
	sts _line2+5,R24
	.dbline 3991
; 	   	  *(line2 + Audio_Offset + 6) = NO1;
	ldi R24,49
	sts _line2+6,R24
	.dbline 3992
;  	   	  *(line2 + Audio_Offset + 7) = NO2;
	ldi R24,50
	sts _line2+7,R24
	.dbline 3993
; 	   	  }
	.dbline 3994
; 	}
	xjmp L1576
L1575:
	.dbline 4037
;  
; // else if ((source == SET2_SDI12) || (source == SET3_SDI12)){
; // 	if ((input & PRESET_MASK) == 0){
; //	   if (HD_SD == SD){
; //	   	  if (mode5_setup == SET2)
; //		  	   *(line2 + Audio_Offset + 0) = NO2;
; //		  else if (mode5_setup == SET3)
; //		  	   *(line2 + Audio_Offset + 0) = NO3;
; 	
; //		  *(line2 + Audio_Offset + 1) = chS;
; //	   	  *(line2 + Audio_Offset + 2) = chD;
; //	   	  *(line2 + Audio_Offset + 3) = SPACE;
; //	   	  }
; //	   else if (HD_SD == HD){
; //	      if (mode5_setup == SET2)
; //		  	   *(line2 + Audio_Offset + 0) = NO2;
; //		  else if (mode5_setup == SET3)
; //		  	   *(line2 + Audio_Offset + 0) = NO3;
; 	
; //		  //*(line2 + Audio_Offset + 0) = SPACE;
; //	   	  *(line2 + Audio_Offset + 1) = chH;
; //	   	  *(line2 + Audio_Offset + 2) = chD;
; //	   	  *(line2 + Audio_Offset + 3) = SPACE;
; //	   	  }
; //	}
; //	else{
; //	   if (HD_SD == SD){
; //		  *(line2 + Audio_Offset + 0) = chS;
; //	   	  *(line2 + Audio_Offset + 1) = NO1;
; //	   	  *(line2 + Audio_Offset + 2) = DASH;
; // 	   	  *(line2 + Audio_Offset + 3) = NO4;
; //	   	  }
; //	   else if (HD_SD == HD){
; //	      *(line2 + Audio_Offset + 0) = chH;
; //	   	  *(line2 + Audio_Offset + 1) = NO1;
; //	   	  *(line2 + Audio_Offset + 2) = DASH;
; // 	   	  *(line2 + Audio_Offset + 3) = NO4;
; //	   	  }
; //	   }
; //	}
;  
;  //else if (source == SET1_SDI34){
;  else if ((source == SET1_SDI34) || (source == SET2_SDI34) || (source == SET3_SDI34)){
	lds R16,_source
	cpi R16,14
	breq L1616
X878:
	cpi R16,21
	breq L1616
X879:
	cpi R16,28
	breq X913
	xjmp L1613
X913:
X880:
L1616:
	.dbline 4037
	.dbline 4038
;  	if (HD_SD == SD){
	lds R24,_HD_SD
	cpi R24,1
	brne L1617
X881:
	.dbline 4038
	.dbline 4039
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 4040
; 		  *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 4041
; 	   	  *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 4042
;  	   	  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1621
X882:
	.dbline 4043
; 	   	  	 *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1621:
	.dbline 4044
; 		  if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1624
X883:
	.dbline 4045
; 	   	  	 *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1624:
	.dbline 4046
; 		  if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1627
X884:
	.dbline 4047
; 	   	  	 *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1627:
	.dbline 4049
; 		  
; 		  *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 4050
; 		  *(line2 + Audio_Offset + 5) = chS;
	ldi R24,83
	sts _line2+5,R24
	.dbline 4051
; 	   	  *(line2 + Audio_Offset + 6) = NO3;
	ldi R24,51
	sts _line2+6,R24
	.dbline 4052
;  	   	  *(line2 + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _line2+7,R24
	.dbline 4053
; 	   	  }
	xjmp L1614
L1617:
	.dbline 4054
; 	else if (HD_SD == HD){
	lds R2,_HD_SD
	tst R2
	breq X914
	xjmp L1614
X914:
X885:
	.dbline 4054
	.dbline 4055
; 	      *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 4056
; 		  *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 4057
; 	   	  *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 4058
;  	   	  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1638
X886:
	.dbline 4059
; 	   	  	 *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1638:
	.dbline 4060
; 		  if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1641
X887:
	.dbline 4061
; 	   	  	 *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1641:
	.dbline 4062
; 		  if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1644
X888:
	.dbline 4063
; 	   	  	 *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1644:
	.dbline 4065
; 		  
; 		  *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 4066
; 		  *(line2 + Audio_Offset + 5) = chH;
	ldi R24,72
	sts _line2+5,R24
	.dbline 4067
; 	   	  *(line2 + Audio_Offset + 6) = NO3;
	ldi R24,51
	sts _line2+6,R24
	.dbline 4068
;  	   	  *(line2 + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _line2+7,R24
	.dbline 4069
; 	   	  }
	.dbline 4070
; 	}
	xjmp L1614
L1613:
	.dbline 4073
;  
; //Ali-Add Start
;  else if ((source == SET1_SDI56) || (source == SET2_SDI56) || (source == SET3_SDI56)){
	lds R16,_source
	cpi R16,15
	breq L1654
X889:
	cpi R16,22
	breq L1654
X890:
	cpi R16,29
	breq X915
	xjmp L1651
X915:
X891:
L1654:
	.dbline 4073
	.dbline 4074
;  	if (HD_SD == SD){
	lds R24,_HD_SD
	cpi R24,1
	brne L1655
X892:
	.dbline 4074
	.dbline 4075
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 4076
; 		  *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 4077
; 	   	  *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 4078
;  	   	  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1659
X893:
	.dbline 4079
; 	   	  	 *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1659:
	.dbline 4080
; 		  if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1662
X894:
	.dbline 4081
; 	   	  	 *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1662:
	.dbline 4082
; 		  if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1665
X895:
	.dbline 4083
; 	   	  	 *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1665:
	.dbline 4085
; 		  
; 		  *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 4086
; 		  *(line2 + Audio_Offset + 5) = chS;
	ldi R24,83
	sts _line2+5,R24
	.dbline 4087
; 	   	  *(line2 + Audio_Offset + 6) = NO5;
	ldi R24,53
	sts _line2+6,R24
	.dbline 4088
;  	   	  *(line2 + Audio_Offset + 7) = NO6;
	ldi R24,54
	sts _line2+7,R24
	.dbline 4089
; 	   	  }
	xjmp L1652
L1655:
	.dbline 4090
; 	else if (HD_SD == HD){
	lds R2,_HD_SD
	tst R2
	breq X916
	xjmp L1652
X916:
X896:
	.dbline 4090
	.dbline 4091
; 	      *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 4092
; 		  *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 4093
; 	   	  *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 4094
;  	   	  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1676
X897:
	.dbline 4095
; 	   	  	 *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1676:
	.dbline 4096
; 		  if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1679
X898:
	.dbline 4097
; 	   	  	 *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1679:
	.dbline 4098
; 		  if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1682
X899:
	.dbline 4099
; 	   	  	 *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1682:
	.dbline 4101
; 		  
; 		  *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 4102
; 		  *(line2 + Audio_Offset + 5) = chH;
	ldi R24,72
	sts _line2+5,R24
	.dbline 4103
; 	   	  *(line2 + Audio_Offset + 6) = NO5;
	ldi R24,53
	sts _line2+6,R24
	.dbline 4104
;  	   	  *(line2 + Audio_Offset + 7) = NO6;
	ldi R24,54
	sts _line2+7,R24
	.dbline 4105
; 	   	  }
	.dbline 4106
; 	}
	xjmp L1652
L1651:
	.dbline 4108
; 
;  else if ((source == SET1_SDI78) || (source == SET2_SDI78) || (source == SET3_SDI78)){
	lds R16,_source
	cpi R16,16
	breq L1692
X900:
	cpi R16,23
	breq L1692
X901:
	cpi R16,30
	breq X917
	xjmp L1689
X917:
X902:
L1692:
	.dbline 4108
	.dbline 4109
;  	if (HD_SD == SD){
	lds R24,_HD_SD
	cpi R24,1
	brne L1693
X903:
	.dbline 4109
	.dbline 4110
; 	   	  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 4111
; 		  *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 4112
; 	   	  *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 4113
;  	   	  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1697
X904:
	.dbline 4114
; 	   	  	 *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1697:
	.dbline 4115
; 		  if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1700
X905:
	.dbline 4116
; 	   	  	 *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1700:
	.dbline 4117
; 		  if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1703
X906:
	.dbline 4118
; 	   	  	 *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1703:
	.dbline 4120
; 		  
; 		  *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 4121
; 		  *(line2 + Audio_Offset + 5) = chS;
	ldi R24,83
	sts _line2+5,R24
	.dbline 4122
; 	   	  *(line2 + Audio_Offset + 6) = NO7;
	ldi R24,55
	sts _line2+6,R24
	.dbline 4123
;  	   	  *(line2 + Audio_Offset + 7) = NO8;
	ldi R24,56
	sts _line2+7,R24
	.dbline 4124
; 	   	  }
	xjmp L1694
L1693:
	.dbline 4125
; 	else if (HD_SD == HD){
	lds R2,_HD_SD
	tst R2
	brne L1710
X907:
	.dbline 4125
	.dbline 4126
; 	      *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 4127
; 		  *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 4128
; 	   	  *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 4129
;  	   	  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1714
X908:
	.dbline 4130
; 	   	  	 *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1714:
	.dbline 4131
; 		  if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1717
X909:
	.dbline 4132
; 	   	  	 *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1717:
	.dbline 4133
; 		  if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1720
X910:
	.dbline 4134
; 	   	  	 *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1720:
	.dbline 4136
; 		  
; 		  *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 4137
; 		  *(line2 + Audio_Offset + 5) = chH;
	ldi R24,72
	sts _line2+5,R24
	.dbline 4138
; 	   	  *(line2 + Audio_Offset + 6) = NO7;
	ldi R24,55
	sts _line2+6,R24
	.dbline 4139
;  	   	  *(line2 + Audio_Offset + 7) = NO8;
	ldi R24,56
	sts _line2+7,R24
	.dbline 4140
; 	   	  }
L1710:
L1694:
	.dbline 4141
; 	}
L1689:
L1652:
L1614:
L1576:
L1557:
L1538:
L1519:
	.dbline -2
L1517:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e MODE5_AUDIO_SOURCE _MODE5_AUDIO_SOURCE fV
;           temp -> R20
;  audio_source2 -> R22
	.even
_MODE5_AUDIO_SOURCE::
	st -y,R20
	st -y,R22
	mov R22,R16
	.dbline -1
	.dbline 4186
; //Ali-Add End
; // else if ((source == SET2_SDI34) || (source == SET3_SDI34)){
; // 	if ((input & PRESET_MASK) == 0){
; //	   if (HD_SD == SD){
; //	   	  if (mode5_setup == SET2)
; //		  	   *(line2 + Audio_Offset + 0) = NO2;
; //		  else if (mode5_setup == SET3)
; //		  	   *(line2 + Audio_Offset + 0) = NO3;
; 	
; //		  //*(line2 + Audio_Offset + 0) = SPACE;
; //	   	  *(line2 + Audio_Offset + 1) = chS;
; //	   	  *(line2 + Audio_Offset + 2) = chD;
; // 	   	  *(line2 + Audio_Offset + 3) = SPACE;
; //	   	  }
; //	   else if (HD_SD == HD){
; //	      if (mode5_setup == SET2)
; //		  	   *(line2 + Audio_Offset + 0) = NO2;
; //		  else if (mode5_setup == SET3)
; //		  	   *(line2 + Audio_Offset + 0) = NO3;
; 	
; //		  //*(line2 + Audio_Offset + 0) = SPACE;
; //	   	  *(line2 + Audio_Offset + 1) = chH;
; //	   	  *(line2 + Audio_Offset + 2) = chD;
; //	   	  *(line2 + Audio_Offset + 3) = SPACE;
; //	   	  }
; //	   }
; //	else{
; //	   if (HD_SD == SD){
; //	   	  *(line2 + Audio_Offset + 0) = chS;
; //	   	  *(line2 + Audio_Offset + 1) = NO5;
; //	   	  *(line2 + Audio_Offset + 2) = DASH;
; //	   	  *(line2 + Audio_Offset + 3) = NO8;
; //	   	  }
; //	   else if (HD_SD == HD){
; //	   	  *(line2 + Audio_Offset + 0) = chH;
; //	   	  *(line2 + Audio_Offset + 1) = NO5;
; //	   	  *(line2 + Audio_Offset + 2) = DASH;
; //	   	  *(line2 + Audio_Offset + 3) = NO8;
; //	   	  }
; //	   }
; //	}
; }
; /*************************************************************/
; void MODE5_AUDIO_SOURCE(unsigned char audio_source2)
; {
	.dbline 4210
;  unsigned char temp;
;  
;  //switch(audio_source2){
; /*	   	case ASSIGNS:
; 		 	  *(line2 + Audio_Offset) = chA;
; 			  *(line2 + Audio_Offset + 2) = SPACE;
; 			  input = preset_tally | SOURCE_CHANGE(assigns_input_source); // the input source has changed use analog information
; 			  
; 			  temp = input;
; 			  temp &= ~0xA9;
; 			  
; 			  if (temp == 0x02)
; 			  	 input_number = NO1;
; 			  else if (temp == 0x04)
; 			  	 input_number = NO2;
; 			  else if (temp == 0x10)
; 			  	 input_number = NO3;
; 			  else if (temp == 0x40)
; 			  	 input_number = NO4;
; 			  
; 			  PROCESS_ASSIGNS_OUTPUT();
; 			  break;*/
; 		
; 		input = preset_tally | MODE5_SOURCE_CHANGE(mode5_input_source); // the input source has changed use analog information
	lds R16,_mode5_input_source
	xcall _MODE5_SOURCE_CHANGE
	lds R2,_preset_tally
	or R2,R16
	sts _input,R2
	.dbline 4215
; 		//input = MODE5_SOURCE_CHANGE(mode5_input_source); // the input source has changed use analog information
; 			  
; 		
; 		//case ANALOG:
; 		if ((audio_source2 == SET1_ANALOG) || (audio_source2 == SET2_ANALOG) || (audio_source2 == SET3_ANALOG)){
	cpi R22,10
	breq L1731
X918:
	cpi R22,17
	breq L1731
X919:
	cpi R22,24
	breq X1008
	xjmp L1728
X1008:
X920:
L1731:
	.dbline 4215
	.dbline 4232
; 		  	 //if (mode5_setup == SET1)
; 			 //	 	*(line2 + Audio_Offset + 0) = NO1;
; 			 //else if (mode5_setup == SET2)
; 			 //	 	*(line2 + Audio_Offset + 0) = NO2;
; 			 //else if (mode5_setup == SET3)
; 			 //	 	*(line2 + Audio_Offset + 0) = NO3;
; 			 
; 			 //*(line2 + Audio_Offset + 1) = SPACE;
; 			 //*(line2 + Audio_Offset + 2) = chA;
; 		  	 //*(line2 + Audio_Offset + 3) = chn;
; 		  	 //*(line2 + Audio_Offset + 4) = cha;
; 		  	 //*(line2 + Audio_Offset + 5) = chl;
; 		  	 //*(line2 + Audio_Offset + 6) = cho;
; 		  	 //*(line2 + Audio_Offset + 7) = chg;
; 		  	 //*(line2 + Audio_Offset + 7) = SPACE;
; 			 
; 			 *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 4233
; 			 *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 4234
; 			 *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 4235
;  			 if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1734
X921:
	.dbline 4236
; 	   		 	*(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1734:
	.dbline 4237
; 			 if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1737
X922:
	.dbline 4238
; 	   		 	*(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1737:
	.dbline 4239
; 			 if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1740
X923:
	.dbline 4240
; 	   		 	*(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1740:
	.dbline 4242
; 	
; 			 *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 4243
; 			 *(line2 + Audio_Offset + 5) = chA;
	ldi R24,65
	sts _line2+5,R24
	.dbline 4244
; 			 *(line2 + Audio_Offset + 6) = chN;
	ldi R24,78
	sts _line2+6,R24
	.dbline 4245
;  			 *(line2 + Audio_Offset + 7) = chL;
	ldi R24,76
	sts _line2+7,R24
	.dbline 4251
; 	
; 			 		  	  
; //			  if ((mode != MODE3) && (mode != MODE4))
; //			  	 input = preset_tally | SOURCE_CHANGE(analog_input_source); // the input source has changed use aes75 information
; 			  
; 			  temp = input;
	lds R20,_input
	.dbline 4252
; 			  temp &= ~0xA9;
	andi R20,86
	.dbline 4254
; 			  
; 			  if (temp == 0x02)
	cpi R20,2
	brne L1747
X924:
	.dbline 4255
; 			  	input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	xjmp L1729
L1747:
	.dbline 4256
; 			  else if (temp == 0x04)
	cpi R20,4
	brne L1749
X925:
	.dbline 4257
; 			   	input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	xjmp L1729
L1749:
	.dbline 4258
; 			  else if (temp == 0x10)
	cpi R20,16
	brne L1751
X926:
	.dbline 4259
; 			   	input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	xjmp L1729
L1751:
	.dbline 4260
; 			  else if (temp == 0x40)
	cpi R20,64
	breq X1009
	xjmp L1729
X1009:
X927:
	.dbline 4261
; 			   	input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 4262
; 			  }
	xjmp L1729
L1728:
	.dbline 4266
; 			  //break;
; 					  
; 		//case AES75:
; 		else if ((audio_source2 == SET1_AES75) || (audio_source2 == SET2_AES75) || (audio_source2 == SET3_AES75)){
	cpi R22,11
	breq L1758
X928:
	cpi R22,18
	breq L1758
X929:
	cpi R22,25
	breq X1010
	xjmp L1755
X1010:
X930:
L1758:
	.dbline 4266
	.dbline 4279
; 			  //if (mode5_setup == SET1)
; 			  //	 	*(line2 + Audio_Offset + 0) = NO1;
; 			  //else if (mode5_setup == SET2)
; 			  //	 	*(line2 + Audio_Offset + 0) = NO2;
; 			  //else if (mode5_setup == SET3)
; 			  //	 	*(line2 + Audio_Offset + 0) = NO3;
; 			  	 
; 			  //*(line2 + Audio_Offset + 1) = NO7;
; 			  //*(line2 + Audio_Offset + 2) = NO5;
; 			  //*(line2 + Audio_Offset + 3) = OMEGA;
; 			  //*(line2 + Audio_Offset + 3) = SPACE;
; 			  
; 			  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 4280
; 			  *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 4281
; 			  *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 4282
;  			  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1761
X931:
	.dbline 4283
; 	   		  	 *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1761:
	.dbline 4284
; 			  if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1764
X932:
	.dbline 4285
; 	   		  	 *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1764:
	.dbline 4286
; 			  if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1767
X933:
	.dbline 4287
; 	   		  	 *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1767:
	.dbline 4289
; 	
; 			  *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 4290
; 			  *(line2 + Audio_Offset + 5) = NO7;
	ldi R24,55
	sts _line2+5,R24
	.dbline 4291
; 			  *(line2 + Audio_Offset + 6) = NO5;
	ldi R24,53
	sts _line2+6,R24
	.dbline 4292
;  			  *(line2 + Audio_Offset + 7) = OMEGA;
	ldi R24,18
	sts _line2+7,R24
	.dbline 4317
; 	
; 			  
; 			  //if (mode5_setup == SET1){
; 			  //	 *(line2 + Audio_Offset + 0) = NO7;
; 			  //	 *(line2 + Audio_Offset + 1) = NO5;
; 			  //	 *(line2 + Audio_Offset + 2) = OMEGA;
; 			  //	 *(line2 + Audio_Offset + 3) = SPACE;
; 			  //	 *(line2 + Audio_Offset + 4) = chL;
; 			  //	 *(line2 + Audio_Offset + 5) = F_SLASH;
; 			  //	 *(line2 + Audio_Offset + 6) = chR;
; 			  //	 *(line2 + Audio_Offset + 7) = SPACE;
; 			  //	 }
; 			  
; 			   
; 			  //else{
; 			  //	 *(line2 + Audio_Offset + 4) = chL;
; 			  //	 *(line2 + Audio_Offset + 5) = cho;
; 			  //	 *(line2 + Audio_Offset + 6) = chR;
; 			  //	 *(line2 + Audio_Offset + 7) = cho;
; 			//	 }
; 			  
; //			  if ((mode != MODE3) && (mode != MODE4))
; //			  	 input = preset_tally | SOURCE_CHANGE(aes75_input_source); // the input source has changed use aes75 information
; 			  
; 			  temp = input;
	lds R20,_input
	.dbline 4318
; 			  temp &= ~0xA9;
	andi R20,86
	.dbline 4320
; 			  
; 			  if (temp == 0x02)
	cpi R20,2
	brne L1774
X934:
	.dbline 4321
; 			  	 input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	xjmp L1756
L1774:
	.dbline 4322
; 			  else if (temp == 0x04)
	cpi R20,4
	brne L1776
X935:
	.dbline 4323
; 			  	 input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	xjmp L1756
L1776:
	.dbline 4324
; 			  else if (temp == 0x10)
	cpi R20,16
	brne L1778
X936:
	.dbline 4325
; 			  	 input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	xjmp L1756
L1778:
	.dbline 4326
; 			  else if (temp == 0x40)
	cpi R20,64
	breq X1011
	xjmp L1756
X1011:
X937:
	.dbline 4327
; 			  	 input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 4330
; 			  
; 			  //break;
; 			  }
	xjmp L1756
L1755:
	.dbline 4333
; 			  
; 		//case AES110:
; 		else if ((audio_source2 == SET1_AES110) || (audio_source2 == SET2_AES110) || (audio_source2 == SET3_AES110)){
	cpi R22,12
	breq L1785
X938:
	cpi R22,19
	breq L1785
X939:
	cpi R22,26
	breq X1012
	xjmp L1782
X1012:
X940:
L1785:
	.dbline 4333
	.dbline 4346
; 		 	  //if (mode5_setup == SET1)
; 			//	 	*(line2 + Audio_Offset + 0) = NO1;
; 			 // 	 else if (mode5_setup == SET2)
; 			//	 	*(line2 + Audio_Offset + 0) = NO2;
; 			 // 	 else if (mode5_setup == SET3)
; 			//	 	*(line2 + Audio_Offset + 0) = NO3;
; 			  
; 			  //*(line2 + Audio_Offset + 1) = NO1;
; 			  //*(line2 + Audio_Offset + 2) = NO1;
; 			  //*(line2 + Audio_Offset + 3) = NO0;
; 			  //*(line2 + Audio_Offset + 3) = OMEGA;
; 			  
; 			  *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 4347
; 			  *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 4348
; 			  *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 4349
;  			  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1788
X941:
	.dbline 4350
; 	   		  	 *(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
L1788:
	.dbline 4351
; 			  if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1791
X942:
	.dbline 4352
; 	   		  	 *(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
L1791:
	.dbline 4353
; 			  if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1794
X943:
	.dbline 4354
; 	   		  	 *(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1794:
	.dbline 4356
; 	
; 			  *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 4357
; 			  *(line2 + Audio_Offset + 5) = NO1;
	ldi R24,49
	sts _line2+5,R24
	.dbline 4358
; 			  *(line2 + Audio_Offset + 6) = NO1;
	sts _line2+6,R24
	.dbline 4359
;  			  *(line2 + Audio_Offset + 7) = NO0;
	ldi R24,48
	sts _line2+7,R24
	.dbline 4377
; 	
; 			  
; 			  //if (mode5_setup == SET1){
; 			  //	 *(line2 + Audio_Offset + 4) = SPACE;
; 			  //	 *(line2 + Audio_Offset + 5) = chL;
; 			  //	 *(line2 + Audio_Offset + 6) = F_SLASH;
; 			  //	 *(line2 + Audio_Offset + 7) = chR;
; 			  //	 }
; 			  			   
; 			  //else{
; 			  //	 *(line2 + Audio_Offset + 4) = chL;
; 			  //	 *(line2 + Audio_Offset + 5) = cho;
; 			  //	 *(line2 + Audio_Offset + 6) = chR;
; 			  //	 *(line2 + Audio_Offset + 7) = cho;
; 			//	 }
; 			  
; 			  
; 			  temp = input;
	lds R20,_input
	.dbline 4378
; 			  temp &= ~0xA9;
	andi R20,86
	.dbline 4380
; 			  
; 			  if (temp == 0x02)
	cpi R20,2
	brne L1801
X944:
	.dbline 4381
; 			  	 input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	xjmp L1783
L1801:
	.dbline 4382
; 			  else if (temp == 0x04)
	cpi R20,4
	brne L1803
X945:
	.dbline 4383
; 			  	 input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	xjmp L1783
L1803:
	.dbline 4384
; 			  else if (temp == 0x10)
	cpi R20,16
	brne L1805
X946:
	.dbline 4385
; 			  	 input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	xjmp L1783
L1805:
	.dbline 4386
; 			  else if (temp == 0x40)
	cpi R20,64
	breq X1013
	xjmp L1783
X1013:
X947:
	.dbline 4387
; 			  	 input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 4390
; 			  
; 			  //break;
; 			  }
	xjmp L1783
L1782:
	.dbline 4393
; 		
; 		//case SDI12:
; 		else if ((audio_source2 == SET1_SDI12) || (audio_source2 == SET2_SDI12) || (audio_source2 == SET3_SDI12)){
	cpi R22,13
	breq L1812
X948:
	cpi R22,20
	breq L1812
X949:
	cpi R22,27
	breq X1014
	xjmp L1809
X1014:
X950:
L1812:
	.dbline 4393
	.dbline 4394
; 			  if (HD_SD == SD){
	lds R24,_HD_SD
	cpi R24,1
	brne L1813
X951:
	.dbline 4394
	.dbline 4395
; 			  	 *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 4396
; 			  	 *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 4397
; 			  	 *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 4398
; 			  	 if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1817
X952:
	.dbline 4399
; 				 	*(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
	xjmp L1818
L1817:
	.dbline 4400
; 			  	 else if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1820
X953:
	.dbline 4401
; 				 	*(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
	xjmp L1821
L1820:
	.dbline 4402
; 			  	 else if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1823
X954:
	.dbline 4403
; 				 	*(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1823:
L1821:
L1818:
	.dbline 4404
; 				 *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 4405
; 			  	 *(line2 + Audio_Offset + 5) = chS;
	ldi R24,83
	sts _line2+5,R24
	.dbline 4406
; 			  	 *(line2 + Audio_Offset + 6) = NO1;
	ldi R24,49
	sts _line2+6,R24
	.dbline 4407
; 			  	 *(line2 + Audio_Offset + 7) = NO2;
	ldi R24,50
	sts _line2+7,R24
	.dbline 4408
; 			  	 }
	xjmp L1814
L1813:
	.dbline 4409
; 			  else if (HD_SD == HD){
	lds R2,_HD_SD
	tst R2
	brne L1830
X955:
	.dbline 4409
	.dbline 4410
; 			     *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 4411
; 			  	 *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 4412
; 			  	 *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 4413
; 			  	 if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1834
X956:
	.dbline 4414
; 				 	*(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
	xjmp L1835
L1834:
	.dbline 4415
; 			  	 else if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1837
X957:
	.dbline 4416
; 				 	*(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
	xjmp L1838
L1837:
	.dbline 4417
; 			  	 else if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1840
X958:
	.dbline 4418
; 				 	*(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1840:
L1838:
L1835:
	.dbline 4420
; 			  	 
; 				 *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 4421
; 			  	 *(line2 + Audio_Offset + 5) = chH;
	ldi R24,72
	sts _line2+5,R24
	.dbline 4422
; 			  	 *(line2 + Audio_Offset + 6) = NO1;
	ldi R24,49
	sts _line2+6,R24
	.dbline 4423
; 			  	 *(line2 + Audio_Offset + 7) = NO2;
	ldi R24,50
	sts _line2+7,R24
	.dbline 4424
; 				 }
L1830:
L1814:
	.dbline 4432
; 			  
; //			  if ((mode != MODE3) && (mode != MODE4)){
; //			  	 input = preset_tally | SOURCE_CHANGE(sdi12_input_source); // the input source has changed use sdi12 information
; //				 }
; 			  
; 			  //if (mode == MODE2){
; 			  //if (mode5_setup == SET1){
; 			  	 s_input_number = input_number;
	lds R2,_input_number
	sts _s_input_number,R2
	.dbline 4439
; 				 //if (input_number == NO3)
; 				 //	s_input_number = NO1;
; 				 //if (input_number == NO4)
; 				 //	s_input_number = NO2;
; 				//}
; 				
; 			  temp = input;
	lds R20,_input
	.dbline 4440
; 			  temp &= ~0xA9;
	andi R20,86
	.dbline 4442
; 			  
; 			  if (temp == 0x02)
	cpi R20,2
	brne L1847
X959:
	.dbline 4443
; 			   	input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	xjmp L1810
L1847:
	.dbline 4444
; 			  else if (temp == 0x04)
	cpi R20,4
	brne L1849
X960:
	.dbline 4445
; 			   	input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	xjmp L1810
L1849:
	.dbline 4446
; 			  else if (temp == 0x10)
	cpi R20,16
	brne L1851
X961:
	.dbline 4447
; 			    input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	xjmp L1810
L1851:
	.dbline 4448
; 			  else if (temp == 0x40)
	cpi R20,64
	breq X1015
	xjmp L1810
X1015:
X962:
	.dbline 4449
; 			    input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 4452
; 			      
; 			  //break;
; 			  }
	xjmp L1810
L1809:
	.dbline 4455
; 			  
; 		//default:	//SDI34
; 		else if ((audio_source2 == SET1_SDI34) || (audio_source2 == SET2_SDI34) || (audio_source2 == SET3_SDI34)){
	cpi R22,14
	breq L1858
X963:
	cpi R22,21
	breq L1858
X964:
	cpi R22,28
	breq X1016
	xjmp L1855
X1016:
X965:
L1858:
	.dbline 4455
	.dbline 4456
; 			  if (HD_SD == SD){
	lds R24,_HD_SD
	cpi R24,1
	brne L1859
X966:
	.dbline 4456
	.dbline 4457
; 			  	 *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 4458
; 			  	 *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 4459
; 			  	 *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 4460
; 			  	 if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1863
X967:
	.dbline 4461
; 				 	*(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
	xjmp L1864
L1863:
	.dbline 4462
; 			  	 else if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1866
X968:
	.dbline 4463
; 				 	*(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
	xjmp L1867
L1866:
	.dbline 4464
; 			  	 else if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1869
X969:
	.dbline 4465
; 				 	*(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1869:
L1867:
L1864:
	.dbline 4467
; 			  	 
; 			  	 *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 4468
; 				 *(line2 + Audio_Offset + 5) = chS;
	ldi R24,83
	sts _line2+5,R24
	.dbline 4469
; 			  	 *(line2 + Audio_Offset + 6) = NO3;
	ldi R24,51
	sts _line2+6,R24
	.dbline 4470
; 			  	 *(line2 + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _line2+7,R24
	.dbline 4471
; 				 }
	xjmp L1860
L1859:
	.dbline 4472
; 			  else if (HD_SD == HD){
	lds R2,_HD_SD
	tst R2
	brne L1876
X970:
	.dbline 4472
	.dbline 4473
; 			  	 *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 4474
; 			  	 *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 4475
; 			  	 *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 4476
; 			  	 if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1880
X971:
	.dbline 4477
; 				 	*(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
	xjmp L1881
L1880:
	.dbline 4478
; 			  	 else if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1883
X972:
	.dbline 4479
; 				 	*(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
	xjmp L1884
L1883:
	.dbline 4480
; 			  	 else if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1886
X973:
	.dbline 4481
; 				 	*(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1886:
L1884:
L1881:
	.dbline 4483
; 			  	 
; 			  	 *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 4484
; 				 *(line2 + Audio_Offset + 5) = chH;
	ldi R24,72
	sts _line2+5,R24
	.dbline 4485
; 			  	 *(line2 + Audio_Offset + 6) = NO3;
	ldi R24,51
	sts _line2+6,R24
	.dbline 4486
; 			  	 *(line2 + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _line2+7,R24
	.dbline 4487
; 				 }
L1876:
L1860:
	.dbline 4495
; 			  
; //			  if ((mode != MODE3) && (mode != MODE4)){
; //			  	 input = preset_tally | SOURCE_CHANGE(sdi34_input_source); // the input source has changed use sdi34 information
; //				 }
;  			  
; 			  //if (mode == MODE2){
; 			  //if (mode5_setup == SET1){
; 			  	 s_input_number = input_number;
	lds R2,_input_number
	sts _s_input_number,R2
	.dbline 4502
; 			//	 if (input_number == NO3)
; 			//	 	s_input_number = NO1;
; 			//	 if (input_number == NO4)
; 			//	 	s_input_number = NO2;
; 			//	}
; 				
; 			  temp = input;
	lds R20,_input
	.dbline 4503
; 			  temp &= ~0xA9;
	andi R20,86
	.dbline 4505
; 			  
; 			  if (temp == 0x02)
	cpi R20,2
	brne L1893
X974:
	.dbline 4506
; 			  	input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	xjmp L1856
L1893:
	.dbline 4507
; 			  else if (temp == 0x04)
	cpi R20,4
	brne L1895
X975:
	.dbline 4508
; 			   	input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	xjmp L1856
L1895:
	.dbline 4509
; 			  else if (temp == 0x10)
	cpi R20,16
	brne L1897
X976:
	.dbline 4510
; 			   	input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	xjmp L1856
L1897:
	.dbline 4511
; 			  else if (temp == 0x40)
	cpi R20,64
	breq X1017
	xjmp L1856
X1017:
X977:
	.dbline 4512
; 			   	input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 4514
; 			     
; 			  }
	xjmp L1856
L1855:
	.dbline 4516
; //Ali-Add Start
; 		else if ((audio_source2 == SET1_SDI56) || (audio_source2 == SET2_SDI56) || (audio_source2 == SET3_SDI56)){
	cpi R22,15
	breq L1904
X978:
	cpi R22,22
	breq L1904
X979:
	cpi R22,29
	breq X1018
	xjmp L1901
X1018:
X980:
L1904:
	.dbline 4516
	.dbline 4517
; 			  if (HD_SD == SD){
	lds R24,_HD_SD
	cpi R24,1
	brne L1905
X981:
	.dbline 4517
	.dbline 4518
; 			  	 *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 4519
; 			  	 *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 4520
; 			  	 *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 4521
; 			  	 if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1909
X982:
	.dbline 4522
; 				 	*(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
	xjmp L1910
L1909:
	.dbline 4523
; 			  	 else if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1912
X983:
	.dbline 4524
; 				 	*(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
	xjmp L1913
L1912:
	.dbline 4525
; 			  	 else if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1915
X984:
	.dbline 4526
; 				 	*(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1915:
L1913:
L1910:
	.dbline 4527
; 				 *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 4528
; 			  	 *(line2 + Audio_Offset + 5) = chS;
	ldi R24,83
	sts _line2+5,R24
	.dbline 4529
; 			  	 *(line2 + Audio_Offset + 6) = NO5;
	ldi R24,53
	sts _line2+6,R24
	.dbline 4530
; 			  	 *(line2 + Audio_Offset + 7) = NO6;
	ldi R24,54
	sts _line2+7,R24
	.dbline 4531
; 			  	 }
	xjmp L1906
L1905:
	.dbline 4532
; 			  else if (HD_SD == HD){
	lds R2,_HD_SD
	tst R2
	brne L1922
X985:
	.dbline 4532
	.dbline 4533
; 			     *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 4534
; 			  	 *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 4535
; 			  	 *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 4536
; 			  	 if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1926
X986:
	.dbline 4537
; 				 	*(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
	xjmp L1927
L1926:
	.dbline 4538
; 			  	 else if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1929
X987:
	.dbline 4539
; 				 	*(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
	xjmp L1930
L1929:
	.dbline 4540
; 			  	 else if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1932
X988:
	.dbline 4541
; 				 	*(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1932:
L1930:
L1927:
	.dbline 4543
; 			  	 
; 				 *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 4544
; 			  	 *(line2 + Audio_Offset + 5) = chH;
	ldi R24,72
	sts _line2+5,R24
	.dbline 4545
; 			  	 *(line2 + Audio_Offset + 6) = NO5;
	ldi R24,53
	sts _line2+6,R24
	.dbline 4546
; 			  	 *(line2 + Audio_Offset + 7) = NO6;
	ldi R24,54
	sts _line2+7,R24
	.dbline 4547
; 				 }
L1922:
L1906:
	.dbline 4549
; 			  
; 			  	 s_input_number = input_number;
	lds R2,_input_number
	sts _s_input_number,R2
	.dbline 4551
; 				
; 			  temp = input;
	lds R20,_input
	.dbline 4552
; 			  temp &= ~0xA9;
	andi R20,86
	.dbline 4554
; 			  
; 			  if (temp == 0x02)
	cpi R20,2
	brne L1939
X989:
	.dbline 4555
; 			   	input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	xjmp L1902
L1939:
	.dbline 4556
; 			  else if (temp == 0x04)
	cpi R20,4
	brne L1941
X990:
	.dbline 4557
; 			   	input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	xjmp L1902
L1941:
	.dbline 4558
; 			  else if (temp == 0x10)
	cpi R20,16
	brne L1943
X991:
	.dbline 4559
; 			    input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	xjmp L1902
L1943:
	.dbline 4560
; 			  else if (temp == 0x40)
	cpi R20,64
	breq X1019
	xjmp L1902
X1019:
X992:
	.dbline 4561
; 			    input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 4562
; 			  }
	xjmp L1902
L1901:
	.dbline 4564
; 			  
; 		else if ((audio_source2 == SET1_SDI78) || (audio_source2 == SET2_SDI78) || (audio_source2 == SET3_SDI78)){
	cpi R22,16
	breq L1950
X993:
	cpi R22,23
	breq L1950
X994:
	cpi R22,30
	breq X1020
	xjmp L1947
X1020:
X995:
L1950:
	.dbline 4564
	.dbline 4565
; 			  if (HD_SD == SD){
	lds R24,_HD_SD
	cpi R24,1
	brne L1951
X996:
	.dbline 4565
	.dbline 4566
; 			  	 *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 4567
; 			  	 *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 4568
; 			  	 *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 4569
; 			  	 if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1955
X997:
	.dbline 4570
; 				 	*(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
	xjmp L1956
L1955:
	.dbline 4571
; 			  	 else if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1958
X998:
	.dbline 4572
; 				 	*(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
	xjmp L1959
L1958:
	.dbline 4573
; 			  	 else if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1961
X999:
	.dbline 4574
; 				 	*(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1961:
L1959:
L1956:
	.dbline 4575
; 				 *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 4576
; 			  	 *(line2 + Audio_Offset + 5) = chS;
	ldi R24,83
	sts _line2+5,R24
	.dbline 4577
; 			  	 *(line2 + Audio_Offset + 6) = NO7;
	ldi R24,55
	sts _line2+6,R24
	.dbline 4578
; 			  	 *(line2 + Audio_Offset + 7) = NO8;
	ldi R24,56
	sts _line2+7,R24
	.dbline 4579
; 			  	 }
	xjmp L1952
L1951:
	.dbline 4580
; 			  else if (HD_SD == HD){
	lds R2,_HD_SD
	tst R2
	brne L1968
X1000:
	.dbline 4580
	.dbline 4581
; 			     *(line2 + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _line2,R24
	.dbline 4582
; 			  	 *(line2 + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _line2+1,R24
	.dbline 4583
; 			  	 *(line2 + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _line2+2,R24
	.dbline 4584
; 			  	 if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1972
X1001:
	.dbline 4585
; 				 	*(line2 + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _line2+3,R24
	xjmp L1973
L1972:
	.dbline 4586
; 			  	 else if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1975
X1002:
	.dbline 4587
; 				 	*(line2 + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _line2+3,R24
	xjmp L1976
L1975:
	.dbline 4588
; 			  	 else if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1978
X1003:
	.dbline 4589
; 				 	*(line2 + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _line2+3,R24
L1978:
L1976:
L1973:
	.dbline 4591
; 			  	 
; 				 *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 4592
; 			  	 *(line2 + Audio_Offset + 5) = chH;
	ldi R24,72
	sts _line2+5,R24
	.dbline 4593
; 			  	 *(line2 + Audio_Offset + 6) = NO7;
	ldi R24,55
	sts _line2+6,R24
	.dbline 4594
; 			  	 *(line2 + Audio_Offset + 7) = NO8;
	ldi R24,56
	sts _line2+7,R24
	.dbline 4595
; 				 }
L1968:
L1952:
	.dbline 4597
; 			  
; 			  	 s_input_number = input_number;
	lds R2,_input_number
	sts _s_input_number,R2
	.dbline 4599
; 				
; 			  temp = input;
	lds R20,_input
	.dbline 4600
; 			  temp &= ~0xA9;
	andi R20,86
	.dbline 4602
; 			  
; 			  if (temp == 0x02)
	cpi R20,2
	brne L1985
X1004:
	.dbline 4603
; 			   	input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	xjmp L1986
L1985:
	.dbline 4604
; 			  else if (temp == 0x04)
	cpi R20,4
	brne L1987
X1005:
	.dbline 4605
; 			   	input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	xjmp L1988
L1987:
	.dbline 4606
; 			  else if (temp == 0x10)
	cpi R20,16
	brne L1989
X1006:
	.dbline 4607
; 			    input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	xjmp L1990
L1989:
	.dbline 4608
; 			  else if (temp == 0x40)
	cpi R20,64
	brne L1991
X1007:
	.dbline 4609
; 			    input_number = NO4;
	ldi R24,52
	sts _input_number,R24
L1991:
L1990:
L1988:
L1986:
	.dbline 4610
; 			  }
L1947:
L1902:
L1856:
L1810:
L1783:
L1756:
L1729:
	.dbline -2
L1727:
	.dbline 0 ; func end
	ld R22,y+
	ld R20,y+
	ret
	.dbsym r temp 20 c
	.dbsym r audio_source2 22 c
	.dbend
	.dbfunc e SAVE_MODE5_SOURCE _SAVE_MODE5_SOURCE fc
;   input_source -> R20
;           data -> R16
	.even
_SAVE_MODE5_SOURCE::
	st -y,R20
	.dbline -1
	.dbline 4616
; //Ali-Add End
; 		//}
; }
; /**************************************************************/
; unsigned char SAVE_MODE5_SOURCE(unsigned char data)
; {
	.dbline 4619
;  unsigned char input_source;
;  
;  if ((data & 0x40) != 0)
	sbrs R16,6
	rjmp L1994
X1021:
	.dbline 4620
; 	input_source = 4;	 // turn on input 4
	ldi R20,4
	xjmp L1995
L1994:
	.dbline 4621
;  else if ((data & 0x10) != 0)
	sbrs R16,4
	rjmp L1996
X1022:
	.dbline 4622
; 	input_source = 3;	 // turn on input 3
	ldi R20,3
	xjmp L1997
L1996:
	.dbline 4623
;  else if ((data & 0x04) != 0)
	sbrs R16,2
	rjmp L1998
X1023:
	.dbline 4624
; 	input_source = 2;	 // turn on input 2
	ldi R20,2
	xjmp L1999
L1998:
	.dbline 4625
;  else if ((data & 0x02) != 0)
	sbrs R16,1
	rjmp L2000
X1024:
	.dbline 4626
; 	input_source = 1;	 // turn on input 1
	ldi R20,1
L2000:
L1999:
L1997:
L1995:
	.dbline 4628
; 	
; return input_source;
	mov R16,R20
	.dbline -2
L1993:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r input_source 20 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e MODE5_SOURCE_CHANGE _MODE5_SOURCE_CHANGE fc
;           data -> R20
;   input_source -> R16
	.even
_MODE5_SOURCE_CHANGE::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 4632
; }
; /**************************************************************/
; unsigned char MODE5_SOURCE_CHANGE(unsigned char input_source)
; {
	.dbline 4635
;  unsigned char data;
;  
;  	switch(input_source){
	mov R20,R16
	clr R21
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	breq L2006
X1025:
	cpi R20,2
	ldi R30,0
	cpc R21,R30
	breq L2007
X1026:
	cpi R20,3
	ldi R30,0
	cpc R21,R30
	breq L2008
X1027:
	xjmp L2003
L2006:
	.dbline 4637
; 		case 1:
; 			 data = 0x02;
	ldi R20,2
	.dbline 4638
; 			 break;
	xjmp L2004
L2007:
	.dbline 4640
; 		case 2:
; 			 data = 0x04;
	ldi R20,4
	.dbline 4641
; 			 break;
	xjmp L2004
L2008:
	.dbline 4643
; 		case 3:
; 			 data = 0x10;
	ldi R20,16
	.dbline 4644
; 			 break;
	xjmp L2004
L2003:
	.dbline 4646
; 		default:
; 			 data = 0x40;
	ldi R20,64
	.dbline 4647
; 			 }
L2004:
	.dbline 4648
;  return data;
	mov R16,R20
	.dbline -2
L2002:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r data 20 c
	.dbsym r input_source 16 c
	.dbend
; }
