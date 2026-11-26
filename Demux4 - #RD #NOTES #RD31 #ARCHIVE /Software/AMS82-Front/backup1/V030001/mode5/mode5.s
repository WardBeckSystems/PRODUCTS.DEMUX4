	.module mode5.c
	.area text(rom, con, rel)
	.dbfile H:\AMS8\AMS82\Software\Atmel\Ams8e-5\v200w\mode5\mode5.c
	.dbfunc e MODE5_SOURCE_INCREMENT _MODE5_SOURCE_INCREMENT fV
	.area func_lit(rom, con, rel)
L140:
	.word `L5
	.word `L14
	.word `L23
	.word `L32
	.word `L41
	.word `L50
	.word `L59
	.word `L68
	.word `L77
	.word `L86
	.word `L95
	.word `L104
	.word `L113
	.word `L122
	.word `L131
	.area text(rom, con, rel)
	.dbfile H:\AMS8\AMS82\Software\Atmel\Ams8e-5\v200w\mode5\mode5.c
	.even
_MODE5_SOURCE_INCREMENT::
	xcall push_gset1
	.dbline -1
	.dbline 225
; #include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
; #include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.
; #include <eeprom.h>		//The EEPROM read and write functions
; 
; #define AES75						1
; #define AES110						2
; #define ANALOG						3
; #define SDI12						4
; #define SDI34						5
; #define ASSIGNS						0
; #define INTERNAL					0
; #define HD							0
; #define SD							1
; 
; #define NO							0
; #define YES							1
; 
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
	.dbline 226
;  preset_tally = 0;				 // no presets
	clr R2
	sts _preset_tally,R2
	.dbline 228
	lds R20,_source
	clr R21
	cpi R20,10
	ldi R30,0
	cpc R21,R30
	brge X1
	xjmp L2
X1:
	ldi R24,24
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge X2
	xjmp L2
X2:
	ldi R16,2
	ldi R17,0
	movw R18,R20
	xcall empy16s
	movw R30,R16
	ldi R24,<L140-20
	ldi R25,>L140-20
	add R30,R24
	adc R31,R25
	lpm R0,Z+
	lpm R1,Z
	movw R30,R0
	ijmp
X0:
	.dbline 228
;  
;  switch(source){
L5:
	.dbline 230
;  	 case SET1_ANALOG:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L6
	.dbline 230
	.dbline 231
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 232
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 233
; 			 }
	xjmp L3
L6:
	.dbline 234
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L8
	.dbline 234
	.dbline 235
; 		 	 source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 236
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 237
; 			 }
	xjmp L3
L8:
	.dbline 238
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L10
	lds R24,_audio_source_max
	cpi R24,5
	brne L10
	.dbline 238
	.dbline 239
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 240
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 241
; 			  }
	xjmp L3
L10:
	.dbline 242
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L12
	lds R24,_audio_source_max
	cpi R24,5
	brne L12
	.dbline 242
	.dbline 243
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 244
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 245
; 			  }
	xjmp L3
L12:
	.dbline 246
; 		 else{
	.dbline 247
; 	        source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 248
; 			mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 249
; 			}
	.dbline 250
; 		 break;
	xjmp L3
L14:
	.dbline 253
; 
; 	  case SET1_AES75:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L15
	.dbline 253
	.dbline 254
; 		 	source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 255
; 			mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 256
; 			}
	xjmp L3
L15:
	.dbline 257
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L17
	lds R24,_audio_source_max
	cpi R24,5
	brne L17
	.dbline 257
	.dbline 258
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 259
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 260
; 			 }
	xjmp L3
L17:
	.dbline 261
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L19
	lds R24,_audio_source_max
	cpi R24,5
	brne L19
	.dbline 261
	.dbline 262
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 263
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 264
; 			 }
	xjmp L3
L19:
	.dbline 265
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L21
	lds R24,_analog_available
	cpi R24,1
	brne L21
	.dbline 265
	.dbline 266
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 267
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 268
; 			 }
	xjmp L3
L21:
	.dbline 269
; 		 else{
	.dbline 270
; 		 	  source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 271
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 272
; 			  }
	.dbline 273
; 		 break;
	xjmp L3
L23:
	.dbline 276
; 
; 	 case SET1_AES110:
; 		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L24
	lds R24,_audio_source_max
	cpi R24,5
	brne L24
	.dbline 276
	.dbline 277
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 278
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 279
; 			  }
	xjmp L3
L24:
	.dbline 280
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L26
	lds R24,_audio_source_max
	cpi R24,5
	brne L26
	.dbline 280
	.dbline 281
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 282
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 283
; 			  }
	xjmp L3
L26:
	.dbline 284
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L28
	lds R24,_analog_available
	cpi R24,1
	brne L28
	.dbline 284
	.dbline 285
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 286
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 287
; 			  }
	xjmp L3
L28:
	.dbline 288
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L30
	.dbline 288
	.dbline 289
; 		 	  source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 290
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 291
; 			  }
	xjmp L3
L30:
	.dbline 292
; 		 else{
	.dbline 293
; 		 	 source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 294
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 295
; 			 }
	.dbline 296
; 		 break;
	xjmp L3
L32:
	.dbline 299
; 		 
; 	 case SET1_SDI12:
; 		 if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L33
	lds R24,_audio_source_max
	cpi R24,5
	brne L33
	.dbline 299
	.dbline 300
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 301
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 302
; 			  }
	xjmp L3
L33:
	.dbline 303
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L35
	lds R24,_analog_available
	cpi R24,1
	brne L35
	.dbline 303
	.dbline 304
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 305
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 306
; 			  }
	xjmp L3
L35:
	.dbline 307
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L37
	.dbline 307
	.dbline 308
; 		 	 source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 309
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 310
; 			 }
	xjmp L3
L37:
	.dbline 311
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L39
	.dbline 311
	.dbline 312
; 		 	  source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 313
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 314
; 			  }
	xjmp L3
L39:
	.dbline 315
; 		 else{
	.dbline 316
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 317
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 318
; 			  }
	.dbline 319
; 		 break;
	xjmp L3
L41:
	.dbline 322
; 
; 	 case SET1_SDI34:
; 		 if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L42
	lds R24,_analog_available
	cpi R24,1
	brne L42
	.dbline 322
	.dbline 323
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 324
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 325
; 			  }
	xjmp L3
L42:
	.dbline 326
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L44
	.dbline 326
	.dbline 327
; 		 	 source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 328
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 329
; 			 }
	xjmp L3
L44:
	.dbline 330
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L46
	.dbline 330
	.dbline 331
; 		 	  source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 332
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 333
; 			  }
	xjmp L3
L46:
	.dbline 334
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L48
	lds R24,_audio_source_max
	cpi R24,5
	brne L48
	.dbline 334
	.dbline 335
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 336
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 337
; 			  }
	xjmp L3
L48:
	.dbline 338
; 		 else{
	.dbline 339
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 340
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 341
; 			  }
	.dbline 342
; 		 break;
	xjmp L3
L50:
	.dbline 345
; 
;      case SET2_ANALOG:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L51
	.dbline 345
	.dbline 346
; 		 	 source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 347
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 348
; 			 }
	xjmp L3
L51:
	.dbline 349
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L53
	.dbline 349
	.dbline 350
; 		 	  source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 351
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 352
; 			  }			  
	xjmp L3
L53:
	.dbline 353
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L55
	lds R24,_audio_source_max
	cpi R24,5
	brne L55
	.dbline 353
	.dbline 354
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 355
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 356
; 			  }
	xjmp L3
L55:
	.dbline 357
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L57
	lds R24,_audio_source_max
	cpi R24,5
	brne L57
	.dbline 357
	.dbline 358
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 359
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 360
; 			  }
	xjmp L3
L57:
	.dbline 361
; 		 else{
	.dbline 362
; 	          source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 363
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 364
; 			  }
	.dbline 365
; 		 break;
	xjmp L3
L59:
	.dbline 368
; 
; 	  case SET2_AES75:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L60
	.dbline 368
	.dbline 369
; 		 	 source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 370
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 371
; 			 }
	xjmp L3
L60:
	.dbline 372
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L62
	lds R24,_audio_source_max
	cpi R24,5
	brne L62
	.dbline 372
	.dbline 373
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 374
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 375
; 			  }
	xjmp L3
L62:
	.dbline 376
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L64
	lds R24,_audio_source_max
	cpi R24,5
	brne L64
	.dbline 376
	.dbline 377
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 378
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 379
; 			  }
	xjmp L3
L64:
	.dbline 380
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L66
	lds R24,_analog_available
	cpi R24,1
	brne L66
	.dbline 380
	.dbline 381
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 382
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 383
; 			  }
	xjmp L3
L66:
	.dbline 384
; 		 else{
	.dbline 385
; 		 	  source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 386
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 387
; 			  }
	.dbline 388
; 		 break;
	xjmp L3
L68:
	.dbline 391
; 
; 	 case SET2_AES110:
; 		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L69
	lds R24,_audio_source_max
	cpi R24,5
	brne L69
	.dbline 391
	.dbline 392
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 393
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 394
; 			  }
	xjmp L3
L69:
	.dbline 395
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L71
	lds R24,_audio_source_max
	cpi R24,5
	brne L71
	.dbline 395
	.dbline 396
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 397
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 398
; 			  }
	xjmp L3
L71:
	.dbline 399
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L73
	lds R24,_analog_available
	cpi R24,1
	brne L73
	.dbline 399
	.dbline 400
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 401
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 402
; 			  }
	xjmp L3
L73:
	.dbline 403
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L75
	.dbline 403
	.dbline 404
; 		 	  source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 405
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 406
; 			  }
	xjmp L3
L75:
	.dbline 407
; 		 else{
	.dbline 408
; 		 	 source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 409
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 410
; 			 }
	.dbline 411
; 		 break;
	xjmp L3
L77:
	.dbline 415
; 	
; 	 
; 	 case SET2_SDI12:
; 		 if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L78
	lds R24,_audio_source_max
	cpi R24,5
	brne L78
	.dbline 415
	.dbline 416
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 417
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 418
; 			  }
	xjmp L3
L78:
	.dbline 419
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L80
	lds R24,_analog_available
	cpi R24,1
	brne L80
	.dbline 419
	.dbline 420
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 421
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 422
; 			  }
	xjmp L3
L80:
	.dbline 423
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L82
	.dbline 423
	.dbline 424
; 		 	 source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 425
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 426
; 			 }
	xjmp L3
L82:
	.dbline 427
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L84
	.dbline 427
	.dbline 428
; 		 	 source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 429
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 430
; 			 }
	xjmp L3
L84:
	.dbline 431
; 		 else{
	.dbline 432
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 433
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 434
; 			  }
	.dbline 435
; 		 break;
	xjmp L3
L86:
	.dbline 438
; 
; 	 case SET2_SDI34:
; 		 if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L87
	lds R24,_analog_available
	cpi R24,1
	brne L87
	.dbline 438
	.dbline 439
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 440
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 441
; 			  }
	xjmp L3
L87:
	.dbline 442
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L89
	.dbline 442
	.dbline 443
; 		 	  source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 444
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 445
; 			  }
	xjmp L3
L89:
	.dbline 446
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L91
	.dbline 446
	.dbline 447
; 		 	  source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 448
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 449
; 			  }
	xjmp L3
L91:
	.dbline 450
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L93
	lds R24,_audio_source_max
	cpi R24,5
	brne L93
	.dbline 450
	.dbline 451
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 452
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 453
; 			  }
	xjmp L3
L93:
	.dbline 454
; 		 else{
	.dbline 455
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 456
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 457
; 			  }
	.dbline 458
; 		 break;
	xjmp L3
L95:
	.dbline 461
; 
; 	 case SET3_ANALOG:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L96
	.dbline 461
	.dbline 462
; 		 	 source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 463
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 464
; 			 }
	xjmp L3
L96:
	.dbline 465
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L98
	.dbline 465
	.dbline 466
; 		 	  source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 467
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 468
; 			  }
	xjmp L3
L98:
	.dbline 469
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L100
	lds R24,_audio_source_max
	cpi R24,5
	brne L100
	.dbline 469
	.dbline 470
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 471
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 472
; 			  }
	xjmp L3
L100:
	.dbline 473
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L102
	lds R24,_audio_source_max
	cpi R24,5
	brne L102
	.dbline 473
	.dbline 474
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 475
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 476
; 			  }
	xjmp L3
L102:
	.dbline 477
; 		 else{
	.dbline 478
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 479
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 480
; 			  }
	.dbline 481
; 		 break;
	xjmp L3
L104:
	.dbline 484
; 
; 	 case SET3_AES75:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L105
	.dbline 484
	.dbline 485
; 		 	 source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 486
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 487
; 			 }
	xjmp L3
L105:
	.dbline 488
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L107
	lds R24,_audio_source_max
	cpi R24,5
	brne L107
	.dbline 488
	.dbline 489
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 490
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 491
; 			  }
	xjmp L3
L107:
	.dbline 492
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L109
	lds R24,_audio_source_max
	cpi R24,5
	brne L109
	.dbline 492
	.dbline 493
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 494
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 495
; 			  }
	xjmp L3
L109:
	.dbline 496
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L111
	lds R24,_analog_available
	cpi R24,1
	brne L111
	.dbline 496
	.dbline 497
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 498
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 499
; 			  }
	xjmp L3
L111:
	.dbline 500
; 		 else{
	.dbline 501
; 		 	  source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 502
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 503
; 			  }
	.dbline 504
; 		 break;
	xjmp L3
L113:
	.dbline 507
; 
; 	 case SET3_AES110:
; 		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L114
	lds R24,_audio_source_max
	cpi R24,5
	brne L114
	.dbline 507
	.dbline 508
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 509
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 510
; 			  }
	xjmp L3
L114:
	.dbline 511
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L116
	lds R24,_audio_source_max
	cpi R24,5
	brne L116
	.dbline 511
	.dbline 512
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 513
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 514
; 			  }
	xjmp L3
L116:
	.dbline 515
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L118
	lds R24,_analog_available
	cpi R24,1
	brne L118
	.dbline 515
	.dbline 516
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 517
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 518
; 			  }
	xjmp L3
L118:
	.dbline 519
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L120
	.dbline 519
	.dbline 520
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 521
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 522
; 			 }
	xjmp L3
L120:
	.dbline 523
; 		 else{ 
	.dbline 524
; 		 	 source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 525
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 526
; 			 }
	.dbline 527
; 		 break;
	xjmp L3
L122:
	.dbline 531
; 	
; 	 
; 	 case SET3_SDI12:
; 		 if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L123
	lds R24,_audio_source_max
	cpi R24,5
	brne L123
	.dbline 531
	.dbline 532
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 533
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 534
; 			  }
	xjmp L3
L123:
	.dbline 535
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L125
	lds R24,_analog_available
	cpi R24,1
	brne L125
	.dbline 535
	.dbline 536
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 537
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 538
; 			  }
	xjmp L3
L125:
	.dbline 539
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L127
	.dbline 539
	.dbline 540
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 541
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 542
; 			 }
	xjmp L3
L127:
	.dbline 543
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L129
	.dbline 543
	.dbline 544
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 545
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 546
; 			  }
	xjmp L3
L129:
	.dbline 547
; 		 else{
	.dbline 548
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 549
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 550
; 			  }
	.dbline 551
; 		 break;
	xjmp L3
L131:
	.dbline 554
; 
; 	 case SET3_SDI34:
; 		 if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L132
	lds R24,_analog_available
	cpi R24,1
	brne L132
	.dbline 554
	.dbline 555
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 556
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 557
; 			  }
	xjmp L3
L132:
	.dbline 558
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L134
	.dbline 558
	.dbline 559
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 560
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 561
; 			 }
	xjmp L3
L134:
	.dbline 562
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L136
	.dbline 562
	.dbline 563
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 564
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 565
; 			  }
	xjmp L3
L136:
	.dbline 566
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L138
	lds R24,_audio_source_max
	cpi R24,5
	brne L138
	.dbline 566
	.dbline 567
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 568
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 569
; 			  }
	xjmp L3
L138:
	.dbline 570
; 		 else{
	.dbline 571
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 572
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 573
; 			  }
	.dbline 574
; 		 break;
	xjmp L3
L2:
	.dbline 578
	nop
	.dbline 579
L3:
	.dbline -2
L1:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e MODE5_SOURCE_DECREMENT _MODE5_SOURCE_DECREMENT fV
	.area func_lit(rom, con, rel)
L281:
	.word `L146
	.word `L155
	.word `L164
	.word `L173
	.word `L182
	.word `L191
	.word `L200
	.word `L209
	.word `L218
	.word `L227
	.word `L236
	.word `L245
	.word `L254
	.word `L263
	.word `L272
	.area text(rom, con, rel)
	.dbfile H:\AMS8\AMS82\Software\Atmel\Ams8e-5\v200w\mode5\mode5.c
	.even
_MODE5_SOURCE_DECREMENT::
	xcall push_gset1
	.dbline -1
	.dbline 583
; 		 
; 	 
; 	 default:
; 			NOP();
; 			}
; 	}
; 	/*****************************************************************/
; 	void MODE5_SOURCE_DECREMENT(void)
; 	{
	.dbline 584
; 	 preset_tally = 0;				 // no presets
	clr R2
	sts _preset_tally,R2
	.dbline 586
	lds R20,_source
	clr R21
	cpi R20,10
	ldi R30,0
	cpc R21,R30
	brge X4
	xjmp L143
X4:
	ldi R24,24
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge X5
	xjmp L143
X5:
	ldi R16,2
	ldi R17,0
	movw R18,R20
	xcall empy16s
	movw R30,R16
	ldi R24,<L281-20
	ldi R25,>L281-20
	add R30,R24
	adc R31,R25
	lpm R0,Z+
	lpm R1,Z
	movw R30,R0
	ijmp
X3:
	.dbline 586
;   
; 	 switch(source){
L146:
	.dbline 588
;  	 case SET1_ANALOG:
; 		 if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L147
	lds R24,_audio_source_max
	cpi R24,5
	brne L147
	.dbline 588
	.dbline 589
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 590
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 591
; 			  }
	xjmp L144
L147:
	.dbline 592
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L149
	lds R24,_audio_source_max
	cpi R24,5
	brne L149
	.dbline 592
	.dbline 593
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 594
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 595
; 			  }
	xjmp L144
L149:
	.dbline 596
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L151
	.dbline 596
	.dbline 597
; 		 	  source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 598
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 599
; 			  }
	xjmp L144
L151:
	.dbline 600
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L153
	.dbline 600
	.dbline 601
; 		 	 source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 602
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 603
; 			 }
	xjmp L144
L153:
	.dbline 604
; 		 else{
	.dbline 605
; 	          source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 606
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 607
; 			  }
	.dbline 608
; 		 break;
	xjmp L144
L155:
	.dbline 611
; 
; 	  case SET1_AES75:
; 		 if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L156
	lds R24,_analog_available
	cpi R24,1
	brne L156
	.dbline 611
	.dbline 612
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 613
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 614
; 			  }
	xjmp L144
L156:
	.dbline 615
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L158
	lds R24,_audio_source_max
	cpi R24,5
	brne L158
	.dbline 615
	.dbline 616
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 617
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 618
; 			  }
	xjmp L144
L158:
	.dbline 619
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L160
	lds R24,_audio_source_max
	cpi R24,5
	brne L160
	.dbline 619
	.dbline 620
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 621
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 622
; 			  }
	xjmp L144
L160:
	.dbline 623
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L162
	.dbline 623
	.dbline 624
; 		 	  source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 625
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 626
; 			  }
	xjmp L144
L162:
	.dbline 627
; 		 else{
	.dbline 628
; 		 	  source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 629
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 630
; 			  }
	.dbline 631
; 		 break;
	xjmp L144
L164:
	.dbline 634
; 
; 	 case SET1_AES110:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L165
	.dbline 634
	.dbline 635
; 		 	  source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 636
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 637
; 			  }
	xjmp L144
L165:
	.dbline 638
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L167
	lds R24,_analog_available
	cpi R24,1
	brne L167
	.dbline 638
	.dbline 639
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 640
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 641
; 			  }
	xjmp L144
L167:
	.dbline 642
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L169
	lds R24,_audio_source_max
	cpi R24,5
	brne L169
	.dbline 642
	.dbline 643
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 644
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 645
; 			  }
	xjmp L144
L169:
	.dbline 646
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L171
	lds R24,_audio_source_max
	cpi R24,5
	brne L171
	.dbline 646
	.dbline 647
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 648
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 649
; 			  }
	xjmp L144
L171:
	.dbline 650
; 		 else{
	.dbline 651
; 		 	 source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 652
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 653
; 			 }
	.dbline 654
; 		 break;
	xjmp L144
L173:
	.dbline 657
; 		 
; 	 case SET1_SDI12:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L174
	.dbline 657
	.dbline 658
; 		 	 source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 659
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 660
; 			 }
	xjmp L144
L174:
	.dbline 661
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L176
	.dbline 661
	.dbline 662
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 663
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 664
; 			 }
	xjmp L144
L176:
	.dbline 665
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L178
	lds R24,_analog_available
	cpi R24,1
	brne L178
	.dbline 665
	.dbline 666
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 667
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 668
; 			  }
	xjmp L144
L178:
	.dbline 669
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L180
	lds R24,_audio_source_max
	cpi R24,5
	brne L180
	.dbline 669
	.dbline 670
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 671
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 672
; 			  }
	xjmp L144
L180:
	.dbline 673
; 		 else{
	.dbline 674
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 675
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 676
; 			  }
	.dbline 677
; 		 break;
	xjmp L144
L182:
	.dbline 680
; 
; 	 case SET1_SDI34:
; 		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L183
	lds R24,_audio_source_max
	cpi R24,5
	brne L183
	.dbline 680
	.dbline 681
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 682
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 683
; 			  }
	xjmp L144
L183:
	.dbline 684
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L185
	.dbline 684
	.dbline 685
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 686
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 687
; 			  }
	xjmp L144
L185:
	.dbline 688
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L187
	.dbline 688
	.dbline 689
; 		 	 source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 690
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 691
; 			 }
	xjmp L144
L187:
	.dbline 692
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L189
	lds R24,_analog_available
	cpi R24,1
	brne L189
	.dbline 692
	.dbline 693
; 		 	  source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 694
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 695
; 			  }
	xjmp L144
L189:
	.dbline 696
; 		 else{
	.dbline 697
; 		 	  source = SET3_SDI34;
	ldi R24,24
	sts _source,R24
	.dbline 698
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 699
; 			  }
	.dbline 700
; 		 break;
	xjmp L144
L191:
	.dbline 703
; 
;      case SET2_ANALOG:
; 		 if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L192
	lds R24,_audio_source_max
	cpi R24,5
	brne L192
	.dbline 703
	.dbline 704
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 705
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 706
; 			  }
	xjmp L144
L192:
	.dbline 707
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L194
	lds R24,_audio_source_max
	cpi R24,5
	brne L194
	.dbline 707
	.dbline 708
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 709
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 710
; 			  }
	xjmp L144
L194:
	.dbline 711
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L196
	.dbline 711
	.dbline 712
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 713
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 714
; 			  }
	xjmp L144
L196:
	.dbline 715
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L198
	.dbline 715
	.dbline 716
; 		 	  source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 717
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 718
; 			  }
	xjmp L144
L198:
	.dbline 719
; 		 else{
	.dbline 720
; 	          source = SET1_ANALOG;
	ldi R24,10
	sts _source,R24
	.dbline 721
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 722
; 			  }
	.dbline 723
; 		 break;
	xjmp L144
L200:
	.dbline 726
; 
; 	  case SET2_AES75:
; 		 if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L201
	lds R24,_analog_available
	cpi R24,1
	brne L201
	.dbline 726
	.dbline 727
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 728
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 729
; 			  }
	xjmp L144
L201:
	.dbline 730
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L203
	lds R24,_audio_source_max
	cpi R24,5
	brne L203
	.dbline 730
	.dbline 731
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 732
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 733
; 			  }
	xjmp L144
L203:
	.dbline 734
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L205
	lds R24,_audio_source_max
	cpi R24,5
	brne L205
	.dbline 734
	.dbline 735
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 736
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 737
; 			  }
	xjmp L144
L205:
	.dbline 738
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L207
	.dbline 738
	.dbline 739
; 		 	  source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 740
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 741
; 			  }
	xjmp L144
L207:
	.dbline 742
; 		 else{
	.dbline 743
; 		 	  source = SET1_AES75;
	ldi R24,11
	sts _source,R24
	.dbline 744
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 745
; 			  }
	.dbline 746
; 		 break;
	xjmp L144
L209:
	.dbline 749
; 
; 	 case SET2_AES110:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L210
	.dbline 749
	.dbline 750
; 		 	  source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 751
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 752
; 			  }
	xjmp L144
L210:
	.dbline 753
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L212
	lds R24,_analog_available
	cpi R24,1
	brne L212
	.dbline 753
	.dbline 754
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 755
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 756
; 			  }
	xjmp L144
L212:
	.dbline 757
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L214
	lds R24,_audio_source_max
	cpi R24,5
	brne L214
	.dbline 757
	.dbline 758
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 759
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 760
; 			  }
	xjmp L144
L214:
	.dbline 761
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L216
	lds R24,_audio_source_max
	cpi R24,5
	brne L216
	.dbline 761
	.dbline 762
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 763
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 764
; 			  }
	xjmp L144
L216:
	.dbline 765
; 		 else{
	.dbline 766
; 		 	 source = SET1_AES110;
	ldi R24,12
	sts _source,R24
	.dbline 767
; 			 mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 768
; 			 }
	.dbline 769
; 		 break;
	xjmp L144
L218:
	.dbline 773
; 	
; 	 
; 	 case SET2_SDI12:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L219
	.dbline 773
	.dbline 774
; 		 	 source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 775
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 776
; 			 }
	xjmp L144
L219:
	.dbline 777
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L221
	.dbline 777
	.dbline 778
; 		 	 source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 779
; 			 mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 780
; 			 }
	xjmp L144
L221:
	.dbline 781
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L223
	lds R24,_analog_available
	cpi R24,1
	brne L223
	.dbline 781
	.dbline 782
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 783
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 784
; 			  }
	xjmp L144
L223:
	.dbline 785
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L225
	lds R24,_audio_source_max
	cpi R24,5
	brne L225
	.dbline 785
	.dbline 786
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 787
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 788
; 			  }
	xjmp L144
L225:
	.dbline 789
; 		 else{
	.dbline 790
; 		 	  source = SET1_SDI12;
	ldi R24,13
	sts _source,R24
	.dbline 791
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 792
; 			  }
	.dbline 793
; 		 break;
	xjmp L144
L227:
	.dbline 796
; 
; 	 case SET2_SDI34:
; 		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L228
	lds R24,_audio_source_max
	cpi R24,5
	brne L228
	.dbline 796
	.dbline 797
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 798
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 799
; 			  }
	xjmp L144
L228:
	.dbline 800
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L230
	.dbline 800
	.dbline 801
; 		 	  source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 802
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 803
; 			  }
	xjmp L144
L230:
	.dbline 804
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L232
	.dbline 804
	.dbline 805
; 		 	  source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 806
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 807
; 			  }
	xjmp L144
L232:
	.dbline 808
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L234
	lds R24,_analog_available
	cpi R24,1
	brne L234
	.dbline 808
	.dbline 809
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 810
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 811
; 			  }
	xjmp L144
L234:
	.dbline 812
; 		 else{
	.dbline 813
; 		 	  source = SET1_SDI34;
	ldi R24,14
	sts _source,R24
	.dbline 814
; 			  mode5_setup = SET1;
	ldi R24,1
	sts _mode5_setup,R24
	.dbline 815
; 			  }
	.dbline 816
; 		 break;
	xjmp L144
L236:
	.dbline 819
; 
; 	 case SET3_ANALOG:
; 		 if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L237
	lds R24,_audio_source_max
	cpi R24,5
	brne L237
	.dbline 819
	.dbline 820
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 821
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 822
; 			  }
	xjmp L144
L237:
	.dbline 823
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L239
	lds R24,_audio_source_max
	cpi R24,5
	brne L239
	.dbline 823
	.dbline 824
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 825
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 826
; 			  }
	xjmp L144
L239:
	.dbline 827
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L241
	.dbline 827
	.dbline 828
; 		 	  source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 829
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 830
; 			  }
	xjmp L144
L241:
	.dbline 831
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L243
	.dbline 831
	.dbline 832
; 		 	  source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 833
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 834
; 			  }
	xjmp L144
L243:
	.dbline 835
; 		 else{
	.dbline 836
; 		 	  source = SET2_ANALOG;
	ldi R24,15
	sts _source,R24
	.dbline 837
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 838
; 			  }
	.dbline 839
; 		 break;
	xjmp L144
L245:
	.dbline 842
; 
; 	 case SET3_AES75:
; 		 if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L246
	lds R24,_analog_available
	cpi R24,1
	brne L246
	.dbline 842
	.dbline 843
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 844
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 845
; 			  }
	xjmp L144
L246:
	.dbline 846
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L248
	lds R24,_audio_source_max
	cpi R24,5
	brne L248
	.dbline 846
	.dbline 847
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 848
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 849
; 			  }
	xjmp L144
L248:
	.dbline 850
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L250
	lds R24,_audio_source_max
	cpi R24,5
	brne L250
	.dbline 850
	.dbline 851
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 852
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 853
; 			  }
	xjmp L144
L250:
	.dbline 854
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L252
	.dbline 854
	.dbline 855
; 		 	  source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 856
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 857
; 			  }
	xjmp L144
L252:
	.dbline 858
; 		 else{
	.dbline 859
; 		 	  source = SET2_AES75;
	ldi R24,16
	sts _source,R24
	.dbline 860
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 861
; 			  } 
	.dbline 862
; 		 break;
	xjmp L144
L254:
	.dbline 865
; 
; 	 case SET3_AES110:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L255
	.dbline 865
	.dbline 866
; 		 	 source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 867
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 868
; 			 }
	xjmp L144
L255:
	.dbline 869
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L257
	lds R24,_analog_available
	cpi R24,1
	brne L257
	.dbline 869
	.dbline 870
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 871
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 872
; 			  }
	xjmp L144
L257:
	.dbline 873
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L259
	lds R24,_audio_source_max
	cpi R24,5
	brne L259
	.dbline 873
	.dbline 874
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 875
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 876
; 			  }
	xjmp L144
L259:
	.dbline 877
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L261
	lds R24,_audio_source_max
	cpi R24,5
	brne L261
	.dbline 877
	.dbline 878
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 879
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 880
; 			  }
	xjmp L144
L261:
	.dbline 881
; 		 else{ 
	.dbline 882
; 		 	   source = SET2_AES110;
	ldi R24,17
	sts _source,R24
	.dbline 883
; 			   mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 884
; 			   }
	.dbline 885
; 		 break;
	xjmp L144
L263:
	.dbline 889
; 	
; 	 
; 	 case SET3_SDI12:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L264
	.dbline 889
	.dbline 890
; 		 	 source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 891
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 892
; 			 }
	xjmp L144
L264:
	.dbline 893
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L266
	.dbline 893
	.dbline 894
; 		 	 source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 895
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 896
; 			 }
	xjmp L144
L266:
	.dbline 897
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L268
	lds R24,_analog_available
	cpi R24,1
	brne L268
	.dbline 897
	.dbline 898
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 899
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 900
; 			  }
	xjmp L144
L268:
	.dbline 901
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L270
	lds R24,_audio_source_max
	cpi R24,5
	brne L270
	.dbline 901
	.dbline 902
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 903
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 904
; 			  }
	xjmp L144
L270:
	.dbline 905
; 		 else{
	.dbline 906
; 		 	  source = SET2_SDI12;
	ldi R24,18
	sts _source,R24
	.dbline 907
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 908
; 			  }
	.dbline 909
; 		 break;
	xjmp L144
L272:
	.dbline 912
; 
; 	 case SET3_SDI34:
; 		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L273
	lds R24,_audio_source_max
	cpi R24,5
	brne L273
	.dbline 912
	.dbline 913
; 		 	  source = SET3_SDI12;
	ldi R24,23
	sts _source,R24
	.dbline 914
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 915
; 			  }
	xjmp L144
L273:
	.dbline 916
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L275
	.dbline 916
	.dbline 917
; 		 	  source = SET3_AES110;
	ldi R24,22
	sts _source,R24
	.dbline 918
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 919
; 			  }
	xjmp L144
L275:
	.dbline 920
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L277
	.dbline 920
	.dbline 921
; 		 	 source = SET3_AES75;
	ldi R24,21
	sts _source,R24
	.dbline 922
; 			 mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 923
; 			 }
	xjmp L144
L277:
	.dbline 924
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L279
	lds R24,_analog_available
	cpi R24,1
	brne L279
	.dbline 924
	.dbline 925
; 		 	  source = SET3_ANALOG;
	ldi R24,20
	sts _source,R24
	.dbline 926
; 			  mode5_setup = SET3;
	ldi R24,3
	sts _mode5_setup,R24
	.dbline 927
; 			  }
	xjmp L144
L279:
	.dbline 928
; 		 else{
	.dbline 929
; 		 	  source = SET2_SDI34;
	ldi R24,19
	sts _source,R24
	.dbline 930
; 			  mode5_setup = SET2;
	ldi R24,2
	sts _mode5_setup,R24
	.dbline 931
; 			  }
	.dbline 932
; 		 break;
	xjmp L144
L143:
	.dbline 936
	nop
	.dbline 937
L144:
	.dbline -2
L142:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e MODE5_TRANSLATE_PUSHBUTTONS _MODE5_TRANSLATE_PUSHBUTTONS fV
;          data1 -> R20
	.even
_MODE5_TRANSLATE_PUSHBUTTONS::
	xcall push_gset2
	mov R20,R16
	.dbline -1
	.dbline 941
; 		 
; 	 
; 	 default:
; 			NOP();
; 			}
; 	}
; /**************************************************************************/
; void MODE5_TRANSLATE_PUSHBUTTONS(unsigned char data1)
; {
	.dbline 942
	lds R24,_mode5_setup
	cpi R24,2
	breq L286
	cpi R24,1
	breq X12
	xjmp L284
X12:
L286:
	.dbline 942
;  if ((mode5_setup == SET2) || (mode5_setup == SET1)){
	.dbline 943
;  	if (input_refresh == YES){
	lds R24,_input_refresh
	cpi R24,1
	breq X13
	xjmp L285
X13:
	.dbline 943
	.dbline 944
;  	   switch (screen){
	lds R22,_screen
	clr R23
	cpi R22,11
	ldi R30,0
	cpc R23,R30
	brne X14
	xjmp L384
X14:
	cpi R22,12
	ldi R30,0
	cpc R23,R30
	brne X15
	xjmp L398
X15:
	ldi R24,12
	ldi R25,0
	cp R24,R22
	cpc R25,R23
	brlt L442
L441:
	cpi R22,1
	ldi R30,0
	cpc R23,R30
	breq L292
	cpi R22,3
	ldi R30,0
	cpc R23,R30
	brne X16
	xjmp L327
X16:
	xjmp L289
L442:
	cpi R22,100
	ldi R30,0
	cpc R23,R30
	brne X17
	xjmp L290
X17:
	cpi R22,101
	ldi R30,0
	cpc R23,R30
	brne X18
	xjmp L290
X18:
	cpi R22,102
	ldi R30,0
	cpc R23,R30
	brne X19
	xjmp L290
X19:
	cpi R22,103
	ldi R30,0
	cpc R23,R30
	brne X20
	xjmp L290
X20:
	cpi R22,104
	ldi R30,0
	cpc R23,R30
	brne X21
	xjmp L290
X21:
	xjmp L289
X6:
	.dbline 944
L292:
	.dbline 946
; 	   case SOURCE_SCREEN:			// different source inputs
; 		 activity_counter = 0;		//reset the counter for supplementary screens
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 948
; 		 
; 		 communication_mode = SOURCE_SCREEN;
	ldi R24,1
	sts _communication_mode,R24
	.dbline 950
; 		 
;  		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R20,1
	rjmp L293
	.dbline 950
	.dbline 951
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	sts _refresh,R24
	.dbline 953
; 		 
; 			preset = 0;
	sts _preset,R2
	.dbline 954
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 955
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 957
; 			
; 			if ((input & 0x40) == 0){
	sbrc R24,6
	rjmp L295
	.dbline 957
	.dbline 958
; 			   input |=  0x40;	 // turn on input 4
	ori R24,64
	sts _input,R24
	.dbline 959
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 960
; 			   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 961
; 			   s_input_number = NO4;
	sts _s_input_number,R24
	.dbline 965
; 			   //if ((source == SDI12) || (source == SDI34)){
; 			   //	  s_input_number = NO2;
; 				  
; 			}
L295:
	.dbline 966
; 		 }
L293:
	.dbline 968
;  		 
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R20,3
	rjmp L297
	.dbline 968
	.dbline 969
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 971
; 		 
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 972
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 973
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 975
; 			
; 			if ((input & 0x10) == 0){
	sbrc R24,4
	rjmp L299
	.dbline 975
	.dbline 976
; 			   input |= 0x10;	 // turn on input 3
	ori R24,16
	sts _input,R24
	.dbline 977
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 978
; 			   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 979
; 			   s_input_number = NO3;
	sts _s_input_number,R24
	.dbline 983
; 			   //if ((source == SDI12) || (source == SDI34)){
; 			   //	  s_input_number = NO1;
; 				  
; 			}
L299:
	.dbline 984
; 		  }
L297:
	.dbline 986
;  		 
; 		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R20,5
	rjmp L301
	.dbline 986
	.dbline 987
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 989
; 		 
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 990
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 991
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 993
; 			
; 			if ((input & 0x04) == 0){
	sbrc R24,2
	rjmp L303
	.dbline 993
	.dbline 994
; 			   input |= 0x04;	 // turn on input 2
	ori R24,4
	sts _input,R24
	.dbline 995
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 996
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 997
; 			   s_input_number = NO2;
	sts _s_input_number,R24
	.dbline 999
; 			   
; 			}
L303:
	.dbline 1000
; 		 }
L301:
	.dbline 1002
;  		 
; 		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R20,6
	rjmp L305
	.dbline 1002
	.dbline 1003
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1005
; 		 
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1006
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1007
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1009
; 			
; 			if ((input & 0x02) == 0){
	sbrc R24,1
	rjmp L307
	.dbline 1009
	.dbline 1010
; 			   input |= 0x02;	 // turn on input 1
	ori R24,2
	sts _input,R24
	.dbline 1011
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 1012
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 1013
; 			   s_input_number = NO1;
	sts _s_input_number,R24
	.dbline 1014
; 			}
L307:
	.dbline 1015
; 		 }
L305:
	.dbline 1019
;  		 
; 		 // PRESET CHANGES
; 		 
; 		 if (mode5_setup != SET1){
	lds R24,_mode5_setup
	cpi R24,1
	brne X22
	xjmp L309
X22:
	.dbline 1019
	.dbline 1020
; 			if ((data1 & 0x01) != 0){	 // preset D
	sbrs R20,0
	rjmp L311
	.dbline 1020
	.dbline 1021
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1022
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1023
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1025
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 1027
; 		 
; 		 	   if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L313
	.dbline 1027
	.dbline 1028
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 1029
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1030
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1031
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1032
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1033
; 			   	  }
L313:
	.dbline 1034
; 		 	}
L311:
	.dbline 1036
; 		 	
; 			if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R20,2
	rjmp L315
	.dbline 1036
	.dbline 1037
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1038
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1040
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1042
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 1044
; 		 
; 		 	   if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L317
	.dbline 1044
	.dbline 1045
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 1046
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1047
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1048
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1049
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1050
; 			   	  }
L317:
	.dbline 1051
; 		 	}
L315:
	.dbline 1053
; 		 	
; 			if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R20,4
	rjmp L319
	.dbline 1053
	.dbline 1054
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1055
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1057
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1059
; 		 
; 		 	   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 1061
; 		 
; 		 	   if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L321
	.dbline 1061
	.dbline 1062
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 1063
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1064
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1065
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1066
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1067
; 			   	  }
L321:
	.dbline 1068
; 		 	}
L319:
	.dbline 1070
; 		 	
; 			if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R20,7
	rjmp L323
	.dbline 1070
	.dbline 1071
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1072
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1074
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1076
; 		 
; 		 	   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 1078
; 		 
; 		 	   if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L325
	.dbline 1078
	.dbline 1079
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 1080
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1081
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1082
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1083
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1084
; 			   	  }
L325:
	.dbline 1085
; 		    }
L323:
	.dbline 1086
; 		   }
L309:
	.dbline 1088
; 		   
; 		 SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 1089
; 		 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 1091
; 		 
; 		 break;
	xjmp L290
L327:
	.dbline 1094
; 		 
; 	case PRESET_SCREEN:			// different mix inputs
; 		 activity_counter = 0;
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 1095
; 		 screen_display = PRESET_SCREEN;	 // display the source screen
	ldi R24,3
	sts _screen_display,R24
	.dbline 1098
;  		 //information_refresh = YES; // send preset information
; 		 
; 		 communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1099
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 1101
; 		 
;  		 if ((data1 & 0x01) != 0){	 // preset D
	sbrs R20,0
	rjmp L328
	.dbline 1101
	.dbline 1102
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1103
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1104
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1105
;  	   	 	   if (((input & 0x80) != 0) && (preset_selector == LEFT)){
	lds R2,_input
	sbrs R2,7
	rjmp L330
	lds R2,_preset_selector
	tst R2
	brne L330
	.dbline 1105
	.dbline 1106
; 			   	  input |=  0x80;	  	 // turn on preset D
	lds R24,_input
	ori R24,128
	sts _input,R24
	.dbline 1107
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1108
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1109
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1110
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 1111
; 			   	  }
	xjmp L331
L330:
	.dbline 1112
; 			   else if (((input & 0x80) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,7
	rjmp L332
	lds R24,_preset_selector
	cpi R24,1
	brne L332
	.dbline 1112
	.dbline 1113
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 1114
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1115
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1116
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1117
; 			   	  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1118
; 			 	  }
	xjmp L333
L332:
	.dbline 1119
; 			   else if (((input & 0x80) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,7
	rjmp L334
	lds R24,_preset_selector
	cpi R24,2
	brne L334
	.dbline 1119
	.dbline 1120
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 1121
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1122
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1123
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1124
; 			   	  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 1125
; 			 	  }
	xjmp L335
L334:
	.dbline 1126
; 			   else if (((input & 0x80) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,7
	rjmp L336
	lds R24,_preset_selector
	cpi R24,3
	brne L336
	.dbline 1126
	.dbline 1127
; 			   	  input &= ~0x80;		// turn off preset D
	mov R24,R2
	andi R24,127
	sts _input,R24
	.dbline 1128
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1129
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1130
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 1131
; 			   	  }
	xjmp L337
L336:
	.dbline 1132
; 			   else{
	.dbline 1133
; 			   	  input |=  0x80;	  	 // turn on preset D
	lds R24,_input
	ori R24,128
	sts _input,R24
	.dbline 1134
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1135
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1136
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1137
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1138
; 			   	  }
L337:
L335:
L333:
L331:
	.dbline 1139
; 		 	}
L328:
	.dbline 1140
; 		 	if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R20,2
	rjmp L338
	.dbline 1140
	.dbline 1141
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1142
; 		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1143
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1145
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   if (((input & 0x20) != 0) && (preset_selector == LEFT)){
	lds R2,_input
	sbrs R2,5
	rjmp L340
	lds R2,_preset_selector
	tst R2
	brne L340
	.dbline 1145
	.dbline 1146
; 			   	  input |=  0x20;	  	 // turn on preset C
	lds R24,_input
	ori R24,32
	sts _input,R24
	.dbline 1147
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1148
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1149
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1150
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 1151
; 			   	  }
	xjmp L341
L340:
	.dbline 1152
; 			   else if (((input & 0x20) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,5
	rjmp L342
	lds R24,_preset_selector
	cpi R24,1
	brne L342
	.dbline 1152
	.dbline 1153
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 1154
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1155
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1156
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1157
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1158
; 			   	  }
	xjmp L343
L342:
	.dbline 1159
; 			   else if (((input & 0x20) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,5
	rjmp L344
	lds R24,_preset_selector
	cpi R24,2
	brne L344
	.dbline 1159
	.dbline 1160
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 1161
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1162
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1163
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1164
; 				  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 1165
; 			   	  }
	xjmp L345
L344:
	.dbline 1166
; 			   else if (((input & 0x20) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,5
	rjmp L346
	lds R24,_preset_selector
	cpi R24,3
	brne L346
	.dbline 1166
	.dbline 1167
; 			   	  input &= ~0x20;		// turn off preset C
	mov R24,R2
	andi R24,223
	sts _input,R24
	.dbline 1168
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1169
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1170
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 1171
; 			   	  }
	xjmp L347
L346:
	.dbline 1172
; 			   else{
	.dbline 1173
; 			   	  input |=  0x20;	  	 // turn on preset C
	lds R24,_input
	ori R24,32
	sts _input,R24
	.dbline 1174
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1175
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1176
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1177
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1178
; 			   	  }
L347:
L345:
L343:
L341:
	.dbline 1179
; 		 	}
L338:
	.dbline 1180
; 		 	if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R20,4
	rjmp L348
	.dbline 1180
	.dbline 1181
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1182
; 		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1183
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1185
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   if (((input & 0x08) != 0) && (preset_selector == LEFT)){
	lds R2,_input
	sbrs R2,3
	rjmp L350
	lds R2,_preset_selector
	tst R2
	brne L350
	.dbline 1185
	.dbline 1186
; 			   	  input |=  0x08;	  	 // turn on preset B
	lds R24,_input
	ori R24,8
	sts _input,R24
	.dbline 1187
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1188
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1189
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1190
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 1191
; 			   	  }
	xjmp L351
L350:
	.dbline 1192
; 			   else if (((input & 0x08) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,3
	rjmp L352
	lds R24,_preset_selector
	cpi R24,1
	brne L352
	.dbline 1192
	.dbline 1193
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 1194
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1195
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1196
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1197
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1198
; 			   	  }
	xjmp L353
L352:
	.dbline 1199
; 			   else if (((input & 0x08) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,3
	rjmp L354
	lds R24,_preset_selector
	cpi R24,2
	brne L354
	.dbline 1199
	.dbline 1200
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 1201
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1202
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1203
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1204
; 				  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 1205
; 			   	  }
	xjmp L355
L354:
	.dbline 1206
; 			   else if (((input & 0x08) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,3
	rjmp L356
	lds R24,_preset_selector
	cpi R24,3
	brne L356
	.dbline 1206
	.dbline 1207
; 			   	  input &= ~0x08;		// turn off preset B
	mov R24,R2
	andi R24,247
	sts _input,R24
	.dbline 1208
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1209
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1210
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 1211
; 			   	  }
	xjmp L357
L356:
	.dbline 1212
; 			   else{
	.dbline 1213
; 			   	  input |=  0x08;	  	 // turn on preset B
	lds R24,_input
	ori R24,8
	sts _input,R24
	.dbline 1214
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1215
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1216
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1217
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1218
; 			   	  }
L357:
L355:
L353:
L351:
	.dbline 1219
; 		 	}
L348:
	.dbline 1220
; 		 	if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R20,7
	rjmp L358
	.dbline 1220
	.dbline 1221
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1222
; 		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1223
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1225
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   if (((input & 0x01) != 0) && (preset_selector == LEFT)){
	lds R2,_input
	sbrs R2,0
	rjmp L360
	lds R2,_preset_selector
	tst R2
	brne L360
	.dbline 1225
	.dbline 1226
; 			   	  input |=  0x01;	  	 // turn on preset A
	lds R24,_input
	ori R24,1
	sts _input,R24
	.dbline 1227
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1228
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1229
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1230
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 1231
; 			   	  }
	xjmp L361
L360:
	.dbline 1232
; 			   else if (((input & 0x01) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,0
	rjmp L362
	lds R24,_preset_selector
	cpi R24,1
	brne L362
	.dbline 1232
	.dbline 1233
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 1234
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1235
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1236
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1237
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 1238
; 			   	  }
	xjmp L363
L362:
	.dbline 1239
; 			   else if (((input & 0x01) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,0
	rjmp L364
	lds R24,_preset_selector
	cpi R24,2
	brne L364
	.dbline 1239
	.dbline 1240
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 1241
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1242
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1243
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1244
; 				  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 1245
; 			   	  }
	xjmp L365
L364:
	.dbline 1246
; 			   else if (((input & 0x01) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,0
	rjmp L366
	lds R24,_preset_selector
	cpi R24,3
	brne L366
	.dbline 1246
	.dbline 1247
; 			   	  input &= ~0x01;		// turn off preset A
	mov R24,R2
	andi R24,254
	sts _input,R24
	.dbline 1248
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1249
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1250
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 1251
; 			   	  }
	xjmp L367
L366:
	.dbline 1252
; 			   else{
	.dbline 1253
; 			   	  input |=  0x01;	  	 // turn on preset A
	lds R24,_input
	ori R24,1
	sts _input,R24
	.dbline 1254
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1255
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1256
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1257
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1258
; 			   	  }
L367:
L365:
L363:
L361:
	.dbline 1259
; 		    }
L358:
	.dbline 1263
; 		 
; 		 // SOURCE CHANGES
; 		 
; 		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R20,1
	rjmp L368
	.dbline 1263
	.dbline 1265
;  	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1266
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 1267
; 		 	preset = 0;
	sts _preset,R2
	.dbline 1268
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1269
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1270
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1272
; 		 
; 		 	communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1274
; 		 
; 			if ((input & 0x40) == 0){
	lds R2,_input
	sbrc R2,6
	rjmp L370
	.dbline 1274
	.dbline 1275
; 			   input |=  0x40;	 // turn on input 4
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 1276
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 1277
; 			   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 1278
; 			   s_input_number = NO4;
	sts _s_input_number,R24
	.dbline 1279
; 			   }
L370:
	.dbline 1280
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1281
; 		 }
L368:
	.dbline 1282
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R20,3
	rjmp L372
	.dbline 1282
	.dbline 1284
;  	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1285
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 1286
; 		 	preset = 0;
	sts _preset,R2
	.dbline 1287
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1288
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1289
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1291
; 		 
; 		 	communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1293
; 		 
; 			if ((input & 0x10) == 0){
	lds R2,_input
	sbrc R2,4
	rjmp L374
	.dbline 1293
	.dbline 1294
; 			   input |= 0x10;	 // turn on input 3
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 1295
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 1296
; 			   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 1297
; 			   s_input_number = NO3;
	sts _s_input_number,R24
	.dbline 1298
; 			   }
L374:
	.dbline 1299
; 		  PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1300
; 		 }
L372:
	.dbline 1301
;  		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R20,5
	rjmp L376
	.dbline 1301
	.dbline 1303
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1304
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 1305
; 		 	preset = 0;
	sts _preset,R2
	.dbline 1306
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1307
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1308
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1310
; 		    
; 			communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1312
; 		 
; 			if ((input & 0x04) == 0){
	lds R2,_input
	sbrc R2,2
	rjmp L378
	.dbline 1312
	.dbline 1313
; 			   input |= 0x04;	 // turn on input 2
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 1314
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 1315
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 1316
; 			   s_input_number = NO2;
	sts _s_input_number,R24
	.dbline 1317
; 			   }
L378:
	.dbline 1318
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1319
; 		 }
L376:
	.dbline 1320
;  		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R20,6
	rjmp L380
	.dbline 1320
	.dbline 1322
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		    screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1323
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 1324
; 		 	preset = 0;
	sts _preset,R2
	.dbline 1325
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1326
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1327
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1329
; 		 
; 		    communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1331
; 		 
; 			if ((input & 0x02) == 0){
	lds R2,_input
	sbrc R2,1
	rjmp L382
	.dbline 1331
	.dbline 1332
; 			   input |= 0x02;	 // turn on input 1
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 1333
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 1334
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 1335
; 			   s_input_number = NO1;
	sts _s_input_number,R24
	.dbline 1336
; 			   }
L382:
	.dbline 1337
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1338
; 		 }
L380:
	.dbline 1339
; 		 SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 1340
; 	  	 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 1342
; 		 
; 		 break;
	xjmp L290
L384:
	.dbline 1345
; 	
; 	case LEFT_MIX_SCREEN:
; 		 refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1347
; 		 
; 		 communication_mode = LEFT_MIX_SCREEN;
	ldi R24,11
	sts _communication_mode,R24
	.dbline 1349
; 		 
; 		 if (preset_index == PRESETA){
	lds R2,_preset_index
	tst R2
	brne L385
	.dbline 1349
	.dbline 1350
; 			STORE_MIX_CHANNELS_VALUESA_L(data1);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESA_L
	.dbline 1351
; 			REFRESH_MIX_OUTPUT_LEDSA_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSA_L
	.dbline 1352
; 			command1 = mix_channelsA_Ldata;
	lds R2,_mix_channelsA_Ldata
	sts _command1,R2
	.dbline 1353
; 			}
L385:
	.dbline 1355
; 		 
; 		 if (preset_index == PRESETB){
	lds R24,_preset_index
	cpi R24,1
	brne L387
	.dbline 1355
	.dbline 1356
; 		 	STORE_MIX_CHANNELS_VALUESB_L(data1);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESB_L
	.dbline 1357
; 			REFRESH_MIX_OUTPUT_LEDSB_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSB_L
	.dbline 1358
; 			command1 = mix_channelsB_Ldata;
	lds R2,_mix_channelsB_Ldata
	sts _command1,R2
	.dbline 1359
; 			}
L387:
	.dbline 1361
; 		 
; 		 if (preset_index == PRESETC){
	lds R24,_preset_index
	cpi R24,2
	brne L389
	.dbline 1361
	.dbline 1362
; 		 	STORE_MIX_CHANNELS_VALUESC_L(data1);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESC_L
	.dbline 1363
; 			REFRESH_MIX_OUTPUT_LEDSC_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSC_L
	.dbline 1364
; 			command1 = mix_channelsC_Ldata;
	lds R2,_mix_channelsC_Ldata
	sts _command1,R2
	.dbline 1365
; 			}
L389:
	.dbline 1367
; 		 
; 		 if (preset_index == PRESETD){
	lds R24,_preset_index
	cpi R24,3
	brne L391
	.dbline 1367
	.dbline 1368
; 		 	STORE_MIX_CHANNELS_VALUESD_L(data1);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESD_L
	.dbline 1369
; 			REFRESH_MIX_OUTPUT_LEDSD_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSD_L
	.dbline 1370
; 			command1 = mix_channelsD_Ldata;
	lds R2,_mix_channelsD_Ldata
	sts _command1,R2
	.dbline 1371
; 			}
L391:
	.dbline 1373
; 			
; 		 user_change = YES;		   // do not show the MIX SETUP window
	ldi R24,1
	sts _user_change,R24
	.dbline 1375
; 		 		  
; 		 break;
	xjmp L290
X7:
	.dbline 1379
; 	
; 	case SETUP_SCREEN:
; 		 // if in SETUP the pushbuttons will do nothing
; 		 break;
	.dbline 1383
; 	
; 	case SYSTEM_SETUP_SCREEN:
; 		 // if in SYSTEM SETUP the pushbuttons will do nothing
; 		 break;
	.dbline 1387
; 	
; 	case ASSIGN_SETUP_SCREEN:
; 		 // if in ASSIGN SETUP the pushbuttons will do nothing
; 		 break;
	.dbline 1391
; 		 
; 	case VERSION_SCREEN:
; 		 // if in VERSION the pushbuttons will do nothing
; 		 break;
	.dbline 1395
; 	
; 	case INPUT_SCREEN:
; 		 // if in INPUT the pushbuttons will do nothing
; 		 break;
L398:
	.dbline 1398
; 		 	 
; 	case RIGHT_MIX_SCREEN:
; 		 refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1400
; 		 
; 		 communication_mode = RIGHT_MIX_SCREEN;
	ldi R24,12
	sts _communication_mode,R24
	.dbline 1402
; 		 
; 		 if (preset_index == PRESETA){
	lds R2,_preset_index
	tst R2
	brne L399
	.dbline 1402
	.dbline 1403
; 			STORE_MIX_CHANNELS_VALUESA_R(data1);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESA_R
	.dbline 1404
; 			REFRESH_MIX_OUTPUT_LEDSA_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSA_R
	.dbline 1405
; 			command2 = mix_channelsA_Rdata;
	lds R2,_mix_channelsA_Rdata
	sts _command2,R2
	.dbline 1406
; 			}
L399:
	.dbline 1407
; 		 if (preset_index == PRESETB){
	lds R24,_preset_index
	cpi R24,1
	brne L401
	.dbline 1407
	.dbline 1408
; 		    STORE_MIX_CHANNELS_VALUESB_R(data1);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESB_R
	.dbline 1409
; 			REFRESH_MIX_OUTPUT_LEDSB_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSB_R
	.dbline 1410
; 			command2 = mix_channelsB_Rdata;
	lds R2,_mix_channelsB_Rdata
	sts _command2,R2
	.dbline 1411
; 			}
L401:
	.dbline 1412
; 		 if (preset_index == PRESETC){
	lds R24,_preset_index
	cpi R24,2
	brne L403
	.dbline 1412
	.dbline 1413
; 		 	STORE_MIX_CHANNELS_VALUESC_R(data1);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESC_R
	.dbline 1414
; 			REFRESH_MIX_OUTPUT_LEDSC_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSC_R
	.dbline 1415
; 			command2 = mix_channelsC_Rdata;
	lds R2,_mix_channelsC_Rdata
	sts _command2,R2
	.dbline 1416
; 			}
L403:
	.dbline 1417
; 		 if (preset_index == PRESETD){
	lds R24,_preset_index
	cpi R24,3
	brne L405
	.dbline 1417
	.dbline 1418
; 		 	STORE_MIX_CHANNELS_VALUESD_R(data1);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESD_R
	.dbline 1419
; 			REFRESH_MIX_OUTPUT_LEDSD_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSD_R
	.dbline 1420
; 			command2 = mix_channelsD_Rdata;
	lds R2,_mix_channelsD_Rdata
	sts _command2,R2
	.dbline 1421
; 			}
L405:
	.dbline 1423
; 			
; 		 user_change = YES;		   // do not show the MIX SETUP window
	ldi R24,1
	sts _user_change,R24
	.dbline 1425
; 		 		  
; 		 break;
	xjmp L290
L289:
	.dbline 1429
; 		 
; 	default:			// different source inputs
;  		 //refresh = YES;	   //you must update the screen to acknowledge the change
; 		 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 1430
; 		 activity_counter = 0;		//reset the counter for supplementary screens
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 1432
; 
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 1434
; 		 		   
; 		 if (mode5_setup != SET1){
	lds R24,_mode5_setup
	cpi R24,1
	brne X23
	xjmp L407
X23:
	.dbline 1434
	.dbline 1435
; 			if ((data1 & 0x01) != 0){	 // preset D
	sbrs R20,0
	rjmp L409
	.dbline 1435
	.dbline 1436
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1437
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1439
;  	   	 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1441
; 		 
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1442
; 		 	   if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L411
	.dbline 1442
	.dbline 1443
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 1444
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1445
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1446
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1447
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1448
; 			   	  }
L411:
	.dbline 1449
; 		 	}
L409:
	.dbline 1450
; 		 	if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R20,2
	rjmp L413
	.dbline 1450
	.dbline 1451
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1452
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1455
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1457
; 		 			   
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1458
; 		 	   if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L415
	.dbline 1458
	.dbline 1459
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 1460
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1461
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1462
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1463
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1464
; 			   	  }
L415:
	.dbline 1465
; 		 	}
L413:
	.dbline 1466
; 		 	if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R20,4
	rjmp L417
	.dbline 1466
	.dbline 1467
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1468
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1471
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1473
; 		 
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1474
; 		 	   if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L419
	.dbline 1474
	.dbline 1475
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 1476
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1477
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1478
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1479
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1480
; 			   	  }
L419:
	.dbline 1481
; 		 	}
L417:
	.dbline 1482
; 		 	if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R20,7
	rjmp L421
	.dbline 1482
	.dbline 1483
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1484
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1487
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1489
; 		 
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1490
; 		 	   if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L423
	.dbline 1490
	.dbline 1491
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 1492
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1493
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1494
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1495
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 1496
; 			   	  }
L423:
	.dbline 1497
; 		    }
L421:
	.dbline 1498
;  		  }
L407:
	.dbline 1500
; 		  
; 		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R20,1
	rjmp L425
	.dbline 1500
	.dbline 1501
;  	   	 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 1504
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1505
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1506
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1507
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1509
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 1511
; 		    
; 			if ((input & 0x40) == 0){
	lds R2,_input
	sbrc R2,6
	rjmp L427
	.dbline 1511
	.dbline 1512
; 			   input |=  0x40;	 // turn on input 4
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 1513
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 1514
; 			   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 1515
; 			   s_input_number = NO4;
	sts _s_input_number,R24
	.dbline 1516
; 			   }
L427:
	.dbline 1517
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1518
; 		 }
L425:
	.dbline 1519
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R20,3
	rjmp L429
	.dbline 1519
	.dbline 1520
;  	   	 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 1522
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 1526
; 						
; 			//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1527
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1528
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1529
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1530
; 		 	if ((input & 0x10) == 0){
	lds R2,_input
	sbrc R2,4
	rjmp L431
	.dbline 1530
	.dbline 1531
; 			   input |= 0x10;	 // turn on input 3
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 1532
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 1533
; 			   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 1534
; 			   s_input_number = NO3;
	sts _s_input_number,R24
	.dbline 1535
; 			   }
L431:
	.dbline 1536
; 		  PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1537
; 		 }
L429:
	.dbline 1538
;  		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R20,5
	rjmp L433
	.dbline 1538
	.dbline 1539
; 		 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 1541
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 1545
; 			
; 			//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1546
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1547
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1548
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1549
; 		 	if ((input & 0x04) == 0){
	lds R2,_input
	sbrc R2,2
	rjmp L435
	.dbline 1549
	.dbline 1550
; 			   input |= 0x04;	 // turn on input 2
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 1551
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 1552
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 1553
; 			   s_input_number = NO2;
	sts _s_input_number,R24
	.dbline 1554
; 			   }
L435:
	.dbline 1555
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1556
; 		 }
L433:
	.dbline 1557
;  		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R20,6
	rjmp L437
	.dbline 1557
	.dbline 1558
; 		 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 1560
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 1564
; 			
; 			//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		    //screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1565
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1566
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1567
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1568
; 		    if ((input & 0x02) == 0){
	lds R2,_input
	sbrc R2,1
	rjmp L439
	.dbline 1568
	.dbline 1569
; 			   input |= 0x02;	 // turn on input 1
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 1570
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 1571
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 1572
; 			   s_input_number = NO1;
	sts _s_input_number,R24
	.dbline 1573
; 			   }
L439:
	.dbline 1574
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 1575
; 		 }
L437:
	.dbline 1576
; 	  SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 1577
; 	  PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 1578
; 	  }
L290:
	.dbline 1579
;  	 PORTA = OUTPUT_LEDS(input, 0xFF);
	ldi R18,255
	lds R16,_input
	xcall _OUTPUT_LEDS
	out 0x1b,R16
	.dbline 1580
; 	 input_refresh = NO;
	clr R2
	sts _input_refresh,R2
	.dbline 1581
;  	 }
	.dbline 1582
;    }
	xjmp L285
L284:
	.dbline 1584
;   
;  else if (mode5_setup == SET1){
	lds R24,_mode5_setup
	cpi R24,1
	breq X24
	xjmp L443
X24:
	.dbline 1584
	.dbline 1585
;   if (input_refresh == YES){
	lds R24,_input_refresh
	cpi R24,1
	breq X25
	xjmp L445
X25:
	.dbline 1585
	.dbline 1586
;  	switch (screen){
	lds R22,_screen
	clr R23
	cpi R22,11
	ldi R30,0
	cpc R23,R30
	brne X26
	xjmp L516
X26:
	cpi R22,12
	ldi R30,0
	cpc R23,R30
	brne X27
	xjmp L530
X27:
	ldi R24,12
	ldi R25,0
	cp R24,R22
	cpc R25,R23
	brlt L574
L573:
	cpi R22,1
	ldi R30,0
	cpc R23,R30
	breq L450
	cpi R22,3
	ldi R30,0
	cpc R23,R30
	brne X28
	xjmp L483
X28:
	xjmp L447
L574:
	cpi R22,100
	ldi R30,0
	cpc R23,R30
	brne X29
	xjmp L448
X29:
	cpi R22,101
	ldi R30,0
	cpc R23,R30
	brne X30
	xjmp L448
X30:
	cpi R22,102
	ldi R30,0
	cpc R23,R30
	brne X31
	xjmp L448
X31:
	cpi R22,103
	ldi R30,0
	cpc R23,R30
	brne X32
	xjmp L448
X32:
	cpi R22,104
	ldi R30,0
	cpc R23,R30
	brne X33
	xjmp L448
X33:
	xjmp L447
X8:
	.dbline 1586
L450:
	.dbline 1589
; 	case SOURCE_SCREEN:			// different source inputs
; 		 //screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 activity_counter = 0;		//reset the counter for supplementary screens
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 1591
; 		 
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 1593
; 		 
;  		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R20,1
	rjmp L451
	.dbline 1593
	.dbline 1594
;  	   	 	preset = 0;
	sts _preset,R2
	.dbline 1595
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1596
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1598
; 			
; 			if ((input & 0x40) == 0){
	sbrc R24,6
	rjmp L453
	.dbline 1598
	.dbline 1599
; 			   input |=  0x40;	 // turn on input 4
	ori R24,64
	sts _input,R24
	.dbline 1600
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 1601
; 			   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 1602
; 			   s_input_number = NO4;
	sts _s_input_number,R24
	.dbline 1606
; 			   //if ((source == SDI12) || (source == SDI34)){
; 			   //	  s_input_number = NO2;
; 				//  }
;     		}
L453:
	.dbline 1607
; 		 }
L451:
	.dbline 1608
;  		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R20,3
	rjmp L455
	.dbline 1608
	.dbline 1609
;  	   	 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1610
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1611
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1613
; 			
; 			if ((input & 0x10) == 0){
	sbrc R24,4
	rjmp L457
	.dbline 1613
	.dbline 1614
; 			   input |= 0x10;	 // turn on input 3
	ori R24,16
	sts _input,R24
	.dbline 1615
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 1616
; 		   	   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 1617
; 			   s_input_number = NO3;
	sts _s_input_number,R24
	.dbline 1621
; 			   //if ((source == SDI12) || (source == SDI34)){
; 			//	  s_input_number = NO1;
; 			//	  }
; 			}
L457:
	.dbline 1622
; 		  }
L455:
	.dbline 1623
;  		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R20,5
	rjmp L459
	.dbline 1623
	.dbline 1624
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1625
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1626
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1628
; 			
; 			if ((input & 0x04) == 0){
	sbrc R24,2
	rjmp L461
	.dbline 1628
	.dbline 1629
; 			   input |= 0x04;	 // turn on input 2
	ori R24,4
	sts _input,R24
	.dbline 1630
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 1631
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 1632
; 			   s_input_number = NO2;
	sts _s_input_number,R24
	.dbline 1633
; 			}
L461:
	.dbline 1634
; 		 }
L459:
	.dbline 1635
;  		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R20,6
	rjmp L463
	.dbline 1635
	.dbline 1636
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1637
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 1638
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 1640
; 			
; 			if ((input & 0x02) == 0){
	sbrc R24,1
	rjmp L465
	.dbline 1640
	.dbline 1641
; 			   input |= 0x02;	 // turn on input 1
	ori R24,2
	sts _input,R24
	.dbline 1642
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 1643
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 1644
; 			   s_input_number = NO1;
	sts _s_input_number,R24
	.dbline 1645
; 			}
L465:
	.dbline 1646
; 		 }
L463:
	.dbline 1652
;  		 
; 		 // PRESET CHANGES
; 		 
; 		 //if (format > PCM){
; 		    
; 			if ((data1 & 0x01) != 0){	 // preset D
	sbrs R20,0
	rjmp L467
	.dbline 1652
	.dbline 1653
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1654
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1657
;  	   	 	   //information_refresh = YES; // send preset information
; 			   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1659
; 		 
; 		 	   if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L469
	.dbline 1659
	.dbline 1660
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 1661
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1662
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1663
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1664
; 				  preset_index = PRESETD;
	ldi R24,3
	sts _preset_index,R24
	.dbline 1665
; 			   	  }
	xjmp L470
L469:
	.dbline 1666
; 			   else{
	.dbline 1667
; 			   	  input &= ~0x80;		// turn off preset D
	lds R24,_input
	andi R24,127
	sts _input,R24
	.dbline 1668
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1669
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1670
; 			   	  preset_index = PRESETD;
	ldi R24,3
	sts _preset_index,R24
	.dbline 1671
; 			   	  }
L470:
	.dbline 1672
; 		 	}
L467:
	.dbline 1673
; 		 	if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R20,2
	rjmp L471
	.dbline 1673
	.dbline 1674
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1675
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1678
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1680
; 		 
; 			   if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L473
	.dbline 1680
	.dbline 1681
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 1682
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1683
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1684
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1685
; 			   	  preset_index = PRESETC;
	ldi R24,2
	sts _preset_index,R24
	.dbline 1686
; 			   	  }
	xjmp L474
L473:
	.dbline 1687
; 			   else{
	.dbline 1688
; 			   	  input &= ~0x20;		// turn off preset C
	lds R24,_input
	andi R24,223
	sts _input,R24
	.dbline 1689
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1690
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1691
; 			   	  preset_index = PRESETC;
	ldi R24,2
	sts _preset_index,R24
	.dbline 1692
; 			   	  }
L474:
	.dbline 1693
; 		 	}
L471:
	.dbline 1694
; 		 	if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R20,4
	rjmp L475
	.dbline 1694
	.dbline 1695
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1696
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1699
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1701
; 		 
; 			   if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L477
	.dbline 1701
	.dbline 1702
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 1703
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1704
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1705
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1706
; 			   	  preset_index = PRESETB;
	ldi R24,1
	sts _preset_index,R24
	.dbline 1707
; 			   	  }
	xjmp L478
L477:
	.dbline 1708
; 			   else{
	.dbline 1709
; 			   	  input &= ~0x08;		// turn off preset B
	lds R24,_input
	andi R24,247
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
; 			   	  preset_index = PRESETB;
	ldi R24,1
	sts _preset_index,R24
	.dbline 1713
; 			   	  }
L478:
	.dbline 1714
; 		 	}
L475:
	.dbline 1715
; 		 	if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R20,7
	rjmp L479
	.dbline 1715
	.dbline 1716
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1717
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1720
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1722
; 		 
; 			   if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L481
	.dbline 1722
	.dbline 1723
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 1724
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1725
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1726
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1727
; 			   	  preset_index = PRESETA;
	clr R2
	sts _preset_index,R2
	.dbline 1728
; 			   	  }
	xjmp L482
L481:
	.dbline 1729
; 			   else{
	.dbline 1730
; 			   	  input &= ~0x01;		// turn off preset A
	lds R24,_input
	andi R24,254
	sts _input,R24
	.dbline 1731
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1732
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1733
; 			   	  preset_index = PRESETA;
	sts _preset_index,R2
	.dbline 1734
; 			   	  }
L482:
	.dbline 1735
; 		    }
L479:
	.dbline 1737
; 			
; 		 SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 1738
; 		 break;
	xjmp L448
L483:
	.dbline 1741
; 			 
; 	case PRESET_SCREEN:			// different mix inputs
; 		 activity_counter = 0;
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 1742
; 		 screen_display = PRESET_SCREEN;	 // display the source screen
	ldi R24,3
	sts _screen_display,R24
	.dbline 1746
;  		 //refresh = YES;	   //you must update the screen to acknowledge the change
; 		 //information_refresh = YES; // send preset information
; 		 
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 1747
; 		 communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1749
; 		 
;  		 if ((data1 & 0x01) != 0){	// preset D
	sbrs R20,0
	rjmp L484
	.dbline 1749
	.dbline 1750
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1751
; 		    if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L486
	.dbline 1751
	.dbline 1752
; 			   input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 1753
; 			   input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1754
; 			   preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1755
; 			   preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1756
; 			   preset_index = PRESETD;
	ldi R24,3
	sts _preset_index,R24
	.dbline 1757
; 			   }
	xjmp L487
L486:
	.dbline 1758
; 			else{
	.dbline 1759
; 			   input &= ~0x80;		// turn off preset D
	lds R24,_input
	andi R24,127
	sts _input,R24
	.dbline 1760
; 			   preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1761
; 			   preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1762
; 			   preset_index = PRESETD;
	ldi R24,3
	sts _preset_index,R24
	.dbline 1763
; 			   }
L487:
	.dbline 1764
; 		 }
L484:
	.dbline 1765
;  		 if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R20,2
	rjmp L488
	.dbline 1765
	.dbline 1766
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1767
; 		    if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L490
	.dbline 1767
	.dbline 1768
; 			   input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 1769
; 			   input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 1770
; 			   preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 1771
; 			   preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1772
; 			   preset_index = PRESETC;
	ldi R24,2
	sts _preset_index,R24
	.dbline 1773
; 			   }
	xjmp L491
L490:
	.dbline 1774
; 			else{
	.dbline 1775
; 			   input &= ~0x20;		// turn off preset C
	lds R24,_input
	andi R24,223
	sts _input,R24
	.dbline 1776
; 			   preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1777
; 			   preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1778
; 			   preset_index = PRESETC;
	ldi R24,2
	sts _preset_index,R24
	.dbline 1779
; 			   }
L491:
	.dbline 1780
; 		 }
L488:
	.dbline 1781
;  		 if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R20,4
	rjmp L492
	.dbline 1781
	.dbline 1782
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1783
; 		    if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L494
	.dbline 1783
	.dbline 1784
; 			   input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 1785
; 			   input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 1786
; 			   preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 1787
; 			   preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1788
; 			   preset_index = PRESETB;
	ldi R24,1
	sts _preset_index,R24
	.dbline 1789
; 			   }
	xjmp L495
L494:
	.dbline 1790
; 			else{
	.dbline 1791
; 			   input &= ~0x08; 		// turn off preset B
	lds R24,_input
	andi R24,247
	sts _input,R24
	.dbline 1792
; 			   preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1793
; 			   preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1794
; 			   preset_index = PRESETB;
	ldi R24,1
	sts _preset_index,R24
	.dbline 1795
; 			   }
L495:
	.dbline 1796
; 		 }
L492:
	.dbline 1797
;  		 if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R20,7
	rjmp L496
	.dbline 1797
	.dbline 1798
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1799
; 		    if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L498
	.dbline 1799
	.dbline 1800
; 			   input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 1801
; 			   input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 1802
; 			   preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 1803
; 			   preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1804
; 			   preset_index = PRESETA;
	clr R2
	sts _preset_index,R2
	.dbline 1805
; 			   }
	xjmp L499
L498:
	.dbline 1806
; 			else{
	.dbline 1807
; 			   input &= ~0x01;		// turn off preset A
	lds R24,_input
	andi R24,254
	sts _input,R24
	.dbline 1808
; 			   preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1809
; 			   preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 1810
; 			   preset_index = PRESETA;
	sts _preset_index,R2
	.dbline 1811
; 			   }
L499:
	.dbline 1812
; 		 }
L496:
	.dbline 1816
; 		 
; 		 // SOURCE CHANGES
; 		 
; 		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R20,1
	rjmp L500
	.dbline 1816
	.dbline 1818
;  	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1820
; 		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1822
; 		    
; 			communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1824
; 		 
; 			if ((input & 0x40) == 0){
	lds R2,_input
	sbrc R2,6
	rjmp L502
	.dbline 1824
	.dbline 1825
; 			   input |=  0x40;	 // turn on input 4
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 1826
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 1827
; 		   	   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 1828
; 			   s_input_number = NO4;
	sts _s_input_number,R24
	.dbline 1832
; 			   //if ((source == SDI12) || (source == SDI34)){
; 			//	  s_input_number = NO2;
; 				//  }
; 			   }
L502:
	.dbline 1833
; 		 }
L500:
	.dbline 1834
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R20,3
	rjmp L504
	.dbline 1834
	.dbline 1836
;  	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1838
; 		 	
; 			communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1841
; 		 
; 			//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1842
; 		    if ((input & 0x10) == 0){
	lds R2,_input
	sbrc R2,4
	rjmp L506
	.dbline 1842
	.dbline 1843
; 			   input |= 0x10;	 // turn on input 3
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 1844
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 1845
; 		   	   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 1846
; 			   s_input_number = NO3;
	sts _s_input_number,R24
	.dbline 1850
; 			   //if ((source == SDI12) || (source == SDI34)){
; 				//  s_input_number = NO1;
; 				 // }
; 			   }
L506:
	.dbline 1851
; 		  }
L504:
	.dbline 1852
;  		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R20,5
	rjmp L508
	.dbline 1852
	.dbline 1854
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1856
; 		 	
; 			communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1859
; 		 
; 			//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1860
; 		    if ((input & 0x04) == 0){
	lds R2,_input
	sbrc R2,2
	rjmp L510
	.dbline 1860
	.dbline 1861
; 			   input |= 0x04;	 // turn on input 2
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 1862
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 1863
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 1864
; 			   s_input_number = NO2;
	sts _s_input_number,R24
	.dbline 1865
; 			   }
L510:
	.dbline 1866
; 		 }
L508:
	.dbline 1867
;  		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R20,6
	rjmp L512
	.dbline 1867
	.dbline 1869
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		    screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 1871
; 		 	
; 			communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 1874
; 		 
; 			//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1875
; 		    if ((input & 0x02) == 0){
	lds R2,_input
	sbrc R2,1
	rjmp L514
	.dbline 1875
	.dbline 1876
; 			   input |= 0x02;	 // turn on input 1
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 1877
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 1878
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 1879
; 			   s_input_number = NO1;
	sts _s_input_number,R24
	.dbline 1880
; 			   }
L514:
	.dbline 1881
; 		 }
L512:
	.dbline 1882
; 		 SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 1883
; 		 break;
	xjmp L448
L516:
	.dbline 1886
; 	
; 	case LEFT_MIX_SCREEN:
; 		 refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1888
; 		 
; 		 communication_mode = LEFT_MIX_SCREEN;
	ldi R24,11
	sts _communication_mode,R24
	.dbline 1890
; 		 
; 		 if (preset_index == PRESETA){
	lds R2,_preset_index
	tst R2
	brne L517
	.dbline 1890
	.dbline 1891
; 			STORE_MIX_CHANNELS_VALUESA_L(data1);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESA_L
	.dbline 1892
; 			REFRESH_MIX_OUTPUT_LEDSA_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSA_L
	.dbline 1893
; 			command1 = mix_channelsA_Ldata;
	lds R2,_mix_channelsA_Ldata
	sts _command1,R2
	.dbline 1894
; 			}
L517:
	.dbline 1896
; 		 
; 		 if (preset_index == PRESETB){
	lds R24,_preset_index
	cpi R24,1
	brne L519
	.dbline 1896
	.dbline 1897
; 		 	STORE_MIX_CHANNELS_VALUESB_L(data1);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESB_L
	.dbline 1898
; 			REFRESH_MIX_OUTPUT_LEDSB_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSB_L
	.dbline 1899
; 			command1 = mix_channelsB_Ldata;
	lds R2,_mix_channelsB_Ldata
	sts _command1,R2
	.dbline 1900
; 			}
L519:
	.dbline 1902
; 		 
; 		 if (preset_index == PRESETC){
	lds R24,_preset_index
	cpi R24,2
	brne L521
	.dbline 1902
	.dbline 1903
; 		 	STORE_MIX_CHANNELS_VALUESC_L(data1);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESC_L
	.dbline 1904
; 			REFRESH_MIX_OUTPUT_LEDSC_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSC_L
	.dbline 1905
; 			command1 = mix_channelsC_Ldata;
	lds R2,_mix_channelsC_Ldata
	sts _command1,R2
	.dbline 1906
; 			}
L521:
	.dbline 1908
; 		 
; 		 if (preset_index == PRESETD){
	lds R24,_preset_index
	cpi R24,3
	brne L523
	.dbline 1908
	.dbline 1909
; 		 	STORE_MIX_CHANNELS_VALUESD_L(data1);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESD_L
	.dbline 1910
; 			REFRESH_MIX_OUTPUT_LEDSD_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSD_L
	.dbline 1911
; 			command1 = mix_channelsD_Ldata;
	lds R2,_mix_channelsD_Ldata
	sts _command1,R2
	.dbline 1912
; 			}
L523:
	.dbline 1914
; 			
; 		 user_change = YES;		   // do not show the MIX SETUP window
	ldi R24,1
	sts _user_change,R24
	.dbline 1916
; 		 		  
; 		 break;
	xjmp L448
X9:
	.dbline 1920
; 	
; 	case SETUP_SCREEN:
; 		 // if in SETUP the pushbuttons will do nothing
; 		 break;
	.dbline 1924
; 	
; 	case SYSTEM_SETUP_SCREEN:
; 		 // if in SYSTEM SETUP the pushbuttons will do nothing
; 		 break;
	.dbline 1928
; 	
; 	case ASSIGN_SETUP_SCREEN:
; 		 // if in ASSIGN SETUP the pushbuttons will do nothing
; 		 break;
	.dbline 1932
; 		 
; 	case INPUT_SCREEN:
; 		 // if in INPUT the pushbuttons will do nothing
; 		 break;
	.dbline 1936
; 	
; 	case VERSION_SCREEN:
; 		 // if in VERSION the pushbuttons will do nothing
; 		 break;
L530:
	.dbline 1939
; 	
; 	case RIGHT_MIX_SCREEN:
; 		 refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1941
; 		 
; 		 communication_mode = RIGHT_MIX_SCREEN;
	ldi R24,12
	sts _communication_mode,R24
	.dbline 1943
; 		 
; 		 if (preset_index == PRESETA){
	lds R2,_preset_index
	tst R2
	brne L531
	.dbline 1943
	.dbline 1944
; 			STORE_MIX_CHANNELS_VALUESA_R(data1);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESA_R
	.dbline 1945
; 			REFRESH_MIX_OUTPUT_LEDSA_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSA_R
	.dbline 1946
; 			command2 = mix_channelsA_Rdata;
	lds R2,_mix_channelsA_Rdata
	sts _command2,R2
	.dbline 1947
; 			}
L531:
	.dbline 1948
; 		 if (preset_index == PRESETB){
	lds R24,_preset_index
	cpi R24,1
	brne L533
	.dbline 1948
	.dbline 1949
; 		    STORE_MIX_CHANNELS_VALUESB_R(data1);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESB_R
	.dbline 1950
; 			REFRESH_MIX_OUTPUT_LEDSB_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSB_R
	.dbline 1951
; 			command2 = mix_channelsB_Rdata;
	lds R2,_mix_channelsB_Rdata
	sts _command2,R2
	.dbline 1952
; 			}
L533:
	.dbline 1953
; 		 if (preset_index == PRESETC){
	lds R24,_preset_index
	cpi R24,2
	brne L535
	.dbline 1953
	.dbline 1954
; 		 	STORE_MIX_CHANNELS_VALUESC_R(data1);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESC_R
	.dbline 1955
; 			REFRESH_MIX_OUTPUT_LEDSC_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSC_R
	.dbline 1956
; 			command2 = mix_channelsC_Rdata;
	lds R2,_mix_channelsC_Rdata
	sts _command2,R2
	.dbline 1957
; 			}
L535:
	.dbline 1958
; 		 if (preset_index == PRESETD){
	lds R24,_preset_index
	cpi R24,3
	brne L537
	.dbline 1958
	.dbline 1959
; 		 	STORE_MIX_CHANNELS_VALUESD_R(data1);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESD_R
	.dbline 1960
; 			REFRESH_MIX_OUTPUT_LEDSD_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSD_R
	.dbline 1961
; 			command2 = mix_channelsD_Rdata;
	lds R2,_mix_channelsD_Rdata
	sts _command2,R2
	.dbline 1962
; 			}
L537:
	.dbline 1964
; 			
; 		 user_change = YES;		   // do not show the MIX SETUP window
	ldi R24,1
	sts _user_change,R24
	.dbline 1966
; 		 		  
; 		 break;
	xjmp L448
L447:
	.dbline 1970
; 		 
; 	default:			// different source inputs
;  		 //refresh = YES;	   //you must update the screen to acknowledge the change
; 		 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 1971
; 		 activity_counter = 0;		//reset the counter for supplementary screens
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 1973
; 		 
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 1977
; 		 
; 		 //if (format > PCM){
; 		    
; 			if ((data1 & 0x01) != 0){	 // preset D
	sbrs R20,0
	rjmp L539
	.dbline 1977
	.dbline 1978
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 1979
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 1981
;  	   	 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 1983
; 		 
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 1984
; 			   information_refresh = YES; // send preset information
	sts _information_refresh,R24
	.dbline 1986
; 		 	   
; 			   if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L541
	.dbline 1986
	.dbline 1987
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 1988
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 1989
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 1990
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 1991
; 			   	  preset_index = PRESETD;
	ldi R24,3
	sts _preset_index,R24
	.dbline 1993
; 				  
; 				  command1 = mix_channelsD_Ldata;
	lds R2,_mix_channelsD_Ldata
	sts _command1,R2
	.dbline 1994
; 				  command2 = mix_channelsD_Rdata;
	lds R2,_mix_channelsD_Rdata
	sts _command2,R2
	.dbline 1995
; 				  }
	xjmp L542
L541:
	.dbline 1996
; 			   else{
	.dbline 1997
; 			   	  input &= ~0x80;		// turn off preset D
	lds R24,_input
	andi R24,127
	sts _input,R24
	.dbline 1998
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 1999
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2000
; 			   	  screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2001
; 		 	   	  screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2003
; 				  
; 				  communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2005
; 		 
; 				  }
L542:
	.dbline 2006
; 		 	}
L539:
	.dbline 2007
; 		 	if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R20,2
	rjmp L543
	.dbline 2007
	.dbline 2008
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2009
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2010
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2011
; 		   	   information_refresh = YES; // send preset information
	sts _information_refresh,R24
	.dbline 2013
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 2014
; 		 	   communication_refresh = YES;
	ldi R24,1
	sts _communication_refresh,R24
	.dbline 2016
; 			   
; 			   if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L545
	.dbline 2016
	.dbline 2017
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 2018
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 2019
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 2020
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2021
; 			   	  preset_index = PRESETC;
	ldi R24,2
	sts _preset_index,R24
	.dbline 2023
; 				  
; 				  command1 = mix_channelsC_Ldata;
	lds R2,_mix_channelsC_Ldata
	sts _command1,R2
	.dbline 2024
; 				  command2 = mix_channelsC_Rdata;
	lds R2,_mix_channelsC_Rdata
	sts _command2,R2
	.dbline 2025
; 				  }
	xjmp L546
L545:
	.dbline 2026
; 			   else{
	.dbline 2027
; 			   	  input &= ~0x20;		// turn off preset C
	lds R24,_input
	andi R24,223
	sts _input,R24
	.dbline 2028
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2029
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2030
; 			   	  screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2031
; 		 	   	  screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2033
; 				  
; 				  communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2035
; 		 	   
; 				  }
L546:
	.dbline 2036
; 		 	}
L543:
	.dbline 2037
; 		 	if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R20,4
	rjmp L547
	.dbline 2037
	.dbline 2038
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2039
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2040
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2041
; 		 	   information_refresh = YES; // send preset information
	sts _information_refresh,R24
	.dbline 2043
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 2044
; 		 	   communication_refresh = YES;
	ldi R24,1
	sts _communication_refresh,R24
	.dbline 2046
; 			   
; 			   if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L549
	.dbline 2046
	.dbline 2047
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 2048
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 2049
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 2050
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2051
; 			   	  preset_index = PRESETB;
	ldi R24,1
	sts _preset_index,R24
	.dbline 2053
; 				  
; 				  command1 = mix_channelsB_Ldata;
	lds R2,_mix_channelsB_Ldata
	sts _command1,R2
	.dbline 2054
; 				  command2 = mix_channelsB_Rdata;
	lds R2,_mix_channelsB_Rdata
	sts _command2,R2
	.dbline 2055
; 				  }
	xjmp L550
L549:
	.dbline 2056
; 			   else{
	.dbline 2057
; 			   	  input &= ~0x08;		// turn off preset B
	lds R24,_input
	andi R24,247
	sts _input,R24
	.dbline 2058
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2059
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2060
; 			   	  screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2061
; 		 	   	  screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2063
; 				  
; 				  communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2065
; 		 	   
; 				  }
L550:
	.dbline 2066
; 		 	}
L547:
	.dbline 2067
; 		 	if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R20,7
	rjmp L551
	.dbline 2067
	.dbline 2068
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2069
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2070
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2071
; 		 	   information_refresh = YES; // send preset information
	sts _information_refresh,R24
	.dbline 2073
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 2074
; 		 	   communication_refresh = YES;
	ldi R24,1
	sts _communication_refresh,R24
	.dbline 2076
; 			   
; 			   if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L553
	.dbline 2076
	.dbline 2077
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 2078
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 2079
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2080
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2081
; 			   	  preset_index = PRESETA;
	clr R2
	sts _preset_index,R2
	.dbline 2083
; 				  
; 				  command1 = mix_channelsA_Ldata;
	lds R2,_mix_channelsA_Ldata
	sts _command1,R2
	.dbline 2084
; 				  command2 = mix_channelsA_Rdata;
	lds R2,_mix_channelsA_Rdata
	sts _command2,R2
	.dbline 2085
; 				  }
	xjmp L554
L553:
	.dbline 2086
; 			   else{
	.dbline 2087
; 			   	  input &= ~0x01;		// turn off preset A
	lds R24,_input
	andi R24,254
	sts _input,R24
	.dbline 2088
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2089
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2090
; 			   	  screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2091
; 		 	   	  screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2093
; 				  
; 				  communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2095
; 		 	   
; 				  }
L554:
	.dbline 2096
; 		    }
L551:
	.dbline 2098
;  		 
; 		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R20,1
	rjmp L555
	.dbline 2098
	.dbline 2099
;  	   	 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2100
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2101
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2102
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2103
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2105
; 		 
; 		 	communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2107
; 			   
; 			if ((input & 0x40) == 0){
	lds R2,_input
	sbrc R2,6
	rjmp L557
	.dbline 2107
	.dbline 2108
; 			   input |=  0x40;	 // turn on input 4
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 2109
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 2110
; 		   	   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 2111
; 			   s_input_number = NO4;			   
	sts _s_input_number,R24
	.dbline 2115
; 			   //if ((source == SDI12) || (source == SDI34)){
; 				//  s_input_number = NO2;
; 				 // }
; 			   }
L557:
	.dbline 2116
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2117
; 		 }
L555:
	.dbline 2118
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R20,3
	rjmp L559
	.dbline 2118
	.dbline 2119
;  	   	 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2121
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2123
; 			
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2124
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2125
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2126
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2128
; 		 
; 			if ((input & 0x10) == 0){
	lds R2,_input
	sbrc R2,4
	rjmp L561
	.dbline 2128
	.dbline 2129
; 			   input |= 0x10;	 // turn on input 3
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 2130
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 2131
; 		   	   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 2132
; 			   s_input_number = NO3;
	sts _s_input_number,R24
	.dbline 2136
; 			   //if ((source == SDI12) || (source == SDI34)){
; 			//	  s_input_number = NO1;
; 			//	  }
; 			   }
L561:
	.dbline 2137
; 		  PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2138
; 		 }
L559:
	.dbline 2139
;  		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R20,5
	rjmp L563
	.dbline 2139
	.dbline 2140
; 		 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2142
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2144
; 			
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2145
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2146
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2147
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2149
; 		 
; 			if ((input & 0x04) == 0){
	lds R2,_input
	sbrc R2,2
	rjmp L565
	.dbline 2149
	.dbline 2150
; 			   input |= 0x04;	 // turn on input 2
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 2151
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 2152
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 2153
; 			   s_input_number = NO2;
	sts _s_input_number,R24
	.dbline 2154
; 			   }
L565:
	.dbline 2155
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2156
; 		 }
L563:
	.dbline 2157
;  		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R20,6
	rjmp L567
	.dbline 2157
	.dbline 2158
; 		 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2160
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2162
; 			
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2163
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2164
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2165
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2167
; 		 
; 			if ((input & 0x02) == 0){
	lds R2,_input
	sbrc R2,1
	rjmp L569
	.dbline 2167
	.dbline 2168
; 			   input |= 0x02;	 // turn on input 1
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 2169
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 2170
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 2171
; 			   s_input_number = NO1;
	sts _s_input_number,R24
	.dbline 2172
; 			   }
L569:
	.dbline 2173
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2174
; 		 }
L567:
	.dbline 2175
; 	  if ((screen != LEFT_MIX_SCREEN) && (screen != RIGHT_MIX_SCREEN))
	lds R24,_screen
	cpi R24,11
	breq L571
	cpi R24,12
	breq L571
	.dbline 2176
; 		SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
L571:
	.dbline 2177
; 	  }
L448:
	.dbline 2178
;      PORTA = OUTPUT_LEDS(input, 0xFF);
	ldi R18,255
	lds R16,_input
	xcall _OUTPUT_LEDS
	out 0x1b,R16
	.dbline 2179
;      input_refresh = NO;
	clr R2
	sts _input_refresh,R2
	.dbline 2180
;      }
L445:
	.dbline 2181
;    }
L443:
L285:
	.dbline 2183
;  
;  if (mode5_setup == SET3){
	lds R24,_mode5_setup
	cpi R24,3
	breq X34
	xjmp L575
X34:
	.dbline 2183
	.dbline 2184
;  	 	if (input_refresh == YES){
	lds R24,_input_refresh
	cpi R24,1
	breq X35
	xjmp L577
X35:
	.dbline 2184
	.dbline 2185
;  	   switch (screen){
	lds R22,_screen
	clr R23
	cpi R22,11
	ldi R30,0
	cpc R23,R30
	brne X36
	xjmp L672
X36:
	cpi R22,12
	ldi R30,0
	cpc R23,R30
	brne X37
	xjmp L686
X37:
	ldi R24,12
	ldi R25,0
	cp R24,R22
	cpc R25,R23
	brlt L728
L727:
	cpi R22,1
	ldi R30,0
	cpc R23,R30
	breq L582
	cpi R22,3
	ldi R30,0
	cpc R23,R30
	brne X38
	xjmp L615
X38:
	xjmp L579
L728:
	cpi R22,100
	ldi R30,0
	cpc R23,R30
	brne X39
	xjmp L580
X39:
	cpi R22,101
	ldi R30,0
	cpc R23,R30
	brne X40
	xjmp L580
X40:
	cpi R22,102
	ldi R30,0
	cpc R23,R30
	brne X41
	xjmp L580
X41:
	cpi R22,103
	ldi R30,0
	cpc R23,R30
	brne X42
	xjmp L580
X42:
	cpi R22,104
	ldi R30,0
	cpc R23,R30
	brne X43
	xjmp L580
X43:
	xjmp L579
X10:
	.dbline 2185
L582:
	.dbline 2187
; 	   case SOURCE_SCREEN:			// different source inputs
; 		 activity_counter = 0;		//reset the counter for supplementary screens
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 2189
; 		 
; 		 communication_mode = SOURCE_SCREEN;
	ldi R24,1
	sts _communication_mode,R24
	.dbline 2191
; 		 
;  		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R20,1
	rjmp L583
	.dbline 2191
	.dbline 2192
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	sts _refresh,R24
	.dbline 2194
; 		 
; 			preset = 0;
	sts _preset,R2
	.dbline 2195
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2196
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2198
; 			
; 			if ((input & 0x40) == 0){
	sbrc R24,6
	rjmp L585
	.dbline 2198
	.dbline 2199
; 			   input |=  0x40;	 // turn on input 4
	ori R24,64
	sts _input,R24
	.dbline 2200
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 2201
; 			   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 2202
; 			}
L585:
	.dbline 2203
; 		 }
L583:
	.dbline 2205
;  		 
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R20,3
	rjmp L587
	.dbline 2205
	.dbline 2206
;  	   	 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2208
; 		 
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2209
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2210
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2212
; 			
; 			if ((input & 0x10) == 0){
	sbrc R24,4
	rjmp L589
	.dbline 2212
	.dbline 2213
; 			   input |= 0x10;	 // turn on input 3
	ori R24,16
	sts _input,R24
	.dbline 2214
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 2215
; 			   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 2216
; 			}
L589:
	.dbline 2217
; 		  }
L587:
	.dbline 2219
;  		 
; 		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R20,5
	rjmp L591
	.dbline 2219
	.dbline 2220
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2222
; 		 
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2223
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2224
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2226
; 			
; 			if ((input & 0x04) == 0){
	sbrc R24,2
	rjmp L593
	.dbline 2226
	.dbline 2227
; 			   input |= 0x04;	 // turn on input 2
	ori R24,4
	sts _input,R24
	.dbline 2228
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 2229
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 2230
; 			}
L593:
	.dbline 2231
; 		 }
L591:
	.dbline 2233
;  		 
; 		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R20,6
	rjmp L595
	.dbline 2233
	.dbline 2234
; 		 	refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2236
; 		 
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2237
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2238
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2240
; 			
; 			if ((input & 0x02) == 0){
	sbrc R24,1
	rjmp L597
	.dbline 2240
	.dbline 2241
; 			   input |= 0x02;	 // turn on input 1
	ori R24,2
	sts _input,R24
	.dbline 2242
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 2243
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 2244
; 			}
L597:
	.dbline 2245
; 		 }
L595:
	.dbline 2251
;  		 
; 		 // PRESET CHANGES
; 		 
; 		 //if (format > PCM){
; 		    
; 			if ((data1 & 0x01) != 0){	 // preset D
	sbrs R20,0
	rjmp L599
	.dbline 2251
	.dbline 2252
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2253
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2254
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2256
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 2258
; 		 
; 		 	   if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L601
	.dbline 2258
	.dbline 2259
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 2260
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 2261
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 2262
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2263
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2264
; 			   	  }
L601:
	.dbline 2265
; 		 	}
L599:
	.dbline 2267
; 		 	
; 			if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R20,2
	rjmp L603
	.dbline 2267
	.dbline 2268
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2269
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2271
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2273
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 2275
; 		 
; 		 	   if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L605
	.dbline 2275
	.dbline 2276
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 2277
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 2278
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 2279
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2280
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2281
; 			   	  }
L605:
	.dbline 2282
; 		 	}
L603:
	.dbline 2284
; 		 	
; 			if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R20,4
	rjmp L607
	.dbline 2284
	.dbline 2285
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2286
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2288
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2290
; 		 
; 		 	   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 2292
; 		 
; 		 	   if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L609
	.dbline 2292
	.dbline 2293
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 2294
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 2295
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 2296
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2297
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2298
; 			   	  }
L609:
	.dbline 2299
; 		 	}
L607:
	.dbline 2301
; 		 	
; 			if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R20,7
	rjmp L611
	.dbline 2301
	.dbline 2302
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2303
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2305
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2307
; 		 
; 		 	   communication_mode = PRESET_SCREEN;
	ldi R24,3
	sts _communication_mode,R24
	.dbline 2309
; 		 
; 		 	   if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L613
	.dbline 2309
	.dbline 2310
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 2311
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 2312
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2313
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2314
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2315
; 			   	  }
L613:
	.dbline 2316
; 		    }
L611:
	.dbline 2318
; 			
; 		 SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 2319
; 		 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 2321
; 		 
; 		 break;
	xjmp L580
L615:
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
	.dbline 2328
;  		 //information_refresh = YES; // send preset information
; 		 
; 		 communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2329
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 2331
; 		 
;  		 if ((data1 & 0x01) != 0){	 // preset D
	sbrs R20,0
	rjmp L616
	.dbline 2331
	.dbline 2332
; 		 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2333
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2334
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2335
;  	   	 	   if (((input & 0x80) != 0) && (preset_selector == LEFT)){
	lds R2,_input
	sbrs R2,7
	rjmp L618
	lds R2,_preset_selector
	tst R2
	brne L618
	.dbline 2335
	.dbline 2336
; 			   	  input |=  0x80;	  	 // turn on preset D
	lds R24,_input
	ori R24,128
	sts _input,R24
	.dbline 2337
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 2338
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 2339
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2340
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 2341
; 			   	  }
	xjmp L619
L618:
	.dbline 2342
; 			   else if (((input & 0x80) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,7
	rjmp L620
	lds R24,_preset_selector
	cpi R24,1
	brne L620
	.dbline 2342
	.dbline 2343
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 2344
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 2345
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 2346
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2347
; 			   	  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 2348
; 			 	  }
	xjmp L621
L620:
	.dbline 2349
; 			   else if (((input & 0x80) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,7
	rjmp L622
	lds R24,_preset_selector
	cpi R24,2
	brne L622
	.dbline 2349
	.dbline 2350
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 2351
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 2352
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 2353
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2354
; 			   	  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 2355
; 			 	  }
	xjmp L623
L622:
	.dbline 2356
; 			   else if (((input & 0x80) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,7
	rjmp L624
	lds R24,_preset_selector
	cpi R24,3
	brne L624
	.dbline 2356
	.dbline 2357
; 			   	  input &= ~0x80;		// turn off preset D
	mov R24,R2
	andi R24,127
	sts _input,R24
	.dbline 2358
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2359
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2360
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 2361
; 			   	  }
	xjmp L625
L624:
	.dbline 2362
; 			   else{
	.dbline 2363
; 			   	  input |=  0x80;	  	 // turn on preset D
	lds R24,_input
	ori R24,128
	sts _input,R24
	.dbline 2364
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 2365
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 2366
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2367
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2368
; 			   	  }
L625:
L623:
L621:
L619:
	.dbline 2369
; 		 	}
L616:
	.dbline 2370
; 		 	if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R20,2
	rjmp L626
	.dbline 2370
	.dbline 2371
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2372
; 		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2373
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2375
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   if (((input & 0x20) != 0) && (preset_selector == LEFT)){
	lds R2,_input
	sbrs R2,5
	rjmp L628
	lds R2,_preset_selector
	tst R2
	brne L628
	.dbline 2375
	.dbline 2376
; 			   	  input |=  0x20;	  	 // turn on preset C
	lds R24,_input
	ori R24,32
	sts _input,R24
	.dbline 2377
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 2378
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 2379
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2380
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 2381
; 			   	  }
	xjmp L629
L628:
	.dbline 2382
; 			   else if (((input & 0x20) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,5
	rjmp L630
	lds R24,_preset_selector
	cpi R24,1
	brne L630
	.dbline 2382
	.dbline 2383
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 2384
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 2385
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 2386
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2387
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 2388
; 			   	  }
	xjmp L631
L630:
	.dbline 2389
; 			   else if (((input & 0x20) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,5
	rjmp L632
	lds R24,_preset_selector
	cpi R24,2
	brne L632
	.dbline 2389
	.dbline 2390
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 2391
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 2392
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 2393
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2394
; 				  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 2395
; 			   	  }
	xjmp L633
L632:
	.dbline 2396
; 			   else if (((input & 0x20) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,5
	rjmp L634
	lds R24,_preset_selector
	cpi R24,3
	brne L634
	.dbline 2396
	.dbline 2397
; 			   	  input &= ~0x20;		// turn off preset C
	mov R24,R2
	andi R24,223
	sts _input,R24
	.dbline 2398
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2399
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2400
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 2401
; 			   	  }
	xjmp L635
L634:
	.dbline 2402
; 			   else{
	.dbline 2403
; 			   	  input |=  0x20;	  	 // turn on preset C
	lds R24,_input
	ori R24,32
	sts _input,R24
	.dbline 2404
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 2405
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 2406
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2407
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2408
; 			   	  }
L635:
L633:
L631:
L629:
	.dbline 2409
; 		 	}
L626:
	.dbline 2410
; 		 	if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R20,4
	rjmp L636
	.dbline 2410
	.dbline 2411
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2412
; 		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2413
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2415
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   if (((input & 0x08) != 0) && (preset_selector == LEFT)){
	lds R2,_input
	sbrs R2,3
	rjmp L638
	lds R2,_preset_selector
	tst R2
	brne L638
	.dbline 2415
	.dbline 2416
; 			   	  input |=  0x08;	  	 // turn on preset B
	lds R24,_input
	ori R24,8
	sts _input,R24
	.dbline 2417
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 2418
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 2419
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2420
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 2421
; 			   	  }
	xjmp L639
L638:
	.dbline 2422
; 			   else if (((input & 0x08) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,3
	rjmp L640
	lds R24,_preset_selector
	cpi R24,1
	brne L640
	.dbline 2422
	.dbline 2423
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 2424
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 2425
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 2426
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2427
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 2428
; 			   	  }
	xjmp L641
L640:
	.dbline 2429
; 			   else if (((input & 0x08) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,3
	rjmp L642
	lds R24,_preset_selector
	cpi R24,2
	brne L642
	.dbline 2429
	.dbline 2430
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 2431
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 2432
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 2433
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2434
; 				  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 2435
; 			   	  }
	xjmp L643
L642:
	.dbline 2436
; 			   else if (((input & 0x08) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,3
	rjmp L644
	lds R24,_preset_selector
	cpi R24,3
	brne L644
	.dbline 2436
	.dbline 2437
; 			   	  input &= ~0x08;		// turn off preset B
	mov R24,R2
	andi R24,247
	sts _input,R24
	.dbline 2438
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2439
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2440
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 2441
; 			   	  }
	xjmp L645
L644:
	.dbline 2442
; 			   else{
	.dbline 2443
; 			   	  input |=  0x08;	  	 // turn on preset B
	lds R24,_input
	ori R24,8
	sts _input,R24
	.dbline 2444
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 2445
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 2446
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2447
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2448
; 			   	  }
L645:
L643:
L641:
L639:
	.dbline 2449
; 		 	}
L636:
	.dbline 2450
; 		 	if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R20,7
	rjmp L646
	.dbline 2450
	.dbline 2451
;  	   	 	   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2452
; 		 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2453
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2455
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   if (((input & 0x01) != 0) && (preset_selector == LEFT)){
	lds R2,_input
	sbrs R2,0
	rjmp L648
	lds R2,_preset_selector
	tst R2
	brne L648
	.dbline 2455
	.dbline 2456
; 			   	  input |=  0x01;	  	 // turn on preset A
	lds R24,_input
	ori R24,1
	sts _input,R24
	.dbline 2457
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 2458
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2459
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2460
; 				  preset_selector = RIGHT;
	ldi R24,1
	sts _preset_selector,R24
	.dbline 2461
; 			   	  }
	xjmp L649
L648:
	.dbline 2462
; 			   else if (((input & 0x01) != 0) && (preset_selector == RIGHT)){
	lds R2,_input
	sbrs R2,0
	rjmp L650
	lds R24,_preset_selector
	cpi R24,1
	brne L650
	.dbline 2462
	.dbline 2463
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 2464
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 2465
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2466
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2467
; 				  preset_selector = LEFT_AND_RIGHT;
	ldi R24,2
	sts _preset_selector,R24
	.dbline 2468
; 			   	  }
	xjmp L651
L650:
	.dbline 2469
; 			   else if (((input & 0x01) != 0) && (preset_selector == LEFT_AND_RIGHT)){
	lds R2,_input
	sbrs R2,0
	rjmp L652
	lds R24,_preset_selector
	cpi R24,2
	brne L652
	.dbline 2469
	.dbline 2470
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 2471
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 2472
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2473
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2474
; 				  preset_selector = LEFT_PLUS_RIGHT;
	ldi R24,3
	sts _preset_selector,R24
	.dbline 2475
; 			   	  }
	xjmp L653
L652:
	.dbline 2476
; 			   else if (((input & 0x01) != 0) && (preset_selector == LEFT_PLUS_RIGHT)){
	lds R2,_input
	sbrs R2,0
	rjmp L654
	lds R24,_preset_selector
	cpi R24,3
	brne L654
	.dbline 2476
	.dbline 2477
; 			   	  input &= ~0x01;		// turn off preset A
	mov R24,R2
	andi R24,254
	sts _input,R24
	.dbline 2478
; 			   	  preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2479
; 			   	  preset_tally = input & PRESET_MASK;
	andi R24,169
	sts _preset_tally,R24
	.dbline 2480
; 				  preset_selector = LEFT_AND_RIGHT_OFF;
	ldi R24,255
	sts _preset_selector,R24
	.dbline 2481
; 			   	  }
	xjmp L655
L654:
	.dbline 2482
; 			   else{
	.dbline 2483
; 			   	  input |=  0x01;	  	 // turn on preset A
	lds R24,_input
	ori R24,1
	sts _input,R24
	.dbline 2484
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 2485
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2486
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2487
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2488
; 			   	  }
L655:
L653:
L651:
L649:
	.dbline 2489
; 		    }
L646:
	.dbline 2493
; 		 
; 		 // SOURCE CHANGES
; 		 
; 		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R20,1
	rjmp L656
	.dbline 2493
	.dbline 2495
;  	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 2496
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 2497
; 		 	preset = 0;
	sts _preset,R2
	.dbline 2498
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2499
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2500
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2502
; 		 
; 		 	communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 2504
; 		 
; 			if ((input & 0x40) == 0){
	lds R2,_input
	sbrc R2,6
	rjmp L658
	.dbline 2504
	.dbline 2505
; 			   input |=  0x40;	 // turn on input 4
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 2506
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 2507
; 			   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 2508
; 			   }
L658:
	.dbline 2509
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2510
; 		 }
L656:
	.dbline 2511
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R20,3
	rjmp L660
	.dbline 2511
	.dbline 2513
;  	   	 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 2514
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 2515
; 		 	preset = 0;
	sts _preset,R2
	.dbline 2516
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2517
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2518
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2520
; 		 
; 		 	communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 2522
; 		 
; 			if ((input & 0x10) == 0){
	lds R2,_input
	sbrc R2,4
	rjmp L662
	.dbline 2522
	.dbline 2523
; 			   input |= 0x10;	 // turn on input 3
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 2524
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 2525
; 			   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 2526
; 			   }
L662:
	.dbline 2527
; 		  PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2528
; 		 }
L660:
	.dbline 2529
;  		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R20,5
	rjmp L664
	.dbline 2529
	.dbline 2531
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 2532
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 2533
; 		 	preset = 0;
	sts _preset,R2
	.dbline 2534
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2535
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2536
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2538
; 		    
; 			communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 2540
; 		 
; 			if ((input & 0x04) == 0){
	lds R2,_input
	sbrc R2,2
	rjmp L666
	.dbline 2540
	.dbline 2541
; 			   input |= 0x04;	 // turn on input 2
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 2542
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 2543
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 2544
; 			   }
L666:
	.dbline 2545
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2546
; 		 }
L664:
	.dbline 2547
;  		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R20,6
	rjmp L668
	.dbline 2547
	.dbline 2549
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		    screen = INFORMATION_SCREEN;	   //next time in go to source input screen
	clr R2
	sts _screen,R2
	.dbline 2550
; 		 	screen_display = INFORMATION_SCREEN;	 // display the source screen
	sts _screen_display,R2
	.dbline 2551
; 		 	preset = 0;
	sts _preset,R2
	.dbline 2552
; 		    input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2553
; 		    preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2554
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2556
; 		 
; 		    communication_mode = INFORMATION_SCREEN;
	sts _communication_mode,R2
	.dbline 2558
; 		 
; 			if ((input & 0x02) == 0){
	lds R2,_input
	sbrc R2,1
	rjmp L670
	.dbline 2558
	.dbline 2559
; 			   input |= 0x02;	 // turn on input 1
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 2560
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 2561
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 2562
; 			   }
L670:
	.dbline 2563
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2564
; 		 }
L668:
	.dbline 2565
; 		 SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 2566
; 	  	 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 2568
; 		 
; 		 break;
	xjmp L580
L672:
	.dbline 2571
; 	
; 	case LEFT_MIX_SCREEN:
; 		 refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2573
; 		 
; 		 communication_mode = LEFT_MIX_SCREEN;
	ldi R24,11
	sts _communication_mode,R24
	.dbline 2575
; 		 
; 		 if (preset_index == PRESETA){
	lds R2,_preset_index
	tst R2
	brne L673
	.dbline 2575
	.dbline 2576
; 			STORE_MIX_CHANNELS_VALUESA_L(data1);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESA_L
	.dbline 2577
; 			REFRESH_MIX_OUTPUT_LEDSA_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSA_L
	.dbline 2578
; 			command1 = mix_channelsA_Ldata;
	lds R2,_mix_channelsA_Ldata
	sts _command1,R2
	.dbline 2579
; 			}
L673:
	.dbline 2581
; 		 
; 		 if (preset_index == PRESETB){
	lds R24,_preset_index
	cpi R24,1
	brne L675
	.dbline 2581
	.dbline 2582
; 		 	STORE_MIX_CHANNELS_VALUESB_L(data1);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESB_L
	.dbline 2583
; 			REFRESH_MIX_OUTPUT_LEDSB_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSB_L
	.dbline 2584
; 			command1 = mix_channelsB_Ldata;
	lds R2,_mix_channelsB_Ldata
	sts _command1,R2
	.dbline 2585
; 			}
L675:
	.dbline 2587
; 		 
; 		 if (preset_index == PRESETC){
	lds R24,_preset_index
	cpi R24,2
	brne L677
	.dbline 2587
	.dbline 2588
; 		 	STORE_MIX_CHANNELS_VALUESC_L(data1);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESC_L
	.dbline 2589
; 			REFRESH_MIX_OUTPUT_LEDSC_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSC_L
	.dbline 2590
; 			command1 = mix_channelsC_Ldata;
	lds R2,_mix_channelsC_Ldata
	sts _command1,R2
	.dbline 2591
; 			}
L677:
	.dbline 2593
; 		 
; 		 if (preset_index == PRESETD){
	lds R24,_preset_index
	cpi R24,3
	brne L679
	.dbline 2593
	.dbline 2594
; 		 	STORE_MIX_CHANNELS_VALUESD_L(data1);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESD_L
	.dbline 2595
; 			REFRESH_MIX_OUTPUT_LEDSD_L();
	xcall _REFRESH_MIX_OUTPUT_LEDSD_L
	.dbline 2596
; 			command1 = mix_channelsD_Ldata;
	lds R2,_mix_channelsD_Ldata
	sts _command1,R2
	.dbline 2597
; 			}
L679:
	.dbline 2599
; 			
; 		 user_change = YES;		   // do not show the MIX SETUP window
	ldi R24,1
	sts _user_change,R24
	.dbline 2601
; 		 		  
; 		 break;
	xjmp L580
X11:
	.dbline 2605
; 	
; 	case SETUP_SCREEN:
; 		 // if in SETUP the pushbuttons will do nothing
; 		 break;
	.dbline 2609
; 	
; 	case SYSTEM_SETUP_SCREEN:
; 		 // if in SYSTEM SETUP the pushbuttons will do nothing
; 		 break;
	.dbline 2613
; 	
; 	case ASSIGN_SETUP_SCREEN:
; 		 // if in ASSIGN SETUP the pushbuttons will do nothing
; 		 break;
	.dbline 2617
; 		 
; 	case VERSION_SCREEN:
; 		 // if in VERSION the pushbuttons will do nothing
; 		 break;
	.dbline 2621
; 	
; 	case INPUT_SCREEN:
; 		 // if in INPUT the pushbuttons will do nothing
; 		 break;
L686:
	.dbline 2624
; 	
; 	case RIGHT_MIX_SCREEN:
; 		 refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2626
; 		 
; 		 communication_mode = RIGHT_MIX_SCREEN;
	ldi R24,12
	sts _communication_mode,R24
	.dbline 2628
; 		 
; 		 if (preset_index == PRESETA){
	lds R2,_preset_index
	tst R2
	brne L687
	.dbline 2628
	.dbline 2629
; 			STORE_MIX_CHANNELS_VALUESA_R(data1);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESA_R
	.dbline 2630
; 			REFRESH_MIX_OUTPUT_LEDSA_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSA_R
	.dbline 2631
; 			command2 = mix_channelsA_Rdata;
	lds R2,_mix_channelsA_Rdata
	sts _command2,R2
	.dbline 2632
; 			}
L687:
	.dbline 2633
; 		 if (preset_index == PRESETB){
	lds R24,_preset_index
	cpi R24,1
	brne L689
	.dbline 2633
	.dbline 2634
; 		    STORE_MIX_CHANNELS_VALUESB_R(data1);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESB_R
	.dbline 2635
; 			REFRESH_MIX_OUTPUT_LEDSB_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSB_R
	.dbline 2636
; 			command2 = mix_channelsB_Rdata;
	lds R2,_mix_channelsB_Rdata
	sts _command2,R2
	.dbline 2637
; 			}
L689:
	.dbline 2638
; 		 if (preset_index == PRESETC){
	lds R24,_preset_index
	cpi R24,2
	brne L691
	.dbline 2638
	.dbline 2639
; 		 	STORE_MIX_CHANNELS_VALUESC_R(data1);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESC_R
	.dbline 2640
; 			REFRESH_MIX_OUTPUT_LEDSC_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSC_R
	.dbline 2641
; 			command2 = mix_channelsC_Rdata;
	lds R2,_mix_channelsC_Rdata
	sts _command2,R2
	.dbline 2642
; 			}
L691:
	.dbline 2643
; 		 if (preset_index == PRESETD){
	lds R24,_preset_index
	cpi R24,3
	brne L693
	.dbline 2643
	.dbline 2644
; 		 	STORE_MIX_CHANNELS_VALUESD_R(data1);
	mov R16,R20
	xcall _STORE_MIX_CHANNELS_VALUESD_R
	.dbline 2645
; 			REFRESH_MIX_OUTPUT_LEDSD_R();
	xcall _REFRESH_MIX_OUTPUT_LEDSD_R
	.dbline 2646
; 			command2 = mix_channelsD_Rdata;
	lds R2,_mix_channelsD_Rdata
	sts _command2,R2
	.dbline 2647
; 			}
L693:
	.dbline 2649
; 			
; 		 user_change = YES;		   // do not show the MIX SETUP window
	ldi R24,1
	sts _user_change,R24
	.dbline 2651
; 		 		  
; 		 break;
	xjmp L580
L579:
	.dbline 2655
; 		 
; 	default:			// different source inputs
;  		 //refresh = YES;	   //you must update the screen to acknowledge the change
; 		 PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 2656
; 		 activity_counter = 0;		//reset the counter for supplementary screens
	clr R2
	clr R3
	sts _activity_counter+1,R3
	sts _activity_counter,R2
	.dbline 2658
; 
; 		 communication_monitor_counter = 0;
	sts _communication_monitor_counter+1,R3
	sts _communication_monitor_counter,R2
	.dbline 2662
; 		 		   
; 		 //if (format > PCM){
; 		    
; 			if ((data1 & 0x01) != 0){	 // preset D
	sbrs R20,0
	rjmp L695
	.dbline 2662
	.dbline 2663
; 		 	   screen = PRESET_SCREEN;	 //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2664
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2666
;  	   	 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2668
; 		 
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2669
; 		 	   if ((input & 0x80) == 0){
	lds R2,_input
	sbrc R2,7
	rjmp L697
	.dbline 2669
	.dbline 2670
; 			   	  input |=  0x80;	  	 // turn on preset D
	mov R24,R2
	ori R24,128
	sts _input,R24
	.dbline 2671
; 			   	  input &= ~0x29;    	 // turn off input A-C
	andi R24,214
	sts _input,R24
	.dbline 2672
; 			   	  preset = chD;
	ldi R24,68
	sts _preset,R24
	.dbline 2673
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2674
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2675
; 			   	  }
L697:
	.dbline 2676
; 		 	}
L695:
	.dbline 2677
; 		 	if ((data1 & 0x04) != 0){ 	// preset C
	sbrs R20,2
	rjmp L699
	.dbline 2677
	.dbline 2678
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2679
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2682
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2684
; 		 			   
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2685
; 		 	   if ((input & 0x20) == 0){
	lds R2,_input
	sbrc R2,5
	rjmp L701
	.dbline 2685
	.dbline 2686
; 			   	  input |=  0x20;	  	 // turn on preset C
	mov R24,R2
	ori R24,32
	sts _input,R24
	.dbline 2687
; 			   	  input &= ~0x89;    	 // turn off input A,B,D
	andi R24,118
	sts _input,R24
	.dbline 2688
; 			   	  preset = chC;
	ldi R24,67
	sts _preset,R24
	.dbline 2689
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2690
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2691
; 			   	  }
L701:
	.dbline 2692
; 		 	}
L699:
	.dbline 2693
; 		 	if ((data1 & 0x10) != 0){ 	// preset B
	sbrs R20,4
	rjmp L703
	.dbline 2693
	.dbline 2694
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2695
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2698
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2700
; 		 
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2701
; 		 	   if ((input & 0x08) == 0){
	lds R2,_input
	sbrc R2,3
	rjmp L705
	.dbline 2701
	.dbline 2702
; 			   	  input |=  0x08;	  	 // turn on preset B
	mov R24,R2
	ori R24,8
	sts _input,R24
	.dbline 2703
; 			   	  input &= ~0xA1;    	 // turn off input A,C,D
	andi R24,94
	sts _input,R24
	.dbline 2704
; 			   	  preset = chB;
	ldi R24,66
	sts _preset,R24
	.dbline 2705
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2706
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2707
; 			   	  }
L705:
	.dbline 2708
; 		 	}
L703:
	.dbline 2709
; 		 	if ((data1 & 0x80) != 0){ 	// preset A
	sbrs R20,7
	rjmp L707
	.dbline 2709
	.dbline 2710
;  	   	 	   screen = PRESET_SCREEN;	   //next time in go to preset select screen
	ldi R24,3
	sts _screen,R24
	.dbline 2711
; 		 	   screen_display = PRESET_SCREEN;	 // display the preset screen
	sts _screen_display,R24
	.dbline 2714
;  	   	 	   //information_refresh = YES; // send preset information
; 		 	   
; 			   communication_mode = PRESET_SCREEN;
	sts _communication_mode,R24
	.dbline 2716
; 		 
; 			   refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2717
; 		 	   if ((input & 0x01) == 0){
	lds R2,_input
	sbrc R2,0
	rjmp L709
	.dbline 2717
	.dbline 2718
; 			   	  input |=  0x01;	  	 // turn on preset A
	mov R24,R2
	ori R24,1
	sts _input,R24
	.dbline 2719
; 			   	  input &= ~0xA8;    	 // turn off input B-D
	andi R24,87
	sts _input,R24
	.dbline 2720
; 			   	  preset = chA;
	ldi R24,65
	sts _preset,R24
	.dbline 2721
; 			   	  preset_tally = input & PRESET_MASK;
	lds R24,_input
	andi R24,169
	sts _preset_tally,R24
	.dbline 2722
; 				  preset_selector = LEFT;
	clr R2
	sts _preset_selector,R2
	.dbline 2723
; 			   	  }
L709:
	.dbline 2724
; 		    }
L707:
	.dbline 2726
;  		 
; 		 if ((data1 & 0x02) != 0){ 	// input 4
	sbrs R20,1
	rjmp L711
	.dbline 2726
	.dbline 2727
;  	   	 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2730
; 		 	//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2731
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2732
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2733
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2735
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2737
; 		    
; 			if ((input & 0x40) == 0){
	lds R2,_input
	sbrc R2,6
	rjmp L713
	.dbline 2737
	.dbline 2738
; 			   input |=  0x40;	 // turn on input 4
	mov R24,R2
	ori R24,64
	sts _input,R24
	.dbline 2739
; 			   input &= ~0x16;   // turn off input 1-3
	andi R24,233
	sts _input,R24
	.dbline 2740
; 			   input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 2741
; 			   }
L713:
	.dbline 2742
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2743
; 		 }
L711:
	.dbline 2744
; 		 if ((data1 & 0x08) != 0){ 	// input 3
	sbrs R20,3
	rjmp L715
	.dbline 2744
	.dbline 2745
;  	   	 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2747
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2751
; 						
; 			//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2752
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2753
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2754
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2755
; 		 	if ((input & 0x10) == 0){
	lds R2,_input
	sbrc R2,4
	rjmp L717
	.dbline 2755
	.dbline 2756
; 			   input |= 0x10;	 // turn on input 3
	mov R24,R2
	ori R24,16
	sts _input,R24
	.dbline 2757
; 			   input &= ~0x46;	 // turn off input 1,2 and 4
	andi R24,185
	sts _input,R24
	.dbline 2758
; 			   input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	.dbline 2759
; 			   }
L717:
	.dbline 2760
; 		  PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2761
; 		 }
L715:
	.dbline 2762
;  		 if ((data1 & 0x20) != 0){ 	// input 2
	sbrs R20,5
	rjmp L719
	.dbline 2762
	.dbline 2763
; 		 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2765
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2769
; 			
; 			//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		 	//screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2770
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2771
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2772
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2773
; 		 	if ((input & 0x04) == 0){
	lds R2,_input
	sbrc R2,2
	rjmp L721
	.dbline 2773
	.dbline 2774
; 			   input |= 0x04;	 // turn on input 2
	mov R24,R2
	ori R24,4
	sts _input,R24
	.dbline 2775
; 			   input &= ~0x52;	 // turn off input 1,3 and 4
	andi R24,173
	sts _input,R24
	.dbline 2776
; 			   input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	.dbline 2777
; 			   }
L721:
	.dbline 2778
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2779
; 		 }
L719:
	.dbline 2780
;  		 if ((data1 & 0x40) != 0){ 	// input 1
	sbrs R20,6
	rjmp L723
	.dbline 2780
	.dbline 2781
; 		 	activity_counter = NO_ACTIVITY_THRESHOLD - 1;
	ldi R24,9999
	ldi R25,39
	sts _activity_counter+1,R25
	sts _activity_counter,R24
	.dbline 2783
; 		 	
; 			communication_monitor_counter = CHANGE_COMMUNICATION_THRESHOLD - 1;
	ldi R24,999
	ldi R25,3
	sts _communication_monitor_counter+1,R25
	sts _communication_monitor_counter,R24
	.dbline 2787
; 			
; 			//screen = SOURCE_SCREEN;	   //next time in go to source input screen
; 		    //screen_display = SOURCE_SCREEN;	 // display the source screen
; 		 	preset = 0;
	clr R2
	sts _preset,R2
	.dbline 2788
; 		 	input &= ~0xA9;
	lds R24,_input
	andi R24,86
	sts _input,R24
	.dbline 2789
; 			preset_tally = 0;  				 // clear presets
	sts _preset_tally,R2
	.dbline 2790
; 			refresh = YES;	   //you must update the screen to acknowledge the change
	ldi R24,1
	sts _refresh,R24
	.dbline 2791
; 		    if ((input & 0x02) == 0){
	lds R2,_input
	sbrc R2,1
	rjmp L725
	.dbline 2791
	.dbline 2792
; 			   input |= 0x02;	 // turn on input 1
	mov R24,R2
	ori R24,2
	sts _input,R24
	.dbline 2793
; 			   input &= ~ 0x54;	 // turn off input 2-4
	andi R24,171
	sts _input,R24
	.dbline 2794
; 			   input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	.dbline 2795
; 			   }
L725:
	.dbline 2796
; 		 PROCESS_PRESET_SOURCES();
	xcall _PROCESS_PRESET_SOURCES
	.dbline 2797
; 		 }
L723:
	.dbline 2798
; 	  SAVE_INPUT_SOURCE_INFORMATION();
	xcall _SAVE_INPUT_SOURCE_INFORMATION
	.dbline 2799
; 	  PROCESS_AUDIO_SOURCE(source);
	lds R16,_source
	xcall _PROCESS_AUDIO_SOURCE
	.dbline 2800
; 	  }
L580:
	.dbline 2801
;  	 PORTA = OUTPUT_LEDS(input, 0xFF);
	ldi R18,255
	lds R16,_input
	xcall _OUTPUT_LEDS
	out 0x1b,R16
	.dbline 2802
; 	 input_refresh = NO;
	clr R2
	sts _input_refresh,R2
	.dbline 2803
;  	 }
L577:
	.dbline 2804
L575:
	.dbline -2
L283:
	xcall pop_gset2
	.dbline 0 ; func end
	ret
	.dbsym r data1 20 c
	.dbend
	.dbfunc e MODE5_PRESET_SOURCES _MODE5_PRESET_SOURCES fV
	.even
_MODE5_PRESET_SOURCES::
	.dbline -1
	.dbline 2808
;    }
; }
; /*************************************************************/
; void MODE5_PRESET_SOURCES(void)
; {
	.dbline 2809
;  	if (input_number == NO1){
	lds R24,_input_number
	cpi R24,49
	brne L730
	.dbline 2809
	.dbline 2810
; 	   *(presets + Preset_Offset - 7) = chI;
	ldi R24,73
	sts _presets+7-7,R24
	.dbline 2811
; 	   *(presets + Preset_Offset - 6) = chn;
	ldi R24,110
	sts _presets+7-6,R24
	.dbline 2812
; 	   *(presets + Preset_Offset - 5) = NO1;
	ldi R24,49
	sts _presets+7-5,R24
	.dbline 2813
; 	   }
	xjmp L731
L730:
	.dbline 2814
;  	else if (input_number == NO2){
	lds R24,_input_number
	cpi R24,50
	brne L738
	.dbline 2814
	.dbline 2815
; 	   *(presets + Preset_Offset - 7) = chI;
	ldi R24,73
	sts _presets+7-7,R24
	.dbline 2816
; 	   *(presets + Preset_Offset - 6) = chn;
	ldi R24,110
	sts _presets+7-6,R24
	.dbline 2817
; 	   *(presets + Preset_Offset - 5) = NO2;
	ldi R24,50
	sts _presets+7-5,R24
	.dbline 2818
; 	   }
	xjmp L739
L738:
	.dbline 2819
;     else if (input_number == NO3){
	lds R24,_input_number
	cpi R24,51
	brne L746
	.dbline 2819
	.dbline 2820
; 	   *(presets + Preset_Offset - 7) = chI;
	ldi R24,73
	sts _presets+7-7,R24
	.dbline 2821
; 	   *(presets + Preset_Offset - 6) = chn;
	ldi R24,110
	sts _presets+7-6,R24
	.dbline 2822
; 	   *(presets + Preset_Offset - 5) = NO3;
	ldi R24,51
	sts _presets+7-5,R24
	.dbline 2823
; 	   }
	xjmp L747
L746:
	.dbline 2824
;     else if (input_number == NO4){
	lds R24,_input_number
	cpi R24,52
	brne L754
	.dbline 2824
	.dbline 2825
; 	   *(presets + Preset_Offset - 7) = chI;
	ldi R24,73
	sts _presets+7-7,R24
	.dbline 2826
; 	   *(presets + Preset_Offset - 6) = chn;
	ldi R24,110
	sts _presets+7-6,R24
	.dbline 2827
; 	   *(presets + Preset_Offset - 5) = NO4;
	ldi R24,52
	sts _presets+7-5,R24
	.dbline 2828
; 	   }
L754:
L747:
L739:
L731:
	.dbline 2830
; 	   
;     if ((input & PRESET_MASK) == 0){
	lds R24,_input
	andi R24,169
	breq X44
	xjmp L762
X44:
	.dbline 2830
	.dbline 2831
;  	   *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2832
; 	   *(presets + Preset_Offset - 3) = chL;
	ldi R24,76
	sts _presets+7-3,R24
	.dbline 2833
; 	   *(presets + Preset_Offset - 2) = cho;
	ldi R24,111
	sts _presets+7-2,R24
	.dbline 2834
; 	   *(presets + Preset_Offset - 1) = chR;
	ldi R24,82
	sts _presets+7-1,R24
	.dbline 2835
; 	   *(presets + Preset_Offset - 0) = cho;
	ldi R24,111
	sts _presets+7,R24
	.dbline 2838
	lds R24,_source
	cpi R24,11
	breq L776
	cpi R24,16
	breq L776
	cpi R24,21
	brne L773
L776:
	.dbline 2838
; 
; 	   
; 	   if ((source == SET1_AES75) || (source == SET2_AES75) || (source == SET3_AES75)){
	.dbline 2839
;  	   	  *(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 2840
; 	   	  *(InputSources + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _InputSources+1,R24
	.dbline 2841
; 	   	  *(InputSources + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _InputSources+2,R24
	.dbline 2842
;  	   	  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L779
	.dbline 2843
; 	   	  	 *(InputSources + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _InputSources+3,R24
L779:
	.dbline 2844
; 	   	  if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L782
	.dbline 2845
; 	  	   	 *(InputSources + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _InputSources+3,R24
L782:
	.dbline 2846
; 	   	  if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L785
	.dbline 2847
; 	   	   	 *(InputSources + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _InputSources+3,R24
L785:
	.dbline 2849
; 	
; 	   	  *(InputSources + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _InputSources+4,R24
	.dbline 2850
; 	   	  *(InputSources + Audio_Offset + 5) = NO7;
	ldi R24,55
	sts _InputSources+5,R24
	.dbline 2851
; 	   	  *(InputSources + Audio_Offset + 6) = NO5;
	ldi R24,53
	sts _InputSources+6,R24
	.dbline 2852
;  	   	  *(InputSources + Audio_Offset + 7) = OMEGA;
	ldi R24,18
	sts _InputSources+7,R24
	.dbline 2853
; 	   	  }
	xjmp L763
L773:
	.dbline 2855
	lds R24,_source
	cpi R24,18
	breq L794
	cpi R24,23
	brne L792
L794:
	.dbline 2855
; 	   
; 	   else if ((source == SET2_SDI12) || (source == SET3_SDI12)){
	.dbline 2856
; 	   	  if (HD_SD == SD)
	lds R24,_HD_SD
	cpi R24,1
	brne L795
	.dbline 2857
; 		  	 *(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	xjmp L796
L795:
	.dbline 2858
; 		  else if (HD_SD == HD)
	lds R2,_HD_SD
	tst R2
	brne L797
	.dbline 2859
; 		     *(InputSources + Audio_Offset + 0) = chH;
	ldi R24,72
	sts _InputSources,R24
L797:
L796:
	.dbline 2860
; 		  *(InputSources + Audio_Offset + 1) = NO1;
	ldi R24,49
	sts _InputSources+1,R24
	.dbline 2861
; 		  *(InputSources + Audio_Offset + 2) = NO2;
	ldi R24,50
	sts _InputSources+2,R24
	.dbline 2862
; 		  *(InputSources + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _InputSources+3,R24
	.dbline 2864
; 
; 		  *(InputSources + Audio_Offset + 4) = SPACE;
	sts _InputSources+4,R24
	.dbline 2865
; 	   	  *(InputSources + Audio_Offset + 5) = NO1;
	ldi R24,49
	sts _InputSources+5,R24
	.dbline 2866
; 	   	  *(InputSources + Audio_Offset + 6) = DASH;
	ldi R24,45
	sts _InputSources+6,R24
	.dbline 2867
; 	   	  *(InputSources + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _InputSources+7,R24
	.dbline 2868
; 	      }
	xjmp L763
L792:
	.dbline 2869
	lds R24,_source
	cpi R24,19
	breq L808
	cpi R24,24
	brne L806
L808:
	.dbline 2869
; 	   else if ((source == SET2_SDI34) || (source == SET3_SDI34)){
	.dbline 2870
; 	   	  if (HD_SD == SD)
	lds R24,_HD_SD
	cpi R24,1
	brne L809
	.dbline 2871
; 		  	 *(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	xjmp L810
L809:
	.dbline 2872
; 		  else if (HD_SD == HD)
	lds R2,_HD_SD
	tst R2
	brne L811
	.dbline 2873
; 		     *(InputSources + Audio_Offset + 0) = chH;
	ldi R24,72
	sts _InputSources,R24
L811:
L810:
	.dbline 2874
; 		  *(InputSources + Audio_Offset + 1) = NO3;
	ldi R24,51
	sts _InputSources+1,R24
	.dbline 2875
; 		  *(InputSources + Audio_Offset + 2) = NO4;
	ldi R24,52
	sts _InputSources+2,R24
	.dbline 2876
; 		  *(InputSources + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _InputSources+3,R24
	.dbline 2878
; 
; 		  *(InputSources + Audio_Offset + 4) = SPACE;
	sts _InputSources+4,R24
	.dbline 2879
; 	   	  *(InputSources + Audio_Offset + 5) = NO5;
	ldi R24,53
	sts _InputSources+5,R24
	.dbline 2880
; 	   	  *(InputSources + Audio_Offset + 6) = DASH;
	ldi R24,45
	sts _InputSources+6,R24
	.dbline 2881
; 	   	  *(InputSources + Audio_Offset + 7) = NO8;
	ldi R24,56
	sts _InputSources+7,R24
	.dbline 2882
; 	   	  }
	xjmp L763
L806:
	.dbline 2884
	lds R24,_source
	cpi R24,12
	breq L823
	cpi R24,17
	breq L823
	cpi R24,22
	breq X45
	xjmp L763
X45:
L823:
	.dbline 2884
; 
; 	   else if ((source == SET1_AES110) || (source == SET2_AES110) || (source == SET3_AES110)){
	.dbline 2885
;  	   		*(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 2886
; 	   		*(InputSources + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _InputSources+1,R24
	.dbline 2887
; 	   		*(InputSources + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _InputSources+2,R24
	.dbline 2888
; 	   		if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L826
	.dbline 2889
; 	   		   *(InputSources + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _InputSources+3,R24
L826:
	.dbline 2890
; 	   		if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L829
	.dbline 2891
; 	   		   *(InputSources + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _InputSources+3,R24
L829:
	.dbline 2892
; 	   		if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L832
	.dbline 2893
; 	   		   *(InputSources + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _InputSources+3,R24
L832:
	.dbline 2895
; 	
; 	   		*(InputSources + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _InputSources+4,R24
	.dbline 2896
; 	   		*(InputSources + Audio_Offset + 5) = NO1;
	ldi R24,49
	sts _InputSources+5,R24
	.dbline 2897
; 	   		*(InputSources + Audio_Offset + 6) = NO1;
	sts _InputSources+6,R24
	.dbline 2898
; 	   		*(InputSources + Audio_Offset + 7) = NO0;
	ldi R24,48
	sts _InputSources+7,R24
	.dbline 2899
; 	   		}
	.dbline 2909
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
	xjmp L763
L762:
	.dbline 2910
;     else if (preset == chA){
	lds R24,_preset
	cpi R24,65
	breq X46
	xjmp L839
X46:
	.dbline 2910
	.dbline 2912
	lds R24,_source
	cpi R24,16
	breq L843
	cpi R24,21
	brne L841
L843:
	.dbline 2912
;  	   
; 	   if ((source == SET2_AES75) || (source == SET3_AES75)){
	.dbline 2913
; 	   	  *(InputSources + Audio_Offset + 0) = NO7;
	ldi R24,55
	sts _InputSources,R24
	.dbline 2914
; 		  *(InputSources + Audio_Offset + 1) = NO5;
	ldi R24,53
	sts _InputSources+1,R24
	.dbline 2915
; 		  *(InputSources + Audio_Offset + 2) = OMEGA;
	ldi R24,18
	sts _InputSources+2,R24
	.dbline 2916
; 		  *(InputSources + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _InputSources+3,R24
	.dbline 2917
; 		  }
	xjmp L842
L841:
	.dbline 2918
	lds R24,_source
	cpi R24,17
	breq L849
	cpi R24,22
	brne L847
L849:
	.dbline 2918
; 	   else if ((source == SET2_AES110) || (source == SET3_AES110)){
	.dbline 2919
; 	   	  *(InputSources + Audio_Offset + 0) = NO1;
	ldi R24,49
	sts _InputSources,R24
	.dbline 2920
; 		  *(InputSources + Audio_Offset + 1) = NO1;
	sts _InputSources+1,R24
	.dbline 2921
; 		  *(InputSources + Audio_Offset + 2) = NO0;
	ldi R24,48
	sts _InputSources+2,R24
	.dbline 2922
; 		  *(InputSources + Audio_Offset + 3) = OMEGA;
	ldi R24,18
	sts _InputSources+3,R24
	.dbline 2923
; 		  }
	xjmp L848
L847:
	.dbline 2924
	lds R24,_source
	cpi R24,18
	breq L855
	cpi R24,23
	brne L853
L855:
	.dbline 2924
; 	   else if ((source == SET2_SDI12) || (source == SET3_SDI12)){
	.dbline 2925
; 	   	  *(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 2926
; 		  *(InputSources + Audio_Offset + 1) = NO1;
	ldi R24,49
	sts _InputSources+1,R24
	.dbline 2927
; 		  *(InputSources + Audio_Offset + 2) = NO2;
	ldi R24,50
	sts _InputSources+2,R24
	.dbline 2928
; 		  *(InputSources + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _InputSources+3,R24
	.dbline 2929
; 	      }
	xjmp L854
L853:
	.dbline 2931
	lds R24,_source
	cpi R24,19
	breq L861
	cpi R24,24
	brne L859
L861:
	.dbline 2931
; 	   
; 	   else if ((source == SET2_SDI34) || (source == SET3_SDI34)){
	.dbline 2932
; 	   	  *(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 2933
; 		  *(InputSources + Audio_Offset + 1) = NO3;
	ldi R24,51
	sts _InputSources+1,R24
	.dbline 2934
; 		  *(InputSources + Audio_Offset + 2) = NO4;
	ldi R24,52
	sts _InputSources+2,R24
	.dbline 2935
; 		  *(InputSources + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _InputSources+3,R24
	.dbline 2936
; 	   	  }
L859:
L854:
L848:
L842:
	.dbline 2938
; 	   
; 	   if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L865
	.dbline 2938
	.dbline 2939
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2940
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 2941
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 2942
; 	   	  *(presets + Preset_Offset - 1) = NO1;
	ldi R24,49
	sts _presets+7-1,R24
	.dbline 2943
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2945
; 	   
; 		  *(InputSources + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _InputSources+5,R24
	.dbline 2946
; 	   	  *(InputSources + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _InputSources+6,R24
	.dbline 2947
; 	   	  *(InputSources + Audio_Offset + 7) = NO1;
	ldi R24,49
	sts _InputSources+7,R24
	.dbline 2948
; 	   	  }
	xjmp L840
L865:
	.dbline 2950
; 	   
; 	   else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	brne L879
	.dbline 2950
	.dbline 2951
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2952
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 2953
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 2954
; 	   	  *(presets + Preset_Offset - 1) = NO2;
	ldi R24,50
	sts _presets+7-1,R24
	.dbline 2955
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2957
; 	   	  
; 		  *(InputSources + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _InputSources+5,R24
	.dbline 2958
; 	   	  *(InputSources + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _InputSources+6,R24
	.dbline 2959
; 	   	  *(InputSources + Audio_Offset + 7) = NO2;
	ldi R24,50
	sts _InputSources+7,R24
	.dbline 2960
; 	   	  }
	xjmp L840
L879:
	.dbline 2961
; 	   else if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L893
	.dbline 2961
	.dbline 2962
; 	      *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2963
; 	   	  *(presets + Preset_Offset - 3) = NO1;
	ldi R24,49
	sts _presets+7-3,R24
	.dbline 2964
; 	   	  *(presets + Preset_Offset - 2) = F_SLASH;
	ldi R24,47
	sts _presets+7-2,R24
	.dbline 2965
; 	   	  *(presets + Preset_Offset - 1) = NO2;
	ldi R24,50
	sts _presets+7-1,R24
	.dbline 2966
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2968
; 	   	  
; 		  *(InputSources + Audio_Offset + 5) = NO1;
	ldi R24,49
	sts _InputSources+5,R24
	.dbline 2969
; 	   	  *(InputSources + Audio_Offset + 6) = F_SLASH;
	ldi R24,47
	sts _InputSources+6,R24
	.dbline 2970
; 	   	  *(InputSources + Audio_Offset + 7) = NO2;
	ldi R24,50
	sts _InputSources+7,R24
	.dbline 2971
; 	   	  }
	xjmp L840
L893:
	.dbline 2972
; 	   else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X47
	xjmp L840
X47:
	.dbline 2972
	.dbline 2973
; 	      *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 2974
; 	   	  *(presets + Preset_Offset - 3) = NO1;
	ldi R24,49
	sts _presets+7-3,R24
	.dbline 2975
; 	   	  *(presets + Preset_Offset - 2) = PLUS;
	ldi R24,43
	sts _presets+7-2,R24
	.dbline 2976
; 	   	  *(presets + Preset_Offset - 1) = NO2;
	ldi R24,50
	sts _presets+7-1,R24
	.dbline 2977
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 2979
; 	   	  
; 		  *(InputSources + Audio_Offset + 5) = NO1;
	ldi R24,49
	sts _InputSources+5,R24
	.dbline 2980
; 	   	  *(InputSources + Audio_Offset + 6) = PLUS;
	ldi R24,43
	sts _InputSources+6,R24
	.dbline 2981
; 	   	  *(InputSources + Audio_Offset + 7) = NO2;
	ldi R24,50
	sts _InputSources+7,R24
	.dbline 2982
; 	   	  }
	.dbline 2983
; 	   }
	xjmp L840
L839:
	.dbline 2984
;     else if (preset == chB){
	lds R24,_preset
	cpi R24,66
	breq X48
	xjmp L921
X48:
	.dbline 2984
	.dbline 2985
	lds R24,_source
	cpi R24,16
	breq L925
	cpi R24,21
	brne L923
L925:
	.dbline 2985
;  	   if ((source == SET2_AES75) || (source == SET3_AES75)){
	.dbline 2986
; 	   	  *(InputSources + Audio_Offset + 0) = NO7;
	ldi R24,55
	sts _InputSources,R24
	.dbline 2987
; 		  *(InputSources + Audio_Offset + 1) = NO5;
	ldi R24,53
	sts _InputSources+1,R24
	.dbline 2988
; 		  *(InputSources + Audio_Offset + 2) = OMEGA;
	ldi R24,18
	sts _InputSources+2,R24
	.dbline 2989
; 		  *(InputSources + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _InputSources+3,R24
	.dbline 2990
; 		  }
	xjmp L924
L923:
	.dbline 2991
	lds R24,_source
	cpi R24,17
	breq L931
	cpi R24,22
	brne L929
L931:
	.dbline 2991
; 	   else if ((source == SET2_AES110) || (source == SET3_AES110)){
	.dbline 2992
; 	   	  *(InputSources + Audio_Offset + 0) = NO1;
	ldi R24,49
	sts _InputSources,R24
	.dbline 2993
; 		  *(InputSources + Audio_Offset + 1) = NO1;
	sts _InputSources+1,R24
	.dbline 2994
; 		  *(InputSources + Audio_Offset + 2) = NO0;
	ldi R24,48
	sts _InputSources+2,R24
	.dbline 2995
; 		  *(InputSources + Audio_Offset + 3) = OMEGA;
	ldi R24,18
	sts _InputSources+3,R24
	.dbline 2996
; 		  }
	xjmp L930
L929:
	.dbline 2997
	lds R24,_source
	cpi R24,18
	breq L937
	cpi R24,23
	brne L935
L937:
	.dbline 2997
; 	   else if ((source == SET2_SDI12) || (source == SET3_SDI12)){
	.dbline 2998
; 	   	  *(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 2999
; 		  *(InputSources + Audio_Offset + 1) = NO1;
	ldi R24,49
	sts _InputSources+1,R24
	.dbline 3000
; 		  *(InputSources + Audio_Offset + 2) = NO2;
	ldi R24,50
	sts _InputSources+2,R24
	.dbline 3001
; 		  *(InputSources + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _InputSources+3,R24
	.dbline 3002
; 	      }
	xjmp L936
L935:
	.dbline 3003
	lds R24,_source
	cpi R24,19
	breq L943
	cpi R24,24
	brne L941
L943:
	.dbline 3003
; 	   else if ((source == SET2_SDI34) || (source == SET3_SDI34)){
	.dbline 3004
; 	   	  *(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 3005
; 		  *(InputSources + Audio_Offset + 1) = NO3;
	ldi R24,51
	sts _InputSources+1,R24
	.dbline 3006
; 		  *(InputSources + Audio_Offset + 2) = NO4;
	ldi R24,52
	sts _InputSources+2,R24
	.dbline 3007
; 		  *(InputSources + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _InputSources+3,R24
	.dbline 3008
; 	   	  }
L941:
L936:
L930:
L924:
	.dbline 3010
; 	   
; 	   if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L947
	.dbline 3010
	.dbline 3011
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3012
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 3013
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 3014
; 	   	  *(presets + Preset_Offset - 1) = NO3;
	ldi R24,51
	sts _presets+7-1,R24
	.dbline 3015
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3017
; 		  
; 		  *(InputSources + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _InputSources+5,R24
	.dbline 3018
; 	   	  *(InputSources + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _InputSources+6,R24
	.dbline 3019
; 	   	  *(InputSources + Audio_Offset + 7) = NO3;
	ldi R24,51
	sts _InputSources+7,R24
	.dbline 3020
; 	   	  }
	xjmp L922
L947:
	.dbline 3021
; 	   else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	brne L961
	.dbline 3021
	.dbline 3022
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3023
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 3024
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 3025
; 	   	  *(presets + Preset_Offset - 1) = NO4;
	ldi R24,52
	sts _presets+7-1,R24
	.dbline 3026
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3028
; 		  
; 		  *(InputSources + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _InputSources+5,R24
	.dbline 3029
; 	   	  *(InputSources + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _InputSources+6,R24
	.dbline 3030
; 	   	  *(InputSources + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _InputSources+7,R24
	.dbline 3031
; 	   	  }
	xjmp L922
L961:
	.dbline 3032
; 	   else if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L975
	.dbline 3032
	.dbline 3033
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3034
; 	   	  *(presets + Preset_Offset - 3) = NO3;
	ldi R24,51
	sts _presets+7-3,R24
	.dbline 3035
; 	   	  *(presets + Preset_Offset - 2) = F_SLASH;
	ldi R24,47
	sts _presets+7-2,R24
	.dbline 3036
; 	   	  *(presets + Preset_Offset - 1) = NO4;
	ldi R24,52
	sts _presets+7-1,R24
	.dbline 3037
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3039
; 		  
; 		  *(InputSources + Audio_Offset + 5) = NO3;
	ldi R24,51
	sts _InputSources+5,R24
	.dbline 3040
; 	   	  *(InputSources + Audio_Offset + 6) = F_SLASH;
	ldi R24,47
	sts _InputSources+6,R24
	.dbline 3041
; 	   	  *(InputSources + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _InputSources+7,R24
	.dbline 3042
; 	   	  }
	xjmp L922
L975:
	.dbline 3043
; 	   else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X49
	xjmp L922
X49:
	.dbline 3043
	.dbline 3044
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3045
; 	   	  *(presets + Preset_Offset - 3) = NO3;
	ldi R24,51
	sts _presets+7-3,R24
	.dbline 3046
; 	   	  *(presets + Preset_Offset - 2) = PLUS;
	ldi R24,43
	sts _presets+7-2,R24
	.dbline 3047
; 	   	  *(presets + Preset_Offset - 1) = NO4;
	ldi R24,52
	sts _presets+7-1,R24
	.dbline 3048
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3050
; 		  
; 		  *(InputSources + Audio_Offset + 5) = NO3;
	ldi R24,51
	sts _InputSources+5,R24
	.dbline 3051
; 	   	  *(InputSources + Audio_Offset + 6) = PLUS;
	ldi R24,43
	sts _InputSources+6,R24
	.dbline 3052
; 	   	  *(InputSources + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _InputSources+7,R24
	.dbline 3053
; 	   	  }  
	.dbline 3054
; 	   }
	xjmp L922
L921:
	.dbline 3055
;     else if (preset == chC){
	lds R24,_preset
	cpi R24,67
	breq X50
	xjmp L1003
X50:
	.dbline 3055
	.dbline 3056
	lds R24,_source
	cpi R24,16
	breq L1007
	cpi R24,21
	brne L1005
L1007:
	.dbline 3056
;  	   if ((source == SET2_AES75) || (source == SET3_AES75)){
	.dbline 3057
; 	   	  *(InputSources + Audio_Offset + 0) = NO7;
	ldi R24,55
	sts _InputSources,R24
	.dbline 3058
; 		  *(InputSources + Audio_Offset + 1) = NO5;
	ldi R24,53
	sts _InputSources+1,R24
	.dbline 3059
; 		  *(InputSources + Audio_Offset + 2) = OMEGA;
	ldi R24,18
	sts _InputSources+2,R24
	.dbline 3060
; 		  *(InputSources + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _InputSources+3,R24
	.dbline 3061
; 		  }
	xjmp L1006
L1005:
	.dbline 3062
	lds R24,_source
	cpi R24,17
	breq L1013
	cpi R24,22
	brne L1011
L1013:
	.dbline 3062
; 	   else if ((source == SET2_AES110) || (source == SET3_AES110)){
	.dbline 3063
; 	   	  *(InputSources + Audio_Offset + 0) = NO1;
	ldi R24,49
	sts _InputSources,R24
	.dbline 3064
; 		  *(InputSources + Audio_Offset + 1) = NO1;
	sts _InputSources+1,R24
	.dbline 3065
; 		  *(InputSources + Audio_Offset + 2) = NO0;
	ldi R24,48
	sts _InputSources+2,R24
	.dbline 3066
; 		  *(InputSources + Audio_Offset + 3) = OMEGA;
	ldi R24,18
	sts _InputSources+3,R24
	.dbline 3067
; 		  }
	xjmp L1012
L1011:
	.dbline 3068
	lds R24,_source
	cpi R24,18
	breq L1019
	cpi R24,23
	brne L1017
L1019:
	.dbline 3068
; 	   else if ((source == SET2_SDI12) || (source == SET3_SDI12)){
	.dbline 3069
; 	   	  *(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 3070
; 		  *(InputSources + Audio_Offset + 1) = NO1;
	ldi R24,49
	sts _InputSources+1,R24
	.dbline 3071
; 		  *(InputSources + Audio_Offset + 2) = NO2;
	ldi R24,50
	sts _InputSources+2,R24
	.dbline 3072
; 		  *(InputSources + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _InputSources+3,R24
	.dbline 3073
; 	      }
	xjmp L1018
L1017:
	.dbline 3074
	lds R24,_source
	cpi R24,19
	breq L1025
	cpi R24,24
	brne L1023
L1025:
	.dbline 3074
; 	   else if ((source == SET2_SDI34) || (source == SET3_SDI34)){
	.dbline 3075
; 	   	  *(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 3076
; 		  *(InputSources + Audio_Offset + 1) = NO3;
	ldi R24,51
	sts _InputSources+1,R24
	.dbline 3077
; 		  *(InputSources + Audio_Offset + 2) = NO4;
	ldi R24,52
	sts _InputSources+2,R24
	.dbline 3078
; 		  *(InputSources + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _InputSources+3,R24
	.dbline 3079
; 	   	  }
L1023:
L1018:
L1012:
L1006:
	.dbline 3081
; 		  
; 	   if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L1029
	.dbline 3081
	.dbline 3082
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3083
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 3084
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 3085
; 	   	  *(presets + Preset_Offset - 1) = NO5;
	ldi R24,53
	sts _presets+7-1,R24
	.dbline 3086
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3088
; 	   	  
; 		  *(InputSources + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _InputSources+5,R24
	.dbline 3089
; 	   	  *(InputSources + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _InputSources+6,R24
	.dbline 3090
; 	   	  *(InputSources + Audio_Offset + 7) = NO5;
	ldi R24,53
	sts _InputSources+7,R24
	.dbline 3091
; 	   	  }
	xjmp L1004
L1029:
	.dbline 3092
; 	   else if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	brne L1043
	.dbline 3092
	.dbline 3093
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3094
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 3095
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 3096
; 	   	  *(presets + Preset_Offset - 1) = NO6;
	ldi R24,54
	sts _presets+7-1,R24
	.dbline 3097
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3099
; 	   	  
; 		  *(InputSources + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _InputSources+5,R24
	.dbline 3100
; 	   	  *(InputSources + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _InputSources+6,R24
	.dbline 3101
; 	   	  *(InputSources + Audio_Offset + 7) = NO6;
	ldi R24,54
	sts _InputSources+7,R24
	.dbline 3102
; 	   	  }
	xjmp L1004
L1043:
	.dbline 3103
; 	   else if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L1057
	.dbline 3103
	.dbline 3104
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3105
; 	   	  *(presets + Preset_Offset - 3) = NO5;
	ldi R24,53
	sts _presets+7-3,R24
	.dbline 3106
; 	   	  *(presets + Preset_Offset - 2) = F_SLASH;
	ldi R24,47
	sts _presets+7-2,R24
	.dbline 3107
; 	   	  *(presets + Preset_Offset - 1) = NO6;
	ldi R24,54
	sts _presets+7-1,R24
	.dbline 3108
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3110
; 	   	  
; 		  *(InputSources + Audio_Offset + 5) = NO5;
	ldi R24,53
	sts _InputSources+5,R24
	.dbline 3111
; 	   	  *(InputSources + Audio_Offset + 6) = F_SLASH;
	ldi R24,47
	sts _InputSources+6,R24
	.dbline 3112
; 	   	  *(InputSources + Audio_Offset + 7) = NO6;
	ldi R24,54
	sts _InputSources+7,R24
	.dbline 3113
; 	   	  }
	xjmp L1004
L1057:
	.dbline 3114
; 		else if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	breq X51
	xjmp L1004
X51:
	.dbline 3114
	.dbline 3115
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3116
; 	   	  *(presets + Preset_Offset - 3) = NO5;
	ldi R24,53
	sts _presets+7-3,R24
	.dbline 3117
; 	   	  *(presets + Preset_Offset - 2) = PLUS;
	ldi R24,43
	sts _presets+7-2,R24
	.dbline 3118
; 	   	  *(presets + Preset_Offset - 1) = NO6;
	ldi R24,54
	sts _presets+7-1,R24
	.dbline 3119
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3121
; 	   	  
; 		  *(InputSources + Audio_Offset + 5) = NO5;
	ldi R24,53
	sts _InputSources+5,R24
	.dbline 3122
; 	   	  *(InputSources + Audio_Offset + 6) = PLUS;
	ldi R24,43
	sts _InputSources+6,R24
	.dbline 3123
; 	   	  *(InputSources + Audio_Offset + 7) = NO6;
	ldi R24,54
	sts _InputSources+7,R24
	.dbline 3124
; 	   	  }
	.dbline 3125
; 		}
	xjmp L1004
L1003:
	.dbline 3126
;     else if (preset == chD){
	lds R24,_preset
	cpi R24,68
	breq X52
	xjmp L1085
X52:
	.dbline 3126
	.dbline 3127
	lds R24,_source
	cpi R24,16
	breq L1089
	cpi R24,21
	brne L1087
L1089:
	.dbline 3127
;  	   if ((source == SET2_AES75) || (source == SET3_AES75)){
	.dbline 3128
; 	   	  *(InputSources + Audio_Offset + 0) = NO7;
	ldi R24,55
	sts _InputSources,R24
	.dbline 3129
; 		  *(InputSources + Audio_Offset + 1) = NO5;
	ldi R24,53
	sts _InputSources+1,R24
	.dbline 3130
; 		  *(InputSources + Audio_Offset + 2) = OMEGA;
	ldi R24,18
	sts _InputSources+2,R24
	.dbline 3131
; 		  *(InputSources + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _InputSources+3,R24
	.dbline 3132
; 		  }
	xjmp L1088
L1087:
	.dbline 3133
	lds R24,_source
	cpi R24,17
	breq L1095
	cpi R24,22
	brne L1093
L1095:
	.dbline 3133
; 	   else if ((source == SET2_AES110) || (source == SET3_AES110)){
	.dbline 3134
; 	   	  *(InputSources + Audio_Offset + 0) = NO1;
	ldi R24,49
	sts _InputSources,R24
	.dbline 3135
; 		  *(InputSources + Audio_Offset + 1) = NO1;
	sts _InputSources+1,R24
	.dbline 3136
; 		  *(InputSources + Audio_Offset + 2) = NO0;
	ldi R24,48
	sts _InputSources+2,R24
	.dbline 3137
; 		  *(InputSources + Audio_Offset + 3) = OMEGA;
	ldi R24,18
	sts _InputSources+3,R24
	.dbline 3138
; 		  }
	xjmp L1094
L1093:
	.dbline 3139
	lds R24,_source
	cpi R24,18
	breq L1101
	cpi R24,23
	brne L1099
L1101:
	.dbline 3139
; 	   else if ((source == SET2_SDI12) || (source == SET3_SDI12)){
	.dbline 3140
; 	   	  *(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 3141
; 		  *(InputSources + Audio_Offset + 1) = NO1;
	ldi R24,49
	sts _InputSources+1,R24
	.dbline 3142
; 		  *(InputSources + Audio_Offset + 2) = NO2;
	ldi R24,50
	sts _InputSources+2,R24
	.dbline 3143
; 		  *(InputSources + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _InputSources+3,R24
	.dbline 3144
; 	      }
	xjmp L1100
L1099:
	.dbline 3145
	lds R24,_source
	cpi R24,19
	breq L1107
	cpi R24,24
	brne L1105
L1107:
	.dbline 3145
; 	   else if ((source == SET2_SDI34) || (source == SET3_SDI34)){
	.dbline 3146
; 	   	  *(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 3147
; 		  *(InputSources + Audio_Offset + 1) = NO3;
	ldi R24,51
	sts _InputSources+1,R24
	.dbline 3148
; 		  *(InputSources + Audio_Offset + 2) = NO4;
	ldi R24,52
	sts _InputSources+2,R24
	.dbline 3149
; 		  *(InputSources + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _InputSources+3,R24
	.dbline 3150
; 	   	  }
L1105:
L1100:
L1094:
L1088:
	.dbline 3152
; 		  
; 	   if (preset_selector == LEFT){
	lds R2,_preset_selector
	tst R2
	brne L1111
	.dbline 3152
	.dbline 3153
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3154
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 3155
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 3156
; 	   	  *(presets + Preset_Offset - 1) = NO7;
	ldi R24,55
	sts _presets+7-1,R24
	.dbline 3157
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3159
; 	   	  
; 		  *(InputSources + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _InputSources+5,R24
	.dbline 3160
; 	   	  *(InputSources + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _InputSources+6,R24
	.dbline 3161
; 	   	  *(InputSources + Audio_Offset + 7) = NO7;
	ldi R24,55
	sts _InputSources+7,R24
	.dbline 3162
; 	   	  }
L1111:
	.dbline 3163
; 	   if (preset_selector == RIGHT){
	lds R24,_preset_selector
	cpi R24,1
	brne L1125
	.dbline 3163
	.dbline 3164
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3165
; 	   	  *(presets + Preset_Offset - 3) = chC;
	ldi R24,67
	sts _presets+7-3,R24
	.dbline 3166
; 	   	  *(presets + Preset_Offset - 2) = chh;
	ldi R24,104
	sts _presets+7-2,R24
	.dbline 3167
; 	   	  *(presets + Preset_Offset - 1) = NO8;
	ldi R24,56
	sts _presets+7-1,R24
	.dbline 3168
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3170
; 	   	  
; 		  *(InputSources + Audio_Offset + 5) = chC;
	ldi R24,67
	sts _InputSources+5,R24
	.dbline 3171
; 	   	  *(InputSources + Audio_Offset + 6) = chh;
	ldi R24,104
	sts _InputSources+6,R24
	.dbline 3172
; 	   	  *(InputSources + Audio_Offset + 7) = NO8;
	ldi R24,56
	sts _InputSources+7,R24
	.dbline 3173
; 	   	  }
L1125:
	.dbline 3174
; 	   if (preset_selector == LEFT_AND_RIGHT){
	lds R24,_preset_selector
	cpi R24,2
	brne L1139
	.dbline 3174
	.dbline 3175
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3176
; 	   	  *(presets + Preset_Offset - 3) = NO7;
	ldi R24,55
	sts _presets+7-3,R24
	.dbline 3177
; 	   	  *(presets + Preset_Offset - 2) = F_SLASH;
	ldi R24,47
	sts _presets+7-2,R24
	.dbline 3178
; 	   	  *(presets + Preset_Offset - 1) = NO8;
	ldi R24,56
	sts _presets+7-1,R24
	.dbline 3179
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3181
; 	   	  
; 		  *(InputSources + Audio_Offset + 5) = NO7;
	ldi R24,55
	sts _InputSources+5,R24
	.dbline 3182
; 	   	  *(InputSources + Audio_Offset + 6) = F_SLASH;
	ldi R24,47
	sts _InputSources+6,R24
	.dbline 3183
; 	   	  *(InputSources + Audio_Offset + 7) = NO8;
	ldi R24,56
	sts _InputSources+7,R24
	.dbline 3184
; 	   	  }
L1139:
	.dbline 3185
; 		if (preset_selector == LEFT_PLUS_RIGHT){
	lds R24,_preset_selector
	cpi R24,3
	brne L1153
	.dbline 3185
	.dbline 3186
; 	   	  *(presets + Preset_Offset - 4) = SPACE;
	ldi R24,32
	sts _presets+7-4,R24
	.dbline 3187
; 	   	  *(presets + Preset_Offset - 3) = NO7;
	ldi R24,55
	sts _presets+7-3,R24
	.dbline 3188
; 	   	  *(presets + Preset_Offset - 2) = PLUS;
	ldi R24,43
	sts _presets+7-2,R24
	.dbline 3189
; 	   	  *(presets + Preset_Offset - 1) = NO8;
	ldi R24,56
	sts _presets+7-1,R24
	.dbline 3190
; 	   	  *(presets + Preset_Offset - 0) = SPACE;
	ldi R24,32
	sts _presets+7,R24
	.dbline 3192
; 	   	  
; 		  *(InputSources + Audio_Offset + 5) = NO7;
	ldi R24,55
	sts _InputSources+5,R24
	.dbline 3193
; 	   	  *(InputSources + Audio_Offset + 6) = PLUS;
	ldi R24,43
	sts _InputSources+6,R24
	.dbline 3194
; 	   	  *(InputSources + Audio_Offset + 7) = NO8;
	ldi R24,56
	sts _InputSources+7,R24
	.dbline 3195
; 	   	  }
L1153:
	.dbline 3196
; 	}
L1085:
L1004:
L922:
L840:
L763:
	.dbline -2
L729:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e MODE5_INPUT_SOURCES _MODE5_INPUT_SOURCES fV
	.even
_MODE5_INPUT_SOURCES::
	.dbline -1
	.dbline 3201
; }
; 
; /************************************************************/
; void MODE5_INPUT_SOURCES(void)
; {
	.dbline 3203
	lds R24,_source
	cpi R24,11
	breq L1171
	cpi R24,16
	breq L1171
	cpi R24,21
	brne L1168
L1171:
	.dbline 3203
; // if (source == SET1_AES75){
;   if ((source == SET1_AES75) || (source == SET2_AES75) || (source == SET3_AES75)){
	.dbline 3204
;  	*(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 3205
; 	*(InputSources + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _InputSources+1,R24
	.dbline 3206
; 	*(InputSources + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _InputSources+2,R24
	.dbline 3207
;  	if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1174
	.dbline 3208
; 	   *(InputSources + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _InputSources+3,R24
L1174:
	.dbline 3209
; 	if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1177
	.dbline 3210
; 	   *(InputSources + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _InputSources+3,R24
L1177:
	.dbline 3211
; 	if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1180
	.dbline 3212
; 	   *(InputSources + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _InputSources+3,R24
L1180:
	.dbline 3214
; 	
; 	*(InputSources + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _InputSources+4,R24
	.dbline 3215
; 	*(InputSources + Audio_Offset + 5) = NO7;
	ldi R24,55
	sts _InputSources+5,R24
	.dbline 3216
; 	*(InputSources + Audio_Offset + 6) = NO5;
	ldi R24,53
	sts _InputSources+6,R24
	.dbline 3217
;  	*(InputSources + Audio_Offset + 7) = OMEGA;
	ldi R24,18
	sts _InputSources+7,R24
	.dbline 3218
; 	}
	xjmp L1169
L1168:
	.dbline 3232
	lds R24,_source
	cpi R24,12
	breq L1190
	cpi R24,17
	breq L1190
	cpi R24,22
	brne L1187
L1190:
	.dbline 3232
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
	.dbline 3233
;  	*(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 3234
; 	*(InputSources + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _InputSources+1,R24
	.dbline 3235
; 	*(InputSources + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _InputSources+2,R24
	.dbline 3236
; 	if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1193
	.dbline 3237
; 	   *(InputSources + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _InputSources+3,R24
L1193:
	.dbline 3238
; 	if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1196
	.dbline 3239
; 	   *(InputSources + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _InputSources+3,R24
L1196:
	.dbline 3240
; 	if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1199
	.dbline 3241
; 	   *(InputSources + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _InputSources+3,R24
L1199:
	.dbline 3243
; 	
; 	*(InputSources + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _InputSources+4,R24
	.dbline 3244
; 	*(InputSources + Audio_Offset + 5) = NO1;
	ldi R24,49
	sts _InputSources+5,R24
	.dbline 3245
; 	*(InputSources + Audio_Offset + 6) = NO1;
	sts _InputSources+6,R24
	.dbline 3246
; 	*(InputSources + Audio_Offset + 7) = NO0;
	ldi R24,48
	sts _InputSources+7,R24
	.dbline 3247
; 	}
	xjmp L1188
L1187:
	.dbline 3262
	lds R24,_source
	cpi R24,10
	breq L1209
	cpi R24,15
	breq L1209
	cpi R24,20
	brne L1206
L1209:
	.dbline 3262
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
	.dbline 3263
;  	*(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 3264
; 	*(InputSources + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _InputSources+1,R24
	.dbline 3265
; 	*(InputSources + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _InputSources+2,R24
	.dbline 3266
;  	if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1212
	.dbline 3267
; 	   *(InputSources + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _InputSources+3,R24
L1212:
	.dbline 3268
; 	if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1215
	.dbline 3269
; 	   *(InputSources + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _InputSources+3,R24
L1215:
	.dbline 3270
; 	if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1218
	.dbline 3271
; 	   *(InputSources + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _InputSources+3,R24
L1218:
	.dbline 3273
; 	
; 	*(InputSources + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _InputSources+4,R24
	.dbline 3274
; 	*(InputSources + Audio_Offset + 5) = chA;
	ldi R24,65
	sts _InputSources+5,R24
	.dbline 3275
; 	*(InputSources + Audio_Offset + 6) = chL;
	ldi R24,76
	sts _InputSources+6,R24
	.dbline 3276
;  	*(InputSources + Audio_Offset + 7) = chG;
	ldi R24,71
	sts _InputSources+7,R24
	.dbline 3277
; 	}
	xjmp L1207
L1206:
	.dbline 3292
	lds R24,_source
	cpi R24,13
	breq L1228
	cpi R24,18
	breq L1228
	cpi R24,23
	breq X53
	xjmp L1225
X53:
L1228:
	.dbline 3292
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
	.dbline 3293
;  	if (HD_SD == SD){
	lds R24,_HD_SD
	cpi R24,1
	brne L1229
	.dbline 3293
	.dbline 3294
; 	   	  *(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 3295
; 		  *(InputSources + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _InputSources+1,R24
	.dbline 3296
; 	   	  *(InputSources + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _InputSources+2,R24
	.dbline 3297
;  	   	  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1233
	.dbline 3298
; 	   	  	 *(InputSources + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _InputSources+3,R24
L1233:
	.dbline 3299
; 		  if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1236
	.dbline 3300
; 	   	  	 *(InputSources + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _InputSources+3,R24
L1236:
	.dbline 3301
; 		  if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1239
	.dbline 3302
; 	   	  	 *(InputSources + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _InputSources+3,R24
L1239:
	.dbline 3304
; 		  
; 		  *(InputSources + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _InputSources+4,R24
	.dbline 3305
; 		  *(InputSources + Audio_Offset + 5) = chS;
	ldi R24,83
	sts _InputSources+5,R24
	.dbline 3306
; 	   	  *(InputSources + Audio_Offset + 6) = NO1;
	ldi R24,49
	sts _InputSources+6,R24
	.dbline 3307
;  	   	  *(InputSources + Audio_Offset + 7) = NO2;
	ldi R24,50
	sts _InputSources+7,R24
	.dbline 3308
; 	   	  }
	xjmp L1226
L1229:
	.dbline 3309
; 	else if (HD_SD == HD){
	lds R2,_HD_SD
	tst R2
	breq X54
	xjmp L1226
X54:
	.dbline 3309
	.dbline 3310
; 	      *(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 3311
; 		  *(InputSources + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _InputSources+1,R24
	.dbline 3312
; 	   	  *(InputSources + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _InputSources+2,R24
	.dbline 3313
;  	   	  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1250
	.dbline 3314
; 	   	  	 *(InputSources + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _InputSources+3,R24
L1250:
	.dbline 3315
; 		  if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1253
	.dbline 3316
; 	   	  	 *(InputSources + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _InputSources+3,R24
L1253:
	.dbline 3317
; 		  if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1256
	.dbline 3318
; 	   	  	 *(InputSources + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _InputSources+3,R24
L1256:
	.dbline 3320
; 	   	  
; 		  *(InputSources + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _InputSources+4,R24
	.dbline 3321
; 		  *(InputSources + Audio_Offset + 5) = chH;
	ldi R24,72
	sts _InputSources+5,R24
	.dbline 3322
; 	   	  *(InputSources + Audio_Offset + 6) = NO1;
	ldi R24,49
	sts _InputSources+6,R24
	.dbline 3323
;  	   	  *(InputSources + Audio_Offset + 7) = NO2;
	ldi R24,50
	sts _InputSources+7,R24
	.dbline 3324
; 	   	  }
	.dbline 3325
; 	}
	xjmp L1226
L1225:
	.dbline 3368
	lds R24,_source
	cpi R24,14
	breq L1266
	cpi R24,19
	breq L1266
	cpi R24,24
	breq X55
	xjmp L1263
X55:
L1266:
	.dbline 3368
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
	.dbline 3369
;  	if (HD_SD == SD){
	lds R24,_HD_SD
	cpi R24,1
	brne L1267
	.dbline 3369
	.dbline 3370
; 	   	  *(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 3371
; 		  *(InputSources + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _InputSources+1,R24
	.dbline 3372
; 	   	  *(InputSources + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _InputSources+2,R24
	.dbline 3373
;  	   	  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1271
	.dbline 3374
; 	   	  	 *(InputSources + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _InputSources+3,R24
L1271:
	.dbline 3375
; 		  if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1274
	.dbline 3376
; 	   	  	 *(InputSources + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _InputSources+3,R24
L1274:
	.dbline 3377
; 		  if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1277
	.dbline 3378
; 	   	  	 *(InputSources + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _InputSources+3,R24
L1277:
	.dbline 3380
; 		  
; 		  *(InputSources + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _InputSources+4,R24
	.dbline 3381
; 		  *(InputSources + Audio_Offset + 5) = chS;
	ldi R24,83
	sts _InputSources+5,R24
	.dbline 3382
; 	   	  *(InputSources + Audio_Offset + 6) = NO3;
	ldi R24,51
	sts _InputSources+6,R24
	.dbline 3383
;  	   	  *(InputSources + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _InputSources+7,R24
	.dbline 3384
; 	   	  }
	xjmp L1268
L1267:
	.dbline 3385
; 	else if (HD_SD == HD){
	lds R2,_HD_SD
	tst R2
	brne L1284
	.dbline 3385
	.dbline 3386
; 	      *(InputSources + Audio_Offset + 0) = chS;
	ldi R24,83
	sts _InputSources,R24
	.dbline 3387
; 		  *(InputSources + Audio_Offset + 1) = chE;
	ldi R24,69
	sts _InputSources+1,R24
	.dbline 3388
; 	   	  *(InputSources + Audio_Offset + 2) = chT;
	ldi R24,84
	sts _InputSources+2,R24
	.dbline 3389
;  	   	  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1288
	.dbline 3390
; 	   	  	 *(InputSources + Audio_Offset + 3) = NO1;
	ldi R24,49
	sts _InputSources+3,R24
L1288:
	.dbline 3391
; 		  if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1291
	.dbline 3392
; 	   	  	 *(InputSources + Audio_Offset + 3) = NO2;
	ldi R24,50
	sts _InputSources+3,R24
L1291:
	.dbline 3393
; 		  if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1294
	.dbline 3394
; 	   	  	 *(InputSources + Audio_Offset + 3) = NO3;
	ldi R24,51
	sts _InputSources+3,R24
L1294:
	.dbline 3396
; 		  
; 		  *(InputSources + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _InputSources+4,R24
	.dbline 3397
; 		  *(InputSources + Audio_Offset + 5) = chH;
	ldi R24,72
	sts _InputSources+5,R24
	.dbline 3398
; 	   	  *(InputSources + Audio_Offset + 6) = NO3;
	ldi R24,51
	sts _InputSources+6,R24
	.dbline 3399
;  	   	  *(InputSources + Audio_Offset + 7) = NO4;
	ldi R24,52
	sts _InputSources+7,R24
	.dbline 3400
; 	   	  }
L1284:
L1268:
	.dbline 3401
; 	}
L1263:
L1226:
L1207:
L1188:
L1169:
	.dbline -2
L1167:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e MODE5_AUDIO_SOURCE _MODE5_AUDIO_SOURCE fV
;           temp -> R20
;  audio_source2 -> R22
	.even
_MODE5_AUDIO_SOURCE::
	xcall push_gset2
	mov R22,R16
	.dbline -1
	.dbline 3446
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
	.dbline 3470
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
	.dbline 3475
	cpi R22,10
	breq L1305
	cpi R22,15
	breq L1305
	cpi R22,20
	breq X56
	xjmp L1302
X56:
L1305:
	.dbline 3475
; 		//input = MODE5_SOURCE_CHANGE(mode5_input_source); // the input source has changed use analog information
; 			  
; 		
; 		//case ANALOG:
; 		if ((audio_source2 == SET1_ANALOG) || (audio_source2 == SET2_ANALOG) || (audio_source2 == SET3_ANALOG)){
	.dbline 3476
; 		  	 if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1306
	.dbline 3477
; 				 	*(line2 + Audio_Offset + 0) = NO1;
	ldi R24,49
	sts _line2,R24
	xjmp L1307
L1306:
	.dbline 3478
; 			 else if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1308
	.dbline 3479
; 				 	*(line2 + Audio_Offset + 0) = NO2;
	ldi R24,50
	sts _line2,R24
	xjmp L1309
L1308:
	.dbline 3480
; 			 else if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1310
	.dbline 3481
; 				 	*(line2 + Audio_Offset + 0) = NO3;
	ldi R24,51
	sts _line2,R24
L1310:
L1309:
L1307:
	.dbline 3483
; 			 
; 			 *(line2 + Audio_Offset + 1) = SPACE;
	ldi R24,32
	sts _line2+1,R24
	.dbline 3484
; 			 *(line2 + Audio_Offset + 2) = chA;
	ldi R24,65
	sts _line2+2,R24
	.dbline 3485
; 		  	 *(line2 + Audio_Offset + 3) = chn;
	ldi R24,110
	sts _line2+3,R24
	.dbline 3486
; 		  	 *(line2 + Audio_Offset + 4) = cha;
	ldi R24,97
	sts _line2+4,R24
	.dbline 3487
; 		  	 *(line2 + Audio_Offset + 5) = chl;
	ldi R24,108
	sts _line2+5,R24
	.dbline 3488
; 		  	 *(line2 + Audio_Offset + 6) = cho;
	ldi R24,111
	sts _line2+6,R24
	.dbline 3489
; 		  	 *(line2 + Audio_Offset + 7) = chg;
	ldi R24,103
	sts _line2+7,R24
	.dbline 3495
; 		  	 //*(line2 + Audio_Offset + 7) = SPACE;
; 		  	  
; //			  if ((mode != MODE3) && (mode != MODE4))
; //			  	 input = preset_tally | SOURCE_CHANGE(analog_input_source); // the input source has changed use aes75 information
; 			  
; 			  temp = input;
	lds R20,_input
	.dbline 3496
; 			  temp &= ~0xA9;
	andi R20,86
	.dbline 3498
; 			  
; 			  if (temp == 0x02)
	cpi R20,2
	brne L1319
	.dbline 3499
; 			  	input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	xjmp L1303
L1319:
	.dbline 3500
; 			  else if (temp == 0x04)
	cpi R20,4
	brne L1321
	.dbline 3501
; 			   	input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	xjmp L1303
L1321:
	.dbline 3502
; 			  else if (temp == 0x10)
	cpi R20,16
	brne L1323
	.dbline 3503
; 			   	input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	xjmp L1303
L1323:
	.dbline 3504
; 			  else if (temp == 0x40)
	cpi R20,64
	breq X57
	xjmp L1303
X57:
	.dbline 3505
; 			   	input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 3506
; 			  }
	xjmp L1303
L1302:
	.dbline 3510
	cpi R22,11
	breq L1330
	cpi R22,16
	breq L1330
	cpi R22,21
	breq X58
	xjmp L1327
X58:
L1330:
	.dbline 3510
; 			  //break;
; 					  
; 		//case AES75:
; 		else if ((audio_source2 == SET1_AES75) || (audio_source2 == SET2_AES75) || (audio_source2 == SET3_AES75)){
	.dbline 3511
; 			  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1331
	.dbline 3512
; 				 	*(line2 + Audio_Offset + 0) = NO1;
	ldi R24,49
	sts _line2,R24
	xjmp L1332
L1331:
	.dbline 3513
; 			  else if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1333
	.dbline 3514
; 				 	*(line2 + Audio_Offset + 0) = NO2;
	ldi R24,50
	sts _line2,R24
	xjmp L1334
L1333:
	.dbline 3515
; 			  else if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1335
	.dbline 3516
; 				 	*(line2 + Audio_Offset + 0) = NO3;
	ldi R24,51
	sts _line2,R24
L1335:
L1334:
L1332:
	.dbline 3518
; 			  	 
; 			  *(line2 + Audio_Offset + 1) = NO7;
	ldi R24,55
	sts _line2+1,R24
	.dbline 3519
; 			  *(line2 + Audio_Offset + 2) = NO5;
	ldi R24,53
	sts _line2+2,R24
	.dbline 3520
; 			  *(line2 + Audio_Offset + 3) = OMEGA;
	ldi R24,18
	sts _line2+3,R24
	.dbline 3524
; 			  //*(line2 + Audio_Offset + 3) = SPACE;
; 			  
; 			  //if (mode == MODE2){
; 			  if (mode5_setup == SET1){
	lds R24,_mode5_setup
	cpi R24,1
	brne L1340
	.dbline 3524
	.dbline 3525
; 			  	 *(line2 + Audio_Offset + 4) = chL;
	ldi R24,76
	sts _line2+4,R24
	.dbline 3526
; 			  	 *(line2 + Audio_Offset + 5) = F_SLASH;
	ldi R24,47
	sts _line2+5,R24
	.dbline 3527
; 			  	 *(line2 + Audio_Offset + 6) = chR;
	ldi R24,82
	sts _line2+6,R24
	.dbline 3528
; 			  	 *(line2 + Audio_Offset + 7) = SPACE;
	ldi R24,32
	sts _line2+7,R24
	.dbline 3529
; 			  	 }
	xjmp L1341
L1340:
	.dbline 3538
; 			  
; 			  //else if ((mode == MODE4) && (input_number != NO4)){
; 			  //	 *(line2 + Audio_Offset + 4) = NO1;
; 			  //	 *(line2 + Audio_Offset + 5) = F_SLASH;
; 			  //	 *(line2 + Audio_Offset + 6) = NO2;
; 			  //	 *(line2 + Audio_Offset + 7) = SPACE;
; 			  //	 }
; 			  
; 			  else{
	.dbline 3539
; 			  	 *(line2 + Audio_Offset + 4) = chL;
	ldi R24,76
	sts _line2+4,R24
	.dbline 3540
; 			  	 *(line2 + Audio_Offset + 5) = cho;
	ldi R24,111
	sts _line2+5,R24
	.dbline 3541
; 			  	 *(line2 + Audio_Offset + 6) = chR;
	ldi R24,82
	sts _line2+6,R24
	.dbline 3542
; 			  	 *(line2 + Audio_Offset + 7) = cho;
	ldi R24,111
	sts _line2+7,R24
	.dbline 3543
; 				 }
L1341:
	.dbline 3548
; 			  
; //			  if ((mode != MODE3) && (mode != MODE4))
; //			  	 input = preset_tally | SOURCE_CHANGE(aes75_input_source); // the input source has changed use aes75 information
; 			  
; 			  temp = input;
	lds R20,_input
	.dbline 3549
; 			  temp &= ~0xA9;
	andi R20,86
	.dbline 3551
; 			  
; 			  if (temp == 0x02)
	cpi R20,2
	brne L1350
	.dbline 3552
; 			  	 input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	xjmp L1328
L1350:
	.dbline 3553
; 			  else if (temp == 0x04)
	cpi R20,4
	brne L1352
	.dbline 3554
; 			  	 input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	xjmp L1328
L1352:
	.dbline 3555
; 			  else if (temp == 0x10)
	cpi R20,16
	brne L1354
	.dbline 3556
; 			  	 input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	xjmp L1328
L1354:
	.dbline 3557
; 			  else if (temp == 0x40)
	cpi R20,64
	breq X59
	xjmp L1328
X59:
	.dbline 3558
; 			  	 input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 3561
; 			  
; 			  //break;
; 			  }
	xjmp L1328
L1327:
	.dbline 3564
	cpi R22,12
	breq L1361
	cpi R22,17
	breq L1361
	cpi R22,22
	breq X60
	xjmp L1358
X60:
L1361:
	.dbline 3564
; 			  
; 		//case AES110:
; 		else if ((audio_source2 == SET1_AES110) || (audio_source2 == SET2_AES110) || (audio_source2 == SET3_AES110)){
	.dbline 3565
; 		 	  if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1362
	.dbline 3566
; 				 	*(line2 + Audio_Offset + 0) = NO1;
	ldi R24,49
	sts _line2,R24
	xjmp L1363
L1362:
	.dbline 3567
; 			  	 else if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1364
	.dbline 3568
; 				 	*(line2 + Audio_Offset + 0) = NO2;
	ldi R24,50
	sts _line2,R24
	xjmp L1365
L1364:
	.dbline 3569
; 			  	 else if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1366
	.dbline 3570
; 				 	*(line2 + Audio_Offset + 0) = NO3;
	ldi R24,51
	sts _line2,R24
L1366:
L1365:
L1363:
	.dbline 3572
; 			  
; 			  *(line2 + Audio_Offset + 1) = NO1;
	ldi R24,49
	sts _line2+1,R24
	.dbline 3573
; 			  *(line2 + Audio_Offset + 2) = NO1;
	sts _line2+2,R24
	.dbline 3574
; 			  *(line2 + Audio_Offset + 3) = NO0;
	ldi R24,48
	sts _line2+3,R24
	.dbline 3578
; 			  //*(line2 + Audio_Offset + 3) = OMEGA;
; 			  
; 			  //if (mode == MODE2){
; 			  if (mode5_setup == SET1){
	lds R24,_mode5_setup
	cpi R24,1
	brne L1371
	.dbline 3578
	.dbline 3579
; 			  	 *(line2 + Audio_Offset + 4) = SPACE;
	ldi R24,32
	sts _line2+4,R24
	.dbline 3580
; 			  	 *(line2 + Audio_Offset + 5) = chL;
	ldi R24,76
	sts _line2+5,R24
	.dbline 3581
; 			  	 *(line2 + Audio_Offset + 6) = F_SLASH;
	ldi R24,47
	sts _line2+6,R24
	.dbline 3582
; 			  	 *(line2 + Audio_Offset + 7) = chR;
	ldi R24,82
	sts _line2+7,R24
	.dbline 3583
; 			  	 }
	xjmp L1372
L1371:
	.dbline 3592
; 			  
; 			  //else if ((mode == MODE4) && (input_number != NO4)){
; 			  //	 *(line2 + Audio_Offset + 4) = NO1;
; 			  //	 *(line2 + Audio_Offset + 5) = F_SLASH;
; 			  //	 *(line2 + Audio_Offset + 6) = NO2;
; 			  //	 *(line2 + Audio_Offset + 7) = SPACE;
; 			  //	 }
; 				 
; 			  else{
	.dbline 3593
; 			  	 *(line2 + Audio_Offset + 4) = chL;
	ldi R24,76
	sts _line2+4,R24
	.dbline 3594
; 			  	 *(line2 + Audio_Offset + 5) = cho;
	ldi R24,111
	sts _line2+5,R24
	.dbline 3595
; 			  	 *(line2 + Audio_Offset + 6) = chR;
	ldi R24,82
	sts _line2+6,R24
	.dbline 3596
; 			  	 *(line2 + Audio_Offset + 7) = cho;
	ldi R24,111
	sts _line2+7,R24
	.dbline 3597
; 				 }
L1372:
	.dbline 3602
; 			  
; //			  if ((mode != MODE3) && (mode != MODE4))
; //			  	 input = preset_tally | SOURCE_CHANGE(aes110_input_source); // the input source has changed use aes110 information
; 			  
; 			  temp = input;
	lds R20,_input
	.dbline 3603
; 			  temp &= ~0xA9;
	andi R20,86
	.dbline 3605
; 			  
; 			  if (temp == 0x02)
	cpi R20,2
	brne L1381
	.dbline 3606
; 			  	 input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	xjmp L1359
L1381:
	.dbline 3607
; 			  else if (temp == 0x04)
	cpi R20,4
	brne L1383
	.dbline 3608
; 			  	 input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	xjmp L1359
L1383:
	.dbline 3609
; 			  else if (temp == 0x10)
	cpi R20,16
	brne L1385
	.dbline 3610
; 			  	 input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	xjmp L1359
L1385:
	.dbline 3611
; 			  else if (temp == 0x40)
	cpi R20,64
	breq X61
	xjmp L1359
X61:
	.dbline 3612
; 			  	 input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 3615
; 			  
; 			  //break;
; 			  }
	xjmp L1359
L1358:
	.dbline 3618
	cpi R22,13
	breq L1392
	cpi R22,18
	breq L1392
	cpi R22,23
	breq X62
	xjmp L1389
X62:
L1392:
	.dbline 3618
; 		
; 		//case SDI12:
; 		else if ((audio_source2 == SET1_SDI12) || (audio_source2 == SET2_SDI12) || (audio_source2 == SET3_SDI12)){
	.dbline 3619
; 			  if (HD_SD == SD){
	lds R24,_HD_SD
	cpi R24,1
	brne L1393
	.dbline 3619
	.dbline 3620
; 			  	 if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1395
	.dbline 3621
; 				 	*(line2 + Audio_Offset + 0) = NO1;
	ldi R24,49
	sts _line2,R24
	xjmp L1396
L1395:
	.dbline 3622
; 			  	 else if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1397
	.dbline 3623
; 				 	*(line2 + Audio_Offset + 0) = NO2;
	ldi R24,50
	sts _line2,R24
	xjmp L1398
L1397:
	.dbline 3624
; 			  	 else if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1399
	.dbline 3625
; 				 	*(line2 + Audio_Offset + 0) = NO3;
	ldi R24,51
	sts _line2,R24
L1399:
L1398:
L1396:
	.dbline 3627
; 			  	 
; 				 *(line2 + Audio_Offset + 1) = chS;
	ldi R24,83
	sts _line2+1,R24
	.dbline 3628
; 			  	 *(line2 + Audio_Offset + 2) = chD;
	ldi R24,68
	sts _line2+2,R24
	.dbline 3629
; 			  	 *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 3630
; 			  	 *(line2 + Audio_Offset + 4) = NO1;
	ldi R24,49
	sts _line2+4,R24
	.dbline 3631
; 			  	 *(line2 + Audio_Offset + 5) = F_SLASH;
	ldi R24,47
	sts _line2+5,R24
	.dbline 3632
; 			  	 *(line2 + Audio_Offset + 6) = NO2;
	ldi R24,50
	sts _line2+6,R24
	.dbline 3633
; 			  	 *(line2 + Audio_Offset + 7) = SPACE;
	ldi R24,32
	sts _line2+7,R24
	.dbline 3635
; 			  	 //*(line2 + Audio_Offset + 7) = SPACE;
; 				 }
	xjmp L1394
L1393:
	.dbline 3636
; 			  else if (HD_SD == HD){
	lds R2,_HD_SD
	tst R2
	brne L1408
	.dbline 3636
	.dbline 3637
; 			     if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1410
	.dbline 3638
; 				 	*(line2 + Audio_Offset + 0) = NO1;
	ldi R24,49
	sts _line2,R24
	xjmp L1411
L1410:
	.dbline 3639
; 			  	 else if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1412
	.dbline 3640
; 				 	*(line2 + Audio_Offset + 0) = NO2;
	ldi R24,50
	sts _line2,R24
	xjmp L1413
L1412:
	.dbline 3641
; 			  	 else if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1414
	.dbline 3642
; 				 	*(line2 + Audio_Offset + 0) = NO3;
	ldi R24,51
	sts _line2,R24
L1414:
L1413:
L1411:
	.dbline 3644
; 			  	 
; 				 *(line2 + Audio_Offset + 1) = chH;
	ldi R24,72
	sts _line2+1,R24
	.dbline 3645
; 			  	 *(line2 + Audio_Offset + 2) = chD;
	ldi R24,68
	sts _line2+2,R24
	.dbline 3646
; 			  	 *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 3647
; 			  	 *(line2 + Audio_Offset + 4) = NO1;
	ldi R24,49
	sts _line2+4,R24
	.dbline 3648
; 			  	 *(line2 + Audio_Offset + 5) = F_SLASH;
	ldi R24,47
	sts _line2+5,R24
	.dbline 3649
; 			  	 *(line2 + Audio_Offset + 6) = NO2;
	ldi R24,50
	sts _line2+6,R24
	.dbline 3650
; 			  	 *(line2 + Audio_Offset + 7) = SPACE;
	ldi R24,32
	sts _line2+7,R24
	.dbline 3652
; 			  	 //*(line2 + Audio_Offset + 7) = SPACE;
; 				 }
L1408:
L1394:
	.dbline 3660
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
	.dbline 3667
; 				 //if (input_number == NO3)
; 				 //	s_input_number = NO1;
; 				 //if (input_number == NO4)
; 				 //	s_input_number = NO2;
; 				//}
; 				
; 			  temp = input;
	lds R20,_input
	.dbline 3668
; 			  temp &= ~0xA9;
	andi R20,86
	.dbline 3670
; 			  
; 			  if (temp == 0x02)
	cpi R20,2
	brne L1423
	.dbline 3671
; 			   	input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	xjmp L1390
L1423:
	.dbline 3672
; 			  else if (temp == 0x04)
	cpi R20,4
	brne L1425
	.dbline 3673
; 			   	input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	xjmp L1390
L1425:
	.dbline 3674
; 			  else if (temp == 0x10)
	cpi R20,16
	brne L1427
	.dbline 3675
; 			    input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	xjmp L1390
L1427:
	.dbline 3676
; 			  else if (temp == 0x40)
	cpi R20,64
	breq X63
	xjmp L1390
X63:
	.dbline 3677
; 			    input_number = NO4;
	ldi R24,52
	sts _input_number,R24
	.dbline 3680
; 			      
; 			  //break;
; 			  }
	xjmp L1390
L1389:
	.dbline 3683
	cpi R22,14
	breq L1434
	cpi R22,19
	breq L1434
	cpi R22,24
	breq X64
	xjmp L1431
X64:
L1434:
	.dbline 3683
; 			  
; 		//default:	//SDI34
; 		else if ((audio_source2 == SET1_SDI34) || (audio_source2 == SET2_SDI34) || (audio_source2 == SET3_SDI34)){
	.dbline 3684
; 			  if (HD_SD == SD){
	lds R24,_HD_SD
	cpi R24,1
	brne L1435
	.dbline 3684
	.dbline 3685
; 			  	 if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1437
	.dbline 3686
; 				 	*(line2 + Audio_Offset + 0) = NO1;
	ldi R24,49
	sts _line2,R24
	xjmp L1438
L1437:
	.dbline 3687
; 			  	 else if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1439
	.dbline 3688
; 				 	*(line2 + Audio_Offset + 0) = NO2;
	ldi R24,50
	sts _line2,R24
	xjmp L1440
L1439:
	.dbline 3689
; 			  	 else if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1441
	.dbline 3690
; 				 	*(line2 + Audio_Offset + 0) = NO3;
	ldi R24,51
	sts _line2,R24
L1441:
L1440:
L1438:
	.dbline 3692
; 			  	 
; 				 *(line2 + Audio_Offset + 1) = chS;
	ldi R24,83
	sts _line2+1,R24
	.dbline 3693
; 			  	 *(line2 + Audio_Offset + 2) = chD;
	ldi R24,68
	sts _line2+2,R24
	.dbline 3694
; 			  	 *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 3695
; 			  	 *(line2 + Audio_Offset + 4) = NO3;
	ldi R24,51
	sts _line2+4,R24
	.dbline 3696
; 			  	 *(line2 + Audio_Offset + 5) = F_SLASH;
	ldi R24,47
	sts _line2+5,R24
	.dbline 3697
; 			  	 *(line2 + Audio_Offset + 6) = NO4;
	ldi R24,52
	sts _line2+6,R24
	.dbline 3698
; 			  	 *(line2 + Audio_Offset + 7) = SPACE;
	ldi R24,32
	sts _line2+7,R24
	.dbline 3700
; 			  	 //*(line2 + Audio_Offset + 7) = SPACE;
; 				 }
	xjmp L1436
L1435:
	.dbline 3701
; 			  else if (HD_SD == HD){
	lds R2,_HD_SD
	tst R2
	brne L1450
	.dbline 3701
	.dbline 3702
; 			  	 if (mode5_setup == SET1)
	lds R24,_mode5_setup
	cpi R24,1
	brne L1452
	.dbline 3703
; 				 	*(line2 + Audio_Offset + 0) = NO1;
	ldi R24,49
	sts _line2,R24
	xjmp L1453
L1452:
	.dbline 3704
; 			  	 else if (mode5_setup == SET2)
	lds R24,_mode5_setup
	cpi R24,2
	brne L1454
	.dbline 3705
; 				 	*(line2 + Audio_Offset + 0) = NO2;
	ldi R24,50
	sts _line2,R24
	xjmp L1455
L1454:
	.dbline 3706
; 			  	 else if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L1456
	.dbline 3707
; 				 	*(line2 + Audio_Offset + 0) = NO3;
	ldi R24,51
	sts _line2,R24
L1456:
L1455:
L1453:
	.dbline 3709
; 			  	 
; 				 *(line2 + Audio_Offset + 1) = chH;
	ldi R24,72
	sts _line2+1,R24
	.dbline 3710
; 			  	 *(line2 + Audio_Offset + 2) = chD;
	ldi R24,68
	sts _line2+2,R24
	.dbline 3711
; 			  	 *(line2 + Audio_Offset + 3) = SPACE;
	ldi R24,32
	sts _line2+3,R24
	.dbline 3712
; 			  	 *(line2 + Audio_Offset + 4) = NO3;
	ldi R24,51
	sts _line2+4,R24
	.dbline 3713
; 			  	 *(line2 + Audio_Offset + 5) = F_SLASH;
	ldi R24,47
	sts _line2+5,R24
	.dbline 3714
; 			  	 *(line2 + Audio_Offset + 6) = NO4;
	ldi R24,52
	sts _line2+6,R24
	.dbline 3715
; 			  	 *(line2 + Audio_Offset + 7) = SPACE;
	ldi R24,32
	sts _line2+7,R24
	.dbline 3717
; 			  	 //*(line2 + Audio_Offset + 7) = SPACE;
; 				 }
L1450:
L1436:
	.dbline 3725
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
	.dbline 3732
; 			//	 if (input_number == NO3)
; 			//	 	s_input_number = NO1;
; 			//	 if (input_number == NO4)
; 			//	 	s_input_number = NO2;
; 			//	}
; 				
; 			  temp = input;
	lds R20,_input
	.dbline 3733
; 			  temp &= ~0xA9;
	andi R20,86
	.dbline 3735
; 			  
; 			  if (temp == 0x02)
	cpi R20,2
	brne L1465
	.dbline 3736
; 			  	input_number = NO1;
	ldi R24,49
	sts _input_number,R24
	xjmp L1466
L1465:
	.dbline 3737
; 			  else if (temp == 0x04)
	cpi R20,4
	brne L1467
	.dbline 3738
; 			   	input_number = NO2;
	ldi R24,50
	sts _input_number,R24
	xjmp L1468
L1467:
	.dbline 3739
; 			  else if (temp == 0x10)
	cpi R20,16
	brne L1469
	.dbline 3740
; 			   	input_number = NO3;
	ldi R24,51
	sts _input_number,R24
	xjmp L1470
L1469:
	.dbline 3741
; 			  else if (temp == 0x40)
	cpi R20,64
	brne L1471
	.dbline 3742
; 			   	input_number = NO4;
	ldi R24,52
	sts _input_number,R24
L1471:
L1470:
L1468:
L1466:
	.dbline 3744
; 			     
; 			  }
L1431:
L1390:
L1359:
L1328:
L1303:
	.dbline -2
L1301:
	xcall pop_gset2
	.dbline 0 ; func end
	ret
	.dbsym r temp 20 c
	.dbsym r audio_source2 22 c
	.dbend
	.dbfunc e SAVE_MODE5_SOURCE _SAVE_MODE5_SOURCE fc
;   input_source -> R20
;           data -> R16
	.even
_SAVE_MODE5_SOURCE::
	xcall push_gset1
	.dbline -1
	.dbline 3749
; 		//}
; }
; /**************************************************************/
; unsigned char SAVE_MODE5_SOURCE(unsigned char data)
; {
	.dbline 3752
;  unsigned char input_source;
;  
;  if ((data & 0x40) != 0)
	sbrs R16,6
	rjmp L1474
	.dbline 3753
; 	input_source = 4;	 // turn on input 4
	ldi R20,4
	xjmp L1475
L1474:
	.dbline 3754
;  else if ((data & 0x10) != 0)
	sbrs R16,4
	rjmp L1476
	.dbline 3755
; 	input_source = 3;	 // turn on input 3
	ldi R20,3
	xjmp L1477
L1476:
	.dbline 3756
;  else if ((data & 0x04) != 0)
	sbrs R16,2
	rjmp L1478
	.dbline 3757
; 	input_source = 2;	 // turn on input 2
	ldi R20,2
	xjmp L1479
L1478:
	.dbline 3758
;  else if ((data & 0x02) != 0)
	sbrs R16,1
	rjmp L1480
	.dbline 3759
; 	input_source = 1;	 // turn on input 1
	ldi R20,1
L1480:
L1479:
L1477:
L1475:
	.dbline 3761
; 	
; return input_source;
	mov R16,R20
	.dbline -2
L1473:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r input_source 20 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e MODE5_SOURCE_CHANGE _MODE5_SOURCE_CHANGE fc
;           data -> R20
;   input_source -> R16
	.even
_MODE5_SOURCE_CHANGE::
	xcall push_gset1
	.dbline -1
	.dbline 3765
; }
; /**************************************************************/
; unsigned char MODE5_SOURCE_CHANGE(unsigned char input_source)
; {
	.dbline 3768
	mov R20,R16
	clr R21
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	breq L1486
	cpi R20,2
	ldi R30,0
	cpc R21,R30
	breq L1487
	cpi R20,3
	ldi R30,0
	cpc R21,R30
	breq L1488
	xjmp L1483
X65:
	.dbline 3768
;  unsigned char data;
;  
;  	switch(input_source){
L1486:
	.dbline 3770
; 		case 1:
; 			 data = 0x02;
	ldi R20,2
	.dbline 3771
; 			 break;
	xjmp L1484
L1487:
	.dbline 3773
; 		case 2:
; 			 data = 0x04;
	ldi R20,4
	.dbline 3774
; 			 break;
	xjmp L1484
L1488:
	.dbline 3776
; 		case 3:
; 			 data = 0x10;
	ldi R20,16
	.dbline 3777
; 			 break;
	xjmp L1484
L1483:
	.dbline 3779
; 		default:
; 			 data = 0x40;
	ldi R20,64
	.dbline 3780
; 			 }
L1484:
	.dbline 3781
;  return data;
	mov R16,R20
	.dbline -2
L1482:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r data 20 c
	.dbsym r input_source 16 c
	.dbend
