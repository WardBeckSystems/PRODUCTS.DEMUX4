	.module common.c
	.area data(ram, con, rel)
_encoder_state1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS82\Software\Atmel\Ams8e-5\v200w\mode5\common.c
	.dbsym e encoder_state1 _encoder_state1 c
_encoder_state2::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS82\Software\Atmel\Ams8e-5\v200w\mode5\common.c
	.dbsym e encoder_state2 _encoder_state2 c
_encoder_state2_large::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS82\Software\Atmel\Ams8e-5\v200w\mode5\common.c
	.dbsym e encoder_state2_large _encoder_state2_large c
_encoder_state2_fine::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS82\Software\Atmel\Ams8e-5\v200w\mode5\common.c
	.dbsym e encoder_state2_fine _encoder_state2_fine c
_counter::
	.blkb 1
	.area idata
	.byte 254
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS82\Software\Atmel\Ams8e-5\v200w\mode5\common.c
	.dbsym e counter _counter c
_LARGE_change::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS82\Software\Atmel\Ams8e-5\v200w\mode5\common.c
	.dbsym e LARGE_change _LARGE_change c
_FINE_change::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS82\Software\Atmel\Ams8e-5\v200w\mode5\common.c
	.dbsym e FINE_change _FINE_change c
_FINE_counter::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile H:\AMS8\AMS82\Software\Atmel\Ams8e-5\v200w\mode5\common.c
	.dbsym e FINE_counter _FINE_counter c
	.area text(rom, con, rel)
	.dbfile H:\AMS8\AMS82\Software\Atmel\Ams8e-5\v200w\mode5\common.c
	.dbfunc e wait_ms _wait_ms fV
;              i -> R20,R21
;           time -> R16,R17
	.even
_wait_ms::
	xcall push_gset1
	.dbline -1
	.dbline 33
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
; 
; void SHAFT_ENCODER1(void);
; void SWITCH_ENCODER2(void);
; 
; 
; /****************************************************************/
; /*	This section for initialization and useful subroutines  	*/
; /****************************************************************/
; void wait_ms(int time)
; {
	xjmp L3
L2:
	.dbline 36
; 	int i;
; 	
; 	while(time){
	.dbline 37
; 	 		  for(i=0;i<100;i++)
	clr R20
	clr R21
L5:
	.dbline 38
	wdr
L6:
	.dbline 37
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 37
	cpi R20,100
	ldi R30,0
	cpc R21,R30
	brlt L5
	.dbline 40
	subi R16,1
	sbci R17,0
	.dbline 41
L3:
	.dbline 36
	cpi R16,0
	cpc R16,R17
	brne L2
X0:
	.dbline -2
L1:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r i 20 I
	.dbsym r time 16 I
	.dbend
	.dbfunc e wait_us _wait_us fV
;              i -> R20,R21
;           time -> R16,R17
	.even
_wait_us::
	xcall push_gset1
	.dbline -1
	.dbline 46
; 			  	  WDR();		  // this loop equals one ms
; 	 		  
; 			  --time;
; 			  }
; 			  
; }	 
; /*************************************************************/
; void wait_us(int time)
; {
	xjmp L11
L10:
	.dbline 49
; 	int i;
; 	
; 	while(time){
	.dbline 50
; 	 		  for(i=0;i<=1;i++)
	clr R20
	clr R21
L13:
	.dbline 51
	wdr
L14:
	.dbline 50
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 50
	ldi R24,1
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge L13
	.dbline 53
	subi R16,1
	sbci R17,0
	.dbline 54
L11:
	.dbline 49
	cpi R16,0
	cpc R16,R17
	brne L10
X1:
	.dbline -2
L9:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r i 20 I
	.dbsym r time 16 I
	.dbend
	.dbfunc e watchdog_init _watchdog_init fV
	.even
_watchdog_init::
	.dbline -1
	.dbline 62
; 			  	  WDR();		  // this loop equals one us
; 	 		  
; 			  --time;
; 			  }
; 			  
; }	 		
; /****************************************************************/
; //Watchdog initialisation
; // prescale: 16K cycles
; 
; void watchdog_init(void)
; {
	.dbline 63
;  	 WDR(); 				//this prevents a timeout on enabling
	wdr
	.dbline 64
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
	.dbline 70
; }
; /***************************************************************/
; /*	This is the section for the EEPROM subroutines			   */
; /***************************************************************/
; void EEPROM_initialization(void)
; {
	.dbline 72
;  // Reset the EEPROM control and data registers
;  EEDR = 0;
	clr R2
	out 0x1d,R2
	.dbline 73
;  EECR = 0;
	out 0x1c,R2
	.dbline -2
L18:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e SAVE_DATA _SAVE_DATA fV
;          data1 -> R20
;       address1 -> R22
	.even
_SAVE_DATA::
	xcall push_gset2
	mov R20,R18
	mov R22,R16
	.dbline -1
	.dbline 77
; }
; /*************************************************************/
; void SAVE_DATA(unsigned char address1, unsigned char data1)
; {
	xjmp L21
L20:
	.dbline 79
	wdr
L21:
	.dbline 78
;  while (EEPROMwrite(address1, data1))
	mov R18,R20
	mov R16,R22
	clr R17
	xcall _EEPROMwrite
	cpi R16,0
	cpc R16,R17
	brne L20
X2:
	.dbline -2
L19:
	xcall pop_gset2
	.dbline 0 ; func end
	ret
	.dbsym r data1 20 c
	.dbsym r address1 22 c
	.dbend
	.dbfunc e SWITCH_ENCODER1 _SWITCH_ENCODER1 fV
	.even
_SWITCH_ENCODER1::
	.dbline -1
	.dbline 83
; 	WDR();
; }
; /**************************************************************/
; void SWITCH_ENCODER1(void)
; {
	.dbline 84
;  encoder1_data = READ_ENCODER1();		 //read the encoder pins
	xcall _READ_ENCODER1
	sts _encoder1_data,R16
	.dbline 85
;  TRANSLATE_ENCODER1(encoder1_data);		 //this routine translates the encoder data
	clr R17
	xcall _TRANSLATE_ENCODER1
	.dbline 86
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
	.dbline 90
; }
; /****************************************************************/
; void SHAFT_ENCODER1(void)
; {
	.dbline 91
;  encoder1_data = READ_SHAFT_ENCODER1();		 //read the encoder pins
	xcall _READ_SHAFT_ENCODER1
	sts _encoder1_data,R16
	.dbline 92
;  TRANSLATE_SHAFT_ENCODER1(encoder1_data); //this routine translates the encoder data
	clr R17
	xcall _TRANSLATE_SHAFT_ENCODER1
	.dbline 93
;  PROCESS_SHAFT_ENCODER1(shaft_encoder1); //this routine processes the shaft encoder data
	lds R16,_shaft_encoder1
	clr R17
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
	.dbline 99
; }
; 
; /*****************************************************************/
; 
; unsigned char READ_ENCODER1(void)
; {
	.dbline 104
; 	 unsigned char i;
; 	 
; 	 /* Read Portc pins */
; 
; 	 i = PINE;
	in R16,0x1
	.dbline 106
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
	.dbline 110
; }	 
; /**************************************************************/
; void DEBOUNCE_ENCODER1(void)
; {
	.dbline 111
;  if (release1 == 1){
	lds R24,_release1
	cpi R24,1
	brne L27
	.dbline 111
	.dbline 112
;  	if (switch1_counter < SWITCH1_DEBOUNCE)
	lds R24,_switch1_counter
	cpi R24,255
	brsh L29
	.dbline 113
; 	   ++switch1_counter;
	subi R24,255    ; addi 1
	sts _switch1_counter,R24
	xjmp L30
L29:
	.dbline 114
; 	else{
	.dbline 115
; 		switch1_counter = 0;
	clr R2
	sts _switch1_counter,R2
	.dbline 116
; 		release1 = 0;
	sts _release1,R2
	.dbline 117
; 		switch1 = 0;
	clr R3
	sts _switch1+1,R3
	sts _switch1,R2
	.dbline 118
; 		}
L30:
	.dbline 119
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
	.dbline 123
; 	}
; }
; /****************************************************************/
; unsigned char READ_SHAFT_ENCODER1(void)
; {
	.dbline 128
; 	 unsigned char i;
; 	 
; 	 /* Read Portf pins */
; 
; 	 i = PINF;
	in R16,0x0
	.dbline 130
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
	xcall push_gset1
	.dbline -1
	.dbline 134
; }	
; /**************************************************************/
; void TRANSLATE_SHAFT_ENCODER1(unsigned char encoder1)
; {
	.dbline 135
	mov R20,R16
	clr R21
	andi R20,3
	andi R21,0
	cpi R20,0
	cpc R20,R21
	breq L36
X3:
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	breq L38
	cpi R20,2
	ldi R30,0
	cpc R21,R30
	breq L37
	xjmp L33
X4:
	.dbline 135
; 	 switch (encoder1 & 0x03){
L36:
	.dbline 137
; 	 	case 0:
; 	 		 shaft_encoder1 = 0;	   // encoder1 switch is pressed
	clr R2
	sts _shaft_encoder1,R2
	.dbline 138
; 			 break;
	xjmp L34
L37:
	.dbline 140
; 	 	case 2:
; 	 		 shaft_encoder1 = 2;
	ldi R24,2
	sts _shaft_encoder1,R24
	.dbline 141
; 			 break;
	xjmp L34
L38:
	.dbline 143
; 	 	case 1:
; 	 		 shaft_encoder1 = 1;
	ldi R24,1
	sts _shaft_encoder1,R24
	.dbline 144
; 			 break;
	xjmp L34
L33:
	.dbline 146
	ldi R24,3
	sts _shaft_encoder1,R24
	.dbline 147
L34:
	.dbline -2
L32:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r encoder1 16 c
	.dbend
	.dbfunc e PROCESS_SHAFT_ENCODER1 _PROCESS_SHAFT_ENCODER1 fV
	.area func_lit(rom, con, rel)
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
	.dbfile H:\AMS8\AMS82\Software\Atmel\Ams8e-5\v200w\mode5\common.c
;          shaft -> R20
	.even
_PROCESS_SHAFT_ENCODER1::
	xcall push_gset1
	mov R20,R16
	.dbline -1
	.dbline 151
; 	 	default:
; 	 		 shaft_encoder1 = 3;
; 		}	
; }
; /***************************************************************/
; void PROCESS_SHAFT_ENCODER1(unsigned char shaft)
; {
	.dbline 154
	mov R2,R20
	clr R3
	lds R20,_encoder_state1
	clr R21
	add R20,R2
	adc R21,R3
	cpi R20,0
	ldi R30,0
	cpc R21,R30
	brge X6
	xjmp L40
X6:
	ldi R24,30
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge X7
	xjmp L40
X7:
	ldi R16,2
	ldi R17,0
	movw R18,R20
	xcall empy16s
	movw R30,R16
	ldi R24,<L74
	ldi R25,>L74
	add R30,R24
	adc R31,R25
	lpm R0,Z+
	lpm R1,Z
	movw R30,R0
	ijmp
X5:
	.dbline 154
; 	// i is the state machine status 
; 	 
; 	 switch (encoder_state1+shaft){
L43:
	.dbline 156
; 	 case 0:
; 	 	  encoder_state1 = 0;
	clr R2
	sts _encoder_state1,R2
	.dbline 157
; 		  break;
	xjmp L41
L44:
	.dbline 159
; 	 case 1:
; 	 	  encoder_state1 = 20;
	ldi R24,20
	sts _encoder_state1,R24
	.dbline 160
; 		  break;
	xjmp L41
L45:
	.dbline 162
; 	 case 2: 
; 	 	  encoder_state1 = 8;
	ldi R24,8
	sts _encoder_state1,R24
	.dbline 163
; 		  encoder_action1 = 1;
	ldi R24,1
	sts _encoder_action1,R24
	.dbline 165
; 		  //SIEMENS8_lcd_display(line3);
; 	   	  break;
	xjmp L41
L46:
	.dbline 167
; 	 case 3:
; 	 	  encoder_state1 = 0;
	clr R2
	sts _encoder_state1,R2
	.dbline 168
; 		  break;
	xjmp L41
L47:
	.dbline 172
; 
; 
; 	 case 4:
; 	 	  encoder_state1 = 0;
	clr R2
	sts _encoder_state1,R2
	.dbline 173
; 		  break;
	xjmp L41
L48:
	.dbline 175
; 	 case 5:
; 	 	  encoder_state1 = 4;
	ldi R24,4
	sts _encoder_state1,R24
	.dbline 176
; 		  break;
	xjmp L41
L49:
	.dbline 178
; 	 case 6:
; 	 	  encoder_state1 = 4;
	ldi R24,4
	sts _encoder_state1,R24
	.dbline 179
; 		  break;
	xjmp L41
L50:
	.dbline 181
; 	 case 7:
; 	 	  encoder_state1 = 28;
	ldi R24,28
	sts _encoder_state1,R24
	.dbline 182
; 		  break;
	xjmp L41
L51:
	.dbline 186
; 
; 
; 	 case 8:
; 	 	  encoder_state1 = 16;
	ldi R24,16
	sts _encoder_state1,R24
	.dbline 187
; 		  break;
	xjmp L41
L52:
	.dbline 189
; 	 case 9:
; 	 	  encoder_state1 = 8;
	ldi R24,8
	sts _encoder_state1,R24
	.dbline 190
; 		  break;
	xjmp L41
L53:
	.dbline 192
; 	 case 10:
; 	 	  encoder_state1 = 8;
	ldi R24,8
	sts _encoder_state1,R24
	.dbline 193
; 		  break;
	xjmp L41
L54:
	.dbline 195
; 	 case 11:
; 	 	  encoder_state1 = 12;
	ldi R24,12
	sts _encoder_state1,R24
	.dbline 196
; 		  break;
	xjmp L41
L55:
	.dbline 200
; 
; 
; 	 case 12:
; 	 	  encoder_state1 = 12;
	ldi R24,12
	sts _encoder_state1,R24
	.dbline 201
; 		  break;
	xjmp L41
L56:
	.dbline 203
; 	 case 13:
; 	 	  encoder_state1 = 4;
	ldi R24,4
	sts _encoder_state1,R24
	.dbline 204
; 		  break;
	xjmp L41
L57:
	.dbline 206
; 	 case 14:
; 	 	  encoder_state1 = 24;
	ldi R24,24
	sts _encoder_state1,R24
	.dbline 207
; 		  break;
	xjmp L41
L58:
	.dbline 209
; 	 case 15:
; 	 	  encoder_state1 = 12;
	ldi R24,12
	sts _encoder_state1,R24
	.dbline 210
; 		  break;
	xjmp L41
L59:
	.dbline 214
; 
; 
; 	 case 16:
; 	 	  encoder_state1 = 16;
	ldi R24,16
	sts _encoder_state1,R24
	.dbline 215
; 		  break;
	xjmp L41
L60:
	.dbline 217
; 	 case 17:
; 	 	  encoder_state1 = 20;
	ldi R24,20
	sts _encoder_state1,R24
	.dbline 218
; 		  encoder_action1 = 2;
	ldi R24,2
	sts _encoder_action1,R24
	.dbline 220
; 		  //SIEMENS8_lcd_display(line1);
; 	   	  break;
	xjmp L41
L61:
	.dbline 222
; 	 case 18:
; 	 	  encoder_state1 = 8;
	ldi R24,8
	sts _encoder_state1,R24
	.dbline 223
; 		  break;
	xjmp L41
L62:
	.dbline 225
; 	 case 19:
; 	 	  encoder_state1 = 16;
	ldi R24,16
	sts _encoder_state1,R24
	.dbline 226
; 		  break;
	xjmp L41
L63:
	.dbline 230
; 
; 
; 	 case 20:
; 	 	  encoder_state1 = 0;
	clr R2
	sts _encoder_state1,R2
	.dbline 231
; 		  break;
	xjmp L41
L64:
	.dbline 233
; 	 case 21:
; 	 	  encoder_state1 = 20;
	ldi R24,20
	sts _encoder_state1,R24
	.dbline 234
; 		  break;
	xjmp L41
L65:
	.dbline 236
; 	 case 22:
; 	 	  encoder_state1 = 20;
	ldi R24,20
	sts _encoder_state1,R24
	.dbline 237
; 		  break;
	xjmp L41
L66:
	.dbline 239
; 	 case 23:
; 	 	  encoder_state1 = 28;
	ldi R24,28
	sts _encoder_state1,R24
	.dbline 240
; 		  break;
	xjmp L41
L67:
	.dbline 244
; 
; 
; 	 case 24:
; 	 	  encoder_state1 = 16;
	ldi R24,16
	sts _encoder_state1,R24
	.dbline 245
; 		  break;
	xjmp L41
L68:
	.dbline 247
; 	 case 25:
; 	 	  encoder_state1 = 24;
	ldi R24,24
	sts _encoder_state1,R24
	.dbline 248
; 		  break;
	xjmp L41
L69:
	.dbline 250
; 	 case 26:
; 	 	  encoder_state1 = 24;
	ldi R24,24
	sts _encoder_state1,R24
	.dbline 251
; 		  break;
	xjmp L41
L70:
	.dbline 253
; 	 case 27:
; 	 	  encoder_state1 = 12;
	ldi R24,12
	sts _encoder_state1,R24
	.dbline 254
; 		  break;
	xjmp L41
L71:
	.dbline 258
; 
; 
; 	 case 28:
; 	 	  encoder_state1 = 28;
	ldi R24,28
	sts _encoder_state1,R24
	.dbline 259
; 		  break;
	xjmp L41
L72:
	.dbline 261
; 	 case 29:
; 	 	  encoder_state1 = 4;
	ldi R24,4
	sts _encoder_state1,R24
	.dbline 262
; 		  break;
	xjmp L41
L73:
	.dbline 264
; 	 case 30:
; 	 	  encoder_state1 = 24;
	ldi R24,24
	sts _encoder_state1,R24
	.dbline 265
; 		  break;
	xjmp L41
L40:
	.dbline 267
	ldi R24,28
	sts _encoder_state1,R24
	.dbline 268
L41:
	.dbline -2
L39:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r shaft 20 c
	.dbend
	.dbfunc e SWITCH_ENCODER2 _SWITCH_ENCODER2 fV
	.even
_SWITCH_ENCODER2::
	.dbline -1
	.dbline 272
; 	 default:
; 	 	  encoder_state1 = 28;
; 	}
; }
; /***** THIS IS THE END OF THE SHAFT ENCODER 1 SUBROUTINES ******/
; void SWITCH_ENCODER2(void)
; {
	.dbline 273
;  encoder2_data = READ_ENCODER2();		 //read the encoder pins
	xcall _READ_ENCODER2
	sts _encoder2_data,R16
	.dbline 274
;  TRANSLATE_ENCODER2(encoder2_data);		 //this routine translates the encoder data
	clr R17
	xcall _TRANSLATE_ENCODER2
	.dbline 275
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
	.dbline 280
; }
; 
; /****************************************************************/
; unsigned char READ_ENCODER2(void)
; {
	.dbline 285
; 	 unsigned char i;
; 	 
; 	  /* Read Porte pins */
; 
; 	 i = PINE;
	in R16,0x1
	.dbline 287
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
	.dbline 291
; }	
; /**************************************************************/
; void DEBOUNCE_ENCODER2(void)
; {
	.dbline 292
;  if (release2 == 1){
	lds R24,_release2
	cpi R24,1
	brne L78
	.dbline 292
	.dbline 293
;  	if (switch2_counter < SWITCH2_DEBOUNCE)
	lds R24,_switch2_counter
	cpi R24,255
	brsh L80
	.dbline 294
; 	   ++switch2_counter;
	subi R24,255    ; addi 1
	sts _switch2_counter,R24
	xjmp L81
L80:
	.dbline 295
; 	else{
	.dbline 296
; 		switch2_counter = 0;
	clr R2
	sts _switch2_counter,R2
	.dbline 297
; 		release2 = 0;
	sts _release2,R2
	.dbline 298
; 		switch2 = 0;
	clr R3
	sts _switch2+1,R3
	sts _switch2,R2
	.dbline 299
; 		}
L81:
	.dbline 300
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
	.dbline 304
; 	}
; }
; /*****************************************************************/
; void SHAFT_ENCODER2(void)
; {
	.dbline 305
;  encoder2_data = READ_SHAFT_ENCODER2();		 //read the encoder pins
	xcall _READ_SHAFT_ENCODER2
	sts _encoder2_data,R16
	.dbline 306
;  TRANSLATE_SHAFT_ENCODER2(encoder2_data); //this routine translates the encoder data
	clr R17
	xcall _TRANSLATE_SHAFT_ENCODER2
	.dbline 307
;  PROCESS_SHAFT_ENCODER2(shaft_encoder2); //this routine processes the shaft encoder data
	lds R16,_shaft_encoder2
	clr R17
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
	.dbline 312
; }
; 		
; /*****************************************************************/
; unsigned char READ_SHAFT_ENCODER2(void)
; {
	.dbline 317
; 	 unsigned char i;
; 	 
; 	  /* Read Portd pins */
; 
; 	 i = PIND;
	in R16,0x10
	.dbline 319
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
	xcall push_gset1
	.dbline -1
	.dbline 323
; }	 	
; /**************************************************************/
; void TRANSLATE_SHAFT_ENCODER2(unsigned char encoder2)
; {
	.dbline 324
	mov R20,R16
	clr R21
	andi R20,3
	andi R21,0
	cpi R20,0
	cpc R20,R21
	breq L88
X8:
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	breq L90
	cpi R20,2
	ldi R30,0
	cpc R21,R30
	breq L89
	xjmp L85
X9:
	.dbline 324
; 	 switch (encoder2 & 0x03){
L88:
	.dbline 326
; 	 	case 0:
; 	 		 shaft_encoder2 = 0;	   // encoder2 switch is pressed
	clr R2
	sts _shaft_encoder2,R2
	.dbline 327
; 			 break;
	xjmp L86
L89:
	.dbline 329
; 	 	case 2:
; 	 		 shaft_encoder2 = 1;
	ldi R24,1
	sts _shaft_encoder2,R24
	.dbline 330
; 			 break;
	xjmp L86
L90:
	.dbline 332
; 	 	case 1:
; 	 		 shaft_encoder2 = 2;
	ldi R24,2
	sts _shaft_encoder2,R24
	.dbline 333
; 			 break;
	xjmp L86
L85:
	.dbline 335
	ldi R24,3
	sts _shaft_encoder2,R24
	.dbline 336
L86:
	.dbline -2
L84:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r encoder2 16 c
	.dbend
	.dbfunc e PROCESS_SHAFT_ENCODER2 _PROCESS_SHAFT_ENCODER2 fV
	.area func_lit(rom, con, rel)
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
	.dbfile H:\AMS8\AMS82\Software\Atmel\Ams8e-5\v200w\mode5\common.c
;          shaft -> R20
	.even
_PROCESS_SHAFT_ENCODER2::
	xcall push_gset1
	mov R20,R16
	.dbline -1
	.dbline 341
; 	 	default:
; 	 		 shaft_encoder2 = 3;
; 		}	
; }		
; 
; /***************************************************************/
; void PROCESS_SHAFT_ENCODER2(unsigned char shaft)
; {
	.dbline 345
	mov R2,R20
	clr R3
	lds R20,_encoder_state2
	clr R21
	add R20,R2
	adc R21,R3
	cpi R20,0
	ldi R30,0
	cpc R21,R30
	brge X11
	xjmp L92
X11:
	ldi R24,30
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge X12
	xjmp L92
X12:
	ldi R16,2
	ldi R17,0
	movw R18,R20
	xcall empy16s
	movw R30,R16
	ldi R24,<L126
	ldi R25,>L126
	add R30,R24
	adc R31,R25
	lpm R0,Z+
	lpm R1,Z
	movw R30,R0
	ijmp
X10:
	.dbline 345
;   //if (screen == MIX_GAIN_SCREEN){
; 	// i is the state machine status 
; 	 
; 	 switch (encoder_state2+shaft){
L95:
	.dbline 347
; 	 case 0:
; 	 	  encoder_state2 = 0;
	clr R2
	sts _encoder_state2,R2
	.dbline 348
; 		  break;
	xjmp L93
L96:
	.dbline 350
; 	 case 1:
; 	 	  encoder_state2 = 20;
	ldi R24,20
	sts _encoder_state2,R24
	.dbline 351
; 		  break;
	xjmp L93
L97:
	.dbline 353
; 	 case 2: 
; 	 	  encoder_state2 = 8;
	ldi R24,8
	sts _encoder_state2,R24
	.dbline 354
; 		  encoder_action2 = 1;
	ldi R24,1
	sts _encoder_action2,R24
	.dbline 356
; 		  //SIEMENS8_lcd_display(line3);
; 	   	  break;
	xjmp L93
L98:
	.dbline 358
; 	 case 3:
; 	 	  encoder_state2 = 0;
	clr R2
	sts _encoder_state2,R2
	.dbline 359
; 		  break;
	xjmp L93
L99:
	.dbline 363
; 
; 
; 	 case 4:
; 	 	  encoder_state2 = 0;
	clr R2
	sts _encoder_state2,R2
	.dbline 364
; 		  break;
	xjmp L93
L100:
	.dbline 366
; 	 case 5:
; 	 	  encoder_state2 = 4;
	ldi R24,4
	sts _encoder_state2,R24
	.dbline 367
; 		  break;
	xjmp L93
L101:
	.dbline 369
; 	 case 6:
; 	 	  encoder_state2 = 4;
	ldi R24,4
	sts _encoder_state2,R24
	.dbline 370
; 		  break;
	xjmp L93
L102:
	.dbline 372
; 	 case 7:
; 	 	  encoder_state2 = 28;
	ldi R24,28
	sts _encoder_state2,R24
	.dbline 373
; 		  break;
	xjmp L93
L103:
	.dbline 377
; 
; 
; 	 case 8:
; 	 	  encoder_state2 = 16;
	ldi R24,16
	sts _encoder_state2,R24
	.dbline 378
; 		  break;
	xjmp L93
L104:
	.dbline 380
; 	 case 9:
; 	 	  encoder_state2 = 8;
	ldi R24,8
	sts _encoder_state2,R24
	.dbline 381
; 		  break;
	xjmp L93
L105:
	.dbline 383
; 	 case 10:
; 	 	  encoder_state2 = 8;
	ldi R24,8
	sts _encoder_state2,R24
	.dbline 384
; 		  break;
	xjmp L93
L106:
	.dbline 386
; 	 case 11:
; 	 	  encoder_state2 = 12;
	ldi R24,12
	sts _encoder_state2,R24
	.dbline 387
; 		  break;
	xjmp L93
L107:
	.dbline 391
; 
; 
; 	 case 12:
; 	 	  encoder_state2 = 12;
	ldi R24,12
	sts _encoder_state2,R24
	.dbline 392
; 		  break;
	xjmp L93
L108:
	.dbline 394
; 	 case 13:
; 	 	  encoder_state2 = 4;
	ldi R24,4
	sts _encoder_state2,R24
	.dbline 395
; 		  break;
	xjmp L93
L109:
	.dbline 397
; 	 case 14:
; 	 	  encoder_state2 = 24;
	ldi R24,24
	sts _encoder_state2,R24
	.dbline 398
; 		  break;
	xjmp L93
L110:
	.dbline 400
; 	 case 15:
; 	 	  encoder_state2 = 12;
	ldi R24,12
	sts _encoder_state2,R24
	.dbline 401
; 		  break;
	xjmp L93
L111:
	.dbline 405
; 
; 
; 	 case 16:
; 	 	  encoder_state2 = 16;
	ldi R24,16
	sts _encoder_state2,R24
	.dbline 406
; 		  break;
	xjmp L93
L112:
	.dbline 408
; 	 case 17:
; 	 	  encoder_state2 = 20;
	ldi R24,20
	sts _encoder_state2,R24
	.dbline 409
; 		  encoder_action2 = 2;
	ldi R24,2
	sts _encoder_action2,R24
	.dbline 411
; 		  //SIEMENS8_lcd_display(line1);
; 	   	  break;
	xjmp L93
L113:
	.dbline 413
; 	 case 18:
; 	 	  encoder_state2 = 8;
	ldi R24,8
	sts _encoder_state2,R24
	.dbline 414
; 		  break;
	xjmp L93
L114:
	.dbline 416
; 	 case 19:
; 	 	  encoder_state2 = 16;
	ldi R24,16
	sts _encoder_state2,R24
	.dbline 417
; 		  break;
	xjmp L93
L115:
	.dbline 421
; 
; 
; 	 case 20:
; 	 	  encoder_state2 = 0;
	clr R2
	sts _encoder_state2,R2
	.dbline 422
; 		  break;
	xjmp L93
L116:
	.dbline 424
; 	 case 21:
; 	 	  encoder_state2 = 20;
	ldi R24,20
	sts _encoder_state2,R24
	.dbline 425
; 		  break;
	xjmp L93
L117:
	.dbline 427
; 	 case 22:
; 	 	  encoder_state2 = 20;
	ldi R24,20
	sts _encoder_state2,R24
	.dbline 428
; 		  break;
	xjmp L93
L118:
	.dbline 430
; 	 case 23:
; 	 	  encoder_state2 = 28;
	ldi R24,28
	sts _encoder_state2,R24
	.dbline 431
; 		  break;
	xjmp L93
L119:
	.dbline 435
; 
; 
; 	 case 24:
; 	 	  encoder_state2 = 16;
	ldi R24,16
	sts _encoder_state2,R24
	.dbline 436
; 		  break;
	xjmp L93
L120:
	.dbline 438
; 	 case 25:
; 	 	  encoder_state2 = 24;
	ldi R24,24
	sts _encoder_state2,R24
	.dbline 439
; 		  break;
	xjmp L93
L121:
	.dbline 441
; 	 case 26:
; 	 	  encoder_state2 = 24;
	ldi R24,24
	sts _encoder_state2,R24
	.dbline 442
; 		  break;
	xjmp L93
L122:
	.dbline 444
; 	 case 27:
; 	 	  encoder_state2 = 12;
	ldi R24,12
	sts _encoder_state2,R24
	.dbline 445
; 		  break;
	xjmp L93
L123:
	.dbline 449
; 
; 
; 	 case 28:
; 	 	  encoder_state2 = 28;
	ldi R24,28
	sts _encoder_state2,R24
	.dbline 450
; 		  break;
	xjmp L93
L124:
	.dbline 452
; 	 case 29:
; 	 	  encoder_state2 = 4;
	ldi R24,4
	sts _encoder_state2,R24
	.dbline 453
; 		  break;
	xjmp L93
L125:
	.dbline 455
; 	 case 30:
; 	 	  encoder_state2 = 24;
	ldi R24,24
	sts _encoder_state2,R24
	.dbline 456
; 		  break;
	xjmp L93
L92:
	.dbline 458
; 	 default:
; 	 	  encoder_state2 = 28;
	ldi R24,28
	sts _encoder_state2,R24
	.dbline 459
; 	}
L93:
	.dbline 460
;  encoder_state2_fine = encoder_state2;
	lds R2,_encoder_state2
	sts _encoder_state2_fine,R2
	.dbline -2
L91:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbsym r shaft 20 c
	.dbend
	.area bss(ram, con, rel)
	.dbfile H:\AMS8\AMS82\Software\Atmel\Ams8e-5\v200w\mode5\common.c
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
