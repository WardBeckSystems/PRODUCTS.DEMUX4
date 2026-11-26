	.module common.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\AMS8-5\v2200\common.c
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\AMS8-5\v2200\common.c
_encoder_state1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\AMS8-5\v2200\common.c
	.dbsym e encoder_state1 _encoder_state1 c
_encoder_state2::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\AMS8-5\v2200\common.c
	.dbsym e encoder_state2 _encoder_state2 c
_encoder_state2_large::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\AMS8-5\v2200\common.c
	.dbsym e encoder_state2_large _encoder_state2_large c
_encoder_state2_fine::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\AMS8-5\v2200\common.c
	.dbsym e encoder_state2_fine _encoder_state2_fine c
_counter::
	.blkb 1
	.area idata
	.byte 254
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\AMS8-5\v2200\common.c
	.dbsym e counter _counter c
_LARGE_change::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\AMS8-5\v2200\common.c
	.dbsym e LARGE_change _LARGE_change c
_FINE_change::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\AMS8-5\v2200\common.c
	.dbsym e FINE_change _FINE_change c
_FINE_counter::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\AMS8-5\v2200\common.c
	.dbsym e FINE_counter _FINE_counter c
_volume_setup_level::
	.blkb 1
	.area idata
	.byte 30
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\AMS8-5\v2200\common.c
	.dbsym e volume_setup_level _volume_setup_level c
_volume_setup_hundreds::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\AMS8-5\v2200\common.c
	.dbsym e volume_setup_hundreds _volume_setup_hundreds c
_volume_setup_tens::
	.blkb 1
	.area idata
	.byte 3
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\AMS8-5\v2200\common.c
	.dbsym e volume_setup_tens _volume_setup_tens c
_volume_setup_ones::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\AMS8-5\v2200\common.c
	.dbsym e volume_setup_ones _volume_setup_ones c
_volume_setup::
	.blkb 2
	.area idata
	.byte 'V,'o
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\AMS8-5\v2200\common.c
	.blkb 2
	.area idata
	.byte 'l,32
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\AMS8-5\v2200\common.c
	.blkb 2
	.area idata
	.byte 32,45
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\AMS8-5\v2200\common.c
	.blkb 2
	.area idata
	.byte 51,48
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\AMS8-5\v2200\common.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\AMS8-5\v2200\common.c
	.dbsym e volume_setup _volume_setup A[9:9]c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\AMS8-5\v2200\common.c
	.dbfunc e wait_ms _wait_ms fV
;              i -> R20,R21
;           time -> R16,R17
	.even
_wait_ms::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 38
; #include "common.h"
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
; extern unsigned char source;
; extern unsigned char aes75_enabled, aes110_enabled, analog_enabled, sdi12_enabled, sdi34_enabled;
; extern unsigned char sdi56_enabled, sdi78_enabled; //Ali-Add
; extern unsigned char inputs_enabled;
; extern unsigned char screen_display;
; extern unsigned char audio_source;
; extern unsigned char refresh;
; extern unsigned char screen;
; extern unsigned char audio_source_max, audio_source_min;
; extern unsigned char analog_available;
; unsigned char volume_setup_level = VOLUME_START_UP, volume_setup_hundreds = VOL_HUND_START, volume_setup_tens = VOL_TENS_START, volume_setup_ones = VOL_ONES_START;
; char volume_setup[] = {chV, cho, chl, SPACE, SPACE, DASH, NO3, NO0, NULL};
; 
; unsigned char READ_SHAFT_ENCODER2(void);
; void TRANSLATE_SHAFT_ENCODER2(unsigned char encoder2);
; void PROCESS_SHAFT_ENCODER2(unsigned char shaft);
; unsigned char SOURCE_CHANGE(unsigned char input_source);
; unsigned char SAVE_SOURCE(unsigned char data);
; void PROCESS_VOLUME_SETUP_INFORMATION(void);
; 
; /****************************************************************/
; /*	This section for initialization and useful subroutines  	*/
; /****************************************************************/
; void wait_ms(int time)
; {
	xjmp L3
L2:
	.dbline 41
; 	int i;
; 	
; 	while(time){
	.dbline 42
; 	 		  for(i=0;i<100;i++)
	clr R20
	clr R21
L5:
	.dbline 43
; 			  	  WDR();		  // this loop equals one ms
	wdr
L6:
	.dbline 42
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 42
	cpi R20,100
	ldi R30,0
	cpc R21,R30
	brlt L5
X0:
	.dbline 45
; 	 		  
; 			  --time;
	subi R16,1
	sbci R17,0
	.dbline 46
; 			  }
L3:
	.dbline 41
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
	.dbline 51
; 			  
; }	 
; /*************************************************************/
; void wait_us(int time)
; {
	xjmp L11
L10:
	.dbline 54
; 	int i;
; 	
; 	while(time){
	.dbline 55
; 	 		  for(i=0;i<=1;i++)
	clr R20
	clr R21
L13:
	.dbline 56
; 			  	  WDR();		  // this loop equals one us
	wdr
L14:
	.dbline 55
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 55
	ldi R24,1
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge L13
X2:
	.dbline 58
; 	 		  
; 			  --time;
	subi R16,1
	sbci R17,0
	.dbline 59
; 			  }
L11:
	.dbline 54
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
	.dbline 67
; 			  
; }	 		
; /****************************************************************/
; //Watchdog initialisation
; // prescale: 16K cycles
; 
; void watchdog_init(void)
; {
	.dbline 68
;  	 WDR(); 				//this prevents a timeout on enabling
	wdr
	.dbline 69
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
	.dbline 75
; }
; /***************************************************************/
; /*	This is the section for the EEPROM subroutines			   */
; /***************************************************************/
; void EEPROM_initialization(void)
; {
	.dbline 77
;  // Reset the EEPROM control and data registers
;  EEDR = 0;
	clr R2
	out 0x1d,R2
	.dbline 78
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
	.dbline 82
; }
; /*************************************************************/
; void SAVE_DATA(unsigned char address1, unsigned char data1)
; {
	xjmp L21
L20:
	.dbline 84
;  while (EEPROMwrite(address1, data1))
; 	WDR();
	wdr
L21:
	.dbline 83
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
	.dbfunc e READ_ENCODER1 _READ_ENCODER1 fc
;              i -> R16
	.even
_READ_ENCODER1::
	.dbline -1
	.dbline 89
; }
; /*****************************************************************/
; 
; unsigned char READ_ENCODER1(void)
; {
	.dbline 94
; 	 unsigned char i;
; 	 
; 	 /* Read Portc pins */
; 
; 	 i = PINE;
	in R16,0x1
	.dbline 96
; 	 
; 	 return i;
	.dbline -2
L23:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbend
	.dbfunc e DEBOUNCE_ENCODER1 _DEBOUNCE_ENCODER1 fV
	.even
_DEBOUNCE_ENCODER1::
	.dbline -1
	.dbline 100
; }	 
; /**************************************************************/
; void DEBOUNCE_ENCODER1(void)
; {
	.dbline 101
;  if (release1 == 1){
	lds R24,_release1
	cpi R24,1
	brne L25
X5:
	.dbline 101
	.dbline 102
;  	if (switch1_counter < SWITCH1_DEBOUNCE)
	lds R24,_switch1_counter
	cpi R24,255
	brsh L27
X6:
	.dbline 103
; 	   ++switch1_counter;
	subi R24,255    ; addi 1
	sts _switch1_counter,R24
	xjmp L28
L27:
	.dbline 104
; 	else{
	.dbline 105
; 		switch1_counter = 0;
	clr R2
	sts _switch1_counter,R2
	.dbline 106
; 		release1 = 0;
	sts _release1,R2
	.dbline 107
; 		switch1 = 0;
	clr R3
	sts _switch1+1,R3
	sts _switch1,R2
	.dbline 108
; 		}
L28:
	.dbline 109
; 	}
L25:
	.dbline -2
L24:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e READ_SHAFT_ENCODER1 _READ_SHAFT_ENCODER1 fc
;              i -> R16
	.even
_READ_SHAFT_ENCODER1::
	.dbline -1
	.dbline 113
; }
; /****************************************************************/
; unsigned char READ_SHAFT_ENCODER1(void)
; {
	.dbline 118
; 	 unsigned char i;
; 	 
; 	 /* Read Portf pins */
; 
; 	 i = PINF;
	in R16,0x0
	.dbline 120
; 	 
; 	 return i;
	.dbline -2
L29:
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
	.dbline 124
; }	
; /**************************************************************/
; void TRANSLATE_SHAFT_ENCODER1(unsigned char encoder1)
; {
	.dbline 125
; 	 switch (encoder1 & 0x03){
	mov R20,R16
	clr R21
	andi R20,3
	andi R21,0
	cpi R20,0
	cpc R20,R21
	breq L34
X7:
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	breq L36
X8:
	cpi R20,2
	ldi R30,0
	cpc R21,R30
	breq L35
X9:
	xjmp L31
L34:
	.dbline 127
; 	 	case 0:
; 	 		 shaft_encoder1 = 0;	   // encoder1 switch is pressed
	clr R2
	sts _shaft_encoder1,R2
	.dbline 128
; 			 break;
	xjmp L32
L35:
	.dbline 130
; 	 	case 2:
; 	 		 shaft_encoder1 = 2;
	ldi R24,2
	sts _shaft_encoder1,R24
	.dbline 131
; 			 break;
	xjmp L32
L36:
	.dbline 133
; 	 	case 1:
; 	 		 shaft_encoder1 = 1;
	ldi R24,1
	sts _shaft_encoder1,R24
	.dbline 134
; 			 break;
	xjmp L32
L31:
	.dbline 136
; 	 	default:
; 	 		 shaft_encoder1 = 3;
	ldi R24,3
	sts _shaft_encoder1,R24
	.dbline 137
; 		}	
L32:
	.dbline -2
L30:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r encoder1 16 c
	.dbend
	.dbfunc e PROCESS_SHAFT_ENCODER1 _PROCESS_SHAFT_ENCODER1 fV
	.area  func_lit(rom, con, rel)
L72:
	.word `L41
	.word `L42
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
	.area text(rom, con, rel)
;          shaft -> R16
	.even
_PROCESS_SHAFT_ENCODER1::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 141
; }
; /***************************************************************/
; void PROCESS_SHAFT_ENCODER1(unsigned char shaft)
; {
	.dbline 144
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
	xjmp L38
X13:
X10:
	ldi R24,30
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge X14
	xjmp L38
X14:
X11:
	ldi R24,<L72
	ldi R25,>L72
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
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\AMS8-5\v2200\common.c
	.dbline 144
L41:
	.dbline 146
; 	 case 0:
; 	 	  encoder_state1 = 0;
	clr R2
	sts _encoder_state1,R2
	.dbline 147
; 		  break;
	xjmp L39
L42:
	.dbline 149
; 	 case 1:
; 	 	  encoder_state1 = 20;
	ldi R24,20
	sts _encoder_state1,R24
	.dbline 150
; 		  break;
	xjmp L39
L43:
	.dbline 152
; 	 case 2: 
; 	 	  encoder_state1 = 8;
	ldi R24,8
	sts _encoder_state1,R24
	.dbline 153
; 		  encoder_action1 = 1;
	ldi R24,1
	sts _encoder_action1,R24
	.dbline 155
; 		  //SIEMENS8_lcd_display(line3);
; 	   	  break;
	xjmp L39
L44:
	.dbline 157
; 	 case 3:
; 	 	  encoder_state1 = 0;
	clr R2
	sts _encoder_state1,R2
	.dbline 158
; 		  break;
	xjmp L39
L45:
	.dbline 162
; 
; 
; 	 case 4:
; 	 	  encoder_state1 = 0;
	clr R2
	sts _encoder_state1,R2
	.dbline 163
; 		  break;
	xjmp L39
L46:
	.dbline 165
; 	 case 5:
; 	 	  encoder_state1 = 4;
	ldi R24,4
	sts _encoder_state1,R24
	.dbline 166
; 		  break;
	xjmp L39
L47:
	.dbline 168
; 	 case 6:
; 	 	  encoder_state1 = 4;
	ldi R24,4
	sts _encoder_state1,R24
	.dbline 169
; 		  break;
	xjmp L39
L48:
	.dbline 171
; 	 case 7:
; 	 	  encoder_state1 = 28;
	ldi R24,28
	sts _encoder_state1,R24
	.dbline 172
; 		  break;
	xjmp L39
L49:
	.dbline 176
; 
; 
; 	 case 8:
; 	 	  encoder_state1 = 16;
	ldi R24,16
	sts _encoder_state1,R24
	.dbline 177
; 		  break;
	xjmp L39
L50:
	.dbline 179
; 	 case 9:
; 	 	  encoder_state1 = 8;
	ldi R24,8
	sts _encoder_state1,R24
	.dbline 180
; 		  break;
	xjmp L39
L51:
	.dbline 182
; 	 case 10:
; 	 	  encoder_state1 = 8;
	ldi R24,8
	sts _encoder_state1,R24
	.dbline 183
; 		  break;
	xjmp L39
L52:
	.dbline 185
; 	 case 11:
; 	 	  encoder_state1 = 12;
	ldi R24,12
	sts _encoder_state1,R24
	.dbline 186
; 		  break;
	xjmp L39
L53:
	.dbline 190
; 
; 
; 	 case 12:
; 	 	  encoder_state1 = 12;
	ldi R24,12
	sts _encoder_state1,R24
	.dbline 191
; 		  break;
	xjmp L39
L54:
	.dbline 193
; 	 case 13:
; 	 	  encoder_state1 = 4;
	ldi R24,4
	sts _encoder_state1,R24
	.dbline 194
; 		  break;
	xjmp L39
L55:
	.dbline 196
; 	 case 14:
; 	 	  encoder_state1 = 24;
	ldi R24,24
	sts _encoder_state1,R24
	.dbline 197
; 		  break;
	xjmp L39
L56:
	.dbline 199
; 	 case 15:
; 	 	  encoder_state1 = 12;
	ldi R24,12
	sts _encoder_state1,R24
	.dbline 200
; 		  break;
	xjmp L39
L57:
	.dbline 204
; 
; 
; 	 case 16:
; 	 	  encoder_state1 = 16;
	ldi R24,16
	sts _encoder_state1,R24
	.dbline 205
; 		  break;
	xjmp L39
L58:
	.dbline 207
; 	 case 17:
; 	 	  encoder_state1 = 20;
	ldi R24,20
	sts _encoder_state1,R24
	.dbline 208
; 		  encoder_action1 = 2;
	ldi R24,2
	sts _encoder_action1,R24
	.dbline 210
; 		  //SIEMENS8_lcd_display(line1);
; 	   	  break;
	xjmp L39
L59:
	.dbline 212
; 	 case 18:
; 	 	  encoder_state1 = 8;
	ldi R24,8
	sts _encoder_state1,R24
	.dbline 213
; 		  break;
	xjmp L39
L60:
	.dbline 215
; 	 case 19:
; 	 	  encoder_state1 = 16;
	ldi R24,16
	sts _encoder_state1,R24
	.dbline 216
; 		  break;
	xjmp L39
L61:
	.dbline 220
; 
; 
; 	 case 20:
; 	 	  encoder_state1 = 0;
	clr R2
	sts _encoder_state1,R2
	.dbline 221
; 		  break;
	xjmp L39
L62:
	.dbline 223
; 	 case 21:
; 	 	  encoder_state1 = 20;
	ldi R24,20
	sts _encoder_state1,R24
	.dbline 224
; 		  break;
	xjmp L39
L63:
	.dbline 226
; 	 case 22:
; 	 	  encoder_state1 = 20;
	ldi R24,20
	sts _encoder_state1,R24
	.dbline 227
; 		  break;
	xjmp L39
L64:
	.dbline 229
; 	 case 23:
; 	 	  encoder_state1 = 28;
	ldi R24,28
	sts _encoder_state1,R24
	.dbline 230
; 		  break;
	xjmp L39
L65:
	.dbline 234
; 
; 
; 	 case 24:
; 	 	  encoder_state1 = 16;
	ldi R24,16
	sts _encoder_state1,R24
	.dbline 235
; 		  break;
	xjmp L39
L66:
	.dbline 237
; 	 case 25:
; 	 	  encoder_state1 = 24;
	ldi R24,24
	sts _encoder_state1,R24
	.dbline 238
; 		  break;
	xjmp L39
L67:
	.dbline 240
; 	 case 26:
; 	 	  encoder_state1 = 24;
	ldi R24,24
	sts _encoder_state1,R24
	.dbline 241
; 		  break;
	xjmp L39
L68:
	.dbline 243
; 	 case 27:
; 	 	  encoder_state1 = 12;
	ldi R24,12
	sts _encoder_state1,R24
	.dbline 244
; 		  break;
	xjmp L39
L69:
	.dbline 248
; 
; 
; 	 case 28:
; 	 	  encoder_state1 = 28;
	ldi R24,28
	sts _encoder_state1,R24
	.dbline 249
; 		  break;
	xjmp L39
L70:
	.dbline 251
; 	 case 29:
; 	 	  encoder_state1 = 4;
	ldi R24,4
	sts _encoder_state1,R24
	.dbline 252
; 		  break;
	xjmp L39
L71:
	.dbline 254
; 	 case 30:
; 	 	  encoder_state1 = 24;
	ldi R24,24
	sts _encoder_state1,R24
	.dbline 255
; 		  break;
	xjmp L39
L38:
	.dbline 257
; 	 default:
; 	 	  encoder_state1 = 28;
	ldi R24,28
	sts _encoder_state1,R24
	.dbline 258
; 	}
L39:
	.dbline -2
L37:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r shaft 16 c
	.dbend
	.dbfunc e READ_ENCODER2 _READ_ENCODER2 fc
;              i -> R16
	.even
_READ_ENCODER2::
	.dbline -1
	.dbline 263
; }
; /***** THIS IS THE END OF THE SHAFT ENCODER 1 SUBROUTINES ******/
; /****************************************************************/
; unsigned char READ_ENCODER2(void)
; {
	.dbline 268
; 	 unsigned char i;
; 	 
; 	  /* Read Porte pins */
; 
; 	 i = PINE;
	in R16,0x1
	.dbline 270
; 	 
; 	 return i;
	.dbline -2
L73:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbend
	.dbfunc e DEBOUNCE_ENCODER2 _DEBOUNCE_ENCODER2 fV
	.even
_DEBOUNCE_ENCODER2::
	.dbline -1
	.dbline 274
; }	
; /**************************************************************/
; void DEBOUNCE_ENCODER2(void)
; {
	.dbline 275
;  if (release2 == 1){
	lds R24,_release2
	cpi R24,1
	brne L75
X15:
	.dbline 275
	.dbline 276
;  	if (switch2_counter < SWITCH2_DEBOUNCE)
	lds R24,_switch2_counter
	cpi R24,255
	brsh L77
X16:
	.dbline 277
; 	   ++switch2_counter;
	subi R24,255    ; addi 1
	sts _switch2_counter,R24
	xjmp L78
L77:
	.dbline 278
; 	else{
	.dbline 279
; 		switch2_counter = 0;
	clr R2
	sts _switch2_counter,R2
	.dbline 280
; 		release2 = 0;
	sts _release2,R2
	.dbline 281
; 		switch2 = 0;
	clr R3
	sts _switch2+1,R3
	sts _switch2,R2
	.dbline 282
; 		}
L78:
	.dbline 283
; 	}
L75:
	.dbline -2
L74:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e SHAFT_ENCODER2 _SHAFT_ENCODER2 fV
	.even
_SHAFT_ENCODER2::
	.dbline -1
	.dbline 287
; }
; /*****************************************************************/
; void SHAFT_ENCODER2(void)
; {
	.dbline 288
;  encoder2_data = READ_SHAFT_ENCODER2();		 //read the encoder pins
	xcall _READ_SHAFT_ENCODER2
	sts _encoder2_data,R16
	.dbline 289
;  TRANSLATE_SHAFT_ENCODER2(encoder2_data); //this routine translates the encoder data
	xcall _TRANSLATE_SHAFT_ENCODER2
	.dbline 290
;  PROCESS_SHAFT_ENCODER2(shaft_encoder2); //this routine processes the shaft encoder data
	lds R16,_shaft_encoder2
	xcall _PROCESS_SHAFT_ENCODER2
	.dbline -2
L79:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e READ_SHAFT_ENCODER2 _READ_SHAFT_ENCODER2 fc
;              i -> R16
	.even
_READ_SHAFT_ENCODER2::
	.dbline -1
	.dbline 295
; }
; 		
; /*****************************************************************/
; unsigned char READ_SHAFT_ENCODER2(void)
; {
	.dbline 300
; 	 unsigned char i;
; 	 
; 	  /* Read Portd pins */
; 
; 	 i = PIND;
	in R16,0x10
	.dbline 302
; 	 
; 	 return i;
	.dbline -2
L80:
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
	.dbline 306
; }	 	
; /**************************************************************/
; void TRANSLATE_SHAFT_ENCODER2(unsigned char encoder2)
; {
	.dbline 307
; 	 switch (encoder2 & 0x03){
	mov R20,R16
	clr R21
	andi R20,3
	andi R21,0
	cpi R20,0
	cpc R20,R21
	breq L85
X17:
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	breq L87
X18:
	cpi R20,2
	ldi R30,0
	cpc R21,R30
	breq L86
X19:
	xjmp L82
L85:
	.dbline 309
; 	 	case 0:
; 	 		 shaft_encoder2 = 0;	   // encoder2 switch is pressed
	clr R2
	sts _shaft_encoder2,R2
	.dbline 310
; 			 break;
	xjmp L83
L86:
	.dbline 312
; 	 	case 2:
; 	 		 shaft_encoder2 = 1;
	ldi R24,1
	sts _shaft_encoder2,R24
	.dbline 313
; 			 break;
	xjmp L83
L87:
	.dbline 315
; 	 	case 1:
; 	 		 shaft_encoder2 = 2;
	ldi R24,2
	sts _shaft_encoder2,R24
	.dbline 316
; 			 break;
	xjmp L83
L82:
	.dbline 318
; 	 	default:
; 	 		 shaft_encoder2 = 3;
	ldi R24,3
	sts _shaft_encoder2,R24
	.dbline 319
; 		}	
L83:
	.dbline -2
L81:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r encoder2 16 c
	.dbend
	.dbfunc e PROCESS_SHAFT_ENCODER2 _PROCESS_SHAFT_ENCODER2 fV
	.area  func_lit(rom, con, rel)
L123:
	.word `L92
	.word `L93
	.word `L94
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
	.area text(rom, con, rel)
;          shaft -> R16
	.even
_PROCESS_SHAFT_ENCODER2::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 324
; }		
; 
; /***************************************************************/
; void PROCESS_SHAFT_ENCODER2(unsigned char shaft)
; {
	.dbline 328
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
	xjmp L89
X23:
X20:
	ldi R24,30
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge X24
	xjmp L89
X24:
X21:
	ldi R24,<L123
	ldi R25,>L123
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
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\AMS8-5\v2200\common.c
	.dbline 328
L92:
	.dbline 330
; 	 case 0:
; 	 	  encoder_state2 = 0;
	clr R2
	sts _encoder_state2,R2
	.dbline 331
; 		  break;
	xjmp L90
L93:
	.dbline 333
; 	 case 1:
; 	 	  encoder_state2 = 20;
	ldi R24,20
	sts _encoder_state2,R24
	.dbline 334
; 		  break;
	xjmp L90
L94:
	.dbline 336
; 	 case 2: 
; 	 	  encoder_state2 = 8;
	ldi R24,8
	sts _encoder_state2,R24
	.dbline 337
; 		  encoder_action2 = 1;
	ldi R24,1
	sts _encoder_action2,R24
	.dbline 339
; 		  //SIEMENS8_lcd_display(line3);
; 	   	  break;
	xjmp L90
L95:
	.dbline 341
; 	 case 3:
; 	 	  encoder_state2 = 0;
	clr R2
	sts _encoder_state2,R2
	.dbline 342
; 		  break;
	xjmp L90
L96:
	.dbline 346
; 
; 
; 	 case 4:
; 	 	  encoder_state2 = 0;
	clr R2
	sts _encoder_state2,R2
	.dbline 347
; 		  break;
	xjmp L90
L97:
	.dbline 349
; 	 case 5:
; 	 	  encoder_state2 = 4;
	ldi R24,4
	sts _encoder_state2,R24
	.dbline 350
; 		  break;
	xjmp L90
L98:
	.dbline 352
; 	 case 6:
; 	 	  encoder_state2 = 4;
	ldi R24,4
	sts _encoder_state2,R24
	.dbline 353
; 		  break;
	xjmp L90
L99:
	.dbline 355
; 	 case 7:
; 	 	  encoder_state2 = 28;
	ldi R24,28
	sts _encoder_state2,R24
	.dbline 356
; 		  break;
	xjmp L90
L100:
	.dbline 360
; 
; 
; 	 case 8:
; 	 	  encoder_state2 = 16;
	ldi R24,16
	sts _encoder_state2,R24
	.dbline 361
; 		  break;
	xjmp L90
L101:
	.dbline 363
; 	 case 9:
; 	 	  encoder_state2 = 8;
	ldi R24,8
	sts _encoder_state2,R24
	.dbline 364
; 		  break;
	xjmp L90
L102:
	.dbline 366
; 	 case 10:
; 	 	  encoder_state2 = 8;
	ldi R24,8
	sts _encoder_state2,R24
	.dbline 367
; 		  break;
	xjmp L90
L103:
	.dbline 369
; 	 case 11:
; 	 	  encoder_state2 = 12;
	ldi R24,12
	sts _encoder_state2,R24
	.dbline 370
; 		  break;
	xjmp L90
L104:
	.dbline 374
; 
; 
; 	 case 12:
; 	 	  encoder_state2 = 12;
	ldi R24,12
	sts _encoder_state2,R24
	.dbline 375
; 		  break;
	xjmp L90
L105:
	.dbline 377
; 	 case 13:
; 	 	  encoder_state2 = 4;
	ldi R24,4
	sts _encoder_state2,R24
	.dbline 378
; 		  break;
	xjmp L90
L106:
	.dbline 380
; 	 case 14:
; 	 	  encoder_state2 = 24;
	ldi R24,24
	sts _encoder_state2,R24
	.dbline 381
; 		  break;
	xjmp L90
L107:
	.dbline 383
; 	 case 15:
; 	 	  encoder_state2 = 12;
	ldi R24,12
	sts _encoder_state2,R24
	.dbline 384
; 		  break;
	xjmp L90
L108:
	.dbline 388
; 
; 
; 	 case 16:
; 	 	  encoder_state2 = 16;
	ldi R24,16
	sts _encoder_state2,R24
	.dbline 389
; 		  break;
	xjmp L90
L109:
	.dbline 391
; 	 case 17:
; 	 	  encoder_state2 = 20;
	ldi R24,20
	sts _encoder_state2,R24
	.dbline 392
; 		  encoder_action2 = 2;
	ldi R24,2
	sts _encoder_action2,R24
	.dbline 394
; 		  //SIEMENS8_lcd_display(line1);
; 	   	  break;
	xjmp L90
L110:
	.dbline 396
; 	 case 18:
; 	 	  encoder_state2 = 8;
	ldi R24,8
	sts _encoder_state2,R24
	.dbline 397
; 		  break;
	xjmp L90
L111:
	.dbline 399
; 	 case 19:
; 	 	  encoder_state2 = 16;
	ldi R24,16
	sts _encoder_state2,R24
	.dbline 400
; 		  break;
	xjmp L90
L112:
	.dbline 404
; 
; 
; 	 case 20:
; 	 	  encoder_state2 = 0;
	clr R2
	sts _encoder_state2,R2
	.dbline 405
; 		  break;
	xjmp L90
L113:
	.dbline 407
; 	 case 21:
; 	 	  encoder_state2 = 20;
	ldi R24,20
	sts _encoder_state2,R24
	.dbline 408
; 		  break;
	xjmp L90
L114:
	.dbline 410
; 	 case 22:
; 	 	  encoder_state2 = 20;
	ldi R24,20
	sts _encoder_state2,R24
	.dbline 411
; 		  break;
	xjmp L90
L115:
	.dbline 413
; 	 case 23:
; 	 	  encoder_state2 = 28;
	ldi R24,28
	sts _encoder_state2,R24
	.dbline 414
; 		  break;
	xjmp L90
L116:
	.dbline 418
; 
; 
; 	 case 24:
; 	 	  encoder_state2 = 16;
	ldi R24,16
	sts _encoder_state2,R24
	.dbline 419
; 		  break;
	xjmp L90
L117:
	.dbline 421
; 	 case 25:
; 	 	  encoder_state2 = 24;
	ldi R24,24
	sts _encoder_state2,R24
	.dbline 422
; 		  break;
	xjmp L90
L118:
	.dbline 424
; 	 case 26:
; 	 	  encoder_state2 = 24;
	ldi R24,24
	sts _encoder_state2,R24
	.dbline 425
; 		  break;
	xjmp L90
L119:
	.dbline 427
; 	 case 27:
; 	 	  encoder_state2 = 12;
	ldi R24,12
	sts _encoder_state2,R24
	.dbline 428
; 		  break;
	xjmp L90
L120:
	.dbline 432
; 
; 
; 	 case 28:
; 	 	  encoder_state2 = 28;
	ldi R24,28
	sts _encoder_state2,R24
	.dbline 433
; 		  break;
	xjmp L90
L121:
	.dbline 435
; 	 case 29:
; 	 	  encoder_state2 = 4;
	ldi R24,4
	sts _encoder_state2,R24
	.dbline 436
; 		  break;
	xjmp L90
L122:
	.dbline 438
; 	 case 30:
; 	 	  encoder_state2 = 24;
	ldi R24,24
	sts _encoder_state2,R24
	.dbline 439
; 		  break;
	xjmp L90
L89:
	.dbline 441
; 	 default:
; 	 	  encoder_state2 = 28;
	ldi R24,28
	sts _encoder_state2,R24
	.dbline 442
; 	}
L90:
	.dbline 443
;  encoder_state2_fine = encoder_state2;
	lds R2,_encoder_state2
	sts _encoder_state2_fine,R2
	.dbline -2
L88:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r shaft 16 c
	.dbend
	.dbfunc e SAVE_SOURCE _SAVE_SOURCE fc
;   input_source -> R20
;           data -> R16
	.even
_SAVE_SOURCE::
	st -y,R20
	.dbline -1
	.dbline 572
;  //}
; }
; /*** THIS IS THE END OF THE SHAFT ENCODER 2 SUBROUTINES ******/
; /*************************************************************
; void RETURN_FROM_INPUT_SCREEN(void)
; {  // ANALOG - AES75 - AES110 - SDI1/2 - SDI3/4 - ASSIGNS - ANALOG
;  switch(source){
;  	case ANALOG:
; 		 if (analog_enabled == NO){
; 		 	refresh = YES;
; 			screen_display = SOURCE_SCREEN;
; 			screen = SOURCE_SCREEN;
; 		 	if (aes75_enabled == YES){
; 		 	   source = AES75;
; 			   }
; 		    else if (aes110_enabled == YES){
; 		 		 source = AES110;
; 				 }
; 		    else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 	     source = SDI12;
; 			  	 }
; 		    else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  	 source = SDI34;
; 			  	 }
; 		    else if (audio_source_min == ASSIGNS){
; 		 	  	 source = ASSIGNS;
; 			  	 }
; 			}
; 		 break;
; 
; 	case AES75:
; 		 if (aes75_enabled == NO){
; 		 	refresh = YES;
; 			screen_display = SOURCE_SCREEN;
; 			screen = SOURCE_SCREEN;
; 		 	if (aes110_enabled == YES){
; 		 	   source = AES110;
; 			   }
; 		    else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  	 source = SDI12;
; 			  	 }
; 		    else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  	 source = SDI34;
; 			  	 }
; 		    else if (audio_source_min == ASSIGNS){
; 		 	  	 source = ASSIGNS;
; 			  	 }
; 		    else if ((analog_enabled == YES) && (analog_available == YES)){
; 		 	  	 source = ANALOG;
; 			  	 }
; 		    }
; 		 break;
; 	
; 	case AES110:
; 		 if (aes110_enabled == NO){
; 		 	refresh = YES;
; 			screen_display = SOURCE_SCREEN;
; 			screen = SOURCE_SCREEN;
; 		 	if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 	   source = SDI12;
; 			   }
; 		    else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  	 source = SDI34;
; 			  	 }
; 		    else if (audio_source_min == ASSIGNS){
; 		 	  	 source = ASSIGNS;
; 			  	 }
; 		    else if ((analog_enabled == YES) && (analog_available == YES)){
; 		 	  	 source = ANALOG;
; 			  	 }
; 		    else if (aes75_enabled == YES){
; 		 	 	 source = AES75;
; 			 	 }
; 		 	}
; 		 break;
; 
; 	case SDI12:
; 		 if (sdi12_enabled == NO){
; 		 	refresh = YES;
; 			screen_display = SOURCE_SCREEN;
; 			screen = SOURCE_SCREEN;
; 		 	if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 	   source = SDI34;
; 			   }
; 		    else if (audio_source_min == ASSIGNS){
; 		 	  	 source = ASSIGNS;
; 			  	 }
; 		    else if ((analog_enabled == YES) && (analog_available == YES)){
; 		 	  	 source = ANALOG;
; 			  	 }
; 		    else if (aes75_enabled == YES){
; 		 	 	 source = AES75;
; 			 	 }
; 		    else if (aes110_enabled == YES){
; 		 		 source = AES110;
; 				 }
; 		    }
; 		 break;
; 
; 	case SDI34:
; 		 if (sdi34_enabled == NO){
; 		 	refresh = YES;
; 			screen_display = SOURCE_SCREEN;
; 			screen = SOURCE_SCREEN;
; 		 	if (audio_source_min == ASSIGNS){
; 		 	   source = ASSIGNS;
; 			   }
; 		 	else if ((analog_enabled == YES) && (analog_available == YES)){
; 		 	  	 source = ANALOG;
; 			  	 }
; 		    else if (aes75_enabled == YES){
; 		 	 	 source = AES75;
; 			 	 }
; 		    else if (aes110_enabled == YES){
; 		 		 source = AES110;
; 				 }
; 		    else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 	  	 source = SDI12;
; 			  	 }
; 		 	}
; 		 break;
; 
; 	default:
; 			NOP();
; 			}
; }
; /************************************************************************/
; unsigned char SAVE_SOURCE(unsigned char data)
; {
	.dbline 575
;  unsigned char input_source;
;  
;  if ((data & 0x40) != 0)
	sbrs R16,6
	rjmp L125
X25:
	.dbline 576
; 	input_source = 4;	 // turn on input 4
	ldi R20,4
	xjmp L126
L125:
	.dbline 577
;  else if ((data & 0x10) != 0)
	sbrs R16,4
	rjmp L127
X26:
	.dbline 578
; 	input_source = 3;	 // turn on input 3
	ldi R20,3
	xjmp L128
L127:
	.dbline 579
;  else if ((data & 0x04) != 0)
	sbrs R16,2
	rjmp L129
X27:
	.dbline 580
; 	input_source = 2;	 // turn on input 2
	ldi R20,2
	xjmp L130
L129:
	.dbline 581
;  else if ((data & 0x02) != 0)
	sbrs R16,1
	rjmp L131
X28:
	.dbline 582
; 	input_source = 1;	 // turn on input 1
	ldi R20,1
L131:
L130:
L128:
L126:
	.dbline 584
; 	
; return input_source;
	mov R16,R20
	.dbline -2
L124:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r input_source 20 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e SOURCE_CHANGE _SOURCE_CHANGE fc
;           data -> R20
;   input_source -> R16
	.even
_SOURCE_CHANGE::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 588
; }
; /**************************************************************/
; unsigned char SOURCE_CHANGE(unsigned char input_source)
; {
	.dbline 591
;  unsigned char data;
;  
;  	switch(input_source){
	mov R20,R16
	clr R21
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	breq L137
X29:
	cpi R20,2
	ldi R30,0
	cpc R21,R30
	breq L138
X30:
	cpi R20,3
	ldi R30,0
	cpc R21,R30
	breq L139
X31:
	xjmp L134
L137:
	.dbline 593
; 		case 1:
; 			 data = 0x02;
	ldi R20,2
	.dbline 594
; 			 break;
	xjmp L135
L138:
	.dbline 596
; 		case 2:
; 			 data = 0x04;
	ldi R20,4
	.dbline 597
; 			 break;
	xjmp L135
L139:
	.dbline 599
; 		case 3:
; 			 data = 0x10;
	ldi R20,16
	.dbline 600
; 			 break;
	xjmp L135
L134:
	.dbline 602
; 		default:
; 			 data = 0x40;
	ldi R20,64
	.dbline 603
; 			 }
L135:
	.dbline 604
;  return data;
	mov R16,R20
	.dbline -2
L133:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r data 20 c
	.dbsym r input_source 16 c
	.dbend
	.dbfunc e PROCESS_VOLUME_SETUP_INFORMATION _PROCESS_VOLUME_SETUP_INFORMATION fV
	.area  func_lit(rom, con, rel)
L470:
	.word `L166
	.word `L170
	.word `L174
	.word `L178
	.word `L182
	.word `L186
	.word `L190
	.word `L194
	.word `L198
	.word `L202
	.word `L206
	.word `L210
	.word `L214
	.word `L218
	.word `L222
	.word `L226
	.word `L230
	.word `L234
	.word `L238
	.word `L242
	.word `L246
	.word `L250
	.word `L254
	.word `L258
	.word `L262
	.word `L266
	.word `L270
	.word `L274
	.word `L278
	.word `L282
	.word `L286
	.word `L290
	.word `L294
	.word `L298
	.word `L302
	.word `L306
	.word `L310
	.word `L314
	.word `L318
	.word `L322
	.word `L326
	.word `L330
	.word `L334
	.word `L338
	.word `L342
	.word `L346
	.word `L350
	.word `L354
	.word `L358
	.word `L362
	.word `L366
	.word `L370
	.word `L374
	.word `L378
	.word `L382
	.word `L386
	.word `L390
	.word `L394
	.word `L398
	.word `L402
	.word `L406
	.word `L410
	.word `L414
	.word `L418
	.word `L422
	.word `L426
	.word `L430
	.word `L434
	.word `L438
	.word `L442
	.word `L446
	.word `L450
	.word `L454
	.word `L458
	.word `L462
	.word `L466
	.area text(rom, con, rel)
	.even
_PROCESS_VOLUME_SETUP_INFORMATION::
	xcall push_xgset300C
	.dbline -1
	.dbline 608
; }
; /*************************************************************/
; void PROCESS_VOLUME_SETUP_INFORMATION(void)
; {
	.dbline 610
;   
;  volume_setup_hundreds = volume_setup_level/100;
	ldi R17,100
	lds R16,_volume_setup_level
	xcall div8u
	sts _volume_setup_hundreds,R16
	.dbline 611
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
	.dbline 612
;  volume_setup_ones = volume_setup_level - ((volume_setup_level/10)*10);
	lds R2,_volume_setup_level
	ldi R17,10
	mov R16,R2
	xcall div8u
	ldi R24,10
	mul R24,R16
	sub R2,R0
	sts _volume_setup_ones,R2
	.dbline 616
; 
;  //*(volume_setup_setup + dB_Offset) = chd;
;  //*(volume_setup_setup + dB_Offset + 1) = chB;
;  *(volume_setup + Cal_Number_Offset - 1) = SPACE; 
	ldi R24,32
	sts _volume_setup+6-1,R24
	.dbline 617
;  *(volume_setup + Cal_Number_Offset + 0) = SPACE;
	sts _volume_setup+6,R24
	.dbline 618
;  *(volume_setup + Cal_Number_Offset + 1) = SPACE;
	sts _volume_setup+6+1,R24
	.dbline 620
; 				 
;  if (volume_setup_level == 0){
	lds R2,_volume_setup_level
	tst R2
	brne L146
X32:
	.dbline 620
	.dbline 621
;  	*(volume_setup + Cal_Number_Offset - 1) = chO;
	ldi R24,79
	sts _volume_setup+6-1,R24
	.dbline 622
; 	*(volume_setup + Cal_Number_Offset + 0) = chF;
	ldi R24,70
	sts _volume_setup+6,R24
	.dbline 623
; 	*(volume_setup + Cal_Number_Offset + 1) = chF;
	sts _volume_setup+6+1,R24
	.dbline 626
; 	//*(volume_setup + dB_Offset) = SPACE;
;  	//*(volume_setup + dB_Offset + 1) = SPACE;
;  	}
	xjmp L147
L146:
	.dbline 627
;  else if ((volume_setup_level > 0) && (volume_setup_level <= 60)){
	lds R2,_volume_setup_level
	ldi R24,0
	cp R24,R2
	brsh L153
X33:
	ldi R24,60
	cp R24,R2
	brlo L153
X34:
	.dbline 627
	.dbline 628
;  	*(volume_setup + Cal_Offset) = DASH;
	ldi R24,45
	sts _volume_setup+5,R24
	.dbline 629
; 	}
	xjmp L154
L153:
	.dbline 630
;  else if (volume_setup_level == 61){
	lds R24,_volume_setup_level
	cpi R24,61
	brne L156
X35:
	.dbline 630
	.dbline 631
;  	*(volume_setup + Cal_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+5,R24
	.dbline 632
; 	}
	xjmp L157
L156:
	.dbline 633
;  else if ((volume_setup_level > 61) && (volume_setup_level <= Volume_Max)){
	lds R10,_volume_setup_level
	ldi R24,61
	cp R24,R10
	brsh L159
X36:
	ldi R24,76
	cp R24,R10
	brlo L159
X37:
	.dbline 633
	.dbline 634
;  	*(volume_setup + Cal_Offset) = PLUS;
	ldi R24,43
	sts _volume_setup+5,R24
	.dbline 635
; 	}
	xjmp L160
L159:
	.dbline 636
;  else{
	.dbline 637
;  	 volume_setup_level = 41;
	ldi R24,41
	sts _volume_setup_level,R24
	.dbline 638
; 	 *(volume_setup + Cal_Offset) = DASH;
	ldi R24,45
	sts _volume_setup+5,R24
	.dbline 639
; 	 }
L160:
L157:
L154:
L147:
	.dbline 641
; 	 
;  switch(volume_setup_level){
	lds R20,_volume_setup_level
	clr R21
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	brge X41
	xjmp L164
X41:
X38:
	ldi R24,76
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge X42
	xjmp L164
X42:
X39:
	ldi R24,<L470
	ldi R25,>L470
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
X40:
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\AMS8-5\v2200\common.c
	.dbline 641
	.dbline 643
;  	default:
; 		;
	.dbline 644
; 		break;
L166:
	.dbline 646
; 	case 1:	  		   		// -60.0
; 		*(volume_setup + Cal_Number_Offset) = NO6;
	ldi R24,54
	sts _volume_setup+6,R24
	.dbline 647
; 		*(volume_setup + Cal_Number_Offset + 1) = NO0;
	ldi R24,48
	sts _volume_setup+6+1,R24
	.dbline 648
; 		break;
	xjmp L164
L170:
	.dbline 650
; 	case 2:	  	  			// -59.0
; 		*(volume_setup + Cal_Number_Offset) = NO5;
	ldi R24,53
	sts _volume_setup+6,R24
	.dbline 651
; 		*(volume_setup + Cal_Number_Offset + 1) = NO9;
	ldi R24,57
	sts _volume_setup+6+1,R24
	.dbline 652
; 		break;
	xjmp L164
L174:
	.dbline 654
; 	case 3:	  	  			// -58.0
; 		*(volume_setup + Cal_Number_Offset) = NO5;
	ldi R24,53
	sts _volume_setup+6,R24
	.dbline 655
; 		*(volume_setup + Cal_Number_Offset + 1) = NO8;
	ldi R24,56
	sts _volume_setup+6+1,R24
	.dbline 656
; 		break;
	xjmp L164
L178:
	.dbline 658
; 	case 4:	  	  			// -57.0
; 		*(volume_setup + Cal_Number_Offset) = NO5;
	ldi R24,53
	sts _volume_setup+6,R24
	.dbline 659
; 		*(volume_setup + Cal_Number_Offset + 1) = NO7;
	ldi R24,55
	sts _volume_setup+6+1,R24
	.dbline 660
; 		break;
	xjmp L164
L182:
	.dbline 662
; 	case 5:	  	  			// -56.0
; 		*(volume_setup + Cal_Number_Offset) = NO5;
	ldi R24,53
	sts _volume_setup+6,R24
	.dbline 663
; 		*(volume_setup + Cal_Number_Offset + 1) = NO6;
	ldi R24,54
	sts _volume_setup+6+1,R24
	.dbline 664
; 		break;
	xjmp L164
L186:
	.dbline 666
; 	case 6:	  	  		// -55.0
; 		*(volume_setup + Cal_Number_Offset) = NO5;
	ldi R24,53
	sts _volume_setup+6,R24
	.dbline 667
; 		*(volume_setup + Cal_Number_Offset + 1) = NO5;
	sts _volume_setup+6+1,R24
	.dbline 668
; 		break;
	xjmp L164
L190:
	.dbline 670
; 	case 7:	  	  		// -54.0
; 		*(volume_setup + Cal_Number_Offset) = NO5;
	ldi R24,53
	sts _volume_setup+6,R24
	.dbline 671
; 		*(volume_setup + Cal_Number_Offset + 1) = NO4;
	ldi R24,52
	sts _volume_setup+6+1,R24
	.dbline 672
; 		break;
	xjmp L164
L194:
	.dbline 674
; 	case 8:	  	  		// -53.0
; 		*(volume_setup + Cal_Number_Offset) = NO5;
	ldi R24,53
	sts _volume_setup+6,R24
	.dbline 675
; 		*(volume_setup + Cal_Number_Offset + 1) = NO3;
	ldi R24,51
	sts _volume_setup+6+1,R24
	.dbline 676
; 		break;
	xjmp L164
L198:
	.dbline 678
; 	case 9:	  	  		// -52.0
; 		*(volume_setup + Cal_Number_Offset) = NO5;
	ldi R24,53
	sts _volume_setup+6,R24
	.dbline 679
; 		*(volume_setup + Cal_Number_Offset + 1) = NO2;
	ldi R24,50
	sts _volume_setup+6+1,R24
	.dbline 680
; 		break;
	xjmp L164
L202:
	.dbline 682
; 	case 10:	  	  		// -51.0
; 		*(volume_setup + Cal_Number_Offset) = NO5;
	ldi R24,53
	sts _volume_setup+6,R24
	.dbline 683
; 		*(volume_setup + Cal_Number_Offset + 1) = NO1;
	ldi R24,49
	sts _volume_setup+6+1,R24
	.dbline 684
; 		break;
	xjmp L164
L206:
	.dbline 686
; 	case 11:	  	  		// -50.0
; 		*(volume_setup + Cal_Number_Offset) = NO5;
	ldi R24,53
	sts _volume_setup+6,R24
	.dbline 687
; 		*(volume_setup + Cal_Number_Offset + 1) = NO0;
	ldi R24,48
	sts _volume_setup+6+1,R24
	.dbline 688
; 		break;
	xjmp L164
L210:
	.dbline 690
; 	case 12:	  	  		// -49.0
; 		*(volume_setup + Cal_Number_Offset) = NO4;
	ldi R24,52
	sts _volume_setup+6,R24
	.dbline 691
; 		*(volume_setup + Cal_Number_Offset + 1) = NO9;
	ldi R24,57
	sts _volume_setup+6+1,R24
	.dbline 692
; 		break;
	xjmp L164
L214:
	.dbline 694
; 	case 13:	  	  		// -48.0
; 		*(volume_setup + Cal_Number_Offset) = NO4;
	ldi R24,52
	sts _volume_setup+6,R24
	.dbline 695
; 		*(volume_setup + Cal_Number_Offset + 1) = NO8;
	ldi R24,56
	sts _volume_setup+6+1,R24
	.dbline 696
; 		break;
	xjmp L164
L218:
	.dbline 698
; 	case 14:  	  			// -47.0
; 		*(volume_setup + Cal_Number_Offset) = NO4;
	ldi R24,52
	sts _volume_setup+6,R24
	.dbline 699
; 		*(volume_setup + Cal_Number_Offset + 1) = NO7;
	ldi R24,55
	sts _volume_setup+6+1,R24
	.dbline 700
; 		break;
	xjmp L164
L222:
	.dbline 702
; 	case 15:  	  			// -46.0
; 		*(volume_setup + Cal_Number_Offset) = NO4;
	ldi R24,52
	sts _volume_setup+6,R24
	.dbline 703
; 		*(volume_setup + Cal_Number_Offset + 1) = NO6;
	ldi R24,54
	sts _volume_setup+6+1,R24
	.dbline 704
; 		break;
	xjmp L164
L226:
	.dbline 706
; 	case 16:	  	  		// -45.0
; 		*(volume_setup + Cal_Number_Offset) = NO4;
	ldi R24,52
	sts _volume_setup+6,R24
	.dbline 707
; 		*(volume_setup + Cal_Number_Offset + 1) = NO5;
	ldi R24,53
	sts _volume_setup+6+1,R24
	.dbline 708
; 		break;
	xjmp L164
L230:
	.dbline 710
; 	case 17:	  	  		// -44.0
; 		*(volume_setup + Cal_Number_Offset) = NO4;
	ldi R24,52
	sts _volume_setup+6,R24
	.dbline 711
; 		*(volume_setup + Cal_Number_Offset + 1) = NO4;
	sts _volume_setup+6+1,R24
	.dbline 712
; 		break;
	xjmp L164
L234:
	.dbline 714
; 	case 18:	  	  		// -43.0
; 		*(volume_setup + Cal_Number_Offset) = NO4;
	ldi R24,52
	sts _volume_setup+6,R24
	.dbline 715
; 		*(volume_setup + Cal_Number_Offset + 1) = NO3;
	ldi R24,51
	sts _volume_setup+6+1,R24
	.dbline 716
; 		break;
	xjmp L164
L238:
	.dbline 718
; 	case 19:	  	  		// -42.0
; 		*(volume_setup + Cal_Number_Offset) = NO4;
	ldi R24,52
	sts _volume_setup+6,R24
	.dbline 719
; 		*(volume_setup + Cal_Number_Offset + 1) = NO2;
	ldi R24,50
	sts _volume_setup+6+1,R24
	.dbline 720
; 		break;
	xjmp L164
L242:
	.dbline 722
; 	case 20:	  	  		// -41.0
; 		*(volume_setup + Cal_Number_Offset) = NO4;
	ldi R24,52
	sts _volume_setup+6,R24
	.dbline 723
; 		*(volume_setup + Cal_Number_Offset + 1) = NO1;
	ldi R24,49
	sts _volume_setup+6+1,R24
	.dbline 724
; 		break;
	xjmp L164
L246:
	.dbline 726
; 	case 21:	  	  		// -40.0
; 		*(volume_setup + Cal_Number_Offset) = NO4;
	ldi R24,52
	sts _volume_setup+6,R24
	.dbline 727
; 		*(volume_setup + Cal_Number_Offset + 1) = NO0;
	ldi R24,48
	sts _volume_setup+6+1,R24
	.dbline 728
; 		break;
	xjmp L164
L250:
	.dbline 730
; 	case 22:  	  			// -39.0
; 		*(volume_setup + Cal_Number_Offset) = NO3;
	ldi R24,51
	sts _volume_setup+6,R24
	.dbline 731
; 		*(volume_setup + Cal_Number_Offset + 1) = NO9;
	ldi R24,57
	sts _volume_setup+6+1,R24
	.dbline 732
; 		break;
	xjmp L164
L254:
	.dbline 734
; 	case 23:  	  			// -38.0
; 		*(volume_setup + Cal_Number_Offset) = NO3;
	ldi R24,51
	sts _volume_setup+6,R24
	.dbline 735
; 		*(volume_setup + Cal_Number_Offset + 1) = NO8;
	ldi R24,56
	sts _volume_setup+6+1,R24
	.dbline 736
; 		break;
	xjmp L164
L258:
	.dbline 738
; 	case 24:  	  			// -37.0
; 		*(volume_setup + Cal_Number_Offset) = NO3;
	ldi R24,51
	sts _volume_setup+6,R24
	.dbline 739
; 		*(volume_setup + Cal_Number_Offset + 1) = NO7;
	ldi R24,55
	sts _volume_setup+6+1,R24
	.dbline 740
; 		break;
	xjmp L164
L262:
	.dbline 742
; 	case 25:  	  			// -36.0
; 		*(volume_setup + Cal_Number_Offset) = NO3;
	ldi R24,51
	sts _volume_setup+6,R24
	.dbline 743
; 		*(volume_setup + Cal_Number_Offset + 1) = NO6;
	ldi R24,54
	sts _volume_setup+6+1,R24
	.dbline 744
; 		break;
	xjmp L164
L266:
	.dbline 746
; 	case 26:	  	  		// -35.0
; 		*(volume_setup + Cal_Number_Offset) = NO3;
	ldi R24,51
	sts _volume_setup+6,R24
	.dbline 747
; 		*(volume_setup + Cal_Number_Offset + 1) = NO5;
	ldi R24,53
	sts _volume_setup+6+1,R24
	.dbline 748
; 		break;
	xjmp L164
L270:
	.dbline 750
; 	case 27:	  	  		// -34.0
; 		*(volume_setup + Cal_Number_Offset) = NO3;
	ldi R24,51
	sts _volume_setup+6,R24
	.dbline 751
; 		*(volume_setup + Cal_Number_Offset + 1) = NO4;
	ldi R24,52
	sts _volume_setup+6+1,R24
	.dbline 752
; 		break;
	xjmp L164
L274:
	.dbline 754
; 	case 28:	  	  		// -33.0
; 		*(volume_setup + Cal_Number_Offset) = NO3;
	ldi R24,51
	sts _volume_setup+6,R24
	.dbline 755
; 		*(volume_setup + Cal_Number_Offset + 1) = NO3;
	sts _volume_setup+6+1,R24
	.dbline 756
; 		break;
	xjmp L164
L278:
	.dbline 758
; 	case 29:	  	  		// -32.0
; 		*(volume_setup + Cal_Number_Offset) = NO3;
	ldi R24,51
	sts _volume_setup+6,R24
	.dbline 759
; 		*(volume_setup + Cal_Number_Offset + 1) = NO2;
	ldi R24,50
	sts _volume_setup+6+1,R24
	.dbline 760
; 		break;
	xjmp L164
L282:
	.dbline 762
; 	case 30:	  	  		// -31.0
; 		*(volume_setup + Cal_Number_Offset) = NO3;
	ldi R24,51
	sts _volume_setup+6,R24
	.dbline 763
; 		*(volume_setup + Cal_Number_Offset + 1) = NO1;
	ldi R24,49
	sts _volume_setup+6+1,R24
	.dbline 764
; 		break;
	xjmp L164
L286:
	.dbline 766
; 	case 31:	  	  		// -30.0
; 		*(volume_setup + Cal_Number_Offset) = NO3;
	ldi R24,51
	sts _volume_setup+6,R24
	.dbline 767
; 		*(volume_setup + Cal_Number_Offset + 1) = NO0;
	ldi R24,48
	sts _volume_setup+6+1,R24
	.dbline 768
; 		break;
	xjmp L164
L290:
	.dbline 770
; 	case 32:	  	  		// -29.0
; 		*(volume_setup + Cal_Number_Offset) = NO2;
	ldi R24,50
	sts _volume_setup+6,R24
	.dbline 771
; 		*(volume_setup + Cal_Number_Offset + 1) = NO9;
	ldi R24,57
	sts _volume_setup+6+1,R24
	.dbline 772
; 		break;
	xjmp L164
L294:
	.dbline 774
; 	case 33:	  	  		// -28.0
; 		*(volume_setup + Cal_Number_Offset) = NO2;
	ldi R24,50
	sts _volume_setup+6,R24
	.dbline 775
; 		*(volume_setup + Cal_Number_Offset + 1) = NO8;
	ldi R24,56
	sts _volume_setup+6+1,R24
	.dbline 776
; 		break;
	xjmp L164
L298:
	.dbline 778
; 	case 34:  	  			// -27.0
; 		*(volume_setup + Cal_Number_Offset) = NO2;
	ldi R24,50
	sts _volume_setup+6,R24
	.dbline 779
; 		*(volume_setup + Cal_Number_Offset + 1) = NO7;
	ldi R24,55
	sts _volume_setup+6+1,R24
	.dbline 780
; 		break;
	xjmp L164
L302:
	.dbline 782
; 	case 35:  	  			// -26.0
; 		*(volume_setup + Cal_Number_Offset) = NO2;
	ldi R24,50
	sts _volume_setup+6,R24
	.dbline 783
; 		*(volume_setup + Cal_Number_Offset + 1) = NO6;
	ldi R24,54
	sts _volume_setup+6+1,R24
	.dbline 784
; 		break;
	xjmp L164
L306:
	.dbline 786
; 	case 36:	  	  		// -25.0
; 		*(volume_setup + Cal_Number_Offset) = NO2;
	ldi R24,50
	sts _volume_setup+6,R24
	.dbline 787
; 		*(volume_setup + Cal_Number_Offset + 1) = NO5;
	ldi R24,53
	sts _volume_setup+6+1,R24
	.dbline 788
; 		break;
	xjmp L164
L310:
	.dbline 790
; 	case 37:	  	  		// -24.0
; 		*(volume_setup + Cal_Number_Offset) = NO2;
	ldi R24,50
	sts _volume_setup+6,R24
	.dbline 791
; 		*(volume_setup + Cal_Number_Offset + 1) = NO4;
	ldi R24,52
	sts _volume_setup+6+1,R24
	.dbline 792
; 		break;
	xjmp L164
L314:
	.dbline 794
; 	case 38:	  	  		// -23.0
; 		*(volume_setup + Cal_Number_Offset) = NO2;
	ldi R24,50
	sts _volume_setup+6,R24
	.dbline 795
; 		*(volume_setup + Cal_Number_Offset + 1) = NO3;
	ldi R24,51
	sts _volume_setup+6+1,R24
	.dbline 796
; 		break;
	xjmp L164
L318:
	.dbline 798
; 	case 39:	  	  		// -22.0
; 		*(volume_setup + Cal_Number_Offset) = NO2;
	ldi R24,50
	sts _volume_setup+6,R24
	.dbline 799
; 		*(volume_setup + Cal_Number_Offset + 1) = NO2;
	sts _volume_setup+6+1,R24
	.dbline 800
; 		break;
	xjmp L164
L322:
	.dbline 802
; 	case 40:	  	  		// -21.0
; 		*(volume_setup + Cal_Number_Offset) = NO2;
	ldi R24,50
	sts _volume_setup+6,R24
	.dbline 803
; 		*(volume_setup + Cal_Number_Offset + 1) = NO1;
	ldi R24,49
	sts _volume_setup+6+1,R24
	.dbline 804
; 		break;
	xjmp L164
L326:
	.dbline 806
; 	case 41:	  	  		// -20.0
; 		*(volume_setup + Cal_Number_Offset) = NO2;
	ldi R24,50
	sts _volume_setup+6,R24
	.dbline 807
; 		*(volume_setup + Cal_Number_Offset + 1) = NO0;
	ldi R24,48
	sts _volume_setup+6+1,R24
	.dbline 808
; 		break;
	xjmp L164
L330:
	.dbline 810
; 	case 42:  	  			// -19.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 811
; 		*(volume_setup + Cal_Number_Offset + 1) = NO9;
	ldi R24,57
	sts _volume_setup+6+1,R24
	.dbline 812
; 		break;
	xjmp L164
L334:
	.dbline 814
; 	case 43:  	  			// -18.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 815
; 		*(volume_setup + Cal_Number_Offset + 1) = NO8;
	ldi R24,56
	sts _volume_setup+6+1,R24
	.dbline 816
; 		break;
	xjmp L164
L338:
	.dbline 818
; 	case 44:  	  			// -17.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 819
; 		*(volume_setup + Cal_Number_Offset + 1) = NO7;
	ldi R24,55
	sts _volume_setup+6+1,R24
	.dbline 820
; 		break;
	xjmp L164
L342:
	.dbline 822
; 	case 45:  	  			// -16.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 823
; 		*(volume_setup + Cal_Number_Offset + 1) = NO6;
	ldi R24,54
	sts _volume_setup+6+1,R24
	.dbline 824
; 		break;
	xjmp L164
L346:
	.dbline 826
; 	case 46:	  	  		// -15.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 827
; 		*(volume_setup + Cal_Number_Offset + 1) = NO5;
	ldi R24,53
	sts _volume_setup+6+1,R24
	.dbline 828
; 		break;
	xjmp L164
L350:
	.dbline 830
; 	case 47:	  	  		// -14.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 831
; 		*(volume_setup + Cal_Number_Offset + 1) = NO4;
	ldi R24,52
	sts _volume_setup+6+1,R24
	.dbline 832
; 		break;
	xjmp L164
L354:
	.dbline 834
; 	case 48:	  	  		// -13.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 835
; 		*(volume_setup + Cal_Number_Offset + 1) = NO3;
	ldi R24,51
	sts _volume_setup+6+1,R24
	.dbline 836
; 		break;
	xjmp L164
L358:
	.dbline 838
; 	case 49:	  	  		// -12.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 839
; 		*(volume_setup + Cal_Number_Offset + 1) = NO2;
	ldi R24,50
	sts _volume_setup+6+1,R24
	.dbline 840
; 		break;
	xjmp L164
L362:
	.dbline 842
; 	case 50:	  	  		// -11.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 843
; 		*(volume_setup + Cal_Number_Offset + 1) = NO1;
	sts _volume_setup+6+1,R24
	.dbline 844
; 		break;
	xjmp L164
L366:
	.dbline 846
; 	case 51:	  	  		// -10.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 847
; 		*(volume_setup + Cal_Number_Offset + 1) = NO0;
	ldi R24,48
	sts _volume_setup+6+1,R24
	.dbline 848
; 		break;
	xjmp L164
L370:
	.dbline 850
; 	case 52:	  	  		// -9.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 851
; 		*(volume_setup + Cal_Number_Offset + 1) = NO9;
	ldi R24,57
	sts _volume_setup+6+1,R24
	.dbline 852
; 		break;
	xjmp L164
L374:
	.dbline 854
; 	case 53:	  	  		// -8.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 855
; 		*(volume_setup + Cal_Number_Offset + 1) = NO8;
	ldi R24,56
	sts _volume_setup+6+1,R24
	.dbline 856
; 		break;
	xjmp L164
L378:
	.dbline 858
; 	case 54:  	  			// -7.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 859
; 		*(volume_setup + Cal_Number_Offset + 1) = NO7;
	ldi R24,55
	sts _volume_setup+6+1,R24
	.dbline 860
; 		break;
	xjmp L164
L382:
	.dbline 862
; 	case 55:  	  			// -6.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 863
; 		*(volume_setup + Cal_Number_Offset + 1) = NO6;
	ldi R24,54
	sts _volume_setup+6+1,R24
	.dbline 864
; 		break;
	xjmp L164
L386:
	.dbline 866
; 	case 56:	  	  		// -5.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 867
; 		*(volume_setup + Cal_Number_Offset + 1) = NO5;
	ldi R24,53
	sts _volume_setup+6+1,R24
	.dbline 868
; 		break;
	xjmp L164
L390:
	.dbline 870
; 	case 57:	  	  		// -4.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 871
; 		*(volume_setup + Cal_Number_Offset + 1) = NO4;
	ldi R24,52
	sts _volume_setup+6+1,R24
	.dbline 872
; 		break;
	xjmp L164
L394:
	.dbline 874
; 	case 58:	  	  		// -3.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 875
; 		*(volume_setup + Cal_Number_Offset + 1) = NO3;
	ldi R24,51
	sts _volume_setup+6+1,R24
	.dbline 876
; 		break;
	xjmp L164
L398:
	.dbline 878
; 	case 59:	  	  		// -2.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 879
; 		*(volume_setup + Cal_Number_Offset + 1) = NO2;
	ldi R24,50
	sts _volume_setup+6+1,R24
	.dbline 880
; 		break;
	xjmp L164
L402:
	.dbline 882
; 	case 60:	  	  		// -1.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 883
; 		*(volume_setup + Cal_Number_Offset + 1) = NO1;
	ldi R24,49
	sts _volume_setup+6+1,R24
	.dbline 884
; 		break;
	xjmp L164
L406:
	.dbline 886
; 	case 61:	  	  		// 0.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 887
; 		*(volume_setup + Cal_Number_Offset + 1) = NO0;
	ldi R24,48
	sts _volume_setup+6+1,R24
	.dbline 888
; 		break;
	xjmp L164
L410:
	.dbline 890
; 	case 62:	  	  		// 1.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 891
; 		*(volume_setup + Cal_Number_Offset + 1) = NO1;
	ldi R24,49
	sts _volume_setup+6+1,R24
	.dbline 892
; 		break;
	xjmp L164
L414:
	.dbline 894
; 	case 63:	  	  		// 2.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 895
; 		*(volume_setup + Cal_Number_Offset + 1) = NO2;
	ldi R24,50
	sts _volume_setup+6+1,R24
	.dbline 896
; 		break;
	xjmp L164
L418:
	.dbline 898
; 	case 64:  	  			// 3.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 899
; 		*(volume_setup + Cal_Number_Offset + 1) = NO3;
	ldi R24,51
	sts _volume_setup+6+1,R24
	.dbline 900
; 		break;
	xjmp L164
L422:
	.dbline 902
; 	case 65:  	  			// 4.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 903
; 		*(volume_setup + Cal_Number_Offset + 1) = NO4;
	ldi R24,52
	sts _volume_setup+6+1,R24
	.dbline 904
; 		break;
	xjmp L164
L426:
	.dbline 906
; 	case 66:	  	  		// 5.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 907
; 		*(volume_setup + Cal_Number_Offset + 1) = NO5;
	ldi R24,53
	sts _volume_setup+6+1,R24
	.dbline 908
; 		break;
	xjmp L164
L430:
	.dbline 910
; 	case 67:	  	  		// 6.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 911
; 		*(volume_setup + Cal_Number_Offset + 1) = NO6;
	ldi R24,54
	sts _volume_setup+6+1,R24
	.dbline 912
; 		break;
	xjmp L164
L434:
	.dbline 914
; 	case 68:	  	  		// 7.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 915
; 		*(volume_setup + Cal_Number_Offset + 1) = NO7;
	ldi R24,55
	sts _volume_setup+6+1,R24
	.dbline 916
; 		break;
	xjmp L164
L438:
	.dbline 918
; 	case 69:	  	  		// 8.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 919
; 		*(volume_setup + Cal_Number_Offset + 1) = NO8;
	ldi R24,56
	sts _volume_setup+6+1,R24
	.dbline 920
; 		break;
	xjmp L164
L442:
	.dbline 922
; 	case 70:	  	  		// 9.0
; 		*(volume_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _volume_setup+6,R24
	.dbline 923
; 		*(volume_setup + Cal_Number_Offset + 1) = NO9;
	ldi R24,57
	sts _volume_setup+6+1,R24
	.dbline 924
; 		break;
	xjmp L164
L446:
	.dbline 926
; 	case 71:	  	  		// 10.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 927
; 		*(volume_setup + Cal_Number_Offset + 1) = NO0;
	ldi R24,48
	sts _volume_setup+6+1,R24
	.dbline 928
; 		break;
	xjmp L164
L450:
	.dbline 930
; 	case 72:	  	  		// 11.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 931
; 		*(volume_setup + Cal_Number_Offset + 1) = NO1;
	sts _volume_setup+6+1,R24
	.dbline 932
; 		break;
	xjmp L164
L454:
	.dbline 934
; 	case 73:	  	  		// 12.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 935
; 		*(volume_setup + Cal_Number_Offset + 1) = NO2;
	ldi R24,50
	sts _volume_setup+6+1,R24
	.dbline 936
; 		break;
	xjmp L164
L458:
	.dbline 938
; 	case 74:	  	  		// 13.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 939
; 		*(volume_setup + Cal_Number_Offset + 1) = NO3;
	ldi R24,51
	sts _volume_setup+6+1,R24
	.dbline 940
; 		break;
	xjmp L164
L462:
	.dbline 942
; 	case 75:	  	  		// 14.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 943
; 		*(volume_setup + Cal_Number_Offset + 1) = NO4;
	ldi R24,52
	sts _volume_setup+6+1,R24
	.dbline 944
; 		break;
	xjmp L164
L466:
	.dbline 946
; 	case 76:	  	  		// 15.0
; 		*(volume_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _volume_setup+6,R24
	.dbline 947
; 		*(volume_setup + Cal_Number_Offset + 1) = NO5;
	ldi R24,53
	sts _volume_setup+6+1,R24
	.dbline 948
; 		break;
L164:
	.dbline -2
L140:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbend
	.area bss(ram, con, rel)
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\AMS8-5\v2200\common.c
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
; 	}
; }
; 
