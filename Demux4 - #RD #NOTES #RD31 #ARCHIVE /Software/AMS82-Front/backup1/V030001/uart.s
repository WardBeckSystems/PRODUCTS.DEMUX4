	.module uart.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\AMS82\Front\V030001\uart.c
	.dbfunc e UART0_setup _UART0_setup fV
	.even
_UART0_setup::
	.dbline -1
	.dbline 282
; #include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
; #include "AMS82.h"
; 
; #define N 	 				 9	   
; #define PUSHBUTTON_MASK 	 0xFF
; #define PRESET_MASK			 0xA9
; //#define UART_RECEIVE_BUFFER	 128
; #define UART_RECEIVE_BUFFER	 64
; #define UART_RECEIVE_BUFFER_SIZE	 UART_RECEIVE_BUFFER+1
; #define UART_TRANSMIT_BUFFER 32
; #define RX_BUFFER			 19
; #define RX_BUFFER_SIZE		 RX_BUFFER+1
; #define MODE1				 1
; #define MODE2				 2
; #define MODE3				 3
; #define MODE4				 4
; #define MODE5				 5
; #define MODE_MAX			 MODE4
; 
; #define REVISION1			 NO2
; #define REVISION2			 NO1
; #define REVISION3			 NO2
; #define REVISION4			 NO0
; 
; /* offsets used for displays */
; 
; #define Volume_Offset 		 2
; #define Volume_Number_Offset 3
; #define Dim_Offset 		 	 3
; #define Dim_Number_Offset 	 4
; #define Cal_Offset			 5
; #define Cal_Number_Offset	 6
; #define Dialnorm_Offset		 4
; #define Audio_Offset 		 0
; #define Com_Offset			 0
; #define Type_Offset		 	 0
; #define Video_Offset	 	 0
; #define Error_Offset	 	 0
; #define NoLock_Offset	 	 0
; #define Preset_Offset		 7
; #define Gain_Offset			 2
; #define Speaker_Offset		 5
; #define Mode_Offset			 6
; #define Output_Offset		 5
; #define dB_Offset			 6
; #define Off_Offset			 2
; #define VoiceOver_Offset	 7
; #define PresetLR_Offset		 0
; #define Monitor_Offset		 4
; #define Assign_Offset		 1
; 
; /* parameters for encoders and backlight and uart */
; 
; #define Volume_Max		   	     76
; #define Volume_Min 		   		 0
; #define VOLUME_START_UP			 30
; #define VOL_HUND_START			 0
; #define VOL_TENS_START			 3
; #define VOL_ONES_START			 0
; 
; #define DIM_MAX		   	     	 51
; #define DIM_MIN 		   		 21
; #define DIM_START_UP			 41
; #define DIM_HUND_START			 0
; #define DIM_TENS_START			 4
; #define DIM_ONES_START			 1
; 
; #define CAL_MAX		   	     	 51
; #define CAL_MIN 		   		 39
; #define CAL_START_UP			 41
; #define CAL_HUND_START			 0
; #define CAL_TENS_START			 4
; #define CAL_ONES_START			 1
; 
; #define AUDIO_SOURCE_MAX   		AES110
; #define AUDIO_SOURCE_MIN   		AES75
; #define REFERENCE_Max      		AES110
; #define REFERENCE_Min      		INTERNAL
; #define backlight_on	   		5
; #define backlight_off	   		5
; #define PRESET_DEBOUNCE   	  	9000
; #define PUSHBUTTON_DEBOUNCE     255
; 
; #define Communication_Counter   6000
; #define Communication_Counter1  16000
; 
; //#define Transmit_Counter	  	200
; //#define Transmit_Counter	  	100
; #define Transmit_Counter	  	25
; 
; #define Audio_Level_Offset 	 	0
; #define Audio_Level_Step   	 	2.55
; #define UP				   	    1
; #define DOWN			   	    2
; #define NO_ACTIVITY_THRESHOLD   10000
; //#define NO_ACTIVITY_THRESHOLD   5000
; #define CHANGE_COMMUNICATION_THRESHOLD   1000
; #define LARGE_INCREMENT			3
; #define CHANNELS				8
; #define GAIN_MAX_TRIM			76
; #define GAIN_MIN_TRIM			46
; #define GAIN_OFFSET				61
; #define KEY						0xAA
; #define KEY_ADDRESS				255
; #define KEY_ADDRESS_MODE		230
; #define KEY_ASSIGN_ADDRESS		200
; 
; #define SETUP_SEQUENCE_COUNTER	0x42
; 
; #define MODE_ADDRESS			KEY_ADDRESS_MODE-1
; #define OUTPUT_ADDRESS			KEY_ADDRESS_MODE-2
; #define DIM_ADDRESS				KEY_ADDRESS_MODE-3
; #define SPEAKER_ADDRESS			KEY_ADDRESS_MODE-4
; #define OUTPUT4_ADDRESS			KEY_ADDRESS_MODE-5
; #define REFERENCE_ADDRESS		KEY_ADDRESS_MODE-6
; #define CALIBRATION_ADDRESS		KEY_ADDRESS_MODE-7
; #define DIALNORM_ADDRESS		KEY_ADDRESS_MODE-8
; #define SOURCE_ADDRESS			KEY_ADDRESS_MODE-9
; #define ANALOG_ENABLED_ADDRESS	KEY_ADDRESS_MODE-10
; #define AES75_ENABLED_ADDRESS	KEY_ADDRESS_MODE-11
; #define AES110_ENABLED_ADDRESS	KEY_ADDRESS_MODE-12
; #define SDI12_ENABLED_ADDRESS	KEY_ADDRESS_MODE-13
; #define SDI34_ENABLED_ADDRESS	KEY_ADDRESS_MODE-14
; //Ali-Add Start
; #define SDI56_ENABLED_ADDRESS	KEY_ADDRESS_MODE-17
; #define SDI78_ENABLED_ADDRESS	KEY_ADDRESS_MODE-18
; //Ali-Add End
; #define INPUTS_ENABLED_ADDRESS	KEY_ADDRESS_MODE-15
; #define VOLUME_SETUP_ADDRESS	KEY_ADDRESS_MODE-16
; 
; #define ASSIGN1_ADDRESS			KEY_ASSIGN_ADDRESS-1
; #define ASSIGN2_ADDRESS			KEY_ASSIGN_ADDRESS-2
; #define ASSIGN3_ADDRESS			KEY_ASSIGN_ADDRESS-3
; #define ASSIGN4_ADDRESS			KEY_ASSIGN_ADDRESS-4
; 
; extern unsigned char data_available0;
; extern unsigned char uart_byte0_next;
; extern unsigned char display;
; extern unsigned char command3;
; extern unsigned char dialnorm_pgm;
; extern unsigned char mixlevel_pgm;
; extern unsigned int transmit_counter0;
; extern unsigned char uart_byte0;
; extern unsigned char volume_hundreds;
; extern unsigned char volume_tens;
; extern unsigned char volume_ones;
; extern unsigned char volume_hundreds1;
; extern unsigned char volume_tens1;
; extern unsigned char volume_ones1;
; extern unsigned char mute;
; extern unsigned char assign_source;
; extern unsigned char assign_input;
; extern unsigned char uart_tx_data0;
; extern unsigned char ext_volume_ones;
; extern unsigned char ext_volume_tens;
; extern unsigned char ext_volume_hundreds;
; extern unsigned char ext_volume_ones1;
; extern unsigned char ext_volume_tens1;
; extern unsigned char ext_volume_hundreds1;
; extern unsigned char dim_ones;
; extern unsigned char dim_tens;
; extern unsigned char dim_hundreds;
; extern unsigned char setup_screen_mode;
; extern unsigned char output;
; extern unsigned char reference;
; extern unsigned char speaker;
; extern unsigned char monitor_output;
; extern unsigned char cal_ones;
; extern unsigned char cal_tens;
; extern unsigned char dialnorm_settings;
; extern unsigned char output4_settings;
; extern unsigned char commandL1, commandL2, commandL3;
; extern unsigned char commandL4, commandL5, commandL6;
; extern unsigned char commandL7, commandL8;
; extern unsigned char commandR1, commandR2, commandR3;
; extern unsigned char commandR4, commandR5, commandR6;
; extern unsigned char commandR7, commandR8;
; extern unsigned char mode5_setup;
; extern unsigned char format;
; extern unsigned char prologic;
; extern unsigned char voiceover;
; extern unsigned char extended_bitstream_request;
; extern unsigned char uart_received0;
; extern unsigned char uart_new_data_sorted0;
; extern unsigned char uart_rx_index0;
; extern unsigned char uart_rx_buffer0[UART_RECEIVE_BUFFER_SIZE];
; extern unsigned int com_counter0;
; extern unsigned char uart_sort_data0;
; extern unsigned char uart_received_POUND0;
; extern unsigned char translate_index0;
; extern unsigned char rx_index_temp0;
; extern unsigned char uart_received_DOLLAR0;
; extern unsigned char format1;
; extern unsigned char configuration1;
; extern unsigned char dialnorm1;
; extern unsigned char mixlevel1;
; extern unsigned char frame_rate1;
; extern unsigned char data_rate1;
; extern unsigned char mode_select1;
; extern unsigned char extended_bitstream_request_rec;
; extern unsigned char dolbybitstream1;
; extern unsigned char dolbysurround1;
; extern unsigned char centermix1, surroundmix1;
; extern unsigned char rfovermodulation1;
; extern unsigned char roomtype1;
; extern unsigned char samplerate1;
; extern unsigned char bitdepth1;
; extern unsigned char ltrtsurround1, ltrtcenter1;
; extern unsigned char stereodownmix1;
; extern unsigned char lorocenter1;
; extern unsigned char lorosurround1;
; extern unsigned char dolbysurroundex1;
; extern unsigned char dolbyheadphone1;
; extern unsigned char adconverter1;
; extern unsigned char dynamicrange1;
; extern unsigned char compression1;
; extern unsigned char originalbitstream1;
; extern unsigned char copyright1;
; extern unsigned char dchighpass1;
; extern unsigned char bandwidthlowpass1;
; extern unsigned char lfelowpass1;
; extern unsigned char surround3dbattn1;
; extern unsigned char surround90phase1;
; extern unsigned char dialnorm;
; extern unsigned char configuration;
; extern unsigned char mixlevel;
; extern unsigned char frame_rate;
; extern unsigned char data_rate;
; extern unsigned char dolbybitstream;
; extern unsigned char dolbysurround;
; extern unsigned char centermix, surroundmix;
; extern unsigned char rfovermodulation;
; extern unsigned char begingain1;
; extern unsigned char begingain;
; extern unsigned char begingain1;
; extern unsigned char begingain;
; extern unsigned char roomtype;
; extern unsigned char samplerate;
; extern unsigned char bitdepth;
; extern unsigned char copyright;
; extern unsigned char originalbitstream;
; extern unsigned char reference_lock;
; extern unsigned char data_available1;
; extern unsigned int com_counter1, transmit_counter1;
; extern unsigned char uart_byte1;
; extern unsigned char sdi_data_out1;
; extern unsigned char sdi_check;
; extern unsigned char sdi_check_counter;
; extern unsigned char sdi_available;
; extern unsigned char uart_received1;
; extern unsigned char sdi_carrier_lock;
; extern unsigned char sdi_audio_lock;
; extern unsigned char sdi_data_out2;
; extern unsigned char rx_buffer[RX_BUFFER_SIZE];
; extern unsigned char endgain;
; extern unsigned char endgain1;
; extern char no_com0[];
; extern unsigned char communication_refresh;
; extern unsigned char communication_mode;
; extern unsigned char mode;
; extern unsigned char source;
; extern unsigned char s_input_number;
; extern unsigned char input_number;
; extern unsigned char preset_index;
; extern unsigned char command1, command2;
; extern unsigned char preset;
; extern unsigned char preset_selector;
; extern unsigned char refresh;
; extern unsigned char stereodownmix, ltrtsurround, lorosurround, ltrtcenter;
; extern unsigned char lorocenter, dynamicrange, compression;
; extern unsigned char surround90phase, adconverter, dolbyheadphone, dolbysurroundex;
; extern unsigned char dchighpass, bandwidthlowpass, lfelowpass, surround3dbattn;
; extern unsigned char information_refresh;
; extern unsigned char analog_available;
; extern unsigned char audio_source_max;
; extern unsigned char HD_SD;
; 
; extern void wait_ms(int time);
; extern void SIEMENS8_lcd_display1(char *data1);
; 
; void UART0_setup(void)
; {
	.dbline 283
;  if (communication_refresh == YES){
	lds R24,_communication_refresh
	cpi R24,1
	breq X11
	xjmp L2
X11:
X0:
	.dbline 283
	.dbline 284
;  	communication_refresh = NO;
	clr R2
	sts _communication_refresh,R2
	.dbline 285
; 	data_available0 = YES; 	 	 	// transmit data with UART when buffer is empty
	ldi R24,1
	sts _data_available0,R24
	.dbline 286
; 	if (communication_mode == VOLUME_SCREEN){
	lds R24,_communication_mode
	cpi R24,10
	brne L4
X1:
	.dbline 286
	.dbline 287
; 	   uart_byte0_next = VOLUME_COM;	   
	ldi R24,1
	sts _uart_byte0_next,R24
	.dbline 288
; 	   }	   
	xjmp L5
L4:
	.dbline 289
; 	else if (communication_mode == INFORMATION_SCREEN){
	lds R2,_communication_mode
	tst R2
	brne L6
X2:
	.dbline 289
	.dbline 290
; 	   switch (display){
	lds R16,_display
	clr R17
	cpi R16,0
	cpc R16,R17
	breq L11
X3:
	cpi R16,1
	ldi R30,0
	cpc R17,R30
	breq L12
X4:
	cpi R16,0
	ldi R30,0
	cpc R17,R30
	brlt L8
X5:
L14:
	cpi R16,11
	ldi R30,0
	cpc R17,R30
	breq L13
X6:
	xjmp L8
L11:
	.dbline 292
;          case CONFIGURATION:
;  		   uart_byte0_next = GENERAL_COM;	
	clr R2
	sts _uart_byte0_next,R2
	.dbline 293
; 		   break;
	xjmp L7
L12:
	.dbline 295
;  		 case DIALNORM:
; 		   command3 = 0x30 + dialnorm_pgm;	
	lds R24,_dialnorm_pgm
	subi R24,208    ; addi 48
	sts _command3,R24
	.dbline 296
; 		   uart_byte0_next = GENERAL_COM;	
	clr R2
	sts _uart_byte0_next,R2
	.dbline 297
; 		   break; 		
	xjmp L7
L13:
	.dbline 299
;  		 case MIXLEVEL:
;  		   command3 = 0x30 + mixlevel_pgm;	
	lds R24,_mixlevel_pgm
	subi R24,208    ; addi 48
	sts _command3,R24
	.dbline 300
; 		   uart_byte0_next = GENERAL_COM;	
	clr R2
	sts _uart_byte0_next,R2
	.dbline 301
; 		   break; 
	xjmp L7
L8:
	.dbline 303
;  		 default: 	   
;  		   uart_byte0_next = GENERAL_COM;	
	clr R2
	sts _uart_byte0_next,R2
	.dbline 304
; 		   }
	.dbline 305
; 		 }
	xjmp L7
L6:
	.dbline 306
; 	else if (communication_mode == SOURCE_SCREEN){
	lds R24,_communication_mode
	cpi R24,1
	brne L15
X7:
	.dbline 306
	.dbline 307
; 		 uart_byte0_next = GENERAL_COM;
	clr R2
	sts _uart_byte0_next,R2
	.dbline 308
;          }
	xjmp L16
L15:
	.dbline 312
; /*	else if (communication_mode == FAVOURITE_SCREEN){
; 		 uart_byte0_next = FAVOURITE_COM;
; 		 }*/
; 	else if (communication_mode == LEFT_MIX_SCREEN){
	lds R24,_communication_mode
	cpi R24,11
	brne L17
X8:
	.dbline 312
	.dbline 313
; 		 uart_byte0_next = LEFT_MIX_COM;
	ldi R24,3
	sts _uart_byte0_next,R24
	.dbline 314
; 		 }
	xjmp L18
L17:
	.dbline 315
; 	else if (communication_mode == RIGHT_MIX_SCREEN){
	lds R24,_communication_mode
	cpi R24,12
	brne L19
X9:
	.dbline 315
	.dbline 316
; 		 uart_byte0_next = RIGHT_MIX_COM;
	ldi R24,4
	sts _uart_byte0_next,R24
	.dbline 317
; 		 }
	xjmp L20
L19:
	.dbline 318
; 	else if (communication_mode == SETUP_SCREEN){
	lds R24,_communication_mode
	cpi R24,101
	brne L21
X10:
	.dbline 318
	.dbline 319
; 		 uart_byte0_next = SETUP_COM;
	ldi R24,5
	sts _uart_byte0_next,R24
	.dbline 320
; 		 }
L21:
L20:
L18:
L16:
L7:
L5:
	.dbline 321
; 	}
L2:
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART0_transmit_counter _UART0_transmit_counter fV
	.even
_UART0_transmit_counter::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 325
; }
; /***************************************************************/
; void UART0_transmit_counter(void)
; {
	.dbline 326
;  if (data_available0 == YES){
	lds R24,_data_available0
	cpi R24,1
	breq X196
	xjmp L24
X196:
X12:
	.dbline 326
	.dbline 327
;  	if (transmit_counter0 != Transmit_Counter)
	lds R24,_transmit_counter0
	lds R25,_transmit_counter0+1
	cpi R24,25
	ldi R30,0
	cpc R25,R30
	breq L26
X13:
	.dbline 328
; 	   transmit_counter0++;
	adiw R24,1
	sts _transmit_counter0+1,R25
	sts _transmit_counter0,R24
	xjmp L27
L26:
	.dbline 329
; 	else{
	.dbline 330
; 	   transmit_counter0 = 0;	   //start the transmit counter
	clr R2
	clr R3
	sts _transmit_counter0+1,R3
	sts _transmit_counter0,R2
	.dbline 332
; 	   //uart_received0 = 0;		   //reset uart received flag
; 	   switch(uart_byte0){
	lds R20,_uart_byte0
	clr R21
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	breq L31
X14:
	cpi R20,3
	ldi R30,0
	cpc R21,R30
	brne X197
	xjmp L160
X197:
X15:
	cpi R20,4
	ldi R30,0
	cpc R21,R30
	brne X198
	xjmp L189
X198:
X16:
	cpi R20,5
	ldi R30,0
	cpc R21,R30
	brne X199
	xjmp L113
X199:
X17:
	xjmp L28
L31:
	.dbline 334
; 	   	  case VOLUME_COM:		  	// F command transmission
; 			 if (mode != MODE4){
	lds R24,_mode
	cpi R24,4
	brne X200
	xjmp L32
X200:
X18:
	.dbline 334
	.dbline 335
; 			   if (uart_tx_data0 == 0){
	lds R2,_uart_tx_data0
	tst R2
	brne L34
X19:
	.dbline 335
	.dbline 336
; 			   	  volume_ones1 = volume_ones;
	lds R2,_volume_ones
	sts _volume_ones1,R2
	.dbline 337
; 	   			  volume_tens1 = volume_tens;
	lds R2,_volume_tens
	sts _volume_tens1,R2
	.dbline 338
; 	   			  volume_hundreds1 = volume_hundreds;
	lds R2,_volume_hundreds
	sts _volume_hundreds1,R2
	.dbline 339
; 	   		  	  UART0_transmit(POUND);
	ldi R16,35
	xcall _UART0_transmit
	.dbline 340
; 				  }
	xjmp L29
L34:
	.dbline 341
; 			   else if (uart_tx_data0 == 1){
	lds R24,_uart_tx_data0
	cpi R24,1
	brne L36
X20:
	.dbline 341
	.dbline 342
; 			   	  UART0_transmit(chF);
	ldi R16,70
	xcall _UART0_transmit
	.dbline 343
; 				  }
	xjmp L29
L36:
	.dbline 344
; 			   else if (uart_tx_data0 == 2){
	lds R24,_uart_tx_data0
	cpi R24,2
	brne L38
X21:
	.dbline 344
	.dbline 345
; 			   	  if (mute == YES)
	lds R24,_mute
	cpi R24,1
	brne L40
X22:
	.dbline 346
; 				  	 UART0_transmit(chF);
	ldi R16,70
	xcall _UART0_transmit
	xjmp L29
L40:
	.dbline 348
; 				  else
; 				  	  UART0_transmit(volume_hundreds1);
	lds R16,_volume_hundreds1
	xcall _UART0_transmit
	.dbline 349
; 				  }
	xjmp L29
L38:
	.dbline 350
; 			   else if (uart_tx_data0 == 3){
	lds R24,_uart_tx_data0
	cpi R24,3
	brne L42
X23:
	.dbline 350
	.dbline 351
; 			   	  if (mute == YES)
	lds R24,_mute
	cpi R24,1
	brne L44
X24:
	.dbline 352
; 				  	 UART0_transmit(chF);
	ldi R16,70
	xcall _UART0_transmit
	xjmp L29
L44:
	.dbline 354
; 				  else
; 				  	  UART0_transmit(volume_tens1);
	lds R16,_volume_tens1
	xcall _UART0_transmit
	.dbline 355
; 				  }
	xjmp L29
L42:
	.dbline 356
; 			   else if (uart_tx_data0 == 4){
	lds R24,_uart_tx_data0
	cpi R24,4
	brne L46
X25:
	.dbline 356
	.dbline 357
; 			   	  if (mute == YES)
	lds R24,_mute
	cpi R24,1
	brne L48
X26:
	.dbline 358
; 				  	 UART0_transmit(chF);
	ldi R16,70
	xcall _UART0_transmit
	xjmp L29
L48:
	.dbline 360
; 				  else
; 				  	  UART0_transmit(volume_ones1);
	lds R16,_volume_ones1
	xcall _UART0_transmit
	.dbline 361
; 				  }
	xjmp L29
L46:
	.dbline 362
; 			   else if (uart_tx_data0 == 5){
	lds R24,_uart_tx_data0
	cpi R24,5
	brne L50
X27:
	.dbline 362
	.dbline 363
; 			   	  UART0_transmit(chE);
	ldi R16,69
	xcall _UART0_transmit
	.dbline 364
; 				  }
	xjmp L29
L50:
	.dbline 365
; 			   else if (uart_tx_data0 == 6){
	lds R24,_uart_tx_data0
	cpi R24,6
	brne L52
X28:
	.dbline 365
	.dbline 366
; 			   	  if (source == ASSIGNS)
	lds R2,_source
	tst R2
	brne L54
X29:
	.dbline 367
; 				   { 		 			 	  	 		 //Ali-Add
	.dbline 368
; 				    if (assign_source > 5)				 //Ali-Add
	ldi R24,5
	lds R2,_assign_source
	cp R24,R2
	brsh L56
X30:
	.dbline 369
; 				  	 UART0_transmit(assign_source-2); 	 //Ali-Add
	mov R16,R2
	subi R16,2
	xcall _UART0_transmit
	xjmp L29
L56:
	.dbline 371
; 				    else 								 //Ali-Add
; 				  	 UART0_transmit(assign_source);
	lds R16,_assign_source
	xcall _UART0_transmit
	.dbline 372
; 				   } 							   		 //Ali-Add
	xjmp L29
L54:
	.dbline 374
; 				  else
; 				   { 		 			 	  	 		 //Ali-Add
	.dbline 375
; 				    if (source > 5)				 		 //Ali-Add
	ldi R24,5
	lds R2,_source
	cp R24,R2
	brsh L58
X31:
	.dbline 376
; 				  	 UART0_transmit(source-2); 	 		 //Ali-Add
	mov R16,R2
	subi R16,2
	xcall _UART0_transmit
	xjmp L29
L58:
	.dbline 378
; 				    else 								 //Ali-Add
; 					 UART0_transmit(source);
	lds R16,_source
	xcall _UART0_transmit
	.dbline 379
; 				   } 							   		 //Ali-Add
	.dbline 380
; 				  }
	xjmp L29
L52:
	.dbline 381
; 			   else if (uart_tx_data0 == 7){
	lds R24,_uart_tx_data0
	cpi R24,7
	breq X201
	xjmp L60
X201:
X32:
	.dbline 381
	.dbline 382
; 			   	  if (source == ASSIGNS)
	lds R2,_source
	tst R2
	brne L62
X33:
	.dbline 383
; 				  	 UART0_transmit(assign_input);
	lds R16,_assign_input
	xcall _UART0_transmit
	xjmp L29
L62:
	.dbline 385
; 				  //else if ((mode == MODE2) && (source > AES110))
; 				  else if ((mode == MODE2) && (source > ANALOG))
	lds R24,_mode
	cpi R24,2
	brne L64
X34:
	ldi R24,3
	lds R2,_source
	cp R24,R2
	brsh L64
X35:
	.dbline 386
; 				  	 UART0_transmit(s_input_number);
	lds R16,_s_input_number
	xcall _UART0_transmit
	xjmp L29
L64:
	.dbline 388
; //Ali-Rem				  else if ((mode == MODE5) && ((source == SET1_SDI12) || (source == SET1_SDI34) || (source == SET2_SDI12) || (source == SET2_SDI34) || (source == SET3_SDI12) || (source == SET3_SDI34)))
; 				  else if ((mode == MODE5) && ((source == SET1_SDI12) || (source == SET1_SDI34) || (source == SET1_SDI56) || (source == SET1_SDI78) || (source == SET2_SDI12) || (source == SET2_SDI34) || (source == SET2_SDI56) || (source == SET2_SDI78) || (source == SET3_SDI12) || (source == SET3_SDI34) || (source == SET3_SDI56) || (source == SET3_SDI78))) //Ali-Add
	lds R24,_mode
	cpi R24,5
	brne L66
X36:
	lds R2,_source
	mov R24,R2
	cpi R24,13
	breq L78
X37:
	cpi R24,14
	breq L78
X38:
	cpi R24,15
	breq L78
X39:
	cpi R24,16
	breq L78
X40:
	cpi R24,20
	breq L78
X41:
	cpi R24,21
	breq L78
X42:
	cpi R24,22
	breq L78
X43:
	cpi R24,23
	breq L78
X44:
	cpi R24,27
	breq L78
X45:
	cpi R24,28
	breq L78
X46:
	cpi R24,29
	breq L78
X47:
	cpi R24,30
	brne L66
X48:
L78:
	.dbline 389
; 				  	 UART0_transmit(s_input_number);
	lds R16,_s_input_number
	xcall _UART0_transmit
	xjmp L29
L66:
	.dbline 391
; 				  else 
; 				  	 UART0_transmit(input_number);
	lds R16,_input_number
	xcall _UART0_transmit
	.dbline 392
; 				  }
	xjmp L29
L60:
	.dbline 393
; 			   else if (uart_tx_data0 == 8){
	lds R24,_uart_tx_data0
	cpi R24,8
	brne L79
X49:
	.dbline 393
	.dbline 394
; 			   	  UART0_transmit(DOLLAR);
	ldi R16,36
	xcall _UART0_transmit
	.dbline 395
; 				  }
	xjmp L29
L79:
	.dbline 396
; 			   else{
	.dbline 397
; 			   	  uart_tx_data0 = 0;
	clr R2
	sts _uart_tx_data0,R2
	.dbline 398
; 				  uart_byte0 = uart_byte0_next;
	lds R2,_uart_byte0_next
	sts _uart_byte0,R2
	.dbline 399
; 				  }
	.dbline 400
; 				}
	xjmp L29
L32:
	.dbline 401
; 			 else{
	.dbline 402
; 			    if (uart_tx_data0 == 0){
	lds R2,_uart_tx_data0
	tst R2
	brne L81
X50:
	.dbline 402
	.dbline 403
; 			   	  volume_ones1 = volume_ones;
	lds R2,_volume_ones
	sts _volume_ones1,R2
	.dbline 404
; 	   			  volume_tens1 = volume_tens;
	lds R2,_volume_tens
	sts _volume_tens1,R2
	.dbline 405
; 	   			  volume_hundreds1 = volume_hundreds;
	lds R2,_volume_hundreds
	sts _volume_hundreds1,R2
	.dbline 407
; 	   		  	  
; 				  ext_volume_ones1 = ext_volume_ones;
	lds R2,_ext_volume_ones
	sts _ext_volume_ones1,R2
	.dbline 408
; 	   			  ext_volume_tens1 = ext_volume_tens;
	lds R2,_ext_volume_tens
	sts _ext_volume_tens1,R2
	.dbline 409
; 	   			  ext_volume_hundreds1 = ext_volume_hundreds;
	lds R2,_ext_volume_hundreds
	sts _ext_volume_hundreds1,R2
	.dbline 410
; 	   		  	  UART0_transmit(POUND);
	ldi R16,35
	xcall _UART0_transmit
	.dbline 411
; 				  }
	xjmp L29
L81:
	.dbline 412
; 			   else if (uart_tx_data0 == 1){
	lds R24,_uart_tx_data0
	cpi R24,1
	brne L83
X51:
	.dbline 412
	.dbline 413
; 			   	  UART0_transmit(chF);
	ldi R16,70
	xcall _UART0_transmit
	.dbline 414
; 				  }
	xjmp L29
L83:
	.dbline 415
; 			   else if (uart_tx_data0 == 2){
	lds R24,_uart_tx_data0
	cpi R24,2
	brne L85
X52:
	.dbline 415
	.dbline 416
; 			   	  UART0_transmit(volume_hundreds1);
	lds R16,_volume_hundreds1
	xcall _UART0_transmit
	.dbline 417
; 				  }
	xjmp L29
L85:
	.dbline 418
; 			   else if (uart_tx_data0 == 3){
	lds R24,_uart_tx_data0
	cpi R24,3
	brne L87
X53:
	.dbline 418
	.dbline 419
; 			   	  UART0_transmit(volume_tens1);
	lds R16,_volume_tens1
	xcall _UART0_transmit
	.dbline 420
; 				  }
	xjmp L29
L87:
	.dbline 421
; 			   else if (uart_tx_data0 == 4){
	lds R24,_uart_tx_data0
	cpi R24,4
	brne L89
X54:
	.dbline 421
	.dbline 422
; 			   	  UART0_transmit(volume_ones1);
	lds R16,_volume_ones1
	xcall _UART0_transmit
	.dbline 423
; 				  }
	xjmp L29
L89:
	.dbline 424
; 			   else if (uart_tx_data0 == 5){
	lds R24,_uart_tx_data0
	cpi R24,5
	brne L91
X55:
	.dbline 424
	.dbline 425
; 			   	  UART0_transmit(ext_volume_hundreds1);
	lds R16,_ext_volume_hundreds1
	xcall _UART0_transmit
	.dbline 426
; 				  }
	xjmp L29
L91:
	.dbline 427
; 			   else if (uart_tx_data0 == 6){
	lds R24,_uart_tx_data0
	cpi R24,6
	brne L93
X56:
	.dbline 427
	.dbline 428
; 			   	  UART0_transmit(ext_volume_tens1);
	lds R16,_ext_volume_tens1
	xcall _UART0_transmit
	.dbline 429
; 				  }
	xjmp L29
L93:
	.dbline 430
; 			   else if (uart_tx_data0 == 7){
	lds R24,_uart_tx_data0
	cpi R24,7
	brne L95
X57:
	.dbline 430
	.dbline 431
; 			   	  UART0_transmit(ext_volume_ones1);
	lds R16,_ext_volume_ones1
	xcall _UART0_transmit
	.dbline 432
; 				  }
	xjmp L29
L95:
	.dbline 433
; 			   else if (uart_tx_data0 == 8){
	lds R24,_uart_tx_data0
	cpi R24,8
	brne L97
X58:
	.dbline 433
	.dbline 434
; 			   	  UART0_transmit(chE);
	ldi R16,69
	xcall _UART0_transmit
	.dbline 435
; 				  }
	xjmp L29
L97:
	.dbline 436
; 			   else if (uart_tx_data0 == 9){
	lds R24,_uart_tx_data0
	cpi R24,9
	brne L99
X59:
	.dbline 436
	.dbline 437
; 			   	  if (source == ASSIGNS)
	lds R2,_source
	tst R2
	brne L101
X60:
	.dbline 438
; 				   { 		 			 	  	 		 //Ali-Add
	.dbline 439
; 				    if (assign_source > 5)				 //Ali-Add
	ldi R24,5
	lds R2,_assign_source
	cp R24,R2
	brsh L103
X61:
	.dbline 440
; 				  	 UART0_transmit(assign_source-2); 	 //Ali-Add
	mov R16,R2
	subi R16,2
	xcall _UART0_transmit
	xjmp L29
L103:
	.dbline 442
; 				    else 								 //Ali-Add
; 				  	 UART0_transmit(assign_source);
	lds R16,_assign_source
	xcall _UART0_transmit
	.dbline 443
; 				   } 							   		 //Ali-Add
	xjmp L29
L101:
	.dbline 445
; 				  else
; 				   { 		 			 	  	 		 //Ali-Add
	.dbline 446
; 				    if (source > 5)				 		 //Ali-Add
	ldi R24,5
	lds R2,_source
	cp R24,R2
	brsh L105
X62:
	.dbline 447
; 				  	 UART0_transmit(source-2); 	 		 //Ali-Add
	mov R16,R2
	subi R16,2
	xcall _UART0_transmit
	xjmp L29
L105:
	.dbline 449
; 				    else 								 //Ali-Add
; 					 UART0_transmit(source);
	lds R16,_source
	xcall _UART0_transmit
	.dbline 450
; 				   } 							   		 //Ali-Add
	.dbline 451
; 				  }
	xjmp L29
L99:
	.dbline 452
; 			   else if (uart_tx_data0 == 10){
	lds R24,_uart_tx_data0
	cpi R24,10
	brne L107
X63:
	.dbline 452
	.dbline 453
; 			   	  if (source == ASSIGNS)
	lds R2,_source
	tst R2
	brne L109
X64:
	.dbline 454
; 				  	 UART0_transmit(assign_input);
	lds R16,_assign_input
	xcall _UART0_transmit
	xjmp L29
L109:
	.dbline 456
; 				  else 
; 				  	 UART0_transmit(input_number);
	lds R16,_input_number
	xcall _UART0_transmit
	.dbline 457
; 				  }
	xjmp L29
L107:
	.dbline 458
; 			   else if (uart_tx_data0 == 11){
	lds R24,_uart_tx_data0
	cpi R24,11
	brne L111
X65:
	.dbline 458
	.dbline 459
; 			   	  UART0_transmit(DOLLAR);
	ldi R16,36
	xcall _UART0_transmit
	.dbline 460
; 				  }
	xjmp L29
L111:
	.dbline 461
; 			   else{
	.dbline 462
; 			   	  uart_tx_data0 = 0;
	clr R2
	sts _uart_tx_data0,R2
	.dbline 463
; 				  uart_byte0 = uart_byte0_next;
	lds R2,_uart_byte0_next
	sts _uart_byte0,R2
	.dbline 464
; 				  }
	.dbline 465
; 				}   
	.dbline 466
; 			   break;
	xjmp L29
L113:
	.dbline 534
; /*		   case 2:	 		   // G command transmission
; 		  	   if (uart_tx_data0 == 0){
; 			   	  UART0_transmit(POUND);
; 				  }
; 			   else if (uart_tx_data0 == 1){
; 			   	  UART0_transmit(chG);
; 				  }
; 			   else if (uart_tx_data0 == 2){
; 			   	  UART0_transmit(preset);
; 				  }
; 			   else if (uart_tx_data0 == 3){
; 			   	  UART0_transmit(preset_selector);
; 				  }
; 			   else if (uart_tx_data0 == 4){
; 			   	  UART0_transmit(DOLLAR);
; 				  }
; 			   else{
; 			   	  uart_tx_data0 = 0;
; 				  uart_byte0 = uart_byte0_next;
; 				  }
; 			   break;*/
; /*		   case FAVOURITE_COM:	 		   
; 		  	   if (uart_tx_data0 == 0){
; 			   	  UART0_transmit(POUND);
; 				  }
; 			   else if (uart_tx_data0 == 1){
; 			   	  UART0_transmit(chK);
; 				  }
; 			   else if (uart_tx_data0 == 2){
; 			   	  UART0_transmit(DialNormEnabled);
; 				  }
; 			   else if (uart_tx_data0 == 3){
; 			   	  UART0_transmit(MixLevelEnabled);
; 				  }
; 			   else if (uart_tx_data0 == 4){
; 			   	  UART0_transmit(DataRateEnabled);
; 				  }
; 			   else if (uart_tx_data0 == 5){
; 			   	  UART0_transmit(FrameRateEnabled);
; 				  }
; 			   else if (uart_tx_data0 == 6){
; 			   	  UART0_transmit(DOLLAR);
; 				  }
; 			   else{
; 			   	  uart_tx_data0 = 0;
; 				  uart_byte0 = uart_byte0_next;
; 				  }
; 			   break;*/
; 		  /* case 8:	 		   // G command transmission
; 		  	   if (uart_tx_data0 == 0){
; 			   	  UART0_transmit(POUND);
; 				  }
; 			   else if (uart_tx_data0 == 1){
; 			   	  UART0_transmit(chI);
; 				  }
; 			   else if (uart_tx_data0 == 2){
; 			   	  UART0_transmit(reference + 0x30);
; 				  }
; 			   else if (uart_tx_data0 == 3){
; 			   	  UART0_transmit(DOLLAR);
; 				  }
; 			   else{
; 			   	  uart_tx_data0 = 0;
; 				  uart_byte0 = uart_byte0_next;
; 				  }
; 			   break;*/
; 		   case SETUP_COM:	 		   // setup command transmission
; 		  	   if (uart_tx_data0 == 0){
	lds R2,_uart_tx_data0
	tst R2
	brne L114
X66:
	.dbline 534
	.dbline 535
; 			   	  UART0_transmit(POUND);
	ldi R16,35
	xcall _UART0_transmit
	.dbline 536
; 				  }
	xjmp L29
L114:
	.dbline 537
; 			   else if (uart_tx_data0 == 1){
	lds R24,_uart_tx_data0
	cpi R24,1
	brne L116
X67:
	.dbline 537
	.dbline 538
; 			   	  UART0_transmit(chL);
	ldi R16,76
	xcall _UART0_transmit
	.dbline 539
; 				  }
	xjmp L29
L116:
	.dbline 540
; 			   else if (uart_tx_data0 == 2){
	lds R24,_uart_tx_data0
	cpi R24,2
	brne L118
X68:
	.dbline 540
	.dbline 541
; 			   	  UART0_transmit(dim_hundreds);
	lds R16,_dim_hundreds
	xcall _UART0_transmit
	.dbline 542
; 				  }
	xjmp L29
L118:
	.dbline 543
; 			   else if (uart_tx_data0 == 3){
	lds R24,_uart_tx_data0
	cpi R24,3
	brne L120
X69:
	.dbline 543
	.dbline 544
; 			   	  UART0_transmit(dim_tens);
	lds R16,_dim_tens
	xcall _UART0_transmit
	.dbline 545
; 				  }
	xjmp L29
L120:
	.dbline 546
; 			   else if (uart_tx_data0 == 4){
	lds R24,_uart_tx_data0
	cpi R24,4
	brne L122
X70:
	.dbline 546
	.dbline 547
; 			   	  UART0_transmit(dim_ones);
	lds R16,_dim_ones
	xcall _UART0_transmit
	.dbline 548
; 				  }
	xjmp L29
L122:
	.dbline 549
; 			   else if (uart_tx_data0 == 5){
	lds R24,_uart_tx_data0
	cpi R24,5
	brne L124
X71:
	.dbline 549
	.dbline 550
; 			   	  UART0_transmit(chM);
	ldi R16,77
	xcall _UART0_transmit
	.dbline 551
; 				  }
	xjmp L29
L124:
	.dbline 552
; 			   else if (uart_tx_data0 == 6){
	lds R24,_uart_tx_data0
	cpi R24,6
	brne L126
X72:
	.dbline 552
	.dbline 553
; 			   	  UART0_transmit(setup_screen_mode);
	lds R16,_setup_screen_mode
	xcall _UART0_transmit
	.dbline 554
; 				  }
	xjmp L29
L126:
	.dbline 555
; 			   else if (uart_tx_data0 == 7){
	lds R24,_uart_tx_data0
	cpi R24,7
	brne L128
X73:
	.dbline 555
	.dbline 556
; 			   	  UART0_transmit(chO);
	ldi R16,79
	xcall _UART0_transmit
	.dbline 557
; 				  }
	xjmp L29
L128:
	.dbline 558
; 			   else if (uart_tx_data0 == 8){
	lds R24,_uart_tx_data0
	cpi R24,8
	brne L130
X74:
	.dbline 558
	.dbline 559
; 			   	  UART0_transmit(output);
	lds R16,_output
	xcall _UART0_transmit
	.dbline 560
; 				  }
	xjmp L29
L130:
	.dbline 561
; 			   else if (uart_tx_data0 == 9){
	lds R24,_uart_tx_data0
	cpi R24,9
	brne L132
X75:
	.dbline 561
	.dbline 562
; 			   	  UART0_transmit(chI);
	ldi R16,73
	xcall _UART0_transmit
	.dbline 563
; 				  }
	xjmp L29
L132:
	.dbline 564
; 			   else if (uart_tx_data0 == 10){
	lds R24,_uart_tx_data0
	cpi R24,10
	brne L134
X76:
	.dbline 564
	.dbline 565
; 			   	  UART0_transmit(reference + 0x30);
	lds R16,_reference
	subi R16,208    ; addi 48
	xcall _UART0_transmit
	.dbline 566
; 				  }
	xjmp L29
L134:
	.dbline 567
; 			   else if (uart_tx_data0 == 11){
	lds R24,_uart_tx_data0
	cpi R24,11
	brne L136
X77:
	.dbline 567
	.dbline 568
; 			   	  UART0_transmit(chS);
	ldi R16,83
	xcall _UART0_transmit
	.dbline 569
; 				  }
	xjmp L29
L136:
	.dbline 570
; 			   else if (uart_tx_data0 == 12){
	lds R24,_uart_tx_data0
	cpi R24,12
	brne L138
X78:
	.dbline 570
	.dbline 571
; 			   	  UART0_transmit(speaker);
	lds R16,_speaker
	xcall _UART0_transmit
	.dbline 572
; 				  }
	xjmp L29
L138:
	.dbline 573
; 			   else if (uart_tx_data0 == 13){
	lds R24,_uart_tx_data0
	cpi R24,13
	brne L140
X79:
	.dbline 573
	.dbline 574
; 			   	  UART0_transmit(chN);
	ldi R16,78
	xcall _UART0_transmit
	.dbline 575
; 				  }
	xjmp L29
L140:
	.dbline 576
; 			   else if (uart_tx_data0 == 14){
	lds R24,_uart_tx_data0
	cpi R24,14
	brne L142
X80:
	.dbline 576
	.dbline 577
; 			   	  UART0_transmit(monitor_output);
	lds R16,_monitor_output
	xcall _UART0_transmit
	.dbline 578
; 				  }
	xjmp L29
L142:
	.dbline 579
; 			   else if (uart_tx_data0 == 15){
	lds R24,_uart_tx_data0
	cpi R24,15
	brne L144
X81:
	.dbline 579
	.dbline 580
; 			   	  UART0_transmit(chY);
	ldi R16,89
	xcall _UART0_transmit
	.dbline 581
; 				  }
	xjmp L29
L144:
	.dbline 582
; 			   else if (uart_tx_data0 == 16){
	lds R24,_uart_tx_data0
	cpi R24,16
	brne L146
X82:
	.dbline 582
	.dbline 583
; 			   	  UART0_transmit(cal_tens);
	lds R16,_cal_tens
	xcall _UART0_transmit
	.dbline 584
; 				  }
	xjmp L29
L146:
	.dbline 585
; 			   else if (uart_tx_data0 == 17){
	lds R24,_uart_tx_data0
	cpi R24,17
	brne L148
X83:
	.dbline 585
	.dbline 586
; 			   	  UART0_transmit(cal_ones);
	lds R16,_cal_ones
	xcall _UART0_transmit
	.dbline 587
; 				  }
	xjmp L29
L148:
	.dbline 588
; 			   else if (uart_tx_data0 == 18){
	lds R24,_uart_tx_data0
	cpi R24,18
	brne L150
X84:
	.dbline 588
	.dbline 589
; 			   	  UART0_transmit(chQ);
	ldi R16,81
	xcall _UART0_transmit
	.dbline 590
; 				  }
	xjmp L29
L150:
	.dbline 591
; 			   else if (uart_tx_data0 == 19){
	lds R24,_uart_tx_data0
	cpi R24,19
	brne L152
X85:
	.dbline 591
	.dbline 592
; 			   	  UART0_transmit(dialnorm_settings);
	lds R16,_dialnorm_settings
	xcall _UART0_transmit
	.dbline 593
; 				  }
	xjmp L29
L152:
	.dbline 594
; 			   else if (uart_tx_data0 == 20){
	lds R24,_uart_tx_data0
	cpi R24,20
	brne L154
X86:
	.dbline 594
	.dbline 595
; 			      UART0_transmit(chZ);
	ldi R16,90
	xcall _UART0_transmit
	.dbline 596
; 				  }
	xjmp L29
L154:
	.dbline 597
; 			   else if (uart_tx_data0 == 21){
	lds R24,_uart_tx_data0
	cpi R24,21
	brne L156
X87:
	.dbline 597
	.dbline 598
; 			      UART0_transmit(output4_settings);
	lds R16,_output4_settings
	xcall _UART0_transmit
	.dbline 599
; 				  }
	xjmp L29
L156:
	.dbline 600
; 			   else if (uart_tx_data0 == 22){
	lds R24,_uart_tx_data0
	cpi R24,22
	brne L158
X88:
	.dbline 600
	.dbline 601
; 			   	  UART0_transmit(DOLLAR);
	ldi R16,36
	xcall _UART0_transmit
	.dbline 602
; 				  }
	xjmp L29
L158:
	.dbline 603
; 			   else{
	.dbline 604
; 			   	  uart_tx_data0 = 0;
	clr R2
	sts _uart_tx_data0,R2
	.dbline 605
; 				  uart_byte0 = uart_byte0_next;
	lds R2,_uart_byte0_next
	sts _uart_byte0,R2
	.dbline 606
; 				  }
	.dbline 607
; 			   break;
	xjmp L29
L160:
	.dbline 609
; 		   case LEFT_MIX_COM:   // J command transmissions
; 		  	   if (uart_tx_data0 == 0){
	lds R2,_uart_tx_data0
	tst R2
	brne L161
X89:
	.dbline 609
	.dbline 610
; 			   	  UART0_transmit(POUND);
	ldi R16,35
	xcall _UART0_transmit
	.dbline 611
; 				  }
	xjmp L29
L161:
	.dbline 612
; 			   else if (uart_tx_data0 == 1){
	lds R24,_uart_tx_data0
	cpi R24,1
	brne L163
X90:
	.dbline 612
	.dbline 613
; 			   	  UART0_transmit(chJ);
	ldi R16,74
	xcall _UART0_transmit
	.dbline 614
; 				  }
	xjmp L29
L163:
	.dbline 615
; 			   else if (uart_tx_data0 == 2){
	lds R24,_uart_tx_data0
	cpi R24,2
	brne L165
X91:
	.dbline 615
	.dbline 616
; 			   	  if (mode == MODE4)
	lds R24,_mode
	cpi R24,4
	brne L167
X92:
	.dbline 617
; 				  	 UART0_transmit(PRESETA);
	clr R16
	xcall _UART0_transmit
	xjmp L29
L167:
	.dbline 619
; 				  else
; 				     UART0_transmit(preset_index);
	lds R16,_preset_index
	xcall _UART0_transmit
	.dbline 620
; 				  }
	xjmp L29
L165:
	.dbline 621
; 			   else if (uart_tx_data0 == 3){
	lds R24,_uart_tx_data0
	cpi R24,3
	brne L169
X93:
	.dbline 621
	.dbline 622
; 			   	  UART0_transmit(command1);	  // channel L information
	lds R16,_command1
	xcall _UART0_transmit
	.dbline 623
; 				  }
	xjmp L29
L169:
	.dbline 624
; 			   else if (uart_tx_data0 == 4){
	lds R24,_uart_tx_data0
	cpi R24,4
	brne L171
X94:
	.dbline 624
	.dbline 625
; 			   	  UART0_transmit(commandL1);   // channel 1 gain information
	lds R16,_commandL1
	xcall _UART0_transmit
	.dbline 626
; 				  }
	xjmp L29
L171:
	.dbline 627
; 			   else if (uart_tx_data0 == 5){
	lds R24,_uart_tx_data0
	cpi R24,5
	brne L173
X95:
	.dbline 627
	.dbline 628
; 			   	  UART0_transmit(commandL2);	  // channel 2 gain information
	lds R16,_commandL2
	xcall _UART0_transmit
	.dbline 629
; 				  }
	xjmp L29
L173:
	.dbline 630
; 			   else if (uart_tx_data0 == 6){
	lds R24,_uart_tx_data0
	cpi R24,6
	brne L175
X96:
	.dbline 630
	.dbline 631
; 			   	  UART0_transmit(commandL3);	  // channel 3 gain information
	lds R16,_commandL3
	xcall _UART0_transmit
	.dbline 632
; 				  }
	xjmp L29
L175:
	.dbline 633
; 			   else if (uart_tx_data0 == 7){
	lds R24,_uart_tx_data0
	cpi R24,7
	brne L177
X97:
	.dbline 633
	.dbline 634
; 			   	  UART0_transmit(commandL4);	  // channel 4 gain information
	lds R16,_commandL4
	xcall _UART0_transmit
	.dbline 635
; 				  }
	xjmp L29
L177:
	.dbline 636
; 			   else if (uart_tx_data0 == 8){
	lds R24,_uart_tx_data0
	cpi R24,8
	brne L179
X98:
	.dbline 636
	.dbline 637
; 			   	  UART0_transmit(commandL5);	  // channel 5 gain information
	lds R16,_commandL5
	xcall _UART0_transmit
	.dbline 638
; 				  }
	xjmp L29
L179:
	.dbline 639
; 			   else if (uart_tx_data0 == 9){
	lds R24,_uart_tx_data0
	cpi R24,9
	brne L181
X99:
	.dbline 639
	.dbline 640
; 			   	  UART0_transmit(commandL6);	  // channel 6 gain information
	lds R16,_commandL6
	xcall _UART0_transmit
	.dbline 641
; 				  }
	xjmp L29
L181:
	.dbline 642
; 			   else if (uart_tx_data0 == 10){
	lds R24,_uart_tx_data0
	cpi R24,10
	brne L183
X100:
	.dbline 642
	.dbline 643
; 			   	  UART0_transmit(commandL7);      // channel 7 gain information
	lds R16,_commandL7
	xcall _UART0_transmit
	.dbline 644
; 				  }
	xjmp L29
L183:
	.dbline 645
; 			   else if (uart_tx_data0 == 11){
	lds R24,_uart_tx_data0
	cpi R24,11
	brne L185
X101:
	.dbline 645
	.dbline 646
; 			   	  UART0_transmit(commandL8);      // channel 8 gain information
	lds R16,_commandL8
	xcall _UART0_transmit
	.dbline 647
; 				  }
	xjmp L29
L185:
	.dbline 648
; 			   else if (uart_tx_data0 == 12){
	lds R24,_uart_tx_data0
	cpi R24,12
	brne L187
X102:
	.dbline 648
	.dbline 649
; 			   	  UART0_transmit(DOLLAR);
	ldi R16,36
	xcall _UART0_transmit
	.dbline 650
; 				  }
	xjmp L29
L187:
	.dbline 651
; 			   else{
	.dbline 652
; 			   	  uart_tx_data0 = 0;
	clr R2
	sts _uart_tx_data0,R2
	.dbline 653
; 				  uart_byte0 = uart_byte0_next;
	lds R2,_uart_byte0_next
	sts _uart_byte0,R2
	.dbline 654
; 				  }
	.dbline 655
; 			   break;	
	xjmp L29
L189:
	.dbline 658
; 		   
; 		   case RIGHT_MIX_COM:   // H command transmissions
; 		  	   if (uart_tx_data0 == 0){
	lds R2,_uart_tx_data0
	tst R2
	brne L190
X103:
	.dbline 658
	.dbline 659
; 			   	  UART0_transmit(POUND);
	ldi R16,35
	xcall _UART0_transmit
	.dbline 660
; 				  }
	xjmp L29
L190:
	.dbline 661
; 			   else if (uart_tx_data0 == 1){
	lds R24,_uart_tx_data0
	cpi R24,1
	brne L192
X104:
	.dbline 661
	.dbline 662
; 			   	  UART0_transmit(chH);
	ldi R16,72
	xcall _UART0_transmit
	.dbline 663
; 				  }
	xjmp L29
L192:
	.dbline 664
; 			   else if (uart_tx_data0 == 2){
	lds R24,_uart_tx_data0
	cpi R24,2
	brne L194
X105:
	.dbline 664
	.dbline 665
; 			   	  if (mode == MODE4)
	lds R24,_mode
	cpi R24,4
	brne L196
X106:
	.dbline 666
; 				  	 UART0_transmit(PRESETA);
	clr R16
	xcall _UART0_transmit
	xjmp L29
L196:
	.dbline 668
; 				  else
; 				     UART0_transmit(preset_index);
	lds R16,_preset_index
	xcall _UART0_transmit
	.dbline 669
; 				  }
	xjmp L29
L194:
	.dbline 670
; 			   else if (uart_tx_data0 == 3){
	lds R24,_uart_tx_data0
	cpi R24,3
	brne L198
X107:
	.dbline 670
	.dbline 671
; 			   	  UART0_transmit(command2);	  // channel R information
	lds R16,_command2
	xcall _UART0_transmit
	.dbline 672
; 				  }
	xjmp L29
L198:
	.dbline 673
; 			   else if (uart_tx_data0 == 4){
	lds R24,_uart_tx_data0
	cpi R24,4
	brne L200
X108:
	.dbline 673
	.dbline 674
; 			   	  UART0_transmit(commandR1);   // channel 1 gain information
	lds R16,_commandR1
	xcall _UART0_transmit
	.dbline 675
; 				  }
	xjmp L29
L200:
	.dbline 676
; 			   else if (uart_tx_data0 == 5){
	lds R24,_uart_tx_data0
	cpi R24,5
	brne L202
X109:
	.dbline 676
	.dbline 677
; 			   	  UART0_transmit(commandR2);	  // channel 2 gain information
	lds R16,_commandR2
	xcall _UART0_transmit
	.dbline 678
; 				  }
	xjmp L29
L202:
	.dbline 679
; 			   else if (uart_tx_data0 == 6){
	lds R24,_uart_tx_data0
	cpi R24,6
	brne L204
X110:
	.dbline 679
	.dbline 680
; 			   	  UART0_transmit(commandR3);	  // channel 3 gain information
	lds R16,_commandR3
	xcall _UART0_transmit
	.dbline 681
; 				  }
	xjmp L29
L204:
	.dbline 682
; 			   else if (uart_tx_data0 == 7){
	lds R24,_uart_tx_data0
	cpi R24,7
	brne L206
X111:
	.dbline 682
	.dbline 683
; 			   	  UART0_transmit(commandR4);	  // channel 4 gain information
	lds R16,_commandR4
	xcall _UART0_transmit
	.dbline 684
; 				  }
	xjmp L29
L206:
	.dbline 685
; 			   else if (uart_tx_data0 == 8){
	lds R24,_uart_tx_data0
	cpi R24,8
	brne L208
X112:
	.dbline 685
	.dbline 686
; 			   	  UART0_transmit(commandR5);	  // channel 5 gain information
	lds R16,_commandR5
	xcall _UART0_transmit
	.dbline 687
; 				  }
	xjmp L29
L208:
	.dbline 688
; 			   else if (uart_tx_data0 == 9){
	lds R24,_uart_tx_data0
	cpi R24,9
	brne L210
X113:
	.dbline 688
	.dbline 689
; 			   	  UART0_transmit(commandR6);	  // channel 6 gain information
	lds R16,_commandR6
	xcall _UART0_transmit
	.dbline 690
; 				  }
	xjmp L29
L210:
	.dbline 691
; 			   else if (uart_tx_data0 == 10){
	lds R24,_uart_tx_data0
	cpi R24,10
	brne L212
X114:
	.dbline 691
	.dbline 692
; 			   	  UART0_transmit(commandR7);  // channel 7 gain information
	lds R16,_commandR7
	xcall _UART0_transmit
	.dbline 693
; 				  }
	xjmp L29
L212:
	.dbline 694
; 			   else if (uart_tx_data0 == 11){
	lds R24,_uart_tx_data0
	cpi R24,11
	brne L214
X115:
	.dbline 694
	.dbline 695
; 			   	  UART0_transmit(commandR8);  // channel 8 gain information
	lds R16,_commandR8
	xcall _UART0_transmit
	.dbline 696
; 				  }
	xjmp L29
L214:
	.dbline 697
; 			   else if (uart_tx_data0 == 12){
	lds R24,_uart_tx_data0
	cpi R24,12
	brne L216
X116:
	.dbline 697
	.dbline 698
; 			   	  UART0_transmit(DOLLAR);
	ldi R16,36
	xcall _UART0_transmit
	.dbline 699
; 				  }
	xjmp L29
L216:
	.dbline 700
; 			   else{
	.dbline 701
; 			   	  uart_tx_data0 = 0;
	clr R2
	sts _uart_tx_data0,R2
	.dbline 702
; 				  uart_byte0 = uart_byte0_next;
	lds R2,_uart_byte0_next
	sts _uart_byte0,R2
	.dbline 703
; 				  }
	.dbline 704
; 			   break;	   
	xjmp L29
L28:
	.dbline 706
; 		   default:			 // GENERAL COM
; 		   	  if (mode != MODE4){ 
	lds R24,_mode
	cpi R24,4
	brne X202
	xjmp L218
X202:
X117:
	.dbline 706
	.dbline 708
; 			   // A, B, E and then F command transmissions
; 		  	   if (uart_tx_data0 == 0){
	lds R2,_uart_tx_data0
	tst R2
	brne L220
X118:
	.dbline 708
	.dbline 709
; 			   	  volume_ones1 = volume_ones;
	lds R2,_volume_ones
	sts _volume_ones1,R2
	.dbline 710
; 	   			  volume_tens1 = volume_tens;
	lds R2,_volume_tens
	sts _volume_tens1,R2
	.dbline 711
; 	   			  volume_hundreds1 = volume_hundreds;
	lds R2,_volume_hundreds
	sts _volume_hundreds1,R2
	.dbline 712
; 	   		  	  UART0_transmit(POUND);
	ldi R16,35
	xcall _UART0_transmit
	.dbline 713
; 				  }
	xjmp L219
L220:
	.dbline 714
; 			   else if (uart_tx_data0 == 1){
	lds R24,_uart_tx_data0
	cpi R24,1
	brne L222
X119:
	.dbline 714
	.dbline 715
; 			   	  UART0_transmit(chA);
	ldi R16,65
	xcall _UART0_transmit
	.dbline 716
; 				  }
	xjmp L219
L222:
	.dbline 717
; 			   else if (uart_tx_data0 == 2){  // begin of May 23, 2013 added
	lds R24,_uart_tx_data0
	cpi R24,2
	brne L224
X120:
	.dbline 717
	.dbline 718
; 			   	  UART0_transmit(sdi_carrier_lock);
	lds R16,_sdi_carrier_lock
	xcall _UART0_transmit
	.dbline 719
; 				  }// end of May 23, 2013 added
	xjmp L219
L224:
	.dbline 720
; 			   else if (uart_tx_data0 == 3){ // begin May 23, 2013 all numbers (==n) incremented by 1 beyond here
	lds R24,_uart_tx_data0
	cpi R24,3
	brne L226
X121:
	.dbline 720
	.dbline 721
; 			   	  UART0_transmit(chB);
	ldi R16,66
	xcall _UART0_transmit
	.dbline 722
; 				  }
	xjmp L219
L226:
	.dbline 723
; 			   else if (uart_tx_data0 == 4){
	lds R24,_uart_tx_data0
	cpi R24,4
	brne L228
X122:
	.dbline 723
	.dbline 724
; 			   	  UART0_transmit(chC);
	ldi R16,67
	xcall _UART0_transmit
	.dbline 725
; 				  }
	xjmp L219
L228:
	.dbline 726
; 			   else if (uart_tx_data0 == 5){
	lds R24,_uart_tx_data0
	cpi R24,5
	brne L230
X123:
	.dbline 726
	.dbline 727
; 			   	  UART0_transmit(command3);	  // program number
	lds R16,_command3
	xcall _UART0_transmit
	.dbline 728
; 				  }
	xjmp L219
L230:
	.dbline 729
; 			   else if (uart_tx_data0 == 6){
	lds R24,_uart_tx_data0
	cpi R24,6
	brne L232
X124:
	.dbline 729
	.dbline 730
; 			   	  UART0_transmit(chE);
	ldi R16,69
	xcall _UART0_transmit
	.dbline 731
; 				  }
	xjmp L219
L232:
	.dbline 732
; 			   else if (uart_tx_data0 == 7){
	lds R24,_uart_tx_data0
	cpi R24,7
	brne L234
X125:
	.dbline 732
	.dbline 733
; 			   	  if (source == ASSIGNS)
	lds R2,_source
	tst R2
	brne L236
X126:
	.dbline 734
; 				   { 		 			 	  	 		 //Ali-Add
	.dbline 735
; 				    if (assign_source > 5)				 //Ali-Add
	ldi R24,5
	lds R2,_assign_source
	cp R24,R2
	brsh L238
X127:
	.dbline 736
; 				  	 UART0_transmit(assign_source-2); 	 //Ali-Add
	mov R16,R2
	subi R16,2
	xcall _UART0_transmit
	xjmp L219
L238:
	.dbline 738
; 				    else 								 //Ali-Add
; 				  	 UART0_transmit(assign_source);
	lds R16,_assign_source
	xcall _UART0_transmit
	.dbline 739
; 				   } 							   		 //Ali-Add
	xjmp L219
L236:
	.dbline 741
; 				  else
; 				   { 		 			 	  	 		 //Ali-Add
	.dbline 742
; 				    if (source > 5)				 		 //Ali-Add
	ldi R24,5
	lds R2,_source
	cp R24,R2
	brsh L240
X128:
	.dbline 743
; 				  	 UART0_transmit(source-2); 	 		 //Ali-Add
	mov R16,R2
	subi R16,2
	xcall _UART0_transmit
	xjmp L219
L240:
	.dbline 745
; 				    else 								 //Ali-Add
; 					 UART0_transmit(source);
	lds R16,_source
	xcall _UART0_transmit
	.dbline 746
; 				   } 							   		 //Ali-Add
	.dbline 747
; 				  }
	xjmp L219
L234:
	.dbline 748
; 			   else if (uart_tx_data0 == 8){
	lds R24,_uart_tx_data0
	cpi R24,8
	breq X203
	xjmp L242
X203:
X129:
	.dbline 748
	.dbline 749
; 			   	  if (source == ASSIGNS)
	lds R2,_source
	tst R2
	brne L244
X130:
	.dbline 750
; 				  	 UART0_transmit(assign_input);
	lds R16,_assign_input
	xcall _UART0_transmit
	xjmp L219
L244:
	.dbline 752
; 				  //else if ((mode == MODE2) && (source > AES110))
; 				  else if ((mode == MODE2) && (source > ANALOG))
	lds R24,_mode
	cpi R24,2
	brne L246
X131:
	ldi R24,3
	lds R2,_source
	cp R24,R2
	brsh L246
X132:
	.dbline 753
; 				  	 UART0_transmit(s_input_number);
	lds R16,_s_input_number
	xcall _UART0_transmit
	xjmp L219
L246:
	.dbline 755
; //Ali-Rem				  else if ((mode == MODE5) && ((source == SET1_SDI12) || (source == SET1_SDI34) || (source == SET2_SDI12) || (source == SET2_SDI34) || (source == SET3_SDI12) || (source == SET3_SDI34)))
; 				  else if ((mode == MODE5) && ((source == SET1_SDI12) || (source == SET1_SDI34) || (source == SET1_SDI56) || (source == SET1_SDI78) || (source == SET2_SDI12) || (source == SET2_SDI34) || (source == SET2_SDI56) || (source == SET2_SDI78) || (source == SET3_SDI12) || (source == SET3_SDI34) || (source == SET3_SDI56) || (source == SET3_SDI78))) //Ali-Add
	lds R24,_mode
	cpi R24,5
	brne L248
X133:
	lds R2,_source
	mov R24,R2
	cpi R24,13
	breq L260
X134:
	cpi R24,14
	breq L260
X135:
	cpi R24,15
	breq L260
X136:
	cpi R24,16
	breq L260
X137:
	cpi R24,20
	breq L260
X138:
	cpi R24,21
	breq L260
X139:
	cpi R24,22
	breq L260
X140:
	cpi R24,23
	breq L260
X141:
	cpi R24,27
	breq L260
X142:
	cpi R24,28
	breq L260
X143:
	cpi R24,29
	breq L260
X144:
	cpi R24,30
	brne L248
X145:
L260:
	.dbline 756
; 				  	 UART0_transmit(s_input_number);
	lds R16,_s_input_number
	xcall _UART0_transmit
	xjmp L219
L248:
	.dbline 758
; 				  else 
; 				  	 UART0_transmit(input_number);
	lds R16,_input_number
	xcall _UART0_transmit
	.dbline 759
; 				  }
	xjmp L219
L242:
	.dbline 760
; 			   else if (uart_tx_data0 == 9){
	lds R24,_uart_tx_data0
	cpi R24,9
	brne L261
X146:
	.dbline 760
	.dbline 761
; 			   	  UART0_transmit(chF);
	ldi R16,70
	xcall _UART0_transmit
	.dbline 762
; 				  }
	xjmp L219
L261:
	.dbline 763
; 			   else if (uart_tx_data0 == 10){
	lds R24,_uart_tx_data0
	cpi R24,10
	brne L263
X147:
	.dbline 763
	.dbline 764
; 			   	  if (mute == YES)
	lds R24,_mute
	cpi R24,1
	brne L265
X148:
	.dbline 765
; 				  	 UART0_transmit(chF);
	ldi R16,70
	xcall _UART0_transmit
	xjmp L219
L265:
	.dbline 767
; 				  else
; 				  	  UART0_transmit(volume_hundreds1);
	lds R16,_volume_hundreds1
	xcall _UART0_transmit
	.dbline 768
; 				  }
	xjmp L219
L263:
	.dbline 769
; 			   else if (uart_tx_data0 == 11){
	lds R24,_uart_tx_data0
	cpi R24,11
	brne L267
X149:
	.dbline 769
	.dbline 770
; 			   	  if (mute == YES)
	lds R24,_mute
	cpi R24,1
	brne L269
X150:
	.dbline 771
; 				  	 UART0_transmit(chF);
	ldi R16,70
	xcall _UART0_transmit
	xjmp L219
L269:
	.dbline 773
; 				  else
; 				  	  UART0_transmit(volume_tens1);
	lds R16,_volume_tens1
	xcall _UART0_transmit
	.dbline 774
; 				  }
	xjmp L219
L267:
	.dbline 775
; 			   else if (uart_tx_data0 == 12){
	lds R24,_uart_tx_data0
	cpi R24,12
	brne L271
X151:
	.dbline 775
	.dbline 776
; 			   	  if (mute == YES)
	lds R24,_mute
	cpi R24,1
	brne L273
X152:
	.dbline 777
; 				  	 UART0_transmit(chF);
	ldi R16,70
	xcall _UART0_transmit
	xjmp L219
L273:
	.dbline 779
; 				  else
; 				  	  UART0_transmit(volume_ones1);
	lds R16,_volume_ones1
	xcall _UART0_transmit
	.dbline 780
; 				  }
	xjmp L219
L271:
	.dbline 781
; 			   else if (uart_tx_data0 == 13){
	lds R24,_uart_tx_data0
	cpi R24,13
	brne L275
X153:
	.dbline 781
	.dbline 782
; 			   	  UART0_transmit(chG);
	ldi R16,71
	xcall _UART0_transmit
	.dbline 783
; 				  }
	xjmp L219
L275:
	.dbline 784
; 			   else if (uart_tx_data0 == 14){
	lds R24,_uart_tx_data0
	cpi R24,14
	brne L277
X154:
	.dbline 784
	.dbline 785
; 			   	  UART0_transmit(preset);
	lds R16,_preset
	xcall _UART0_transmit
	.dbline 786
; 				  }
	xjmp L219
L277:
	.dbline 788
; 				  
; 			   else if (uart_tx_data0 == 15){
	lds R24,_uart_tx_data0
	cpi R24,15
	brne L279
X155:
	.dbline 788
	.dbline 789
; 			   	  UART0_transmit(preset_selector);
	lds R16,_preset_selector
	xcall _UART0_transmit
	.dbline 790
; 				  }
	xjmp L219
L279:
	.dbline 791
; 			   else if (uart_tx_data0 == 16){
	lds R24,_uart_tx_data0
	cpi R24,16
	brne L281
X156:
	.dbline 791
	.dbline 792
; 			   	  UART0_transmit(chP);
	ldi R16,80
	xcall _UART0_transmit
	.dbline 793
; 				  }
	xjmp L219
L281:
	.dbline 794
; 			   else if (uart_tx_data0 == 17){
	lds R24,_uart_tx_data0
	cpi R24,17
	brne L283
X157:
	.dbline 794
	.dbline 795
; 			   	  if ((mode == MODE5) && (mode5_setup == SET3))
	lds R24,_mode
	cpi R24,5
	brne L285
X158:
	lds R24,_mode5_setup
	cpi R24,3
	brne L285
X159:
	.dbline 796
; 				  	 UART0_transmit(NO);  	 // prologic disable is NO
	clr R16
	xcall _UART0_transmit
	xjmp L219
L285:
	.dbline 797
;   				  else if (format == PCM)
	lds R24,_format
	cpi R24,1
	brne L287
X160:
	.dbline 798
; 				  	 UART0_transmit(prologic);
	lds R16,_prologic
	xcall _UART0_transmit
	xjmp L219
L287:
	.dbline 800
; 				  else
; 				  	 UART0_transmit(YES);	  // prologic is only used in PCM audio inputs
	ldi R16,1
	xcall _UART0_transmit
	.dbline 801
; 				  }
	xjmp L219
L283:
	.dbline 802
; 			   else if (uart_tx_data0 == 18){
	lds R24,_uart_tx_data0
	cpi R24,18
	brne L289
X161:
	.dbline 802
	.dbline 803
; 			   	  UART0_transmit(chV);
	ldi R16,86
	xcall _UART0_transmit
	.dbline 804
; 				  }
	xjmp L219
L289:
	.dbline 805
; 			   else if (uart_tx_data0 == 19){
	lds R24,_uart_tx_data0
	cpi R24,19
	brne L291
X162:
	.dbline 805
	.dbline 806
; 			   	  UART0_transmit(voiceover);	
	lds R16,_voiceover
	xcall _UART0_transmit
	.dbline 807
; 				  }
	xjmp L219
L291:
	.dbline 808
; 			   else if (uart_tx_data0 == 20){
	lds R24,_uart_tx_data0
	cpi R24,20
	brne L293
X163:
	.dbline 808
	.dbline 809
; 			   	  UART0_transmit(chX);
	ldi R16,88
	xcall _UART0_transmit
	.dbline 810
; 				  }
	xjmp L219
L293:
	.dbline 811
; 			   else if (uart_tx_data0 == 21){
	lds R24,_uart_tx_data0
	cpi R24,21
	brne L295
X164:
	.dbline 811
	.dbline 812
; 			   	  UART0_transmit(extended_bitstream_request);
	lds R16,_extended_bitstream_request
	xcall _UART0_transmit
	.dbline 813
; 				  }
	xjmp L219
L295:
	.dbline 814
; 			   else if (uart_tx_data0 == 22){ // end of May 23, 2013 increment (==1) by 1. 
	lds R24,_uart_tx_data0
	cpi R24,22
	brne L297
X165:
	.dbline 814
	.dbline 815
; 			   	  UART0_transmit(DOLLAR);
	ldi R16,36
	xcall _UART0_transmit
	.dbline 816
; 				  }
	xjmp L219
L297:
	.dbline 817
; 			   else{
	.dbline 818
; 			   	  uart_tx_data0 = 0;
	clr R2
	sts _uart_tx_data0,R2
	.dbline 819
; 				  uart_byte0 = uart_byte0_next;
	lds R2,_uart_byte0_next
	sts _uart_byte0,R2
	.dbline 820
; 				  }
	.dbline 821
; 				}
	xjmp L219
L218:
	.dbline 822
; 			 else{
	.dbline 824
; 			   // A, B, E and then F command transmissions
; 		  	   if (uart_tx_data0 == 0){
	lds R2,_uart_tx_data0
	tst R2
	brne L299
X166:
	.dbline 824
	.dbline 825
; 			   	  volume_ones1 = volume_ones;
	lds R2,_volume_ones
	sts _volume_ones1,R2
	.dbline 826
; 	   			  volume_tens1 = volume_tens;
	lds R2,_volume_tens
	sts _volume_tens1,R2
	.dbline 827
; 	   			  volume_hundreds1 = volume_hundreds;
	lds R2,_volume_hundreds
	sts _volume_hundreds1,R2
	.dbline 828
; 	   		  	  ext_volume_ones1 = ext_volume_ones;
	lds R2,_ext_volume_ones
	sts _ext_volume_ones1,R2
	.dbline 829
; 	   			  ext_volume_tens1 = ext_volume_tens;
	lds R2,_ext_volume_tens
	sts _ext_volume_tens1,R2
	.dbline 830
; 	   			  ext_volume_hundreds1 = ext_volume_hundreds;
	lds R2,_ext_volume_hundreds
	sts _ext_volume_hundreds1,R2
	.dbline 832
; 	   		  	  
; 				  UART0_transmit(POUND);
	ldi R16,35
	xcall _UART0_transmit
	.dbline 833
; 				  }
	xjmp L300
L299:
	.dbline 834
; 			   else if (uart_tx_data0 == 1){
	lds R24,_uart_tx_data0
	cpi R24,1
	brne L301
X167:
	.dbline 834
	.dbline 835
; 			   	  UART0_transmit(chA);
	ldi R16,65
	xcall _UART0_transmit
	.dbline 836
; 				  }
	xjmp L302
L301:
	.dbline 837
; 			   else if (uart_tx_data0 == 2){
	lds R24,_uart_tx_data0
	cpi R24,2
	brne L303
X168:
	.dbline 837
	.dbline 838
; 			   	  UART0_transmit(chB);
	ldi R16,66
	xcall _UART0_transmit
	.dbline 839
; 				  }
	xjmp L304
L303:
	.dbline 840
; 			   else if (uart_tx_data0 == 3){
	lds R24,_uart_tx_data0
	cpi R24,3
	brne L305
X169:
	.dbline 840
	.dbline 841
; 			   	  UART0_transmit(chC);
	ldi R16,67
	xcall _UART0_transmit
	.dbline 842
; 				  }
	xjmp L306
L305:
	.dbline 843
; 			   else if (uart_tx_data0 == 4){
	lds R24,_uart_tx_data0
	cpi R24,4
	brne L307
X170:
	.dbline 843
	.dbline 844
; 			   	  UART0_transmit(command3);	  // program number
	lds R16,_command3
	xcall _UART0_transmit
	.dbline 845
; 				  }
	xjmp L308
L307:
	.dbline 846
; 			   else if (uart_tx_data0 == 5){
	lds R24,_uart_tx_data0
	cpi R24,5
	brne L309
X171:
	.dbline 846
	.dbline 847
; 			   	  UART0_transmit(chE);
	ldi R16,69
	xcall _UART0_transmit
	.dbline 848
; 				  }
	xjmp L310
L309:
	.dbline 849
; 			   else if (uart_tx_data0 == 6){
	lds R24,_uart_tx_data0
	cpi R24,6
	brne L311
X172:
	.dbline 849
	.dbline 850
; 			   	  if (source == ASSIGNS)
	lds R2,_source
	tst R2
	brne L313
X173:
	.dbline 851
; 				   { 		 			 	  	 		 //Ali-Add
	.dbline 852
; 				    if (assign_source > 5)				 //Ali-Add
	ldi R24,5
	lds R2,_assign_source
	cp R24,R2
	brsh L315
X174:
	.dbline 853
; 				  	 UART0_transmit(assign_source-2); 	 //Ali-Add
	mov R16,R2
	subi R16,2
	xcall _UART0_transmit
	xjmp L312
L315:
	.dbline 855
; 				    else 								 //Ali-Add
; 				  	 UART0_transmit(assign_source);
	lds R16,_assign_source
	xcall _UART0_transmit
	.dbline 856
; 				   } 							   		 //Ali-Add
	xjmp L312
L313:
	.dbline 858
; 				  else
; 				   { 		 			 	  	 		 //Ali-Add
	.dbline 859
; 				    if (source > 5)				 		 //Ali-Add
	ldi R24,5
	lds R2,_source
	cp R24,R2
	brsh L317
X175:
	.dbline 860
; 				  	 UART0_transmit(source-2); 	 		 //Ali-Add
	mov R16,R2
	subi R16,2
	xcall _UART0_transmit
	xjmp L312
L317:
	.dbline 862
; 				    else 								 //Ali-Add
; 					 UART0_transmit(source);
	lds R16,_source
	xcall _UART0_transmit
	.dbline 863
; 				   } 							   		 //Ali-Add
	.dbline 864
; 				  }
	xjmp L312
L311:
	.dbline 865
; 			   else if (uart_tx_data0 == 7){
	lds R24,_uart_tx_data0
	cpi R24,7
	brne L319
X176:
	.dbline 865
	.dbline 866
; 			   	  if (source == ASSIGNS)
	lds R2,_source
	tst R2
	brne L321
X177:
	.dbline 867
; 				  	 UART0_transmit(assign_input);
	lds R16,_assign_input
	xcall _UART0_transmit
	xjmp L320
L321:
	.dbline 869
; 				  else 
; 				  	 UART0_transmit(input_number);
	lds R16,_input_number
	xcall _UART0_transmit
	.dbline 870
; 				  }
	xjmp L320
L319:
	.dbline 871
; 			   else if (uart_tx_data0 == 8){
	lds R24,_uart_tx_data0
	cpi R24,8
	brne L323
X178:
	.dbline 871
	.dbline 872
; 			   	  UART0_transmit(chF);
	ldi R16,70
	xcall _UART0_transmit
	.dbline 873
; 				  }
	xjmp L324
L323:
	.dbline 874
; 			   else if (uart_tx_data0 == 9){
	lds R24,_uart_tx_data0
	cpi R24,9
	brne L325
X179:
	.dbline 874
	.dbline 875
; 			   	  UART0_transmit(volume_hundreds1);
	lds R16,_volume_hundreds1
	xcall _UART0_transmit
	.dbline 876
; 				  }
	xjmp L326
L325:
	.dbline 877
; 			   else if (uart_tx_data0 == 10){
	lds R24,_uart_tx_data0
	cpi R24,10
	brne L327
X180:
	.dbline 877
	.dbline 878
; 			   	  UART0_transmit(volume_tens1);
	lds R16,_volume_tens1
	xcall _UART0_transmit
	.dbline 879
; 				  }
	xjmp L328
L327:
	.dbline 880
; 			   else if (uart_tx_data0 == 11){
	lds R24,_uart_tx_data0
	cpi R24,11
	brne L329
X181:
	.dbline 880
	.dbline 881
; 			   	  UART0_transmit(volume_ones1);
	lds R16,_volume_ones1
	xcall _UART0_transmit
	.dbline 882
; 				  }
	xjmp L330
L329:
	.dbline 883
; 			   else if (uart_tx_data0 == 12){
	lds R24,_uart_tx_data0
	cpi R24,12
	brne L331
X182:
	.dbline 883
	.dbline 884
; 			   	  UART0_transmit(ext_volume_hundreds1);
	lds R16,_ext_volume_hundreds1
	xcall _UART0_transmit
	.dbline 885
; 				  }
	xjmp L332
L331:
	.dbline 886
; 			   else if (uart_tx_data0 == 13){
	lds R24,_uart_tx_data0
	cpi R24,13
	brne L333
X183:
	.dbline 886
	.dbline 887
; 			   	  UART0_transmit(ext_volume_tens1);
	lds R16,_ext_volume_tens1
	xcall _UART0_transmit
	.dbline 888
; 				  }
	xjmp L334
L333:
	.dbline 889
; 			   else if (uart_tx_data0 == 14){
	lds R24,_uart_tx_data0
	cpi R24,14
	brne L335
X184:
	.dbline 889
	.dbline 890
; 			   	  UART0_transmit(ext_volume_ones1);
	lds R16,_ext_volume_ones1
	xcall _UART0_transmit
	.dbline 891
; 				  }
	xjmp L336
L335:
	.dbline 892
; 			   else if (uart_tx_data0 == 15){
	lds R24,_uart_tx_data0
	cpi R24,15
	brne L337
X185:
	.dbline 892
	.dbline 893
; 			   	  UART0_transmit(chG);
	ldi R16,71
	xcall _UART0_transmit
	.dbline 894
; 				  }
	xjmp L338
L337:
	.dbline 895
; 			   else if (uart_tx_data0 == 16){
	lds R24,_uart_tx_data0
	cpi R24,16
	brne L339
X186:
	.dbline 895
	.dbline 896
; 			   	  UART0_transmit(preset);
	lds R16,_preset
	xcall _UART0_transmit
	.dbline 897
; 				  }
	xjmp L340
L339:
	.dbline 899
; 				  
; 			   else if (uart_tx_data0 == 17){
	lds R24,_uart_tx_data0
	cpi R24,17
	brne L341
X187:
	.dbline 899
	.dbline 900
; 			   	  UART0_transmit(preset_selector);
	lds R16,_preset_selector
	xcall _UART0_transmit
	.dbline 901
; 				  }
	xjmp L342
L341:
	.dbline 902
; 			   else if (uart_tx_data0 == 18){
	lds R24,_uart_tx_data0
	cpi R24,18
	brne L343
X188:
	.dbline 902
	.dbline 903
; 			   	  UART0_transmit(chP);
	ldi R16,80
	xcall _UART0_transmit
	.dbline 904
; 				  }
	xjmp L344
L343:
	.dbline 905
; 			   else if (uart_tx_data0 == 19){
	lds R24,_uart_tx_data0
	cpi R24,19
	brne L345
X189:
	.dbline 905
	.dbline 906
; 			   	  if ((mode == MODE5) && (mode5_setup == SET3))
	lds R24,_mode
	cpi R24,5
	brne L347
X190:
	lds R24,_mode5_setup
	cpi R24,3
	brne L347
X191:
	.dbline 907
; 				  	 UART0_transmit(NO);  	 // prologic disable is NO
	clr R16
	xcall _UART0_transmit
	xjmp L346
L347:
	.dbline 908
; 				  else if (format == PCM)
	lds R24,_format
	cpi R24,1
	brne L349
X192:
	.dbline 909
; 				  	 UART0_transmit(prologic);
	lds R16,_prologic
	xcall _UART0_transmit
	xjmp L346
L349:
	.dbline 911
; 				  else
; 				  	 UART0_transmit(YES);	  // prologic is only used in PCM audio inputs
	ldi R16,1
	xcall _UART0_transmit
	.dbline 912
; 				  }
	xjmp L346
L345:
	.dbline 913
; 			   else if (uart_tx_data0 == 20){
	lds R24,_uart_tx_data0
	cpi R24,20
	brne L351
X193:
	.dbline 913
	.dbline 914
; 			   	  UART0_transmit(chX);
	ldi R16,88
	xcall _UART0_transmit
	.dbline 915
; 				  }
	xjmp L352
L351:
	.dbline 916
; 			   else if (uart_tx_data0 == 21){
	lds R24,_uart_tx_data0
	cpi R24,21
	brne L353
X194:
	.dbline 916
	.dbline 917
; 			   	  UART0_transmit(extended_bitstream_request);
	lds R16,_extended_bitstream_request
	xcall _UART0_transmit
	.dbline 918
; 				  }
	xjmp L354
L353:
	.dbline 919
; 			   else if (uart_tx_data0 == 22){
	lds R24,_uart_tx_data0
	cpi R24,22
	brne L355
X195:
	.dbline 919
	.dbline 920
; 			   	  UART0_transmit(DOLLAR);
	ldi R16,36
	xcall _UART0_transmit
	.dbline 921
; 				  }
	xjmp L356
L355:
	.dbline 922
; 			   else{
	.dbline 923
; 			   	  uart_tx_data0 = 0;
	clr R2
	sts _uart_tx_data0,R2
	.dbline 924
; 				  uart_byte0 = uart_byte0_next;
	lds R2,_uart_byte0_next
	sts _uart_byte0,R2
	.dbline 925
; 				  }
L356:
L354:
L352:
L346:
L344:
L342:
L340:
L338:
L336:
L334:
L332:
L330:
L328:
L326:
L324:
L320:
L312:
L310:
L308:
L306:
L304:
L302:
L300:
	.dbline 926
; 				}
L219:
	.dbline 927
; 			}
L29:
	.dbline 928
; 	   }
L27:
	.dbline 929
; 	}
L24:
	.dbline -2
L23:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbend
	.dbfunc e UART0_receive _UART0_receive fc
;          dummy -> R12
;              i -> R10
	.even
_UART0_receive::
	st -y,R10
	st -y,R12
	.dbline -1
	.dbline 934
; }
; //Ali-Rem End */
; /***************************************************************/
; unsigned char UART0_receive(void)
; {
	.dbline 939
;  unsigned char i;
;  unsigned char dummy;
;  
; 	/* wait for data to be recieved */
; 	if ((UCSR0A & 0x80) != 0){	//RXC0 is bit 7
	sbis 0xb,7
	rjmp L358
X204:
	.dbline 939
	.dbline 941
; 		/* get and return received data from buffer */
; 		if ((UCSR0A & 0x1C) == 0){ //Checking for Parity, Framing and Buffer Errors
	in R24,0xb
	andi R24,28
	brne L360
X205:
	.dbline 941
	.dbline 942
; 		   i = UDR0;
	in R10,0xc
	.dbline 943
; 		   uart_received0++;
	lds R24,_uart_received0
	subi R24,255    ; addi 1
	sts _uart_received0,R24
	.dbline 944
; 		   }
	xjmp L361
L360:
	.dbline 945
; 		else{
	.dbline 946
; 			dummy = UDR0;
	in R12,0xc
	.dbline 948
; 			//SIEMENS8_lcd_display1(error);
; 			UART0_RX_RESET();			//restart UART0 receiver
	xcall _UART0_RX_RESET
	.dbline 949
; 			}
L361:
	.dbline 950
; 	}
L358:
	.dbline 951
;  return i;
	mov R16,R10
	.dbline -2
L357:
	.dbline 0 ; func end
	ld R12,y+
	ld R10,y+
	ret
	.dbsym r dummy 12 c
	.dbsym r i 10 c
	.dbend
	.dbfunc e UART0_transmit _UART0_transmit fV
;           data -> R16
	.even
_UART0_transmit::
	.dbline -1
	.dbline 955
; }
; /****************************************************************/
; void UART0_transmit(unsigned char data)
; {
	.dbline 956
;  if ((UCSR0A & 0x20) != 0){	  // UDRE0 is bit 5, buffer is empty?
	sbis 0xb,5
	rjmp L363
X206:
	.dbline 956
	.dbline 957
; 	UDR0 = data;
	out 0xc,R16
	.dbline 958
; 	uart_tx_data0++;
	lds R24,_uart_tx_data0
	subi R24,255    ; addi 1
	sts _uart_tx_data0,R24
	.dbline 960
; 	//com_counter0 = 0;
; 	}
L363:
	.dbline -2
L362:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 c
	.dbend
	.dbfunc e UART0_RX_RESET _UART0_RX_RESET fV
	.even
_UART0_RX_RESET::
	.dbline -1
	.dbline 964
; }
; /****************************************************************/
; void UART0_RX_RESET(void)
; {
	.dbline 965
;  UCSR0B &= ~0x10;			//disable RXEN
	cbi 0xa,4
	.dbline 966
;  wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 967
;  UCSR0B |= 0x10;			//enable RXEN
	sbi 0xa,4
	.dbline -2
L365:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART0_receive_buffer _UART0_receive_buffer fV
;           data -> R16
	.even
_UART0_receive_buffer::
	.dbline -1
	.dbline 971
; }		
; /*************************************************************/
; void UART0_receive_buffer(unsigned char data)
; {
	.dbline 972
;  if (uart_received0 != 0){
	lds R2,_uart_received0
	tst R2
	breq L367
X207:
	.dbline 972
	.dbline 973
;  	uart_received0--;
	mov R24,R2
	subi R24,1
	sts _uart_received0,R24
	.dbline 974
; 	uart_new_data_sorted0++;
	lds R24,_uart_new_data_sorted0
	subi R24,255    ; addi 1
	sts _uart_new_data_sorted0,R24
	.dbline 975
;  	if (uart_rx_index0 == UART_RECEIVE_BUFFER){
	lds R24,_uart_rx_index0
	cpi R24,64
	brne L369
X208:
	.dbline 975
	.dbline 976
;  	   uart_rx_index0 = 0;
	clr R2
	sts _uart_rx_index0,R2
	.dbline 977
; 	   uart_rx_buffer0[uart_rx_index0] = data;
	ldi R24,<_uart_rx_buffer0
	ldi R25,>_uart_rx_buffer0
	mov R30,R2
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R16
	.dbline 978
; 	   }
	xjmp L370
L369:
	.dbline 979
;  	else{
	.dbline 980
;  	   uart_rx_index0++;
	lds R24,_uart_rx_index0
	subi R24,255    ; addi 1
	sts _uart_rx_index0,R24
	.dbline 981
; 	   uart_rx_buffer0[uart_rx_index0] = data;
	ldi R24,<_uart_rx_buffer0
	ldi R25,>_uart_rx_buffer0
	lds R30,_uart_rx_index0
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R16
	.dbline 982
; 	   }
L370:
	.dbline 983
; 	}
L367:
	.dbline -2
L366:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 c
	.dbend
	.dbfunc e UART0_translate _UART0_translate fV
;         index2 -> R10
;              i -> R20
;    data_buffer -> R16,R17
	.even
_UART0_translate::
	st -y,R10
	st -y,R20
	.dbline -1
	.dbline 987
; }
; /*************************************************************/
; void UART0_translate(unsigned char *data_buffer)
; {
	.dbline 988
;  unsigned char index2=0;
	clr R10
	.dbline 989
;  unsigned char i=0;
	clr R20
	.dbline 992
;   
;  
;   if ((uart_new_data_sorted0 != 0) && (uart_sort_data0 == NO)){
	lds R2,_uart_new_data_sorted0
	tst R2
	brne X298
	xjmp L372
X298:
X209:
	lds R2,_uart_sort_data0
	tst R2
	breq X299
	xjmp L372
X299:
X210:
	.dbline 992
	.dbline 993
;  	com_counter0 = 0;
	clr R2
	clr R3
	sts _com_counter0+1,R3
	sts _com_counter0,R2
	.dbline 994
; 	uart_new_data_sorted0--;
	lds R24,_uart_new_data_sorted0
	subi R24,1
	sts _uart_new_data_sorted0,R24
	.dbline 995
; 	if ((uart_received_POUND0 == NO) && (*(data_buffer + translate_index0) == POUND)){
	lds R2,_uart_received_POUND0
	tst R2
	brne L374
X211:
	lds R30,_translate_index0
	clr R31
	add R30,R16
	adc R31,R17
	ldd R24,z+0
	cpi R24,35
	brne L374
X212:
	.dbline 995
	.dbline 997
; 		 	//POUND_index = data_buffer + translate_index0;	   // hold index for sorting purposes
; 			uart_received_POUND0 = YES;
	ldi R24,1
	sts _uart_received_POUND0,R24
	.dbline 998
; 			rx_index_temp0 = 0;
	clr R2
	sts _rx_index_temp0,R2
	.dbline 999
; 			if (translate_index0 == UART_RECEIVE_BUFFER)
	lds R24,_translate_index0
	cpi R24,64
	brne L376
X213:
	.dbline 1000
; 			   translate_index0 = 0;
	sts _translate_index0,R2
	xjmp L373
L376:
	.dbline 1002
; 			else
; 			   translate_index0++;
	lds R24,_translate_index0
	subi R24,255    ; addi 1
	sts _translate_index0,R24
	.dbline 1003
; 			}
	xjmp L373
L374:
	.dbline 1004
; 	else if ((uart_received_DOLLAR0 == NO) && (uart_received_POUND0 == YES)){
	lds R2,_uart_received_DOLLAR0
	tst R2
	breq X300
	xjmp L378
X300:
X214:
	lds R24,_uart_received_POUND0
	cpi R24,1
	breq X301
	xjmp L378
X301:
X215:
	.dbline 1004
	.dbline 1005
; 	   if (*(data_buffer + translate_index0) == DOLLAR){
	lds R30,_translate_index0
	clr R31
	add R30,R16
	adc R31,R17
	ldd R24,z+0
	cpi R24,36
	brne L380
X216:
	.dbline 1005
	.dbline 1007
; 		 	//DOLLAR_index = data_buffer + translate_index0;	   // hold index for sorting purposes
; 			uart_received_DOLLAR0 = YES;
	ldi R24,1
	sts _uart_received_DOLLAR0,R24
	.dbline 1008
; 			uart_sort_data0 = YES;		 					   // dollar has been received sort data
	sts _uart_sort_data0,R24
	.dbline 1009
; 			if (translate_index0 == UART_RECEIVE_BUFFER)
	lds R24,_translate_index0
	cpi R24,64
	brne L382
X217:
	.dbline 1010
; 			   translate_index0 = 0;
	clr R2
	sts _translate_index0,R2
	xjmp L373
L382:
	.dbline 1012
; 			else
; 			   translate_index0++;
	lds R24,_translate_index0
	subi R24,255    ; addi 1
	sts _translate_index0,R24
	.dbline 1013
; 			}
	xjmp L373
L380:
	.dbline 1014
; 		else{
	.dbline 1015
; 			rx_buffer[rx_index_temp0] = *(data_buffer + translate_index0);
	lds R30,_translate_index0
	clr R31
	add R30,R16
	adc R31,R17
	ldd R2,z+0
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	lds R30,_rx_index_temp0
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 1016
; 			rx_index_temp0++;
	lds R24,_rx_index_temp0
	subi R24,255    ; addi 1
	sts _rx_index_temp0,R24
	.dbline 1017
; 			if (translate_index0 == UART_RECEIVE_BUFFER)
	lds R24,_translate_index0
	cpi R24,64
	brne L384
X218:
	.dbline 1018
; 			   translate_index0 = 0;
	clr R2
	sts _translate_index0,R2
	xjmp L373
L384:
	.dbline 1020
; 			else
; 			   translate_index0++;
	lds R24,_translate_index0
	subi R24,255    ; addi 1
	sts _translate_index0,R24
	.dbline 1021
; 			}
	.dbline 1022
;     	}
	xjmp L373
L378:
	.dbline 1024
; 	
; 	else{
	.dbline 1025
; 		 if (translate_index0 == UART_RECEIVE_BUFFER)
	lds R24,_translate_index0
	cpi R24,64
	brne L386
X219:
	.dbline 1026
; 	   	 	translate_index0 = 0;
	clr R2
	sts _translate_index0,R2
	xjmp L373
L386:
	.dbline 1028
; 		else
; 	   		translate_index0++;
	lds R24,_translate_index0
	subi R24,255    ; addi 1
	sts _translate_index0,R24
	.dbline 1029
; 		}
	.dbline 1030
; 	}
	xjmp L373
L372:
	.dbline 1032
; 	
; 	else{
	.dbline 1033
; 	  if ((uart_received_POUND0 == YES) && (uart_received_DOLLAR0 == YES)){
	lds R24,_uart_received_POUND0
	cpi R24,1
	breq X302
	xjmp L388
X302:
X220:
	lds R24,_uart_received_DOLLAR0
	cpi R24,1
	breq X303
	xjmp L388
X303:
X221:
	.dbline 1033
	.dbline 1034
; 	   uart_received_POUND0 = NO;
	clr R2
	sts _uart_received_POUND0,R2
	.dbline 1035
; 	   uart_received_DOLLAR0 = NO;
	sts _uart_received_DOLLAR0,R2
	.dbline 1036
; 	   uart_sort_data0 = NO;
	sts _uart_sort_data0,R2
	.dbline 1037
; 	   if ((rx_buffer[0] == chA) && (rx_buffer[2] == chB) && (rx_buffer[4] == chC) && (rx_buffer[7] == chD) && (rx_buffer[9] == chR) && (rx_buffer[11] == chT)){  
	lds R24,_rx_buffer
	cpi R24,65
	breq X304
	xjmp L390
X304:
X222:
	lds R24,_rx_buffer+2
	cpi R24,66
	breq X305
	xjmp L390
X305:
X223:
	lds R24,_rx_buffer+4
	cpi R24,67
	breq X306
	xjmp L390
X306:
X224:
	lds R24,_rx_buffer+7
	cpi R24,68
	breq X307
	xjmp L390
X307:
X225:
	lds R24,_rx_buffer+9
	cpi R24,82
	breq X308
	xjmp L390
X308:
X226:
	lds R24,_rx_buffer+11
	cpi R24,84
	breq X309
	xjmp L390
X309:
X227:
	.dbline 1037
	.dbline 1038
; 		   	  format1 = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _format1,R2
	.dbline 1039
; 			  configuration1 = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _configuration1,R2
	.dbline 1040
; 			  dialnorm1 = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _dialnorm1,R2
	.dbline 1041
; 			  mixlevel1 = rx_buffer[8];
	lds R2,_rx_buffer+8
	sts _mixlevel1,R2
	.dbline 1042
; 			  frame_rate1 = rx_buffer[10];
	lds R2,_rx_buffer+10
	sts _frame_rate1,R2
	.dbline 1043
; 			  data_rate1 = rx_buffer[12];
	lds R2,_rx_buffer+12
	sts _data_rate1,R2
	.dbline 1044
; 			  mode_select1 = rx_buffer[17];
	lds R2,_rx_buffer+17
	sts _mode_select1,R2
	.dbline 1045
; 			  if (rx_buffer[13] == chX){
	lds R24,_rx_buffer+13
	cpi R24,88
	breq X310
	xjmp L404
X310:
X228:
	.dbline 1045
	.dbline 1046
; 			  	 extended_bitstream_request_rec = rx_buffer[14];
	lds R2,_rx_buffer+14
	sts _extended_bitstream_request_rec,R2
	.dbline 1047
; 				 if (extended_bitstream_request_rec == chA)
	mov R24,R2
	cpi R24,65
	brne L408
X229:
	.dbline 1048
; 				 	dolbybitstream1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _dolbybitstream1,R2
L408:
	.dbline 1049
; 				 if (extended_bitstream_request_rec == chB)
	lds R24,_extended_bitstream_request_rec
	cpi R24,66
	brne L411
X230:
	.dbline 1050
; 				 	dolbysurround1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _dolbysurround1,R2
L411:
	.dbline 1051
;                  if (extended_bitstream_request_rec == chC)
	lds R24,_extended_bitstream_request_rec
	cpi R24,67
	brne L414
X231:
	.dbline 1052
; 				 	centermix1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _centermix1,R2
L414:
	.dbline 1053
; 				 if (extended_bitstream_request_rec == chD)
	lds R24,_extended_bitstream_request_rec
	cpi R24,68
	brne L417
X232:
	.dbline 1054
; 				 	surroundmix1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _surroundmix1,R2
L417:
	.dbline 1055
; 				 if (extended_bitstream_request_rec == chE)
	lds R24,_extended_bitstream_request_rec
	cpi R24,69
	brne L420
X233:
	.dbline 1056
; 				 	rfovermodulation1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _rfovermodulation1,R2
L420:
	.dbline 1061
; 				 //if (extended_bitstream_request_rec == chF)
; 				 //	begingain1 = rx_buffer[15];
; 				 //if (extended_bitstream_request_rec == chG)
; 				 //	endgain1 = rx_buffer[15];
; 				 if (extended_bitstream_request_rec == chH)
	lds R24,_extended_bitstream_request_rec
	cpi R24,72
	brne L423
X234:
	.dbline 1062
; 				 	roomtype1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _roomtype1,R2
L423:
	.dbline 1063
; 				 if (extended_bitstream_request_rec == chI)
	lds R24,_extended_bitstream_request_rec
	cpi R24,73
	brne L426
X235:
	.dbline 1064
; 				 	samplerate1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _samplerate1,R2
L426:
	.dbline 1065
; 				 if (extended_bitstream_request_rec == chJ)
	lds R24,_extended_bitstream_request_rec
	cpi R24,74
	brne L429
X236:
	.dbline 1066
; 				 	bitdepth1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _bitdepth1,R2
L429:
	.dbline 1067
; 				 if (extended_bitstream_request_rec == chK)
	lds R24,_extended_bitstream_request_rec
	cpi R24,75
	brne L432
X237:
	.dbline 1068
; 				 	ltrtsurround1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _ltrtsurround1,R2
L432:
	.dbline 1069
;                  if (extended_bitstream_request_rec == chL)
	lds R24,_extended_bitstream_request_rec
	cpi R24,76
	brne L435
X238:
	.dbline 1070
; 				 	ltrtcenter1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _ltrtcenter1,R2
L435:
	.dbline 1071
; 				 if (extended_bitstream_request_rec == chM)
	lds R24,_extended_bitstream_request_rec
	cpi R24,77
	brne L438
X239:
	.dbline 1072
; 				 	stereodownmix1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _stereodownmix1,R2
L438:
	.dbline 1073
; 				 if (extended_bitstream_request_rec == chN)
	lds R24,_extended_bitstream_request_rec
	cpi R24,78
	brne L441
X240:
	.dbline 1074
; 				 	lorocenter1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _lorocenter1,R2
L441:
	.dbline 1075
; 				 if (extended_bitstream_request_rec == chO)
	lds R24,_extended_bitstream_request_rec
	cpi R24,79
	brne L444
X241:
	.dbline 1076
; 				 	lorosurround1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _lorosurround1,R2
L444:
	.dbline 1077
; 				 if (extended_bitstream_request_rec == chP)
	lds R24,_extended_bitstream_request_rec
	cpi R24,80
	brne L447
X242:
	.dbline 1078
; 				 	dolbysurroundex1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _dolbysurroundex1,R2
L447:
	.dbline 1079
; 				 if (extended_bitstream_request_rec == chQ)
	lds R24,_extended_bitstream_request_rec
	cpi R24,81
	brne L450
X243:
	.dbline 1080
; 				 	dolbyheadphone1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _dolbyheadphone1,R2
L450:
	.dbline 1081
; 				 if (extended_bitstream_request_rec == chR)
	lds R24,_extended_bitstream_request_rec
	cpi R24,82
	brne L453
X244:
	.dbline 1082
; 				 	adconverter1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _adconverter1,R2
L453:
	.dbline 1083
; 				 if (extended_bitstream_request_rec == chS)
	lds R24,_extended_bitstream_request_rec
	cpi R24,83
	brne L456
X245:
	.dbline 1084
; 				 	dynamicrange1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _dynamicrange1,R2
L456:
	.dbline 1085
; 				 if (extended_bitstream_request_rec == chT)
	lds R24,_extended_bitstream_request_rec
	cpi R24,84
	brne L459
X246:
	.dbline 1086
; 				 	compression1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _compression1,R2
L459:
	.dbline 1087
; 				 if (extended_bitstream_request_rec == chU)
	lds R24,_extended_bitstream_request_rec
	cpi R24,85
	brne L462
X247:
	.dbline 1088
; 				 	originalbitstream1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _originalbitstream1,R2
L462:
	.dbline 1089
;                  if (extended_bitstream_request_rec == chV)
	lds R24,_extended_bitstream_request_rec
	cpi R24,86
	brne L465
X248:
	.dbline 1090
; 				 	copyright1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _copyright1,R2
L465:
	.dbline 1091
; 				 if (extended_bitstream_request_rec == chW)
	lds R24,_extended_bitstream_request_rec
	cpi R24,87
	brne L468
X249:
	.dbline 1092
; 				 	dchighpass1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _dchighpass1,R2
L468:
	.dbline 1093
; 				 if (extended_bitstream_request_rec == chX)
	lds R24,_extended_bitstream_request_rec
	cpi R24,88
	brne L471
X250:
	.dbline 1094
; 				 	bandwidthlowpass1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _bandwidthlowpass1,R2
L471:
	.dbline 1095
; 				 if (extended_bitstream_request_rec == chY)
	lds R24,_extended_bitstream_request_rec
	cpi R24,89
	brne L474
X251:
	.dbline 1096
; 				 	lfelowpass1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _lfelowpass1,R2
L474:
	.dbline 1097
; 				 if (extended_bitstream_request_rec == chZ)
	lds R24,_extended_bitstream_request_rec
	cpi R24,90
	brne L477
X252:
	.dbline 1098
; 				 	surround3dbattn1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _surround3dbattn1,R2
L477:
	.dbline 1099
; 				 if (extended_bitstream_request_rec == chF)
	lds R24,_extended_bitstream_request_rec
	cpi R24,70
	brne L480
X253:
	.dbline 1100
; 				 	surround90phase1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _surround90phase1,R2
L480:
	.dbline 1103
; 				 					
; 				 //refresh = YES;
; 				 }
L404:
	.dbline 1105
; 				 
; 			  if (mode_select1 != mode){
	lds R2,_mode
	lds R3,_mode_select1
	cp R3,R2
	breq L483
X254:
	.dbline 1105
	.dbline 1106
; 			  	 uart_byte0 = SETUP_COM;
	ldi R24,5
	sts _uart_byte0,R24
	.dbline 1107
; 				 }
L483:
	.dbline 1108
; 			  if (format1 != format){
	lds R2,_format
	lds R3,_format1
	cp R3,R2
	breq L485
X255:
	.dbline 1108
	.dbline 1109
; 			  	 format = format1;
	mov R2,R3
	sts _format,R2
	.dbline 1110
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 1111
; 				 }
L485:
	.dbline 1112
; 			  if ((command3 == rx_buffer[5]) && (dialnorm1 != dialnorm)){ // command3 is the program number
	lds R2,_rx_buffer+5
	lds R3,_command3
	cp R3,R2
	brne L487
X256:
	lds R2,_dialnorm
	lds R3,_dialnorm1
	cp R3,R2
	breq L487
X257:
	.dbline 1112
	.dbline 1113
; 			  	 dialnorm = dialnorm1;
	mov R2,R3
	sts _dialnorm,R2
	.dbline 1114
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 1115
; 			  	 }
L487:
	.dbline 1116
; 			  if (configuration1 != configuration){
	lds R2,_configuration
	lds R3,_configuration1
	cp R3,R2
	breq L490
X258:
	.dbline 1116
	.dbline 1117
; 			  	 configuration = configuration1;
	mov R2,R3
	sts _configuration,R2
	.dbline 1118
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 1119
; 			  	 }
L490:
	.dbline 1120
; 			  if (mixlevel1 != mixlevel){
	lds R2,_mixlevel
	lds R3,_mixlevel1
	cp R3,R2
	breq L492
X259:
	.dbline 1120
	.dbline 1121
; 			  	 mixlevel = mixlevel1;
	mov R2,R3
	sts _mixlevel,R2
	.dbline 1122
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 1123
; 			  	 }
L492:
	.dbline 1124
; 			  if (frame_rate1 != frame_rate){
	lds R2,_frame_rate
	lds R3,_frame_rate1
	cp R3,R2
	breq L494
X260:
	.dbline 1124
	.dbline 1125
; 			  	 frame_rate = frame_rate1;
	mov R2,R3
	sts _frame_rate,R2
	.dbline 1126
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 1127
; 			  	 }
L494:
	.dbline 1128
; 			  if (data_rate1 != data_rate){
	lds R2,_data_rate
	lds R3,_data_rate1
	cp R3,R2
	breq L496
X261:
	.dbline 1128
	.dbline 1129
; 			  	 data_rate = data_rate1;
	mov R2,R3
	sts _data_rate,R2
	.dbline 1130
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 1131
; 			  	 }
L496:
	.dbline 1132
; 			  if (dolbybitstream1 != dolbybitstream){
	lds R2,_dolbybitstream
	lds R3,_dolbybitstream1
	cp R3,R2
	breq L498
X262:
	.dbline 1132
	.dbline 1133
; 			  	 dolbybitstream = dolbybitstream1;
	mov R2,R3
	sts _dolbybitstream,R2
	.dbline 1134
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 1135
; 				 }
L498:
	.dbline 1136
; 			  if (dolbysurround1 != dolbysurround){
	lds R2,_dolbysurround
	lds R3,_dolbysurround1
	cp R3,R2
	breq L500
X263:
	.dbline 1136
	.dbline 1137
; 			  	 dolbysurround = dolbysurround1;
	mov R2,R3
	sts _dolbysurround,R2
	.dbline 1138
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 1139
; 				 }
L500:
	.dbline 1140
; 			  if (centermix1 != centermix){
	lds R2,_centermix
	lds R3,_centermix1
	cp R3,R2
	breq L502
X264:
	.dbline 1140
	.dbline 1141
; 			  	 centermix = centermix1;
	mov R2,R3
	sts _centermix,R2
	.dbline 1142
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 1143
; 				 }
L502:
	.dbline 1144
; 			  if (surroundmix1 != surroundmix){
	lds R2,_surroundmix
	lds R3,_surroundmix1
	cp R3,R2
	breq L504
X265:
	.dbline 1144
	.dbline 1145
; 			  	 surroundmix = surroundmix1;
	mov R2,R3
	sts _surroundmix,R2
	.dbline 1146
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 1147
; 				 }
L504:
	.dbline 1148
; 			  if (rfovermodulation1 != rfovermodulation){
	lds R2,_rfovermodulation
	lds R3,_rfovermodulation1
	cp R3,R2
	breq L506
X266:
	.dbline 1148
	.dbline 1149
; 			  	 rfovermodulation = rfovermodulation1;
	mov R2,R3
	sts _rfovermodulation,R2
	.dbline 1150
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 1151
; 				 }
L506:
	.dbline 1152
; 			  if (begingain1 != begingain){
	lds R2,_begingain
	lds R3,_begingain1
	cp R3,R2
	breq L508
X267:
	.dbline 1152
	.dbline 1153
; 			  	 begingain = begingain1;
	mov R2,R3
	sts _begingain,R2
	.dbline 1154
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 1155
; 				 }
L508:
	.dbline 1156
; 			  if (endgain1 != endgain){
	lds R2,_endgain
	lds R3,_endgain1
	cp R3,R2
	breq L510
X268:
	.dbline 1156
	.dbline 1157
; 			  	 endgain = endgain1;
	mov R2,R3
	sts _endgain,R2
	.dbline 1158
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 1159
; 				 }
L510:
	.dbline 1160
; 			  if (roomtype1 != roomtype){
	lds R2,_roomtype
	lds R3,_roomtype1
	cp R3,R2
	breq L512
X269:
	.dbline 1160
	.dbline 1161
; 			  	 roomtype = roomtype1;
	mov R2,R3
	sts _roomtype,R2
	.dbline 1162
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 1163
; 				 }
L512:
	.dbline 1164
;               if (samplerate1 != samplerate){
	lds R2,_samplerate
	lds R3,_samplerate1
	cp R3,R2
	breq L514
X270:
	.dbline 1164
	.dbline 1165
; 			  	 samplerate = samplerate1;
	mov R2,R3
	sts _samplerate,R2
	.dbline 1166
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 1167
; 				 }
L514:
	.dbline 1169
; 			  
; 			  if (bitdepth1 != bitdepth){
	lds R2,_bitdepth
	lds R3,_bitdepth1
	cp R3,R2
	breq L516
X271:
	.dbline 1169
	.dbline 1170
; 			  	 bitdepth = bitdepth1;
	mov R2,R3
	sts _bitdepth,R2
	.dbline 1171
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 1172
; 				 }	 	
L516:
	.dbline 1174
; 				
; 			  if (ltrtsurround1 != ltrtsurround){
	lds R2,_ltrtsurround
	lds R3,_ltrtsurround1
	cp R3,R2
	breq L518
X272:
	.dbline 1174
	.dbline 1175
; 			  	 ltrtsurround = ltrtsurround1;
	mov R2,R3
	sts _ltrtsurround,R2
	.dbline 1176
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 1177
; 				 }	 	
L518:
	.dbline 1179
; 			  
; 			  if (ltrtcenter1 != ltrtcenter){
	lds R2,_ltrtcenter
	lds R3,_ltrtcenter1
	cp R3,R2
	breq L520
X273:
	.dbline 1179
	.dbline 1180
; 			  	 ltrtcenter = ltrtcenter1;
	mov R2,R3
	sts _ltrtcenter,R2
	.dbline 1181
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 1182
; 				 }
L520:
	.dbline 1184
; 				
; 			  if (stereodownmix1 != stereodownmix){
	lds R2,_stereodownmix
	lds R3,_stereodownmix1
	cp R3,R2
	breq L522
X274:
	.dbline 1184
	.dbline 1185
; 			  	 stereodownmix = stereodownmix1;
	mov R2,R3
	sts _stereodownmix,R2
	.dbline 1186
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 1187
; 				 }
L522:
	.dbline 1189
; 			  
; 			  if (lorocenter1 != lorocenter){
	lds R2,_lorocenter
	lds R3,_lorocenter1
	cp R3,R2
	breq L524
X275:
	.dbline 1189
	.dbline 1190
; 			  	 lorocenter = lorocenter1;
	mov R2,R3
	sts _lorocenter,R2
	.dbline 1191
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 1192
; 				 }
L524:
	.dbline 1194
; 			  
; 			  if (lorosurround1 != lorosurround){
	lds R2,_lorosurround
	lds R3,_lorosurround1
	cp R3,R2
	breq L526
X276:
	.dbline 1194
	.dbline 1195
; 			  	 lorosurround = lorosurround1;
	mov R2,R3
	sts _lorosurround,R2
	.dbline 1196
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 1197
; 				 }
L526:
	.dbline 1199
; 			  
; 			  if (dolbysurroundex1 != dolbysurroundex){
	lds R2,_dolbysurroundex
	lds R3,_dolbysurroundex1
	cp R3,R2
	breq L528
X277:
	.dbline 1199
	.dbline 1200
; 			  	 dolbysurroundex = dolbysurroundex1;
	mov R2,R3
	sts _dolbysurroundex,R2
	.dbline 1201
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 1202
; 				 }
L528:
	.dbline 1204
; 			  
; 			  if (dolbyheadphone1 != dolbyheadphone){
	lds R2,_dolbyheadphone
	lds R3,_dolbyheadphone1
	cp R3,R2
	breq L530
X278:
	.dbline 1204
	.dbline 1205
; 			  	 dolbyheadphone = dolbyheadphone1;
	mov R2,R3
	sts _dolbyheadphone,R2
	.dbline 1206
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 1207
; 				 }	 	
L530:
	.dbline 1209
; 			  
; 			  if (adconverter1 != adconverter){
	lds R2,_adconverter
	lds R3,_adconverter1
	cp R3,R2
	breq L532
X279:
	.dbline 1209
	.dbline 1210
; 			  	 adconverter = adconverter1;
	mov R2,R3
	sts _adconverter,R2
	.dbline 1211
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 1212
; 				 }
L532:
	.dbline 1214
; 				
; 			  if (dynamicrange1 != dynamicrange){
	lds R2,_dynamicrange
	lds R3,_dynamicrange1
	cp R3,R2
	breq L534
X280:
	.dbline 1214
	.dbline 1215
; 			  	 dynamicrange = dynamicrange1;
	mov R2,R3
	sts _dynamicrange,R2
	.dbline 1216
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 1217
; 				 }
L534:
	.dbline 1219
; 			  
; 			  if (compression1 != compression){
	lds R2,_compression
	lds R3,_compression1
	cp R3,R2
	breq L536
X281:
	.dbline 1219
	.dbline 1220
; 			  	 compression = compression1;
	mov R2,R3
	sts _compression,R2
	.dbline 1221
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 1222
; 				 }
L536:
	.dbline 1224
; 			  
; 			  if (originalbitstream1 != originalbitstream){
	lds R2,_originalbitstream
	lds R3,_originalbitstream1
	cp R3,R2
	breq L538
X282:
	.dbline 1224
	.dbline 1225
; 			  	 originalbitstream = originalbitstream1;
	mov R2,R3
	sts _originalbitstream,R2
	.dbline 1226
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 1227
; 				 }
L538:
	.dbline 1229
; 			  
; 			  if (copyright1 != copyright){
	lds R2,_copyright
	lds R3,_copyright1
	cp R3,R2
	breq L540
X283:
	.dbline 1229
	.dbline 1230
; 			  	 copyright = copyright1;
	mov R2,R3
	sts _copyright,R2
	.dbline 1231
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 1232
; 				 }
L540:
	.dbline 1234
; 			  
; 			  if (dchighpass1 != dchighpass){
	lds R2,_dchighpass
	lds R3,_dchighpass1
	cp R3,R2
	breq L542
X284:
	.dbline 1234
	.dbline 1235
; 			  	 dchighpass = dchighpass1;
	mov R2,R3
	sts _dchighpass,R2
	.dbline 1236
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 1237
; 				 }	 	
L542:
	.dbline 1239
; 			  
; 			  if (bandwidthlowpass1 != bandwidthlowpass){
	lds R2,_bandwidthlowpass
	lds R3,_bandwidthlowpass1
	cp R3,R2
	breq L544
X285:
	.dbline 1239
	.dbline 1240
; 			  	 bandwidthlowpass = bandwidthlowpass1;
	mov R2,R3
	sts _bandwidthlowpass,R2
	.dbline 1241
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 1242
; 				 }
L544:
	.dbline 1244
; 				
; 			  if (lfelowpass1 != lfelowpass){
	lds R2,_lfelowpass
	lds R3,_lfelowpass1
	cp R3,R2
	breq L546
X286:
	.dbline 1244
	.dbline 1245
; 			  	 lfelowpass = lfelowpass1;
	mov R2,R3
	sts _lfelowpass,R2
	.dbline 1246
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 1247
; 				 }
L546:
	.dbline 1249
; 			  
; 			  if (surround3dbattn1 != surround3dbattn){
	lds R2,_surround3dbattn
	lds R3,_surround3dbattn1
	cp R3,R2
	breq L548
X287:
	.dbline 1249
	.dbline 1250
; 			  	 surround3dbattn = surround3dbattn1;
	mov R2,R3
	sts _surround3dbattn,R2
	.dbline 1251
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 1252
; 				 }
L548:
	.dbline 1254
; 			  
; 			  if (surround90phase1 != surround90phase){
	lds R2,_surround90phase
	lds R3,_surround90phase1
	cp R3,R2
	breq L553
X288:
	.dbline 1254
	.dbline 1255
; 			  	 surround90phase = surround90phase1;
	mov R2,R3
	sts _surround90phase,R2
	.dbline 1256
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 1257
; 				 }
	xjmp L553
L552:
	.dbline 1259
; 			  
; 			  while (i < RX_BUFFER){
	.dbline 1260
; 			 	   rx_buffer[i] = 0;
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1261
; 				   i++;
	inc R20
	.dbline 1262
; 				   }
L553:
	.dbline 1259
	cpi R20,19
	brlo L552
X289:
	.dbline 1263
; 			  }
	xjmp L389
L390:
	.dbline 1265
; 	   
; 	   else if ((rx_buffer[0] == chA) && (rx_buffer[2] == chB) && (rx_buffer[4] == chI)){  
	lds R24,_rx_buffer
	cpi R24,65
	breq X311
	xjmp L555
X311:
X290:
	lds R24,_rx_buffer+2
	cpi R24,66
	brne L555
X291:
	lds R24,_rx_buffer+4
	cpi R24,73
	brne L555
X292:
	.dbline 1265
	.dbline 1266
; 		   	  format1 = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _format1,R2
	.dbline 1267
; 			  configuration1 = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _configuration1,R2
	.dbline 1268
; 			  reference_lock = rx_buffer[5] - 0x30;
	lds R24,_rx_buffer+5
	subi R24,48
	sts _reference_lock,R24
	.dbline 1269
; 			  if (format1 != format){
	lds R2,_format
	lds R3,_format1
	cp R3,R2
	breq L562
X293:
	.dbline 1269
	.dbline 1270
; 			  	 format = format1;
	mov R2,R3
	sts _format,R2
	.dbline 1271
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 1272
; 				 }
L562:
	.dbline 1273
; 			  if (configuration1 != configuration){
	lds R2,_configuration
	lds R3,_configuration1
	cp R3,R2
	breq L567
X294:
	.dbline 1273
	.dbline 1274
; 			  	 configuration = configuration1;
	mov R2,R3
	sts _configuration,R2
	.dbline 1275
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 1276
; 			  	 }
	xjmp L567
L566:
	.dbline 1278
; 			  
; 			  while (i < RX_BUFFER){
	.dbline 1279
; 			 	   rx_buffer[i] = 0;
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1280
; 				   i++;
	inc R20
	.dbline 1281
; 				   }
L567:
	.dbline 1278
	cpi R20,19
	brlo L566
X295:
	.dbline 1282
; 			  }
	xjmp L389
L555:
	.dbline 1300
; 	   /*else if ((rx_buffer[0] == chA) && (rx_buffer[2] == chB) && (rx_buffer[4] == chC)){  
; 		   	  format1 = rx_buffer[1];
; 			  configuration1 = rx_buffer[3];
; 			  dialnorm1 = rx_buffer[6];
; 			  if (format1 != format){
; 			  	 format = format1;
; 				 refresh = YES;
; 				 }
; 			  if ((command3 == rx_buffer[5]) && (dialnorm1 != dialnorm)){ // command3 is the program number
; 			  	 dialnorm = dialnorm1;
; 				 refresh = YES;
; 			  	 }
; 			  if (configuration1 != configuration){
; 			  	 configuration = configuration1;
; 				 refresh = YES;
; 			  	 }
; 			  }*/
; 		else{
	.dbline 1301
; 			 uart_received_POUND0 = NO;
	clr R2
	sts _uart_received_POUND0,R2
	.dbline 1302
; 	   		 uart_received_DOLLAR0 = NO;
	sts _uart_received_DOLLAR0,R2
	.dbline 1303
; 	   		 uart_sort_data0 = NO;
	sts _uart_sort_data0,R2
	.dbline 1304
; 			 rx_index_temp0 = 0;
	sts _rx_index_temp0,R2
	xjmp L570
L569:
	.dbline 1306
; 	    	 
; 			 while (i < RX_BUFFER){
	.dbline 1307
; 			 	   rx_buffer[i] = 0;
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 1308
; 				   i++;
	inc R20
	.dbline 1309
; 				   }
L570:
	.dbline 1306
	cpi R20,19
	brlo L569
X296:
	.dbline 1310
; 			 }
	.dbline 1312
; 		
; 		}
	xjmp L389
L388:
	.dbline 1314
; 		
; 	  else if (uart_received_POUND0 != YES){
	lds R24,_uart_received_POUND0
	cpi R24,1
	breq L572
X297:
	.dbline 1314
	.dbline 1315
; 	   uart_received_POUND0 = NO;
	clr R2
	sts _uart_received_POUND0,R2
	.dbline 1316
; 	   uart_received_DOLLAR0 = NO;
	sts _uart_received_DOLLAR0,R2
	.dbline 1317
; 	   uart_sort_data0 = NO;
	sts _uart_sort_data0,R2
	.dbline 1318
; 	   rx_index_temp0 = 0;
	sts _rx_index_temp0,R2
	.dbline 1319
; 	   }
L572:
L389:
	.dbline 1320
; 	}
L373:
	.dbline -2
L371:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r index2 10 c
	.dbsym r i 20 c
	.dbsym r data_buffer 16 pc
	.dbend
	.dbfunc e UART0_com_check _UART0_com_check fV
	.even
_UART0_com_check::
	.dbline -1
	.dbline 1324
; }
; /***************************************************************/
; void UART0_com_check(void)
; {
	.dbline 1325
;  	if (com_counter0 != Communication_Counter)
	lds R24,_com_counter0
	lds R25,_com_counter0+1
	cpi R24,112
	ldi R30,23
	cpc R25,R30
	breq L575
X312:
	.dbline 1326
; 	   com_counter0++;
	adiw R24,1
	sts _com_counter0+1,R25
	sts _com_counter0,R24
	xjmp L576
L575:
	.dbline 1327
; 	else{
	.dbline 1328
; 	   com_counter0 = 0;	   //start the com counter
	clr R2
	clr R3
	sts _com_counter0+1,R3
	sts _com_counter0,R2
	.dbline 1329
; 	   information_refresh = YES;
	ldi R24,1
	sts _information_refresh,R24
	.dbline 1332
; 	   //uart_tx_data0 = 0;
; 	   //uart_received_DOLLAR0 = YES;
; 	   SIEMENS8_lcd_display1(no_com0);
	ldi R16,<_no_com0
	ldi R17,>_no_com0
	xcall _SIEMENS8_lcd_display1
	.dbline 1333
; 	   }
L576:
	.dbline -2
L574:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART1_transmit_counter _UART1_transmit_counter fV
	.even
_UART1_transmit_counter::
	.dbline -1
	.dbline 1337
; } 
; /***************************************************************/
; void UART1_transmit_counter(void)
; {
	.dbline 1338
;  if (data_available1 == YES){
	lds R24,_data_available1
	cpi R24,1
	breq X322
	xjmp L578
X322:
X313:
	.dbline 1338
	.dbline 1339
;  	if (transmit_counter1 != Transmit_Counter)
	lds R24,_transmit_counter1
	lds R25,_transmit_counter1+1
	cpi R24,25
	ldi R30,0
	cpc R25,R30
	breq L580
X314:
	.dbline 1340
; 	   transmit_counter1++;
	adiw R24,1
	sts _transmit_counter1+1,R25
	sts _transmit_counter1,R24
	xjmp L581
L580:
	.dbline 1341
; 	else{
	.dbline 1342
; 	   transmit_counter1 = 0;	   //start the transmit counter
	clr R2
	clr R3
	sts _transmit_counter1+1,R3
	sts _transmit_counter1,R2
	.dbline 1343
; 	   com_counter1 = 0;
	sts _com_counter1+1,R3
	sts _com_counter1,R2
	.dbline 1344
; 	   if (uart_byte1 == 0){
	lds R2,_uart_byte1
	tst R2
	brne L582
X315:
	.dbline 1344
	.dbline 1346
; 	   	  //PORTD |= 0x10; 	   	   // turn on transmit mode
; 	   	  UART1_transmit(sdi_data_out1);
	lds R16,_sdi_data_out1
	xcall _UART1_transmit
	.dbline 1347
; 		  uart_byte1 = 1;
	ldi R24,1
	sts _uart_byte1,R24
	.dbline 1348
; 		  }
	xjmp L583
L582:
	.dbline 1350
; 	   
; 	   else if (uart_byte1 == 1){
	lds R24,_uart_byte1
	cpi R24,1
	brne L584
X316:
	.dbline 1350
	.dbline 1351
; 	   	  if (sdi_check == 0)
	lds R2,_sdi_check
	tst R2
	brne L586
X317:
	.dbline 1352
; 		  	 UART1_transmit(SDI_BOARD_AVAILABLE);
	ldi R16,8
	xcall _UART1_transmit
	xjmp L587
L586:
	.dbline 1354
; 		  else
; 		  	 UART1_transmit(sdi_data_out2);
	lds R16,_sdi_data_out2
	xcall _UART1_transmit
L587:
	.dbline 1361
; 		  
; 		  //while ((UCSR1A & 0x20) == 0)	  // UDRE0 is bit 5, buffer is empty?
; 		  //		;
; 		  
; 		  //wait_ms(15);
; 		  //PORTD &= ~0x10; 	   	   // turn off transmit mode
; 	      uart_byte1 = 0;
	clr R2
	sts _uart_byte1,R2
	.dbline 1362
; 		  data_available1 = NO;
	sts _data_available1,R2
	.dbline 1364
; 		  
; 		  if (sdi_check == 0){
	lds R2,_sdi_check
	tst R2
	brne L588
X318:
	.dbline 1364
	.dbline 1365
; 		  	 sdi_check_counter++;
	lds R24,_sdi_check_counter
	subi R24,255    ; addi 1
	sts _sdi_check_counter,R24
	.dbline 1366
; 		  	 if (sdi_check_counter == 10){
	cpi R24,10
	brne L590
X319:
	.dbline 1366
	.dbline 1367
; 			 	sdi_check = 1;
	ldi R24,1
	sts _sdi_check,R24
	.dbline 1368
; 				if (analog_available == YES)
	lds R24,_analog_available
	cpi R24,1
	brne L592
X320:
	.dbline 1369
; 				   audio_source_max = ANALOG;
	ldi R24,3
	sts _audio_source_max,R24
	xjmp L593
L592:
	.dbline 1371
; 				else
; 					audio_source_max = AES110;
	ldi R24,2
	sts _audio_source_max,R24
L593:
	.dbline 1372
; 				uart_byte1 = 3;
	ldi R24,3
	sts _uart_byte1,R24
	.dbline 1373
; 				sdi_available = NO;
	clr R2
	sts _sdi_available,R2
	.dbline 1374
; 				if (source > AES110)
	ldi R24,2
	lds R2,_source
	cp R24,R2
	brsh L594
X321:
	.dbline 1375
; 				   source = AES75;
	ldi R24,1
	sts _source,R24
L594:
	.dbline 1376
; 				}	
L590:
	.dbline 1377
; 		  	 }
L588:
	.dbline 1378
; 		  }
L584:
L583:
	.dbline 1380
; 
; 		}
L581:
	.dbline 1381
; 	}
L578:
	.dbline -2
L577:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART1_receive _UART1_receive fc
;          dummy -> R12
;              i -> R10
	.even
_UART1_receive::
	st -y,R10
	st -y,R12
	.dbline -1
	.dbline 1385
; }
; /****************************************************************/
; unsigned char UART1_receive(void)
; {
	.dbline 1390
;  unsigned char i;
;  unsigned char dummy;
;  
; 	/* wait for data to be recieved */
; 	if ((UCSR1A & 0x80) != 0){	//RXC0 is bit 7
	lds R2,155
	sbrs R2,7
	rjmp L597
X323:
	.dbline 1390
	.dbline 1392
; 		/* get and return received data from buffer */
; 		if ((UCSR1A & 0x1C) == 0){ //Checking for Parity, Framing and Buffer Errors
	lds R24,155
	andi R24,28
	brne L599
X324:
	.dbline 1392
	.dbline 1393
; 		   i = UDR1;
	lds R10,156
	.dbline 1394
; 		   uart_received1++;
	lds R24,_uart_received1
	subi R24,255    ; addi 1
	sts _uart_received1,R24
	.dbline 1396
; 		   //SIEMENS8_lcd_display1(com_good);
; 		   com_counter1 = 0;
	clr R2
	clr R3
	sts _com_counter1+1,R3
	sts _com_counter1,R2
	.dbline 1397
; 		   }
	xjmp L600
L599:
	.dbline 1398
; 		else{
	.dbline 1399
; 			dummy = UDR1;
	lds R12,156
	.dbline 1401
; 			//SIEMENS8_lcd_display1(error);
; 			UART1_RX_RESET();			//restart UART0 receiver
	xcall _UART1_RX_RESET
	.dbline 1402
; 			}
L600:
	.dbline 1403
; 	}
L597:
	.dbline 1404
;  return i;
	mov R16,R10
	.dbline -2
L596:
	.dbline 0 ; func end
	ld R12,y+
	ld R10,y+
	ret
	.dbsym r dummy 12 c
	.dbsym r i 10 c
	.dbend
	.dbfunc e UART1_transmit _UART1_transmit fV
;           data -> R16
	.even
_UART1_transmit::
	.dbline -1
	.dbline 1408
; }
; /****************************************************************/
; void UART1_transmit(unsigned char data)
; {
	.dbline 1409
;  if ((UCSR1A & 0x20) != 0){	  // UDRE0 is bit 5, buffer is empty?
	lds R2,155
	sbrs R2,5
	rjmp L602
X325:
	.dbline 1409
	.dbline 1410
; 	UDR1 = data;
	sts 156,R16
	.dbline 1412
; 	//uart_tx_data1++;
; 	}
L602:
	.dbline -2
L601:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 c
	.dbend
	.dbfunc e UART1_RX_RESET _UART1_RX_RESET fV
	.even
_UART1_RX_RESET::
	.dbline -1
	.dbline 1416
; }
; /****************************************************************/
; void UART1_RX_RESET(void)
; {
	.dbline 1417
;  UCSR1B &= ~0x10;			//disable RXEN
	lds R24,154
	andi R24,239
	sts 154,R24
	.dbline 1418
;  wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 1419
;  UCSR1B |= 0x10;			//enable RXEN
	lds R24,154
	ori R24,16
	sts 154,R24
	.dbline -2
L604:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART1_translate _UART1_translate fV
;          data1 -> R16
	.even
_UART1_translate::
	st -y,R20
	.dbline -1
	.dbline 1423
; }		
; /*************************************************************/
; void UART1_translate(unsigned char data1)
; {
	.dbline 1424
;  if ((data_available1 == NO) && (sdi_check == 0)){
	lds R2,_data_available1
	tst R2
	brne L606
X326:
	lds R2,_sdi_check
	tst R2
	brne L606
X327:
	.dbline 1424
	.dbline 1425
;   	if (uart_received1 != 0){
	lds R2,_uart_received1
	tst R2
	brne X526
	xjmp L607
X526:
X328:
	.dbline 1425
	.dbline 1426
;  	   data_available1 = YES;
	ldi R24,1
	sts _data_available1,R24
	.dbline 1427
; 	   uart_received1 = 0;
	clr R2
	sts _uart_received1,R2
	.dbline 1429
; 
;    	   if ((data1 & 0xE0) != 0){
	mov R24,R16
	andi R24,224
	brne X527
	xjmp L607
X527:
X329:
	.dbline 1429
	.dbline 1430
; 		 sdi_check = 1;	 // sdi board is available
	ldi R24,1
	sts _sdi_check,R24
	.dbline 1432
; //Ali-Rem  		 audio_source_max = SDI34;
;  		 audio_source_max = SDI78; //Ali-Add
	ldi R24,7
	sts _audio_source_max,R24
	.dbline 1433
; 		 sdi_available = YES;
	ldi R24,1
	sts _sdi_available,R24
	.dbline 1434
; 		 }
	.dbline 1435
; 	   }
	.dbline 1436
;     }
	xjmp L607
L606:
	.dbline 1438
;  
;   else if (uart_received1 != 0){
	lds R2,_uart_received1
	tst R2
	brne X528
	xjmp L612
X528:
X330:
	.dbline 1438
	.dbline 1439
;       data_available1 = YES;
	ldi R24,1
	sts _data_available1,R24
	.dbline 1440
; 	  uart_received1 = 0;
	clr R2
	sts _uart_received1,R2
	.dbline 1442
; 	  
; 	  if ((data1 & BIT6) == 0){
	sbrc R16,6
	rjmp L614
X331:
	.dbline 1442
	.dbline 1443
; 	   	 if (HD_SD == SD)
	lds R24,_HD_SD
	cpi R24,1
	brne L616
X332:
	.dbline 1444
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
L616:
	.dbline 1445
; 		 HD_SD = HD;
	clr R2
	sts _HD_SD,R2
	.dbline 1446
; 		 }
	xjmp L615
L614:
	.dbline 1447
; 	  else{
	.dbline 1448
; 	   	 if (HD_SD == HD)
	lds R2,_HD_SD
	tst R2
	brne L618
X333:
	.dbline 1449
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
L618:
	.dbline 1450
; 		 HD_SD = SD;
	ldi R24,1
	sts _HD_SD,R24
	.dbline 1451
; 		 }
L615:
	.dbline 1453
; 	   
; 	  if ((data1 & SDI_CARRIER_MASK) == 0){
	sbrc R16,1
	rjmp L620
X334:
	.dbline 1453
	.dbline 1454
; 	   	 if (sdi_carrier_lock == NO)
	lds R2,_sdi_carrier_lock
	tst R2
	brne L622
X335:
	.dbline 1455
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
L622:
	.dbline 1456
; 		 sdi_carrier_lock = YES;
	ldi R24,1
	sts _sdi_carrier_lock,R24
	.dbline 1457
; 		 }
	xjmp L621
L620:
	.dbline 1458
; 	  else{
	.dbline 1459
; 	   	 if (sdi_carrier_lock == YES)
	lds R24,_sdi_carrier_lock
	cpi R24,1
	brne L624
X336:
	.dbline 1460
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
L624:
	.dbline 1461
; 		 sdi_carrier_lock = NO;
	clr R2
	sts _sdi_carrier_lock,R2
	.dbline 1462
; 		 }
L621:
	.dbline 1464
; 	   
; 	  if ((data1 & SDI_AUDIO_MASK) == 0){
	sbrc R16,0
	rjmp L626
X337:
	.dbline 1464
	.dbline 1465
; 	  	 if (sdi_audio_lock == NO)
	lds R2,_sdi_audio_lock
	tst R2
	brne L628
X338:
	.dbline 1466
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
L628:
	.dbline 1467
; 	   	 sdi_audio_lock = YES;
	ldi R24,1
	sts _sdi_audio_lock,R24
	.dbline 1468
; 		 }
	xjmp L613
L626:
	.dbline 1469
; 	  else{
	.dbline 1470
; 	   	 if (sdi_audio_lock == YES)
	lds R24,_sdi_audio_lock
	cpi R24,1
	brne L630
X339:
	.dbline 1471
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
L630:
	.dbline 1472
; 		 sdi_audio_lock = NO;
	clr R2
	sts _sdi_audio_lock,R2
	.dbline 1473
; 	   	 }
	.dbline 1474
;    	  }
	xjmp L613
L612:
	.dbline 1476
; 
;  else{
	.dbline 1477
;  	sdi_data_out2 = 0x70; 
	ldi R24,112
	sts _sdi_data_out2,R24
	.dbline 1478
; 	if (sdi_check != 0){
	lds R2,_sdi_check
	tst R2
	brne X529
	xjmp L632
X529:
X340:
	.dbline 1478
	.dbline 1479
;        if (mode == MODE2){
	lds R24,_mode
	cpi R24,2
	breq X530
	xjmp L634
X530:
X341:
	.dbline 1479
	.dbline 1480
; 	      if ((source == SDI12) && (input_number == NO1))
	lds R24,_source
	cpi R24,4
	brne L636
X342:
	lds R24,_input_number
	cpi R24,49
	brne L636
X343:
	.dbline 1481
; 	   	  	 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L633
L636:
	.dbline 1482
; 	      else if ((source == SDI12) && (input_number == NO2))
	lds R24,_source
	cpi R24,4
	brne L638
X344:
	lds R24,_input_number
	cpi R24,50
	brne L638
X345:
	.dbline 1483
; 	   	  	 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L633
L638:
	.dbline 1484
; 	   	  else if ((source == SDI12) && (input_number == NO3))
	lds R24,_source
	cpi R24,4
	brne L640
X346:
	lds R24,_input_number
	cpi R24,51
	brne L640
X347:
	.dbline 1486
; 	   	  	 //sdi_data_out1 = 0xF0 | SDI_SOURCE3;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L633
L640:
	.dbline 1488
; 			 
; 	   	  else if ((source == SDI12) && (input_number == NO4))
	lds R24,_source
	cpi R24,4
	brne L642
X348:
	lds R24,_input_number
	cpi R24,52
	brne L642
X349:
	.dbline 1490
; 	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE3;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L633
L642:
	.dbline 1493
; 			 
; 	   
; 	   	  else if ((source == SDI34) && (input_number == NO1))
	lds R24,_source
	cpi R24,5
	brne L644
X350:
	lds R24,_input_number
	cpi R24,49
	brne L644
X351:
	.dbline 1494
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L633
L644:
	.dbline 1495
; 	   	  else if ((source == SDI34) && (input_number == NO2))
	lds R24,_source
	cpi R24,5
	brne L646
X352:
	lds R24,_input_number
	cpi R24,50
	brne L646
X353:
	.dbline 1496
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L633
L646:
	.dbline 1497
; 	   	  else if ((source == SDI34) && (input_number == NO3))
	lds R24,_source
	cpi R24,5
	brne L648
X354:
	lds R24,_input_number
	cpi R24,51
	brne L648
X355:
	.dbline 1499
; 	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE7;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L633
L648:
	.dbline 1501
; 			 
; 	   	  else if ((source == SDI34) && (input_number == NO4))
	lds R24,_source
	cpi R24,5
	brne L650
X356:
	lds R24,_input_number
	cpi R24,52
	brne L650
X357:
	.dbline 1503
; 	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE7;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L633
L650:
	.dbline 1505
; //Ali-Add Start			 
; 	   	  else if ((source == SDI56) && (input_number == NO1))
	lds R24,_source
	cpi R24,6
	brne L652
X358:
	lds R24,_input_number
	cpi R24,49
	brne L652
X359:
	.dbline 1506
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L633
L652:
	.dbline 1507
; 	   	  else if ((source == SDI56) && (input_number == NO2))
	lds R24,_source
	cpi R24,6
	brne L654
X360:
	lds R24,_input_number
	cpi R24,50
	brne L654
X361:
	.dbline 1508
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L633
L654:
	.dbline 1509
; 	   	  else if ((source == SDI56) && (input_number == NO3))
	lds R24,_source
	cpi R24,6
	brne L656
X362:
	lds R24,_input_number
	cpi R24,51
	brne L656
X363:
	.dbline 1510
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L633
L656:
	.dbline 1511
; 	   	  else if ((source == SDI56) && (input_number == NO4))
	lds R24,_source
	cpi R24,6
	brne L658
X364:
	lds R24,_input_number
	cpi R24,52
	brne L658
X365:
	.dbline 1512
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L633
L658:
	.dbline 1514
; 
; 	   	  else if ((source == SDI78) && (input_number == NO1))
	lds R24,_source
	cpi R24,7
	brne L660
X366:
	lds R24,_input_number
	cpi R24,49
	brne L660
X367:
	.dbline 1515
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	xjmp L633
L660:
	.dbline 1516
; 	   	  else if ((source == SDI78) && (input_number == NO2))
	lds R24,_source
	cpi R24,7
	brne L662
X368:
	lds R24,_input_number
	cpi R24,50
	brne L662
X369:
	.dbline 1517
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	xjmp L633
L662:
	.dbline 1518
; 	   	  else if ((source == SDI78) && (input_number == NO3))
	lds R24,_source
	cpi R24,7
	brne L664
X370:
	lds R24,_input_number
	cpi R24,51
	brne L664
X371:
	.dbline 1519
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	xjmp L633
L664:
	.dbline 1520
; 	   	  else if ((source == SDI78) && (input_number == NO4))
	lds R24,_source
	cpi R24,7
	breq X531
	xjmp L633
X531:
X372:
	lds R24,_input_number
	cpi R24,52
	breq X532
	xjmp L633
X532:
X373:
	.dbline 1521
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	.dbline 1524
; //Ali-Add End */			 
; 			 
; 		  }
	xjmp L633
L634:
	.dbline 1525
; 	   else if ((mode == MODE1) && (source == ASSIGNS)){
	lds R24,_mode
	cpi R24,1
	breq X533
	xjmp L668
X533:
X374:
	lds R2,_source
	tst R2
	breq X534
	xjmp L668
X534:
X375:
	.dbline 1525
	.dbline 1526
; 	   	  if ((assign_source == SDI12) && (assign_input == NO1))
	lds R24,_assign_source
	cpi R24,4
	brne L670
X376:
	lds R24,_assign_input
	cpi R24,49
	brne L670
X377:
	.dbline 1527
; 	   	  	 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L633
L670:
	.dbline 1528
; 	      else if ((assign_source == SDI12) && (assign_input == NO2))
	lds R24,_assign_source
	cpi R24,4
	brne L672
X378:
	lds R24,_assign_input
	cpi R24,50
	brne L672
X379:
	.dbline 1529
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L633
L672:
	.dbline 1530
; 	   	  else if ((assign_source == SDI12) && (assign_input == NO3))
	lds R24,_assign_source
	cpi R24,4
	brne L674
X380:
	lds R24,_assign_input
	cpi R24,51
	brne L674
X381:
	.dbline 1531
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L633
L674:
	.dbline 1532
; 	   	  else if ((assign_source == SDI12) && (assign_input == NO4))
	lds R24,_assign_source
	cpi R24,4
	brne L676
X382:
	lds R24,_assign_input
	cpi R24,52
	brne L676
X383:
	.dbline 1533
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L633
L676:
	.dbline 1535
; 	   
; 	   	  else if ((assign_source == SDI34) && (assign_input == NO1))
	lds R24,_assign_source
	cpi R24,5
	brne L678
X384:
	lds R24,_assign_input
	cpi R24,49
	brne L678
X385:
	.dbline 1536
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L633
L678:
	.dbline 1537
; 	   	  else if ((assign_source == SDI34) && (assign_input == NO2))
	lds R24,_assign_source
	cpi R24,5
	brne L680
X386:
	lds R24,_assign_input
	cpi R24,50
	brne L680
X387:
	.dbline 1538
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L633
L680:
	.dbline 1539
; 	   	  else if ((assign_source == SDI34) && (assign_input == NO3))
	lds R24,_assign_source
	cpi R24,5
	brne L682
X388:
	lds R24,_assign_input
	cpi R24,51
	brne L682
X389:
	.dbline 1540
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L633
L682:
	.dbline 1541
; 	   	  else if ((assign_source == SDI34) && (assign_input == NO4))
	lds R24,_assign_source
	cpi R24,5
	brne L684
X390:
	lds R24,_assign_input
	cpi R24,52
	brne L684
X391:
	.dbline 1542
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L633
L684:
	.dbline 1544
; //Ali-Add Start
; 	   	  else if ((assign_source == SDI56) && (assign_input == NO1))
	lds R24,_assign_source
	cpi R24,6
	brne L686
X392:
	lds R24,_assign_input
	cpi R24,49
	brne L686
X393:
	.dbline 1545
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L633
L686:
	.dbline 1546
; 	   	  else if ((assign_source == SDI56) && (assign_input == NO2))
	lds R24,_assign_source
	cpi R24,6
	brne L688
X394:
	lds R24,_assign_input
	cpi R24,50
	brne L688
X395:
	.dbline 1547
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L633
L688:
	.dbline 1548
; 	   	  else if ((assign_source == SDI56) && (assign_input == NO3))
	lds R24,_assign_source
	cpi R24,6
	brne L690
X396:
	lds R24,_assign_input
	cpi R24,51
	brne L690
X397:
	.dbline 1549
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L633
L690:
	.dbline 1550
; 	   	  else if ((assign_source == SDI56) && (assign_input == NO4))
	lds R24,_assign_source
	cpi R24,6
	brne L692
X398:
	lds R24,_assign_input
	cpi R24,52
	brne L692
X399:
	.dbline 1551
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L633
L692:
	.dbline 1553
; 
; 	   	  else if ((assign_source == SDI78) && (assign_input == NO1))
	lds R24,_assign_source
	cpi R24,7
	brne L694
X400:
	lds R24,_assign_input
	cpi R24,49
	brne L694
X401:
	.dbline 1554
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	xjmp L633
L694:
	.dbline 1555
; 	   	  else if ((assign_source == SDI78) && (assign_input == NO2))
	lds R24,_assign_source
	cpi R24,7
	brne L696
X402:
	lds R24,_assign_input
	cpi R24,50
	brne L696
X403:
	.dbline 1556
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	xjmp L633
L696:
	.dbline 1557
; 	   	  else if ((assign_source == SDI78) && (assign_input == NO3))
	lds R24,_assign_source
	cpi R24,7
	brne L698
X404:
	lds R24,_assign_input
	cpi R24,51
	brne L698
X405:
	.dbline 1558
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	xjmp L633
L698:
	.dbline 1559
; 	   	  else if ((assign_source == SDI78) && (assign_input == NO4))
	lds R24,_assign_source
	cpi R24,7
	breq X535
	xjmp L633
X535:
X406:
	lds R24,_assign_input
	cpi R24,52
	breq X536
	xjmp L633
X536:
X407:
	.dbline 1560
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	.dbline 1562
; //Ali-Add End */			 
; 		  }
	xjmp L633
L668:
	.dbline 1565
; 		  
; //Ali-Rem	   else if ((mode == MODE5) && ((source == SET1_SDI12) || (source == SET1_SDI34))){
; 	   else if ((mode == MODE5) && ((source == SET1_SDI12) || (source == SET1_SDI34) || (source == SET1_SDI56) || (source == SET1_SDI78))){ //Ali-Add
	lds R24,_mode
	cpi R24,5
	breq X537
	xjmp L702
X537:
X408:
	lds R2,_source
	mov R24,R2
	cpi R24,13
	breq L706
X409:
	cpi R24,14
	breq L706
X410:
	cpi R24,15
	breq L706
X411:
	cpi R24,16
	breq X538
	xjmp L702
X538:
X412:
L706:
	.dbline 1565
	.dbline 1566
; 	      if ((source == SET1_SDI12) && (input_number == NO1))
	lds R24,_source
	cpi R24,13
	brne L707
X413:
	lds R24,_input_number
	cpi R24,49
	brne L707
X414:
	.dbline 1567
; 	   	  	 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L633
L707:
	.dbline 1568
; 	      else if ((source == SET1_SDI12) && (input_number == NO2))
	lds R24,_source
	cpi R24,13
	brne L709
X415:
	lds R24,_input_number
	cpi R24,50
	brne L709
X416:
	.dbline 1569
; 	   	  	 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L633
L709:
	.dbline 1570
; 	   	  else if ((source == SET1_SDI12) && (input_number == NO3))
	lds R24,_source
	cpi R24,13
	brne L711
X417:
	lds R24,_input_number
	cpi R24,51
	brne L711
X418:
	.dbline 1572
; 	   	  	 //sdi_data_out1 = 0xF0 | SDI_SOURCE3;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L633
L711:
	.dbline 1574
; 			 
; 	   	  else if ((source == SET1_SDI12) && (input_number == NO4))
	lds R24,_source
	cpi R24,13
	brne L713
X419:
	lds R24,_input_number
	cpi R24,52
	brne L713
X420:
	.dbline 1576
; 	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE3;
; 	   		 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L633
L713:
	.dbline 1578
; 			 
; 	   	  else if ((source == SET1_SDI34) && (input_number == NO1))
	lds R24,_source
	cpi R24,14
	brne L715
X421:
	lds R24,_input_number
	cpi R24,49
	brne L715
X422:
	.dbline 1579
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L633
L715:
	.dbline 1580
; 	   	  else if ((source == SET1_SDI34) && (input_number == NO2))
	lds R24,_source
	cpi R24,14
	brne L717
X423:
	lds R24,_input_number
	cpi R24,50
	brne L717
X424:
	.dbline 1581
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L633
L717:
	.dbline 1582
; 	   	  else if ((source == SET1_SDI34) && (input_number == NO3))
	lds R24,_source
	cpi R24,14
	brne L719
X425:
	lds R24,_input_number
	cpi R24,51
	brne L719
X426:
	.dbline 1584
; 	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE7;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L633
L719:
	.dbline 1585
; 	   	  else if ((source == SET1_SDI34) && (input_number == NO4))
	lds R24,_source
	cpi R24,14
	brne L721
X427:
	lds R24,_input_number
	cpi R24,52
	brne L721
X428:
	.dbline 1587
; 	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE7;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L633
L721:
	.dbline 1589
; //Ali-Add Start			 
; 	   	  else if ((source == SET1_SDI56) && (input_number == NO1))
	lds R24,_source
	cpi R24,15
	brne L723
X429:
	lds R24,_input_number
	cpi R24,49
	brne L723
X430:
	.dbline 1590
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L633
L723:
	.dbline 1591
; 	   	  else if ((source == SET1_SDI56) && (input_number == NO2))
	lds R24,_source
	cpi R24,15
	brne L725
X431:
	lds R24,_input_number
	cpi R24,50
	brne L725
X432:
	.dbline 1592
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L633
L725:
	.dbline 1593
; 	   	  else if ((source == SET1_SDI56) && (input_number == NO3))
	lds R24,_source
	cpi R24,15
	brne L727
X433:
	lds R24,_input_number
	cpi R24,51
	brne L727
X434:
	.dbline 1594
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L633
L727:
	.dbline 1595
; 	   	  else if ((source == SET1_SDI56) && (input_number == NO4))
	lds R24,_source
	cpi R24,15
	brne L729
X435:
	lds R24,_input_number
	cpi R24,52
	brne L729
X436:
	.dbline 1596
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L633
L729:
	.dbline 1598
; 
; 	   	  else if ((source == SET1_SDI78) && (input_number == NO1))
	lds R24,_source
	cpi R24,16
	brne L731
X437:
	lds R24,_input_number
	cpi R24,49
	brne L731
X438:
	.dbline 1599
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	xjmp L633
L731:
	.dbline 1600
; 	   	  else if ((source == SET1_SDI78) && (input_number == NO2))
	lds R24,_source
	cpi R24,16
	brne L733
X439:
	lds R24,_input_number
	cpi R24,50
	brne L733
X440:
	.dbline 1601
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	xjmp L633
L733:
	.dbline 1602
; 	   	  else if ((source == SET1_SDI78) && (input_number == NO3))
	lds R24,_source
	cpi R24,16
	brne L735
X441:
	lds R24,_input_number
	cpi R24,51
	brne L735
X442:
	.dbline 1603
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	xjmp L633
L735:
	.dbline 1604
; 	   	  else if ((source == SET1_SDI78) && (input_number == NO4))
	lds R24,_source
	cpi R24,16
	breq X539
	xjmp L633
X539:
X443:
	lds R24,_input_number
	cpi R24,52
	breq X540
	xjmp L633
X540:
X444:
	.dbline 1605
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	.dbline 1608
; //Ali-Add End */
; 			 
; 		  }
	xjmp L633
L702:
	.dbline 1609
; 	   else if (mode == MODE5){
	lds R24,_mode
	cpi R24,5
	breq X541
	xjmp L739
X541:
X445:
	.dbline 1609
	.dbline 1610
; 	   	  if (((source == SET2_SDI12) || (source == SET3_SDI12)) && (input_number == NO1))
	lds R2,_source
	mov R24,R2
	cpi R24,20
	breq L743
X446:
	cpi R24,27
	brne L741
X447:
L743:
	lds R24,_input_number
	cpi R24,49
	brne L741
X448:
	.dbline 1611
; 	   	  	 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L633
L741:
	.dbline 1612
; 	      else if (((source == SET2_SDI12) || (source == SET3_SDI12)) && (input_number == NO2))
	lds R20,_source
	cpi R20,20
	breq L746
X449:
	cpi R20,27
	brne L744
X450:
L746:
	lds R24,_input_number
	cpi R24,50
	brne L744
X451:
	.dbline 1614
; 	   	  	 //sdi_data_out1 = 0xF0 | SDI_SOURCE2;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L633
L744:
	.dbline 1615
; 	   	  else if (((source == SET2_SDI12) || (source == SET3_SDI12)) && (input_number == NO3))
	lds R20,_source
	cpi R20,20
	breq L749
X452:
	cpi R20,27
	brne L747
X453:
L749:
	lds R24,_input_number
	cpi R24,51
	brne L747
X454:
	.dbline 1617
; 	   	  	 //sdi_data_out1 = 0xF0 | SDI_SOURCE3;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L633
L747:
	.dbline 1618
; 	   	  else if (((source == SET2_SDI12) || (source == SET3_SDI12)) && (input_number == NO4))
	lds R20,_source
	cpi R20,20
	breq L752
X455:
	cpi R20,27
	brne L750
X456:
L752:
	lds R24,_input_number
	cpi R24,52
	brne L750
X457:
	.dbline 1620
; 	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE4;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L633
L750:
	.dbline 1622
; 	   
; 	   	  else if (((source == SET2_SDI34) || (source == SET3_SDI34)) && (input_number == NO1))
	lds R20,_source
	cpi R20,21
	breq L755
X458:
	cpi R20,28
	brne L753
X459:
L755:
	lds R24,_input_number
	cpi R24,49
	brne L753
X460:
	.dbline 1623
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L633
L753:
	.dbline 1624
; 	   	  else if (((source == SET2_SDI34) || (source == SET3_SDI34)) && (input_number == NO2))
	lds R20,_source
	cpi R20,21
	breq L758
X461:
	cpi R20,28
	brne L756
X462:
L758:
	lds R24,_input_number
	cpi R24,50
	brne L756
X463:
	.dbline 1626
; 	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE6;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L633
L756:
	.dbline 1627
; 	   	  else if (((source == SET2_SDI34) || (source == SET3_SDI34)) && (input_number == NO3))
	lds R20,_source
	cpi R20,21
	breq L761
X464:
	cpi R20,28
	brne L759
X465:
L761:
	lds R24,_input_number
	cpi R24,51
	brne L759
X466:
	.dbline 1629
; 	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE7;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L633
L759:
	.dbline 1630
; 	   	  else if (((source == SET2_SDI34) || (source == SET3_SDI34)) && (input_number == NO4))
	lds R20,_source
	cpi R20,21
	breq L764
X467:
	cpi R20,28
	brne L762
X468:
L764:
	lds R24,_input_number
	cpi R24,52
	brne L762
X469:
	.dbline 1632
; 	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE8;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L633
L762:
	.dbline 1634
; //Ali-Add Start
; 	   	  else if (((source == SET2_SDI56) || (source == SET3_SDI56)) && (input_number == NO1))
	lds R20,_source
	cpi R20,22
	breq L767
X470:
	cpi R20,29
	brne L765
X471:
L767:
	lds R24,_input_number
	cpi R24,49
	brne L765
X472:
	.dbline 1635
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L633
L765:
	.dbline 1636
; 	   	  else if (((source == SET2_SDI56) || (source == SET3_SDI56)) && (input_number == NO2))
	lds R20,_source
	cpi R20,22
	breq L770
X473:
	cpi R20,29
	brne L768
X474:
L770:
	lds R24,_input_number
	cpi R24,50
	brne L768
X475:
	.dbline 1637
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L633
L768:
	.dbline 1638
; 	   	  else if (((source == SET2_SDI56) || (source == SET3_SDI56)) && (input_number == NO3))
	lds R20,_source
	cpi R20,22
	breq L773
X476:
	cpi R20,29
	brne L771
X477:
L773:
	lds R24,_input_number
	cpi R24,51
	brne L771
X478:
	.dbline 1639
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L633
L771:
	.dbline 1640
; 	   	  else if (((source == SET2_SDI56) || (source == SET3_SDI56)) && (input_number == NO4))
	lds R20,_source
	cpi R20,22
	breq L776
X479:
	cpi R20,29
	brne L774
X480:
L776:
	lds R24,_input_number
	cpi R24,52
	brne L774
X481:
	.dbline 1641
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L633
L774:
	.dbline 1643
; 
; 	   	  else if (((source == SET2_SDI78) || (source == SET3_SDI78)) && (input_number == NO1))
	lds R20,_source
	cpi R20,23
	breq L779
X482:
	cpi R20,30
	brne L777
X483:
L779:
	lds R24,_input_number
	cpi R24,49
	brne L777
X484:
	.dbline 1644
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	xjmp L633
L777:
	.dbline 1645
; 	   	  else if (((source == SET2_SDI78) || (source == SET3_SDI78)) && (input_number == NO2))
	lds R20,_source
	cpi R20,23
	breq L782
X485:
	cpi R20,30
	brne L780
X486:
L782:
	lds R24,_input_number
	cpi R24,50
	brne L780
X487:
	.dbline 1646
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	xjmp L633
L780:
	.dbline 1647
; 	   	  else if (((source == SET2_SDI78) || (source == SET3_SDI78)) && (input_number == NO3))
	lds R20,_source
	cpi R20,23
	breq L785
X488:
	cpi R20,30
	brne L783
X489:
L785:
	lds R24,_input_number
	cpi R24,51
	brne L783
X490:
	.dbline 1648
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	xjmp L633
L783:
	.dbline 1649
; 	   	  else if (((source == SET2_SDI78) || (source == SET3_SDI78)) && (input_number == NO4))
	lds R20,_source
	cpi R20,23
	breq L788
X491:
	cpi R20,30
	breq X542
	xjmp L633
X542:
X492:
L788:
	lds R24,_input_number
	cpi R24,52
	breq X543
	xjmp L633
X543:
X493:
	.dbline 1650
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	.dbline 1652
; //Ali-Add End */
; 		  }
	xjmp L633
L739:
	.dbline 1653
; 	   else{
	.dbline 1654
; 	   	  if ((source == SDI12) && (input_number == NO1))
	lds R24,_source
	cpi R24,4
	brne L789
X494:
	lds R24,_input_number
	cpi R24,49
	brne L789
X495:
	.dbline 1655
; 	   	  	 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L633
L789:
	.dbline 1656
; 	      else if ((source == SDI12) && (input_number == NO2))
	lds R24,_source
	cpi R24,4
	brne L791
X496:
	lds R24,_input_number
	cpi R24,50
	brne L791
X497:
	.dbline 1658
; 	   	  	 //sdi_data_out1 = 0xF0 | SDI_SOURCE2;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L633
L791:
	.dbline 1659
; 	   	  else if ((source == SDI12) && (input_number == NO3))
	lds R24,_source
	cpi R24,4
	brne L793
X498:
	lds R24,_input_number
	cpi R24,51
	brne L793
X499:
	.dbline 1661
; 	   	  	 //sdi_data_out1 = 0xF0 | SDI_SOURCE3;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L633
L793:
	.dbline 1662
; 	   	  else if ((source == SDI12) && (input_number == NO4))
	lds R24,_source
	cpi R24,4
	brne L795
X500:
	lds R24,_input_number
	cpi R24,52
	brne L795
X501:
	.dbline 1664
; 	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE4;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L633
L795:
	.dbline 1666
; 	   
; 	   	  else if ((source == SDI34) && (input_number == NO1))
	lds R24,_source
	cpi R24,5
	brne L797
X502:
	lds R24,_input_number
	cpi R24,49
	brne L797
X503:
	.dbline 1667
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L633
L797:
	.dbline 1668
; 	   	  else if ((source == SDI34) && (input_number == NO2))
	lds R24,_source
	cpi R24,5
	brne L799
X504:
	lds R24,_input_number
	cpi R24,50
	brne L799
X505:
	.dbline 1670
; 	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE6;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L633
L799:
	.dbline 1671
; 	   	  else if ((source == SDI34) && (input_number == NO3))
	lds R24,_source
	cpi R24,5
	brne L801
X506:
	lds R24,_input_number
	cpi R24,51
	brne L801
X507:
	.dbline 1673
; 	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE7;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L633
L801:
	.dbline 1674
; 	   	  else if ((source == SDI34) && (input_number == NO4))
	lds R24,_source
	cpi R24,5
	brne L803
X508:
	lds R24,_input_number
	cpi R24,52
	brne L803
X509:
	.dbline 1676
; 	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE8;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L633
L803:
	.dbline 1678
; //Ali-Add Start
; 	   	  else if ((source == SDI56) && (input_number == NO1))
	lds R24,_source
	cpi R24,6
	brne L805
X510:
	lds R24,_input_number
	cpi R24,49
	brne L805
X511:
	.dbline 1679
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L633
L805:
	.dbline 1680
; 	   	  else if ((source == SDI56) && (input_number == NO2))
	lds R24,_source
	cpi R24,6
	brne L807
X512:
	lds R24,_input_number
	cpi R24,50
	brne L807
X513:
	.dbline 1681
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L633
L807:
	.dbline 1682
; 	   	  else if ((source == SDI56) && (input_number == NO3))
	lds R24,_source
	cpi R24,6
	brne L809
X514:
	lds R24,_input_number
	cpi R24,51
	brne L809
X515:
	.dbline 1683
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L633
L809:
	.dbline 1684
; 	   	  else if ((source == SDI56) && (input_number == NO4))
	lds R24,_source
	cpi R24,6
	brne L811
X516:
	lds R24,_input_number
	cpi R24,52
	brne L811
X517:
	.dbline 1685
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L633
L811:
	.dbline 1687
; 
; 	   	  else if ((source == SDI78) && (input_number == NO1))
	lds R24,_source
	cpi R24,7
	brne L813
X518:
	lds R24,_input_number
	cpi R24,49
	brne L813
X519:
	.dbline 1688
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	xjmp L633
L813:
	.dbline 1689
; 	   	  else if ((source == SDI78) && (input_number == NO2))
	lds R24,_source
	cpi R24,7
	brne L815
X520:
	lds R24,_input_number
	cpi R24,50
	brne L815
X521:
	.dbline 1690
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	xjmp L633
L815:
	.dbline 1691
; 	   	  else if ((source == SDI78) && (input_number == NO3))
	lds R24,_source
	cpi R24,7
	brne L817
X522:
	lds R24,_input_number
	cpi R24,51
	brne L817
X523:
	.dbline 1692
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	xjmp L633
L817:
	.dbline 1693
; 	   	  else if ((source == SDI78) && (input_number == NO4))
	lds R24,_source
	cpi R24,7
	brne L633
X524:
	lds R24,_input_number
	cpi R24,52
	brne L633
X525:
	.dbline 1694
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	.dbline 1696
; //Ali-Add End */
; 		  }
	.dbline 1697
; 	}
	xjmp L633
L632:
	.dbline 1699
; 	else
; 	   sdi_data_out1 = 0xE0 | SDI_BOARD_AVAILABLE;
	ldi R24,232
	sts _sdi_data_out1,R24
L633:
	.dbline 1700
; 	}
L613:
L607:
	.dbline -2
L605:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r data1 16 c
	.dbend
	.dbfunc e UART1_com_check _UART1_com_check fV
	.even
_UART1_com_check::
	.dbline -1
	.dbline 1704
; }
; /***************************************************************/
; void UART1_com_check(void)
; {
	.dbline 1705
;  	if (com_counter1 != Communication_Counter1)
	lds R24,_com_counter1
	lds R25,_com_counter1+1
	cpi R24,128
	ldi R30,62
	cpc R25,R30
	breq L822
X544:
	.dbline 1706
; 	   com_counter1++;
	adiw R24,1
	sts _com_counter1+1,R25
	sts _com_counter1,R24
	xjmp L823
L822:
	.dbline 1707
; 	else{
	.dbline 1708
; 	   com_counter1 = 0;	   //start the com counter
	clr R2
	clr R3
	sts _com_counter1+1,R3
	sts _com_counter1,R2
	.dbline 1709
; 	   data_available1 = YES;
	ldi R24,1
	sts _data_available1,R24
	.dbline 1711
; 	   //SIEMENS8_lcd_display1(no_com0);
; 	   }
L823:
	.dbline -2
L821:
	.dbline 0 ; func end
	ret
	.dbend
; } 
; /*************************************************************/
