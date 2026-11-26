	.module mode5.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\AMS82\Front\V040000\mode5.c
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
	.dbline 254
; #include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
; #include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.
; #include <eeprom.h>		//The EEPROM read and write functions
; 
; #define AES75						1
; #define AES110						2
; #define ANALOG						3
; #define SDI12						4
; #define SDI34						5
; #define SDI56						6 //Ali-Add
; #define SDI78						7 //Ali-Add
; #define ASSIGNS						0
; #define INTERNAL					0
; #define HD							0
; #define SD							1
; 
; #define NO							0
; #define YES							1
; 
; /*Ali-Rem Start
; #define SET1_ANALOG					10
; #define SET1_AES75					11
; #define SET1_AES110					12
; #define SET1_SDI12					13
; #define SET1_SDI34					14
; #define SET2_ANALOG					15
; #define SET2_AES75					16
; #define SET2_AES110					17
; #define SET2_SDI12					18
; #define SET2_SDI34					19
; #define SET3_ANALOG					20
; #define SET3_AES75					21
; #define SET3_AES110					22
; #define SET3_SDI12					23
; #define SET3_SDI34					24
; //Ali-Rem End */
; 
; //Ali-Add Start
; #define SET1_ANALOG					10
; #define SET1_AES75					11
; #define SET1_AES110					12
; #define SET1_SDI12					13
; #define SET1_SDI34					14
; #define SET1_SDI56					15
; #define SET1_SDI78					16
; #define SET2_ANALOG					17
; #define SET2_AES75					18
; #define SET2_AES110					19
; #define SET2_SDI12					20
; #define SET2_SDI34					21
; #define SET2_SDI56					22
; #define SET2_SDI78					23
; #define SET3_ANALOG					24
; #define SET3_AES75					25
; #define SET3_AES110					26
; #define SET3_SDI12					27
; #define SET3_SDI34					28
; #define SET3_SDI56					29
; #define SET3_SDI78					30
; //Ali-Add End
; 
; #define SET1						1
; #define SET2						2
; #define SET3						3
; #define SET4						4
; 
; #define MODE1				 1
; #define MODE2				 2
; #define MODE3				 3
; #define MODE4				 4
; #define MODE5				 5
; 
; #define LEFT						0
; #define RIGHT						1
; #define LEFT_AND_RIGHT				2
; #define LEFT_PLUS_RIGHT				3
; #define LEFT_AND_RIGHT_OFF			255
; #define NOT_APPLICABLE				255
; 
; /* parameters for optrex characters */
; 
; #define chA	  	  		 			0x41
; #define chB	  	  		 			0x42
; #define chC	  	  		 			0x43
; #define chD	  	  		 			0x44
; #define chE  	  		 			0x45
; #define chF	  	  		 			0x46
; #define chG	  	  		 			0x47
; #define chH	  	  		 			0x48
; #define chI	  	  		 			0x49
; #define chJ	  	  		 			0x4A
; #define chK	  	  		 			0x4B
; #define chL	  	  		 			0x4C
; #define chM	  	  		 			0x4D
; #define chN	  	  		 			0x4E
; #define chO	  	  		 			0x4F
; #define chP  	  		 			0x50
; #define chQ	  	  		 			0x51
; #define chR	  	  		 			0x52
; #define chS	  	  		 			0x53
; #define chT	  	  		 			0x54
; #define chU	  	  		 			0x55
; #define chV	  	  		 			0x56
; #define chW	  	  		 			0x57
; #define chX	  	  		 			0x58
; #define chY	  	  		 			0x59
; #define chZ	  	  		 			0x5A
; 
; #define cha	  	  		 			0x61
; #define chb	  	  		 			0x62
; #define chc	  	  		 			0x63
; #define chd	  	  		 			0x64
; #define che	  	  		 			0x65
; #define chf	  	  		 			0x66
; #define chg	  	  		 			0x67
; #define chh	  	  		 			0x68
; #define chi	  	  		 			0x69
; #define chj	  	  		 			0x6A
; #define chk	  	  		 			0x6B
; #define chl	  	  		 			0x6C
; #define chm	  	  		 			0x6D
; #define chn	  	  		 			0x6E
; #define cho	  	  		 			0x6F
; #define chp	  	  		 			0x70
; #define chq	  	  		 			0x71
; #define chr	  	  		 			0x72
; #define chs	  	  		 			0x73
; #define cht	  	  		 			0x74
; #define chu	  	  		 			0x75
; #define chv	  	  		 			0x76
; #define chw	  	  		 			0x77
; #define chx	  	  		 			0x78
; #define chy	  	  		 			0x79
; #define chz	  	  		 			0x7A
; 
; #define NO0							0x30
; #define NO1							0x31
; #define NO2							0x32
; #define NO3							0x33
; #define NO4							0x34
; #define NO5							0x35
; #define NO6							0x36
; #define NO7							0x37
; #define NO8							0x38
; #define NO9							0x39
; 
; #define SPACE						0x20
; #define NULL						0x00
; #define DASH						0x2D
; #define F_SLASH						0x2F
; #define PLUS						0x2B
; #define OMEGA						0x12
; 
; #define INFORMATION_SCREEN			0
; #define SOURCE_SCREEN				1
; #define PRESET_SCREEN				3
; #define VOLUME_SCREEN				10
; #define LEFT_MIX_SCREEN				11
; #define RIGHT_MIX_SCREEN			12
; #define VOICE_OVER_SCREEN			13
; 
; #define PRESET_MASK			 0xA9
; 
; #define PRESETA						0
; #define PRESETB						1
; #define PRESETC						2
; #define PRESETD						3
; #define NO_PRESET					255
; 
; #define SYSTEM_SETUP_SCREEN			100
; #define SETUP_SCREEN				101
; #define INPUT_SCREEN				102
; #define ASSIGN_SETUP_SCREEN			103
; #define VERSION_SCREEN				104
; #define EXIT_SCREEN					105
; 
; #define NO_ACTIVITY_THRESHOLD   10000
; #define CHANGE_COMMUNICATION_THRESHOLD   1000
; 
; #define Audio_Offset 		 0
; #define Preset_Offset		 7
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
	.dbline 255
;  preset_tally = 0;				 // no presets
	clr R2
	sts _preset_tally,R2
	.dbline 257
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
	.dbfile C:\Ali\Projects\AMS82\Front\V040000\mode5.c
	.dbline 257
L5:
	.dbline 259
;  	 case SET1_ANALOG:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L6
X3:
	.dbline 259
	.dbline 260
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 261
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 262
; 			 }
	xjmp L3
L6:
	.dbline 263
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L8
X4:
	.dbline 263
	.dbline 264
; 		 	 source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 265
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 266
; 			 }
	xjmp L3
L8:
	.dbline 268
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
	.dbline 268
	.dbline 269
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 270
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 271
; 			  }
	xjmp L3
L10:
	.dbline 273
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
	.dbline 273
	.dbline 274
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 275
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 276
; 			  }
	xjmp L3
L12:
	.dbline 278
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
	.dbline 278
	.dbline 279
; 		 	  source = SET1_SDI56;
	ldi R24,15
	sts _source,R24
	.dbline 280
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 281
; 			  }
	xjmp L3
L14:
	.dbline 282
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L16
X11:
	lds R24,_audio_source_max
	cpi R24,7
	brne L16
X12:
	.dbline 282
	.dbline 283
; 		 	  source = SET1_SDI78;
	ldi R24,16
	sts _source,R24
	.dbline 284
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 285
; 			  }
	xjmp L3
L16:
	.dbline 287
; //Ali-Add end
; 		 else{
	.dbline 288
; 	        source = SET2_ANALOG;
	ldi R24,17
	sts _source,R24
	.dbline 289
; 			mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 290
; 			}
	.dbline 291
; 		 break;
	xjmp L3
L18:
	.dbline 294
; 
; 	  case SET1_AES75:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L19
X13:
	.dbline 294
	.dbline 295
; 		 	source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 296
; 			mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 297
; 			}
	xjmp L3
L19:
	.dbline 299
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
	.dbline 299
	.dbline 300
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 301
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 302
; 			 }
	xjmp L3
L21:
	.dbline 304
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
	.dbline 304
	.dbline 305
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 306
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 307
; 			 }
	xjmp L3
L23:
	.dbline 309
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
	.dbline 309
	.dbline 310
; 		 	  source = SET1_SDI56;
	ldi R24,15
	sts _source,R24
	.dbline 311
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 312
; 			  }
	xjmp L3
L25:
	.dbline 313
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L27
X20:
	lds R24,_audio_source_max
	cpi R24,7
	brne L27
X21:
	.dbline 313
	.dbline 314
; 		 	  source = SET1_SDI78;
	ldi R24,16
	sts _source,R24
	.dbline 315
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 316
; 			  }
	xjmp L3
L27:
	.dbline 318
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
	.dbline 318
	.dbline 319
; 		 	  source = SET2_ANALOG;
	ldi R24,17
	sts _source,R24
	.dbline 320
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 321
; 			 }
	xjmp L3
L29:
	.dbline 322
; 		 else{
	.dbline 323
; 		 	  source = SET2_AES75;
	ldi R24,18
	sts _source,R24
	.dbline 324
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 325
; 			  }
	.dbline 326
; 		 break;
	xjmp L3
L31:
	.dbline 330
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
	.dbline 330
	.dbline 331
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 332
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 333
; 			  }
	xjmp L3
L32:
	.dbline 335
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
	.dbline 335
	.dbline 336
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 337
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 338
; 			  }
	xjmp L3
L34:
	.dbline 340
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
	.dbline 340
	.dbline 341
; 		 	  source = SET1_SDI56;
	ldi R24,15
	sts _source,R24
	.dbline 342
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 343
; 			  }
	xjmp L3
L36:
	.dbline 344
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L38
X30:
	lds R24,_audio_source_max
	cpi R24,7
	brne L38
X31:
	.dbline 344
	.dbline 345
; 		 	  source = SET1_SDI78;
	ldi R24,16
	sts _source,R24
	.dbline 346
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 347
; 			  }
	xjmp L3
L38:
	.dbline 349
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
	.dbline 349
	.dbline 350
; 		 	  source = SET2_ANALOG;
	ldi R24,17
	sts _source,R24
	.dbline 351
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 352
; 			  }
	xjmp L3
L40:
	.dbline 353
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L42
X34:
	.dbline 353
	.dbline 354
; 		 	  source = SET2_AES75;
	ldi R24,18
	sts _source,R24
	.dbline 355
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 356
; 			  }
	xjmp L3
L42:
	.dbline 357
; 		 else{
	.dbline 358
; 		 	 source = SET2_AES110;
	ldi R24,19
	sts _source,R24
	.dbline 359
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 360
; 			 }
	.dbline 361
; 		 break;
	xjmp L3
L44:
	.dbline 365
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
	.dbline 365
	.dbline 366
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 367
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 368
; 			  }
	xjmp L3
L45:
	.dbline 370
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
	.dbline 370
	.dbline 371
; 		 	  source = SET1_SDI56;
	ldi R24,15
	sts _source,R24
	.dbline 372
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 373
; 			  }
	xjmp L3
L47:
	.dbline 374
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L49
X39:
	lds R24,_audio_source_max
	cpi R24,7
	brne L49
X40:
	.dbline 374
	.dbline 375
; 		 	  source = SET1_SDI78;
	ldi R24,16
	sts _source,R24
	.dbline 376
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 377
; 			  }
	xjmp L3
L49:
	.dbline 379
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
	.dbline 379
	.dbline 380
; 		 	  source = SET2_ANALOG;
	ldi R24,17
	sts _source,R24
	.dbline 381
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 382
; 			  }
	xjmp L3
L51:
	.dbline 383
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L53
X43:
	.dbline 383
	.dbline 384
; 		 	 source = SET2_AES75;
	ldi R24,18
	sts _source,R24
	.dbline 385
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 386
; 			 }
	xjmp L3
L53:
	.dbline 387
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L55
X44:
	.dbline 387
	.dbline 388
; 		 	  source = SET2_AES110;
	ldi R24,19
	sts _source,R24
	.dbline 389
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 390
; 			  }
	xjmp L3
L55:
	.dbline 391
; 		 else{
	.dbline 392
; 		 	  source = SET2_SDI12;
	ldi R24,20
	sts _source,R24
	.dbline 393
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 394
; 			  }
	.dbline 395
; 		 break;
	xjmp L3
L57:
	.dbline 399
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
	.dbline 399
	.dbline 400
; 		 	  source = SET1_SDI56;
	ldi R24,15
	sts _source,R24
	.dbline 401
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 402
; 			  }
	xjmp L3
L58:
	.dbline 403
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L60
X47:
	lds R24,_audio_source_max
	cpi R24,7
	brne L60
X48:
	.dbline 403
	.dbline 404
; 		 	  source = SET1_SDI78;
	ldi R24,16
	sts _source,R24
	.dbline 405
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 406
; 			  }
	xjmp L3
L60:
	.dbline 409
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
	.dbline 409
	.dbline 410
; 		 	  source = SET2_ANALOG;
	ldi R24,17
	sts _source,R24
	.dbline 411
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 412
; 			  }
	xjmp L3
L62:
	.dbline 413
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L64
X51:
	.dbline 413
	.dbline 414
; 		 	 source = SET2_AES75;
	ldi R24,18
	sts _source,R24
	.dbline 415
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 416
; 			 }
	xjmp L3
L64:
	.dbline 417
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L66
X52:
	.dbline 417
	.dbline 418
; 		 	  source = SET2_AES110;
	ldi R24,19
	sts _source,R24
	.dbline 419
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 420
; 			  }
	xjmp L3
L66:
	.dbline 422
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
	.dbline 422
	.dbline 423
; 		 	  source = SET2_SDI12;
	ldi R24,20
	sts _source,R24
	.dbline 424
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 425
; 			  }
	xjmp L3
L68:
	.dbline 426
; 		 else{
	.dbline 427
; 		 	  source = SET2_SDI34;
	ldi R24,21
	sts _source,R24
	.dbline 428
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 429
; 			  }
	.dbline 430
; 		 break;
	xjmp L3
L70:
	.dbline 434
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
	.dbline 434
	.dbline 435
; 		 	  source = SET1_SDI78;
	ldi R24,16
	sts _source,R24
	.dbline 436
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 437
; 			  }
	xjmp L3
L71:
	.dbline 438
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L73
X57:
	lds R24,_analog_available
	cpi R24,1
	brne L73
X58:
	.dbline 438
	.dbline 439
; 		 	  source = SET2_ANALOG;
	ldi R24,17
	sts _source,R24
	.dbline 440
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 441
; 			  }
	xjmp L3
L73:
	.dbline 442
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L75
X59:
	.dbline 442
	.dbline 443
; 		 	 source = SET2_AES75;
	ldi R24,18
	sts _source,R24
	.dbline 444
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 445
; 			 }
	xjmp L3
L75:
	.dbline 446
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L77
X60:
	.dbline 446
	.dbline 447
; 		 	  source = SET2_AES110;
	ldi R24,19
	sts _source,R24
	.dbline 448
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 449
; 			  }
	xjmp L3
L77:
	.dbline 450
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L79
X61:
	lds R24,_audio_source_max
	cpi R24,7
	brne L79
X62:
	.dbline 450
	.dbline 451
; 		 	  source = SET2_SDI12;
	ldi R24,20
	sts _source,R24
	.dbline 452
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 453
; 			  }
	xjmp L3
L79:
	.dbline 454
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L81
X63:
	lds R24,_audio_source_max
	cpi R24,7
	brne L81
X64:
	.dbline 454
	.dbline 455
; 		 	  source = SET2_SDI34;
	ldi R24,21
	sts _source,R24
	.dbline 456
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 457
; 			  }
	xjmp L3
L81:
	.dbline 458
; 		 else{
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
	.dbline 462
; 		 break;
	xjmp L3
L83:
	.dbline 465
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
	.dbline 465
	.dbline 466
; 		 	  source = SET2_ANALOG;
	ldi R24,17
	sts _source,R24
	.dbline 467
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 468
; 			  }
	xjmp L3
L84:
	.dbline 469
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L86
X67:
	.dbline 469
	.dbline 470
; 		 	 source = SET2_AES75;
	ldi R24,18
	sts _source,R24
	.dbline 471
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 472
; 			 }
	xjmp L3
L86:
	.dbline 473
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L88
X68:
	.dbline 473
	.dbline 474
; 		 	  source = SET2_AES110;
	ldi R24,19
	sts _source,R24
	.dbline 475
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 476
; 			  }
	xjmp L3
L88:
	.dbline 477
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L90
X69:
	lds R24,_audio_source_max
	cpi R24,7
	brne L90
X70:
	.dbline 477
	.dbline 478
; 		 	  source = SET2_SDI12;
	ldi R24,20
	sts _source,R24
	.dbline 479
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 480
; 			  }
	xjmp L3
L90:
	.dbline 481
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L92
X71:
	lds R24,_audio_source_max
	cpi R24,7
	brne L92
X72:
	.dbline 481
	.dbline 482
; 		 	  source = SET2_SDI34;
	ldi R24,21
	sts _source,R24
	.dbline 483
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 484
; 			  }
	xjmp L3
L92:
	.dbline 485
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L94
X73:
	lds R24,_audio_source_max
	cpi R24,7
	brne L94
X74:
	.dbline 485
	.dbline 486
; 		 	  source = SET2_SDI56;
	ldi R24,22
	sts _source,R24
	.dbline 487
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 488
; 			  }
	xjmp L3
L94:
	.dbline 489
; 		 else{
	.dbline 490
; 		 	  source = SET2_SDI78;
	ldi R24,23
	sts _source,R24
	.dbline 491
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 492
; 			  }
	.dbline 493
; 		 break;
	xjmp L3
L96:
	.dbline 497
; //Ali-Add End
; 
;      case SET2_ANALOG:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L97
X75:
	.dbline 497
	.dbline 498
; 		 	 source = SET2_AES75;
	ldi R24,18
	sts _source,R24
	.dbline 499
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 500
; 			 }
	xjmp L3
L97:
	.dbline 501
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L99
X76:
	.dbline 501
	.dbline 502
; 		 	  source = SET2_AES110;
	ldi R24,19
	sts _source,R24
	.dbline 503
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 504
; 			  }			  
	xjmp L3
L99:
	.dbline 506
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
	.dbline 506
	.dbline 507
; 		 	  source = SET2_SDI12;
	ldi R24,20
	sts _source,R24
	.dbline 508
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 509
; 			  }
	xjmp L3
L101:
	.dbline 511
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
	.dbline 511
	.dbline 512
; 		 	  source = SET2_SDI34;
	ldi R24,21
	sts _source,R24
	.dbline 513
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 514
; 			  }
	xjmp L3
L103:
	.dbline 516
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
	.dbline 516
	.dbline 517
; 		 	  source = SET2_SDI56;
	ldi R24,22
	sts _source,R24
	.dbline 518
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 519
; 			  }
	xjmp L3
L105:
	.dbline 520
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L107
X83:
	lds R24,_audio_source_max
	cpi R24,7
	brne L107
X84:
	.dbline 520
	.dbline 521
; 		 	  source = SET2_SDI78;
	ldi R24,23
	sts _source,R24
	.dbline 522
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 523
; 			  }
	xjmp L3
L107:
	.dbline 525
; //Ali-Add End
; 		 else{
	.dbline 526
; 	          source = SET3_ANALOG;
	ldi R24,24
	sts _source,R24
	.dbline 527
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 528
; 			  }
	.dbline 529
; 		 break;
	xjmp L3
L109:
	.dbline 532
; 
; 	  case SET2_AES75:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L110
X85:
	.dbline 532
	.dbline 533
; 		 	 source = SET2_AES110;
	ldi R24,19
	sts _source,R24
	.dbline 534
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 535
; 			 }
	xjmp L3
L110:
	.dbline 537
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
	.dbline 537
	.dbline 538
; 		 	  source = SET2_SDI12;
	ldi R24,20
	sts _source,R24
	.dbline 539
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 540
; 			  }
	xjmp L3
L112:
	.dbline 542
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
	.dbline 542
	.dbline 543
; 		 	  source = SET2_SDI34;
	ldi R24,21
	sts _source,R24
	.dbline 544
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 545
; 			  }
	xjmp L3
L114:
	.dbline 547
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
	.dbline 547
	.dbline 548
; 		 	  source = SET2_SDI56;
	ldi R24,22
	sts _source,R24
	.dbline 549
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 550
; 			  }
	xjmp L3
L116:
	.dbline 551
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L118
X92:
	lds R24,_audio_source_max
	cpi R24,7
	brne L118
X93:
	.dbline 551
	.dbline 552
; 		 	  source = SET2_SDI78;
	ldi R24,23
	sts _source,R24
	.dbline 553
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 554
; 			  }
	xjmp L3
L118:
	.dbline 556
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
	.dbline 556
	.dbline 557
; 		 	  source = SET3_ANALOG;
	ldi R24,24
	sts _source,R24
	.dbline 558
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 559
; 			  }
	xjmp L3
L120:
	.dbline 560
; 		 else{
	.dbline 561
; 		 	  source = SET3_AES75;
	ldi R24,25
	sts _source,R24
	.dbline 562
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 563
; 			  }
	.dbline 564
; 		 break;
	xjmp L3
L122:
	.dbline 568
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
	.dbline 568
	.dbline 569
; 		 	  source = SET2_SDI12;
	ldi R24,20
	sts _source,R24
	.dbline 570
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 571
; 			  }
	xjmp L3
L123:
	.dbline 573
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
	.dbline 573
	.dbline 574
; 		 	  source = SET2_SDI34;
	ldi R24,21
	sts _source,R24
	.dbline 575
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 576
; 			  }
	xjmp L3
L125:
	.dbline 578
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
	.dbline 578
	.dbline 579
; 		 	  source = SET2_SDI56;
	ldi R24,22
	sts _source,R24
	.dbline 580
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 581
; 			  }
	xjmp L3
L127:
	.dbline 582
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L129
X102:
	lds R24,_audio_source_max
	cpi R24,7
	brne L129
X103:
	.dbline 582
	.dbline 583
; 		 	  source = SET2_SDI78;
	ldi R24,23
	sts _source,R24
	.dbline 584
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 585
; 			  }
	xjmp L3
L129:
	.dbline 587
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
	.dbline 587
	.dbline 588
; 		 	  source = SET3_ANALOG;
	ldi R24,24
	sts _source,R24
	.dbline 589
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 590
; 			  }
	xjmp L3
L131:
	.dbline 591
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L133
X106:
	.dbline 591
	.dbline 592
; 		 	  source = SET3_AES75;
	ldi R24,25
	sts _source,R24
	.dbline 593
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 594
; 			  }
	xjmp L3
L133:
	.dbline 595
; 		 else{
	.dbline 596
; 		 	 source = SET3_AES110;
	ldi R24,26
	sts _source,R24
	.dbline 597
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 598
; 			 }
	.dbline 599
; 		 break;
	xjmp L3
L135:
	.dbline 604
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
	.dbline 604
	.dbline 605
; 		 	  source = SET2_SDI34;
	ldi R24,21
	sts _source,R24
	.dbline 606
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 607
; 			  }
	xjmp L3
L136:
	.dbline 609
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
	.dbline 609
	.dbline 610
; 		 	  source = SET2_SDI56;
	ldi R24,22
	sts _source,R24
	.dbline 611
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 612
; 			  }
	xjmp L3
L138:
	.dbline 613
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L140
X111:
	lds R24,_audio_source_max
	cpi R24,7
	brne L140
X112:
	.dbline 613
	.dbline 614
; 		 	  source = SET2_SDI78;
	ldi R24,23
	sts _source,R24
	.dbline 615
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 616
; 			  }
	xjmp L3
L140:
	.dbline 618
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
	.dbline 618
	.dbline 619
; 		 	  source = SET3_ANALOG;
	ldi R24,24
	sts _source,R24
	.dbline 620
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 621
; 			  }
	xjmp L3
L142:
	.dbline 622
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L144
X115:
	.dbline 622
	.dbline 623
; 		 	 source = SET3_AES75;
	ldi R24,25
	sts _source,R24
	.dbline 624
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 625
; 			 }
	xjmp L3
L144:
	.dbline 626
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L146
X116:
	.dbline 626
	.dbline 627
; 		 	 source = SET3_AES110;
	ldi R24,26
	sts _source,R24
	.dbline 628
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 629
; 			 }
	xjmp L3
L146:
	.dbline 630
; 		 else{
	.dbline 631
; 		 	  source = SET3_SDI12;
	ldi R24,27
	sts _source,R24
	.dbline 632
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 633
; 			  }
	.dbline 634
; 		 break;
	xjmp L3
L148:
	.dbline 638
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
	.dbline 638
	.dbline 639
; 		 	  source = SET2_SDI56;
	ldi R24,22
	sts _source,R24
	.dbline 640
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 641
; 			  }
	xjmp L3
L149:
	.dbline 642
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L151
X119:
	lds R24,_audio_source_max
	cpi R24,7
	brne L151
X120:
	.dbline 642
	.dbline 643
; 		 	  source = SET2_SDI78;
	ldi R24,23
	sts _source,R24
	.dbline 644
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 645
; 			  }
	xjmp L3
L151:
	.dbline 648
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
	.dbline 648
	.dbline 649
; 		 	  source = SET3_ANALOG;
	ldi R24,24
	sts _source,R24
	.dbline 650
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 651
; 			  }
	xjmp L3
L153:
	.dbline 652
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L155
X123:
	.dbline 652
	.dbline 653
; 		 	  source = SET3_AES75;
	ldi R24,25
	sts _source,R24
	.dbline 654
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 655
; 			  }
	xjmp L3
L155:
	.dbline 656
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L157
X124:
	.dbline 656
	.dbline 657
; 		 	  source = SET3_AES110;
	ldi R24,26
	sts _source,R24
	.dbline 658
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 659
; 			  }
	xjmp L3
L157:
	.dbline 661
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
	.dbline 661
	.dbline 662
; 		 	  source = SET3_SDI12;
	ldi R24,27
	sts _source,R24
	.dbline 663
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 664
; 			  }
	xjmp L3
L159:
	.dbline 665
; 		 else{
	.dbline 666
; 		 	  source = SET3_SDI34;
	ldi R24,28
	sts _source,R24
	.dbline 667
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 668
; 			  }
	.dbline 669
; 		 break;
	xjmp L3
L161:
	.dbline 673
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
	.dbline 673
	.dbline 674
; 		 	  source = SET2_SDI78;
	ldi R24,23
	sts _source,R24
	.dbline 675
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 676
; 			  }
	xjmp L3
L162:
	.dbline 677
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L164
X129:
	lds R24,_analog_available
	cpi R24,1
	brne L164
X130:
	.dbline 677
	.dbline 678
; 		 	  source = SET3_ANALOG;
	ldi R24,24
	sts _source,R24
	.dbline 679
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 680
; 			  }
	xjmp L3
L164:
	.dbline 681
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L166
X131:
	.dbline 681
	.dbline 682
; 		 	  source = SET3_AES75;
	ldi R24,25
	sts _source,R24
	.dbline 683
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 684
; 			  }
	xjmp L3
L166:
	.dbline 685
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L168
X132:
	.dbline 685
	.dbline 686
; 		 	  source = SET3_AES110;
	ldi R24,26
	sts _source,R24
	.dbline 687
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 688
; 			  }
	xjmp L3
L168:
	.dbline 689
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L170
X133:
	lds R24,_audio_source_max
	cpi R24,7
	brne L170
X134:
	.dbline 689
	.dbline 690
; 		 	  source = SET3_SDI12;
	ldi R24,27
	sts _source,R24
	.dbline 691
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 692
; 			  }
	xjmp L3
L170:
	.dbline 693
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L172
X135:
	lds R24,_audio_source_max
	cpi R24,7
	brne L172
X136:
	.dbline 693
	.dbline 694
; 		 	  source = SET3_SDI34;
	ldi R24,28
	sts _source,R24
	.dbline 695
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 696
; 			  }
	xjmp L3
L172:
	.dbline 697
; 		 else{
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
	.dbline 701
; 		 break;
	xjmp L3
L174:
	.dbline 704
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
	.dbline 704
	.dbline 705
; 		 	  source = SET3_ANALOG;
	ldi R24,24
	sts _source,R24
	.dbline 706
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 707
; 			  }
	xjmp L3
L175:
	.dbline 708
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L177
X139:
	.dbline 708
	.dbline 709
; 		 	  source = SET3_AES75;
	ldi R24,25
	sts _source,R24
	.dbline 710
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 711
; 			  }
	xjmp L3
L177:
	.dbline 712
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L179
X140:
	.dbline 712
	.dbline 713
; 		 	  source = SET3_AES110;
	ldi R24,26
	sts _source,R24
	.dbline 714
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 715
; 			  }
	xjmp L3
L179:
	.dbline 716
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L181
X141:
	lds R24,_audio_source_max
	cpi R24,7
	brne L181
X142:
	.dbline 716
	.dbline 717
; 		 	  source = SET3_SDI12;
	ldi R24,27
	sts _source,R24
	.dbline 718
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 719
; 			  }
	xjmp L3
L181:
	.dbline 720
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L183
X143:
	lds R24,_audio_source_max
	cpi R24,7
	brne L183
X144:
	.dbline 720
	.dbline 721
; 		 	  source = SET3_SDI34;
	ldi R24,28
	sts _source,R24
	.dbline 722
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 723
; 			  }
	xjmp L3
L183:
	.dbline 724
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L185
X145:
	lds R24,_audio_source_max
	cpi R24,7
	brne L185
X146:
	.dbline 724
	.dbline 725
; 		 	  source = SET3_SDI56;
	ldi R24,29
	sts _source,R24
	.dbline 726
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 727
; 			  }
	xjmp L3
L185:
	.dbline 728
; 		 else{
	.dbline 729
; 		 	  source = SET3_SDI78;
	ldi R24,30
	sts _source,R24
	.dbline 730
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 731
; 			  }
	.dbline 732
; 		 break;
	xjmp L3
L187:
	.dbline 736
; //Ali-Add End
; 
; 	 case SET3_ANALOG:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L188
X147:
	.dbline 736
	.dbline 737
; 		 	 source = SET3_AES75;
	ldi R24,25
	sts _source,R24
	.dbline 738
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 739
; 			 }
	xjmp L3
L188:
	.dbline 740
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L190
X148:
	.dbline 740
	.dbline 741
; 		 	  source = SET3_AES110;
	ldi R24,26
	sts _source,R24
	.dbline 742
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 743
; 			  }
	xjmp L3
L190:
	.dbline 745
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
	.dbline 745
	.dbline 746
; 		 	  source = SET3_SDI12;
	ldi R24,27
	sts _source,R24
	.dbline 747
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 748
; 			  }
	xjmp L3
L192:
	.dbline 750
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
	.dbline 750
	.dbline 751
; 		 	  source = SET3_SDI34;
	ldi R24,28
	sts _source,R24
	.dbline 752
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 753
; 			  }
	xjmp L3
L194:
	.dbline 755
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
	.dbline 755
	.dbline 756
; 		 	  source = SET3_SDI56;
	ldi R24,29
	sts _source,R24
	.dbline 757
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 758
; 			  }
	xjmp L3
L196:
	.dbline 759
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L198
X155:
	lds R24,_audio_source_max
	cpi R24,7
	brne L198
X156:
	.dbline 759
	.dbline 760
; 		 	  source = SET3_SDI78;
	ldi R24,30
	sts _source,R24
	.dbline 761
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 762
; 			  }
	xjmp L3
L198:
	.dbline 764
; //Ali-Add End
; 		 else{
	.dbline 765
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 766
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 767
; 			  }
	.dbline 768
; 		 break;
	xjmp L3
L200:
	.dbline 771
; 
; 	 case SET3_AES75:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L201
X157:
	.dbline 771
	.dbline 772
; 		 	 source = SET3_AES110;
	ldi R24,26
	sts _source,R24
	.dbline 773
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 774
; 			 }
	xjmp L3
L201:
	.dbline 776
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
	.dbline 776
	.dbline 777
; 		 	  source = SET3_SDI12;
	ldi R24,27
	sts _source,R24
	.dbline 778
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 779
; 			  }
	xjmp L3
L203:
	.dbline 781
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
	.dbline 781
	.dbline 782
; 		 	  source = SET3_SDI34;
	ldi R24,28
	sts _source,R24
	.dbline 783
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 784
; 			  }
	xjmp L3
L205:
	.dbline 786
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
	.dbline 786
	.dbline 787
; 		 	  source = SET3_SDI56;
	ldi R24,29
	sts _source,R24
	.dbline 788
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 789
; 			  }
	xjmp L3
L207:
	.dbline 790
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L209
X164:
	lds R24,_audio_source_max
	cpi R24,7
	brne L209
X165:
	.dbline 790
	.dbline 791
; 		 	  source = SET3_SDI78;
	ldi R24,30
	sts _source,R24
	.dbline 792
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 793
; 			  }
	xjmp L3
L209:
	.dbline 795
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
	.dbline 795
	.dbline 796
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 797
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 798
; 			  }
	xjmp L3
L211:
	.dbline 799
; 		 else{
	.dbline 800
; 		 	  source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 801
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 802
; 			  }
	.dbline 803
; 		 break;
	xjmp L3
L213:
	.dbline 807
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
	.dbline 807
	.dbline 808
; 		 	  source = SET3_SDI12;
	ldi R24,27
	sts _source,R24
	.dbline 809
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 810
; 			  }
	xjmp L3
L214:
	.dbline 812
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
	.dbline 812
	.dbline 813
; 		 	  source = SET3_SDI34;
	ldi R24,28
	sts _source,R24
	.dbline 814
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 815
; 			  }
	xjmp L3
L216:
	.dbline 817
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
	.dbline 817
	.dbline 818
; 		 	  source = SET3_SDI56;
	ldi R24,29
	sts _source,R24
	.dbline 819
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 820
; 			  }
	xjmp L3
L218:
	.dbline 821
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L220
X174:
	lds R24,_audio_source_max
	cpi R24,7
	brne L220
X175:
	.dbline 821
	.dbline 822
; 		 	  source = SET3_SDI78;
	ldi R24,30
	sts _source,R24
	.dbline 823
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 824
; 			  }
	xjmp L3
L220:
	.dbline 826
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
	.dbline 826
	.dbline 827
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 828
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 829
; 			  }
	xjmp L3
L222:
	.dbline 830
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L224
X178:
	.dbline 830
	.dbline 831
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 832
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 833
; 			 }
	xjmp L3
L224:
	.dbline 834
; 		 else{ 
	.dbline 835
; 		 	 source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 836
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 837
; 			 }
	.dbline 838
; 		 break;
	xjmp L3
L226:
	.dbline 843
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
	.dbline 843
	.dbline 844
; 		 	  source = SET3_SDI34;
	ldi R24,28
	sts _source,R24
	.dbline 845
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 846
; 			  }
	xjmp L3
L227:
	.dbline 848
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
	xjmp L3
L229:
	.dbline 852
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L231
X183:
	lds R24,_audio_source_max
	cpi R24,7
	brne L231
X184:
	.dbline 852
	.dbline 853
; 		 	  source = SET3_SDI78;
	ldi R24,30
	sts _source,R24
	.dbline 854
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 855
; 			  }
	xjmp L3
L231:
	.dbline 857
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
	.dbline 857
	.dbline 858
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 859
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 860
; 			  }
	xjmp L3
L233:
	.dbline 861
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L235
X187:
	.dbline 861
	.dbline 862
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 863
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 864
; 			 }
	xjmp L3
L235:
	.dbline 865
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L237
X188:
	.dbline 865
	.dbline 866
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 867
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 868
; 			  }
	xjmp L3
L237:
	.dbline 869
; 		 else{
	.dbline 870
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 871
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 872
; 			  }
	.dbline 873
; 		 break;
	xjmp L3
L239:
	.dbline 877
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
	.dbline 877
	.dbline 878
; 		 	  source = SET3_SDI56;
	ldi R24,29
	sts _source,R24
	.dbline 879
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 880
; 			  }
	xjmp L3
L240:
	.dbline 881
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L242
X191:
	lds R24,_audio_source_max
	cpi R24,7
	brne L242
X192:
	.dbline 881
	.dbline 882
; 		 	  source = SET3_SDI78;
	ldi R24,30
	sts _source,R24
	.dbline 883
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 884
; 			  }
	xjmp L3
L242:
	.dbline 887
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
	.dbline 887
	.dbline 888
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 889
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 890
; 			  }
	xjmp L3
L244:
	.dbline 891
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L246
X195:
	.dbline 891
	.dbline 892
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 893
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 894
; 			 }
	xjmp L3
L246:
	.dbline 895
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L248
X196:
	.dbline 895
	.dbline 896
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 897
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 898
; 			  }
	xjmp L3
L248:
	.dbline 900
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
	.dbline 900
	.dbline 901
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 902
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 903
; 			  }
	xjmp L3
L250:
	.dbline 904
; 		 else{
	.dbline 905
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 906
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 907
; 			  }
	.dbline 908
; 		 break;
	xjmp L3
L252:
	.dbline 912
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
	.dbline 912
	.dbline 913
; 		 	  source = SET3_SDI78;
	ldi R24,30
	sts _source,R24
	.dbline 914
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 915
; 			  }
	xjmp L3
L253:
	.dbline 916
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L255
X201:
	lds R24,_analog_available
	cpi R24,1
	brne L255
X202:
	.dbline 916
	.dbline 917
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 918
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 919
; 			  }
	xjmp L3
L255:
	.dbline 920
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L257
X203:
	.dbline 920
	.dbline 921
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 922
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 923
; 			 }
	xjmp L3
L257:
	.dbline 924
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L259
X204:
	.dbline 924
	.dbline 925
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 926
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 927
; 			  }
	xjmp L3
L259:
	.dbline 928
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L261
X205:
	lds R24,_audio_source_max
	cpi R24,7
	brne L261
X206:
	.dbline 928
	.dbline 929
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 930
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 931
; 			  }
	xjmp L3
L261:
	.dbline 932
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L263
X207:
	lds R24,_audio_source_max
	cpi R24,7
	brne L263
X208:
	.dbline 932
	.dbline 933
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 934
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 935
; 			  }
	xjmp L3
L263:
	.dbline 936
; 		 else{
	.dbline 937
; 		 	  source = SET1_SDI56;
	ldi R24,15
	sts _source,R24
	.dbline 938
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 939
; 			  }
	.dbline 940
; 		 break;
	xjmp L3
L265:
	.dbline 943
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
	.dbline 943
	.dbline 944
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 945
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 946
; 			  }
	xjmp L3
L266:
	.dbline 947
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L268
X211:
	.dbline 947
	.dbline 948
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 949
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 950
; 			 }
	xjmp L3
L268:
	.dbline 951
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L270
X212:
	.dbline 951
	.dbline 952
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 953
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 954
; 			  }
	xjmp L3
L270:
	.dbline 955
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L272
X213:
	lds R24,_audio_source_max
	cpi R24,7
	brne L272
X214:
	.dbline 955
	.dbline 956
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 957
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 958
; 			  }
	xjmp L3
L272:
	.dbline 959
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L274
X215:
	lds R24,_audio_source_max
	cpi R24,7
	brne L274
X216:
	.dbline 959
	.dbline 960
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 961
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 962
; 			  }
	xjmp L3
L274:
	.dbline 963
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L276
X217:
	lds R24,_audio_source_max
	cpi R24,7
	brne L276
X218:
	.dbline 963
	.dbline 964
; 		 	  source = SET1_SDI56;
	ldi R24,15
	sts _source,R24
	.dbline 965
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 966
; 			  }
	xjmp L3
L276:
	.dbline 967
; 		 else{
	.dbline 968
; 		 	  source = SET1_SDI78;
	ldi R24,16
	sts _source,R24
	.dbline 969
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 970
; 			  }
	.dbline 971
; 		 break;
	xjmp L3
L2:
	.dbline 974
; //Ali-Add End	 
; 	 default:
; 			NOP();
	nop
	.dbline 975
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
	.dbline 979
; 	}
; 	/*****************************************************************/
; 	void MODE5_SOURCE_DECREMENT(void)
; 	{
	.dbline 980
; 	 preset_tally = 0;				 // no presets
	clr R2
	sts _preset_tally,R2
	.dbline 982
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
	.dbfile C:\Ali\Projects\AMS82\Front\V040000\mode5.c
	.dbline 982
L283:
	.dbline 985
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
	.dbline 985
	.dbline 986
; 		 	  source = SET3_SDI78;
	ldi R24,30
	sts _source,R24
	.dbline 987
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 988
; 			  }
	xjmp L281
L284:
	.dbline 989
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){ 
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L286
X226:
	lds R24,_audio_source_max
	cpi R24,7
	brne L286
X227:
	.dbline 989
	.dbline 990
; 		 	  source = SET3_SDI56;
	ldi R24,29
	sts _source,R24
	.dbline 991
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 992
; 			  }
	xjmp L281
L286:
	.dbline 995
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
	.dbline 995
	.dbline 996
; 		 	  source = SET3_SDI34;
	ldi R24,28
	sts _source,R24
	.dbline 997
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 998
; 			  }
	xjmp L281
L288:
	.dbline 1000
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
	.dbline 1000
	.dbline 1001
; 		 	  source = SET3_SDI12;
	ldi R24,27
	sts _source,R24
	.dbline 1002
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1003
; 			  }
	xjmp L281
L290:
	.dbline 1004
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L292
X232:
	.dbline 1004
	.dbline 1005
; 		 	  source = SET3_AES110;
	ldi R24,26
	sts _source,R24
	.dbline 1006
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1007
; 			  }
	xjmp L281
L292:
	.dbline 1008
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L294
X233:
	.dbline 1008
	.dbline 1009
; 		 	 source = SET3_AES75;
	ldi R24,25
	sts _source,R24
	.dbline 1010
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1011
; 			 }
	xjmp L281
L294:
	.dbline 1012
; 		 else{
	.dbline 1013
; 	          source = SET3_ANALOG;
	ldi R24,24
	sts _source,R24
	.dbline 1014
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1015
; 			  }
	.dbline 1016
; 		 break;
	xjmp L281
L296:
	.dbline 1019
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
	.dbline 1019
	.dbline 1020
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 1021
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1022
; 			  }
	xjmp L281
L297:
	.dbline 1024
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
	.dbline 1024
	.dbline 1025
; 		 	  source = SET3_SDI78;
	ldi R24,30
	sts _source,R24
	.dbline 1026
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1027
; 			  }
	xjmp L281
L299:
	.dbline 1028
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){ 
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L301
X238:
	lds R24,_audio_source_max
	cpi R24,7
	brne L301
X239:
	.dbline 1028
	.dbline 1029
; 		 	  source = SET3_SDI56;
	ldi R24,29
	sts _source,R24
	.dbline 1030
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1031
; 			  }
	xjmp L281
L301:
	.dbline 1034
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
	.dbline 1034
	.dbline 1035
; 		 	  source = SET3_SDI34;
	ldi R24,28
	sts _source,R24
	.dbline 1036
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1037
; 			  }
	xjmp L281
L303:
	.dbline 1039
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
	.dbline 1039
	.dbline 1040
; 		 	  source = SET3_SDI12;
	ldi R24,27
	sts _source,R24
	.dbline 1041
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1042
; 			  }
	xjmp L281
L305:
	.dbline 1043
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L307
X244:
	.dbline 1043
	.dbline 1044
; 		 	  source = SET3_AES110;
	ldi R24,26
	sts _source,R24
	.dbline 1045
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1046
; 			  }
	xjmp L281
L307:
	.dbline 1047
; 		 else{
	.dbline 1048
; 		 	  source = SET3_AES75;
	ldi R24,25
	sts _source,R24
	.dbline 1049
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1050
; 			  }
	.dbline 1051
; 		 break;
	xjmp L281
L309:
	.dbline 1054
; 
; 	 case SET1_AES110:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L310
X245:
	.dbline 1054
	.dbline 1055
; 		 	  source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 1056
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1057
; 			  }
	xjmp L281
L310:
	.dbline 1058
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L312
X246:
	lds R24,_analog_available
	cpi R24,1
	brne L312
X247:
	.dbline 1058
	.dbline 1059
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 1060
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1061
; 			  }
	xjmp L281
L312:
	.dbline 1063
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
	.dbline 1063
	.dbline 1064
; 		 	  source = SET3_SDI78;
	ldi R24,30
	sts _source,R24
	.dbline 1065
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1066
; 			  }
	xjmp L281
L314:
	.dbline 1067
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){ 
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L316
X250:
	lds R24,_audio_source_max
	cpi R24,7
	brne L316
X251:
	.dbline 1067
	.dbline 1068
; 		 	  source = SET3_SDI56;
	ldi R24,29
	sts _source,R24
	.dbline 1069
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1070
; 			  }
	xjmp L281
L316:
	.dbline 1073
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
	.dbline 1073
	.dbline 1074
; 		 	  source = SET3_SDI34;
	ldi R24,28
	sts _source,R24
	.dbline 1075
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1076
; 			  }
	xjmp L281
L318:
	.dbline 1078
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
	.dbline 1078
	.dbline 1079
; 		 	  source = SET3_SDI12;
	ldi R24,27
	sts _source,R24
	.dbline 1080
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1081
; 			  }
	xjmp L281
L320:
	.dbline 1082
; 		 else{
	.dbline 1083
; 		 	 source = SET3_AES110;
	ldi R24,26
	sts _source,R24
	.dbline 1084
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1085
; 			 }
	.dbline 1086
; 		 break;
	xjmp L281
L322:
	.dbline 1089
; 		 
; 	 case SET1_SDI12:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L323
X256:
	.dbline 1089
	.dbline 1090
; 		 	 source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 1091
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1092
; 			 }
	xjmp L281
L323:
	.dbline 1093
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L325
X257:
	.dbline 1093
	.dbline 1094
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 1095
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1096
; 			 }
	xjmp L281
L325:
	.dbline 1097
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L327
X258:
	lds R24,_analog_available
	cpi R24,1
	brne L327
X259:
	.dbline 1097
	.dbline 1098
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 1099
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1100
; 			  }
	xjmp L281
L327:
	.dbline 1102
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
	.dbline 1102
	.dbline 1103
; 		 	  source = SET3_SDI78;
	ldi R24,30
	sts _source,R24
	.dbline 1104
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1105
; 			  }
	xjmp L281
L329:
	.dbline 1106
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){ 
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L331
X262:
	lds R24,_audio_source_max
	cpi R24,7
	brne L331
X263:
	.dbline 1106
	.dbline 1107
; 		 	  source = SET3_SDI56;
	ldi R24,29
	sts _source,R24
	.dbline 1108
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1109
; 			  }
	xjmp L281
L331:
	.dbline 1112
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
	.dbline 1112
	.dbline 1113
; 		 	  source = SET3_SDI34;
	ldi R24,28
	sts _source,R24
	.dbline 1114
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1115
; 			  }
	xjmp L281
L333:
	.dbline 1116
; 		 else{
	.dbline 1117
; 		 	  source = SET3_SDI12;
	ldi R24,27
	sts _source,R24
	.dbline 1118
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1119
; 			  }
	.dbline 1120
; 		 break;
	xjmp L281
L335:
	.dbline 1124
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
	.dbline 1124
	.dbline 1125
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 1126
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1127
; 			  }
	xjmp L281
L336:
	.dbline 1128
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L338
X268:
	.dbline 1128
	.dbline 1129
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 1130
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1131
; 			  }
	xjmp L281
L338:
	.dbline 1132
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L340
X269:
	.dbline 1132
	.dbline 1133
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 1134
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1135
; 			 }
	xjmp L281
L340:
	.dbline 1136
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L342
X270:
	lds R24,_analog_available
	cpi R24,1
	brne L342
X271:
	.dbline 1136
	.dbline 1137
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 1138
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1139
; 			  }
	xjmp L281
L342:
	.dbline 1141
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
	.dbline 1141
	.dbline 1142
; 		 	  source = SET3_SDI78;
	ldi R24,30
	sts _source,R24
	.dbline 1143
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1144
; 			  }
	xjmp L281
L344:
	.dbline 1145
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){ 
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L346
X274:
	lds R24,_audio_source_max
	cpi R24,7
	brne L346
X275:
	.dbline 1145
	.dbline 1146
; 		 	  source = SET3_SDI56;
	ldi R24,29
	sts _source,R24
	.dbline 1147
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1148
; 			  }
	xjmp L281
L346:
	.dbline 1150
; //Ali-Add End
; 		 else{
	.dbline 1151
; 		 	  source = SET3_SDI34;
	ldi R24,28
	sts _source,R24
	.dbline 1152
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1153
; 			  }
	.dbline 1154
; 		 break;
	xjmp L281
L348:
	.dbline 1158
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
	.dbline 1158
	.dbline 1159
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 1160
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1161
; 			  }
	xjmp L281
L349:
	.dbline 1162
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L351
X278:
	lds R24,_audio_source_max
	cpi R24,7
	brne L351
X279:
	.dbline 1162
	.dbline 1163
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 1164
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1165
; 			  }
	xjmp L281
L351:
	.dbline 1166
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L353
X280:
	.dbline 1166
	.dbline 1167
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 1168
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1169
; 			  }
	xjmp L281
L353:
	.dbline 1170
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L355
X281:
	.dbline 1170
	.dbline 1171
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 1172
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1173
; 			 }
	xjmp L281
L355:
	.dbline 1174
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L357
X282:
	lds R24,_analog_available
	cpi R24,1
	brne L357
X283:
	.dbline 1174
	.dbline 1175
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 1176
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1177
; 			  }
	xjmp L281
L357:
	.dbline 1178
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L359
X284:
	lds R24,_audio_source_max
	cpi R24,7
	brne L359
X285:
	.dbline 1178
	.dbline 1179
; 		 	  source = SET3_SDI78;
	ldi R24,30
	sts _source,R24
	.dbline 1180
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1181
; 			  }
	xjmp L281
L359:
	.dbline 1182
; 		 else{
	.dbline 1183
; 		 	  source = SET3_SDI56;
	ldi R24,29
	sts _source,R24
	.dbline 1184
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1185
; 			  }
	.dbline 1186
; 		 break;
	xjmp L281
L361:
	.dbline 1189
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
	.dbline 1189
	.dbline 1190
; 		 	  source = SET1_SDI56;
	ldi R24,15
	sts _source,R24
	.dbline 1191
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1192
; 			  }
	xjmp L281
L362:
	.dbline 1193
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L364
X288:
	lds R24,_audio_source_max
	cpi R24,7
	brne L364
X289:
	.dbline 1193
	.dbline 1194
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 1195
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1196
; 			  }
	xjmp L281
L364:
	.dbline 1197
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L366
X290:
	lds R24,_audio_source_max
	cpi R24,7
	brne L366
X291:
	.dbline 1197
	.dbline 1198
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 1199
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1200
; 			  }
	xjmp L281
L366:
	.dbline 1201
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L368
X292:
	.dbline 1201
	.dbline 1202
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 1203
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1204
; 			  }
	xjmp L281
L368:
	.dbline 1205
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L370
X293:
	.dbline 1205
	.dbline 1206
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 1207
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1208
; 			 }
	xjmp L281
L370:
	.dbline 1209
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L372
X294:
	lds R24,_analog_available
	cpi R24,1
	brne L372
X295:
	.dbline 1209
	.dbline 1210
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 1211
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1212
; 			  }
	xjmp L281
L372:
	.dbline 1213
; 		 else{
	.dbline 1214
; 		 	  source = SET3_SDI78;
	ldi R24,30
	sts _source,R24
	.dbline 1215
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1216
; 			  }
	.dbline 1217
; 		 break;
	xjmp L281
L374:
	.dbline 1221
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
	.dbline 1221
	.dbline 1222
; 		 	  source = SET1_SDI78;
	ldi R24,16
	sts _source,R24
	.dbline 1223
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1224
; 			  }
	xjmp L281
L375:
	.dbline 1225
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L377
X298:
	lds R24,_audio_source_max
	cpi R24,7
	brne L377
X299:
	.dbline 1225
	.dbline 1226
; 		 	  source = SET1_SDI56;
	ldi R24,15
	sts _source,R24
	.dbline 1227
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1228
; 			  }
	xjmp L281
L377:
	.dbline 1231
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
	.dbline 1231
	.dbline 1232
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 1233
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1234
; 			  }
	xjmp L281
L379:
	.dbline 1236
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
	.dbline 1236
	.dbline 1237
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 1238
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1239
; 			  }
	xjmp L281
L381:
	.dbline 1240
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L383
X304:
	.dbline 1240
	.dbline 1241
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 1242
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1243
; 			  }
	xjmp L281
L383:
	.dbline 1244
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L385
X305:
	.dbline 1244
	.dbline 1245
; 		 	  source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 1246
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1247
; 			  }
	xjmp L281
L385:
	.dbline 1248
; 		 else{
	.dbline 1249
; 	          source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 1250
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1251
; 			  }
	.dbline 1252
; 		 break;
	xjmp L281
L387:
	.dbline 1255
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
	.dbline 1255
	.dbline 1256
; 		 	  source = SET2_ANALOG;
	ldi R24,17
	sts _source,R24
	.dbline 1257
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1258
; 			  }
	xjmp L281
L388:
	.dbline 1260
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
	.dbline 1260
	.dbline 1261
; 		 	  source = SET1_SDI78;
	ldi R24,16
	sts _source,R24
	.dbline 1262
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1263
; 			  }
	xjmp L281
L390:
	.dbline 1264
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L392
X310:
	lds R24,_audio_source_max
	cpi R24,7
	brne L392
X311:
	.dbline 1264
	.dbline 1265
; 		 	  source = SET1_SDI56;
	ldi R24,15
	sts _source,R24
	.dbline 1266
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1267
; 			  }
	xjmp L281
L392:
	.dbline 1270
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
	.dbline 1270
	.dbline 1271
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 1272
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1273
; 			  }
	xjmp L281
L394:
	.dbline 1275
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
	.dbline 1275
	.dbline 1276
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 1277
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1278
; 			  }
	xjmp L281
L396:
	.dbline 1279
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L398
X316:
	.dbline 1279
	.dbline 1280
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 1281
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1282
; 			  }
	xjmp L281
L398:
	.dbline 1283
; 		 else{
	.dbline 1284
; 		 	  source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 1285
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1286
; 			  }
	.dbline 1287
; 		 break;
	xjmp L281
L400:
	.dbline 1290
; 
; 	 case SET2_AES110:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L401
X317:
	.dbline 1290
	.dbline 1291
; 		 	  source = SET2_AES75;
	ldi R24,18
	sts _source,R24
	.dbline 1292
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1293
; 			  }
	xjmp L281
L401:
	.dbline 1294
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L403
X318:
	lds R24,_analog_available
	cpi R24,1
	brne L403
X319:
	.dbline 1294
	.dbline 1295
; 		 	  source = SET2_ANALOG;
	ldi R24,17
	sts _source,R24
	.dbline 1296
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1297
; 			  }
	xjmp L281
L403:
	.dbline 1299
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
	.dbline 1299
	.dbline 1300
; 		 	  source = SET1_SDI78;
	ldi R24,16
	sts _source,R24
	.dbline 1301
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1302
; 			  }
	xjmp L281
L405:
	.dbline 1303
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L407
X322:
	lds R24,_audio_source_max
	cpi R24,7
	brne L407
X323:
	.dbline 1303
	.dbline 1304
; 		 	  source = SET1_SDI56;
	ldi R24,15
	sts _source,R24
	.dbline 1305
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1306
; 			  }
	xjmp L281
L407:
	.dbline 1309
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
	.dbline 1309
	.dbline 1310
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 1311
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1312
; 			  }
	xjmp L281
L409:
	.dbline 1314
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
	.dbline 1314
	.dbline 1315
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 1316
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1317
; 			  }
	xjmp L281
L411:
	.dbline 1318
; 		 else{
	.dbline 1319
; 		 	 source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 1320
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1321
; 			 }
	.dbline 1322
; 		 break;
	xjmp L281
L413:
	.dbline 1326
; 	
; 	 
; 	 case SET2_SDI12:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L414
X328:
	.dbline 1326
	.dbline 1327
; 		 	 source = SET2_AES110;
	ldi R24,19
	sts _source,R24
	.dbline 1328
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1329
; 			 }
	xjmp L281
L414:
	.dbline 1330
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L416
X329:
	.dbline 1330
	.dbline 1331
; 		 	 source = SET2_AES75;
	ldi R24,18
	sts _source,R24
	.dbline 1332
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1333
; 			 }
	xjmp L281
L416:
	.dbline 1334
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L418
X330:
	lds R24,_analog_available
	cpi R24,1
	brne L418
X331:
	.dbline 1334
	.dbline 1335
; 		 	  source = SET2_ANALOG;
	ldi R24,17
	sts _source,R24
	.dbline 1336
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1337
; 			  }
	xjmp L281
L418:
	.dbline 1339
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
	.dbline 1339
	.dbline 1340
; 		 	  source = SET1_SDI78;
	ldi R24,16
	sts _source,R24
	.dbline 1341
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1342
; 			  }
	xjmp L281
L420:
	.dbline 1343
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L422
X334:
	lds R24,_audio_source_max
	cpi R24,7
	brne L422
X335:
	.dbline 1343
	.dbline 1344
; 		 	  source = SET1_SDI56;
	ldi R24,15
	sts _source,R24
	.dbline 1345
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1346
; 			  }
	xjmp L281
L422:
	.dbline 1349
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
	.dbline 1349
	.dbline 1350
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 1351
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1352
; 			  }
	xjmp L281
L424:
	.dbline 1353
; 		 else{
	.dbline 1354
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 1355
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1356
; 			  }
	.dbline 1357
; 		 break;
	xjmp L281
L426:
	.dbline 1361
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
	.dbline 1361
	.dbline 1362
; 		 	  source = SET2_SDI12;
	ldi R24,20
	sts _source,R24
	.dbline 1363
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1364
; 			  }
	xjmp L281
L427:
	.dbline 1365
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L429
X340:
	.dbline 1365
	.dbline 1366
; 		 	  source = SET2_AES110;
	ldi R24,19
	sts _source,R24
	.dbline 1367
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1368
; 			  }
	xjmp L281
L429:
	.dbline 1369
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L431
X341:
	.dbline 1369
	.dbline 1370
; 		 	  source = SET2_AES75;
	ldi R24,18
	sts _source,R24
	.dbline 1371
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1372
; 			  }
	xjmp L281
L431:
	.dbline 1373
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L433
X342:
	lds R24,_analog_available
	cpi R24,1
	brne L433
X343:
	.dbline 1373
	.dbline 1374
; 		 	  source = SET2_ANALOG;
	ldi R24,17
	sts _source,R24
	.dbline 1375
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1376
; 			  }
	xjmp L281
L433:
	.dbline 1378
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
	.dbline 1378
	.dbline 1379
; 		 	  source = SET1_SDI78;
	ldi R24,16
	sts _source,R24
	.dbline 1380
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1381
; 			  }
	xjmp L281
L435:
	.dbline 1382
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L437
X346:
	lds R24,_audio_source_max
	cpi R24,7
	brne L437
X347:
	.dbline 1382
	.dbline 1383
; 		 	  source = SET1_SDI56;
	ldi R24,15
	sts _source,R24
	.dbline 1384
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1385
; 			  }
	xjmp L281
L437:
	.dbline 1387
; //Ali-Add End			  
; 		 else{
	.dbline 1388
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 1389
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1390
; 			  }
	.dbline 1391
; 		 break;
	xjmp L281
L439:
	.dbline 1395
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
	.dbline 1395
	.dbline 1396
; 		 	  source = SET2_SDI34;
	ldi R24,21
	sts _source,R24
	.dbline 1397
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1398
; 			  }
	xjmp L281
L440:
	.dbline 1399
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L442
X350:
	lds R24,_audio_source_max
	cpi R24,7
	brne L442
X351:
	.dbline 1399
	.dbline 1400
; 		 	  source = SET2_SDI12;
	ldi R24,20
	sts _source,R24
	.dbline 1401
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1402
; 			  }
	xjmp L281
L442:
	.dbline 1403
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L444
X352:
	.dbline 1403
	.dbline 1404
; 		 	  source = SET2_AES110;
	ldi R24,19
	sts _source,R24
	.dbline 1405
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1406
; 			  }
	xjmp L281
L444:
	.dbline 1407
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L446
X353:
	.dbline 1407
	.dbline 1408
; 		 	  source = SET2_AES75;
	ldi R24,18
	sts _source,R24
	.dbline 1409
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1410
; 			  }
	xjmp L281
L446:
	.dbline 1411
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L448
X354:
	lds R24,_analog_available
	cpi R24,1
	brne L448
X355:
	.dbline 1411
	.dbline 1412
; 		 	  source = SET2_ANALOG;
	ldi R24,17
	sts _source,R24
	.dbline 1413
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1414
; 			  }
	xjmp L281
L448:
	.dbline 1415
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L450
X356:
	lds R24,_audio_source_max
	cpi R24,7
	brne L450
X357:
	.dbline 1415
	.dbline 1416
; 		 	  source = SET1_SDI78;
	ldi R24,16
	sts _source,R24
	.dbline 1417
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1418
; 			  }
	xjmp L281
L450:
	.dbline 1419
; 		 else{
	.dbline 1420
; 		 	  source = SET1_SDI56;
	ldi R24,15
	sts _source,R24
	.dbline 1421
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1422
; 			  }
	.dbline 1423
; 		 break;
	xjmp L281
L452:
	.dbline 1426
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
	.dbline 1426
	.dbline 1427
; 		 	  source = SET2_SDI56;
	ldi R24,22
	sts _source,R24
	.dbline 1428
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1429
; 			  }
	xjmp L281
L453:
	.dbline 1430
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L455
X360:
	lds R24,_audio_source_max
	cpi R24,7
	brne L455
X361:
	.dbline 1430
	.dbline 1431
; 		 	  source = SET2_SDI34;
	ldi R24,21
	sts _source,R24
	.dbline 1432
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1433
; 			  }
	xjmp L281
L455:
	.dbline 1434
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L457
X362:
	lds R24,_audio_source_max
	cpi R24,7
	brne L457
X363:
	.dbline 1434
	.dbline 1435
; 		 	  source = SET2_SDI12;
	ldi R24,20
	sts _source,R24
	.dbline 1436
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1437
; 			  }
	xjmp L281
L457:
	.dbline 1438
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L459
X364:
	.dbline 1438
	.dbline 1439
; 		 	  source = SET2_AES110;
	ldi R24,19
	sts _source,R24
	.dbline 1440
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1441
; 			  }
	xjmp L281
L459:
	.dbline 1442
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L461
X365:
	.dbline 1442
	.dbline 1443
; 		 	  source = SET2_AES75;
	ldi R24,18
	sts _source,R24
	.dbline 1444
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1445
; 			  }
	xjmp L281
L461:
	.dbline 1446
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L463
X366:
	lds R24,_analog_available
	cpi R24,1
	brne L463
X367:
	.dbline 1446
	.dbline 1447
; 		 	  source = SET2_ANALOG;
	ldi R24,17
	sts _source,R24
	.dbline 1448
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1449
; 			  }
	xjmp L281
L463:
	.dbline 1450
; 		 else{
	.dbline 1451
; 		 	  source = SET1_SDI78;
	ldi R24,16
	sts _source,R24
	.dbline 1452
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 1453
; 			  }
	.dbline 1454
; 		 break;
	xjmp L281
L465:
	.dbline 1459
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
	.dbline 1459
	.dbline 1460
; 		 	  source = SET2_SDI78;
	ldi R24,23
	sts _source,R24
	.dbline 1461
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1462
; 			  }
	xjmp L281
L466:
	.dbline 1463
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L468
X370:
	lds R24,_audio_source_max
	cpi R24,7
	brne L468
X371:
	.dbline 1463
	.dbline 1464
; 		 	  source = SET2_SDI56;
	ldi R24,22
	sts _source,R24
	.dbline 1465
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1466
; 			  }
	xjmp L281
L468:
	.dbline 1469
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
	.dbline 1469
	.dbline 1470
; 		 	  source = SET2_SDI34;
	ldi R24,21
	sts _source,R24
	.dbline 1471
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1472
; 			  }
	xjmp L281
L470:
	.dbline 1474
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
	.dbline 1474
	.dbline 1475
; 		 	  source = SET2_SDI12;
	ldi R24,20
	sts _source,R24
	.dbline 1476
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1477
; 			  }
	xjmp L281
L472:
	.dbline 1478
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L474
X376:
	.dbline 1478
	.dbline 1479
; 		 	  source = SET2_AES110;
	ldi R24,19
	sts _source,R24
	.dbline 1480
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1481
; 			  }
	xjmp L281
L474:
	.dbline 1482
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L476
X377:
	.dbline 1482
	.dbline 1483
; 		 	  source = SET2_AES75;
	ldi R24,18
	sts _source,R24
	.dbline 1484
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1485
; 			  }
	xjmp L281
L476:
	.dbline 1486
; 		 else{
	.dbline 1487
; 		 	  source = SET2_ANALOG;
	ldi R24,17
	sts _source,R24
	.dbline 1488
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1489
; 			  }
	.dbline 1490
; 		 break;
	xjmp L281
L478:
	.dbline 1493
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
	.dbline 1493
	.dbline 1494
; 		 	  source = SET3_ANALOG;
	ldi R24,24
	sts _source,R24
	.dbline 1495
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1496
; 			  }
	xjmp L281
L479:
	.dbline 1498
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
	.dbline 1498
	.dbline 1499
; 		 	  source = SET2_SDI78;
	ldi R24,23
	sts _source,R24
	.dbline 1500
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1501
; 			  }
	xjmp L281
L481:
	.dbline 1502
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L483
X382:
	lds R24,_audio_source_max
	cpi R24,7
	brne L483
X383:
	.dbline 1502
	.dbline 1503
; 		 	  source = SET2_SDI56;
	ldi R24,22
	sts _source,R24
	.dbline 1504
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1505
; 			  }
	xjmp L281
L483:
	.dbline 1508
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
	.dbline 1508
	.dbline 1509
; 		 	  source = SET2_SDI34;
	ldi R24,21
	sts _source,R24
	.dbline 1510
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1511
; 			  }
	xjmp L281
L485:
	.dbline 1513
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
	.dbline 1513
	.dbline 1514
; 		 	  source = SET2_SDI12;
	ldi R24,20
	sts _source,R24
	.dbline 1515
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1516
; 			  }
	xjmp L281
L487:
	.dbline 1517
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L489
X388:
	.dbline 1517
	.dbline 1518
; 		 	  source = SET2_AES110;
	ldi R24,19
	sts _source,R24
	.dbline 1519
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1520
; 			  }
	xjmp L281
L489:
	.dbline 1521
; 		 else{
	.dbline 1522
; 		 	  source = SET2_AES75;
	ldi R24,18
	sts _source,R24
	.dbline 1523
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1524
; 			  } 
	.dbline 1525
; 		 break;
	xjmp L281
L491:
	.dbline 1528
; 
; 	 case SET3_AES110:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L492
X389:
	.dbline 1528
	.dbline 1529
; 		 	 source = SET3_AES75;
	ldi R24,25
	sts _source,R24
	.dbline 1530
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1531
; 			 }
	xjmp L281
L492:
	.dbline 1532
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L494
X390:
	lds R24,_analog_available
	cpi R24,1
	brne L494
X391:
	.dbline 1532
	.dbline 1533
; 		 	  source = SET3_ANALOG;
	ldi R24,24
	sts _source,R24
	.dbline 1534
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1535
; 			  }
	xjmp L281
L494:
	.dbline 1537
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
	.dbline 1537
	.dbline 1538
; 		 	  source = SET2_SDI78;
	ldi R24,23
	sts _source,R24
	.dbline 1539
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1540
; 			  }
	xjmp L281
L496:
	.dbline 1541
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L498
X394:
	lds R24,_audio_source_max
	cpi R24,7
	brne L498
X395:
	.dbline 1541
	.dbline 1542
; 		 	  source = SET2_SDI56;
	ldi R24,22
	sts _source,R24
	.dbline 1543
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1544
; 			  }
	xjmp L281
L498:
	.dbline 1547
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
	.dbline 1547
	.dbline 1548
; 		 	  source = SET2_SDI34;
	ldi R24,21
	sts _source,R24
	.dbline 1549
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1550
; 			  }
	xjmp L281
L500:
	.dbline 1552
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
	.dbline 1552
	.dbline 1553
; 		 	  source = SET2_SDI12;
	ldi R24,20
	sts _source,R24
	.dbline 1554
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1555
; 			  }
	xjmp L281
L502:
	.dbline 1556
; 		 else{ 
	.dbline 1557
; 		 	   source = SET2_AES110;
	ldi R24,19
	sts _source,R24
	.dbline 1558
; 			   mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1559
; 			   }
	.dbline 1560
; 		 break;
	xjmp L281
L504:
	.dbline 1564
; 	
; 	 
; 	 case SET3_SDI12:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L505
X400:
	.dbline 1564
	.dbline 1565
; 		 	 source = SET3_AES110;
	ldi R24,26
	sts _source,R24
	.dbline 1566
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1567
; 			 }
	xjmp L281
L505:
	.dbline 1568
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L507
X401:
	.dbline 1568
	.dbline 1569
; 		 	 source = SET3_AES75;
	ldi R24,25
	sts _source,R24
	.dbline 1570
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1571
; 			 }
	xjmp L281
L507:
	.dbline 1572
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L509
X402:
	lds R24,_analog_available
	cpi R24,1
	brne L509
X403:
	.dbline 1572
	.dbline 1573
; 		 	  source = SET3_ANALOG;
	ldi R24,24
	sts _source,R24
	.dbline 1574
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1575
; 			  }
	xjmp L281
L509:
	.dbline 1577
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
	.dbline 1577
	.dbline 1578
; 		 	  source = SET2_SDI78;
	ldi R24,23
	sts _source,R24
	.dbline 1579
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1580
; 			  }
	xjmp L281
L511:
	.dbline 1582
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
	.dbline 1582
	.dbline 1583
; 		 	  source = SET2_SDI56;
	ldi R24,22
	sts _source,R24
	.dbline 1584
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1585
; 			  }
	xjmp L281
L513:
	.dbline 1588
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
	.dbline 1588
	.dbline 1589
; 		 	  source = SET2_SDI34;
	ldi R24,21
	sts _source,R24
	.dbline 1590
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1591
; 			  }
	xjmp L281
L515:
	.dbline 1592
; 		 else{
	.dbline 1593
; 		 	  source = SET2_SDI12;
	ldi R24,20
	sts _source,R24
	.dbline 1594
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1595
; 			  }
	.dbline 1596
; 		 break;
	xjmp L281
L517:
	.dbline 1600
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
	.dbline 1600
	.dbline 1601
; 		 	  source = SET3_SDI12;
	ldi R24,27
	sts _source,R24
	.dbline 1602
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1603
; 			  }
	xjmp L281
L518:
	.dbline 1604
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L520
X412:
	.dbline 1604
	.dbline 1605
; 		 	  source = SET3_AES110;
	ldi R24,26
	sts _source,R24
	.dbline 1606
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1607
; 			  }
	xjmp L281
L520:
	.dbline 1608
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L522
X413:
	.dbline 1608
	.dbline 1609
; 		 	 source = SET3_AES75;
	ldi R24,25
	sts _source,R24
	.dbline 1610
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1611
; 			 }
	xjmp L281
L522:
	.dbline 1612
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L524
X414:
	lds R24,_analog_available
	cpi R24,1
	brne L524
X415:
	.dbline 1612
	.dbline 1613
; 		 	  source = SET3_ANALOG;
	ldi R24,24
	sts _source,R24
	.dbline 1614
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1615
; 			  }
	xjmp L281
L524:
	.dbline 1617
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
	.dbline 1617
	.dbline 1618
; 		 	  source = SET2_SDI78;
	ldi R24,23
	sts _source,R24
	.dbline 1619
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1620
; 		 	  }
	xjmp L281
L526:
	.dbline 1622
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
	.dbline 1622
	.dbline 1623
; 		 	  source = SET2_SDI56;
	ldi R24,22
	sts _source,R24
	.dbline 1624
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1625
; 			  }
	xjmp L281
L528:
	.dbline 1627
; //Ali-Add End
; 		 else{
	.dbline 1628
; 		 	  source = SET2_SDI34;
	ldi R24,21
	sts _source,R24
	.dbline 1629
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1630
; 			  }
	.dbline 1631
; 		 break;
	xjmp L281
L530:
	.dbline 1634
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
	.dbline 1634
	.dbline 1635
; 		 	  source = SET3_SDI34;
	ldi R24,28
	sts _source,R24
	.dbline 1636
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1637
; 			  }
	xjmp L281
L531:
	.dbline 1638
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L533
X422:
	lds R24,_audio_source_max
	cpi R24,7
	brne L533
X423:
	.dbline 1638
	.dbline 1639
; 		 	  source = SET3_SDI12;
	ldi R24,27
	sts _source,R24
	.dbline 1640
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1641
; 			  }
	xjmp L281
L533:
	.dbline 1642
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L535
X424:
	.dbline 1642
	.dbline 1643
; 		 	  source = SET3_AES110;
	ldi R24,26
	sts _source,R24
	.dbline 1644
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1645
; 			  }
	xjmp L281
L535:
	.dbline 1646
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L537
X425:
	.dbline 1646
	.dbline 1647
; 		 	 source = SET3_AES75;
	ldi R24,25
	sts _source,R24
	.dbline 1648
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1649
; 			 }
	xjmp L281
L537:
	.dbline 1650
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L539
X426:
	lds R24,_analog_available
	cpi R24,1
	brne L539
X427:
	.dbline 1650
	.dbline 1651
; 		 	  source = SET3_ANALOG;
	ldi R24,24
	sts _source,R24
	.dbline 1652
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1653
; 			  }
	xjmp L281
L539:
	.dbline 1654
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L541
X428:
	lds R24,_audio_source_max
	cpi R24,7
	brne L541
X429:
	.dbline 1654
	.dbline 1655
; 		 	  source = SET2_SDI78;
	ldi R24,23
	sts _source,R24
	.dbline 1656
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1657
; 			  }
	xjmp L281
L541:
	.dbline 1658
; 		 else{
	.dbline 1659
; 		 	  source = SET2_SDI56;
	ldi R24,22
	sts _source,R24
	.dbline 1660
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1661
; 			  }
	.dbline 1662
; 		 break;
	xjmp L281
L543:
	.dbline 1665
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
	.dbline 1665
	.dbline 1666
; 		 	  source = SET3_SDI56;
	ldi R24,29
	sts _source,R24
	.dbline 1667
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1668
; 			  }
	xjmp L281
L544:
	.dbline 1669
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L546
X432:
	lds R24,_audio_source_max
	cpi R24,7
	brne L546
X433:
	.dbline 1669
	.dbline 1670
; 		 	  source = SET3_SDI34;
	ldi R24,28
	sts _source,R24
	.dbline 1671
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1672
; 			  }
	xjmp L281
L546:
	.dbline 1673
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L548
X434:
	lds R24,_audio_source_max
	cpi R24,7
	brne L548
X435:
	.dbline 1673
	.dbline 1674
; 		 	  source = SET3_SDI12;
	ldi R24,27
	sts _source,R24
	.dbline 1675
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1676
; 			  }
	xjmp L281
L548:
	.dbline 1677
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L550
X436:
	.dbline 1677
	.dbline 1678
; 		 	  source = SET3_AES110;
	ldi R24,26
	sts _source,R24
	.dbline 1679
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1680
; 			  }
	xjmp L281
L550:
	.dbline 1681
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L552
X437:
	.dbline 1681
	.dbline 1682
; 		 	 source = SET3_AES75;
	ldi R24,25
	sts _source,R24
	.dbline 1683
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1684
; 			 }
	xjmp L281
L552:
	.dbline 1685
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L554
X438:
	lds R24,_analog_available
	cpi R24,1
	brne L554
X439:
	.dbline 1685
	.dbline 1686
; 		 	  source = SET3_ANALOG;
	ldi R24,24
	sts _source,R24
	.dbline 1687
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 1688
; 			  }
	xjmp L281
L554:
	.dbline 1690
; 
; 		 else{
	.dbline 1691
; 		 	  source = SET2_SDI78;
	ldi R24,23
	sts _source,R24
	.dbline 1692
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 1693
; 			  }
	.dbline 1694
; 		 break;
	xjmp L281
L280:
	.dbline 1698
; //Ali-Add End		 
; 	 
; 	 default:
; 			NOP();
	nop
	.dbline 1699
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
	xcall push_xgset303C
	mov R10,R16
	.dbline -1
	.dbline 1703
; 	}
; /**************************************************************************/
; void MODE5_TRANSLATE_PUSHBUTTONS(unsigned char data1)
; {
	.dbline 1704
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
	.dbline 1704
	.dbline 1705
;  	if (input_refresh == YES){
	lds R24,_input_refresh
	cpi R24,1
	breq X708
	xjmp L559
X708:
X444:
	.dbline 1705
	.dbline 1706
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
	.dbline 1708
; 	   case SOURCE_SCREEN:			// different source inputs
; 		 activity_counter = 0;		//reset the counter for supplementary screens
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 1710
; 		 
; 		 communication_mode = SOURCE_SCREEN;
	ldi R24,1
	sts _communication_mode,R24
	.dbline 1712
; 		 
;  		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R10,1
	rjmp L567
X455:
	.dbline 1712
	.dbline 1713
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	sts _refresh,R24
	.dbline 1715
; 		 
; 			preset = 0;
	sts _preset,R2
	.dbline 1716
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1717
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1719
; 			
; 			if ((input & 0x40) == 0){
	sbrc R24,6
	rjmp L569
X456:
	.dbline 1719
	.dbline 1720
; 			   input |=  0x40;	 // turn on input 4
	ori R24,64
	sts _input,R24
	.dbline 1721
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 1722
; 			   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 1723
; 			   s_input_number = NO4;
	sts _s_input_number,R24
	.dbline 1727
; 			   //if ((source == SDI12) || (source == SDI34)){
; 			   //	  s_input_number = NO2;
; 				  
; 			}
L569:
	.dbline 1728
; 		 }
L567:
	.dbline 1730
;  		 
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R10,3
	rjmp L571
X457:
	.dbline 1730
	.dbline 1731
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1733
; 		 
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1734
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1735
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1737
; 			
; 			if ((input & 0x10) == 0){
	sbrc R24,4
	rjmp L573
X458:
	.dbline 1737
	.dbline 1738
; 			   input |= 0x10;	 // turn on input 3
	ori R24,16
	sts _input,R24
	.dbline 1739
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 1740
; 			   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 1741
; 			   s_input_number = NO3;
	sts _s_input_number,R24
	.dbline 1745
; 			   //if ((source == SDI12) || (source == SDI34)){
; 			   //	  s_input_number = NO1;
; 				  
; 			}
L573:
	.dbline 1746
; 		  }
L571:
	.dbline 1748
;  		 
; 		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R10,5
	rjmp L575
X459:
	.dbline 1748
	.dbline 1749
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1751
; 		 
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1752
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1753
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1755
; 			
; 			if ((input & 0x04) == 0){
	sbrc R24,2
	rjmp L577
X460:
	.dbline 1755
	.dbline 1756
; 			   input |= 0x04;	 // turn on input 2
	ori R24,4
	sts _input,R24
	.dbline 1757
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 1758
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 1759
; 			   s_input_number = NO2;
	sts _s_input_number,R24
	.dbline 1761
; 			   
; 			}
L577:
	.dbline 1762
; 		 }
L575:
	.dbline 1764
;  		 
; 		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R10,6
	rjmp L579
X461:
	.dbline 1764
	.dbline 1765
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1767
; 		 
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1768
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1769
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1771
; 			
; 			if ((input & 0x02) == 0){
	sbrc R24,1
	rjmp L581
X462:
	.dbline 1771
	.dbline 1772
; 			   input |= 0x02;	 // turn on input 1
	ori R24,2
	sts _input,R24
	.dbline 1773
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 1774
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 1775
; 			   s_input_number = NO1;
	sts _s_input_number,R24
	.dbline 1776
; 			}
L581:
	.dbline 1777
; 		 }
L579:
	.dbline 1781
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
	.dbline 1781
	.dbline 1782
; 			if ((data1 & 0x01) != 0){	 // preset D
	sbrs R10,0
	rjmp L585
X464:
	.dbline 1782
	.dbline 1783
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1784
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1785
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1787
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 1789
; 		 
; 		 	   if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L587
X465:
	.dbline 1789
	.dbline 1790
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 1791
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1792
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1793
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1794
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1795
; 			   	  }
L587:
	.dbline 1796
; 		 	}
L585:
	.dbline 1798
; 		 	
; 			if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R10,2
	rjmp L589
X466:
	.dbline 1798
	.dbline 1799
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1800
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1802
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1804
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 1806
; 		 
; 		 	   if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L591
X467:
	.dbline 1806
	.dbline 1807
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 1808
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1809
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1810
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1811
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1812
; 			   	  }
L591:
	.dbline 1813
; 		 	}
L589:
	.dbline 1815
; 		 	
; 			if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R10,4
	rjmp L593
X468:
	.dbline 1815
	.dbline 1816
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1817
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1819
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1821
; 		 
; 		 	   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 1823
; 		 
; 		 	   if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L595
X469:
	.dbline 1823
	.dbline 1824
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 1825
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1826
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1827
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1828
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1829
; 			   	  }
L595:
	.dbline 1830
; 		 	}
L593:
	.dbline 1832
; 		 	
; 			if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R10,7
	rjmp L597
X470:
	.dbline 1832
	.dbline 1833
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1834
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1836
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1838
; 		 
; 		 	   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 1840
; 		 
; 		 	   if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L599
X471:
	.dbline 1840
	.dbline 1841
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 1842
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1843
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1844
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1845
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1846
; 			   	  }
L599:
	.dbline 1847
; 		    }
L597:
	.dbline 1848
; 		   }
L583:
	.dbline 1850
; 		   
; 		 SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 1851
; 		 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 1853
; 		 
; 		 break;
	xjmp L564
L601:
	.dbline 1856
; 		 
; 	case PRESET_SCREEN:			// different mix inputs
; 		 activity_counter = 0;
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 1857
; 		 screen_display = PRESET_SCREEN;	 // display the source screen
	ldi R24,3
	sts _screen_display,R24
	.dbline 1860
;  		 //information_refresh = YES; // send preset information
; 		 
; 		 communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1861
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 1863
; 		 
;  		 if ((data1 & 0x01) != 0){	 // preset D
	sbrs R10,0
	rjmp L602
X472:
	.dbline 1863
	.dbline 1864
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1865
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1866
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1867
;  	   	 	   if (((input & 0x80) != 0) && (preset_selector == LEFT)){
	lds R2,_input
	sbrs R2,7
	rjmp L604
X473:
	lds R2,_preset_selector
	tst R2
	brne L604
X474:
	.dbline 1867
	.dbline 1868
; 			   	  input |=  0x80;	  	 // turn on preset D
	lds R24,_input
	ori R24,128
	sts _input,R24
	.dbline 1869
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1870
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1871
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1872
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 1873
; 			   	  }
	xjmp L605
L604:
	.dbline 1874
; 			   else if (((input & 0x80) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,7
	rjmp L606
X475:
	lds R24,_preset_selector
	cpi R24,1
	brne L606
X476:
	.dbline 1874
	.dbline 1875
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 1876
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1877
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1878
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1879
; 			   	  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1880
; 			 	  }
	xjmp L607
L606:
	.dbline 1881
; 			   else if (((input & 0x80) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,7
	rjmp L608
X477:
	lds R24,_preset_selector
	cpi R24,2
	brne L608
X478:
	.dbline 1881
	.dbline 1882
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 1883
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1884
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1885
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1886
; 			   	  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 1887
; 			 	  }
	xjmp L609
L608:
	.dbline 1888
; 			   else if (((input & 0x80) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,7
	rjmp L610
X479:
	lds R24,_preset_selector
	cpi R24,3
	brne L610
X480:
	.dbline 1888
	.dbline 1889
; 			   	  input &= ~0x80;		// turn off preset D
	mov R24,R2
	andi R24,127
	sts _input,R24
	.dbline 1890
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1891
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1892
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 1893
; 			   	  }
	xjmp L611
L610:
	.dbline 1894
; 			   else{
	.dbline 1895
; 			   	  input |=  0x80;	  	 // turn on preset D
	lds R24,_input
	ori R24,128
	sts _input,R24
	.dbline 1896
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1897
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1898
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1899
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1900
; 			   	  }
L611:
L609:
L607:
L605:
	.dbline 1901
; 		 	}
L602:
	.dbline 1902
; 		 	if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R10,2
	rjmp L612
X481:
	.dbline 1902
	.dbline 1903
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1904
; 		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1905
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1907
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
	.dbline 1907
	.dbline 1908
; 			   	  input |=  0x20;	  	 // turn on preset C
	lds R24,_input
	ori R24,32
	sts _input,R24
	.dbline 1909
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1910
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1911
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1912
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 1913
; 			   	  }
	xjmp L615
L614:
	.dbline 1914
; 			   else if (((input & 0x20) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,5
	rjmp L616
X484:
	lds R24,_preset_selector
	cpi R24,1
	brne L616
X485:
	.dbline 1914
	.dbline 1915
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 1916
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1917
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1918
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1919
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1920
; 			   	  }
	xjmp L617
L616:
	.dbline 1921
; 			   else if (((input & 0x20) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,5
	rjmp L618
X486:
	lds R24,_preset_selector
	cpi R24,2
	brne L618
X487:
	.dbline 1921
	.dbline 1922
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 1923
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1924
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1925
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1926
; 				  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 1927
; 			   	  }
	xjmp L619
L618:
	.dbline 1928
; 			   else if (((input & 0x20) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,5
	rjmp L620
X488:
	lds R24,_preset_selector
	cpi R24,3
	brne L620
X489:
	.dbline 1928
	.dbline 1929
; 			   	  input &= ~0x20;		// turn off preset C
	mov R24,R2
	andi R24,223
	sts _input,R24
	.dbline 1930
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1931
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1932
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 1933
; 			   	  }
	xjmp L621
L620:
	.dbline 1934
; 			   else{
	.dbline 1935
; 			   	  input |=  0x20;	  	 // turn on preset C
	lds R24,_input
	ori R24,32
	sts _input,R24
	.dbline 1936
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1937
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1938
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1939
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1940
; 			   	  }
L621:
L619:
L617:
L615:
	.dbline 1941
; 		 	}
L612:
	.dbline 1942
; 		 	if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R10,4
	rjmp L622
X490:
	.dbline 1942
	.dbline 1943
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1944
; 		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1945
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1947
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
	.dbline 1947
	.dbline 1948
; 			   	  input |=  0x08;	  	 // turn on preset B
	lds R24,_input
	ori R24,8
	sts _input,R24
	.dbline 1949
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1950
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1951
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1952
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 1953
; 			   	  }
	xjmp L625
L624:
	.dbline 1954
; 			   else if (((input & 0x08) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,3
	rjmp L626
X493:
	lds R24,_preset_selector
	cpi R24,1
	brne L626
X494:
	.dbline 1954
	.dbline 1955
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 1956
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1957
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1958
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1959
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1960
; 			   	  }
	xjmp L627
L626:
	.dbline 1961
; 			   else if (((input & 0x08) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,3
	rjmp L628
X495:
	lds R24,_preset_selector
	cpi R24,2
	brne L628
X496:
	.dbline 1961
	.dbline 1962
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 1963
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1964
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1965
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1966
; 				  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 1967
; 			   	  }
	xjmp L629
L628:
	.dbline 1968
; 			   else if (((input & 0x08) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,3
	rjmp L630
X497:
	lds R24,_preset_selector
	cpi R24,3
	brne L630
X498:
	.dbline 1968
	.dbline 1969
; 			   	  input &= ~0x08;		// turn off preset B
	mov R24,R2
	andi R24,247
	sts _input,R24
	.dbline 1970
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1971
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1972
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 1973
; 			   	  }
	xjmp L631
L630:
	.dbline 1974
; 			   else{
	.dbline 1975
; 			   	  input |=  0x08;	  	 // turn on preset B
	lds R24,_input
	ori R24,8
	sts _input,R24
	.dbline 1976
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1977
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1978
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1979
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1980
; 			   	  }
L631:
L629:
L627:
L625:
	.dbline 1981
; 		 	}
L622:
	.dbline 1982
; 		 	if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R10,7
	rjmp L632
X499:
	.dbline 1982
	.dbline 1983
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1984
; 		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1985
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1987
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
	.dbline 1987
	.dbline 1988
; 			   	  input |=  0x01;	  	 // turn on preset A
	lds R24,_input
	ori R24,1
	sts _input,R24
	.dbline 1989
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1990
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1991
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1992
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 1993
; 			   	  }
	xjmp L635
L634:
	.dbline 1994
; 			   else if (((input & 0x01) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,0
	rjmp L636
X502:
	lds R24,_preset_selector
	cpi R24,1
	brne L636
X503:
	.dbline 1994
	.dbline 1995
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 1996
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1997
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1998
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1999
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 2000
; 			   	  }
	xjmp L637
L636:
	.dbline 2001
; 			   else if (((input & 0x01) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,0
	rjmp L638
X504:
	lds R24,_preset_selector
	cpi R24,2
	brne L638
X505:
	.dbline 2001
	.dbline 2002
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 2003
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 2004
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2005
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2006
; 				  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 2007
; 			   	  }
	xjmp L639
L638:
	.dbline 2008
; 			   else if (((input & 0x01) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,0
	rjmp L640
X506:
	lds R24,_preset_selector
	cpi R24,3
	brne L640
X507:
	.dbline 2008
	.dbline 2009
; 			   	  input &= ~0x01;		// turn off preset A
	mov R24,R2
	andi R24,254
	sts _input,R24
	.dbline 2010
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2011
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2012
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 2013
; 			   	  }
	xjmp L641
L640:
	.dbline 2014
; 			   else{
	.dbline 2015
; 			   	  input |=  0x01;	  	 // turn on preset A
	lds R24,_input
	ori R24,1
	sts _input,R24
	.dbline 2016
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 2017
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2018
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2019
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2020
; 			   	  }
L641:
L639:
L637:
L635:
	.dbline 2021
; 		    }
L632:
	.dbline 2025
; 		 
; 		 // SOURCE CHANGES
; 		 
; 		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R10,1
	rjmp L642
X508:
	.dbline 2025
	.dbline 2027
;  	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 2028
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 2029
; 		 	preset = 0;
	sts _preset,R2
	.dbline 2030
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2031
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2032
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2034
; 		 
; 		 	communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 2036
; 		 
; 			if ((input & 0x40) == 0){
	lds R2,_input
	sbrc R2,6
	rjmp L644
X509:
	.dbline 2036
	.dbline 2037
; 			   input |=  0x40;	 // turn on input 4
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 2038
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 2039
; 			   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 2040
; 			   s_input_number = NO4;
	sts _s_input_number,R24
	.dbline 2041
; 			   }
L644:
	.dbline 2042
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2043
; 		 }
L642:
	.dbline 2044
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R10,3
	rjmp L646
X510:
	.dbline 2044
	.dbline 2046
;  	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 2047
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 2048
; 		 	preset = 0;
	sts _preset,R2
	.dbline 2049
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2050
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2051
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2053
; 		 
; 		 	communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 2055
; 		 
; 			if ((input & 0x10) == 0){
	lds R2,_input
	sbrc R2,4
	rjmp L648
X511:
	.dbline 2055
	.dbline 2056
; 			   input |= 0x10;	 // turn on input 3
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 2057
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 2058
; 			   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 2059
; 			   s_input_number = NO3;
	sts _s_input_number,R24
	.dbline 2060
; 			   }
L648:
	.dbline 2061
; 		  PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2062
; 		 }
L646:
	.dbline 2063
;  		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R10,5
	rjmp L650
X512:
	.dbline 2063
	.dbline 2065
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 2066
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 2067
; 		 	preset = 0;
	sts _preset,R2
	.dbline 2068
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2069
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2070
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2072
; 		    
; 			communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 2074
; 		 
; 			if ((input & 0x04) == 0){
	lds R2,_input
	sbrc R2,2
	rjmp L652
X513:
	.dbline 2074
	.dbline 2075
; 			   input |= 0x04;	 // turn on input 2
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 2076
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 2077
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 2078
; 			   s_input_number = NO2;
	sts _s_input_number,R24
	.dbline 2079
; 			   }
L652:
	.dbline 2080
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2081
; 		 }
L650:
	.dbline 2082
;  		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R10,6
	rjmp L654
X514:
	.dbline 2082
	.dbline 2084
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		    screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 2085
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 2086
; 		 	preset = 0;
	sts _preset,R2
	.dbline 2087
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2088
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2089
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2091
; 		 
; 		    communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 2093
; 		 
; 			if ((input & 0x02) == 0){
	lds R2,_input
	sbrc R2,1
	rjmp L656
X515:
	.dbline 2093
	.dbline 2094
; 			   input |= 0x02;	 // turn on input 1
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 2095
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 2096
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 2097
; 			   s_input_number = NO1;
	sts _s_input_number,R24
	.dbline 2098
; 			   }
L656:
	.dbline 2099
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2100
; 		 }
L654:
	.dbline 2101
; 		 SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 2102
; 	  	 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 2104
; 		 
; 		 break;
	xjmp L564
L658:
	.dbline 2107
; 	
; 	case LEFT_MIX_SCREEN:
; 		 refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2109
; 		 
; 		 communication_mode = LEFT_MIX_SCREEN;
	ldi R24,11
	sts _communication_mode,R24
	.dbline 2111
; 		 
; 		 if (preset_index == PRESETA){
	lds R2,_preset_index
	tst R2
	brne L659
X516:
	.dbline 2111
	.dbline 2112
; 			STORE_MIX_CHANNELS_VALUESA_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESA_L
	.dbline 2113
; 			REFRESH_MIX_OUTPUT_LEDSA_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSA_L
	.dbline 2114
; 			command1 = mix_channelsA_Ldata;
	lds R2,_mix_channelsA_Ldata
	sts _command1,R2
	.dbline 2115
; 			}
L659:
	.dbline 2117
; 		 
; 		 if (preset_index == PRESETB){
	lds R24,_preset_index
	cpi R24,1
	brne L661
X517:
	.dbline 2117
	.dbline 2118
; 		 	STORE_MIX_CHANNELS_VALUESB_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESB_L
	.dbline 2119
; 			REFRESH_MIX_OUTPUT_LEDSB_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSB_L
	.dbline 2120
; 			command1 = mix_channelsB_Ldata;
	lds R2,_mix_channelsB_Ldata
	sts _command1,R2
	.dbline 2121
; 			}
L661:
	.dbline 2123
; 		 
; 		 if (preset_index == PRESETC){
	lds R24,_preset_index
	cpi R24,2
	brne L663
X518:
	.dbline 2123
	.dbline 2124
; 		 	STORE_MIX_CHANNELS_VALUESC_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESC_L
	.dbline 2125
; 			REFRESH_MIX_OUTPUT_LEDSC_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSC_L
	.dbline 2126
; 			command1 = mix_channelsC_Ldata;
	lds R2,_mix_channelsC_Ldata
	sts _command1,R2
	.dbline 2127
; 			}
L663:
	.dbline 2129
; 		 
; 		 if (preset_index == PRESETD){
	lds R24,_preset_index
	cpi R24,3
	brne L665
X519:
	.dbline 2129
	.dbline 2130
; 		 	STORE_MIX_CHANNELS_VALUESD_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESD_L
	.dbline 2131
; 			REFRESH_MIX_OUTPUT_LEDSD_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSD_L
	.dbline 2132
; 			command1 = mix_channelsD_Ldata;
	lds R2,_mix_channelsD_Ldata
	sts _command1,R2
	.dbline 2133
; 			}
L665:
	.dbline 2135
; 			
; 		 user_change = YES;		   // do not show the MIX SETUP window
	ldi R24,1
	sts _user_change,R24
	.dbline 2137
; 		 		  
; 		 break;
	xjmp L564
L672:
	.dbline 2160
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
	.dbline 2162
; 		 
; 		 communication_mode = RIGHT_MIX_SCREEN;
	ldi R24,12
	sts _communication_mode,R24
	.dbline 2164
; 		 
; 		 if (preset_index == PRESETA){
	lds R2,_preset_index
	tst R2
	brne L673
X520:
	.dbline 2164
	.dbline 2165
; 			STORE_MIX_CHANNELS_VALUESA_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESA_R
	.dbline 2166
; 			REFRESH_MIX_OUTPUT_LEDSA_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSA_R
	.dbline 2167
; 			command2 = mix_channelsA_Rdata;
	lds R2,_mix_channelsA_Rdata
	sts _command2,R2
	.dbline 2168
; 			}
L673:
	.dbline 2169
; 		 if (preset_index == PRESETB){
	lds R24,_preset_index
	cpi R24,1
	brne L675
X521:
	.dbline 2169
	.dbline 2170
; 		    STORE_MIX_CHANNELS_VALUESB_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESB_R
	.dbline 2171
; 			REFRESH_MIX_OUTPUT_LEDSB_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSB_R
	.dbline 2172
; 			command2 = mix_channelsB_Rdata;
	lds R2,_mix_channelsB_Rdata
	sts _command2,R2
	.dbline 2173
; 			}
L675:
	.dbline 2174
; 		 if (preset_index == PRESETC){
	lds R24,_preset_index
	cpi R24,2
	brne L677
X522:
	.dbline 2174
	.dbline 2175
; 		 	STORE_MIX_CHANNELS_VALUESC_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESC_R
	.dbline 2176
; 			REFRESH_MIX_OUTPUT_LEDSC_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSC_R
	.dbline 2177
; 			command2 = mix_channelsC_Rdata;
	lds R2,_mix_channelsC_Rdata
	sts _command2,R2
	.dbline 2178
; 			}
L677:
	.dbline 2179
; 		 if (preset_index == PRESETD){
	lds R24,_preset_index
	cpi R24,3
	brne L679
X523:
	.dbline 2179
	.dbline 2180
; 		 	STORE_MIX_CHANNELS_VALUESD_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESD_R
	.dbline 2181
; 			REFRESH_MIX_OUTPUT_LEDSD_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSD_R
	.dbline 2182
; 			command2 = mix_channelsD_Rdata;
	lds R2,_mix_channelsD_Rdata
	sts _command2,R2
	.dbline 2183
; 			}
L679:
	.dbline 2185
; 			
; 		 user_change = YES;		   // do not show the MIX SETUP window
	ldi R24,1
	sts _user_change,R24
	.dbline 2187
; 		 		  
; 		 break;
	xjmp L564
L563:
	.dbline 2191
; 		 
; 	default:			// different source inputs
;  		 //refresh = YES;	   //you must update the screen to acknowledge the change
; 		 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 2192
; 		 activity_counter = 0;		//reset the counter for supplementary screens
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 2194
; 
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 2196
; 		 		   
; 		 if (mode5_setup != SET1){
	lds R24,_mode5_setup
	cpi R24,1
	brne X718
	xjmp L681
X718:
X524:
	.dbline 2196
	.dbline 2197
; 			if ((data1 & 0x01) != 0){	 // preset D
	sbrs R10,0
	rjmp L683
X525:
	.dbline 2197
	.dbline 2198
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2199
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2201
;  	   	 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2203
; 		 
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2204
; 		 	   if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L685
X526:
	.dbline 2204
	.dbline 2205
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 2206
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 2207
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 2208
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2209
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2210
; 			   	  }
L685:
	.dbline 2211
; 		 	}
L683:
	.dbline 2212
; 		 	if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R10,2
	rjmp L687
X527:
	.dbline 2212
	.dbline 2213
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2214
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2217
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2219
; 		 			   
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2220
; 		 	   if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L689
X528:
	.dbline 2220
	.dbline 2221
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 2222
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 2223
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 2224
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2225
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2226
; 			   	  }
L689:
	.dbline 2227
; 		 	}
L687:
	.dbline 2228
; 		 	if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R10,4
	rjmp L691
X529:
	.dbline 2228
	.dbline 2229
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2230
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2233
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2235
; 		 
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2236
; 		 	   if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L693
X530:
	.dbline 2236
	.dbline 2237
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 2238
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 2239
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 2240
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2241
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2242
; 			   	  }
L693:
	.dbline 2243
; 		 	}
L691:
	.dbline 2244
; 		 	if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R10,7
	rjmp L695
X531:
	.dbline 2244
	.dbline 2245
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2246
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2249
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2251
; 		 
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2252
; 		 	   if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L697
X532:
	.dbline 2252
	.dbline 2253
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 2254
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 2255
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2256
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2257
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2258
; 			   	  }
L697:
	.dbline 2259
; 		    }
L695:
	.dbline 2260
;  		  }
L681:
	.dbline 2262
; 		  
; 		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R10,1
	rjmp L699
X533:
	.dbline 2262
	.dbline 2263
;  	   	 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2266
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2267
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2268
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2269
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2271
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2273
; 		    
; 			if ((input & 0x40) == 0){
	lds R2,_input
	sbrc R2,6
	rjmp L701
X534:
	.dbline 2273
	.dbline 2274
; 			   input |=  0x40;	 // turn on input 4
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 2275
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 2276
; 			   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 2277
; 			   s_input_number = NO4;
	sts _s_input_number,R24
	.dbline 2278
; 			   }
L701:
	.dbline 2279
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2280
; 		 }
L699:
	.dbline 2281
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R10,3
	rjmp L703
X535:
	.dbline 2281
	.dbline 2282
;  	   	 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2284
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2288
; 						
; 			//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2289
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2290
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2291
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2292
; 		 	if ((input & 0x10) == 0){
	lds R2,_input
	sbrc R2,4
	rjmp L705
X536:
	.dbline 2292
	.dbline 2293
; 			   input |= 0x10;	 // turn on input 3
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 2294
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 2295
; 			   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 2296
; 			   s_input_number = NO3;
	sts _s_input_number,R24
	.dbline 2297
; 			   }
L705:
	.dbline 2298
; 		  PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2299
; 		 }
L703:
	.dbline 2300
;  		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R10,5
	rjmp L707
X537:
	.dbline 2300
	.dbline 2301
; 		 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2303
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2307
; 			
; 			//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2308
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2309
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2310
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2311
; 		 	if ((input & 0x04) == 0){
	lds R2,_input
	sbrc R2,2
	rjmp L709
X538:
	.dbline 2311
	.dbline 2312
; 			   input |= 0x04;	 // turn on input 2
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 2313
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 2314
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 2315
; 			   s_input_number = NO2;
	sts _s_input_number,R24
	.dbline 2316
; 			   }
L709:
	.dbline 2317
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2318
; 		 }
L707:
	.dbline 2319
;  		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R10,6
	rjmp L711
X539:
	.dbline 2319
	.dbline 2320
; 		 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2322
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2326
; 			
; 			//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		    //screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2327
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2328
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2329
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2330
; 		    if ((input & 0x02) == 0){
	lds R2,_input
	sbrc R2,1
	rjmp L713
X540:
	.dbline 2330
	.dbline 2331
; 			   input |= 0x02;	 // turn on input 1
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 2332
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 2333
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 2334
; 			   s_input_number = NO1;
	sts _s_input_number,R24
	.dbline 2335
; 			   }
L713:
	.dbline 2336
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2337
; 		 }
L711:
	.dbline 2338
; 	  SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 2339
; 	  PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 2340
; 	  }
L564:
	.dbline 2341
;  	 PORTA = OUTPUT_LEDS(input, 0xFF);
	ldi R18,255
	lds R16,_input
	xcall _OUTPUT_LEDS
	out 0x1b,R16
	.dbline 2342
; 	 input_refresh = NO;
	clr R2
	sts _input_refresh,R2
	.dbline 2343
;  	 }
	.dbline 2344
;    }
	xjmp L559
L558:
	.dbline 2346
;   
;  else if (mode5_setup == SET1){
	lds R24,_mode5_setup
	cpi R24,1
	breq X719
	xjmp L717
X719:
X541:
	.dbline 2346
	.dbline 2347
;   if (input_refresh == YES){
	lds R24,_input_refresh
	cpi R24,1
	breq X720
	xjmp L719
X720:
X542:
	.dbline 2347
	.dbline 2348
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
	.dbline 2351
; 	case SOURCE_SCREEN:			// different source inputs
; 		 //screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 activity_counter = 0;		//reset the counter for supplementary screens
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 2353
; 		 
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 2355
; 		 
;  		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R10,1
	rjmp L725
X553:
	.dbline 2355
	.dbline 2356
;  	   	 	preset = 0;
	sts _preset,R2
	.dbline 2357
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2358
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2360
; 			
; 			if ((input & 0x40) == 0){
	sbrc R24,6
	rjmp L727
X554:
	.dbline 2360
	.dbline 2361
; 			   input |=  0x40;	 // turn on input 4
	ori R24,64
	sts _input,R24
	.dbline 2362
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 2363
; 			   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 2364
; 			   s_input_number = NO4;
	sts _s_input_number,R24
	.dbline 2368
; 			   //if ((source == SDI12) || (source == SDI34)){
; 			   //	  s_input_number = NO2;
; 				//  }
;     		}
L727:
	.dbline 2369
; 		 }
L725:
	.dbline 2370
;  		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R10,3
	rjmp L729
X555:
	.dbline 2370
	.dbline 2371
;  	   	 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2372
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2373
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2375
; 			
; 			if ((input & 0x10) == 0){
	sbrc R24,4
	rjmp L731
X556:
	.dbline 2375
	.dbline 2376
; 			   input |= 0x10;	 // turn on input 3
	ori R24,16
	sts _input,R24
	.dbline 2377
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 2378
; 		   	   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 2379
; 			   s_input_number = NO3;
	sts _s_input_number,R24
	.dbline 2383
; 			   //if ((source == SDI12) || (source == SDI34)){
; 			//	  s_input_number = NO1;
; 			//	  }
; 			}
L731:
	.dbline 2384
; 		  }
L729:
	.dbline 2385
;  		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R10,5
	rjmp L733
X557:
	.dbline 2385
	.dbline 2386
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2387
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2388
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2390
; 			
; 			if ((input & 0x04) == 0){
	sbrc R24,2
	rjmp L735
X558:
	.dbline 2390
	.dbline 2391
; 			   input |= 0x04;	 // turn on input 2
	ori R24,4
	sts _input,R24
	.dbline 2392
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 2393
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 2394
; 			   s_input_number = NO2;
	sts _s_input_number,R24
	.dbline 2395
; 			}
L735:
	.dbline 2396
; 		 }
L733:
	.dbline 2397
;  		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R10,6
	rjmp L737
X559:
	.dbline 2397
	.dbline 2398
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2399
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2400
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2402
; 			
; 			if ((input & 0x02) == 0){
	sbrc R24,1
	rjmp L739
X560:
	.dbline 2402
	.dbline 2403
; 			   input |= 0x02;	 // turn on input 1
	ori R24,2
	sts _input,R24
	.dbline 2404
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 2405
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 2406
; 			   s_input_number = NO1;
	sts _s_input_number,R24
	.dbline 2407
; 			}
L739:
	.dbline 2408
; 		 }
L737:
	.dbline 2414
;  		 
; 		 // PRESET CHANGES
; 		 
; 		 //if (format > PCM){
; 		    
; 			if ((data1 & 0x01) != 0){	 // preset D
	sbrs R10,0
	rjmp L741
X561:
	.dbline 2414
	.dbline 2415
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2416
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2419
;  	   	 	   //information_refresh = YES; // send preset information
; 			   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2421
; 		 
; 		 	   if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L743
X562:
	.dbline 2421
	.dbline 2422
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 2423
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 2424
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 2425
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2426
; 				  preset_index = PRESETD;
	ldi R24,3
	sts _preset_index,R24
	.dbline 2427
; 			   	  }
	xjmp L744
L743:
	.dbline 2428
; 			   else{
	.dbline 2429
; 			   	  input &= ~0x80;		// turn off preset D
	lds R24,_input
	andi R24,127
	sts _input,R24
	.dbline 2430
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2431
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2432
; 			   	  preset_index = PRESETD;
	ldi R24,3
	sts _preset_index,R24
	.dbline 2433
; 			   	  }
L744:
	.dbline 2434
; 		 	}
L741:
	.dbline 2435
; 		 	if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R10,2
	rjmp L745
X563:
	.dbline 2435
	.dbline 2436
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2437
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2440
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2442
; 		 
; 			   if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L747
X564:
	.dbline 2442
	.dbline 2443
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 2444
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 2445
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 2446
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2447
; 			   	  preset_index = PRESETC;
	ldi R24,2
	sts _preset_index,R24
	.dbline 2448
; 			   	  }
	xjmp L748
L747:
	.dbline 2449
; 			   else{
	.dbline 2450
; 			   	  input &= ~0x20;		// turn off preset C
	lds R24,_input
	andi R24,223
	sts _input,R24
	.dbline 2451
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2452
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2453
; 			   	  preset_index = PRESETC;
	ldi R24,2
	sts _preset_index,R24
	.dbline 2454
; 			   	  }
L748:
	.dbline 2455
; 		 	}
L745:
	.dbline 2456
; 		 	if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R10,4
	rjmp L749
X565:
	.dbline 2456
	.dbline 2457
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2458
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2461
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2463
; 		 
; 			   if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L751
X566:
	.dbline 2463
	.dbline 2464
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 2465
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 2466
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 2467
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2468
; 			   	  preset_index = PRESETB;
	ldi R24,1
	sts _preset_index,R24
	.dbline 2469
; 			   	  }
	xjmp L752
L751:
	.dbline 2470
; 			   else{
	.dbline 2471
; 			   	  input &= ~0x08;		// turn off preset B
	lds R24,_input
	andi R24,247
	sts _input,R24
	.dbline 2472
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2473
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2474
; 			   	  preset_index = PRESETB;
	ldi R24,1
	sts _preset_index,R24
	.dbline 2475
; 			   	  }
L752:
	.dbline 2476
; 		 	}
L749:
	.dbline 2477
; 		 	if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R10,7
	rjmp L753
X567:
	.dbline 2477
	.dbline 2478
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2479
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2482
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2484
; 		 
; 			   if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L755
X568:
	.dbline 2484
	.dbline 2485
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 2486
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 2487
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2488
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2489
; 			   	  preset_index = PRESETA;
	clr R2
	sts _preset_index,R2
	.dbline 2490
; 			   	  }
	xjmp L756
L755:
	.dbline 2491
; 			   else{
	.dbline 2492
; 			   	  input &= ~0x01;		// turn off preset A
	lds R24,_input
	andi R24,254
	sts _input,R24
	.dbline 2493
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2494
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2495
; 			   	  preset_index = PRESETA;
	sts _preset_index,R2
	.dbline 2496
; 			   	  }
L756:
	.dbline 2497
; 		    }
L753:
	.dbline 2499
; 			
; 		 SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 2500
; 		 break;
	xjmp L722
L757:
	.dbline 2503
; 			 
; 	case PRESET_SCREEN:			// different mix inputs
; 		 activity_counter = 0;
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 2504
; 		 screen_display = PRESET_SCREEN;	 // display the source screen
	ldi R24,3
	sts _screen_display,R24
	.dbline 2508
;  		 //refresh = YES;	   //you must update the screen to acknowledge the change
; 		 //information_refresh = YES; // send preset information
; 		 
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 2509
; 		 communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2511
; 		 
;  		 if ((data1 & 0x01) != 0){	// preset D
	sbrs R10,0
	rjmp L758
X569:
	.dbline 2511
	.dbline 2512
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2513
; 		    if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L760
X570:
	.dbline 2513
	.dbline 2514
; 			   input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 2515
; 			   input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 2516
; 			   preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 2517
; 			   preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2518
; 			   preset_index = PRESETD;
	ldi R24,3
	sts _preset_index,R24
	.dbline 2519
; 			   }
	xjmp L761
L760:
	.dbline 2520
; 			else{
	.dbline 2521
; 			   input &= ~0x80;		// turn off preset D
	lds R24,_input
	andi R24,127
	sts _input,R24
	.dbline 2522
; 			   preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2523
; 			   preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2524
; 			   preset_index = PRESETD;
	ldi R24,3
	sts _preset_index,R24
	.dbline 2525
; 			   }
L761:
	.dbline 2526
; 		 }
L758:
	.dbline 2527
;  		 if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R10,2
	rjmp L762
X571:
	.dbline 2527
	.dbline 2528
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2529
; 		    if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L764
X572:
	.dbline 2529
	.dbline 2530
; 			   input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 2531
; 			   input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 2532
; 			   preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 2533
; 			   preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2534
; 			   preset_index = PRESETC;
	ldi R24,2
	sts _preset_index,R24
	.dbline 2535
; 			   }
	xjmp L765
L764:
	.dbline 2536
; 			else{
	.dbline 2537
; 			   input &= ~0x20;		// turn off preset C
	lds R24,_input
	andi R24,223
	sts _input,R24
	.dbline 2538
; 			   preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2539
; 			   preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2540
; 			   preset_index = PRESETC;
	ldi R24,2
	sts _preset_index,R24
	.dbline 2541
; 			   }
L765:
	.dbline 2542
; 		 }
L762:
	.dbline 2543
;  		 if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R10,4
	rjmp L766
X573:
	.dbline 2543
	.dbline 2544
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2545
; 		    if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L768
X574:
	.dbline 2545
	.dbline 2546
; 			   input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 2547
; 			   input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 2548
; 			   preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 2549
; 			   preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2550
; 			   preset_index = PRESETB;
	ldi R24,1
	sts _preset_index,R24
	.dbline 2551
; 			   }
	xjmp L769
L768:
	.dbline 2552
; 			else{
	.dbline 2553
; 			   input &= ~0x08; 		// turn off preset B
	lds R24,_input
	andi R24,247
	sts _input,R24
	.dbline 2554
; 			   preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2555
; 			   preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2556
; 			   preset_index = PRESETB;
	ldi R24,1
	sts _preset_index,R24
	.dbline 2557
; 			   }
L769:
	.dbline 2558
; 		 }
L766:
	.dbline 2559
;  		 if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R10,7
	rjmp L770
X575:
	.dbline 2559
	.dbline 2560
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2561
; 		    if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L772
X576:
	.dbline 2561
	.dbline 2562
; 			   input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 2563
; 			   input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 2564
; 			   preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2565
; 			   preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2566
; 			   preset_index = PRESETA;
	clr R2
	sts _preset_index,R2
	.dbline 2567
; 			   }
	xjmp L773
L772:
	.dbline 2568
; 			else{
	.dbline 2569
; 			   input &= ~0x01;		// turn off preset A
	lds R24,_input
	andi R24,254
	sts _input,R24
	.dbline 2570
; 			   preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2571
; 			   preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2572
; 			   preset_index = PRESETA;
	sts _preset_index,R2
	.dbline 2573
; 			   }
L773:
	.dbline 2574
; 		 }
L770:
	.dbline 2578
; 		 
; 		 // SOURCE CHANGES
; 		 
; 		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R10,1
	rjmp L774
X577:
	.dbline 2578
	.dbline 2580
;  	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 2582
; 		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2584
; 		    
; 			communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 2586
; 		 
; 			if ((input & 0x40) == 0){
	lds R2,_input
	sbrc R2,6
	rjmp L776
X578:
	.dbline 2586
	.dbline 2587
; 			   input |=  0x40;	 // turn on input 4
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 2588
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 2589
; 		   	   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 2590
; 			   s_input_number = NO4;
	sts _s_input_number,R24
	.dbline 2594
; 			   //if ((source == SDI12) || (source == SDI34)){
; 			//	  s_input_number = NO2;
; 				//  }
; 			   }
L776:
	.dbline 2595
; 		 }
L774:
	.dbline 2596
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R10,3
	rjmp L778
X579:
	.dbline 2596
	.dbline 2598
;  	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 2600
; 		 	
; 			communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 2603
; 		 
; 			//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2604
; 		    if ((input & 0x10) == 0){
	lds R2,_input
	sbrc R2,4
	rjmp L780
X580:
	.dbline 2604
	.dbline 2605
; 			   input |= 0x10;	 // turn on input 3
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 2606
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 2607
; 		   	   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 2608
; 			   s_input_number = NO3;
	sts _s_input_number,R24
	.dbline 2612
; 			   //if ((source == SDI12) || (source == SDI34)){
; 				//  s_input_number = NO1;
; 				 // }
; 			   }
L780:
	.dbline 2613
; 		  }
L778:
	.dbline 2614
;  		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R10,5
	rjmp L782
X581:
	.dbline 2614
	.dbline 2616
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 2618
; 		 	
; 			communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 2621
; 		 
; 			//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2622
; 		    if ((input & 0x04) == 0){
	lds R2,_input
	sbrc R2,2
	rjmp L784
X582:
	.dbline 2622
	.dbline 2623
; 			   input |= 0x04;	 // turn on input 2
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 2624
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 2625
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 2626
; 			   s_input_number = NO2;
	sts _s_input_number,R24
	.dbline 2627
; 			   }
L784:
	.dbline 2628
; 		 }
L782:
	.dbline 2629
;  		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R10,6
	rjmp L786
X583:
	.dbline 2629
	.dbline 2631
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		    screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 2633
; 		 	
; 			communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 2636
; 		 
; 			//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2637
; 		    if ((input & 0x02) == 0){
	lds R2,_input
	sbrc R2,1
	rjmp L788
X584:
	.dbline 2637
	.dbline 2638
; 			   input |= 0x02;	 // turn on input 1
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 2639
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 2640
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 2641
; 			   s_input_number = NO1;
	sts _s_input_number,R24
	.dbline 2642
; 			   }
L788:
	.dbline 2643
; 		 }
L786:
	.dbline 2644
; 		 SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 2645
; 		 break;
	xjmp L722
L790:
	.dbline 2648
; 	
; 	case LEFT_MIX_SCREEN:
; 		 refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2650
; 		 
; 		 communication_mode = LEFT_MIX_SCREEN;
	ldi R24,11
	sts _communication_mode,R24
	.dbline 2652
; 		 
; 		 if (preset_index == PRESETA){
	lds R2,_preset_index
	tst R2
	brne L791
X585:
	.dbline 2652
	.dbline 2653
; 			STORE_MIX_CHANNELS_VALUESA_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESA_L
	.dbline 2654
; 			REFRESH_MIX_OUTPUT_LEDSA_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSA_L
	.dbline 2655
; 			command1 = mix_channelsA_Ldata;
	lds R2,_mix_channelsA_Ldata
	sts _command1,R2
	.dbline 2656
; 			}
L791:
	.dbline 2658
; 		 
; 		 if (preset_index == PRESETB){
	lds R24,_preset_index
	cpi R24,1
	brne L793
X586:
	.dbline 2658
	.dbline 2659
; 		 	STORE_MIX_CHANNELS_VALUESB_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESB_L
	.dbline 2660
; 			REFRESH_MIX_OUTPUT_LEDSB_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSB_L
	.dbline 2661
; 			command1 = mix_channelsB_Ldata;
	lds R2,_mix_channelsB_Ldata
	sts _command1,R2
	.dbline 2662
; 			}
L793:
	.dbline 2664
; 		 
; 		 if (preset_index == PRESETC){
	lds R24,_preset_index
	cpi R24,2
	brne L795
X587:
	.dbline 2664
	.dbline 2665
; 		 	STORE_MIX_CHANNELS_VALUESC_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESC_L
	.dbline 2666
; 			REFRESH_MIX_OUTPUT_LEDSC_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSC_L
	.dbline 2667
; 			command1 = mix_channelsC_Ldata;
	lds R2,_mix_channelsC_Ldata
	sts _command1,R2
	.dbline 2668
; 			}
L795:
	.dbline 2670
; 		 
; 		 if (preset_index == PRESETD){
	lds R24,_preset_index
	cpi R24,3
	brne L797
X588:
	.dbline 2670
	.dbline 2671
; 		 	STORE_MIX_CHANNELS_VALUESD_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESD_L
	.dbline 2672
; 			REFRESH_MIX_OUTPUT_LEDSD_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSD_L
	.dbline 2673
; 			command1 = mix_channelsD_Ldata;
	lds R2,_mix_channelsD_Ldata
	sts _command1,R2
	.dbline 2674
; 			}
L797:
	.dbline 2676
; 			
; 		 user_change = YES;		   // do not show the MIX SETUP window
	ldi R24,1
	sts _user_change,R24
	.dbline 2678
; 		 		  
; 		 break;
	xjmp L722
L804:
	.dbline 2701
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
	.dbline 2703
; 		 
; 		 communication_mode = RIGHT_MIX_SCREEN;
	ldi R24,12
	sts _communication_mode,R24
	.dbline 2705
; 		 
; 		 if (preset_index == PRESETA){
	lds R2,_preset_index
	tst R2
	brne L805
X589:
	.dbline 2705
	.dbline 2706
; 			STORE_MIX_CHANNELS_VALUESA_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESA_R
	.dbline 2707
; 			REFRESH_MIX_OUTPUT_LEDSA_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSA_R
	.dbline 2708
; 			command2 = mix_channelsA_Rdata;
	lds R2,_mix_channelsA_Rdata
	sts _command2,R2
	.dbline 2709
; 			}
L805:
	.dbline 2710
; 		 if (preset_index == PRESETB){
	lds R24,_preset_index
	cpi R24,1
	brne L807
X590:
	.dbline 2710
	.dbline 2711
; 		    STORE_MIX_CHANNELS_VALUESB_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESB_R
	.dbline 2712
; 			REFRESH_MIX_OUTPUT_LEDSB_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSB_R
	.dbline 2713
; 			command2 = mix_channelsB_Rdata;
	lds R2,_mix_channelsB_Rdata
	sts _command2,R2
	.dbline 2714
; 			}
L807:
	.dbline 2715
; 		 if (preset_index == PRESETC){
	lds R24,_preset_index
	cpi R24,2
	brne L809
X591:
	.dbline 2715
	.dbline 2716
; 		 	STORE_MIX_CHANNELS_VALUESC_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESC_R
	.dbline 2717
; 			REFRESH_MIX_OUTPUT_LEDSC_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSC_R
	.dbline 2718
; 			command2 = mix_channelsC_Rdata;
	lds R2,_mix_channelsC_Rdata
	sts _command2,R2
	.dbline 2719
; 			}
L809:
	.dbline 2720
; 		 if (preset_index == PRESETD){
	lds R24,_preset_index
	cpi R24,3
	brne L811
X592:
	.dbline 2720
	.dbline 2721
; 		 	STORE_MIX_CHANNELS_VALUESD_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESD_R
	.dbline 2722
; 			REFRESH_MIX_OUTPUT_LEDSD_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSD_R
	.dbline 2723
; 			command2 = mix_channelsD_Rdata;
	lds R2,_mix_channelsD_Rdata
	sts _command2,R2
	.dbline 2724
; 			}
L811:
	.dbline 2726
; 			
; 		 user_change = YES;		   // do not show the MIX SETUP window
	ldi R24,1
	sts _user_change,R24
	.dbline 2728
; 		 		  
; 		 break;
	xjmp L722
L721:
	.dbline 2732
; 		 
; 	default:			// different source inputs
;  		 //refresh = YES;	   //you must update the screen to acknowledge the change
; 		 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 2733
; 		 activity_counter = 0;		//reset the counter for supplementary screens
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 2735
; 		 
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 2739
; 		 
; 		 //if (format > PCM){
; 		    
; 			if ((data1 & 0x01) != 0){	 // preset D
	sbrs R10,0
	rjmp L813
X593:
	.dbline 2739
	.dbline 2740
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2741
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2743
;  	   	 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2745
; 		 
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2746
; 			   information_refresh = YES; // send preset information
	sts _information_refresh,R24
	.dbline 2748
; 		 	   
; 			   if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L815
X594:
	.dbline 2748
	.dbline 2749
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 2750
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 2751
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 2752
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2753
; 			   	  preset_index = PRESETD;
	ldi R24,3
	sts _preset_index,R24
	.dbline 2755
; 				  
; 				  command1 = mix_channelsD_Ldata;
	lds R2,_mix_channelsD_Ldata
	sts _command1,R2
	.dbline 2756
; 				  command2 = mix_channelsD_Rdata;
	lds R2,_mix_channelsD_Rdata
	sts _command2,R2
	.dbline 2757
; 				  }
	xjmp L816
L815:
	.dbline 2758
; 			   else{
	.dbline 2759
; 			   	  input &= ~0x80;		// turn off preset D
	lds R24,_input
	andi R24,127
	sts _input,R24
	.dbline 2760
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2761
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2762
; 			   	  screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2763
; 		 	   	  screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2765
; 				  
; 				  communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2767
; 		 
; 				  }
L816:
	.dbline 2768
; 		 	}
L813:
	.dbline 2769
; 		 	if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R10,2
	rjmp L817
X595:
	.dbline 2769
	.dbline 2770
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2771
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2772
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2773
; 		   	   information_refresh = YES; // send preset information
	sts _information_refresh,R24
	.dbline 2775
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 2776
; 		 	   communication_refresh = YES;
	ldi R24,1
	sts _communication_refresh,R24
	.dbline 2778
; 			   
; 			   if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L819
X596:
	.dbline 2778
	.dbline 2779
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 2780
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 2781
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 2782
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2783
; 			   	  preset_index = PRESETC;
	ldi R24,2
	sts _preset_index,R24
	.dbline 2785
; 				  
; 				  command1 = mix_channelsC_Ldata;
	lds R2,_mix_channelsC_Ldata
	sts _command1,R2
	.dbline 2786
; 				  command2 = mix_channelsC_Rdata;
	lds R2,_mix_channelsC_Rdata
	sts _command2,R2
	.dbline 2787
; 				  }
	xjmp L820
L819:
	.dbline 2788
; 			   else{
	.dbline 2789
; 			   	  input &= ~0x20;		// turn off preset C
	lds R24,_input
	andi R24,223
	sts _input,R24
	.dbline 2790
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2791
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2792
; 			   	  screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2793
; 		 	   	  screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2795
; 				  
; 				  communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2797
; 		 	   
; 				  }
L820:
	.dbline 2798
; 		 	}
L817:
	.dbline 2799
; 		 	if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R10,4
	rjmp L821
X597:
	.dbline 2799
	.dbline 2800
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2801
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2802
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2803
; 		 	   information_refresh = YES; // send preset information
	sts _information_refresh,R24
	.dbline 2805
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 2806
; 		 	   communication_refresh = YES;
	ldi R24,1
	sts _communication_refresh,R24
	.dbline 2808
; 			   
; 			   if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L823
X598:
	.dbline 2808
	.dbline 2809
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 2810
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 2811
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 2812
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2813
; 			   	  preset_index = PRESETB;
	ldi R24,1
	sts _preset_index,R24
	.dbline 2815
; 				  
; 				  command1 = mix_channelsB_Ldata;
	lds R2,_mix_channelsB_Ldata
	sts _command1,R2
	.dbline 2816
; 				  command2 = mix_channelsB_Rdata;
	lds R2,_mix_channelsB_Rdata
	sts _command2,R2
	.dbline 2817
; 				  }
	xjmp L824
L823:
	.dbline 2818
; 			   else{
	.dbline 2819
; 			   	  input &= ~0x08;		// turn off preset B
	lds R24,_input
	andi R24,247
	sts _input,R24
	.dbline 2820
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2821
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2822
; 			   	  screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2823
; 		 	   	  screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2825
; 				  
; 				  communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2827
; 		 	   
; 				  }
L824:
	.dbline 2828
; 		 	}
L821:
	.dbline 2829
; 		 	if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R10,7
	rjmp L825
X599:
	.dbline 2829
	.dbline 2830
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2831
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2832
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2833
; 		 	   information_refresh = YES; // send preset information
	sts _information_refresh,R24
	.dbline 2835
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 2836
; 		 	   communication_refresh = YES;
	ldi R24,1
	sts _communication_refresh,R24
	.dbline 2838
; 			   
; 			   if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L827
X600:
	.dbline 2838
	.dbline 2839
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 2840
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 2841
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2842
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2843
; 			   	  preset_index = PRESETA;
	clr R2
	sts _preset_index,R2
	.dbline 2845
; 				  
; 				  command1 = mix_channelsA_Ldata;
	lds R2,_mix_channelsA_Ldata
	sts _command1,R2
	.dbline 2846
; 				  command2 = mix_channelsA_Rdata;
	lds R2,_mix_channelsA_Rdata
	sts _command2,R2
	.dbline 2847
; 				  }
	xjmp L828
L827:
	.dbline 2848
; 			   else{
	.dbline 2849
; 			   	  input &= ~0x01;		// turn off preset A
	lds R24,_input
	andi R24,254
	sts _input,R24
	.dbline 2850
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2851
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2852
; 			   	  screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2853
; 		 	   	  screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2855
; 				  
; 				  communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2857
; 		 	   
; 				  }
L828:
	.dbline 2858
; 		    }
L825:
	.dbline 2860
;  		 
; 		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R10,1
	rjmp L829
X601:
	.dbline 2860
	.dbline 2861
;  	   	 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2862
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2863
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2864
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2865
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2867
; 		 
; 		 	communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2869
; 			   
; 			if ((input & 0x40) == 0){
	lds R2,_input
	sbrc R2,6
	rjmp L831
X602:
	.dbline 2869
	.dbline 2870
; 			   input |=  0x40;	 // turn on input 4
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 2871
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 2872
; 		   	   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 2873
; 			   s_input_number = NO4;			   
	sts _s_input_number,R24
	.dbline 2877
; 			   //if ((source == SDI12) || (source == SDI34)){
; 				//  s_input_number = NO2;
; 				 // }
; 			   }
L831:
	.dbline 2878
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2879
; 		 }
L829:
	.dbline 2880
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R10,3
	rjmp L833
X603:
	.dbline 2880
	.dbline 2881
;  	   	 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2883
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2885
; 			
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2886
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2887
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2888
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2890
; 		 
; 			if ((input & 0x10) == 0){
	lds R2,_input
	sbrc R2,4
	rjmp L835
X604:
	.dbline 2890
	.dbline 2891
; 			   input |= 0x10;	 // turn on input 3
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 2892
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 2893
; 		   	   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 2894
; 			   s_input_number = NO3;
	sts _s_input_number,R24
	.dbline 2898
; 			   //if ((source == SDI12) || (source == SDI34)){
; 			//	  s_input_number = NO1;
; 			//	  }
; 			   }
L835:
	.dbline 2899
; 		  PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2900
; 		 }
L833:
	.dbline 2901
;  		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R10,5
	rjmp L837
X605:
	.dbline 2901
	.dbline 2902
; 		 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2904
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2906
; 			
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2907
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2908
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2909
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2911
; 		 
; 			if ((input & 0x04) == 0){
	lds R2,_input
	sbrc R2,2
	rjmp L839
X606:
	.dbline 2911
	.dbline 2912
; 			   input |= 0x04;	 // turn on input 2
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 2913
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 2914
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 2915
; 			   s_input_number = NO2;
	sts _s_input_number,R24
	.dbline 2916
; 			   }
L839:
	.dbline 2917
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2918
; 		 }
L837:
	.dbline 2919
;  		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R10,6
	rjmp L841
X607:
	.dbline 2919
	.dbline 2920
; 		 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2922
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2924
; 			
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2925
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2926
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2927
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2929
; 		 
; 			if ((input & 0x02) == 0){
	lds R2,_input
	sbrc R2,1
	rjmp L843
X608:
	.dbline 2929
	.dbline 2930
; 			   input |= 0x02;	 // turn on input 1
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 2931
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 2932
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 2933
; 			   s_input_number = NO1;
	sts _s_input_number,R24
	.dbline 2934
; 			   }
L843:
	.dbline 2935
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2936
; 		 }
L841:
	.dbline 2937
; 	  if ((screen != LEFT_MIX_SCREEN) && (screen != RIGHT_MIX_SCREEN))
	lds R20,_screen
	cpi R20,11
	breq L845
X609:
	cpi R20,12
	breq L845
X610:
	.dbline 2938
; 		SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
L845:
	.dbline 2939
; 	  }
L722:
	.dbline 2940
;      PORTA = OUTPUT_LEDS(input, 0xFF);
	ldi R18,255
	lds R16,_input
	xcall _OUTPUT_LEDS
	mov R12,R16
	out 0x1b,R16
	.dbline 2941
;      input_refresh = NO;
	clr R2
	sts _input_refresh,R2
	.dbline 2942
;      }
L719:
	.dbline 2943
;    }
L717:
L559:
	.dbline 2945
;  
;  if (mode5_setup == SET3){
	lds R24,_mode5_setup
	cpi R24,3
	breq X729
	xjmp L849
X729:
X611:
	.dbline 2945
	.dbline 2946
;  	 	if (input_refresh == YES){
	lds R24,_input_refresh
	cpi R24,1
	breq X730
	xjmp L851
X730:
X612:
	.dbline 2946
	.dbline 2947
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
	.dbline 2949
; 	   case SOURCE_SCREEN:			// different source inputs
; 		 activity_counter = 0;		//reset the counter for supplementary screens
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 2951
; 		 
; 		 communication_mode = SOURCE_SCREEN;
	ldi R24,1
	sts _communication_mode,R24
	.dbline 2953
; 		 
;  		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R10,1
	rjmp L857
X623:
	.dbline 2953
	.dbline 2954
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	sts _refresh,R24
	.dbline 2956
; 		 
; 			preset = 0;
	sts _preset,R2
	.dbline 2957
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2958
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2960
; 			
; 			if ((input & 0x40) == 0){
	sbrc R24,6
	rjmp L859
X624:
	.dbline 2960
	.dbline 2961
; 			   input |=  0x40;	 // turn on input 4
	ori R24,64
	sts _input,R24
	.dbline 2962
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 2963
; 			   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 2964
; 			}
L859:
	.dbline 2965
; 		 }
L857:
	.dbline 2967
;  		 
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R10,3
	rjmp L861
X625:
	.dbline 2967
	.dbline 2968
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2970
; 		 
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2971
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2972
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2974
; 			
; 			if ((input & 0x10) == 0){
	sbrc R24,4
	rjmp L863
X626:
	.dbline 2974
	.dbline 2975
; 			   input |= 0x10;	 // turn on input 3
	ori R24,16
	sts _input,R24
	.dbline 2976
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 2977
; 			   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 2978
; 			}
L863:
	.dbline 2979
; 		  }
L861:
	.dbline 2981
;  		 
; 		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R10,5
	rjmp L865
X627:
	.dbline 2981
	.dbline 2982
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2984
; 		 
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2985
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2986
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2988
; 			
; 			if ((input & 0x04) == 0){
	sbrc R24,2
	rjmp L867
X628:
	.dbline 2988
	.dbline 2989
; 			   input |= 0x04;	 // turn on input 2
	ori R24,4
	sts _input,R24
	.dbline 2990
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 2991
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 2992
; 			}
L867:
	.dbline 2993
; 		 }
L865:
	.dbline 2995
;  		 
; 		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R10,6
	rjmp L869
X629:
	.dbline 2995
	.dbline 2996
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2998
; 		 
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2999
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 3000
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 3002
; 			
; 			if ((input & 0x02) == 0){
	sbrc R24,1
	rjmp L871
X630:
	.dbline 3002
	.dbline 3003
; 			   input |= 0x02;	 // turn on input 1
	ori R24,2
	sts _input,R24
	.dbline 3004
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 3005
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 3006
; 			}
L871:
	.dbline 3007
; 		 }
L869:
	.dbline 3013
;  		 
; 		 // PRESET CHANGES
; 		 
; 		 //if (format > PCM){
; 		    
; 			if ((data1 & 0x01) != 0){	 // preset D
	sbrs R10,0
	rjmp L873
X631:
	.dbline 3013
	.dbline 3014
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 3015
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 3016
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 3018
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 3020
; 		 
; 		 	   if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L875
X632:
	.dbline 3020
	.dbline 3021
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 3022
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 3023
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 3024
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 3025
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 3026
; 			   	  }
L875:
	.dbline 3027
; 		 	}
L873:
	.dbline 3029
; 		 	
; 			if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R10,2
	rjmp L877
X633:
	.dbline 3029
	.dbline 3030
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 3031
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 3033
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 3035
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 3037
; 		 
; 		 	   if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L879
X634:
	.dbline 3037
	.dbline 3038
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 3039
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 3040
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 3041
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 3042
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 3043
; 			   	  }
L879:
	.dbline 3044
; 		 	}
L877:
	.dbline 3046
; 		 	
; 			if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R10,4
	rjmp L881
X635:
	.dbline 3046
	.dbline 3047
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 3048
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 3050
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 3052
; 		 
; 		 	   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 3054
; 		 
; 		 	   if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L883
X636:
	.dbline 3054
	.dbline 3055
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 3056
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 3057
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 3058
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 3059
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 3060
; 			   	  }
L883:
	.dbline 3061
; 		 	}
L881:
	.dbline 3063
; 		 	
; 			if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R10,7
	rjmp L885
X637:
	.dbline 3063
	.dbline 3064
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 3065
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 3067
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 3069
; 		 
; 		 	   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 3071
; 		 
; 		 	   if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L887
X638:
	.dbline 3071
	.dbline 3072
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 3073
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 3074
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 3075
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 3076
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 3077
; 			   	  }
L887:
	.dbline 3078
; 		    }
L885:
	.dbline 3080
; 			
; 		 SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 3081
; 		 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 3083
; 		 
; 		 break;
	xjmp L854
L889:
	.dbline 3086
; 		 
; 	case PRESET_SCREEN:			// different mix inputs
; 		 activity_counter = 0;
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 3087
; 		 screen_display = PRESET_SCREEN;	 // display the source screen
	ldi R24,3
	sts _screen_display,R24
	.dbline 3090
;  		 //information_refresh = YES; // send preset information
; 		 
; 		 communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 3091
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 3093
; 		 
;  		 if ((data1 & 0x01) != 0){	 // preset D
	sbrs R10,0
	rjmp L890
X639:
	.dbline 3093
	.dbline 3094
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 3095
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 3096
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 3097
;  	   	 	   if (((input & 0x80) != 0) && (preset_selector == LEFT)){
	lds R2,_input
	sbrs R2,7
	rjmp L892
X640:
	lds R2,_preset_selector
	tst R2
	brne L892
X641:
	.dbline 3097
	.dbline 3098
; 			   	  input |=  0x80;	  	 // turn on preset D
	lds R24,_input
	ori R24,128
	sts _input,R24
	.dbline 3099
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 3100
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 3101
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 3102
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 3103
; 			   	  }
	xjmp L893
L892:
	.dbline 3104
; 			   else if (((input & 0x80) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,7
	rjmp L894
X642:
	lds R24,_preset_selector
	cpi R24,1
	brne L894
X643:
	.dbline 3104
	.dbline 3105
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 3106
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 3107
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 3108
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 3109
; 			   	  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 3110
; 			 	  }
	xjmp L895
L894:
	.dbline 3111
; 			   else if (((input & 0x80) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,7
	rjmp L896
X644:
	lds R24,_preset_selector
	cpi R24,2
	brne L896
X645:
	.dbline 3111
	.dbline 3112
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 3113
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 3114
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 3115
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 3116
; 			   	  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 3117
; 			 	  }
	xjmp L897
L896:
	.dbline 3118
; 			   else if (((input & 0x80) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,7
	rjmp L898
X646:
	lds R24,_preset_selector
	cpi R24,3
	brne L898
X647:
	.dbline 3118
	.dbline 3119
; 			   	  input &= ~0x80;		// turn off preset D
	mov R24,R2
	andi R24,127
	sts _input,R24
	.dbline 3120
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 3121
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 3122
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 3123
; 			   	  }
	xjmp L899
L898:
	.dbline 3124
; 			   else{
	.dbline 3125
; 			   	  input |=  0x80;	  	 // turn on preset D
	lds R24,_input
	ori R24,128
	sts _input,R24
	.dbline 3126
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 3127
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 3128
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 3129
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 3130
; 			   	  }
L899:
L897:
L895:
L893:
	.dbline 3131
; 		 	}
L890:
	.dbline 3132
; 		 	if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R10,2
	rjmp L900
X648:
	.dbline 3132
	.dbline 3133
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 3134
; 		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 3135
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 3137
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
	.dbline 3137
	.dbline 3138
; 			   	  input |=  0x20;	  	 // turn on preset C
	lds R24,_input
	ori R24,32
	sts _input,R24
	.dbline 3139
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 3140
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 3141
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 3142
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 3143
; 			   	  }
	xjmp L903
L902:
	.dbline 3144
; 			   else if (((input & 0x20) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,5
	rjmp L904
X651:
	lds R24,_preset_selector
	cpi R24,1
	brne L904
X652:
	.dbline 3144
	.dbline 3145
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 3146
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 3147
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 3148
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 3149
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 3150
; 			   	  }
	xjmp L905
L904:
	.dbline 3151
; 			   else if (((input & 0x20) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,5
	rjmp L906
X653:
	lds R24,_preset_selector
	cpi R24,2
	brne L906
X654:
	.dbline 3151
	.dbline 3152
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 3153
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 3154
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 3155
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 3156
; 				  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 3157
; 			   	  }
	xjmp L907
L906:
	.dbline 3158
; 			   else if (((input & 0x20) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,5
	rjmp L908
X655:
	lds R24,_preset_selector
	cpi R24,3
	brne L908
X656:
	.dbline 3158
	.dbline 3159
; 			   	  input &= ~0x20;		// turn off preset C
	mov R24,R2
	andi R24,223
	sts _input,R24
	.dbline 3160
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 3161
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 3162
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 3163
; 			   	  }
	xjmp L909
L908:
	.dbline 3164
; 			   else{
	.dbline 3165
; 			   	  input |=  0x20;	  	 // turn on preset C
	lds R24,_input
	ori R24,32
	sts _input,R24
	.dbline 3166
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 3167
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 3168
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 3169
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 3170
; 			   	  }
L909:
L907:
L905:
L903:
	.dbline 3171
; 		 	}
L900:
	.dbline 3172
; 		 	if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R10,4
	rjmp L910
X657:
	.dbline 3172
	.dbline 3173
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 3174
; 		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 3175
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 3177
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
	.dbline 3177
	.dbline 3178
; 			   	  input |=  0x08;	  	 // turn on preset B
	lds R24,_input
	ori R24,8
	sts _input,R24
	.dbline 3179
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 3180
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 3181
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 3182
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 3183
; 			   	  }
	xjmp L913
L912:
	.dbline 3184
; 			   else if (((input & 0x08) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,3
	rjmp L914
X660:
	lds R24,_preset_selector
	cpi R24,1
	brne L914
X661:
	.dbline 3184
	.dbline 3185
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 3186
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 3187
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 3188
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 3189
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 3190
; 			   	  }
	xjmp L915
L914:
	.dbline 3191
; 			   else if (((input & 0x08) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,3
	rjmp L916
X662:
	lds R24,_preset_selector
	cpi R24,2
	brne L916
X663:
	.dbline 3191
	.dbline 3192
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 3193
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 3194
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 3195
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 3196
; 				  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 3197
; 			   	  }
	xjmp L917
L916:
	.dbline 3198
; 			   else if (((input & 0x08) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,3
	rjmp L918
X664:
	lds R24,_preset_selector
	cpi R24,3
	brne L918
X665:
	.dbline 3198
	.dbline 3199
; 			   	  input &= ~0x08;		// turn off preset B
	mov R24,R2
	andi R24,247
	sts _input,R24
	.dbline 3200
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 3201
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 3202
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 3203
; 			   	  }
	xjmp L919
L918:
	.dbline 3204
; 			   else{
	.dbline 3205
; 			   	  input |=  0x08;	  	 // turn on preset B
	lds R24,_input
	ori R24,8
	sts _input,R24
	.dbline 3206
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 3207
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 3208
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 3209
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 3210
; 			   	  }
L919:
L917:
L915:
L913:
	.dbline 3211
; 		 	}
L910:
	.dbline 3212
; 		 	if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R10,7
	rjmp L920
X666:
	.dbline 3212
	.dbline 3213
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 3214
; 		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 3215
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 3217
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
	.dbline 3217
	.dbline 3218
; 			   	  input |=  0x01;	  	 // turn on preset A
	lds R24,_input
	ori R24,1
	sts _input,R24
	.dbline 3219
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 3220
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 3221
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 3222
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 3223
; 			   	  }
	xjmp L923
L922:
	.dbline 3224
; 			   else if (((input & 0x01) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,0
	rjmp L924
X669:
	lds R24,_preset_selector
	cpi R24,1
	brne L924
X670:
	.dbline 3224
	.dbline 3225
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 3226
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 3227
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 3228
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 3229
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 3230
; 			   	  }
	xjmp L925
L924:
	.dbline 3231
; 			   else if (((input & 0x01) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,0
	rjmp L926
X671:
	lds R24,_preset_selector
	cpi R24,2
	brne L926
X672:
	.dbline 3231
	.dbline 3232
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 3233
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 3234
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 3235
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 3236
; 				  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 3237
; 			   	  }
	xjmp L927
L926:
	.dbline 3238
; 			   else if (((input & 0x01) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,0
	rjmp L928
X673:
	lds R24,_preset_selector
	cpi R24,3
	brne L928
X674:
	.dbline 3238
	.dbline 3239
; 			   	  input &= ~0x01;		// turn off preset A
	mov R24,R2
	andi R24,254
	sts _input,R24
	.dbline 3240
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 3241
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 3242
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 3243
; 			   	  }
	xjmp L929
L928:
	.dbline 3244
; 			   else{
	.dbline 3245
; 			   	  input |=  0x01;	  	 // turn on preset A
	lds R24,_input
	ori R24,1
	sts _input,R24
	.dbline 3246
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 3247
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 3248
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 3249
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 3250
; 			   	  }
L929:
L927:
L925:
L923:
	.dbline 3251
; 		    }
L920:
	.dbline 3255
; 		 
; 		 // SOURCE CHANGES
; 		 
; 		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R10,1
	rjmp L930
X675:
	.dbline 3255
	.dbline 3257
;  	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 3258
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 3259
; 		 	preset = 0;
	sts _preset,R2
	.dbline 3260
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 3261
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 3262
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 3264
; 		 
; 		 	communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 3266
; 		 
; 			if ((input & 0x40) == 0){
	lds R2,_input
	sbrc R2,6
	rjmp L932
X676:
	.dbline 3266
	.dbline 3267
; 			   input |=  0x40;	 // turn on input 4
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 3268
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 3269
; 			   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 3270
; 			   }
L932:
	.dbline 3271
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 3272
; 		 }
L930:
	.dbline 3273
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R10,3
	rjmp L934
X677:
	.dbline 3273
	.dbline 3275
;  	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 3276
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 3277
; 		 	preset = 0;
	sts _preset,R2
	.dbline 3278
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 3279
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 3280
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 3282
; 		 
; 		 	communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 3284
; 		 
; 			if ((input & 0x10) == 0){
	lds R2,_input
	sbrc R2,4
	rjmp L936
X678:
	.dbline 3284
	.dbline 3285
; 			   input |= 0x10;	 // turn on input 3
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 3286
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 3287
; 			   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 3288
; 			   }
L936:
	.dbline 3289
; 		  PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 3290
; 		 }
L934:
	.dbline 3291
;  		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R10,5
	rjmp L938
X679:
	.dbline 3291
	.dbline 3293
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 3294
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 3295
; 		 	preset = 0;
	sts _preset,R2
	.dbline 3296
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 3297
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 3298
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 3300
; 		    
; 			communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 3302
; 		 
; 			if ((input & 0x04) == 0){
	lds R2,_input
	sbrc R2,2
	rjmp L940
X680:
	.dbline 3302
	.dbline 3303
; 			   input |= 0x04;	 // turn on input 2
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 3304
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 3305
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 3306
; 			   }
L940:
	.dbline 3307
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 3308
; 		 }
L938:
	.dbline 3309
;  		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R10,6
	rjmp L942
X681:
	.dbline 3309
	.dbline 3311
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		    screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 3312
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 3313
; 		 	preset = 0;
	sts _preset,R2
	.dbline 3314
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 3315
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 3316
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 3318
; 		 
; 		    communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 3320
; 		 
; 			if ((input & 0x02) == 0){
	lds R2,_input
	sbrc R2,1
	rjmp L944
X682:
	.dbline 3320
	.dbline 3321
; 			   input |= 0x02;	 // turn on input 1
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 3322
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 3323
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 3324
; 			   }
L944:
	.dbline 3325
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 3326
; 		 }
L942:
	.dbline 3327
; 		 SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 3328
; 	  	 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 3330
; 		 
; 		 break;
	xjmp L854
L946:
	.dbline 3333
; 	
; 	case LEFT_MIX_SCREEN:
; 		 refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 3335
; 		 
; 		 communication_mode = LEFT_MIX_SCREEN;
	ldi R24,11
	sts _communication_mode,R24
	.dbline 3337
; 		 
; 		 if (preset_index == PRESETA){
	lds R2,_preset_index
	tst R2
	brne L947
X683:
	.dbline 3337
	.dbline 3338
; 			STORE_MIX_CHANNELS_VALUESA_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESA_L
	.dbline 3339
; 			REFRESH_MIX_OUTPUT_LEDSA_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSA_L
	.dbline 3340
; 			command1 = mix_channelsA_Ldata;
	lds R2,_mix_channelsA_Ldata
	sts _command1,R2
	.dbline 3341
; 			}
L947:
	.dbline 3343
; 		 
; 		 if (preset_index == PRESETB){
	lds R24,_preset_index
	cpi R24,1
	brne L949
X684:
	.dbline 3343
	.dbline 3344
; 		 	STORE_MIX_CHANNELS_VALUESB_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESB_L
	.dbline 3345
; 			REFRESH_MIX_OUTPUT_LEDSB_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSB_L
	.dbline 3346
; 			command1 = mix_channelsB_Ldata;
	lds R2,_mix_channelsB_Ldata
	sts _command1,R2
	.dbline 3347
; 			}
L949:
	.dbline 3349
; 		 
; 		 if (preset_index == PRESETC){
	lds R24,_preset_index
	cpi R24,2
	brne L951
X685:
	.dbline 3349
	.dbline 3350
; 		 	STORE_MIX_CHANNELS_VALUESC_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESC_L
	.dbline 3351
; 			REFRESH_MIX_OUTPUT_LEDSC_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSC_L
	.dbline 3352
; 			command1 = mix_channelsC_Ldata;
	lds R2,_mix_channelsC_Ldata
	sts _command1,R2
	.dbline 3353
; 			}
L951:
	.dbline 3355
; 		 
; 		 if (preset_index == PRESETD){
	lds R24,_preset_index
	cpi R24,3
	brne L953
X686:
	.dbline 3355
	.dbline 3356
; 		 	STORE_MIX_CHANNELS_VALUESD_L(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESD_L
	.dbline 3357
; 			REFRESH_MIX_OUTPUT_LEDSD_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSD_L
	.dbline 3358
; 			command1 = mix_channelsD_Ldata;
	lds R2,_mix_channelsD_Ldata
	sts _command1,R2
	.dbline 3359
; 			}
L953:
	.dbline 3361
; 			
; 		 user_change = YES;		   // do not show the MIX SETUP window
	ldi R24,1
	sts _user_change,R24
	.dbline 3363
; 		 		  
; 		 break;
	xjmp L854
L960:
	.dbline 3386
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
	.dbline 3388
; 		 
; 		 communication_mode = RIGHT_MIX_SCREEN;
	ldi R24,12
	sts _communication_mode,R24
	.dbline 3390
; 		 
; 		 if (preset_index == PRESETA){
	lds R2,_preset_index
	tst R2
	brne L961
X687:
	.dbline 3390
	.dbline 3391
; 			STORE_MIX_CHANNELS_VALUESA_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESA_R
	.dbline 3392
; 			REFRESH_MIX_OUTPUT_LEDSA_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSA_R
	.dbline 3393
; 			command2 = mix_channelsA_Rdata;
	lds R2,_mix_channelsA_Rdata
	sts _command2,R2
	.dbline 3394
; 			}
L961:
	.dbline 3395
; 		 if (preset_index == PRESETB){
	lds R24,_preset_index
	cpi R24,1
	brne L963
X688:
	.dbline 3395
	.dbline 3396
; 		    STORE_MIX_CHANNELS_VALUESB_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESB_R
	.dbline 3397
; 			REFRESH_MIX_OUTPUT_LEDSB_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSB_R
	.dbline 3398
; 			command2 = mix_channelsB_Rdata;
	lds R2,_mix_channelsB_Rdata
	sts _command2,R2
	.dbline 3399
; 			}
L963:
	.dbline 3400
; 		 if (preset_index == PRESETC){
	lds R24,_preset_index
	cpi R24,2
	brne L965
X689:
	.dbline 3400
	.dbline 3401
; 		 	STORE_MIX_CHANNELS_VALUESC_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESC_R
	.dbline 3402
; 			REFRESH_MIX_OUTPUT_LEDSC_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSC_R
	.dbline 3403
; 			command2 = mix_channelsC_Rdata;
	lds R2,_mix_channelsC_Rdata
	sts _command2,R2
	.dbline 3404
; 			}
L965:
	.dbline 3405
; 		 if (preset_index == PRESETD){
	lds R24,_preset_index
	cpi R24,3
	brne L967
X690:
	.dbline 3405
	.dbline 3406
; 		 	STORE_MIX_CHANNELS_VALUESD_R(data1);
	mov R16,R10
	xcall _STORE_MIX_CHANNELS_VALUESD_R
	.dbline 3407
; 			REFRESH_MIX_OUTPUT_LEDSD_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSD_R
	.dbline 3408
; 			command2 = mix_channelsD_Rdata;
	lds R2,_mix_channelsD_Rdata
	sts _command2,R2
	.dbline 3409
; 			}
L967:
	.dbline 3411
; 			
; 		 user_change = YES;		   // do not show the MIX SETUP window
	ldi R24,1
	sts _user_change,R24
	.dbline 3413
; 		 		  
; 		 break;
	xjmp L854
L853:
	.dbline 3417
; 		 
; 	default:			// different source inputs
;  		 //refresh = YES;	   //you must update the screen to acknowledge the change
; 		 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 3418
; 		 activity_counter = 0;		//reset the counter for supplementary screens
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 3420
; 
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 3424
; 		 		   
; 		 //if (format > PCM){
; 		    
; 			if ((data1 & 0x01) != 0){	 // preset D
	sbrs R10,0
	rjmp L969
X691:
	.dbline 3424
	.dbline 3425
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 3426
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 3428
;  	   	 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 3430
; 		 
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 3431
; 		 	   if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L971
X692:
	.dbline 3431
	.dbline 3432
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 3433
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 3434
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 3435
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 3436
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 3437
; 			   	  }
L971:
	.dbline 3438
; 		 	}
L969:
	.dbline 3439
; 		 	if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R10,2
	rjmp L973
X693:
	.dbline 3439
	.dbline 3440
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 3441
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 3444
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 3446
; 		 			   
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 3447
; 		 	   if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L975
X694:
	.dbline 3447
	.dbline 3448
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 3449
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 3450
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 3451
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 3452
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 3453
; 			   	  }
L975:
	.dbline 3454
; 		 	}
L973:
	.dbline 3455
; 		 	if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R10,4
	rjmp L977
X695:
	.dbline 3455
	.dbline 3456
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 3457
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 3460
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 3462
; 		 
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 3463
; 		 	   if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L979
X696:
	.dbline 3463
	.dbline 3464
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 3465
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 3466
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 3467
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 3468
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 3469
; 			   	  }
L979:
	.dbline 3470
; 		 	}
L977:
	.dbline 3471
; 		 	if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R10,7
	rjmp L981
X697:
	.dbline 3471
	.dbline 3472
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 3473
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 3476
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 3478
; 		 
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 3479
; 		 	   if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L983
X698:
	.dbline 3479
	.dbline 3480
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 3481
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 3482
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 3483
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 3484
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 3485
; 			   	  }
L983:
	.dbline 3486
; 		    }
L981:
	.dbline 3488
;  		 
; 		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R10,1
	rjmp L985
X699:
	.dbline 3488
	.dbline 3489
;  	   	 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 3492
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 3493
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 3494
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 3495
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 3497
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 3499
; 		    
; 			if ((input & 0x40) == 0){
	lds R2,_input
	sbrc R2,6
	rjmp L987
X700:
	.dbline 3499
	.dbline 3500
; 			   input |=  0x40;	 // turn on input 4
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 3501
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 3502
; 			   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 3503
; 			   }
L987:
	.dbline 3504
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 3505
; 		 }
L985:
	.dbline 3506
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R10,3
	rjmp L989
X701:
	.dbline 3506
	.dbline 3507
;  	   	 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 3509
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 3513
; 						
; 			//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 3514
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 3515
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 3516
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 3517
; 		 	if ((input & 0x10) == 0){
	lds R2,_input
	sbrc R2,4
	rjmp L991
X702:
	.dbline 3517
	.dbline 3518
; 			   input |= 0x10;	 // turn on input 3
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 3519
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 3520
; 			   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 3521
; 			   }
L991:
	.dbline 3522
; 		  PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 3523
; 		 }
L989:
	.dbline 3524
;  		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R10,5
	rjmp L993
X703:
	.dbline 3524
	.dbline 3525
; 		 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 3527
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 3531
; 			
; 			//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 3532
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 3533
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 3534
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 3535
; 		 	if ((input & 0x04) == 0){
	lds R2,_input
	sbrc R2,2
	rjmp L995
X704:
	.dbline 3535
	.dbline 3536
; 			   input |= 0x04;	 // turn on input 2
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 3537
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 3538
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 3539
; 			   }
L995:
	.dbline 3540
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 3541
; 		 }
L993:
	.dbline 3542
;  		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R10,6
	rjmp L997
X705:
	.dbline 3542
	.dbline 3543
; 		 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 3545
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 3549
; 			
; 			//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		    //screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 3550
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 3551
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 3552
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 3553
; 		    if ((input & 0x02) == 0){
	lds R2,_input
	sbrc R2,1
	rjmp L999
X706:
	.dbline 3553
	.dbline 3554
; 			   input |= 0x02;	 // turn on input 1
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 3555
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 3556
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 3557
; 			   }
L999:
	.dbline 3558
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 3559
; 		 }
L997:
	.dbline 3560
; 	  SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 3561
; 	  PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 3562
; 	  }
L854:
	.dbline 3563
;  	 PORTA = OUTPUT_LEDS(input, 0xFF);
	ldi R18,255
	lds R16,_input
	xcall _OUTPUT_LEDS
	mov R10,R16
	out 0x1b,R16
	.dbline 3564
; 	 input_refresh = NO;
	clr R2
	sts _input_refresh,R2
	.dbline 3565
;  	 }
L851:
	.dbline 3566
;    }
L849:
	.dbline -2
L557:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r data1 10 c
	.dbend
	.dbfunc e MODE5_PRESET_SOURCES _MODE5_PRESET_SOURCES fV
	.even
_MODE5_PRESET_SOURCES::
	.dbline -1
	.dbline 3570
; }
; /*************************************************************/
; void MODE5_PRESET_SOURCES(void)
; {
	.dbline 3571
;  	if (input_number == NO1){
	lds R24,_input_number
	cpi R24,49
	brne L1004
X739:
	.dbline 3571
	.dbline 3572
; 	   *(presets + Preset_Offset - 7) = chI;
	ldi R24,73
	sts _presets+7-7,R24
	.dbline 3573
; 	   *(presets + Preset_Offset - 6) = chn;
	ldi R24,110
	sts _presets+7-6,R24
	.dbline 3574
; 	   *(presets + Preset_Offset - 5) = NO1;
	ldi R24,49
	sts _presets+7-5,R24
	.dbline 3575
; 	   }
	xjmp L1005
L1004:
	.dbline 3576
;  	else if (input_number == NO2){
	lds R24,_input_number
	cpi R24,50
	brne L1012
X740:
	.dbline 3576
	.dbline 3577
; 	   *(presets + Preset_Offset - 7) = chI;
	ldi R24,73
	sts _presets+7-7,R24
	.dbline 3578
; 	   *(presets + Preset_Offset - 6) = chn;
	ldi R24,110
	sts _presets+7-6,R24
	.dbline 3579
; 	   *(presets + Preset_Offset - 5) = NO2;
	ldi R24,50
	sts _presets+7-5,R24
	.dbline 3580
; 	   }
	xjmp L1013
L1012:
	.dbline 3581
;     else if (input_number == NO3){
	lds R24,_input_number
	cpi R24,51
	brne L1020
X741:
	.dbline 3581
	.dbline 3582
; 	   *(presets + Preset_Offset - 7) = chI;
	ldi R24,73
	sts _presets+7-7,R24
	.dbline 3583
; 	   *(presets + Preset_Offset - 6) = chn;
	ldi R24,110
	sts _presets+7-6,R24
	.dbline 3584
; 	   *(presets + Preset_Offset - 5) = NO3;
	ldi R24,51
	sts _presets+7-5,R24
	.dbline 3585
; 	   }
	xjmp L1021
L1020:
	.dbline 3586
;     else if (input_number == NO4){
	lds R24,_input_number
	cpi R24,52
	brne L1028
X742:
	.dbline 3586
	.dbline 3587
; 	   *(presets + Preset_Offset - 7) = chI;
	ldi R24,73
	sts _presets+7-7,R24
	.dbline 3588
; 	   *(presets + Preset_Offset - 6) = chn;
	ldi R24,110
	sts _presets+7-6,R24
	.dbline 3589
; 	   *(presets + Preset_Offset - 5) = NO4;
	ldi R24,52
	sts _presets+7-5,R24
	.dbline 3590
; 	   }
L1028:
L1021:
L1013:
L1005:
	.dbline 3592
; 	   
;     if ((input & PRESET_MASK) == 0){
	lds R24,_input
	andi R24,169
	breq X840
	xjmp L1036
X840:
X743:
	.dbline 3592
	.dbline 3593
;  	   *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3594
; 	   *(presets + Preset_Offset - 3) = chL;
	ldi R24,76
	sts _presets+7-3,R24
	.dbline 3595
; 	   *(presets + Preset_Offset - 2) = cho;
	ldi R24,111
	sts _presets+7-2,R24
	.dbline 3596
; 	   *(presets + Preset_Offset - 1) = chR;
	ldi R24,82
	sts _presets+7-1,R24
	.dbline 3597
; 	   *(presets + Preset_Offset - 0) = cho;
	ldi R24,111
	sts _presets+7,R24
	.dbline 3600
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
	.dbline 3600
	.dbline 3601
;  	   	  *(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 3602
; 	   	  *(InputSources + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _InputSources+1,R24
	.dbline 3603
; 	   	  *(InputSources + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _InputSources+2,R24
	.dbline 3604
;  	   	  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1053
X747:
	.dbline 3605
; 	   	  	 *(InputSources + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _InputSources+3,R24
L1053:
	.dbline 3606
; 	   	  if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1056
X748:
	.dbline 3607
; 	  	   	 *(InputSources + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _InputSources+3,R24
L1056:
	.dbline 3608
; 	   	  if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1059
X749:
	.dbline 3609
; 	   	   	 *(InputSources + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _InputSources+3,R24
L1059:
	.dbline 3611
; 	
; 	   	  *(InputSources + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _InputSources+4,R24
	.dbline 3612
; 	   	  *(InputSources + Audio_Offset + 5) = NO7;
	ldi R24,55
	sts _InputSources+5,R24
	.dbline 3613
; 	   	  *(InputSources + Audio_Offset + 6) = NO5;
	ldi R24,53
	sts _InputSources+6,R24
	.dbline 3614
;  	   	  *(InputSources + Audio_Offset + 7) = OMEGA;
	ldi R24,18
	sts _InputSources+7,R24
	.dbline 3615
; 	   	  }
	xjmp L1037
L1047:
	.dbline 3617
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
	.dbline 3617
	.dbline 3618
; 	   	  if (HD_SD == SD)
	lds R24,_HD_SD
	cpi R24,1
	brne L1069
X752:
	.dbline 3619
; 		  	 *(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	xjmp L1070
L1069:
	.dbline 3620
; 		  else if (HD_SD == HD)
	lds R2,_HD_SD
	tst R2
	brne L1071
X753:
	.dbline 3621
; 		     *(InputSources + Audio_Offset + 0) = chH;
	ldi R24,72
	sts _InputSources,R24
L1071:
L1070:
	.dbline 3622
; 		  *(InputSources + Audio_Offset + 1) = NO1;
	ldi R24,49
	sts _InputSources+1,R24
	.dbline 3623
; 		  *(InputSources + Audio_Offset + 2) = NO2;
	ldi R24,50
	sts _InputSources+2,R24
	.dbline 3624
; 		  *(InputSources + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _InputSources+3,R24
	.dbline 3626
; 
; 		  *(InputSources + Audio_Offset + 4) = SPACE;
	sts _InputSources+4,R24
	.dbline 3627
; 	   	  *(InputSources + Audio_Offset + 5) = NO1;
	ldi R24,49
	sts _InputSources+5,R24
	.dbline 3628
; 	   	  *(InputSources + Audio_Offset + 6) = DASH;
	ldi R24,45
	sts _InputSources+6,R24
	.dbline 3629
; 	   	  *(InputSources + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _InputSources+7,R24
	.dbline 3630
; 	      }
	xjmp L1037
L1066:
	.dbline 3631
; 	   else if ((source == SET2_SDI34) || (source == SET3_SDI34)){
	lds R16,_source
	cpi R16,21
	breq L1082
X754:
	cpi R16,28
	brne L1080
X755:
L1082:
	.dbline 3631
	.dbline 3632
; 	   	  if (HD_SD == SD)
	lds R24,_HD_SD
	cpi R24,1
	brne L1083
X756:
	.dbline 3633
; 		  	 *(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	xjmp L1084
L1083:
	.dbline 3634
; 		  else if (HD_SD == HD)
	lds R2,_HD_SD
	tst R2
	brne L1085
X757:
	.dbline 3635
; 		     *(InputSources + Audio_Offset + 0) = chH;
	ldi R24,72
	sts _InputSources,R24
L1085:
L1084:
	.dbline 3636
; 		  *(InputSources + Audio_Offset + 1) = NO3;
	ldi R24,51
	sts _InputSources+1,R24
	.dbline 3637
; 		  *(InputSources + Audio_Offset + 2) = NO4;
	ldi R24,52
	sts _InputSources+2,R24
	.dbline 3638
; 		  *(InputSources + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _InputSources+3,R24
	.dbline 3640
; 
; 		  *(InputSources + Audio_Offset + 4) = SPACE;
	sts _InputSources+4,R24
	.dbline 3641
; 	   	  *(InputSources + Audio_Offset + 5) = NO5;
	ldi R24,53
	sts _InputSources+5,R24
	.dbline 3642
; 	   	  *(InputSources + Audio_Offset + 6) = DASH;
	ldi R24,45
	sts _InputSources+6,R24
	.dbline 3643
; 	   	  *(InputSources + Audio_Offset + 7) = NO8;
	ldi R24,56
	sts _InputSources+7,R24
	.dbline 3644
; 	   	  }
	xjmp L1037
L1080:
	.dbline 3646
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
	.dbline 3646
	.dbline 3647
; 	   	  if (HD_SD == SD)
	lds R24,_HD_SD
	cpi R24,1
	brne L1097
X760:
	.dbline 3648
; 		  	 *(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	xjmp L1098
L1097:
	.dbline 3649
; 		  else if (HD_SD == HD)
	lds R2,_HD_SD
	tst R2
	brne L1099
X761:
	.dbline 3650
; 		     *(InputSources + Audio_Offset + 0) = chH;
	ldi R24,72
	sts _InputSources,R24
L1099:
L1098:
	.dbline 3651
; 		  *(InputSources + Audio_Offset + 1) = NO5;
	ldi R24,53
	sts _InputSources+1,R24
	.dbline 3652
; 		  *(InputSources + Audio_Offset + 2) = NO6;
	ldi R24,54
	sts _InputSources+2,R24
	.dbline 3653
; 		  *(InputSources + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _InputSources+3,R24
	.dbline 3655
; 
; 		  *(InputSources + Audio_Offset + 4) = SPACE;
	sts _InputSources+4,R24
	.dbline 3656
; 	   	  *(InputSources + Audio_Offset + 5) = NO1;
	ldi R24,49
	sts _InputSources+5,R24
	.dbline 3657
; 	   	  *(InputSources + Audio_Offset + 6) = DASH;
	ldi R24,45
	sts _InputSources+6,R24
	.dbline 3658
; 	   	  *(InputSources + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _InputSources+7,R24
	.dbline 3659
; 	   	  }
	xjmp L1037
L1094:
	.dbline 3661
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
	.dbline 3661
	.dbline 3662
; 	   	  if (HD_SD == SD)
	lds R24,_HD_SD
	cpi R24,1
	brne L1111
X764:
	.dbline 3663
; 		  	 *(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	xjmp L1112
L1111:
	.dbline 3664
; 		  else if (HD_SD == HD)
	lds R2,_HD_SD
	tst R2
	brne L1113
X765:
	.dbline 3665
; 		     *(InputSources + Audio_Offset + 0) = chH;
	ldi R24,72
	sts _InputSources,R24
L1113:
L1112:
	.dbline 3666
; 		  *(InputSources + Audio_Offset + 1) = NO7;
	ldi R24,55
	sts _InputSources+1,R24
	.dbline 3667
; 		  *(InputSources + Audio_Offset + 2) = NO8;
	ldi R24,56
	sts _InputSources+2,R24
	.dbline 3668
; 		  *(InputSources + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _InputSources+3,R24
	.dbline 3670
; 
; 		  *(InputSources + Audio_Offset + 4) = SPACE;
	sts _InputSources+4,R24
	.dbline 3671
; 	   	  *(InputSources + Audio_Offset + 5) = NO5;
	ldi R24,53
	sts _InputSources+5,R24
	.dbline 3672
; 	   	  *(InputSources + Audio_Offset + 6) = DASH;
	ldi R24,45
	sts _InputSources+6,R24
	.dbline 3673
; 	   	  *(InputSources + Audio_Offset + 7) = NO8;
	ldi R24,56
	sts _InputSources+7,R24
	.dbline 3674
; 	   	  }
	xjmp L1037
L1108:
	.dbline 3677
; //Ali-Add End
; 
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
	.dbline 3677
	.dbline 3678
;  	   		*(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 3679
; 	   		*(InputSources + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _InputSources+1,R24
	.dbline 3680
; 	   		*(InputSources + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _InputSources+2,R24
	.dbline 3681
; 	   		if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1128
X769:
	.dbline 3682
; 	   		   *(InputSources + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _InputSources+3,R24
L1128:
	.dbline 3683
; 	   		if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1131
X770:
	.dbline 3684
; 	   		   *(InputSources + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _InputSources+3,R24
L1131:
	.dbline 3685
; 	   		if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1134
X771:
	.dbline 3686
; 	   		   *(InputSources + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _InputSources+3,R24
L1134:
	.dbline 3688
; 	
; 	   		*(InputSources + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _InputSources+4,R24
	.dbline 3689
; 	   		*(InputSources + Audio_Offset + 5) = NO1;
	ldi R24,49
	sts _InputSources+5,R24
	.dbline 3690
; 	   		*(InputSources + Audio_Offset + 6) = NO1;
	sts _InputSources+6,R24
	.dbline 3691
; 	   		*(InputSources + Audio_Offset + 7) = NO0;
	ldi R24,48
	sts _InputSources+7,R24
	.dbline 3692
; 	   		}
	.dbline 3702
; 	   
; 	  
; //	   else{
; //	   	  *(InputSources + Audio_Offset + 4) = SPACE;
; //	   	  *(InputSources + Audio_Offset + 5) = NO1;
; //	   	  *(InputSources + Audio_Offset + 6) = DASH;
; //   	  *(InputSources + Audio_Offset + 7) = NO4;
; //	      }
; 		  
; 	   }
	xjmp L1037
L1036:
	.dbline 3703
;     else if (preset == chA){
	lds R24,_preset
	cpi R24,65
	breq X842
	xjmp L1141
X842:
X772:
	.dbline 3703
	.dbline 3705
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
	.dbline 3705
	.dbline 3706
; 	   	  *(InputSources + Audio_Offset + 0) = NO7;
	ldi R24,55
	sts _InputSources,R24
	.dbline 3707
; 		  *(InputSources + Audio_Offset + 1) = NO5;
	ldi R24,53
	sts _InputSources+1,R24
	.dbline 3708
; 		  *(InputSources + Audio_Offset + 2) = OMEGA;
	ldi R24,18
	sts _InputSources+2,R24
	.dbline 3709
; 		  *(InputSources + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _InputSources+3,R24
	.dbline 3710
; 		  }
	xjmp L1144
L1143:
	.dbline 3711
; 	   else if ((source == SET2_AES110) || (source == SET3_AES110)){
	lds R16,_source
	cpi R16,19
	breq L1151
X775:
	cpi R16,26
	brne L1149
X776:
L1151:
	.dbline 3711
	.dbline 3712
; 	   	  *(InputSources + Audio_Offset + 0) = NO1;
	ldi R24,49
	sts _InputSources,R24
	.dbline 3713
; 		  *(InputSources + Audio_Offset + 1) = NO1;
	sts _InputSources+1,R24
	.dbline 3714
; 		  *(InputSources + Audio_Offset + 2) = NO0;
	ldi R24,48
	sts _InputSources+2,R24
	.dbline 3715
; 		  *(InputSources + Audio_Offset + 3) = OMEGA;
	ldi R24,18
	sts _InputSources+3,R24
	.dbline 3716
; 		  }
	xjmp L1150
L1149:
	.dbline 3717
; 	   else if ((source == SET2_SDI12) || (source == SET3_SDI12)){
	lds R16,_source
	cpi R16,20
	breq L1157
X777:
	cpi R16,27
	brne L1155
X778:
L1157:
	.dbline 3717
	.dbline 3718
; 	   	  *(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 3719
; 		  *(InputSources + Audio_Offset + 1) = NO1;
	ldi R24,49
	sts _InputSources+1,R24
	.dbline 3720
; 		  *(InputSources + Audio_Offset + 2) = NO2;
	ldi R24,50
	sts _InputSources+2,R24
	.dbline 3721
; 		  *(InputSources + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _InputSources+3,R24
	.dbline 3722
; 	      }
	xjmp L1156
L1155:
	.dbline 3724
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
	.dbline 3724
	.dbline 3725
; 	   	  *(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 3726
; 		  *(InputSources + Audio_Offset + 1) = NO3;
	ldi R24,51
	sts _InputSources+1,R24
	.dbline 3727
; 		  *(InputSources + Audio_Offset + 2) = NO4;
	ldi R24,52
	sts _InputSources+2,R24
	.dbline 3728
; 		  *(InputSources + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _InputSources+3,R24
	.dbline 3729
; 	   	  }
	xjmp L1162
L1161:
	.dbline 3731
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
	.dbline 3731
	.dbline 3732
; 	   	  *(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 3733
; 		  *(InputSources + Audio_Offset + 1) = NO5;
	ldi R24,53
	sts _InputSources+1,R24
	.dbline 3734
; 		  *(InputSources + Audio_Offset + 2) = NO6;
	ldi R24,54
	sts _InputSources+2,R24
	.dbline 3735
; 		  *(InputSources + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _InputSources+3,R24
	.dbline 3736
; 	   	  }
	xjmp L1168
L1167:
	.dbline 3738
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
	.dbline 3738
	.dbline 3739
; 	   	  *(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 3740
; 		  *(InputSources + Audio_Offset + 1) = NO7;
	ldi R24,55
	sts _InputSources+1,R24
	.dbline 3741
; 		  *(InputSources + Audio_Offset + 2) = NO8;
	ldi R24,56
	sts _InputSources+2,R24
	.dbline 3742
; 		  *(InputSources + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _InputSources+3,R24
	.dbline 3743
; 	   	  }
L1173:
L1168:
L1162:
L1156:
L1150:
L1144:
	.dbline 3746
; //Ali-Add End	   
; 	   
; 	   if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L1179
X785:
	.dbline 3746
	.dbline 3747
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3748
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 3749
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 3750
; 	   	  *(presets + Preset_Offset - 1) = NO1;
	ldi R24,49
	sts _presets+7-1,R24
	.dbline 3751
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3753
; 	   
; 		  *(InputSources + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _InputSources+5,R24
	.dbline 3754
; 	   	  *(InputSources + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _InputSources+6,R24
	.dbline 3755
; 	   	  *(InputSources + Audio_Offset + 7) = NO1;
	ldi R24,49
	sts _InputSources+7,R24
	.dbline 3756
; 	   	  }
	xjmp L1142
L1179:
	.dbline 3758
; 	   
; 	   else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	brne L1193
X786:
	.dbline 3758
	.dbline 3759
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3760
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 3761
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 3762
; 	   	  *(presets + Preset_Offset - 1) = NO2;
	ldi R24,50
	sts _presets+7-1,R24
	.dbline 3763
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3765
; 	   	  
; 		  *(InputSources + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _InputSources+5,R24
	.dbline 3766
; 	   	  *(InputSources + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _InputSources+6,R24
	.dbline 3767
; 	   	  *(InputSources + Audio_Offset + 7) = NO2;
	ldi R24,50
	sts _InputSources+7,R24
	.dbline 3768
; 	   	  }
	xjmp L1142
L1193:
	.dbline 3769
; 	   else if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L1207
X787:
	.dbline 3769
	.dbline 3770
; 	      *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3771
; 	   	  *(presets + Preset_Offset - 3) = NO1;
	ldi R24,49
	sts _presets+7-3,R24
	.dbline 3772
; 	   	  *(presets + Preset_Offset - 2) = F_SLASH;
	ldi R24,47
	sts _presets+7-2,R24
	.dbline 3773
; 	   	  *(presets + Preset_Offset - 1) = NO2;
	ldi R24,50
	sts _presets+7-1,R24
	.dbline 3774
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3776
; 	   	  
; 		  *(InputSources + Audio_Offset + 5) = NO1;
	ldi R24,49
	sts _InputSources+5,R24
	.dbline 3777
; 	   	  *(InputSources + Audio_Offset + 6) = F_SLASH;
	ldi R24,47
	sts _InputSources+6,R24
	.dbline 3778
; 	   	  *(InputSources + Audio_Offset + 7) = NO2;
	ldi R24,50
	sts _InputSources+7,R24
	.dbline 3779
; 	   	  }
	xjmp L1142
L1207:
	.dbline 3780
; 	   else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X843
	xjmp L1142
X843:
X788:
	.dbline 3780
	.dbline 3781
; 	      *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3782
; 	   	  *(presets + Preset_Offset - 3) = NO1;
	ldi R24,49
	sts _presets+7-3,R24
	.dbline 3783
; 	   	  *(presets + Preset_Offset - 2) = PLUS;
	ldi R24,43
	sts _presets+7-2,R24
	.dbline 3784
; 	   	  *(presets + Preset_Offset - 1) = NO2;
	ldi R24,50
	sts _presets+7-1,R24
	.dbline 3785
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3787
; 	   	  
; 		  *(InputSources + Audio_Offset + 5) = NO1;
	ldi R24,49
	sts _InputSources+5,R24
	.dbline 3788
; 	   	  *(InputSources + Audio_Offset + 6) = PLUS;
	ldi R24,43
	sts _InputSources+6,R24
	.dbline 3789
; 	   	  *(InputSources + Audio_Offset + 7) = NO2;
	ldi R24,50
	sts _InputSources+7,R24
	.dbline 3790
; 	   	  }
	.dbline 3791
; 	   }
	xjmp L1142
L1141:
	.dbline 3792
;     else if (preset == chB){
	lds R24,_preset
	cpi R24,66
	breq X844
	xjmp L1235
X844:
X789:
	.dbline 3792
	.dbline 3793
;  	   if ((source == SET2_AES75) || (source == SET3_AES75)){
	lds R16,_source
	cpi R16,18
	breq L1239
X790:
	cpi R16,25
	brne L1237
X791:
L1239:
	.dbline 3793
	.dbline 3794
; 	   	  *(InputSources + Audio_Offset + 0) = NO7;
	ldi R24,55
	sts _InputSources,R24
	.dbline 3795
; 		  *(InputSources + Audio_Offset + 1) = NO5;
	ldi R24,53
	sts _InputSources+1,R24
	.dbline 3796
; 		  *(InputSources + Audio_Offset + 2) = OMEGA;
	ldi R24,18
	sts _InputSources+2,R24
	.dbline 3797
; 		  *(InputSources + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _InputSources+3,R24
	.dbline 3798
; 		  }
	xjmp L1238
L1237:
	.dbline 3799
; 	   else if ((source == SET2_AES110) || (source == SET3_AES110)){
	lds R16,_source
	cpi R16,19
	breq L1245
X792:
	cpi R16,26
	brne L1243
X793:
L1245:
	.dbline 3799
	.dbline 3800
; 	   	  *(InputSources + Audio_Offset + 0) = NO1;
	ldi R24,49
	sts _InputSources,R24
	.dbline 3801
; 		  *(InputSources + Audio_Offset + 1) = NO1;
	sts _InputSources+1,R24
	.dbline 3802
; 		  *(InputSources + Audio_Offset + 2) = NO0;
	ldi R24,48
	sts _InputSources+2,R24
	.dbline 3803
; 		  *(InputSources + Audio_Offset + 3) = OMEGA;
	ldi R24,18
	sts _InputSources+3,R24
	.dbline 3804
; 		  }
	xjmp L1244
L1243:
	.dbline 3805
; 	   else if ((source == SET2_SDI12) || (source == SET3_SDI12)){
	lds R16,_source
	cpi R16,20
	breq L1251
X794:
	cpi R16,27
	brne L1249
X795:
L1251:
	.dbline 3805
	.dbline 3806
; 	   	  *(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 3807
; 		  *(InputSources + Audio_Offset + 1) = NO1;
	ldi R24,49
	sts _InputSources+1,R24
	.dbline 3808
; 		  *(InputSources + Audio_Offset + 2) = NO2;
	ldi R24,50
	sts _InputSources+2,R24
	.dbline 3809
; 		  *(InputSources + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _InputSources+3,R24
	.dbline 3810
; 	      }
	xjmp L1250
L1249:
	.dbline 3811
; 	   else if ((source == SET2_SDI34) || (source == SET3_SDI34)){
	lds R16,_source
	cpi R16,21
	breq L1257
X796:
	cpi R16,28
	brne L1255
X797:
L1257:
	.dbline 3811
	.dbline 3812
; 	   	  *(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 3813
; 		  *(InputSources + Audio_Offset + 1) = NO3;
	ldi R24,51
	sts _InputSources+1,R24
	.dbline 3814
; 		  *(InputSources + Audio_Offset + 2) = NO4;
	ldi R24,52
	sts _InputSources+2,R24
	.dbline 3815
; 		  *(InputSources + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _InputSources+3,R24
	.dbline 3816
; 	   	  }
	xjmp L1256
L1255:
	.dbline 3818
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
	.dbline 3818
	.dbline 3819
; 	   	  *(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 3820
; 		  *(InputSources + Audio_Offset + 1) = NO5;
	ldi R24,53
	sts _InputSources+1,R24
	.dbline 3821
; 		  *(InputSources + Audio_Offset + 2) = NO6;
	ldi R24,54
	sts _InputSources+2,R24
	.dbline 3822
; 		  *(InputSources + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _InputSources+3,R24
	.dbline 3823
; 	   	  }
	xjmp L1262
L1261:
	.dbline 3824
; 	   else if ((source == SET2_SDI78) || (source == SET3_SDI78)){
	lds R16,_source
	cpi R16,23
	breq L1269
X800:
	cpi R16,30
	brne L1267
X801:
L1269:
	.dbline 3824
	.dbline 3825
; 	   	  *(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 3826
; 		  *(InputSources + Audio_Offset + 1) = NO7;
	ldi R24,55
	sts _InputSources+1,R24
	.dbline 3827
; 		  *(InputSources + Audio_Offset + 2) = NO8;
	ldi R24,56
	sts _InputSources+2,R24
	.dbline 3828
; 		  *(InputSources + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _InputSources+3,R24
	.dbline 3829
; 	   	  }
L1267:
L1262:
L1256:
L1250:
L1244:
L1238:
	.dbline 3832
; //Ali-Add End	   
; 	   
; 	   if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L1273
X802:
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
; 	   	  *(presets + Preset_Offset - 1) = NO3;
	ldi R24,51
	sts _presets+7-1,R24
	.dbline 3837
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3839
; 		  
; 		  *(InputSources + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _InputSources+5,R24
	.dbline 3840
; 	   	  *(InputSources + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _InputSources+6,R24
	.dbline 3841
; 	   	  *(InputSources + Audio_Offset + 7) = NO3;
	ldi R24,51
	sts _InputSources+7,R24
	.dbline 3842
; 	   	  }
	xjmp L1236
L1273:
	.dbline 3843
; 	   else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	brne L1287
X803:
	.dbline 3843
	.dbline 3844
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3845
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 3846
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 3847
; 	   	  *(presets + Preset_Offset - 1) = NO4;
	ldi R24,52
	sts _presets+7-1,R24
	.dbline 3848
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3850
; 		  
; 		  *(InputSources + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _InputSources+5,R24
	.dbline 3851
; 	   	  *(InputSources + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _InputSources+6,R24
	.dbline 3852
; 	   	  *(InputSources + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _InputSources+7,R24
	.dbline 3853
; 	   	  }
	xjmp L1236
L1287:
	.dbline 3854
; 	   else if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L1301
X804:
	.dbline 3854
	.dbline 3855
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3856
; 	   	  *(presets + Preset_Offset - 3) = NO3;
	ldi R24,51
	sts _presets+7-3,R24
	.dbline 3857
; 	   	  *(presets + Preset_Offset - 2) = F_SLASH;
	ldi R24,47
	sts _presets+7-2,R24
	.dbline 3858
; 	   	  *(presets + Preset_Offset - 1) = NO4;
	ldi R24,52
	sts _presets+7-1,R24
	.dbline 3859
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3861
; 		  
; 		  *(InputSources + Audio_Offset + 5) = NO3;
	ldi R24,51
	sts _InputSources+5,R24
	.dbline 3862
; 	   	  *(InputSources + Audio_Offset + 6) = F_SLASH;
	ldi R24,47
	sts _InputSources+6,R24
	.dbline 3863
; 	   	  *(InputSources + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _InputSources+7,R24
	.dbline 3864
; 	   	  }
	xjmp L1236
L1301:
	.dbline 3865
; 	   else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X845
	xjmp L1236
X845:
X805:
	.dbline 3865
	.dbline 3866
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3867
; 	   	  *(presets + Preset_Offset - 3) = NO3;
	ldi R24,51
	sts _presets+7-3,R24
	.dbline 3868
; 	   	  *(presets + Preset_Offset - 2) = PLUS;
	ldi R24,43
	sts _presets+7-2,R24
	.dbline 3869
; 	   	  *(presets + Preset_Offset - 1) = NO4;
	ldi R24,52
	sts _presets+7-1,R24
	.dbline 3870
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3872
; 		  
; 		  *(InputSources + Audio_Offset + 5) = NO3;
	ldi R24,51
	sts _InputSources+5,R24
	.dbline 3873
; 	   	  *(InputSources + Audio_Offset + 6) = PLUS;
	ldi R24,43
	sts _InputSources+6,R24
	.dbline 3874
; 	   	  *(InputSources + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _InputSources+7,R24
	.dbline 3875
; 	   	  }  
	.dbline 3876
; 	   }
	xjmp L1236
L1235:
	.dbline 3877
;     else if (preset == chC){
	lds R24,_preset
	cpi R24,67
	breq X846
	xjmp L1329
X846:
X806:
	.dbline 3877
	.dbline 3878
;  	   if ((source == SET2_AES75) || (source == SET3_AES75)){
	lds R16,_source
	cpi R16,18
	breq L1333
X807:
	cpi R16,25
	brne L1331
X808:
L1333:
	.dbline 3878
	.dbline 3879
; 	   	  *(InputSources + Audio_Offset + 0) = NO7;
	ldi R24,55
	sts _InputSources,R24
	.dbline 3880
; 		  *(InputSources + Audio_Offset + 1) = NO5;
	ldi R24,53
	sts _InputSources+1,R24
	.dbline 3881
; 		  *(InputSources + Audio_Offset + 2) = OMEGA;
	ldi R24,18
	sts _InputSources+2,R24
	.dbline 3882
; 		  *(InputSources + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _InputSources+3,R24
	.dbline 3883
; 		  }
	xjmp L1332
L1331:
	.dbline 3884
; 	   else if ((source == SET2_AES110) || (source == SET3_AES110)){
	lds R16,_source
	cpi R16,19
	breq L1339
X809:
	cpi R16,26
	brne L1337
X810:
L1339:
	.dbline 3884
	.dbline 3885
; 	   	  *(InputSources + Audio_Offset + 0) = NO1;
	ldi R24,49
	sts _InputSources,R24
	.dbline 3886
; 		  *(InputSources + Audio_Offset + 1) = NO1;
	sts _InputSources+1,R24
	.dbline 3887
; 		  *(InputSources + Audio_Offset + 2) = NO0;
	ldi R24,48
	sts _InputSources+2,R24
	.dbline 3888
; 		  *(InputSources + Audio_Offset + 3) = OMEGA;
	ldi R24,18
	sts _InputSources+3,R24
	.dbline 3889
; 		  }
	xjmp L1338
L1337:
	.dbline 3890
; 	   else if ((source == SET2_SDI12) || (source == SET3_SDI12)){
	lds R16,_source
	cpi R16,20
	breq L1345
X811:
	cpi R16,27
	brne L1343
X812:
L1345:
	.dbline 3890
	.dbline 3891
; 	   	  *(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 3892
; 		  *(InputSources + Audio_Offset + 1) = NO1;
	ldi R24,49
	sts _InputSources+1,R24
	.dbline 3893
; 		  *(InputSources + Audio_Offset + 2) = NO2;
	ldi R24,50
	sts _InputSources+2,R24
	.dbline 3894
; 		  *(InputSources + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _InputSources+3,R24
	.dbline 3895
; 	      }
	xjmp L1344
L1343:
	.dbline 3896
; 	   else if ((source == SET2_SDI34) || (source == SET3_SDI34)){
	lds R16,_source
	cpi R16,21
	breq L1351
X813:
	cpi R16,28
	brne L1349
X814:
L1351:
	.dbline 3896
	.dbline 3897
; 	   	  *(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 3898
; 		  *(InputSources + Audio_Offset + 1) = NO3;
	ldi R24,51
	sts _InputSources+1,R24
	.dbline 3899
; 		  *(InputSources + Audio_Offset + 2) = NO4;
	ldi R24,52
	sts _InputSources+2,R24
	.dbline 3900
; 		  *(InputSources + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _InputSources+3,R24
	.dbline 3901
; 	   	  }
	xjmp L1350
L1349:
	.dbline 3903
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
	.dbline 3903
	.dbline 3904
; 	   	  *(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 3905
; 		  *(InputSources + Audio_Offset + 1) = NO5;
	ldi R24,53
	sts _InputSources+1,R24
	.dbline 3906
; 		  *(InputSources + Audio_Offset + 2) = NO6;
	ldi R24,54
	sts _InputSources+2,R24
	.dbline 3907
; 		  *(InputSources + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _InputSources+3,R24
	.dbline 3908
; 	      }
	xjmp L1356
L1355:
	.dbline 3909
; 	   else if ((source == SET2_SDI78) || (source == SET3_SDI78)){
	lds R16,_source
	cpi R16,23
	breq L1363
X817:
	cpi R16,30
	brne L1361
X818:
L1363:
	.dbline 3909
	.dbline 3910
; 	   	  *(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 3911
; 		  *(InputSources + Audio_Offset + 1) = NO7;
	ldi R24,55
	sts _InputSources+1,R24
	.dbline 3912
; 		  *(InputSources + Audio_Offset + 2) = NO8;
	ldi R24,56
	sts _InputSources+2,R24
	.dbline 3913
; 		  *(InputSources + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _InputSources+3,R24
	.dbline 3914
; 	   	  }
L1361:
L1356:
L1350:
L1344:
L1338:
L1332:
	.dbline 3918
; 		  
; //Ali-Add End		  
; 		  
; 	   if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L1367
X819:
	.dbline 3918
	.dbline 3919
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3920
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 3921
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 3922
; 	   	  *(presets + Preset_Offset - 1) = NO5;
	ldi R24,53
	sts _presets+7-1,R24
	.dbline 3923
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3925
; 	   	  
; 		  *(InputSources + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _InputSources+5,R24
	.dbline 3926
; 	   	  *(InputSources + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _InputSources+6,R24
	.dbline 3927
; 	   	  *(InputSources + Audio_Offset + 7) = NO5;
	ldi R24,53
	sts _InputSources+7,R24
	.dbline 3928
; 	   	  }
	xjmp L1330
L1367:
	.dbline 3929
; 	   else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	brne L1381
X820:
	.dbline 3929
	.dbline 3930
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3931
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 3932
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 3933
; 	   	  *(presets + Preset_Offset - 1) = NO6;
	ldi R24,54
	sts _presets+7-1,R24
	.dbline 3934
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3936
; 	   	  
; 		  *(InputSources + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _InputSources+5,R24
	.dbline 3937
; 	   	  *(InputSources + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _InputSources+6,R24
	.dbline 3938
; 	   	  *(InputSources + Audio_Offset + 7) = NO6;
	ldi R24,54
	sts _InputSources+7,R24
	.dbline 3939
; 	   	  }
	xjmp L1330
L1381:
	.dbline 3940
; 	   else if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L1395
X821:
	.dbline 3940
	.dbline 3941
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3942
; 	   	  *(presets + Preset_Offset - 3) = NO5;
	ldi R24,53
	sts _presets+7-3,R24
	.dbline 3943
; 	   	  *(presets + Preset_Offset - 2) = F_SLASH;
	ldi R24,47
	sts _presets+7-2,R24
	.dbline 3944
; 	   	  *(presets + Preset_Offset - 1) = NO6;
	ldi R24,54
	sts _presets+7-1,R24
	.dbline 3945
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3947
; 	   	  
; 		  *(InputSources + Audio_Offset + 5) = NO5;
	ldi R24,53
	sts _InputSources+5,R24
	.dbline 3948
; 	   	  *(InputSources + Audio_Offset + 6) = F_SLASH;
	ldi R24,47
	sts _InputSources+6,R24
	.dbline 3949
; 	   	  *(InputSources + Audio_Offset + 7) = NO6;
	ldi R24,54
	sts _InputSources+7,R24
	.dbline 3950
; 	   	  }
	xjmp L1330
L1395:
	.dbline 3951
; 		else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X847
	xjmp L1330
X847:
X822:
	.dbline 3951
	.dbline 3952
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3953
; 	   	  *(presets + Preset_Offset - 3) = NO5;
	ldi R24,53
	sts _presets+7-3,R24
	.dbline 3954
; 	   	  *(presets + Preset_Offset - 2) = PLUS;
	ldi R24,43
	sts _presets+7-2,R24
	.dbline 3955
; 	   	  *(presets + Preset_Offset - 1) = NO6;
	ldi R24,54
	sts _presets+7-1,R24
	.dbline 3956
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3958
; 	   	  
; 		  *(InputSources + Audio_Offset + 5) = NO5;
	ldi R24,53
	sts _InputSources+5,R24
	.dbline 3959
; 	   	  *(InputSources + Audio_Offset + 6) = PLUS;
	ldi R24,43
	sts _InputSources+6,R24
	.dbline 3960
; 	   	  *(InputSources + Audio_Offset + 7) = NO6;
	ldi R24,54
	sts _InputSources+7,R24
	.dbline 3961
; 	   	  }
	.dbline 3962
; 		}
	xjmp L1330
L1329:
	.dbline 3963
;     else if (preset == chD){
	lds R24,_preset
	cpi R24,68
	breq X848
	xjmp L1423
X848:
X823:
	.dbline 3963
	.dbline 3964
;  	   if ((source == SET2_AES75) || (source == SET3_AES75)){
	lds R16,_source
	cpi R16,18
	breq L1427
X824:
	cpi R16,25
	brne L1425
X825:
L1427:
	.dbline 3964
	.dbline 3965
; 	   	  *(InputSources + Audio_Offset + 0) = NO7;
	ldi R24,55
	sts _InputSources,R24
	.dbline 3966
; 		  *(InputSources + Audio_Offset + 1) = NO5;
	ldi R24,53
	sts _InputSources+1,R24
	.dbline 3967
; 		  *(InputSources + Audio_Offset + 2) = OMEGA;
	ldi R24,18
	sts _InputSources+2,R24
	.dbline 3968
; 		  *(InputSources + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _InputSources+3,R24
	.dbline 3969
; 		  }
	xjmp L1426
L1425:
	.dbline 3970
; 	   else if ((source == SET2_AES110) || (source == SET3_AES110)){
	lds R16,_source
	cpi R16,19
	breq L1433
X826:
	cpi R16,26
	brne L1431
X827:
L1433:
	.dbline 3970
	.dbline 3971
; 	   	  *(InputSources + Audio_Offset + 0) = NO1;
	ldi R24,49
	sts _InputSources,R24
	.dbline 3972
; 		  *(InputSources + Audio_Offset + 1) = NO1;
	sts _InputSources+1,R24
	.dbline 3973
; 		  *(InputSources + Audio_Offset + 2) = NO0;
	ldi R24,48
	sts _InputSources+2,R24
	.dbline 3974
; 		  *(InputSources + Audio_Offset + 3) = OMEGA;
	ldi R24,18
	sts _InputSources+3,R24
	.dbline 3975
; 		  }
	xjmp L1432
L1431:
	.dbline 3976
; 	   else if ((source == SET2_SDI12) || (source == SET3_SDI12)){
	lds R16,_source
	cpi R16,20
	breq L1439
X828:
	cpi R16,27
	brne L1437
X829:
L1439:
	.dbline 3976
	.dbline 3977
; 	   	  *(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 3978
; 		  *(InputSources + Audio_Offset + 1) = NO1;
	ldi R24,49
	sts _InputSources+1,R24
	.dbline 3979
; 		  *(InputSources + Audio_Offset + 2) = NO2;
	ldi R24,50
	sts _InputSources+2,R24
	.dbline 3980
; 		  *(InputSources + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _InputSources+3,R24
	.dbline 3981
; 	      }
	xjmp L1438
L1437:
	.dbline 3982
; 	   else if ((source == SET2_SDI34) || (source == SET3_SDI34)){
	lds R16,_source
	cpi R16,21
	breq L1445
X830:
	cpi R16,28
	brne L1443
X831:
L1445:
	.dbline 3982
	.dbline 3983
; 	   	  *(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 3984
; 		  *(InputSources + Audio_Offset + 1) = NO3;
	ldi R24,51
	sts _InputSources+1,R24
	.dbline 3985
; 		  *(InputSources + Audio_Offset + 2) = NO4;
	ldi R24,52
	sts _InputSources+2,R24
	.dbline 3986
; 		  *(InputSources + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _InputSources+3,R24
	.dbline 3987
; 	   	  }
	xjmp L1444
L1443:
	.dbline 3989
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
	.dbline 3989
	.dbline 3990
; 	   	  *(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 3991
; 		  *(InputSources + Audio_Offset + 1) = NO5;
	ldi R24,53
	sts _InputSources+1,R24
	.dbline 3992
; 		  *(InputSources + Audio_Offset + 2) = NO6;
	ldi R24,54
	sts _InputSources+2,R24
	.dbline 3993
; 		  *(InputSources + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _InputSources+3,R24
	.dbline 3994
; 	   	  }
	xjmp L1450
L1449:
	.dbline 3995
; 	   else if ((source == SET2_SDI78) || (source == SET3_SDI78)){
	lds R16,_source
	cpi R16,23
	breq L1457
X834:
	cpi R16,30
	brne L1455
X835:
L1457:
	.dbline 3995
	.dbline 3996
; 	   	  *(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 3997
; 		  *(InputSources + Audio_Offset + 1) = NO7;
	ldi R24,55
	sts _InputSources+1,R24
	.dbline 3998
; 		  *(InputSources + Audio_Offset + 2) = NO8;
	ldi R24,56
	sts _InputSources+2,R24
	.dbline 3999
; 		  *(InputSources + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _InputSources+3,R24
	.dbline 4000
; 	   	  }
L1455:
L1450:
L1444:
L1438:
L1432:
L1426:
	.dbline 4003
; //Ali-Add End		  
; 		  
; 	   if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L1461
X836:
	.dbline 4003
	.dbline 4004
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 4005
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 4006
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 4007
; 	   	  *(presets + Preset_Offset - 1) = NO7;
	ldi R24,55
	sts _presets+7-1,R24
	.dbline 4008
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 4010
; 	   	  
; 		  *(InputSources + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _InputSources+5,R24
	.dbline 4011
; 	   	  *(InputSources + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _InputSources+6,R24
	.dbline 4012
; 	   	  *(InputSources + Audio_Offset + 7) = NO7;
	ldi R24,55
	sts _InputSources+7,R24
	.dbline 4013
; 	   	  }
L1461:
	.dbline 4014
; 	   if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	brne L1475
X837:
	.dbline 4014
	.dbline 4015
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 4016
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 4017
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 4018
; 	   	  *(presets + Preset_Offset - 1) = NO8;
	ldi R24,56
	sts _presets+7-1,R24
	.dbline 4019
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 4021
; 	   	  
; 		  *(InputSources + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _InputSources+5,R24
	.dbline 4022
; 	   	  *(InputSources + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _InputSources+6,R24
	.dbline 4023
; 	   	  *(InputSources + Audio_Offset + 7) = NO8;
	ldi R24,56
	sts _InputSources+7,R24
	.dbline 4024
; 	   	  }
L1475:
	.dbline 4025
; 	   if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L1489
X838:
	.dbline 4025
	.dbline 4026
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 4027
; 	   	  *(presets + Preset_Offset - 3) = NO7;
	ldi R24,55
	sts _presets+7-3,R24
	.dbline 4028
; 	   	  *(presets + Preset_Offset - 2) = F_SLASH;
	ldi R24,47
	sts _presets+7-2,R24
	.dbline 4029
; 	   	  *(presets + Preset_Offset - 1) = NO8;
	ldi R24,56
	sts _presets+7-1,R24
	.dbline 4030
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 4032
; 	   	  
; 		  *(InputSources + Audio_Offset + 5) = NO7;
	ldi R24,55
	sts _InputSources+5,R24
	.dbline 4033
; 	   	  *(InputSources + Audio_Offset + 6) = F_SLASH;
	ldi R24,47
	sts _InputSources+6,R24
	.dbline 4034
; 	   	  *(InputSources + Audio_Offset + 7) = NO8;
	ldi R24,56
	sts _InputSources+7,R24
	.dbline 4035
; 	   	  }
L1489:
	.dbline 4036
; 		if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	brne L1503
X839:
	.dbline 4036
	.dbline 4037
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 4038
; 	   	  *(presets + Preset_Offset - 3) = NO7;
	ldi R24,55
	sts _presets+7-3,R24
	.dbline 4039
; 	   	  *(presets + Preset_Offset - 2) = PLUS;
	ldi R24,43
	sts _presets+7-2,R24
	.dbline 4040
; 	   	  *(presets + Preset_Offset - 1) = NO8;
	ldi R24,56
	sts _presets+7-1,R24
	.dbline 4041
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 4043
; 	   	  
; 		  *(InputSources + Audio_Offset + 5) = NO7;
	ldi R24,55
	sts _InputSources+5,R24
	.dbline 4044
; 	   	  *(InputSources + Audio_Offset + 6) = PLUS;
	ldi R24,43
	sts _InputSources+6,R24
	.dbline 4045
; 	   	  *(InputSources + Audio_Offset + 7) = NO8;
	ldi R24,56
	sts _InputSources+7,R24
	.dbline 4046
; 	   	  }
L1503:
	.dbline 4047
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
	.dbline 4052
; }
; 
; /************************************************************/
; void MODE5_INPUT_SOURCES(void)
; {
	.dbline 4054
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
	.dbline 4054
	.dbline 4055
;  	*(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 4056
; 	*(InputSources + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _InputSources+1,R24
	.dbline 4057
; 	*(InputSources + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _InputSources+2,R24
	.dbline 4058
;  	if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1524
X852:
	.dbline 4059
; 	   *(InputSources + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _InputSources+3,R24
L1524:
	.dbline 4060
; 	if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1527
X853:
	.dbline 4061
; 	   *(InputSources + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _InputSources+3,R24
L1527:
	.dbline 4062
; 	if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1530
X854:
	.dbline 4063
; 	   *(InputSources + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _InputSources+3,R24
L1530:
	.dbline 4065
; 	
; 	*(InputSources + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _InputSources+4,R24
	.dbline 4066
; 	*(InputSources + Audio_Offset + 5) = NO7;
	ldi R24,55
	sts _InputSources+5,R24
	.dbline 4067
; 	*(InputSources + Audio_Offset + 6) = NO5;
	ldi R24,53
	sts _InputSources+6,R24
	.dbline 4068
;  	*(InputSources + Audio_Offset + 7) = OMEGA;
	ldi R24,18
	sts _InputSources+7,R24
	.dbline 4069
; 	}
	xjmp L1519
L1518:
	.dbline 4083
;  
; // else if ((source == SET2_AES75) || (source == SET3_AES75)){
; //    if (mode5_setup == SET2)
; //		*(InputSources + Audio_Offset + 0) = NO2;
; //	else if (mode5_setup == SET3)
; //		*(InputSources + Audio_Offset + 0) = NO3;
; 	
; //	*(InputSources + Audio_Offset + 1) = NO7;
; //	*(InputSources + Audio_Offset + 2) = NO5;
; // 	*(InputSources + Audio_Offset + 3) = OMEGA;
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
	.dbline 4083
	.dbline 4084
;  	*(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 4085
; 	*(InputSources + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _InputSources+1,R24
	.dbline 4086
; 	*(InputSources + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _InputSources+2,R24
	.dbline 4087
; 	if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1543
X858:
	.dbline 4088
; 	   *(InputSources + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _InputSources+3,R24
L1543:
	.dbline 4089
; 	if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1546
X859:
	.dbline 4090
; 	   *(InputSources + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _InputSources+3,R24
L1546:
	.dbline 4091
; 	if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1549
X860:
	.dbline 4092
; 	   *(InputSources + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _InputSources+3,R24
L1549:
	.dbline 4094
; 	
; 	*(InputSources + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _InputSources+4,R24
	.dbline 4095
; 	*(InputSources + Audio_Offset + 5) = NO1;
	ldi R24,49
	sts _InputSources+5,R24
	.dbline 4096
; 	*(InputSources + Audio_Offset + 6) = NO1;
	sts _InputSources+6,R24
	.dbline 4097
; 	*(InputSources + Audio_Offset + 7) = NO0;
	ldi R24,48
	sts _InputSources+7,R24
	.dbline 4098
; 	}
	xjmp L1538
L1537:
	.dbline 4113
;  
; // else if ((source == SET2_AES110) || (source == SET3_AES110)){
; // 	if (mode5_setup == SET2)
; //		*(InputSources + Audio_Offset + 0) = NO2;
; //	else if (mode5_setup == SET3)
; //		*(InputSources + Audio_Offset + 0) = NO3;
; 	
; //	*(InputSources + Audio_Offset + 1) = NO1;
; //	*(InputSources + Audio_Offset + 2) = NO1;
; //	*(InputSources + Audio_Offset + 3) = NO0;
; //  //*(InputSources + Audio_Offset + 3) = OMEGA;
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
	.dbline 4113
	.dbline 4114
;  	*(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 4115
; 	*(InputSources + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _InputSources+1,R24
	.dbline 4116
; 	*(InputSources + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _InputSources+2,R24
	.dbline 4117
;  	if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1562
X864:
	.dbline 4118
; 	   *(InputSources + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _InputSources+3,R24
L1562:
	.dbline 4119
; 	if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1565
X865:
	.dbline 4120
; 	   *(InputSources + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _InputSources+3,R24
L1565:
	.dbline 4121
; 	if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1568
X866:
	.dbline 4122
; 	   *(InputSources + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _InputSources+3,R24
L1568:
	.dbline 4124
; 	
; 	*(InputSources + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _InputSources+4,R24
	.dbline 4125
; 	*(InputSources + Audio_Offset + 5) = chA;
	ldi R24,65
	sts _InputSources+5,R24
	.dbline 4126
; 	*(InputSources + Audio_Offset + 6) = chL;
	ldi R24,76
	sts _InputSources+6,R24
	.dbline 4127
;  	*(InputSources + Audio_Offset + 7) = chG;
	ldi R24,71
	sts _InputSources+7,R24
	.dbline 4128
; 	}
	xjmp L1557
L1556:
	.dbline 4143
; 	
; // else if ((source == SET2_ANALOG) || (source == SET3_ANALOG)){
; // 	if (mode5_setup == SET2)
; //		*(InputSources + Audio_Offset + 0) = NO2;
; //	else if (mode5_setup == SET3)
; //		*(InputSources + Audio_Offset + 0) = NO3;
; 	
; //	//*(InputSources + Audio_Offset + 0) = chA;
; //	*(InputSources + Audio_Offset + 1) = chA;
; //	*(InputSources + Audio_Offset + 2) = chL;
; // 	*(InputSources + Audio_Offset + 3) = chG;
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
	.dbline 4143
	.dbline 4144
;  	if (HD_SD == SD){
	lds R24,_HD_SD
	cpi R24,1
	brne L1579
X870:
	.dbline 4144
	.dbline 4145
; 	   	  *(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 4146
; 		  *(InputSources + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _InputSources+1,R24
	.dbline 4147
; 	   	  *(InputSources + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _InputSources+2,R24
	.dbline 4148
;  	   	  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1583
X871:
	.dbline 4149
; 	   	  	 *(InputSources + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _InputSources+3,R24
L1583:
	.dbline 4150
; 		  if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1586
X872:
	.dbline 4151
; 	   	  	 *(InputSources + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _InputSources+3,R24
L1586:
	.dbline 4152
; 		  if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1589
X873:
	.dbline 4153
; 	   	  	 *(InputSources + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _InputSources+3,R24
L1589:
	.dbline 4155
; 		  
; 		  *(InputSources + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _InputSources+4,R24
	.dbline 4156
; 		  *(InputSources + Audio_Offset + 5) = chS;
	ldi R24,83
	sts _InputSources+5,R24
	.dbline 4157
; 	   	  *(InputSources + Audio_Offset + 6) = NO1;
	ldi R24,49
	sts _InputSources+6,R24
	.dbline 4158
;  	   	  *(InputSources + Audio_Offset + 7) = NO2;
	ldi R24,50
	sts _InputSources+7,R24
	.dbline 4159
; 	   	  }
	xjmp L1576
L1579:
	.dbline 4160
; 	else if (HD_SD == HD){
	lds R2,_HD_SD
	tst R2
	breq X912
	xjmp L1576
X912:
X874:
	.dbline 4160
	.dbline 4161
; 	      *(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 4162
; 		  *(InputSources + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _InputSources+1,R24
	.dbline 4163
; 	   	  *(InputSources + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _InputSources+2,R24
	.dbline 4164
;  	   	  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1600
X875:
	.dbline 4165
; 	   	  	 *(InputSources + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _InputSources+3,R24
L1600:
	.dbline 4166
; 		  if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1603
X876:
	.dbline 4167
; 	   	  	 *(InputSources + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _InputSources+3,R24
L1603:
	.dbline 4168
; 		  if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1606
X877:
	.dbline 4169
; 	   	  	 *(InputSources + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _InputSources+3,R24
L1606:
	.dbline 4171
; 	   	  
; 		  *(InputSources + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _InputSources+4,R24
	.dbline 4172
; 		  *(InputSources + Audio_Offset + 5) = chH;
	ldi R24,72
	sts _InputSources+5,R24
	.dbline 4173
; 	   	  *(InputSources + Audio_Offset + 6) = NO1;
	ldi R24,49
	sts _InputSources+6,R24
	.dbline 4174
;  	   	  *(InputSources + Audio_Offset + 7) = NO2;
	ldi R24,50
	sts _InputSources+7,R24
	.dbline 4175
; 	   	  }
	.dbline 4176
; 	}
	xjmp L1576
L1575:
	.dbline 4219
;  
; // else if ((source == SET2_SDI12) || (source == SET3_SDI12)){
; // 	if ((input & PRESET_MASK) == 0){
; //	   if (HD_SD == SD){
; //	   	  if (mode5_setup == SET2)
; //		  	   *(InputSources + Audio_Offset + 0) = NO2;
; //		  else if (mode5_setup == SET3)
; //		  	   *(InputSources + Audio_Offset + 0) = NO3;
; 	
; //		  *(InputSources + Audio_Offset + 1) = chS;
; //	   	  *(InputSources + Audio_Offset + 2) = chD;
; //	   	  *(InputSources + Audio_Offset + 3) = SPACE;
; //	   	  }
; //	   else if (HD_SD == HD){
; //	      if (mode5_setup == SET2)
; //		  	   *(InputSources + Audio_Offset + 0) = NO2;
; //		  else if (mode5_setup == SET3)
; //		  	   *(InputSources + Audio_Offset + 0) = NO3;
; 	
; //		  //*(InputSources + Audio_Offset + 0) = SPACE;
; //	   	  *(InputSources + Audio_Offset + 1) = chH;
; //	   	  *(InputSources + Audio_Offset + 2) = chD;
; //	   	  *(InputSources + Audio_Offset + 3) = SPACE;
; //	   	  }
; //	}
; //	else{
; //	   if (HD_SD == SD){
; //		  *(InputSources + Audio_Offset + 0) = chS;
; //	   	  *(InputSources + Audio_Offset + 1) = NO1;
; //	   	  *(InputSources + Audio_Offset + 2) = DASH;
; // 	   	  *(InputSources + Audio_Offset + 3) = NO4;
; //	   	  }
; //	   else if (HD_SD == HD){
; //	      *(InputSources + Audio_Offset + 0) = chH;
; //	   	  *(InputSources + Audio_Offset + 1) = NO1;
; //	   	  *(InputSources + Audio_Offset + 2) = DASH;
; // 	   	  *(InputSources + Audio_Offset + 3) = NO4;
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
	.dbline 4219
	.dbline 4220
;  	if (HD_SD == SD){
	lds R24,_HD_SD
	cpi R24,1
	brne L1617
X881:
	.dbline 4220
	.dbline 4221
; 	   	  *(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 4222
; 		  *(InputSources + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _InputSources+1,R24
	.dbline 4223
; 	   	  *(InputSources + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _InputSources+2,R24
	.dbline 4224
;  	   	  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1621
X882:
	.dbline 4225
; 	   	  	 *(InputSources + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _InputSources+3,R24
L1621:
	.dbline 4226
; 		  if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1624
X883:
	.dbline 4227
; 	   	  	 *(InputSources + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _InputSources+3,R24
L1624:
	.dbline 4228
; 		  if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1627
X884:
	.dbline 4229
; 	   	  	 *(InputSources + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _InputSources+3,R24
L1627:
	.dbline 4231
; 		  
; 		  *(InputSources + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _InputSources+4,R24
	.dbline 4232
; 		  *(InputSources + Audio_Offset + 5) = chS;
	ldi R24,83
	sts _InputSources+5,R24
	.dbline 4233
; 	   	  *(InputSources + Audio_Offset + 6) = NO3;
	ldi R24,51
	sts _InputSources+6,R24
	.dbline 4234
;  	   	  *(InputSources + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _InputSources+7,R24
	.dbline 4235
; 	   	  }
	xjmp L1614
L1617:
	.dbline 4236
; 	else if (HD_SD == HD){
	lds R2,_HD_SD
	tst R2
	breq X914
	xjmp L1614
X914:
X885:
	.dbline 4236
	.dbline 4237
; 	      *(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 4238
; 		  *(InputSources + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _InputSources+1,R24
	.dbline 4239
; 	   	  *(InputSources + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _InputSources+2,R24
	.dbline 4240
;  	   	  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1638
X886:
	.dbline 4241
; 	   	  	 *(InputSources + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _InputSources+3,R24
L1638:
	.dbline 4242
; 		  if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1641
X887:
	.dbline 4243
; 	   	  	 *(InputSources + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _InputSources+3,R24
L1641:
	.dbline 4244
; 		  if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1644
X888:
	.dbline 4245
; 	   	  	 *(InputSources + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _InputSources+3,R24
L1644:
	.dbline 4247
; 		  
; 		  *(InputSources + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _InputSources+4,R24
	.dbline 4248
; 		  *(InputSources + Audio_Offset + 5) = chH;
	ldi R24,72
	sts _InputSources+5,R24
	.dbline 4249
; 	   	  *(InputSources + Audio_Offset + 6) = NO3;
	ldi R24,51
	sts _InputSources+6,R24
	.dbline 4250
;  	   	  *(InputSources + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _InputSources+7,R24
	.dbline 4251
; 	   	  }
	.dbline 4252
; 	}
	xjmp L1614
L1613:
	.dbline 4254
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
	.dbline 4254
	.dbline 4255
;  	if (HD_SD == SD){
	lds R24,_HD_SD
	cpi R24,1
	brne L1655
X892:
	.dbline 4255
	.dbline 4256
; 	   	  *(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 4257
; 		  *(InputSources + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _InputSources+1,R24
	.dbline 4258
; 	   	  *(InputSources + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _InputSources+2,R24
	.dbline 4259
;  	   	  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1659
X893:
	.dbline 4260
; 	   	  	 *(InputSources + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _InputSources+3,R24
L1659:
	.dbline 4261
; 		  if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1662
X894:
	.dbline 4262
; 	   	  	 *(InputSources + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _InputSources+3,R24
L1662:
	.dbline 4263
; 		  if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1665
X895:
	.dbline 4264
; 	   	  	 *(InputSources + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _InputSources+3,R24
L1665:
	.dbline 4266
; 		  
; 		  *(InputSources + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _InputSources+4,R24
	.dbline 4267
; 		  *(InputSources + Audio_Offset + 5) = chS;
	ldi R24,83
	sts _InputSources+5,R24
	.dbline 4268
; 	   	  *(InputSources + Audio_Offset + 6) = NO5;
	ldi R24,53
	sts _InputSources+6,R24
	.dbline 4269
;  	   	  *(InputSources + Audio_Offset + 7) = NO6;
	ldi R24,54
	sts _InputSources+7,R24
	.dbline 4270
; 	   	  }
	xjmp L1652
L1655:
	.dbline 4271
; 	else if (HD_SD == HD){
	lds R2,_HD_SD
	tst R2
	breq X916
	xjmp L1652
X916:
X896:
	.dbline 4271
	.dbline 4272
; 	      *(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 4273
; 		  *(InputSources + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _InputSources+1,R24
	.dbline 4274
; 	   	  *(InputSources + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _InputSources+2,R24
	.dbline 4275
;  	   	  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1676
X897:
	.dbline 4276
; 	   	  	 *(InputSources + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _InputSources+3,R24
L1676:
	.dbline 4277
; 		  if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1679
X898:
	.dbline 4278
; 	   	  	 *(InputSources + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _InputSources+3,R24
L1679:
	.dbline 4279
; 		  if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1682
X899:
	.dbline 4280
; 	   	  	 *(InputSources + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _InputSources+3,R24
L1682:
	.dbline 4282
; 		  
; 		  *(InputSources + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _InputSources+4,R24
	.dbline 4283
; 		  *(InputSources + Audio_Offset + 5) = chH;
	ldi R24,72
	sts _InputSources+5,R24
	.dbline 4284
; 	   	  *(InputSources + Audio_Offset + 6) = NO5;
	ldi R24,53
	sts _InputSources+6,R24
	.dbline 4285
;  	   	  *(InputSources + Audio_Offset + 7) = NO6;
	ldi R24,54
	sts _InputSources+7,R24
	.dbline 4286
; 	   	  }
	.dbline 4287
; 	}
	xjmp L1652
L1651:
	.dbline 4289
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
	.dbline 4289
	.dbline 4290
;  	if (HD_SD == SD){
	lds R24,_HD_SD
	cpi R24,1
	brne L1693
X903:
	.dbline 4290
	.dbline 4291
; 	   	  *(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 4292
; 		  *(InputSources + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _InputSources+1,R24
	.dbline 4293
; 	   	  *(InputSources + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _InputSources+2,R24
	.dbline 4294
;  	   	  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1697
X904:
	.dbline 4295
; 	   	  	 *(InputSources + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _InputSources+3,R24
L1697:
	.dbline 4296
; 		  if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1700
X905:
	.dbline 4297
; 	   	  	 *(InputSources + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _InputSources+3,R24
L1700:
	.dbline 4298
; 		  if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1703
X906:
	.dbline 4299
; 	   	  	 *(InputSources + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _InputSources+3,R24
L1703:
	.dbline 4301
; 		  
; 		  *(InputSources + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _InputSources+4,R24
	.dbline 4302
; 		  *(InputSources + Audio_Offset + 5) = chS;
	ldi R24,83
	sts _InputSources+5,R24
	.dbline 4303
; 	   	  *(InputSources + Audio_Offset + 6) = NO7;
	ldi R24,55
	sts _InputSources+6,R24
	.dbline 4304
;  	   	  *(InputSources + Audio_Offset + 7) = NO8;
	ldi R24,56
	sts _InputSources+7,R24
	.dbline 4305
; 	   	  }
	xjmp L1694
L1693:
	.dbline 4306
; 	else if (HD_SD == HD){
	lds R2,_HD_SD
	tst R2
	brne L1710
X907:
	.dbline 4306
	.dbline 4307
; 	      *(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 4308
; 		  *(InputSources + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _InputSources+1,R24
	.dbline 4309
; 	   	  *(InputSources + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _InputSources+2,R24
	.dbline 4310
;  	   	  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1714
X908:
	.dbline 4311
; 	   	  	 *(InputSources + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _InputSources+3,R24
L1714:
	.dbline 4312
; 		  if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1717
X909:
	.dbline 4313
; 	   	  	 *(InputSources + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _InputSources+3,R24
L1717:
	.dbline 4314
; 		  if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1720
X910:
	.dbline 4315
; 	   	  	 *(InputSources + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _InputSources+3,R24
L1720:
	.dbline 4317
; 		  
; 		  *(InputSources + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _InputSources+4,R24
	.dbline 4318
; 		  *(InputSources + Audio_Offset + 5) = chH;
	ldi R24,72
	sts _InputSources+5,R24
	.dbline 4319
; 	   	  *(InputSources + Audio_Offset + 6) = NO7;
	ldi R24,55
	sts _InputSources+6,R24
	.dbline 4320
;  	   	  *(InputSources + Audio_Offset + 7) = NO8;
	ldi R24,56
	sts _InputSources+7,R24
	.dbline 4321
; 	   	  }
L1710:
L1694:
	.dbline 4322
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
	.dbline 4368
; //Ali-Add End
;  
; // else if ((source == SET2_SDI34) || (source == SET3_SDI34)){
; // 	if ((input & PRESET_MASK) == 0){
; //	   if (HD_SD == SD){
; //	   	  if (mode5_setup == SET2)
; //		  	   *(InputSources + Audio_Offset + 0) = NO2;
; //		  else if (mode5_setup == SET3)
; //		  	   *(InputSources + Audio_Offset + 0) = NO3;
; 	
; //		  //*(InputSources + Audio_Offset + 0) = SPACE;
; //	   	  *(InputSources + Audio_Offset + 1) = chS;
; //	   	  *(InputSources + Audio_Offset + 2) = chD;
; // 	   	  *(InputSources + Audio_Offset + 3) = SPACE;
; //	   	  }
; //	   else if (HD_SD == HD){
; //	      if (mode5_setup == SET2)
; //		  	   *(InputSources + Audio_Offset + 0) = NO2;
; //		  else if (mode5_setup == SET3)
; //		  	   *(InputSources + Audio_Offset + 0) = NO3;
; 	
; //		  //*(InputSources + Audio_Offset + 0) = SPACE;
; //	   	  *(InputSources + Audio_Offset + 1) = chH;
; //	   	  *(InputSources + Audio_Offset + 2) = chD;
; //	   	  *(InputSources + Audio_Offset + 3) = SPACE;
; //	   	  }
; //	   }
; //	else{
; //	   if (HD_SD == SD){
; //	   	  *(InputSources + Audio_Offset + 0) = chS;
; //	   	  *(InputSources + Audio_Offset + 1) = NO5;
; //	   	  *(InputSources + Audio_Offset + 2) = DASH;
; //	   	  *(InputSources + Audio_Offset + 3) = NO8;
; //	   	  }
; //	   else if (HD_SD == HD){
; //	   	  *(InputSources + Audio_Offset + 0) = chH;
; //	   	  *(InputSources + Audio_Offset + 1) = NO5;
; //	   	  *(InputSources + Audio_Offset + 2) = DASH;
; //	   	  *(InputSources + Audio_Offset + 3) = NO8;
; //	   	  }
; //	   }
; //	}
; }
; /*************************************************************/
; void MODE5_AUDIO_SOURCE(unsigned char audio_source2)
; {
	.dbline 4392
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
	.dbline 4397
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
	breq X1010
	xjmp L1728
X1010:
X920:
L1731:
	.dbline 4397
	.dbline 4398
; 		  	 if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1732
X921:
	.dbline 4399
; 				 	*(line2 + Audio_Offset + 0) = NO1;
	ldi R24,49
	sts _line2,R24
	xjmp L1733
L1732:
	.dbline 4400
; 			 else if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1734
X922:
	.dbline 4401
; 				 	*(line2 + Audio_Offset + 0) = NO2;
	ldi R24,50
	sts _line2,R24
	xjmp L1735
L1734:
	.dbline 4402
; 			 else if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1736
X923:
	.dbline 4403
; 				 	*(line2 + Audio_Offset + 0) = NO3;
	ldi R24,51
	sts _line2,R24
L1736:
L1735:
L1733:
	.dbline 4405
; 			 
; 			 *(line2 + Audio_Offset + 1) = SPACE;
	ldi R24,32
	sts _line2+1,R24
	.dbline 4406
; 			 *(line2 + Audio_Offset + 2) = chA;
	ldi R24,65
	sts _line2+2,R24
	.dbline 4407
; 		  	 *(line2 + Audio_Offset + 3) = chn;
	ldi R24,110
	sts _line2+3,R24
	.dbline 4408
; 		  	 *(line2 + Audio_Offset + 4) = cha;
	ldi R24,97
	sts _line2+4,R24
	.dbline 4409
; 		  	 *(line2 + Audio_Offset + 5) = chl;
	ldi R24,108
	sts _line2+5,R24
	.dbline 4410
; 		  	 *(line2 + Audio_Offset + 6) = cho;
	ldi R24,111
	sts _line2+6,R24
	.dbline 4411
; 		  	 *(line2 + Audio_Offset + 7) = chg;
	ldi R24,103
	sts _line2+7,R24
	.dbline 4417
; 		  	 //*(line2 + Audio_Offset + 7) = SPACE;
; 		  	  
; //			  if ((mode != MODE3) && (mode != MODE4))
; //			  	 input = preset_tally | SOURCE_CHANGE(analog_input_source); // the input source has changed use aes75 information
; 			  
; 			  temp = input;
	lds R20,_input
	.dbline 4418
; 			  temp &= ~0xA9;
	andi R20,86
	.dbline 4420
; 			  
; 			  if (temp == 0x02)
	cpi R20,2
	brne L1745
X924:
	.dbline 4421
; 			  	input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	xjmp L1729
L1745:
	.dbline 4422
; 			  else if (temp == 0x04)
	cpi R20,4
	brne L1747
X925:
	.dbline 4423
; 			   	input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	xjmp L1729
L1747:
	.dbline 4424
; 			  else if (temp == 0x10)
	cpi R20,16
	brne L1749
X926:
	.dbline 4425
; 			   	input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	xjmp L1729
L1749:
	.dbline 4426
; 			  else if (temp == 0x40)
	cpi R20,64
	breq X1011
	xjmp L1729
X1011:
X927:
	.dbline 4427
; 			   	input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 4428
; 			  }
	xjmp L1729
L1728:
	.dbline 4432
; 			  //break;
; 					  
; 		//case AES75:
; 		else if ((audio_source2 == SET1_AES75) || (audio_source2 == SET2_AES75) || (audio_source2 == SET3_AES75)){
	cpi R22,11
	breq L1756
X928:
	cpi R22,18
	breq L1756
X929:
	cpi R22,25
	breq X1012
	xjmp L1753
X1012:
X930:
L1756:
	.dbline 4432
	.dbline 4433
; 			  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1757
X931:
	.dbline 4434
; 				 	*(line2 + Audio_Offset + 0) = NO1;
	ldi R24,49
	sts _line2,R24
	xjmp L1758
L1757:
	.dbline 4435
; 			  else if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1759
X932:
	.dbline 4436
; 				 	*(line2 + Audio_Offset + 0) = NO2;
	ldi R24,50
	sts _line2,R24
	xjmp L1760
L1759:
	.dbline 4437
; 			  else if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1761
X933:
	.dbline 4438
; 				 	*(line2 + Audio_Offset + 0) = NO3;
	ldi R24,51
	sts _line2,R24
L1761:
L1760:
L1758:
	.dbline 4440
; 			  	 
; 			  *(line2 + Audio_Offset + 1) = NO7;
	ldi R24,55
	sts _line2+1,R24
	.dbline 4441
; 			  *(line2 + Audio_Offset + 2) = NO5;
	ldi R24,53
	sts _line2+2,R24
	.dbline 4442
; 			  *(line2 + Audio_Offset + 3) = OMEGA;
	ldi R24,18
	sts _line2+3,R24
	.dbline 4446
; 			  //*(line2 + Audio_Offset + 3) = SPACE;
; 			  
; 			  //if (mode == MODE2){
; 			  if (mode5_setup == SET1){
	lds R24,_mode5_setup
	cpi R24,1
	brne L1766
X934:
	.dbline 4446
	.dbline 4447
; 			  	 *(line2 + Audio_Offset + 4) = chL;
	ldi R24,76
	sts _line2+4,R24
	.dbline 4448
; 			  	 *(line2 + Audio_Offset + 5) = F_SLASH;
	ldi R24,47
	sts _line2+5,R24
	.dbline 4449
; 			  	 *(line2 + Audio_Offset + 6) = chR;
	ldi R24,82
	sts _line2+6,R24
	.dbline 4450
; 			  	 *(line2 + Audio_Offset + 7) = SPACE;
	ldi R24,32
	sts _line2+7,R24
	.dbline 4451
; 			  	 }
	xjmp L1767
L1766:
	.dbline 4460
; 			  
; 			  //else if ((mode == MODE4) && (input_number != NO4)){
; 			  //	 *(line2 + Audio_Offset + 4) = NO1;
; 			  //	 *(line2 + Audio_Offset + 5) = F_SLASH;
; 			  //	 *(line2 + Audio_Offset + 6) = NO2;
; 			  //	 *(line2 + Audio_Offset + 7) = SPACE;
; 			  //	 }
; 			  
; 			  else{
	.dbline 4461
; 			  	 *(line2 + Audio_Offset + 4) = chL;
	ldi R24,76
	sts _line2+4,R24
	.dbline 4462
; 			  	 *(line2 + Audio_Offset + 5) = cho;
	ldi R24,111
	sts _line2+5,R24
	.dbline 4463
; 			  	 *(line2 + Audio_Offset + 6) = chR;
	ldi R24,82
	sts _line2+6,R24
	.dbline 4464
; 			  	 *(line2 + Audio_Offset + 7) = cho;
	ldi R24,111
	sts _line2+7,R24
	.dbline 4465
; 				 }
L1767:
	.dbline 4470
; 			  
; //			  if ((mode != MODE3) && (mode != MODE4))
; //			  	 input = preset_tally | SOURCE_CHANGE(aes75_input_source); // the input source has changed use aes75 information
; 			  
; 			  temp = input;
	lds R20,_input
	.dbline 4471
; 			  temp &= ~0xA9;
	andi R20,86
	.dbline 4473
; 			  
; 			  if (temp == 0x02)
	cpi R20,2
	brne L1776
X935:
	.dbline 4474
; 			  	 input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	xjmp L1754
L1776:
	.dbline 4475
; 			  else if (temp == 0x04)
	cpi R20,4
	brne L1778
X936:
	.dbline 4476
; 			  	 input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	xjmp L1754
L1778:
	.dbline 4477
; 			  else if (temp == 0x10)
	cpi R20,16
	brne L1780
X937:
	.dbline 4478
; 			  	 input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	xjmp L1754
L1780:
	.dbline 4479
; 			  else if (temp == 0x40)
	cpi R20,64
	breq X1013
	xjmp L1754
X1013:
X938:
	.dbline 4480
; 			  	 input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 4483
; 			  
; 			  //break;
; 			  }
	xjmp L1754
L1753:
	.dbline 4486
; 			  
; 		//case AES110:
; 		else if ((audio_source2 == SET1_AES110) || (audio_source2 == SET2_AES110) || (audio_source2 == SET3_AES110)){
	cpi R22,12
	breq L1787
X939:
	cpi R22,19
	breq L1787
X940:
	cpi R22,26
	breq X1014
	xjmp L1784
X1014:
X941:
L1787:
	.dbline 4486
	.dbline 4487
; 		 	  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1788
X942:
	.dbline 4488
; 				 	*(line2 + Audio_Offset + 0) = NO1;
	ldi R24,49
	sts _line2,R24
	xjmp L1789
L1788:
	.dbline 4489
; 			  	 else if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1790
X943:
	.dbline 4490
; 				 	*(line2 + Audio_Offset + 0) = NO2;
	ldi R24,50
	sts _line2,R24
	xjmp L1791
L1790:
	.dbline 4491
; 			  	 else if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1792
X944:
	.dbline 4492
; 				 	*(line2 + Audio_Offset + 0) = NO3;
	ldi R24,51
	sts _line2,R24
L1792:
L1791:
L1789:
	.dbline 4494
; 			  
; 			  *(line2 + Audio_Offset + 1) = NO1;
	ldi R24,49
	sts _line2+1,R24
	.dbline 4495
; 			  *(line2 + Audio_Offset + 2) = NO1;
	sts _line2+2,R24
	.dbline 4496
; 			  *(line2 + Audio_Offset + 3) = NO0;
	ldi R24,48
	sts _line2+3,R24
	.dbline 4500
; 			  //*(line2 + Audio_Offset + 3) = OMEGA;
; 			  
; 			  //if (mode == MODE2){
; 			  if (mode5_setup == SET1){
	lds R24,_mode5_setup
	cpi R24,1
	brne L1797
X945:
	.dbline 4500
	.dbline 4501
; 			  	 *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 4502
; 			  	 *(line2 + Audio_Offset + 5) = chL;
	ldi R24,76
	sts _line2+5,R24
	.dbline 4503
; 			  	 *(line2 + Audio_Offset + 6) = F_SLASH;
	ldi R24,47
	sts _line2+6,R24
	.dbline 4504
; 			  	 *(line2 + Audio_Offset + 7) = chR;
	ldi R24,82
	sts _line2+7,R24
	.dbline 4505
; 			  	 }
	xjmp L1798
L1797:
	.dbline 4514
; 			  
; 			  //else if ((mode == MODE4) && (input_number != NO4)){
; 			  //	 *(line2 + Audio_Offset + 4) = NO1;
; 			  //	 *(line2 + Audio_Offset + 5) = F_SLASH;
; 			  //	 *(line2 + Audio_Offset + 6) = NO2;
; 			  //	 *(line2 + Audio_Offset + 7) = SPACE;
; 			  //	 }
; 				 
; 			  else{
	.dbline 4515
; 			  	 *(line2 + Audio_Offset + 4) = chL;
	ldi R24,76
	sts _line2+4,R24
	.dbline 4516
; 			  	 *(line2 + Audio_Offset + 5) = cho;
	ldi R24,111
	sts _line2+5,R24
	.dbline 4517
; 			  	 *(line2 + Audio_Offset + 6) = chR;
	ldi R24,82
	sts _line2+6,R24
	.dbline 4518
; 			  	 *(line2 + Audio_Offset + 7) = cho;
	ldi R24,111
	sts _line2+7,R24
	.dbline 4519
; 				 }
L1798:
	.dbline 4524
; 			  
; //			  if ((mode != MODE3) && (mode != MODE4))
; //			  	 input = preset_tally | SOURCE_CHANGE(aes110_input_source); // the input source has changed use aes110 information
; 			  
; 			  temp = input;
	lds R20,_input
	.dbline 4525
; 			  temp &= ~0xA9;
	andi R20,86
	.dbline 4527
; 			  
; 			  if (temp == 0x02)
	cpi R20,2
	brne L1807
X946:
	.dbline 4528
; 			  	 input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	xjmp L1785
L1807:
	.dbline 4529
; 			  else if (temp == 0x04)
	cpi R20,4
	brne L1809
X947:
	.dbline 4530
; 			  	 input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	xjmp L1785
L1809:
	.dbline 4531
; 			  else if (temp == 0x10)
	cpi R20,16
	brne L1811
X948:
	.dbline 4532
; 			  	 input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	xjmp L1785
L1811:
	.dbline 4533
; 			  else if (temp == 0x40)
	cpi R20,64
	breq X1015
	xjmp L1785
X1015:
X949:
	.dbline 4534
; 			  	 input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 4537
; 			  
; 			  //break;
; 			  }
	xjmp L1785
L1784:
	.dbline 4540
; 		
; 		//case SDI12:
; 		else if ((audio_source2 == SET1_SDI12) || (audio_source2 == SET2_SDI12) || (audio_source2 == SET3_SDI12)){
	cpi R22,13
	breq L1818
X950:
	cpi R22,20
	breq L1818
X951:
	cpi R22,27
	breq X1016
	xjmp L1815
X1016:
X952:
L1818:
	.dbline 4540
	.dbline 4541
; 			  if (HD_SD == SD){
	lds R24,_HD_SD
	cpi R24,1
	brne L1819
X953:
	.dbline 4541
	.dbline 4542
; 			  	 if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1821
X954:
	.dbline 4543
; 				 	*(line2 + Audio_Offset + 0) = NO1;
	ldi R24,49
	sts _line2,R24
	xjmp L1822
L1821:
	.dbline 4544
; 			  	 else if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1823
X955:
	.dbline 4545
; 				 	*(line2 + Audio_Offset + 0) = NO2;
	ldi R24,50
	sts _line2,R24
	xjmp L1824
L1823:
	.dbline 4546
; 			  	 else if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1825
X956:
	.dbline 4547
; 				 	*(line2 + Audio_Offset + 0) = NO3;
	ldi R24,51
	sts _line2,R24
L1825:
L1824:
L1822:
	.dbline 4549
; 			  	 
; 				 *(line2 + Audio_Offset + 1) = chS;
	ldi R24,83
	sts _line2+1,R24
	.dbline 4550
; 			  	 *(line2 + Audio_Offset + 2) = chD;
	ldi R24,68
	sts _line2+2,R24
	.dbline 4551
; 			  	 *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 4552
; 			  	 *(line2 + Audio_Offset + 4) = NO1;
	ldi R24,49
	sts _line2+4,R24
	.dbline 4553
; 			  	 *(line2 + Audio_Offset + 5) = F_SLASH;
	ldi R24,47
	sts _line2+5,R24
	.dbline 4554
; 			  	 *(line2 + Audio_Offset + 6) = NO2;
	ldi R24,50
	sts _line2+6,R24
	.dbline 4555
; 			  	 *(line2 + Audio_Offset + 7) = SPACE;
	ldi R24,32
	sts _line2+7,R24
	.dbline 4557
; 			  	 //*(line2 + Audio_Offset + 7) = SPACE;
; 				 }
	xjmp L1820
L1819:
	.dbline 4558
; 			  else if (HD_SD == HD){
	lds R2,_HD_SD
	tst R2
	brne L1834
X957:
	.dbline 4558
	.dbline 4559
; 			     if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1836
X958:
	.dbline 4560
; 				 	*(line2 + Audio_Offset + 0) = NO1;
	ldi R24,49
	sts _line2,R24
	xjmp L1837
L1836:
	.dbline 4561
; 			  	 else if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1838
X959:
	.dbline 4562
; 				 	*(line2 + Audio_Offset + 0) = NO2;
	ldi R24,50
	sts _line2,R24
	xjmp L1839
L1838:
	.dbline 4563
; 			  	 else if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1840
X960:
	.dbline 4564
; 				 	*(line2 + Audio_Offset + 0) = NO3;
	ldi R24,51
	sts _line2,R24
L1840:
L1839:
L1837:
	.dbline 4566
; 			  	 
; 				 *(line2 + Audio_Offset + 1) = chH;
	ldi R24,72
	sts _line2+1,R24
	.dbline 4567
; 			  	 *(line2 + Audio_Offset + 2) = chD;
	ldi R24,68
	sts _line2+2,R24
	.dbline 4568
; 			  	 *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 4569
; 			  	 *(line2 + Audio_Offset + 4) = NO1;
	ldi R24,49
	sts _line2+4,R24
	.dbline 4570
; 			  	 *(line2 + Audio_Offset + 5) = F_SLASH;
	ldi R24,47
	sts _line2+5,R24
	.dbline 4571
; 			  	 *(line2 + Audio_Offset + 6) = NO2;
	ldi R24,50
	sts _line2+6,R24
	.dbline 4572
; 			  	 *(line2 + Audio_Offset + 7) = SPACE;
	ldi R24,32
	sts _line2+7,R24
	.dbline 4574
; 			  	 //*(line2 + Audio_Offset + 7) = SPACE;
; 				 }
L1834:
L1820:
	.dbline 4582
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
	.dbline 4589
; 				 //if (input_number == NO3)
; 				 //	s_input_number = NO1;
; 				 //if (input_number == NO4)
; 				 //	s_input_number = NO2;
; 				//}
; 				
; 			  temp = input;
	lds R20,_input
	.dbline 4590
; 			  temp &= ~0xA9;
	andi R20,86
	.dbline 4592
; 			  
; 			  if (temp == 0x02)
	cpi R20,2
	brne L1849
X961:
	.dbline 4593
; 			   	input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	xjmp L1816
L1849:
	.dbline 4594
; 			  else if (temp == 0x04)
	cpi R20,4
	brne L1851
X962:
	.dbline 4595
; 			   	input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	xjmp L1816
L1851:
	.dbline 4596
; 			  else if (temp == 0x10)
	cpi R20,16
	brne L1853
X963:
	.dbline 4597
; 			    input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	xjmp L1816
L1853:
	.dbline 4598
; 			  else if (temp == 0x40)
	cpi R20,64
	breq X1017
	xjmp L1816
X1017:
X964:
	.dbline 4599
; 			    input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 4602
; 			      
; 			  //break;
; 			  }
	xjmp L1816
L1815:
	.dbline 4605
; 			  
; 		//default:	//SDI34
; 		else if ((audio_source2 == SET1_SDI34) || (audio_source2 == SET2_SDI34) || (audio_source2 == SET3_SDI34)){
	cpi R22,14
	breq L1860
X965:
	cpi R22,21
	breq L1860
X966:
	cpi R22,28
	breq X1018
	xjmp L1857
X1018:
X967:
L1860:
	.dbline 4605
	.dbline 4606
; 			  if (HD_SD == SD){
	lds R24,_HD_SD
	cpi R24,1
	brne L1861
X968:
	.dbline 4606
	.dbline 4607
; 			  	 if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1863
X969:
	.dbline 4608
; 				 	*(line2 + Audio_Offset + 0) = NO1;
	ldi R24,49
	sts _line2,R24
	xjmp L1864
L1863:
	.dbline 4609
; 			  	 else if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1865
X970:
	.dbline 4610
; 				 	*(line2 + Audio_Offset + 0) = NO2;
	ldi R24,50
	sts _line2,R24
	xjmp L1866
L1865:
	.dbline 4611
; 			  	 else if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1867
X971:
	.dbline 4612
; 				 	*(line2 + Audio_Offset + 0) = NO3;
	ldi R24,51
	sts _line2,R24
L1867:
L1866:
L1864:
	.dbline 4614
; 			  	 
; 				 *(line2 + Audio_Offset + 1) = chS;
	ldi R24,83
	sts _line2+1,R24
	.dbline 4615
; 			  	 *(line2 + Audio_Offset + 2) = chD;
	ldi R24,68
	sts _line2+2,R24
	.dbline 4616
; 			  	 *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 4617
; 			  	 *(line2 + Audio_Offset + 4) = NO3;
	ldi R24,51
	sts _line2+4,R24
	.dbline 4618
; 			  	 *(line2 + Audio_Offset + 5) = F_SLASH;
	ldi R24,47
	sts _line2+5,R24
	.dbline 4619
; 			  	 *(line2 + Audio_Offset + 6) = NO4;
	ldi R24,52
	sts _line2+6,R24
	.dbline 4620
; 			  	 *(line2 + Audio_Offset + 7) = SPACE;
	ldi R24,32
	sts _line2+7,R24
	.dbline 4622
; 			  	 //*(line2 + Audio_Offset + 7) = SPACE;
; 				 }
	xjmp L1862
L1861:
	.dbline 4623
; 			  else if (HD_SD == HD){
	lds R2,_HD_SD
	tst R2
	brne L1876
X972:
	.dbline 4623
	.dbline 4624
; 			  	 if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1878
X973:
	.dbline 4625
; 				 	*(line2 + Audio_Offset + 0) = NO1;
	ldi R24,49
	sts _line2,R24
	xjmp L1879
L1878:
	.dbline 4626
; 			  	 else if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1880
X974:
	.dbline 4627
; 				 	*(line2 + Audio_Offset + 0) = NO2;
	ldi R24,50
	sts _line2,R24
	xjmp L1881
L1880:
	.dbline 4628
; 			  	 else if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1882
X975:
	.dbline 4629
; 				 	*(line2 + Audio_Offset + 0) = NO3;
	ldi R24,51
	sts _line2,R24
L1882:
L1881:
L1879:
	.dbline 4631
; 			  	 
; 				 *(line2 + Audio_Offset + 1) = chH;
	ldi R24,72
	sts _line2+1,R24
	.dbline 4632
; 			  	 *(line2 + Audio_Offset + 2) = chD;
	ldi R24,68
	sts _line2+2,R24
	.dbline 4633
; 			  	 *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 4634
; 			  	 *(line2 + Audio_Offset + 4) = NO3;
	ldi R24,51
	sts _line2+4,R24
	.dbline 4635
; 			  	 *(line2 + Audio_Offset + 5) = F_SLASH;
	ldi R24,47
	sts _line2+5,R24
	.dbline 4636
; 			  	 *(line2 + Audio_Offset + 6) = NO4;
	ldi R24,52
	sts _line2+6,R24
	.dbline 4637
; 			  	 *(line2 + Audio_Offset + 7) = SPACE;
	ldi R24,32
	sts _line2+7,R24
	.dbline 4639
; 			  	 //*(line2 + Audio_Offset + 7) = SPACE;
; 				 }
L1876:
L1862:
	.dbline 4647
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
	.dbline 4654
; 			//	 if (input_number == NO3)
; 			//	 	s_input_number = NO1;
; 			//	 if (input_number == NO4)
; 			//	 	s_input_number = NO2;
; 			//	}
; 				
; 			  temp = input;
	lds R20,_input
	.dbline 4655
; 			  temp &= ~0xA9;
	andi R20,86
	.dbline 4657
; 			  
; 			  if (temp == 0x02)
	cpi R20,2
	brne L1891
X976:
	.dbline 4658
; 			  	input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	xjmp L1858
L1891:
	.dbline 4659
; 			  else if (temp == 0x04)
	cpi R20,4
	brne L1893
X977:
	.dbline 4660
; 			   	input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	xjmp L1858
L1893:
	.dbline 4661
; 			  else if (temp == 0x10)
	cpi R20,16
	brne L1895
X978:
	.dbline 4662
; 			   	input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	xjmp L1858
L1895:
	.dbline 4663
; 			  else if (temp == 0x40)
	cpi R20,64
	breq X1019
	xjmp L1858
X1019:
X979:
	.dbline 4664
; 			   	input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 4666
; 			     
; 			  }
	xjmp L1858
L1857:
	.dbline 4668
; //Ali-Add Start
; 		else if ((audio_source2 == SET1_SDI56) || (audio_source2 == SET2_SDI56) || (audio_source2 == SET3_SDI56)){
	cpi R22,15
	breq L1902
X980:
	cpi R22,22
	breq L1902
X981:
	cpi R22,29
	breq X1020
	xjmp L1899
X1020:
X982:
L1902:
	.dbline 4668
	.dbline 4669
; 			  if (HD_SD == SD){
	lds R24,_HD_SD
	cpi R24,1
	brne L1903
X983:
	.dbline 4669
	.dbline 4670
; 			  	 if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1905
X984:
	.dbline 4671
; 				 	*(line2 + Audio_Offset + 0) = NO1;
	ldi R24,49
	sts _line2,R24
	xjmp L1906
L1905:
	.dbline 4672
; 			  	 else if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1907
X985:
	.dbline 4673
; 				 	*(line2 + Audio_Offset + 0) = NO2;
	ldi R24,50
	sts _line2,R24
	xjmp L1908
L1907:
	.dbline 4674
; 			  	 else if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1909
X986:
	.dbline 4675
; 				 	*(line2 + Audio_Offset + 0) = NO3;
	ldi R24,51
	sts _line2,R24
L1909:
L1908:
L1906:
	.dbline 4677
; 			  	 
; 				 *(line2 + Audio_Offset + 1) = chS;
	ldi R24,83
	sts _line2+1,R24
	.dbline 4678
; 			  	 *(line2 + Audio_Offset + 2) = chD;
	ldi R24,68
	sts _line2+2,R24
	.dbline 4679
; 			  	 *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 4680
; 			  	 *(line2 + Audio_Offset + 4) = NO5;
	ldi R24,53
	sts _line2+4,R24
	.dbline 4681
; 			  	 *(line2 + Audio_Offset + 5) = F_SLASH;
	ldi R24,47
	sts _line2+5,R24
	.dbline 4682
; 			  	 *(line2 + Audio_Offset + 6) = NO6;
	ldi R24,54
	sts _line2+6,R24
	.dbline 4683
; 			  	 *(line2 + Audio_Offset + 7) = SPACE;
	ldi R24,32
	sts _line2+7,R24
	.dbline 4684
; 				 }
	xjmp L1904
L1903:
	.dbline 4685
; 			  else if (HD_SD == HD){
	lds R2,_HD_SD
	tst R2
	brne L1918
X987:
	.dbline 4685
	.dbline 4686
; 			  	 if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1920
X988:
	.dbline 4687
; 				 	*(line2 + Audio_Offset + 0) = NO1;
	ldi R24,49
	sts _line2,R24
	xjmp L1921
L1920:
	.dbline 4688
; 			  	 else if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1922
X989:
	.dbline 4689
; 				 	*(line2 + Audio_Offset + 0) = NO2;
	ldi R24,50
	sts _line2,R24
	xjmp L1923
L1922:
	.dbline 4690
; 			  	 else if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1924
X990:
	.dbline 4691
; 				 	*(line2 + Audio_Offset + 0) = NO3;
	ldi R24,51
	sts _line2,R24
L1924:
L1923:
L1921:
	.dbline 4693
; 			  	 
; 				 *(line2 + Audio_Offset + 1) = chH;
	ldi R24,72
	sts _line2+1,R24
	.dbline 4694
; 			  	 *(line2 + Audio_Offset + 2) = chD;
	ldi R24,68
	sts _line2+2,R24
	.dbline 4695
; 			  	 *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 4696
; 			  	 *(line2 + Audio_Offset + 4) = NO5;
	ldi R24,53
	sts _line2+4,R24
	.dbline 4697
; 			  	 *(line2 + Audio_Offset + 5) = F_SLASH;
	ldi R24,47
	sts _line2+5,R24
	.dbline 4698
; 			  	 *(line2 + Audio_Offset + 6) = NO6;
	ldi R24,54
	sts _line2+6,R24
	.dbline 4699
; 			  	 *(line2 + Audio_Offset + 7) = SPACE;
	ldi R24,32
	sts _line2+7,R24
	.dbline 4700
; 				 }
L1918:
L1904:
	.dbline 4703
; 			  
;  			  
; 			  	 s_input_number = input_number;
	lds R2,_input_number
	sts _s_input_number,R2
	.dbline 4705
; 				
; 			  temp = input;
	lds R20,_input
	.dbline 4706
; 			  temp &= ~0xA9;
	andi R20,86
	.dbline 4708
; 			  
; 			  if (temp == 0x02)
	cpi R20,2
	brne L1933
X991:
	.dbline 4709
; 			  	input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	xjmp L1900
L1933:
	.dbline 4710
; 			  else if (temp == 0x04)
	cpi R20,4
	brne L1935
X992:
	.dbline 4711
; 			   	input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	xjmp L1900
L1935:
	.dbline 4712
; 			  else if (temp == 0x10)
	cpi R20,16
	brne L1937
X993:
	.dbline 4713
; 			   	input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	xjmp L1900
L1937:
	.dbline 4714
; 			  else if (temp == 0x40)
	cpi R20,64
	breq X1021
	xjmp L1900
X1021:
X994:
	.dbline 4715
; 			   	input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 4717
; 			     
; 			  }
	xjmp L1900
L1899:
	.dbline 4718
; 		else if ((audio_source2 == SET1_SDI78) || (audio_source2 == SET2_SDI78) || (audio_source2 == SET3_SDI78)){
	cpi R22,16
	breq L1944
X995:
	cpi R22,23
	breq L1944
X996:
	cpi R22,30
	breq X1022
	xjmp L1941
X1022:
X997:
L1944:
	.dbline 4718
	.dbline 4719
; 			  if (HD_SD == SD){
	lds R24,_HD_SD
	cpi R24,1
	brne L1945
X998:
	.dbline 4719
	.dbline 4720
; 			  	 if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1947
X999:
	.dbline 4721
; 				 	*(line2 + Audio_Offset + 0) = NO1;
	ldi R24,49
	sts _line2,R24
	xjmp L1948
L1947:
	.dbline 4722
; 			  	 else if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1949
X1000:
	.dbline 4723
; 				 	*(line2 + Audio_Offset + 0) = NO2;
	ldi R24,50
	sts _line2,R24
	xjmp L1950
L1949:
	.dbline 4724
; 			  	 else if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1951
X1001:
	.dbline 4725
; 				 	*(line2 + Audio_Offset + 0) = NO3;
	ldi R24,51
	sts _line2,R24
L1951:
L1950:
L1948:
	.dbline 4727
; 			  	 
; 				 *(line2 + Audio_Offset + 1) = chS;
	ldi R24,83
	sts _line2+1,R24
	.dbline 4728
; 			  	 *(line2 + Audio_Offset + 2) = chD;
	ldi R24,68
	sts _line2+2,R24
	.dbline 4729
; 			  	 *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 4730
; 			  	 *(line2 + Audio_Offset + 4) = NO7;
	ldi R24,55
	sts _line2+4,R24
	.dbline 4731
; 			  	 *(line2 + Audio_Offset + 5) = F_SLASH;
	ldi R24,47
	sts _line2+5,R24
	.dbline 4732
; 			  	 *(line2 + Audio_Offset + 6) = NO8;
	ldi R24,56
	sts _line2+6,R24
	.dbline 4733
; 			  	 *(line2 + Audio_Offset + 7) = SPACE;
	ldi R24,32
	sts _line2+7,R24
	.dbline 4734
; 				 }
	xjmp L1946
L1945:
	.dbline 4735
; 			  else if (HD_SD == HD){
	lds R2,_HD_SD
	tst R2
	brne L1960
X1002:
	.dbline 4735
	.dbline 4736
; 			  	 if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1962
X1003:
	.dbline 4737
; 				 	*(line2 + Audio_Offset + 0) = NO1;
	ldi R24,49
	sts _line2,R24
	xjmp L1963
L1962:
	.dbline 4738
; 			  	 else if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1964
X1004:
	.dbline 4739
; 				 	*(line2 + Audio_Offset + 0) = NO2;
	ldi R24,50
	sts _line2,R24
	xjmp L1965
L1964:
	.dbline 4740
; 			  	 else if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1966
X1005:
	.dbline 4741
; 				 	*(line2 + Audio_Offset + 0) = NO3;
	ldi R24,51
	sts _line2,R24
L1966:
L1965:
L1963:
	.dbline 4743
; 			  	 
; 				 *(line2 + Audio_Offset + 1) = chH;
	ldi R24,72
	sts _line2+1,R24
	.dbline 4744
; 			  	 *(line2 + Audio_Offset + 2) = chD;
	ldi R24,68
	sts _line2+2,R24
	.dbline 4745
; 			  	 *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 4746
; 			  	 *(line2 + Audio_Offset + 4) = NO7;
	ldi R24,55
	sts _line2+4,R24
	.dbline 4747
; 			  	 *(line2 + Audio_Offset + 5) = F_SLASH;
	ldi R24,47
	sts _line2+5,R24
	.dbline 4748
; 			  	 *(line2 + Audio_Offset + 6) = NO8;
	ldi R24,56
	sts _line2+6,R24
	.dbline 4749
; 			  	 *(line2 + Audio_Offset + 7) = SPACE;
	ldi R24,32
	sts _line2+7,R24
	.dbline 4750
; 				 }
L1960:
L1946:
	.dbline 4753
; 			  
;  			  
; 			  	 s_input_number = input_number;
	lds R2,_input_number
	sts _s_input_number,R2
	.dbline 4755
; 				
; 			  temp = input;
	lds R20,_input
	.dbline 4756
; 			  temp &= ~0xA9;
	andi R20,86
	.dbline 4758
; 			  
; 			  if (temp == 0x02)
	cpi R20,2
	brne L1975
X1006:
	.dbline 4759
; 			  	input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	xjmp L1976
L1975:
	.dbline 4760
; 			  else if (temp == 0x04)
	cpi R20,4
	brne L1977
X1007:
	.dbline 4761
; 			   	input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	xjmp L1978
L1977:
	.dbline 4762
; 			  else if (temp == 0x10)
	cpi R20,16
	brne L1979
X1008:
	.dbline 4763
; 			   	input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	xjmp L1980
L1979:
	.dbline 4764
; 			  else if (temp == 0x40)
	cpi R20,64
	brne L1981
X1009:
	.dbline 4765
; 			   	input_number = NO4;
	ldi R24,52
	sts _input_number,R24
L1981:
L1980:
L1978:
L1976:
	.dbline 4767
; 			     
; 			  }
L1941:
L1900:
L1858:
L1816:
L1785:
L1754:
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
	.dbline 4773
; //Ali-Add End */
; 		//}
; }
; /**************************************************************/
; unsigned char SAVE_MODE5_SOURCE(unsigned char data)
; {
	.dbline 4776
;  unsigned char input_source;
;  
;  if ((data & 0x40) != 0)
	sbrs R16,6
	rjmp L1984
X1023:
	.dbline 4777
; 	input_source = 4;	 // turn on input 4
	ldi R20,4
	xjmp L1985
L1984:
	.dbline 4778
;  else if ((data & 0x10) != 0)
	sbrs R16,4
	rjmp L1986
X1024:
	.dbline 4779
; 	input_source = 3;	 // turn on input 3
	ldi R20,3
	xjmp L1987
L1986:
	.dbline 4780
;  else if ((data & 0x04) != 0)
	sbrs R16,2
	rjmp L1988
X1025:
	.dbline 4781
; 	input_source = 2;	 // turn on input 2
	ldi R20,2
	xjmp L1989
L1988:
	.dbline 4782
;  else if ((data & 0x02) != 0)
	sbrs R16,1
	rjmp L1990
X1026:
	.dbline 4783
; 	input_source = 1;	 // turn on input 1
	ldi R20,1
L1990:
L1989:
L1987:
L1985:
	.dbline 4785
; 	
; return input_source;
	mov R16,R20
	.dbline -2
L1983:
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
	.dbline 4789
; }
; /**************************************************************/
; unsigned char MODE5_SOURCE_CHANGE(unsigned char input_source)
; {
	.dbline 4792
;  unsigned char data;
;  
;  	switch(input_source){
	mov R20,R16
	clr R21
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	breq L1996
X1027:
	cpi R20,2
	ldi R30,0
	cpc R21,R30
	breq L1997
X1028:
	cpi R20,3
	ldi R30,0
	cpc R21,R30
	breq L1998
X1029:
	xjmp L1993
L1996:
	.dbline 4794
; 		case 1:
; 			 data = 0x02;
	ldi R20,2
	.dbline 4795
; 			 break;
	xjmp L1994
L1997:
	.dbline 4797
; 		case 2:
; 			 data = 0x04;
	ldi R20,4
	.dbline 4798
; 			 break;
	xjmp L1994
L1998:
	.dbline 4800
; 		case 3:
; 			 data = 0x10;
	ldi R20,16
	.dbline 4801
; 			 break;
	xjmp L1994
L1993:
	.dbline 4803
; 		default:
; 			 data = 0x40;
	ldi R20,64
	.dbline 4804
; 			 }
L1994:
	.dbline 4805
;  return data;
	mov R16,R20
	.dbline -2
L1992:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r data 20 c
	.dbsym r input_source 16 c
	.dbend
; }
