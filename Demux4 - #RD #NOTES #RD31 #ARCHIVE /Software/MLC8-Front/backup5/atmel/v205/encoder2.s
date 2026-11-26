	.module encoder2.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\MLC8\Software\atmel\v205\encoder2.c
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\MLC8\Software\atmel\v205\encoder2.c
_encoder_state2::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\MLC8\Software\atmel\v205\encoder2.c
	.dbsym e encoder_state2 _encoder_state2 c
_encoder_state2_hold_up::
	.blkb 1
	.area idata
	.byte 13
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\MLC8\Software\atmel\v205\encoder2.c
	.dbsym e encoder_state2_hold_up _encoder_state2_hold_up c
_encoder_state2_hold_down::
	.blkb 1
	.area idata
	.byte 30
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\MLC8\Software\atmel\v205\encoder2.c
	.dbsym e encoder_state2_hold_down _encoder_state2_hold_down c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\MLC8\Software\atmel\v205\encoder2.c
	.dbfunc e READ_ENCODER2 _READ_ENCODER2 fc
;              i -> R16
	.even
_READ_ENCODER2::
	.dbline -1
	.dbline 31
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
; unsigned int switch2;	  	  		// these hold the status of the encoder switches
; unsigned char encoder2_data;		// these hold the status of all encoder I/O
; unsigned char shaft_encoder2;  		// these hold the status of the encoder shaft
; signed char encoder_action2; 		// these hold the appropriate action as a result of the shaft encoder
; unsigned char encoder_state2 = 0; 	   // these hold the state machine status of the shaft encoder
; unsigned char release2, switch2_counter;
; unsigned char encoder_state2_hold_up = 13, encoder_state2_hold_down = 30;
; extern unsigned char ch2_mute;
; extern unsigned char mute2_rotations;
; 
; 
; #define NO							0
; #define YES							1
; 
; /*****************************************************************/
; 
; unsigned char READ_ENCODER2(void)
; {
	.dbline 36
; 	 unsigned char i;
; 	 
; 	 /* Read Portc pins */
; 
; 	 i = PINA;
	in R16,0x19
	.dbline 38
; 	 
; 	 return i;
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbend
	.dbfunc e DEBOUNCE_ENCODER2 _DEBOUNCE_ENCODER2 fV
	.even
_DEBOUNCE_ENCODER2::
	.dbline -1
	.dbline 42
; }	 
; /**************************************************************/
; void DEBOUNCE_ENCODER2(void)
; {
	.dbline 43
;  if (release2 == 1){
	lds R24,_release2
	cpi R24,1
	brne L3
X0:
	.dbline 43
	.dbline 44
;  	if (switch2_counter < SWITCH2_DEBOUNCE)
	lds R24,_switch2_counter
	cpi R24,255
	brsh L5
X1:
	.dbline 45
; 	   ++switch2_counter;
	subi R24,255    ; addi 1
	sts _switch2_counter,R24
	xjmp L6
L5:
	.dbline 46
; 	else{
	.dbline 47
; 		switch2_counter = 0;
	clr R2
	sts _switch2_counter,R2
	.dbline 48
; 		release2 = 0;
	sts _release2,R2
	.dbline 49
; 		switch2 = 0;
	clr R3
	sts _switch2+1,R3
	sts _switch2,R2
	.dbline 50
; 		}
L6:
	.dbline 51
; 	}
L3:
	.dbline -2
L2:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e READ_SHAFT_ENCODER2 _READ_SHAFT_ENCODER2 fc
;              i -> R16
	.even
_READ_SHAFT_ENCODER2::
	.dbline -1
	.dbline 55
; }
; /****************************************************************/
; unsigned char READ_SHAFT_ENCODER2(void)
; {
	.dbline 60
; 	 unsigned char i;
; 	 
; 	 /* Read Portf pins */
; 
; 	 i = PING;
	lds R16,99
	.dbline 62
; 	 
; 	 return i;
	.dbline -2
L7:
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
	.dbline 66
; }	
; /**************************************************************/
; void TRANSLATE_SHAFT_ENCODER2(unsigned char encoder2)
; {
	.dbline 67
; 	 switch ((encoder2 & 0x18) >> 3){
	mov R20,R16
	clr R21
	andi R20,24
	andi R21,0
	asr R21
	ror R20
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
	.dbline 69
; 	 	case 0:
; 	 		 shaft_encoder2 = 0;	   // encoder2 switch is pressed
	clr R2
	sts _shaft_encoder2,R2
	.dbline 70
; 			 break;
	xjmp L10
L13:
	.dbline 72
; 	 	case 1:
; 	 		 shaft_encoder2 = 2;
	ldi R24,2
	sts _shaft_encoder2,R24
	.dbline 73
; 			 break;
	xjmp L10
L14:
	.dbline 75
; 	 	case 2:
; 	 		 shaft_encoder2 = 1;
	ldi R24,1
	sts _shaft_encoder2,R24
	.dbline 76
; 			 break;
	xjmp L10
L9:
	.dbline 78
; 	 	default:
; 	 		 shaft_encoder2 = 3;
	ldi R24,3
	sts _shaft_encoder2,R24
	.dbline 79
; 		}	
L10:
	.dbline -2
L8:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r encoder2 16 c
	.dbend
	.dbfunc e PROCESS_SHAFT_ENCODER2 _PROCESS_SHAFT_ENCODER2 fV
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
	.word `L90
	.word `L91
	.area text(rom, con, rel)
;          shaft -> R16
	.even
_PROCESS_SHAFT_ENCODER2::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 83
; }
; /***************************************************************/
; void PROCESS_SHAFT_ENCODER2(unsigned char shaft)
; {
	.dbline 86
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
	.dbfile C:\Ali\Projects\MLC8\Software\atmel\v205\encoder2.c
	.dbline 86
L19:
	.dbline 88
; 	 case 0:
; 	 	  encoder_state2 = 0;
	clr R2
	sts _encoder_state2,R2
	.dbline 89
; 		  break;
	xjmp L17
L20:
	.dbline 91
; 	 case 1:
; 	 	  encoder_state2 = 20;
	ldi R24,20
	sts _encoder_state2,R24
	.dbline 92
; 		  break;
	xjmp L17
L21:
	.dbline 97
; 	 case 2: 
; 	 	  //encoder_state2 = 8;
; 		  //encoder_action2 = 1;
; 		  
; 		  if (ch2_mute == YES){
	lds R24,_ch2_mute
	cpi R24,1
	brne L22
X8:
	.dbline 97
	.dbline 98
; 		  	 if ((encoder_state2+shaft) == encoder_state2_hold_up){
	lds R2,_encoder_state2
	add R2,R16
	lds R3,_encoder_state2_hold_up
	cp R2,R3
	brne L23
X9:
	.dbline 98
	.dbline 99
; 			 	mute2_rotations--;
	lds R24,_mute2_rotations
	subi R24,1
	sts _mute2_rotations,R24
	.dbline 100
; 				if (mute2_rotations == 0)
	tst R24
	brne L23
X10:
	.dbline 101
; 				   encoder_action2 = 1;
	ldi R24,1
	sts _encoder_action2,R24
	.dbline 102
; 				}
	.dbline 103
; 			 }
	xjmp L23
L22:
	.dbline 104
; 		  else{
	.dbline 105
; 		  	  encoder_state2_hold_up = 2;
	ldi R24,2
	sts _encoder_state2_hold_up,R24
	.dbline 106
; 			  encoder_action2 = 1;
	ldi R24,1
	sts _encoder_action2,R24
	.dbline 107
; 			  }
L23:
	.dbline 109
; 		  
; 		  encoder_state2 = 8;
	ldi R24,8
	sts _encoder_state2,R24
	.dbline 110
; 		  break;
	xjmp L17
L28:
	.dbline 112
; 	 case 3:
; 	 	  encoder_state2 = 0;
	clr R2
	sts _encoder_state2,R2
	.dbline 113
; 		  break;
	xjmp L17
L29:
	.dbline 120
; 
; 
; 	 case 4:
; 	 	  //encoder_state2 = 0;
; 		  //encoder_action2 = 1;
; 		  
; 		  if (ch2_mute == YES){
	lds R24,_ch2_mute
	cpi R24,1
	brne L30
X11:
	.dbline 120
	.dbline 121
; 		  	 if ((encoder_state2+shaft) == encoder_state2_hold_up){
	lds R2,_encoder_state2
	add R2,R16
	lds R3,_encoder_state2_hold_up
	cp R2,R3
	brne L31
X12:
	.dbline 121
	.dbline 122
; 			 	mute2_rotations--;
	lds R24,_mute2_rotations
	subi R24,1
	sts _mute2_rotations,R24
	.dbline 123
; 				if (mute2_rotations == 0)
	tst R24
	brne L31
X13:
	.dbline 124
; 				   encoder_action2 = 1;
	ldi R24,1
	sts _encoder_action2,R24
	.dbline 125
; 				}
	.dbline 126
; 			 }
	xjmp L31
L30:
	.dbline 127
; 		  else{
	.dbline 128
; 		  	  encoder_state2_hold_up = 4;
	ldi R24,4
	sts _encoder_state2_hold_up,R24
	.dbline 129
; 			  encoder_action2 = 1;
	ldi R24,1
	sts _encoder_action2,R24
	.dbline 130
; 			  }
L31:
	.dbline 132
; 		  
; 		  encoder_state2 = 0;
	clr R2
	sts _encoder_state2,R2
	.dbline 133
; 		  break;
	xjmp L17
L36:
	.dbline 135
; 	 case 5:
; 	 	  encoder_state2 = 4;
	ldi R24,4
	sts _encoder_state2,R24
	.dbline 136
; 		  break;
	xjmp L17
L37:
	.dbline 138
; 	 case 6:
; 	 	  encoder_state2 = 4;
	ldi R24,4
	sts _encoder_state2,R24
	.dbline 139
; 		  break;
	xjmp L17
L38:
	.dbline 141
; 	 case 7:
; 	 	  encoder_state2 = 28;
	ldi R24,28
	sts _encoder_state2,R24
	.dbline 142
; 		  break;
	xjmp L17
L39:
	.dbline 146
; 
; 
; 	 case 8:
; 	 	  encoder_state2 = 16;
	ldi R24,16
	sts _encoder_state2,R24
	.dbline 147
; 		  break;
	xjmp L17
L40:
	.dbline 149
; 	 case 9:
; 	 	  encoder_state2 = 8;
	ldi R24,8
	sts _encoder_state2,R24
	.dbline 150
; 		  break;
	xjmp L17
L41:
	.dbline 152
; 	 case 10:
; 	 	  encoder_state2 = 8;
	ldi R24,8
	sts _encoder_state2,R24
	.dbline 153
; 		  break;
	xjmp L17
L42:
	.dbline 158
; 	 case 11:
; 	 	  //encoder_action2 = 1;
; 		  //encoder_state2 = 12;
; 		  
; 		  if (ch2_mute == YES){
	lds R24,_ch2_mute
	cpi R24,1
	brne L43
X14:
	.dbline 158
	.dbline 159
; 		  	 if ((encoder_state2+shaft) == encoder_state2_hold_up){
	lds R2,_encoder_state2
	add R2,R16
	lds R3,_encoder_state2_hold_up
	cp R2,R3
	brne L44
X15:
	.dbline 159
	.dbline 160
; 			 	mute2_rotations--;
	lds R24,_mute2_rotations
	subi R24,1
	sts _mute2_rotations,R24
	.dbline 161
; 				if (mute2_rotations == 0)
	tst R24
	brne L44
X16:
	.dbline 162
; 				   encoder_action2 = 1;
	ldi R24,1
	sts _encoder_action2,R24
	.dbline 163
; 				}
	.dbline 164
; 			 }
	xjmp L44
L43:
	.dbline 165
; 		  else{
	.dbline 166
; 		  	  encoder_state2_hold_up = 11;
	ldi R24,11
	sts _encoder_state2_hold_up,R24
	.dbline 167
; 			  encoder_action2 = 1;
	ldi R24,1
	sts _encoder_action2,R24
	.dbline 168
; 			  }
L44:
	.dbline 170
; 		  
; 		  encoder_state2 = 12;
	ldi R24,12
	sts _encoder_state2,R24
	.dbline 171
; 		  break;
	xjmp L17
L49:
	.dbline 175
; 
; 
; 	 case 12:
; 	 	  encoder_state2 = 12;
	ldi R24,12
	sts _encoder_state2,R24
	.dbline 176
; 		  break;
	xjmp L17
L50:
	.dbline 181
; 	 case 13:
; 	 	  //encoder_action2 = 1;
; 		  //encoder_state2 = 4;
; 		  
; 		  if (ch2_mute == YES){
	lds R24,_ch2_mute
	cpi R24,1
	brne L51
X17:
	.dbline 181
	.dbline 182
; 		  	 if ((encoder_state2+shaft) == encoder_state2_hold_up){
	lds R2,_encoder_state2
	add R2,R16
	lds R3,_encoder_state2_hold_up
	cp R2,R3
	brne L52
X18:
	.dbline 182
	.dbline 183
; 			 	mute2_rotations--;
	lds R24,_mute2_rotations
	subi R24,1
	sts _mute2_rotations,R24
	.dbline 184
; 				if (mute2_rotations == 0)
	tst R24
	brne L52
X19:
	.dbline 185
; 				   encoder_action2 = 1;
	ldi R24,1
	sts _encoder_action2,R24
	.dbline 186
; 				}
	.dbline 187
; 			 }
	xjmp L52
L51:
	.dbline 188
; 		  else{
	.dbline 189
; 		  	  encoder_state2_hold_up = 13;
	ldi R24,13
	sts _encoder_state2_hold_up,R24
	.dbline 190
; 			  encoder_action2 = 1;
	ldi R24,1
	sts _encoder_action2,R24
	.dbline 191
; 			  }
L52:
	.dbline 193
; 		  
; 		  encoder_state2 = 4;
	ldi R24,4
	sts _encoder_state2,R24
	.dbline 194
; 		  break;
	xjmp L17
L57:
	.dbline 196
; 	 case 14:
; 	 	  encoder_state2 = 24;
	ldi R24,24
	sts _encoder_state2,R24
	.dbline 197
; 		  break;
	xjmp L17
L58:
	.dbline 199
; 	 case 15:
; 	 	  encoder_state2 = 12;
	ldi R24,12
	sts _encoder_state2,R24
	.dbline 200
; 		  break;
	xjmp L17
L59:
	.dbline 204
; 
; 
; 	 case 16:
; 	 	  encoder_state2 = 16;
	ldi R24,16
	sts _encoder_state2,R24
	.dbline 205
; 		  break;
	xjmp L17
L60:
	.dbline 210
; 	 case 17:
; 	 	  //encoder_state2 = 20;
; 		  //encoder_action2 = 2;
; 		  
; 		  if (ch2_mute == YES){
	lds R24,_ch2_mute
	cpi R24,1
	brne L61
X20:
	.dbline 210
	.dbline 211
; 		  	 if ((encoder_state2+shaft) == encoder_state2_hold_down){
	lds R2,_encoder_state2
	add R2,R16
	lds R3,_encoder_state2_hold_down
	cp R2,R3
	brne L62
X21:
	.dbline 211
	.dbline 212
; 			 	mute2_rotations--;
	lds R24,_mute2_rotations
	subi R24,1
	sts _mute2_rotations,R24
	.dbline 213
; 				if (mute2_rotations == 0)
	tst R24
	brne L62
X22:
	.dbline 214
; 				   encoder_action2 = 2;
	ldi R24,2
	sts _encoder_action2,R24
	.dbline 215
; 				}
	.dbline 216
; 			 }
	xjmp L62
L61:
	.dbline 217
; 		  else{
	.dbline 218
; 		  	  encoder_state2_hold_down = 17;
	ldi R24,17
	sts _encoder_state2_hold_down,R24
	.dbline 219
; 			  encoder_action2 = 2;
	ldi R24,2
	sts _encoder_action2,R24
	.dbline 220
; 			  }
L62:
	.dbline 222
; 		  
; 		  encoder_state2 = 20;
	ldi R24,20
	sts _encoder_state2,R24
	.dbline 223
; 		  break;
	xjmp L17
L67:
	.dbline 225
; 	 case 18:
; 	 	  encoder_state2 = 8;
	ldi R24,8
	sts _encoder_state2,R24
	.dbline 226
; 		  break;
	xjmp L17
L68:
	.dbline 228
; 	 case 19:
; 	 	  encoder_state2 = 16;
	ldi R24,16
	sts _encoder_state2,R24
	.dbline 229
; 		  break;
	xjmp L17
L69:
	.dbline 233
; 
; 
; 	 case 20:
; 	 	  encoder_state2 = 0;
	clr R2
	sts _encoder_state2,R2
	.dbline 234
; 		  break;
	xjmp L17
L70:
	.dbline 236
; 	 case 21:
; 	 	  encoder_state2 = 20;
	ldi R24,20
	sts _encoder_state2,R24
	.dbline 237
; 		  break;
	xjmp L17
L71:
	.dbline 239
; 	 case 22:
; 	 	  encoder_state2 = 20;
	ldi R24,20
	sts _encoder_state2,R24
	.dbline 240
; 		  break;
	xjmp L17
L72:
	.dbline 245
; 	 case 23:
; 	 	  //encoder_action2 = 2;
; 		  //encoder_state2 = 28;
; 		  
; 		  if (ch2_mute == YES){
	lds R24,_ch2_mute
	cpi R24,1
	brne L73
X23:
	.dbline 245
	.dbline 246
; 		  	 if ((encoder_state2+shaft) == encoder_state2_hold_down){
	lds R2,_encoder_state2
	add R2,R16
	lds R3,_encoder_state2_hold_down
	cp R2,R3
	brne L74
X24:
	.dbline 246
	.dbline 247
; 			 	mute2_rotations--;
	lds R24,_mute2_rotations
	subi R24,1
	sts _mute2_rotations,R24
	.dbline 248
; 				if (mute2_rotations == 0)
	tst R24
	brne L74
X25:
	.dbline 249
; 				   encoder_action2 = 2;
	ldi R24,2
	sts _encoder_action2,R24
	.dbline 250
; 				}
	.dbline 251
; 			 }
	xjmp L74
L73:
	.dbline 252
; 		  else{
	.dbline 253
; 		  	  encoder_state2_hold_down = 23;
	ldi R24,23
	sts _encoder_state2_hold_down,R24
	.dbline 254
; 			  encoder_action2 = 2;
	ldi R24,2
	sts _encoder_action2,R24
	.dbline 255
; 			  }
L74:
	.dbline 257
; 		  
; 		  encoder_state2 = 28;
	ldi R24,28
	sts _encoder_state2,R24
	.dbline 258
; 		  break;
	xjmp L17
L79:
	.dbline 265
; 
; 
; 	 case 24:
; 	 	  //encoder_action2 = 2;
; 		  //encoder_state2 = 16;
; 		  
; 		  if (ch2_mute == YES){
	lds R24,_ch2_mute
	cpi R24,1
	brne L80
X26:
	.dbline 265
	.dbline 266
; 		  	 if ((encoder_state2+shaft) == encoder_state2_hold_down){
	lds R2,_encoder_state2
	add R2,R16
	lds R3,_encoder_state2_hold_down
	cp R2,R3
	brne L81
X27:
	.dbline 266
	.dbline 267
; 			 	mute2_rotations--;
	lds R24,_mute2_rotations
	subi R24,1
	sts _mute2_rotations,R24
	.dbline 268
; 				if (mute2_rotations == 0)
	tst R24
	brne L81
X28:
	.dbline 269
; 				   encoder_action2 = 2;
	ldi R24,2
	sts _encoder_action2,R24
	.dbline 270
; 				}
	.dbline 271
; 			 }
	xjmp L81
L80:
	.dbline 272
; 		  else{
	.dbline 273
; 		  	  encoder_state2_hold_down = 24;
	ldi R24,24
	sts _encoder_state2_hold_down,R24
	.dbline 274
; 			  encoder_action2 = 2;
	ldi R24,2
	sts _encoder_action2,R24
	.dbline 275
; 			  }
L81:
	.dbline 277
; 		  
; 		  encoder_state2 = 16;
	ldi R24,16
	sts _encoder_state2,R24
	.dbline 278
; 		  break;
	xjmp L17
L86:
	.dbline 280
; 	 case 25:
; 	 	  encoder_state2 = 24;
	ldi R24,24
	sts _encoder_state2,R24
	.dbline 281
; 		  break;
	xjmp L17
L87:
	.dbline 283
; 	 case 26:
; 	 	  encoder_state2 = 24;
	ldi R24,24
	sts _encoder_state2,R24
	.dbline 284
; 		  break;
	xjmp L17
L88:
	.dbline 286
; 	 case 27:
; 	 	  encoder_state2 = 12;
	ldi R24,12
	sts _encoder_state2,R24
	.dbline 287
; 		  break;
	xjmp L17
L89:
	.dbline 291
; 
; 
; 	 case 28:
; 	 	  encoder_state2 = 28;
	ldi R24,28
	sts _encoder_state2,R24
	.dbline 292
; 		  break;
	xjmp L17
L90:
	.dbline 294
; 	 case 29:
; 	 	  encoder_state2 = 4;
	ldi R24,4
	sts _encoder_state2,R24
	.dbline 295
; 		  break;
	xjmp L17
L91:
	.dbline 300
; 	 case 30:
; 	 	  //encoder_action2 = 2;
; 		  //encoder_state2 = 24;
; 		  
; 		  if (ch2_mute == YES){
	lds R24,_ch2_mute
	cpi R24,1
	brne L92
X29:
	.dbline 300
	.dbline 301
; 		  	 if ((encoder_state2+shaft) == encoder_state2_hold_down){
	lds R2,_encoder_state2
	add R2,R16
	lds R3,_encoder_state2_hold_down
	cp R2,R3
	brne L93
X30:
	.dbline 301
	.dbline 302
; 			 	mute2_rotations--;
	lds R24,_mute2_rotations
	subi R24,1
	sts _mute2_rotations,R24
	.dbline 303
; 				if (mute2_rotations == 0)
	tst R24
	brne L93
X31:
	.dbline 304
; 				   encoder_action2 = 2;
	ldi R24,2
	sts _encoder_action2,R24
	.dbline 305
; 				}
	.dbline 306
; 			 }
	xjmp L93
L92:
	.dbline 307
; 		  else{
	.dbline 308
; 		  	  encoder_state2_hold_down = 30;
	ldi R24,30
	sts _encoder_state2_hold_down,R24
	.dbline 309
; 			  encoder_action2 = 2;
	ldi R24,2
	sts _encoder_action2,R24
	.dbline 310
; 			  }
L93:
	.dbline 312
; 		  
; 		  encoder_state2 = 24;
	ldi R24,24
	sts _encoder_state2,R24
	.dbline 313
; 		  break;
	xjmp L17
L16:
	.dbline 315
; 	 default:
; 	 	  encoder_state2 = 28;
	ldi R24,28
	sts _encoder_state2,R24
	.dbline 316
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
	.dbfile C:\Ali\Projects\MLC8\Software\atmel\v205\encoder2.c
_switch2_counter::
	.blkb 1
	.dbsym e switch2_counter _switch2_counter c
_release2::
	.blkb 1
	.dbsym e release2 _release2 c
_encoder_action2::
	.blkb 1
	.dbsym e encoder_action2 _encoder_action2 C
_shaft_encoder2::
	.blkb 1
	.dbsym e shaft_encoder2 _shaft_encoder2 c
_encoder2_data::
	.blkb 1
	.dbsym e encoder2_data _encoder2_data c
_switch2::
	.blkb 2
	.dbsym e switch2 _switch2 i
; }
