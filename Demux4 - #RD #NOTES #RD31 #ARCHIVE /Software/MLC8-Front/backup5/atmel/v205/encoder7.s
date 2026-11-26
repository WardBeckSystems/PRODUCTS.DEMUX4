	.module encoder7.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\MLC8\Software\atmel\v205\encoder7.c
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\MLC8\Software\atmel\v205\encoder7.c
_encoder_state7::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\MLC8\Software\atmel\v205\encoder7.c
	.dbsym e encoder_state7 _encoder_state7 c
_encoder_state7_hold_up::
	.blkb 1
	.area idata
	.byte 13
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\MLC8\Software\atmel\v205\encoder7.c
	.dbsym e encoder_state7_hold_up _encoder_state7_hold_up c
_encoder_state7_hold_down::
	.blkb 1
	.area idata
	.byte 30
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\MLC8\Software\atmel\v205\encoder7.c
	.dbsym e encoder_state7_hold_down _encoder_state7_hold_down c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\MLC8\Software\atmel\v205\encoder7.c
	.dbfunc e READ_ENCODER7 _READ_ENCODER7 fc
;              i -> R16
	.even
_READ_ENCODER7::
	.dbline -1
	.dbline 29
; #include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
; #include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.
; #include <eeprom.h>		//The EEPROM read and write functions
; 
; #define SWITCH7_DEBOUNCE   	  	255
; #define ENCODER_COUNTER	   	    20
; #define FINE_THRESHOLD	   	    10
; #define ENCODER_MAX		   	    254
; 
; #define UP				   	    1
; #define DOWN			   	    2
; 
; unsigned int switch7;	  	  		// these hold the status of the encoder switches
; unsigned char encoder7_data;	// these hold the status of all encoder I/O
; unsigned char shaft_encoder7;  // these hold the status of the encoder shaft
; signed char encoder_action7; // these hold the appropriate action as a result of the shaft encoder
; unsigned char encoder_state7 = 0; // these hold the state machine status of the shaft encoder
; unsigned char release7, switch7_counter;
; unsigned char encoder_state7_hold_up = 13, encoder_state7_hold_down = 30;
; extern unsigned char ch7_mute;
; extern unsigned char mute7_rotations;
; 
; 
; #define NO							0
; #define YES							1
; 
; /*****************************************************************/
; unsigned char READ_ENCODER7(void)
; {
	.dbline 34
; 	 unsigned char i;
; 	 
; 	 /* Read Portc pins */
; 
; 	 i = PINA;
	in R16,0x19
	.dbline 36
; 	 
; 	 return i;
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbend
	.dbfunc e DEBOUNCE_ENCODER7 _DEBOUNCE_ENCODER7 fV
	.even
_DEBOUNCE_ENCODER7::
	.dbline -1
	.dbline 40
; }	 
; /**************************************************************/
; void DEBOUNCE_ENCODER7(void)
; {
	.dbline 41
;  if (release7 == 1){
	lds R24,_release7
	cpi R24,1
	brne L3
X0:
	.dbline 41
	.dbline 42
;  	if (switch7_counter < SWITCH7_DEBOUNCE)
	lds R24,_switch7_counter
	cpi R24,255
	brsh L5
X1:
	.dbline 43
; 	   ++switch7_counter;
	subi R24,255    ; addi 1
	sts _switch7_counter,R24
	xjmp L6
L5:
	.dbline 44
; 	else{
	.dbline 45
; 		switch7_counter = 0;
	clr R2
	sts _switch7_counter,R2
	.dbline 46
; 		release7 = 0;
	sts _release7,R2
	.dbline 47
; 		switch7 = 0;
	clr R3
	sts _switch7+1,R3
	sts _switch7,R2
	.dbline 48
; 		}
L6:
	.dbline 49
; 	}
L3:
	.dbline -2
L2:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e READ_SHAFT_ENCODER7 _READ_SHAFT_ENCODER7 fc
;              i -> R16
	.even
_READ_SHAFT_ENCODER7::
	.dbline -1
	.dbline 53
; }
; /****************************************************************/
; unsigned char READ_SHAFT_ENCODER7(void)
; {
	.dbline 58
; 	 unsigned char i;
; 	 
; 	 /* Read Portf pins */
; 
; 	 i = PINC;
	in R16,0x13
	.dbline 60
; 	 
; 	 return i;
	.dbline -2
L7:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbend
	.dbfunc e TRANSLATE_SHAFT_ENCODER7 _TRANSLATE_SHAFT_ENCODER7 fV
;       encoder7 -> R16
	.even
_TRANSLATE_SHAFT_ENCODER7::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 64
; }	
; /**************************************************************/
; void TRANSLATE_SHAFT_ENCODER7(unsigned char encoder7)
; {
	.dbline 65
; 	 switch ((encoder7 & 0x0C) >> 2){
	mov R20,R16
	clr R21
	andi R20,12
	andi R21,0
	asr R21
	ror R20
	asr R21
	ror R20
	cpi R20,0
	cpc R20,R21
	breq L12
X2:
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	breq L13
X3:
	cpi R20,2
	ldi R30,0
	cpc R21,R30
	breq L14
X4:
	xjmp L9
L12:
	.dbline 67
; 	 	case 0:
; 	 		 shaft_encoder7 = 0;	   // encoder7 switch is pressed
	clr R2
	sts _shaft_encoder7,R2
	.dbline 68
; 			 break;
	xjmp L10
L13:
	.dbline 70
; 	 	case 1:
; 	 		 shaft_encoder7 = 2;
	ldi R24,2
	sts _shaft_encoder7,R24
	.dbline 71
; 			 break;
	xjmp L10
L14:
	.dbline 73
; 	 	case 2:
; 	 		 shaft_encoder7 = 1;
	ldi R24,1
	sts _shaft_encoder7,R24
	.dbline 74
; 			 break;
	xjmp L10
L9:
	.dbline 76
; 	 	default:
; 	 		 shaft_encoder7 = 3;
	ldi R24,3
	sts _shaft_encoder7,R24
	.dbline 77
; 		}	
L10:
	.dbline -2
L8:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r encoder7 16 c
	.dbend
	.dbfunc e PROCESS_SHAFT_ENCODER7 _PROCESS_SHAFT_ENCODER7 fV
	.area  func_lit(rom, con, rel)
L98:
	.word `L19
	.word `L20
	.word `L21
	.word `L28
	.word `L29
	.word `L36
	.word `L37
	.word `L38
	.word `L39
	.word `L40
	.word `L41
	.word `L42
	.word `L49
	.word `L50
	.word `L57
	.word `L58
	.word `L59
	.word `L60
	.word `L67
	.word `L68
	.word `L69
	.word `L70
	.word `L71
	.word `L72
	.word `L79
	.word `L86
	.word `L87
	.word `L88
	.word `L89
	.word `L96
	.word `L97
	.area text(rom, con, rel)
;          shaft -> R16
	.even
_PROCESS_SHAFT_ENCODER7::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 81
; }
; /***************************************************************/
; void PROCESS_SHAFT_ENCODER7(unsigned char shaft)
; {
	.dbline 84
; 	// i is the state machine status 
; 	 
; 	 switch (encoder_state7+shaft){
	mov R2,R16
	clr R3
	lds R20,_encoder_state7
	clr R21
	add R20,R2
	adc R21,R3
	cpi R20,0
	ldi R30,0
	cpc R21,R30
	brge X32
	xjmp L16
X32:
X5:
	ldi R24,30
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge X33
	xjmp L16
X33:
X6:
	ldi R24,<L98
	ldi R25,>L98
	movw R30,R20
	lsl R30
	rol R31
	add R30,R24
	adc R31,R25
	elpm R2,Z+
	elpm R3,Z
	movw R30,R2
	 ijmp
X7:
	.dbfile C:\Ali\Projects\MLC8\Software\atmel\v205\encoder7.c
	.dbline 84
L19:
	.dbline 86
; 	 case 0:
; 	 	  encoder_state7 = 0;
	clr R2
	sts _encoder_state7,R2
	.dbline 87
; 		  break;
	xjmp L17
L20:
	.dbline 89
; 	 case 1:
; 	 	  encoder_state7 = 20;
	ldi R24,20
	sts _encoder_state7,R24
	.dbline 90
; 		  break;
	xjmp L17
L21:
	.dbline 95
; 	 case 2: 
; 	 	  //encoder_state7 = 8;
; 		  //encoder_action7 = 1;
; 		  
; 		  if (ch7_mute == YES){
	lds R24,_ch7_mute
	cpi R24,1
	brne L22
X8:
	.dbline 95
	.dbline 96
; 		  	 if ((encoder_state7+shaft) == encoder_state7_hold_up){
	lds R2,_encoder_state7
	add R2,R16
	lds R3,_encoder_state7_hold_up
	cp R2,R3
	brne L23
X9:
	.dbline 96
	.dbline 97
; 			 	mute7_rotations--;
	lds R24,_mute7_rotations
	subi R24,1
	sts _mute7_rotations,R24
	.dbline 98
; 				if (mute7_rotations == 0)
	tst R24
	brne L23
X10:
	.dbline 99
; 				   encoder_action7 = 1;
	ldi R24,1
	sts _encoder_action7,R24
	.dbline 100
; 				}
	.dbline 101
; 			 }
	xjmp L23
L22:
	.dbline 102
; 		  else{
	.dbline 103
; 		  	  encoder_state7_hold_up = 2;
	ldi R24,2
	sts _encoder_state7_hold_up,R24
	.dbline 104
; 			  encoder_action7 = 1;
	ldi R24,1
	sts _encoder_action7,R24
	.dbline 105
; 			  }
L23:
	.dbline 107
; 		  
; 		  encoder_state7 = 8;
	ldi R24,8
	sts _encoder_state7,R24
	.dbline 108
; 		  break;
	xjmp L17
L28:
	.dbline 110
; 	 case 3:
; 	 	  encoder_state7 = 0;
	clr R2
	sts _encoder_state7,R2
	.dbline 111
; 		  break;
	xjmp L17
L29:
	.dbline 118
; 
; 
; 	 case 4:
; 	 	  //encoder_action7 = 1;
; 		  //encoder_state7 = 0;
; 		  
; 		  if (ch7_mute == YES){
	lds R24,_ch7_mute
	cpi R24,1
	brne L30
X11:
	.dbline 118
	.dbline 119
; 		  	 if ((encoder_state7+shaft) == encoder_state7_hold_up){
	lds R2,_encoder_state7
	add R2,R16
	lds R3,_encoder_state7_hold_up
	cp R2,R3
	brne L31
X12:
	.dbline 119
	.dbline 120
; 			 	mute7_rotations--;
	lds R24,_mute7_rotations
	subi R24,1
	sts _mute7_rotations,R24
	.dbline 121
; 				if (mute7_rotations == 0)
	tst R24
	brne L31
X13:
	.dbline 122
; 				   encoder_action7 = 1;
	ldi R24,1
	sts _encoder_action7,R24
	.dbline 123
; 				}
	.dbline 124
; 			 }
	xjmp L31
L30:
	.dbline 125
; 		  else{
	.dbline 126
; 		  	  encoder_state7_hold_up = 4;
	ldi R24,4
	sts _encoder_state7_hold_up,R24
	.dbline 127
; 			  encoder_action7 = 1;
	ldi R24,1
	sts _encoder_action7,R24
	.dbline 128
; 			  }
L31:
	.dbline 130
; 		  
; 		  encoder_state7 = 0;
	clr R2
	sts _encoder_state7,R2
	.dbline 131
; 		  break;
	xjmp L17
L36:
	.dbline 133
; 	 case 5:
; 	 	  encoder_state7 = 4;
	ldi R24,4
	sts _encoder_state7,R24
	.dbline 134
; 		  break;
	xjmp L17
L37:
	.dbline 136
; 	 case 6:
; 	 	  encoder_state7 = 4;
	ldi R24,4
	sts _encoder_state7,R24
	.dbline 137
; 		  break;
	xjmp L17
L38:
	.dbline 139
; 	 case 7:
; 	 	  encoder_state7 = 28;
	ldi R24,28
	sts _encoder_state7,R24
	.dbline 140
; 		  break;
	xjmp L17
L39:
	.dbline 144
; 
; 
; 	 case 8:
; 	 	  encoder_state7 = 16;
	ldi R24,16
	sts _encoder_state7,R24
	.dbline 145
; 		  break;
	xjmp L17
L40:
	.dbline 147
; 	 case 9:
; 	 	  encoder_state7 = 8;
	ldi R24,8
	sts _encoder_state7,R24
	.dbline 148
; 		  break;
	xjmp L17
L41:
	.dbline 150
; 	 case 10:
; 	 	  encoder_state7 = 8;
	ldi R24,8
	sts _encoder_state7,R24
	.dbline 151
; 		  break;
	xjmp L17
L42:
	.dbline 156
; 	 case 11:
; 	 	  //encoder_action7 = 1;
; 		  //encoder_state7 = 12;
; 		  
; 		  if (ch7_mute == YES){
	lds R24,_ch7_mute
	cpi R24,1
	brne L43
X14:
	.dbline 156
	.dbline 157
; 		  	 if ((encoder_state7+shaft) == encoder_state7_hold_up){
	lds R2,_encoder_state7
	add R2,R16
	lds R3,_encoder_state7_hold_up
	cp R2,R3
	brne L44
X15:
	.dbline 157
	.dbline 158
; 			 	mute7_rotations--;
	lds R24,_mute7_rotations
	subi R24,1
	sts _mute7_rotations,R24
	.dbline 159
; 				if (mute7_rotations == 0)
	tst R24
	brne L44
X16:
	.dbline 160
; 				   encoder_action7 = 1;
	ldi R24,1
	sts _encoder_action7,R24
	.dbline 161
; 				}
	.dbline 162
; 			 }
	xjmp L44
L43:
	.dbline 163
; 		  else{
	.dbline 164
; 		  	  encoder_state7_hold_up = 11;
	ldi R24,11
	sts _encoder_state7_hold_up,R24
	.dbline 165
; 			  encoder_action7 = 1;
	ldi R24,1
	sts _encoder_action7,R24
	.dbline 166
; 			  }
L44:
	.dbline 168
; 		  
; 		  encoder_state7 = 12;
	ldi R24,12
	sts _encoder_state7,R24
	.dbline 169
; 		  break;
	xjmp L17
L49:
	.dbline 173
; 
; 
; 	 case 12:
; 	 	  encoder_state7 = 12;
	ldi R24,12
	sts _encoder_state7,R24
	.dbline 174
; 		  break;
	xjmp L17
L50:
	.dbline 179
; 	 case 13:
; 	 	  //encoder_action7 = 1;
; 		  //encoder_state7 = 4;
; 		  
; 		  if (ch7_mute == YES){
	lds R24,_ch7_mute
	cpi R24,1
	brne L51
X17:
	.dbline 179
	.dbline 180
; 		  	 if ((encoder_state7+shaft) == encoder_state7_hold_up){
	lds R2,_encoder_state7
	add R2,R16
	lds R3,_encoder_state7_hold_up
	cp R2,R3
	brne L52
X18:
	.dbline 180
	.dbline 181
; 			 	mute7_rotations--;
	lds R24,_mute7_rotations
	subi R24,1
	sts _mute7_rotations,R24
	.dbline 182
; 				if (mute7_rotations == 0)
	tst R24
	brne L52
X19:
	.dbline 183
; 				   encoder_action7 = 1;
	ldi R24,1
	sts _encoder_action7,R24
	.dbline 184
; 				}
	.dbline 185
; 			 }
	xjmp L52
L51:
	.dbline 186
; 		  else{
	.dbline 187
; 		  	  encoder_state7_hold_up = 13;
	ldi R24,13
	sts _encoder_state7_hold_up,R24
	.dbline 188
; 			  encoder_action7 = 1;
	ldi R24,1
	sts _encoder_action7,R24
	.dbline 189
; 			  }
L52:
	.dbline 191
; 		  
; 		  encoder_state7 = 4;
	ldi R24,4
	sts _encoder_state7,R24
	.dbline 192
; 		  break;
	xjmp L17
L57:
	.dbline 194
; 	 case 14:
; 	 	  encoder_state7 = 24;
	ldi R24,24
	sts _encoder_state7,R24
	.dbline 195
; 		  break;
	xjmp L17
L58:
	.dbline 197
; 	 case 15:
; 	 	  encoder_state7 = 12;
	ldi R24,12
	sts _encoder_state7,R24
	.dbline 198
; 		  break;
	xjmp L17
L59:
	.dbline 202
; 
; 
; 	 case 16:
; 	 	  encoder_state7 = 16;
	ldi R24,16
	sts _encoder_state7,R24
	.dbline 203
; 		  break;
	xjmp L17
L60:
	.dbline 208
; 	 case 17:
; 	 	  //encoder_state7 = 20;
; 		  //encoder_action7 = 2;
; 		  
; 		  if (ch7_mute == YES){
	lds R24,_ch7_mute
	cpi R24,1
	brne L61
X20:
	.dbline 208
	.dbline 209
; 		  	 if ((encoder_state7+shaft) == encoder_state7_hold_down){
	lds R2,_encoder_state7
	add R2,R16
	lds R3,_encoder_state7_hold_down
	cp R2,R3
	brne L62
X21:
	.dbline 209
	.dbline 210
; 			 	mute7_rotations--;
	lds R24,_mute7_rotations
	subi R24,1
	sts _mute7_rotations,R24
	.dbline 211
; 				if (mute7_rotations == 0)
	tst R24
	brne L62
X22:
	.dbline 212
; 				   encoder_action7 = 2;
	ldi R24,2
	sts _encoder_action7,R24
	.dbline 213
; 				}
	.dbline 214
; 			 }
	xjmp L62
L61:
	.dbline 215
; 		  else{
	.dbline 216
; 		  	  encoder_state7_hold_down = 17;
	ldi R24,17
	sts _encoder_state7_hold_down,R24
	.dbline 217
; 			  encoder_action7 = 2;
	ldi R24,2
	sts _encoder_action7,R24
	.dbline 218
; 			  }
L62:
	.dbline 220
; 		  
; 		  encoder_state7 = 20;
	ldi R24,20
	sts _encoder_state7,R24
	.dbline 221
; 		  break;
	xjmp L17
L67:
	.dbline 223
; 	 case 18:
; 	 	  encoder_state7 = 8;
	ldi R24,8
	sts _encoder_state7,R24
	.dbline 224
; 		  break;
	xjmp L17
L68:
	.dbline 226
; 	 case 19:
; 	 	  encoder_state7 = 16;
	ldi R24,16
	sts _encoder_state7,R24
	.dbline 227
; 		  break;
	xjmp L17
L69:
	.dbline 231
; 
; 
; 	 case 20:
; 	 	  encoder_state7 = 0;
	clr R2
	sts _encoder_state7,R2
	.dbline 232
; 		  break;
	xjmp L17
L70:
	.dbline 234
; 	 case 21:
; 	 	  encoder_state7 = 20;
	ldi R24,20
	sts _encoder_state7,R24
	.dbline 235
; 		  break;
	xjmp L17
L71:
	.dbline 237
; 	 case 22:
; 	 	  encoder_state7 = 20;
	ldi R24,20
	sts _encoder_state7,R24
	.dbline 238
; 		  break;
	xjmp L17
L72:
	.dbline 243
; 	 case 23:
; 	 	  //encoder_action7 = 2;
; 		  //encoder_state7 = 28;
; 		  
; 		  if (ch7_mute == YES){
	lds R24,_ch7_mute
	cpi R24,1
	brne L73
X23:
	.dbline 243
	.dbline 244
; 		  	 if ((encoder_state7+shaft) == encoder_state7_hold_down){
	lds R2,_encoder_state7
	add R2,R16
	lds R3,_encoder_state7_hold_down
	cp R2,R3
	brne L74
X24:
	.dbline 244
	.dbline 245
; 			 	mute7_rotations--;
	lds R24,_mute7_rotations
	subi R24,1
	sts _mute7_rotations,R24
	.dbline 246
; 				if (mute7_rotations == 0)
	tst R24
	brne L74
X25:
	.dbline 247
; 				   encoder_action7 = 2;
	ldi R24,2
	sts _encoder_action7,R24
	.dbline 248
; 				}
	.dbline 249
; 			 }
	xjmp L74
L73:
	.dbline 250
; 		  else{
	.dbline 251
; 		  	  encoder_state7_hold_down = 23;
	ldi R24,23
	sts _encoder_state7_hold_down,R24
	.dbline 252
; 			  encoder_action7 = 2;
	ldi R24,2
	sts _encoder_action7,R24
	.dbline 253
; 			  }
L74:
	.dbline 255
; 		  
; 		  encoder_state7 = 28;
	ldi R24,28
	sts _encoder_state7,R24
	.dbline 256
; 		  break;
	xjmp L17
L79:
	.dbline 263
; 
; 
; 	 case 24:
; 	 	  //encoder_action7 = 2;
; 		  //encoder_state7 = 16;
; 		  
; 		  if (ch7_mute == YES){
	lds R24,_ch7_mute
	cpi R24,1
	brne L80
X26:
	.dbline 263
	.dbline 264
; 		  	 if ((encoder_state7+shaft) == encoder_state7_hold_down){
	lds R2,_encoder_state7
	add R2,R16
	lds R3,_encoder_state7_hold_down
	cp R2,R3
	brne L81
X27:
	.dbline 264
	.dbline 265
; 			 	mute7_rotations--;
	lds R24,_mute7_rotations
	subi R24,1
	sts _mute7_rotations,R24
	.dbline 266
; 				if (mute7_rotations == 0)
	tst R24
	brne L81
X28:
	.dbline 267
; 				   encoder_action7 = 2;
	ldi R24,2
	sts _encoder_action7,R24
	.dbline 268
; 				}
	.dbline 269
; 			 }
	xjmp L81
L80:
	.dbline 270
; 		  else{
	.dbline 271
; 		  	  encoder_state7_hold_down = 24;
	ldi R24,24
	sts _encoder_state7_hold_down,R24
	.dbline 272
; 			  encoder_action7 = 2;
	ldi R24,2
	sts _encoder_action7,R24
	.dbline 273
; 			  }
L81:
	.dbline 275
; 		  
; 		  encoder_state7 = 16;
	ldi R24,16
	sts _encoder_state7,R24
	.dbline 276
; 		  break;
	xjmp L17
L86:
	.dbline 278
; 	 case 25:
; 	 	  encoder_state7 = 24;
	ldi R24,24
	sts _encoder_state7,R24
	.dbline 279
; 		  break;
	xjmp L17
L87:
	.dbline 281
; 	 case 26:
; 	 	  encoder_state7 = 24;
	ldi R24,24
	sts _encoder_state7,R24
	.dbline 282
; 		  break;
	xjmp L17
L88:
	.dbline 284
; 	 case 27:
; 	 	  encoder_state7 = 12;
	ldi R24,12
	sts _encoder_state7,R24
	.dbline 285
; 		  break;
	xjmp L17
L89:
	.dbline 292
; 
; 
; 	 case 28:
; 	 	  //encoder_action7 = 2;
; 		  //encoder_state7 = 28;
; 		  
; 		  if (ch7_mute == YES){
	lds R24,_ch7_mute
	cpi R24,1
	brne L90
X29:
	.dbline 292
	.dbline 293
; 		  	 if ((encoder_state7+shaft) == encoder_state7_hold_down){
	lds R2,_encoder_state7
	add R2,R16
	lds R3,_encoder_state7_hold_down
	cp R2,R3
	brne L91
X30:
	.dbline 293
	.dbline 294
; 			 	mute7_rotations--;
	lds R24,_mute7_rotations
	subi R24,1
	sts _mute7_rotations,R24
	.dbline 295
; 				if (mute7_rotations == 0)
	tst R24
	brne L91
X31:
	.dbline 296
; 				   encoder_action7 = 2;
	ldi R24,2
	sts _encoder_action7,R24
	.dbline 297
; 				}
	.dbline 298
; 			 }
	xjmp L91
L90:
	.dbline 299
; 		  else{
	.dbline 300
; 		  	  encoder_state7_hold_down = 28;
	ldi R24,28
	sts _encoder_state7_hold_down,R24
	.dbline 301
; 			  encoder_action7 = 2;
	ldi R24,2
	sts _encoder_action7,R24
	.dbline 302
; 			  }
L91:
	.dbline 304
; 		  
; 		  encoder_state7 = 28;
	ldi R24,28
	sts _encoder_state7,R24
	.dbline 305
; 		  break;
	xjmp L17
L96:
	.dbline 307
; 	 case 29:
; 	 	  encoder_state7 = 4;
	ldi R24,4
	sts _encoder_state7,R24
	.dbline 308
; 		  break;
	xjmp L17
L97:
	.dbline 310
; 	 case 30:
; 	 	  encoder_state7 = 24;
	ldi R24,24
	sts _encoder_state7,R24
	.dbline 311
; 		  break;
	xjmp L17
L16:
	.dbline 313
; 	 default:
; 	 	  encoder_state7 = 28;
	ldi R24,28
	sts _encoder_state7,R24
	.dbline 314
; 	}
L17:
	.dbline -2
L15:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r shaft 16 c
	.dbend
	.area bss(ram, con, rel)
	.dbfile C:\Ali\Projects\MLC8\Software\atmel\v205\encoder7.c
_switch7_counter::
	.blkb 1
	.dbsym e switch7_counter _switch7_counter c
_release7::
	.blkb 1
	.dbsym e release7 _release7 c
_encoder_action7::
	.blkb 1
	.dbsym e encoder_action7 _encoder_action7 C
_shaft_encoder7::
	.blkb 1
	.dbsym e shaft_encoder7 _shaft_encoder7 c
_encoder7_data::
	.blkb 1
	.dbsym e encoder7_data _encoder7_data c
_switch7::
	.blkb 2
	.dbsym e switch7 _switch7 i
; }
