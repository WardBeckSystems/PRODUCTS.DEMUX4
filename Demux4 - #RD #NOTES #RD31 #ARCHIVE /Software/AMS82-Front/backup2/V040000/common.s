	.module common.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\AMS82\Front\V040000\common.c
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AMS82\Front\V040000\common.c
_encoder_state1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AMS82\Front\V040000\common.c
	.dbsym e encoder_state1 _encoder_state1 c
_encoder_state2::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AMS82\Front\V040000\common.c
	.dbsym e encoder_state2 _encoder_state2 c
_encoder_state2_large::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AMS82\Front\V040000\common.c
	.dbsym e encoder_state2_large _encoder_state2_large c
_encoder_state2_fine::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AMS82\Front\V040000\common.c
	.dbsym e encoder_state2_fine _encoder_state2_fine c
_counter::
	.blkb 1
	.area idata
	.byte 254
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AMS82\Front\V040000\common.c
	.dbsym e counter _counter c
_LARGE_change::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AMS82\Front\V040000\common.c
	.dbsym e LARGE_change _LARGE_change c
_FINE_change::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AMS82\Front\V040000\common.c
	.dbsym e FINE_change _FINE_change c
_FINE_counter::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AMS82\Front\V040000\common.c
	.dbsym e FINE_counter _FINE_counter c
_volume_setup_level::
	.blkb 1
	.area idata
	.byte 30
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AMS82\Front\V040000\common.c
	.dbsym e volume_setup_level _volume_setup_level c
_volume_setup_hundreds::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AMS82\Front\V040000\common.c
	.dbsym e volume_setup_hundreds _volume_setup_hundreds c
_volume_setup_tens::
	.blkb 1
	.area idata
	.byte 3
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AMS82\Front\V040000\common.c
	.dbsym e volume_setup_tens _volume_setup_tens c
_volume_setup_ones::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AMS82\Front\V040000\common.c
	.dbsym e volume_setup_ones _volume_setup_ones c
_volume_setup::
	.blkb 2
	.area idata
	.byte 'V,'o
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AMS82\Front\V040000\common.c
	.blkb 2
	.area idata
	.byte 'l,32
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AMS82\Front\V040000\common.c
	.blkb 2
	.area idata
	.byte 32,45
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AMS82\Front\V040000\common.c
	.blkb 2
	.area idata
	.byte 51,48
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AMS82\Front\V040000\common.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AMS82\Front\V040000\common.c
	.dbsym e volume_setup _volume_setup A[9:9]c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\AMS82\Front\V040000\common.c
	.dbfunc e wait_ms _wait_ms fV
;              i -> R20,R21
;           time -> R16,R17
	.even
_wait_ms::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 180
; #include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
; #include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.
; #include <eeprom.h>		//The EEPROM read and write functions
; 
; #define SWITCH1_DEBOUNCE   		255
; #define SWITCH2_DEBOUNCE   	  	255
; #define ENCODER_COUNTER	   	    20
; #define FINE_THRESHOLD	   	    10
; #define ENCODER_MAX		   	    254
; 
; #define UP				   	    1
; #define DOWN			   	    2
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
; #define COLON						0x58
; #define PLUS						0x2B
; #define DOT							0x2E
; #define F_SLASH						0x2F
; #define DASH						0x2D
; #define NULL						0x00
; #define OPEN_BRACKET				0x28
; #define CLOSED_BRACKET				0x29
; #define POUND						0x23
; #define EQUAL						0x3D
; #define DOLLAR						0x24
; #define ACK							0x06
; #define PERCENT						0x25
; #define QUESTION					0x3F
; 
; #define VOLUME_BAR					0x7F
; #define VOLUME_BAR1					0x81
; #define VOLUME_BAR2					0x82
; #define VOLUME_BAR3					0x83
; #define VOLUME_BAR4					0x84
; #define VOLUME_BAR5					0x85
; #define OMEGA						0x12
; 
; unsigned int switch1, switch2;	  	  		// these hold the status of the encoder switches
; unsigned char encoder1_data, encoder2_data;	// these hold the status of all encoder I/O
; unsigned char shaft_encoder1, shaft_encoder2;  // these hold the status of the encoder shaft
; signed char encoder_action1, encoder_action2; // these hold the appropriate action as a result of the shaft encoder
; unsigned char encoder_state1 = 0; // these hold the state machine status of the shaft encoder
; unsigned char encoder_state2 = 0, encoder_state2_large = 0, encoder_state2_fine = 0; // these hold the state machine status of the shaft encoder
; unsigned char counter = ENCODER_MAX, LARGE_change = 0, FINE_change = UP;	   	  // holds the data pertaining to the encoder counter which allows variance volume changing
; unsigned char FINE_counter = 0;		 //holds the data pertaining to how many volumes made in a time frame
; unsigned char release1, switch1_counter;
; unsigned char release2, switch2_counter;
; unsigned char volume_setup_level = VOLUME_START_UP, volume_setup_hundreds = VOL_HUND_START, volume_setup_tens = VOL_TENS_START, volume_setup_ones = VOL_ONES_START;
; char volume_setup[] = {chV, cho, chl, SPACE, SPACE, DASH, NO3, NO0, NULL};
; 
; void SHAFT_ENCODER1(void);
; void SWITCH_ENCODER2(void);
; unsigned char READ_ENCODER1(void);
; void DEBOUNCE_ENCODER1(void);
; unsigned char READ_SHAFT_ENCODER1(void);
; void TRANSLATE_SHAFT_ENCODER1(unsigned char encoder1);
; void PROCESS_SHAFT_ENCODER1(unsigned char shaft);
; unsigned char READ_SHAFT_ENCODER2(void);
; void TRANSLATE_SHAFT_ENCODER2(unsigned char encoder2);
; void PROCESS_SHAFT_ENCODER2(unsigned char shaft);
; unsigned char READ_ENCODER2(void);
; void DEBOUNCE_ENCODER2(void);
; 
; extern void TRANSLATE_ENCODER1(unsigned char encoder1);
; extern void TRANSLATE_ENCODER2(unsigned char endcode2);
; 
; unsigned char SAVE_SOURCE(unsigned char data);
; unsigned char SOURCE_CHANGE(unsigned char input_source);
; void PROCESS_VOLUME_SETUP_INFORMATION(void);
; 
; unsigned char INVERT_DATA(unsigned char data);
; 
; /****************************************************************/
; /*	This section for initialization and useful subroutines  	*/
; /****************************************************************/
; void wait_ms(int time)
; {
	xjmp L3
L2:
	.dbline 183
; 	int i;
; 	
; 	while(time){
	.dbline 184
; 	 		  for(i=0;i<100;i++)
	clr R20
	clr R21
L5:
	.dbline 185
; 			  	  WDR();		  // this loop equals one ms
	wdr
L6:
	.dbline 184
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 184
	cpi R20,100
	ldi R30,0
	cpc R21,R30
	brlt L5
X0:
	.dbline 187
; 	 		  
; 			  --time;
	subi R16,1
	sbci R17,0
	.dbline 188
; 			  }
L3:
	.dbline 183
	cpi R16,0
	cpc R16,R17
	brne L2
X1:
	.dbline -2
L1:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r i 20 I
	.dbsym r time 16 I
	.dbend
	.dbfunc e wait_us _wait_us fV
;              i -> R20,R21
;           time -> R16,R17
	.even
_wait_us::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 193
; 			  
; }	 
; /*************************************************************/
; void wait_us(int time)
; {
	xjmp L11
L10:
	.dbline 196
; 	int i;
; 	
; 	while(time){
	.dbline 197
; 	 		  for(i=0;i<=1;i++)
	clr R20
	clr R21
L13:
	.dbline 198
; 			  	  WDR();		  // this loop equals one us
	wdr
L14:
	.dbline 197
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 197
	ldi R24,1
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge L13
X2:
	.dbline 200
; 	 		  
; 			  --time;
	subi R16,1
	sbci R17,0
	.dbline 201
; 			  }
L11:
	.dbline 196
	cpi R16,0
	cpc R16,R17
	brne L10
X3:
	.dbline -2
L9:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r i 20 I
	.dbsym r time 16 I
	.dbend
	.dbfunc e watchdog_init _watchdog_init fV
	.even
_watchdog_init::
	.dbline -1
	.dbline 209
; 			  
; }	 		
; /****************************************************************/
; //Watchdog initialisation
; // prescale: 16K cycles
; 
; void watchdog_init(void)
; {
	.dbline 210
;  	 WDR(); 				//this prevents a timeout on enabling
	wdr
	.dbline 211
;  	 WDTCR = 0x08; 			//WATCHDOG ENABLED - dont forget to issue WDRs
	ldi R24,8
	out 0x21,R24
	.dbline -2
L17:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e EEPROM_initialization _EEPROM_initialization fV
	.even
_EEPROM_initialization::
	.dbline -1
	.dbline 217
; }
; /***************************************************************/
; /*	This is the section for the EEPROM subroutines			   */
; /***************************************************************/
; void EEPROM_initialization(void)
; {
	.dbline 219
;  // Reset the EEPROM control and data registers
;  EEDR = 0;
	clr R2
	out 0x1d,R2
	.dbline 220
;  EECR = 0;
	out 0x1c,R2
	.dbline -2
L18:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e SAVE_DATA _SAVE_DATA fV
;          data1 -> R10
;       address1 -> R12
	.even
_SAVE_DATA::
	st -y,R10
	st -y,R12
	mov R10,R18
	mov R12,R16
	.dbline -1
	.dbline 224
; }
; /*************************************************************/
; void SAVE_DATA(unsigned char address1, unsigned char data1)
; {
	xjmp L21
L20:
	.dbline 226
;  while (EEPROMwrite(address1, data1))
; 	WDR();
	wdr
L21:
	.dbline 225
	mov R18,R10
	mov R16,R12
	clr R17
	xcall _EEPROMwrite
	cpi R16,0
	cpc R16,R17
	brne L20
X4:
	.dbline -2
L19:
	.dbline 0 ; func end
	ld R12,y+
	ld R10,y+
	ret
	.dbsym r data1 10 c
	.dbsym r address1 12 c
	.dbend
	.dbfunc e SWITCH_ENCODER1 _SWITCH_ENCODER1 fV
	.even
_SWITCH_ENCODER1::
	.dbline -1
	.dbline 230
; }
; /**************************************************************/
; void SWITCH_ENCODER1(void)
; {
	.dbline 231
;  encoder1_data = READ_ENCODER1();		 //read the encoder pins
	xcall _READ_ENCODER1
	sts _encoder1_data,R16
	.dbline 232
;  TRANSLATE_ENCODER1(encoder1_data);		 //this routine translates the encoder data
	xcall _TRANSLATE_ENCODER1
	.dbline 233
;  DEBOUNCE_ENCODER1();					 //this routine debounces the encoder button 1
	xcall _DEBOUNCE_ENCODER1
	.dbline -2
L23:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e SHAFT_ENCODER1 _SHAFT_ENCODER1 fV
	.even
_SHAFT_ENCODER1::
	.dbline -1
	.dbline 237
; }
; /****************************************************************/
; void SHAFT_ENCODER1(void)
; {
	.dbline 238
;  encoder1_data = READ_SHAFT_ENCODER1();		 //read the encoder pins
	xcall _READ_SHAFT_ENCODER1
	sts _encoder1_data,R16
	.dbline 239
;  TRANSLATE_SHAFT_ENCODER1(encoder1_data); //this routine translates the encoder data
	xcall _TRANSLATE_SHAFT_ENCODER1
	.dbline 240
;  PROCESS_SHAFT_ENCODER1(shaft_encoder1); //this routine processes the shaft encoder data
	lds R16,_shaft_encoder1
	xcall _PROCESS_SHAFT_ENCODER1
	.dbline -2
L24:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e READ_ENCODER1 _READ_ENCODER1 fc
;              i -> R16
	.even
_READ_ENCODER1::
	.dbline -1
	.dbline 246
; }
; 
; /*****************************************************************/
; 
; unsigned char READ_ENCODER1(void)
; {
	.dbline 251
; 	 unsigned char i;
; 	 
; 	 /* Read Portc pins */
; 
; 	 i = PINE;
	in R16,0x1
	.dbline 253
; 	 
; 	 return i;
	.dbline -2
L25:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbend
	.dbfunc e DEBOUNCE_ENCODER1 _DEBOUNCE_ENCODER1 fV
	.even
_DEBOUNCE_ENCODER1::
	.dbline -1
	.dbline 257
; }	 
; /**************************************************************/
; void DEBOUNCE_ENCODER1(void)
; {
	.dbline 258
;  if (release1 == 1){
	lds R24,_release1
	cpi R24,1
	brne L27
X5:
	.dbline 258
	.dbline 259
;  	if (switch1_counter < SWITCH1_DEBOUNCE)
	lds R24,_switch1_counter
	cpi R24,255
	brsh L29
X6:
	.dbline 260
; 	   ++switch1_counter;
	subi R24,255    ; addi 1
	sts _switch1_counter,R24
	xjmp L30
L29:
	.dbline 261
; 	else{
	.dbline 262
; 		switch1_counter = 0;
	clr R2
	sts _switch1_counter,R2
	.dbline 263
; 		release1 = 0;
	sts _release1,R2
	.dbline 264
; 		switch1 = 0;
	clr R3
	sts _switch1+1,R3
	sts _switch1,R2
	.dbline 265
; 		}
L30:
	.dbline 266
; 	}
L27:
	.dbline -2
L26:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e READ_SHAFT_ENCODER1 _READ_SHAFT_ENCODER1 fc
;              i -> R16
	.even
_READ_SHAFT_ENCODER1::
	.dbline -1
	.dbline 270
; }
; /****************************************************************/
; unsigned char READ_SHAFT_ENCODER1(void)
; {
	.dbline 275
; 	 unsigned char i;
; 	 
; 	 /* Read Portf pins */
; 
; 	 i = PINF;
	in R16,0x0
	.dbline 277
; 	 
; 	 return i;
	.dbline -2
L31:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbend
	.dbfunc e TRANSLATE_SHAFT_ENCODER1 _TRANSLATE_SHAFT_ENCODER1 fV
;       encoder1 -> R16
	.even
_TRANSLATE_SHAFT_ENCODER1::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 281
; }	
; /**************************************************************/
; void TRANSLATE_SHAFT_ENCODER1(unsigned char encoder1)
; {
	.dbline 282
; 	 switch (encoder1 & 0x03){
	mov R20,R16
	clr R21
	andi R20,3
	andi R21,0
	cpi R20,0
	cpc R20,R21
	breq L36
X7:
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	breq L38
X8:
	cpi R20,2
	ldi R30,0
	cpc R21,R30
	breq L37
X9:
	xjmp L33
L36:
	.dbline 284
; 	 	case 0:
; 	 		 shaft_encoder1 = 0;	   // encoder1 switch is pressed
	clr R2
	sts _shaft_encoder1,R2
	.dbline 285
; 			 break;
	xjmp L34
L37:
	.dbline 287
; 	 	case 2:
; 	 		 shaft_encoder1 = 2;
	ldi R24,2
	sts _shaft_encoder1,R24
	.dbline 288
; 			 break;
	xjmp L34
L38:
	.dbline 290
; 	 	case 1:
; 	 		 shaft_encoder1 = 1;
	ldi R24,1
	sts _shaft_encoder1,R24
	.dbline 291
; 			 break;
	xjmp L34
L33:
	.dbline 293
; 	 	default:
; 	 		 shaft_encoder1 = 3;
	ldi R24,3
	sts _shaft_encoder1,R24
	.dbline 294
; 		}	
L34:
	.dbline -2
L32:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r encoder1 16 c
	.dbend
	.dbfunc e PROCESS_SHAFT_ENCODER1 _PROCESS_SHAFT_ENCODER1 fV
	.area  func_lit(rom, con, rel)
L74:
	.word `L43
	.word `L44
	.word `L45
	.word `L46
	.word `L47
	.word `L48
	.word `L49
	.word `L50
	.word `L51
	.word `L52
	.word `L53
	.word `L54
	.word `L55
	.word `L56
	.word `L57
	.word `L58
	.word `L59
	.word `L60
	.word `L61
	.word `L62
	.word `L63
	.word `L64
	.word `L65
	.word `L66
	.word `L67
	.word `L68
	.word `L69
	.word `L70
	.word `L71
	.word `L72
	.word `L73
	.area text(rom, con, rel)
;          shaft -> R16
	.even
_PROCESS_SHAFT_ENCODER1::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 298
; }
; /***************************************************************/
; void PROCESS_SHAFT_ENCODER1(unsigned char shaft)
; {
	.dbline 301
; 	// i is the state machine status 
; 	 
; 	 switch (encoder_state1+shaft){
	mov R2,R16
	clr R3
	lds R20,_encoder_state1
	clr R21
	add R20,R2
	adc R21,R3
	cpi R20,0
	ldi R30,0
	cpc R21,R30
	brge X13
	xjmp L40
X13:
X10:
	ldi R24,30
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge X14
	xjmp L40
X14:
X11:
	ldi R24,<L74
	ldi R25,>L74
	movw R30,R20
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	elpm R2,Z+
	elpm R3,Z
	movw R30,R2
	 ijmp
X12:
	.dbfile C:\Ali\Projects\AMS82\Front\V040000\common.c
	.dbline 301
L43:
	.dbline 303
; 	 case 0:
; 	 	  encoder_state1 = 0;
	clr R2
	sts _encoder_state1,R2
	.dbline 304
; 		  break;
	xjmp L41
L44:
	.dbline 306
; 	 case 1:
; 	 	  encoder_state1 = 20;
	ldi R24,20
	sts _encoder_state1,R24
	.dbline 307
; 		  break;
	xjmp L41
L45:
	.dbline 309
; 	 case 2: 
; 	 	  encoder_state1 = 8;
	ldi R24,8
	sts _encoder_state1,R24
	.dbline 310
; 		  encoder_action1 = 1;
	ldi R24,1
	sts _encoder_action1,R24
	.dbline 312
; 		  //SIEMENS8_lcd_display(line3);
; 	   	  break;
	xjmp L41
L46:
	.dbline 314
; 	 case 3:
; 	 	  encoder_state1 = 0;
	clr R2
	sts _encoder_state1,R2
	.dbline 315
; 		  break;
	xjmp L41
L47:
	.dbline 319
; 
; 
; 	 case 4:
; 	 	  encoder_state1 = 0;
	clr R2
	sts _encoder_state1,R2
	.dbline 320
; 		  break;
	xjmp L41
L48:
	.dbline 322
; 	 case 5:
; 	 	  encoder_state1 = 4;
	ldi R24,4
	sts _encoder_state1,R24
	.dbline 323
; 		  break;
	xjmp L41
L49:
	.dbline 325
; 	 case 6:
; 	 	  encoder_state1 = 4;
	ldi R24,4
	sts _encoder_state1,R24
	.dbline 326
; 		  break;
	xjmp L41
L50:
	.dbline 328
; 	 case 7:
; 	 	  encoder_state1 = 28;
	ldi R24,28
	sts _encoder_state1,R24
	.dbline 329
; 		  break;
	xjmp L41
L51:
	.dbline 333
; 
; 
; 	 case 8:
; 	 	  encoder_state1 = 16;
	ldi R24,16
	sts _encoder_state1,R24
	.dbline 334
; 		  break;
	xjmp L41
L52:
	.dbline 336
; 	 case 9:
; 	 	  encoder_state1 = 8;
	ldi R24,8
	sts _encoder_state1,R24
	.dbline 337
; 		  break;
	xjmp L41
L53:
	.dbline 339
; 	 case 10:
; 	 	  encoder_state1 = 8;
	ldi R24,8
	sts _encoder_state1,R24
	.dbline 340
; 		  break;
	xjmp L41
L54:
	.dbline 342
; 	 case 11:
; 	 	  encoder_state1 = 12;
	ldi R24,12
	sts _encoder_state1,R24
	.dbline 343
; 		  break;
	xjmp L41
L55:
	.dbline 347
; 
; 
; 	 case 12:
; 	 	  encoder_state1 = 12;
	ldi R24,12
	sts _encoder_state1,R24
	.dbline 348
; 		  break;
	xjmp L41
L56:
	.dbline 350
; 	 case 13:
; 	 	  encoder_state1 = 4;
	ldi R24,4
	sts _encoder_state1,R24
	.dbline 351
; 		  break;
	xjmp L41
L57:
	.dbline 353
; 	 case 14:
; 	 	  encoder_state1 = 24;
	ldi R24,24
	sts _encoder_state1,R24
	.dbline 354
; 		  break;
	xjmp L41
L58:
	.dbline 356
; 	 case 15:
; 	 	  encoder_state1 = 12;
	ldi R24,12
	sts _encoder_state1,R24
	.dbline 357
; 		  break;
	xjmp L41
L59:
	.dbline 361
; 
; 
; 	 case 16:
; 	 	  encoder_state1 = 16;
	ldi R24,16
	sts _encoder_state1,R24
	.dbline 362
; 		  break;
	xjmp L41
L60:
	.dbline 364
; 	 case 17:
; 	 	  encoder_state1 = 20;
	ldi R24,20
	sts _encoder_state1,R24
	.dbline 365
; 		  encoder_action1 = 2;
	ldi R24,2
	sts _encoder_action1,R24
	.dbline 367
; 		  //SIEMENS8_lcd_display(line1);
; 	   	  break;
	xjmp L41
L61:
	.dbline 369
; 	 case 18:
; 	 	  encoder_state1 = 8;
	ldi R24,8
	sts _encoder_state1,R24
	.dbline 370
; 		  break;
	xjmp L41
L62:
	.dbline 372
; 	 case 19:
; 	 	  encoder_state1 = 16;
	ldi R24,16
	sts _encoder_state1,R24
	.dbline 373
; 		  break;
	xjmp L41
L63:
	.dbline 377
; 
; 
; 	 case 20:
; 	 	  encoder_state1 = 0;
	clr R2
	sts _encoder_state1,R2
	.dbline 378
; 		  break;
	xjmp L41
L64:
	.dbline 380
; 	 case 21:
; 	 	  encoder_state1 = 20;
	ldi R24,20
	sts _encoder_state1,R24
	.dbline 381
; 		  break;
	xjmp L41
L65:
	.dbline 383
; 	 case 22:
; 	 	  encoder_state1 = 20;
	ldi R24,20
	sts _encoder_state1,R24
	.dbline 384
; 		  break;
	xjmp L41
L66:
	.dbline 386
; 	 case 23:
; 	 	  encoder_state1 = 28;
	ldi R24,28
	sts _encoder_state1,R24
	.dbline 387
; 		  break;
	xjmp L41
L67:
	.dbline 391
; 
; 
; 	 case 24:
; 	 	  encoder_state1 = 16;
	ldi R24,16
	sts _encoder_state1,R24
	.dbline 392
; 		  break;
	xjmp L41
L68:
	.dbline 394
; 	 case 25:
; 	 	  encoder_state1 = 24;
	ldi R24,24
	sts _encoder_state1,R24
	.dbline 395
; 		  break;
	xjmp L41
L69:
	.dbline 397
; 	 case 26:
; 	 	  encoder_state1 = 24;
	ldi R24,24
	sts _encoder_state1,R24
	.dbline 398
; 		  break;
	xjmp L41
L70:
	.dbline 400
; 	 case 27:
; 	 	  encoder_state1 = 12;
	ldi R24,12
	sts _encoder_state1,R24
	.dbline 401
; 		  break;
	xjmp L41
L71:
	.dbline 405
; 
; 
; 	 case 28:
; 	 	  encoder_state1 = 28;
	ldi R24,28
	sts _encoder_state1,R24
	.dbline 406
; 		  break;
	xjmp L41
L72:
	.dbline 408
; 	 case 29:
; 	 	  encoder_state1 = 4;
	ldi R24,4
	sts _encoder_state1,R24
	.dbline 409
; 		  break;
	xjmp L41
L73:
	.dbline 411
; 	 case 30:
; 	 	  encoder_state1 = 24;
	ldi R24,24
	sts _encoder_state1,R24
	.dbline 412
; 		  break;
	xjmp L41
L40:
	.dbline 414
; 	 default:
; 	 	  encoder_state1 = 28;
	ldi R24,28
	sts _encoder_state1,R24
	.dbline 415
; 	}
L41:
	.dbline -2
L39:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r shaft 16 c
	.dbend
	.dbfunc e SWITCH_ENCODER2 _SWITCH_ENCODER2 fV
	.even
_SWITCH_ENCODER2::
	.dbline -1
	.dbline 419
; }
; /***** THIS IS THE END OF THE SHAFT ENCODER 1 SUBROUTINES ******/
; void SWITCH_ENCODER2(void)
; {
	.dbline 420
;  encoder2_data = READ_ENCODER2();		 //read the encoder pins
	xcall _READ_ENCODER2
	sts _encoder2_data,R16
	.dbline 421
;  TRANSLATE_ENCODER2(encoder2_data);		 //this routine translates the encoder data
	xcall _TRANSLATE_ENCODER2
	.dbline 422
;  DEBOUNCE_ENCODER2();					 //this routine debounces the encoder button 2
	xcall _DEBOUNCE_ENCODER2
	.dbline -2
L75:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e READ_ENCODER2 _READ_ENCODER2 fc
;              i -> R16
	.even
_READ_ENCODER2::
	.dbline -1
	.dbline 427
; }
; 
; /****************************************************************/
; unsigned char READ_ENCODER2(void)
; {
	.dbline 432
; 	 unsigned char i;
; 	 
; 	  /* Read Porte pins */
; 
; 	 i = PINE;
	in R16,0x1
	.dbline 434
; 	 
; 	 return i;
	.dbline -2
L76:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbend
	.dbfunc e DEBOUNCE_ENCODER2 _DEBOUNCE_ENCODER2 fV
	.even
_DEBOUNCE_ENCODER2::
	.dbline -1
	.dbline 438
; }	
; /**************************************************************/
; void DEBOUNCE_ENCODER2(void)
; {
	.dbline 439
;  if (release2 == 1){
	lds R24,_release2
	cpi R24,1
	brne L78
X15:
	.dbline 439
	.dbline 440
;  	if (switch2_counter < SWITCH2_DEBOUNCE)
	lds R24,_switch2_counter
	cpi R24,255
	brsh L80
X16:
	.dbline 441
; 	   ++switch2_counter;
	subi R24,255    ; addi 1
	sts _switch2_counter,R24
	xjmp L81
L80:
	.dbline 442
; 	else{
	.dbline 443
; 		switch2_counter = 0;
	clr R2
	sts _switch2_counter,R2
	.dbline 444
; 		release2 = 0;
	sts _release2,R2
	.dbline 445
; 		switch2 = 0;
	clr R3
	sts _switch2+1,R3
	sts _switch2,R2
	.dbline 446
; 		}
L81:
	.dbline 447
; 	}
L78:
	.dbline -2
L77:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e SHAFT_ENCODER2 _SHAFT_ENCODER2 fV
	.even
_SHAFT_ENCODER2::
	.dbline -1
	.dbline 451
; }
; /*****************************************************************/
; void SHAFT_ENCODER2(void)
; {
	.dbline 452
;  encoder2_data = READ_SHAFT_ENCODER2();		 //read the encoder pins
	xcall _READ_SHAFT_ENCODER2
	sts _encoder2_data,R16
	.dbline 453
;  TRANSLATE_SHAFT_ENCODER2(encoder2_data); //this routine translates the encoder data
	xcall _TRANSLATE_SHAFT_ENCODER2
	.dbline 454
;  PROCESS_SHAFT_ENCODER2(shaft_encoder2); //this routine processes the shaft encoder data
	lds R16,_shaft_encoder2
	xcall _PROCESS_SHAFT_ENCODER2
	.dbline -2
L82:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e READ_SHAFT_ENCODER2 _READ_SHAFT_ENCODER2 fc
;              i -> R16
	.even
_READ_SHAFT_ENCODER2::
	.dbline -1
	.dbline 459
; }
; 		
; /*****************************************************************/
; unsigned char READ_SHAFT_ENCODER2(void)
; {
	.dbline 464
; 	 unsigned char i;
; 	 
; 	  /* Read Portd pins */
; 
; 	 i = PIND;
	in R16,0x10
	.dbline 466
; 	 
; 	 return i;
	.dbline -2
L83:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbend
	.dbfunc e TRANSLATE_SHAFT_ENCODER2 _TRANSLATE_SHAFT_ENCODER2 fV
;       encoder2 -> R16
	.even
_TRANSLATE_SHAFT_ENCODER2::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 470
; }	 	
; /**************************************************************/
; void TRANSLATE_SHAFT_ENCODER2(unsigned char encoder2)
; {
	.dbline 471
; 	 switch (encoder2 & 0x03){
	mov R20,R16
	clr R21
	andi R20,3
	andi R21,0
	cpi R20,0
	cpc R20,R21
	breq L88
X17:
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	breq L90
X18:
	cpi R20,2
	ldi R30,0
	cpc R21,R30
	breq L89
X19:
	xjmp L85
L88:
	.dbline 473
; 	 	case 0:
; 	 		 shaft_encoder2 = 0;	   // encoder2 switch is pressed
	clr R2
	sts _shaft_encoder2,R2
	.dbline 474
; 			 break;
	xjmp L86
L89:
	.dbline 476
; 	 	case 2:
; 	 		 shaft_encoder2 = 1;
	ldi R24,1
	sts _shaft_encoder2,R24
	.dbline 477
; 			 break;
	xjmp L86
L90:
	.dbline 479
; 	 	case 1:
; 	 		 shaft_encoder2 = 2;
	ldi R24,2
	sts _shaft_encoder2,R24
	.dbline 480
; 			 break;
	xjmp L86
L85:
	.dbline 482
; 	 	default:
; 	 		 shaft_encoder2 = 3;
	ldi R24,3
	sts _shaft_encoder2,R24
	.dbline 483
; 		}	
L86:
	.dbline -2
L84:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r encoder2 16 c
	.dbend
	.dbfunc e PROCESS_SHAFT_ENCODER2 _PROCESS_SHAFT_ENCODER2 fV
	.area  func_lit(rom, con, rel)
L126:
	.word `L95
	.word `L96
	.word `L97
	.word `L98
	.word `L99
	.word `L100
	.word `L101
	.word `L102
	.word `L103
	.word `L104
	.word `L105
	.word `L106
	.word `L107
	.word `L108
	.word `L109
	.word `L110
	.word `L111
	.word `L112
	.word `L113
	.word `L114
	.word `L115
	.word `L116
	.word `L117
	.word `L118
	.word `L119
	.word `L120
	.word `L121
	.word `L122
	.word `L123
	.word `L124
	.word `L125
	.area text(rom, con, rel)
;          shaft -> R16
	.even
_PROCESS_SHAFT_ENCODER2::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 488
; }		
; 
; /***************************************************************/
; void PROCESS_SHAFT_ENCODER2(unsigned char shaft)
; {
	.dbline 492
;   //if (screen == MIX_GAIN_SCREEN){
; 	// i is the state machine status 
; 	 
; 	 switch (encoder_state2+shaft){
	mov R2,R16
	clr R3
	lds R20,_encoder_state2
	clr R21
	add R20,R2
	adc R21,R3
	cpi R20,0
	ldi R30,0
	cpc R21,R30
	brge X23
	xjmp L92
X23:
X20:
	ldi R24,30
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge X24
	xjmp L92
X24:
X21:
	ldi R24,<L126
	ldi R25,>L126
	movw R30,R20
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	elpm R2,Z+
	elpm R3,Z
	movw R30,R2
	 ijmp
X22:
	.dbfile C:\Ali\Projects\AMS82\Front\V040000\common.c
	.dbline 492
L95:
	.dbline 494
; 	 case 0:
; 	 	  encoder_state2 = 0;
	clr R2
	sts _encoder_state2,R2
	.dbline 495
; 		  break;
	xjmp L93
L96:
	.dbline 497
; 	 case 1:
; 	 	  encoder_state2 = 20;
	ldi R24,20
	sts _encoder_state2,R24
	.dbline 498
; 		  break;
	xjmp L93
L97:
	.dbline 500
; 	 case 2: 
; 	 	  encoder_state2 = 8;
	ldi R24,8
	sts _encoder_state2,R24
	.dbline 501
; 		  encoder_action2 = 1;
	ldi R24,1
	sts _encoder_action2,R24
	.dbline 503
; 		  //SIEMENS8_lcd_display(line3);
; 	   	  break;
	xjmp L93
L98:
	.dbline 505
; 	 case 3:
; 	 	  encoder_state2 = 0;
	clr R2
	sts _encoder_state2,R2
	.dbline 506
; 		  break;
	xjmp L93
L99:
	.dbline 510
; 
; 
; 	 case 4:
; 	 	  encoder_state2 = 0;
	clr R2
	sts _encoder_state2,R2
	.dbline 511
; 		  break;
	xjmp L93
L100:
	.dbline 513
; 	 case 5:
; 	 	  encoder_state2 = 4;
	ldi R24,4
	sts _encoder_state2,R24
	.dbline 514
; 		  break;
	xjmp L93
L101:
	.dbline 516
; 	 case 6:
; 	 	  encoder_state2 = 4;
	ldi R24,4
	sts _encoder_state2,R24
	.dbline 517
; 		  break;
	xjmp L93
L102:
	.dbline 519
; 	 case 7:
; 	 	  encoder_state2 = 28;
	ldi R24,28
	sts _encoder_state2,R24
	.dbline 520
; 		  break;
	xjmp L93
L103:
	.dbline 524
; 
; 
; 	 case 8:
; 	 	  encoder_state2 = 16;
	ldi R24,16
	sts _encoder_state2,R24
	.dbline 525
; 		  break;
	xjmp L93
L104:
	.dbline 527
; 	 case 9:
; 	 	  encoder_state2 = 8;
	ldi R24,8
	sts _encoder_state2,R24
	.dbline 528
; 		  break;
	xjmp L93
L105:
	.dbline 530
; 	 case 10:
; 	 	  encoder_state2 = 8;
	ldi R24,8
	sts _encoder_state2,R24
	.dbline 531
; 		  break;
	xjmp L93
L106:
	.dbline 533
; 	 case 11:
; 	 	  encoder_state2 = 12;
	ldi R24,12
	sts _encoder_state2,R24
	.dbline 534
; 		  break;
	xjmp L93
L107:
	.dbline 538
; 
; 
; 	 case 12:
; 	 	  encoder_state2 = 12;
	ldi R24,12
	sts _encoder_state2,R24
	.dbline 539
; 		  break;
	xjmp L93
L108:
	.dbline 541
; 	 case 13:
; 	 	  encoder_state2 = 4;
	ldi R24,4
	sts _encoder_state2,R24
	.dbline 542
; 		  break;
	xjmp L93
L109:
	.dbline 544
; 	 case 14:
; 	 	  encoder_state2 = 24;
	ldi R24,24
	sts _encoder_state2,R24
	.dbline 545
; 		  break;
	xjmp L93
L110:
	.dbline 547
; 	 case 15:
; 	 	  encoder_state2 = 12;
	ldi R24,12
	sts _encoder_state2,R24
	.dbline 548
; 		  break;
	xjmp L93
L111:
	.dbline 552
; 
; 
; 	 case 16:
; 	 	  encoder_state2 = 16;
	ldi R24,16
	sts _encoder_state2,R24
	.dbline 553
; 		  break;
	xjmp L93
L112:
	.dbline 555
; 	 case 17:
; 	 	  encoder_state2 = 20;
	ldi R24,20
	sts _encoder_state2,R24
	.dbline 556
; 		  encoder_action2 = 2;
	ldi R24,2
	sts _encoder_action2,R24
	.dbline 558
; 		  //SIEMENS8_lcd_display(line1);
; 	   	  break;
	xjmp L93
L113:
	.dbline 560
; 	 case 18:
; 	 	  encoder_state2 = 8;
	ldi R24,8
	sts _encoder_state2,R24
	.dbline 561
; 		  break;
	xjmp L93
L114:
	.dbline 563
; 	 case 19:
; 	 	  encoder_state2 = 16;
	ldi R24,16
	sts _encoder_state2,R24
	.dbline 564
; 		  break;
	xjmp L93
L115:
	.dbline 568
; 
; 
; 	 case 20:
; 	 	  encoder_state2 = 0;
	clr R2
	sts _encoder_state2,R2
	.dbline 569
; 		  break;
	xjmp L93
L116:
	.dbline 571
; 	 case 21:
; 	 	  encoder_state2 = 20;
	ldi R24,20
	sts _encoder_state2,R24
	.dbline 572
; 		  break;
	xjmp L93
L117:
	.dbline 574
; 	 case 22:
; 	 	  encoder_state2 = 20;
	ldi R24,20
	sts _encoder_state2,R24
	.dbline 575
; 		  break;
	xjmp L93
L118:
	.dbline 577
; 	 case 23:
; 	 	  encoder_state2 = 28;
	ldi R24,28
	sts _encoder_state2,R24
	.dbline 578
; 		  break;
	xjmp L93
L119:
	.dbline 582
; 
; 
; 	 case 24:
; 	 	  encoder_state2 = 16;
	ldi R24,16
	sts _encoder_state2,R24
	.dbline 583
; 		  break;
	xjmp L93
L120:
	.dbline 585
; 	 case 25:
; 	 	  encoder_state2 = 24;
	ldi R24,24
	sts _encoder_state2,R24
	.dbline 586
; 		  break;
	xjmp L93
L121:
	.dbline 588
; 	 case 26:
; 	 	  encoder_state2 = 24;
	ldi R24,24
	sts _encoder_state2,R24
	.dbline 589
; 		  break;
	xjmp L93
L122:
	.dbline 591
; 	 case 27:
; 	 	  encoder_state2 = 12;
	ldi R24,12
	sts _encoder_state2,R24
	.dbline 592
; 		  break;
	xjmp L93
L123:
	.dbline 596
; 
; 
; 	 case 28:
; 	 	  encoder_state2 = 28;
	ldi R24,28
	sts _encoder_state2,R24
	.dbline 597
; 		  break;
	xjmp L93
L124:
	.dbline 599
; 	 case 29:
; 	 	  encoder_state2 = 4;
	ldi R24,4
	sts _encoder_state2,R24
	.dbline 600
; 		  break;
	xjmp L93
L125:
	.dbline 602
; 	 case 30:
; 	 	  encoder_state2 = 24;
	ldi R24,24
	sts _encoder_state2,R24
	.dbline 603
; 		  break;
	xjmp L93
L92:
	.dbline 605
; 	 default:
; 	 	  encoder_state2 = 28;
	ldi R24,28
	sts _encoder_state2,R24
	.dbline 606
; 	}
L93:
	.dbline 607
;  encoder_state2_fine = encoder_state2;
	lds R2,_encoder_state2
	sts _encoder_state2_fine,R2
	.dbline -2
L91:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r shaft 16 c
	.dbend
	.dbfunc e PROCESS_VOLUME_SETUP_INFORMATION _PROCESS_VOLUME_SETUP_INFORMATION fV
	.area  func_lit(rom, con, rel)
L457:
	.word `L153
	.word `L157
	.word `L161
	.word `L165
	.word `L169
	.word `L173
	.word `L177
	.word `L181
	.word `L185
	.word `L189
	.word `L193
	.word `L197
	.word `L201
	.word `L205
	.word `L209
	.word `L213
	.word `L217
	.word `L221
	.word `L225
	.word `L229
	.word `L233
	.word `L237
	.word `L241
	.word `L245
	.word `L249
	.word `L253
	.word `L257
	.word `L261
	.word `L265
	.word `L269
	.word `L273
	.word `L277
	.word `L281
	.word `L285
	.word `L289
	.word `L293
	.word `L297
	.word `L301
	.word `L305
	.word `L309
	.word `L313
	.word `L317
	.word `L321
	.word `L325
	.word `L329
	.word `L333
	.word `L337
	.word `L341
	.word `L345
	.word `L349
	.word `L353
	.word `L357
	.word `L361
	.word `L365
	.word `L369
	.word `L373
	.word `L377
	.word `L381
	.word `L385
	.word `L389
	.word `L393
	.word `L397
	.word `L401
	.word `L405
	.word `L409
	.word `L413
	.word `L417
	.word `L421
	.word `L425
	.word `L429
	.word `L433
	.word `L437
	.word `L441
	.word `L445
	.word `L449
	.word `L453
	.area text(rom, con, rel)
	.even
_PROCESS_VOLUME_SETUP_INFORMATION::
	xcall push_xgset300C
	.dbline -1
	.dbline 613
;  //}
; }
; /*** THIS IS THE END OF THE SHAFT ENCODER 2 SUBROUTINES ******/
; /*************************************************************/
; void PROCESS_VOLUME_SETUP_INFORMATION(void)
; {
	.dbline 615
;   
;  volume_setup_hundreds = volume_setup_level/100;
	ldi R17,100
	lds R16,_volume_setup_level
	xcall div8u
	sts _volume_setup_hundreds,R16
	.dbline 616
;  volume_setup_tens = ((volume_setup_level/10) - (volume_setup_hundreds*10));
	mov R2,R16
	ldi R24,10
	mul R24,R2
	movw R2,R0
	ldi R17,10
	lds R16,_volume_setup_level
	xcall div8u
	mov R4,R16
	sub R4,R2
	sts _volume_setup_tens,R4
	.dbline 617
;  volume_setup_ones = volume_setup_level - ((volume_setup_level/10)*10);
	lds R2,_volume_setup_level
	ldi R17,10
	mov R16,R2
	xcall div8u
	ldi R24,10
	mul R24,R16
	sub R2,R0
	sts _volume_setup_ones,R2
	.dbline 619
; 
;  *(volume_setup + Cal_Number_Offset - 1) = SPACE; 
	ldi R24,32
	sts _volume_setup+6-1,R24
	.dbline 620
;  *(volume_setup + Cal_Number_Offset + 0) = SPACE;
	sts _volume_setup+6,R24
	.dbline 621
;  *(volume_setup + Cal_Number_Offset + 1) = SPACE;
	sts _volume_setup+6+1,R24
	.dbline 623
; 				 
;  if (volume_setup_level == 0){
	lds R2,_volume_setup_level
	tst R2
	brne L133
X25:
	.dbline 623
	.dbline 624
;  	*(volume_setup + Cal_Number_Offset - 1) = chO;
	ldi R24,79
	sts _volume_setup+6-1,R24
	.dbline 625
; 	*(volume_setup + Cal_Number_Offset + 0) = chF;
	ldi R24,70
	sts _volume_setup+6,R24
	.dbline 626
; 	*(volume_setup + Cal_Number_Offset + 1) = chF;
	sts _volume_setup+6+1,R24
	.dbline 627
;  	}
	xjmp L134
L133:
	.dbline 628
;  else if ((volume_setup_level > 0) && (volume_setup_level <= 60)){
	lds R2,_volume_setup_level
	ldi R24,0
	cp R24,R2
	brsh L140
X26:
	ldi R24,60
	cp R24,R2
	brlo L140
X27:
	.dbline 628
	.dbline 629
;  	*(volume_setup + Cal_Offset) = DASH;
	ldi R24,45
	sts _volume_setup+5,R24
	.dbline 630
; 	}
	xjmp L141
L140:
	.dbline 631
;  else if (volume_setup_level == 61){
	lds R24,_volume_setup_level
	cpi R24,61
	brne L143
X28:
	.dbline 631
	.dbline 632
;  	*(volume_setup + Cal_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+5,R24
	.dbline 633
; 	}
	xjmp L144
L143:
	.dbline 634
;  else if ((volume_setup_level > 61) && (volume_setup_level <= Volume_Max)){
	lds R10,_volume_setup_level
	ldi R24,61
	cp R24,R10
	brsh L146
X29:
	ldi R24,76
	cp R24,R10
	brlo L146
X30:
	.dbline 634
	.dbline 635
;  	*(volume_setup + Cal_Offset) = PLUS;
	ldi R24,43
	sts _volume_setup+5,R24
	.dbline 636
; 	}
	xjmp L147
L146:
	.dbline 637
;  else{
	.dbline 638
;  	 volume_setup_level = 41;
	ldi R24,41
	sts _volume_setup_level,R24
	.dbline 639
; 	 *(volume_setup + Cal_Offset) = DASH;
	ldi R24,45
	sts _volume_setup+5,R24
	.dbline 640
; 	 }
L147:
L144:
L141:
L134:
	.dbline 642
; 	 
;  switch(volume_setup_level){
	lds R20,_volume_setup_level
	clr R21
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	brge X34
	xjmp L151
X34:
X31:
	ldi R24,76
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge X35
	xjmp L151
X35:
X32:
	ldi R24,<L457
	ldi R25,>L457
	movw R30,R20
	sbiw R30,1
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	elpm R2,Z+
	elpm R3,Z
	movw R30,R2
	 ijmp
X33:
	.dbfile C:\Ali\Projects\AMS82\Front\V040000\common.c
	.dbline 642
	.dbline 644
;  	default:
; 		;
	.dbline 645
; 		break;
L153:
	.dbline 647
; 	case 1:	  		   		// -60.0
; 		*(volume_setup + Cal_Number_Offset) = NO6;
	ldi R24,54
	sts _volume_setup+6,R24
	.dbline 648
; 		*(volume_setup + Cal_Number_Offset + 1) = NO0;
	ldi R24,48
	sts _volume_setup+6+1,R24
	.dbline 649
; 		break;
	xjmp L151
L157:
	.dbline 651
; 	case 2:	  	  			// -59.0
; 		*(volume_setup + Cal_Number_Offset) = NO5;
	ldi R24,53
	sts _volume_setup+6,R24
	.dbline 652
; 		*(volume_setup + Cal_Number_Offset + 1) = NO9;
	ldi R24,57
	sts _volume_setup+6+1,R24
	.dbline 653
; 		break;
	xjmp L151
L161:
	.dbline 655
; 	case 3:	  	  			// -58.0
; 		*(volume_setup + Cal_Number_Offset) = NO5;
	ldi R24,53
	sts _volume_setup+6,R24
	.dbline 656
; 		*(volume_setup + Cal_Number_Offset + 1) = NO8;
	ldi R24,56
	sts _volume_setup+6+1,R24
	.dbline 657
; 		break;
	xjmp L151
L165:
	.dbline 659
; 	case 4:	  	  			// -57.0
; 		*(volume_setup + Cal_Number_Offset) = NO5;
	ldi R24,53
	sts _volume_setup+6,R24
	.dbline 660
; 		*(volume_setup + Cal_Number_Offset + 1) = NO7;
	ldi R24,55
	sts _volume_setup+6+1,R24
	.dbline 661
; 		break;
	xjmp L151
L169:
	.dbline 663
; 	case 5:	  	  			// -56.0
; 		*(volume_setup + Cal_Number_Offset) = NO5;
	ldi R24,53
	sts _volume_setup+6,R24
	.dbline 664
; 		*(volume_setup + Cal_Number_Offset + 1) = NO6;
	ldi R24,54
	sts _volume_setup+6+1,R24
	.dbline 665
; 		break;
	xjmp L151
L173:
	.dbline 667
; 	case 6:	  	  		// -55.0
; 		*(volume_setup + Cal_Number_Offset) = NO5;
	ldi R24,53
	sts _volume_setup+6,R24
	.dbline 668
; 		*(volume_setup + Cal_Number_Offset + 1) = NO5;
	sts _volume_setup+6+1,R24
	.dbline 669
; 		break;
	xjmp L151
L177:
	.dbline 671
; 	case 7:	  	  		// -54.0
; 		*(volume_setup + Cal_Number_Offset) = NO5;
	ldi R24,53
	sts _volume_setup+6,R24
	.dbline 672
; 		*(volume_setup + Cal_Number_Offset + 1) = NO4;
	ldi R24,52
	sts _volume_setup+6+1,R24
	.dbline 673
; 		break;
	xjmp L151
L181:
	.dbline 675
; 	case 8:	  	  		// -53.0
; 		*(volume_setup + Cal_Number_Offset) = NO5;
	ldi R24,53
	sts _volume_setup+6,R24
	.dbline 676
; 		*(volume_setup + Cal_Number_Offset + 1) = NO3;
	ldi R24,51
	sts _volume_setup+6+1,R24
	.dbline 677
; 		break;
	xjmp L151
L185:
	.dbline 679
; 	case 9:	  	  		// -52.0
; 		*(volume_setup + Cal_Number_Offset) = NO5;
	ldi R24,53
	sts _volume_setup+6,R24
	.dbline 680
; 		*(volume_setup + Cal_Number_Offset + 1) = NO2;
	ldi R24,50
	sts _volume_setup+6+1,R24
	.dbline 681
; 		break;
	xjmp L151
L189:
	.dbline 683
; 	case 10:	  	  		// -51.0
; 		*(volume_setup + Cal_Number_Offset) = NO5;
	ldi R24,53
	sts _volume_setup+6,R24
	.dbline 684
; 		*(volume_setup + Cal_Number_Offset + 1) = NO1;
	ldi R24,49
	sts _volume_setup+6+1,R24
	.dbline 685
; 		break;
	xjmp L151
L193:
	.dbline 687
; 	case 11:	  	  		// -50.0
; 		*(volume_setup + Cal_Number_Offset) = NO5;
	ldi R24,53
	sts _volume_setup+6,R24
	.dbline 688
; 		*(volume_setup + Cal_Number_Offset + 1) = NO0;
	ldi R24,48
	sts _volume_setup+6+1,R24
	.dbline 689
; 		break;
	xjmp L151
L197:
	.dbline 691
; 	case 12:	  	  		// -49.0
; 		*(volume_setup + Cal_Number_Offset) = NO4;
	ldi R24,52
	sts _volume_setup+6,R24
	.dbline 692
; 		*(volume_setup + Cal_Number_Offset + 1) = NO9;
	ldi R24,57
	sts _volume_setup+6+1,R24
	.dbline 693
; 		break;
	xjmp L151
L201:
	.dbline 695
; 	case 13:	  	  		// -48.0
; 		*(volume_setup + Cal_Number_Offset) = NO4;
	ldi R24,52
	sts _volume_setup+6,R24
	.dbline 696
; 		*(volume_setup + Cal_Number_Offset + 1) = NO8;
	ldi R24,56
	sts _volume_setup+6+1,R24
	.dbline 697
; 		break;
	xjmp L151
L205:
	.dbline 699
; 	case 14:  	  			// -47.0
; 		*(volume_setup + Cal_Number_Offset) = NO4;
	ldi R24,52
	sts _volume_setup+6,R24
	.dbline 700
; 		*(volume_setup + Cal_Number_Offset + 1) = NO7;
	ldi R24,55
	sts _volume_setup+6+1,R24
	.dbline 701
; 		break;
	xjmp L151
L209:
	.dbline 703
; 	case 15:  	  			// -46.0
; 		*(volume_setup + Cal_Number_Offset) = NO4;
	ldi R24,52
	sts _volume_setup+6,R24
	.dbline 704
; 		*(volume_setup + Cal_Number_Offset + 1) = NO6;
	ldi R24,54
	sts _volume_setup+6+1,R24
	.dbline 705
; 		break;
	xjmp L151
L213:
	.dbline 707
; 	case 16:	  	  		// -45.0
; 		*(volume_setup + Cal_Number_Offset) = NO4;
	ldi R24,52
	sts _volume_setup+6,R24
	.dbline 708
; 		*(volume_setup + Cal_Number_Offset + 1) = NO5;
	ldi R24,53
	sts _volume_setup+6+1,R24
	.dbline 709
; 		break;
	xjmp L151
L217:
	.dbline 711
; 	case 17:	  	  		// -44.0
; 		*(volume_setup + Cal_Number_Offset) = NO4;
	ldi R24,52
	sts _volume_setup+6,R24
	.dbline 712
; 		*(volume_setup + Cal_Number_Offset + 1) = NO4;
	sts _volume_setup+6+1,R24
	.dbline 713
; 		break;
	xjmp L151
L221:
	.dbline 715
; 	case 18:	  	  		// -43.0
; 		*(volume_setup + Cal_Number_Offset) = NO4;
	ldi R24,52
	sts _volume_setup+6,R24
	.dbline 716
; 		*(volume_setup + Cal_Number_Offset + 1) = NO3;
	ldi R24,51
	sts _volume_setup+6+1,R24
	.dbline 717
; 		break;
	xjmp L151
L225:
	.dbline 719
; 	case 19:	  	  		// -42.0
; 		*(volume_setup + Cal_Number_Offset) = NO4;
	ldi R24,52
	sts _volume_setup+6,R24
	.dbline 720
; 		*(volume_setup + Cal_Number_Offset + 1) = NO2;
	ldi R24,50
	sts _volume_setup+6+1,R24
	.dbline 721
; 		break;
	xjmp L151
L229:
	.dbline 723
; 	case 20:	  	  		// -41.0
; 		*(volume_setup + Cal_Number_Offset) = NO4;
	ldi R24,52
	sts _volume_setup+6,R24
	.dbline 724
; 		*(volume_setup + Cal_Number_Offset + 1) = NO1;
	ldi R24,49
	sts _volume_setup+6+1,R24
	.dbline 725
; 		break;
	xjmp L151
L233:
	.dbline 727
; 	case 21:	  	  		// -40.0
; 		*(volume_setup + Cal_Number_Offset) = NO4;
	ldi R24,52
	sts _volume_setup+6,R24
	.dbline 728
; 		*(volume_setup + Cal_Number_Offset + 1) = NO0;
	ldi R24,48
	sts _volume_setup+6+1,R24
	.dbline 729
; 		break;
	xjmp L151
L237:
	.dbline 731
; 	case 22:  	  			// -39.0
; 		*(volume_setup + Cal_Number_Offset) = NO3;
	ldi R24,51
	sts _volume_setup+6,R24
	.dbline 732
; 		*(volume_setup + Cal_Number_Offset + 1) = NO9;
	ldi R24,57
	sts _volume_setup+6+1,R24
	.dbline 733
; 		break;
	xjmp L151
L241:
	.dbline 735
; 	case 23:  	  			// -38.0
; 		*(volume_setup + Cal_Number_Offset) = NO3;
	ldi R24,51
	sts _volume_setup+6,R24
	.dbline 736
; 		*(volume_setup + Cal_Number_Offset + 1) = NO8;
	ldi R24,56
	sts _volume_setup+6+1,R24
	.dbline 737
; 		break;
	xjmp L151
L245:
	.dbline 739
; 	case 24:  	  			// -37.0
; 		*(volume_setup + Cal_Number_Offset) = NO3;
	ldi R24,51
	sts _volume_setup+6,R24
	.dbline 740
; 		*(volume_setup + Cal_Number_Offset + 1) = NO7;
	ldi R24,55
	sts _volume_setup+6+1,R24
	.dbline 741
; 		break;
	xjmp L151
L249:
	.dbline 743
; 	case 25:  	  			// -36.0
; 		*(volume_setup + Cal_Number_Offset) = NO3;
	ldi R24,51
	sts _volume_setup+6,R24
	.dbline 744
; 		*(volume_setup + Cal_Number_Offset + 1) = NO6;
	ldi R24,54
	sts _volume_setup+6+1,R24
	.dbline 745
; 		break;
	xjmp L151
L253:
	.dbline 747
; 	case 26:	  	  		// -35.0
; 		*(volume_setup + Cal_Number_Offset) = NO3;
	ldi R24,51
	sts _volume_setup+6,R24
	.dbline 748
; 		*(volume_setup + Cal_Number_Offset + 1) = NO5;
	ldi R24,53
	sts _volume_setup+6+1,R24
	.dbline 749
; 		break;
	xjmp L151
L257:
	.dbline 751
; 	case 27:	  	  		// -34.0
; 		*(volume_setup + Cal_Number_Offset) = NO3;
	ldi R24,51
	sts _volume_setup+6,R24
	.dbline 752
; 		*(volume_setup + Cal_Number_Offset + 1) = NO4;
	ldi R24,52
	sts _volume_setup+6+1,R24
	.dbline 753
; 		break;
	xjmp L151
L261:
	.dbline 755
; 	case 28:	  	  		// -33.0
; 		*(volume_setup + Cal_Number_Offset) = NO3;
	ldi R24,51
	sts _volume_setup+6,R24
	.dbline 756
; 		*(volume_setup + Cal_Number_Offset + 1) = NO3;
	sts _volume_setup+6+1,R24
	.dbline 757
; 		break;
	xjmp L151
L265:
	.dbline 759
; 	case 29:	  	  		// -32.0
; 		*(volume_setup + Cal_Number_Offset) = NO3;
	ldi R24,51
	sts _volume_setup+6,R24
	.dbline 760
; 		*(volume_setup + Cal_Number_Offset + 1) = NO2;
	ldi R24,50
	sts _volume_setup+6+1,R24
	.dbline 761
; 		break;
	xjmp L151
L269:
	.dbline 763
; 	case 30:	  	  		// -31.0
; 		*(volume_setup + Cal_Number_Offset) = NO3;
	ldi R24,51
	sts _volume_setup+6,R24
	.dbline 764
; 		*(volume_setup + Cal_Number_Offset + 1) = NO1;
	ldi R24,49
	sts _volume_setup+6+1,R24
	.dbline 765
; 		break;
	xjmp L151
L273:
	.dbline 767
; 	case 31:	  	  		// -30.0
; 		*(volume_setup + Cal_Number_Offset) = NO3;
	ldi R24,51
	sts _volume_setup+6,R24
	.dbline 768
; 		*(volume_setup + Cal_Number_Offset + 1) = NO0;
	ldi R24,48
	sts _volume_setup+6+1,R24
	.dbline 769
; 		break;
	xjmp L151
L277:
	.dbline 771
; 	case 32:	  	  		// -29.0
; 		*(volume_setup + Cal_Number_Offset) = NO2;
	ldi R24,50
	sts _volume_setup+6,R24
	.dbline 772
; 		*(volume_setup + Cal_Number_Offset + 1) = NO9;
	ldi R24,57
	sts _volume_setup+6+1,R24
	.dbline 773
; 		break;
	xjmp L151
L281:
	.dbline 775
; 	case 33:	  	  		// -28.0
; 		*(volume_setup + Cal_Number_Offset) = NO2;
	ldi R24,50
	sts _volume_setup+6,R24
	.dbline 776
; 		*(volume_setup + Cal_Number_Offset + 1) = NO8;
	ldi R24,56
	sts _volume_setup+6+1,R24
	.dbline 777
; 		break;
	xjmp L151
L285:
	.dbline 779
; 	case 34:  	  			// -27.0
; 		*(volume_setup + Cal_Number_Offset) = NO2;
	ldi R24,50
	sts _volume_setup+6,R24
	.dbline 780
; 		*(volume_setup + Cal_Number_Offset + 1) = NO7;
	ldi R24,55
	sts _volume_setup+6+1,R24
	.dbline 781
; 		break;
	xjmp L151
L289:
	.dbline 783
; 	case 35:  	  			// -26.0
; 		*(volume_setup + Cal_Number_Offset) = NO2;
	ldi R24,50
	sts _volume_setup+6,R24
	.dbline 784
; 		*(volume_setup + Cal_Number_Offset + 1) = NO6;
	ldi R24,54
	sts _volume_setup+6+1,R24
	.dbline 785
; 		break;
	xjmp L151
L293:
	.dbline 787
; 	case 36:	  	  		// -25.0
; 		*(volume_setup + Cal_Number_Offset) = NO2;
	ldi R24,50
	sts _volume_setup+6,R24
	.dbline 788
; 		*(volume_setup + Cal_Number_Offset + 1) = NO5;
	ldi R24,53
	sts _volume_setup+6+1,R24
	.dbline 789
; 		break;
	xjmp L151
L297:
	.dbline 791
; 	case 37:	  	  		// -24.0
; 		*(volume_setup + Cal_Number_Offset) = NO2;
	ldi R24,50
	sts _volume_setup+6,R24
	.dbline 792
; 		*(volume_setup + Cal_Number_Offset + 1) = NO4;
	ldi R24,52
	sts _volume_setup+6+1,R24
	.dbline 793
; 		break;
	xjmp L151
L301:
	.dbline 795
; 	case 38:	  	  		// -23.0
; 		*(volume_setup + Cal_Number_Offset) = NO2;
	ldi R24,50
	sts _volume_setup+6,R24
	.dbline 796
; 		*(volume_setup + Cal_Number_Offset + 1) = NO3;
	ldi R24,51
	sts _volume_setup+6+1,R24
	.dbline 797
; 		break;
	xjmp L151
L305:
	.dbline 799
; 	case 39:	  	  		// -22.0
; 		*(volume_setup + Cal_Number_Offset) = NO2;
	ldi R24,50
	sts _volume_setup+6,R24
	.dbline 800
; 		*(volume_setup + Cal_Number_Offset + 1) = NO2;
	sts _volume_setup+6+1,R24
	.dbline 801
; 		break;
	xjmp L151
L309:
	.dbline 803
; 	case 40:	  	  		// -21.0
; 		*(volume_setup + Cal_Number_Offset) = NO2;
	ldi R24,50
	sts _volume_setup+6,R24
	.dbline 804
; 		*(volume_setup + Cal_Number_Offset + 1) = NO1;
	ldi R24,49
	sts _volume_setup+6+1,R24
	.dbline 805
; 		break;
	xjmp L151
L313:
	.dbline 807
; 	case 41:	  	  		// -20.0
; 		*(volume_setup + Cal_Number_Offset) = NO2;
	ldi R24,50
	sts _volume_setup+6,R24
	.dbline 808
; 		*(volume_setup + Cal_Number_Offset + 1) = NO0;
	ldi R24,48
	sts _volume_setup+6+1,R24
	.dbline 809
; 		break;
	xjmp L151
L317:
	.dbline 811
; 	case 42:  	  			// -19.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 812
; 		*(volume_setup + Cal_Number_Offset + 1) = NO9;
	ldi R24,57
	sts _volume_setup+6+1,R24
	.dbline 813
; 		break;
	xjmp L151
L321:
	.dbline 815
; 	case 43:  	  			// -18.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 816
; 		*(volume_setup + Cal_Number_Offset + 1) = NO8;
	ldi R24,56
	sts _volume_setup+6+1,R24
	.dbline 817
; 		break;
	xjmp L151
L325:
	.dbline 819
; 	case 44:  	  			// -17.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 820
; 		*(volume_setup + Cal_Number_Offset + 1) = NO7;
	ldi R24,55
	sts _volume_setup+6+1,R24
	.dbline 821
; 		break;
	xjmp L151
L329:
	.dbline 823
; 	case 45:  	  			// -16.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 824
; 		*(volume_setup + Cal_Number_Offset + 1) = NO6;
	ldi R24,54
	sts _volume_setup+6+1,R24
	.dbline 825
; 		break;
	xjmp L151
L333:
	.dbline 827
; 	case 46:	  	  		// -15.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 828
; 		*(volume_setup + Cal_Number_Offset + 1) = NO5;
	ldi R24,53
	sts _volume_setup+6+1,R24
	.dbline 829
; 		break;
	xjmp L151
L337:
	.dbline 831
; 	case 47:	  	  		// -14.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 832
; 		*(volume_setup + Cal_Number_Offset + 1) = NO4;
	ldi R24,52
	sts _volume_setup+6+1,R24
	.dbline 833
; 		break;
	xjmp L151
L341:
	.dbline 835
; 	case 48:	  	  		// -13.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 836
; 		*(volume_setup + Cal_Number_Offset + 1) = NO3;
	ldi R24,51
	sts _volume_setup+6+1,R24
	.dbline 837
; 		break;
	xjmp L151
L345:
	.dbline 839
; 	case 49:	  	  		// -12.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 840
; 		*(volume_setup + Cal_Number_Offset + 1) = NO2;
	ldi R24,50
	sts _volume_setup+6+1,R24
	.dbline 841
; 		break;
	xjmp L151
L349:
	.dbline 843
; 	case 50:	  	  		// -11.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 844
; 		*(volume_setup + Cal_Number_Offset + 1) = NO1;
	sts _volume_setup+6+1,R24
	.dbline 845
; 		break;
	xjmp L151
L353:
	.dbline 847
; 	case 51:	  	  		// -10.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 848
; 		*(volume_setup + Cal_Number_Offset + 1) = NO0;
	ldi R24,48
	sts _volume_setup+6+1,R24
	.dbline 849
; 		break;
	xjmp L151
L357:
	.dbline 851
; 	case 52:	  	  		// -9.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 852
; 		*(volume_setup + Cal_Number_Offset + 1) = NO9;
	ldi R24,57
	sts _volume_setup+6+1,R24
	.dbline 853
; 		break;
	xjmp L151
L361:
	.dbline 855
; 	case 53:	  	  		// -8.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 856
; 		*(volume_setup + Cal_Number_Offset + 1) = NO8;
	ldi R24,56
	sts _volume_setup+6+1,R24
	.dbline 857
; 		break;
	xjmp L151
L365:
	.dbline 859
; 	case 54:  	  			// -7.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 860
; 		*(volume_setup + Cal_Number_Offset + 1) = NO7;
	ldi R24,55
	sts _volume_setup+6+1,R24
	.dbline 861
; 		break;
	xjmp L151
L369:
	.dbline 863
; 	case 55:  	  			// -6.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 864
; 		*(volume_setup + Cal_Number_Offset + 1) = NO6;
	ldi R24,54
	sts _volume_setup+6+1,R24
	.dbline 865
; 		break;
	xjmp L151
L373:
	.dbline 867
; 	case 56:	  	  		// -5.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 868
; 		*(volume_setup + Cal_Number_Offset + 1) = NO5;
	ldi R24,53
	sts _volume_setup+6+1,R24
	.dbline 869
; 		break;
	xjmp L151
L377:
	.dbline 871
; 	case 57:	  	  		// -4.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 872
; 		*(volume_setup + Cal_Number_Offset + 1) = NO4;
	ldi R24,52
	sts _volume_setup+6+1,R24
	.dbline 873
; 		break;
	xjmp L151
L381:
	.dbline 875
; 	case 58:	  	  		// -3.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 876
; 		*(volume_setup + Cal_Number_Offset + 1) = NO3;
	ldi R24,51
	sts _volume_setup+6+1,R24
	.dbline 877
; 		break;
	xjmp L151
L385:
	.dbline 879
; 	case 59:	  	  		// -2.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 880
; 		*(volume_setup + Cal_Number_Offset + 1) = NO2;
	ldi R24,50
	sts _volume_setup+6+1,R24
	.dbline 881
; 		break;
	xjmp L151
L389:
	.dbline 883
; 	case 60:	  	  		// -1.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 884
; 		*(volume_setup + Cal_Number_Offset + 1) = NO1;
	ldi R24,49
	sts _volume_setup+6+1,R24
	.dbline 885
; 		break;
	xjmp L151
L393:
	.dbline 887
; 	case 61:	  	  		// 0.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 888
; 		*(volume_setup + Cal_Number_Offset + 1) = NO0;
	ldi R24,48
	sts _volume_setup+6+1,R24
	.dbline 889
; 		break;
	xjmp L151
L397:
	.dbline 891
; 	case 62:	  	  		// 1.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 892
; 		*(volume_setup + Cal_Number_Offset + 1) = NO1;
	ldi R24,49
	sts _volume_setup+6+1,R24
	.dbline 893
; 		break;
	xjmp L151
L401:
	.dbline 895
; 	case 63:	  	  		// 2.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 896
; 		*(volume_setup + Cal_Number_Offset + 1) = NO2;
	ldi R24,50
	sts _volume_setup+6+1,R24
	.dbline 897
; 		break;
	xjmp L151
L405:
	.dbline 899
; 	case 64:  	  			// 3.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 900
; 		*(volume_setup + Cal_Number_Offset + 1) = NO3;
	ldi R24,51
	sts _volume_setup+6+1,R24
	.dbline 901
; 		break;
	xjmp L151
L409:
	.dbline 903
; 	case 65:  	  			// 4.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 904
; 		*(volume_setup + Cal_Number_Offset + 1) = NO4;
	ldi R24,52
	sts _volume_setup+6+1,R24
	.dbline 905
; 		break;
	xjmp L151
L413:
	.dbline 907
; 	case 66:	  	  		// 5.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 908
; 		*(volume_setup + Cal_Number_Offset + 1) = NO5;
	ldi R24,53
	sts _volume_setup+6+1,R24
	.dbline 909
; 		break;
	xjmp L151
L417:
	.dbline 911
; 	case 67:	  	  		// 6.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 912
; 		*(volume_setup + Cal_Number_Offset + 1) = NO6;
	ldi R24,54
	sts _volume_setup+6+1,R24
	.dbline 913
; 		break;
	xjmp L151
L421:
	.dbline 915
; 	case 68:	  	  		// 7.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 916
; 		*(volume_setup + Cal_Number_Offset + 1) = NO7;
	ldi R24,55
	sts _volume_setup+6+1,R24
	.dbline 917
; 		break;
	xjmp L151
L425:
	.dbline 919
; 	case 69:	  	  		// 8.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 920
; 		*(volume_setup + Cal_Number_Offset + 1) = NO8;
	ldi R24,56
	sts _volume_setup+6+1,R24
	.dbline 921
; 		break;
	xjmp L151
L429:
	.dbline 923
; 	case 70:	  	  		// 9.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 924
; 		*(volume_setup + Cal_Number_Offset + 1) = NO9;
	ldi R24,57
	sts _volume_setup+6+1,R24
	.dbline 925
; 		break;
	xjmp L151
L433:
	.dbline 927
; 	case 71:	  	  		// 10.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 928
; 		*(volume_setup + Cal_Number_Offset + 1) = NO0;
	ldi R24,48
	sts _volume_setup+6+1,R24
	.dbline 929
; 		break;
	xjmp L151
L437:
	.dbline 931
; 	case 72:	  	  		// 11.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 932
; 		*(volume_setup + Cal_Number_Offset + 1) = NO1;
	sts _volume_setup+6+1,R24
	.dbline 933
; 		break;
	xjmp L151
L441:
	.dbline 935
; 	case 73:	  	  		// 12.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 936
; 		*(volume_setup + Cal_Number_Offset + 1) = NO2;
	ldi R24,50
	sts _volume_setup+6+1,R24
	.dbline 937
; 		break;
	xjmp L151
L445:
	.dbline 939
; 	case 74:	  	  		// 13.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 940
; 		*(volume_setup + Cal_Number_Offset + 1) = NO3;
	ldi R24,51
	sts _volume_setup+6+1,R24
	.dbline 941
; 		break;
	xjmp L151
L449:
	.dbline 943
; 	case 75:	  	  		// 14.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 944
; 		*(volume_setup + Cal_Number_Offset + 1) = NO4;
	ldi R24,52
	sts _volume_setup+6+1,R24
	.dbline 945
; 		break;
	xjmp L151
L453:
	.dbline 947
; 	case 76:	  	  		// 15.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 948
; 		*(volume_setup + Cal_Number_Offset + 1) = NO5;
	ldi R24,53
	sts _volume_setup+6+1,R24
	.dbline 949
; 		break;
L151:
	.dbline -2
L127:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbend
	.dbfunc e SOURCE_CHANGE _SOURCE_CHANGE fc
;           data -> R20
;   input_source -> R16
	.even
_SOURCE_CHANGE::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 954
; 	}
; }
; /**************************************************************/
; unsigned char SOURCE_CHANGE(unsigned char input_source)
; {
	.dbline 957
;  unsigned char data;
;  
;  	switch(input_source){
	mov R20,R16
	clr R21
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	breq L462
X36:
	cpi R20,2
	ldi R30,0
	cpc R21,R30
	breq L463
X37:
	cpi R20,3
	ldi R30,0
	cpc R21,R30
	breq L464
X38:
	xjmp L459
L462:
	.dbline 959
; 		case 1:
; 			 data = 0x02;
	ldi R20,2
	.dbline 960
; 			 break;
	xjmp L460
L463:
	.dbline 962
; 		case 2:
; 			 data = 0x04;
	ldi R20,4
	.dbline 963
; 			 break;
	xjmp L460
L464:
	.dbline 965
; 		case 3:
; 			 data = 0x10;
	ldi R20,16
	.dbline 966
; 			 break;
	xjmp L460
L459:
	.dbline 968
; 		default:
; 			 data = 0x40;
	ldi R20,64
	.dbline 969
; 			 }
L460:
	.dbline 970
;  return data;
	mov R16,R20
	.dbline -2
L458:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r data 20 c
	.dbsym r input_source 16 c
	.dbend
	.dbfunc e SAVE_SOURCE _SAVE_SOURCE fc
;   input_source -> R20
;           data -> R16
	.even
_SAVE_SOURCE::
	st -y,R20
	.dbline -1
	.dbline 974
; }
; /**************************************************************/
; unsigned char SAVE_SOURCE(unsigned char data)
; {
	.dbline 977
;  unsigned char input_source;
;  
;  if ((data & 0x40) != 0)
	sbrs R16,6
	rjmp L466
X39:
	.dbline 978
; 	input_source = 4;	 // turn on input 4
	ldi R20,4
	xjmp L467
L466:
	.dbline 979
;  else if ((data & 0x10) != 0)
	sbrs R16,4
	rjmp L468
X40:
	.dbline 980
; 	input_source = 3;	 // turn on input 3
	ldi R20,3
	xjmp L469
L468:
	.dbline 981
;  else if ((data & 0x04) != 0)
	sbrs R16,2
	rjmp L470
X41:
	.dbline 982
; 	input_source = 2;	 // turn on input 2
	ldi R20,2
	xjmp L471
L470:
	.dbline 983
;  else if ((data & 0x02) != 0)
	sbrs R16,1
	rjmp L472
X42:
	.dbline 984
; 	input_source = 1;	 // turn on input 1
	ldi R20,1
L472:
L471:
L469:
L467:
	.dbline 986
; 	
; return input_source;
	mov R16,R20
	.dbline -2
L465:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r input_source 20 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e INVERT_DATA _INVERT_DATA fc
;              i -> R10
;           data -> R16
	.even
_INVERT_DATA::
	st -y,R10
	st -y,R11
	.dbline -1
	.dbline 990
; }
; /**************************************************************/
; unsigned char INVERT_DATA(unsigned char data)
; {
	.dbline 993
;  unsigned char i;
;  
;  i = data ^ 0xFF;				   //invert data
	ldi R24,255
	ldi R25,0
	mov R10,R16
	clr R11
	eor R10,R24
	eor R11,R25
	.dbline 995
; 
;  return i;
	mov R16,R10
	.dbline -2
L474:
	.dbline 0 ; func end
	ld R11,y+
	ld R10,y+
	ret
	.dbsym r i 10 c
	.dbsym r data 16 c
	.dbend
	.area bss(ram, con, rel)
	.dbfile C:\Ali\Projects\AMS82\Front\V040000\common.c
_switch2_counter::
	.blkb 1
	.dbsym e switch2_counter _switch2_counter c
_release2::
	.blkb 1
	.dbsym e release2 _release2 c
_switch1_counter::
	.blkb 1
	.dbsym e switch1_counter _switch1_counter c
_release1::
	.blkb 1
	.dbsym e release1 _release1 c
_encoder_action2::
	.blkb 1
	.dbsym e encoder_action2 _encoder_action2 C
_encoder_action1::
	.blkb 1
	.dbsym e encoder_action1 _encoder_action1 C
_shaft_encoder2::
	.blkb 1
	.dbsym e shaft_encoder2 _shaft_encoder2 c
_shaft_encoder1::
	.blkb 1
	.dbsym e shaft_encoder1 _shaft_encoder1 c
_encoder2_data::
	.blkb 1
	.dbsym e encoder2_data _encoder2_data c
_encoder1_data::
	.blkb 1
	.dbsym e encoder1_data _encoder1_data c
_switch2::
	.blkb 2
	.dbsym e switch2 _switch2 i
_switch1::
	.blkb 2
	.dbsym e switch1 _switch1 i
; }  
; 
