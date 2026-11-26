	.module encoder4.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\MLC8\Software\atmel\v205\encoder4.c
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\MLC8\Software\atmel\v205\encoder4.c
_encoder_state4::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\MLC8\Software\atmel\v205\encoder4.c
	.dbsym e encoder_state4 _encoder_state4 c
_encoder_state4_hold_up::
	.blkb 1
	.area idata
	.byte 13
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\MLC8\Software\atmel\v205\encoder4.c
	.dbsym e encoder_state4_hold_up _encoder_state4_hold_up c
_encoder_state4_hold_down::
	.blkb 1
	.area idata
	.byte 30
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\MLC8\Software\atmel\v205\encoder4.c
	.dbsym e encoder_state4_hold_down _encoder_state4_hold_down c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\MLC8\Software\atmel\v205\encoder4.c
	.dbfunc e READ_ENCODER4 _READ_ENCODER4 fc
;              i -> R16
	.even
_READ_ENCODER4::
	.dbline -1
	.dbline 28
; #include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
; #include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.
; #include <eeprom.h>		//The EEPROM read and write functions
; 
; #define SWITCH4_DEBOUNCE   	  	255
; #define ENCODER_COUNTER	   	    20
; #define FINE_THRESHOLD	   	    10
; #define ENCODER_MAX		   	    254
; 
; #define UP				   	    1
; #define DOWN			   	    2
; 
; unsigned int switch4;	  	  		// these hold the status of the encoder switches
; unsigned char encoder4_data;	// these hold the status of all encoder I/O
; unsigned char shaft_encoder4;  // these hold the status of the encoder shaft
; signed char encoder_action4; // these hold the appropriate action as a result of the shaft encoder
; unsigned char encoder_state4 = 0; // these hold the state machine status of the shaft encoder
; unsigned char release4, switch4_counter;
; unsigned char encoder_state4_hold_up = 13, encoder_state4_hold_down = 30;
; extern unsigned char ch4_mute;
; extern unsigned char mute4_rotations;
; 
; #define NO							0
; #define YES							1
; 
; /*****************************************************************/
; unsigned char READ_ENCODER4(void)
; {
	.dbline 33
; 	 unsigned char i;
; 	 
; 	 /* Read Portc pins */
; 
; 	 i = PINA;
	in R16,0x19
	.dbline 35
; 	 
; 	 return i;
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbend
	.dbfunc e DEBOUNCE_ENCODER4 _DEBOUNCE_ENCODER4 fV
	.even
_DEBOUNCE_ENCODER4::
	.dbline -1
	.dbline 39
; }	 
; /**************************************************************/
; void DEBOUNCE_ENCODER4(void)
; {
	.dbline 40
;  if (release4 == 1){
	lds R24,_release4
	cpi R24,1
	brne L3
X0:
	.dbline 40
	.dbline 41
;  	if (switch4_counter < SWITCH4_DEBOUNCE)
	lds R24,_switch4_counter
	cpi R24,255
	brsh L5
X1:
	.dbline 42
; 	   ++switch4_counter;
	subi R24,255    ; addi 1
	sts _switch4_counter,R24
	xjmp L6
L5:
	.dbline 43
; 	else{
	.dbline 44
; 		switch4_counter = 0;
	clr R2
	sts _switch4_counter,R2
	.dbline 45
; 		release4 = 0;
	sts _release4,R2
	.dbline 46
; 		switch4 = 0;
	clr R3
	sts _switch4+1,R3
	sts _switch4,R2
	.dbline 47
; 		}
L6:
	.dbline 48
; 	}
L3:
	.dbline -2
L2:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e READ_SHAFT_ENCODER4 _READ_SHAFT_ENCODER4 fc
;              i -> R16
	.even
_READ_SHAFT_ENCODER4::
	.dbline -1
	.dbline 52
; }
; /****************************************************************/
; unsigned char READ_SHAFT_ENCODER4(void)
; {
	.dbline 57
; 	 unsigned char i;
; 	 
; 	 /* Read Portf pins */
; 
; 	 i = PIND;
	in R16,0x10
	.dbline 59
; 	 
; 	 return i;
	.dbline -2
L7:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbend
	.dbfunc e TRANSLATE_SHAFT_ENCODER4 _TRANSLATE_SHAFT_ENCODER4 fV
;       encoder4 -> R10
	.even
_TRANSLATE_SHAFT_ENCODER4::
	xcall push_xgset300C
	mov R10,R16
	.dbline -1
	.dbline 63
; }	
; /**************************************************************/
; void TRANSLATE_SHAFT_ENCODER4(unsigned char encoder4)
; {
	.dbline 64
; 	 switch ((encoder4 & 0xC0) >> 6){
	ldi R18,6
	ldi R19,0
	mov R16,R10
	clr R17
	andi R16,192
	andi R17,0
	xcall asr16
	movw R20,R16
	cpi R16,0
	cpc R16,R17
	breq L12
X2:
	cpi R16,1
	ldi R30,0
	cpc R17,R30
	breq L13
X3:
	cpi R16,2
	ldi R30,0
	cpc R17,R30
	breq L14
X4:
	xjmp L9
L12:
	.dbline 66
; 	 	case 0:
; 	 		 shaft_encoder4 = 0;	   // encoder4 switch is pressed
	clr R2
	sts _shaft_encoder4,R2
	.dbline 67
; 			 break;
	xjmp L10
L13:
	.dbline 69
; 	 	case 1:
; 	 		 shaft_encoder4 = 2;
	ldi R24,2
	sts _shaft_encoder4,R24
	.dbline 70
; 			 break;
	xjmp L10
L14:
	.dbline 72
; 	 	case 2:
; 	 		 shaft_encoder4 = 1;
	ldi R24,1
	sts _shaft_encoder4,R24
	.dbline 73
; 			 break;
	xjmp L10
L9:
	.dbline 75
; 	 	default:
; 	 		 shaft_encoder4 = 3;
	ldi R24,3
	sts _shaft_encoder4,R24
	.dbline 76
; 		}	
L10:
	.dbline -2
L8:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r encoder4 10 c
	.dbend
	.dbfunc e PROCESS_SHAFT_ENCODER4 _PROCESS_SHAFT_ENCODER4 fV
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
_PROCESS_SHAFT_ENCODER4::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 80
; }
; /***************************************************************/
; void PROCESS_SHAFT_ENCODER4(unsigned char shaft)
; {
	.dbline 83
; 	// i is the state machine status 
; 	 
; 	 switch (encoder_state4+shaft){
	mov R2,R16
	clr R3
	lds R20,_encoder_state4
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
	.dbfile C:\Ali\Projects\MLC8\Software\atmel\v205\encoder4.c
	.dbline 83
L19:
	.dbline 85
; 	 case 0:
; 	 	  encoder_state4 = 0;
	clr R2
	sts _encoder_state4,R2
	.dbline 86
; 		  break;
	xjmp L17
L20:
	.dbline 88
; 	 case 1:
; 	 	  encoder_state4 = 20;
	ldi R24,20
	sts _encoder_state4,R24
	.dbline 89
; 		  break;
	xjmp L17
L21:
	.dbline 94
; 	 case 2: 
; 	 	  //encoder_state4 = 8;
; 		  //encoder_action4 = 1;
; 		  
; 		  if (ch4_mute == YES){
	lds R24,_ch4_mute
	cpi R24,1
	brne L22
X8:
	.dbline 94
	.dbline 95
; 		  	 if ((encoder_state4+shaft) == encoder_state4_hold_up){
	lds R2,_encoder_state4
	add R2,R16
	lds R3,_encoder_state4_hold_up
	cp R2,R3
	brne L23
X9:
	.dbline 95
	.dbline 96
; 			 	mute4_rotations--;
	lds R24,_mute4_rotations
	subi R24,1
	sts _mute4_rotations,R24
	.dbline 97
; 				if (mute4_rotations == 0)
	tst R24
	brne L23
X10:
	.dbline 98
; 				   encoder_action4 = 1;
	ldi R24,1
	sts _encoder_action4,R24
	.dbline 99
; 				}
	.dbline 100
; 			 }
	xjmp L23
L22:
	.dbline 101
; 		  else{
	.dbline 102
; 		  	  encoder_state4_hold_up = 2;
	ldi R24,2
	sts _encoder_state4_hold_up,R24
	.dbline 103
; 			  encoder_action4 = 1;
	ldi R24,1
	sts _encoder_action4,R24
	.dbline 104
; 			  }
L23:
	.dbline 106
; 		  
; 		  encoder_state4 = 8;
	ldi R24,8
	sts _encoder_state4,R24
	.dbline 107
; 		  break;
	xjmp L17
L28:
	.dbline 109
; 	 case 3:
; 	 	  encoder_state4 = 0;
	clr R2
	sts _encoder_state4,R2
	.dbline 110
; 		  break;
	xjmp L17
L29:
	.dbline 117
; 
; 
; 	 case 4:
; 	 	  //encoder_action4 = 1;
; 		  //encoder_state4 = 0;
; 		  
; 		  if (ch4_mute == YES){
	lds R24,_ch4_mute
	cpi R24,1
	brne L30
X11:
	.dbline 117
	.dbline 118
; 		  	 if ((encoder_state4+shaft) == encoder_state4_hold_up){
	lds R2,_encoder_state4
	add R2,R16
	lds R3,_encoder_state4_hold_up
	cp R2,R3
	brne L31
X12:
	.dbline 118
	.dbline 119
; 			 	mute4_rotations--;
	lds R24,_mute4_rotations
	subi R24,1
	sts _mute4_rotations,R24
	.dbline 120
; 				if (mute4_rotations == 0)
	tst R24
	brne L31
X13:
	.dbline 121
; 				   encoder_action4 = 1;
	ldi R24,1
	sts _encoder_action4,R24
	.dbline 122
; 				}
	.dbline 123
; 			 }
	xjmp L31
L30:
	.dbline 124
; 		  else{
	.dbline 125
; 		  	  encoder_state4_hold_up = 4;
	ldi R24,4
	sts _encoder_state4_hold_up,R24
	.dbline 126
; 			  encoder_action4 = 1;
	ldi R24,1
	sts _encoder_action4,R24
	.dbline 127
; 			  }
L31:
	.dbline 129
; 		  
; 		  encoder_state4 = 0;
	clr R2
	sts _encoder_state4,R2
	.dbline 130
; 		  break;
	xjmp L17
L36:
	.dbline 132
; 	 case 5:
; 	 	  encoder_state4 = 4;
	ldi R24,4
	sts _encoder_state4,R24
	.dbline 133
; 		  break;
	xjmp L17
L37:
	.dbline 135
; 	 case 6:
; 	 	  encoder_state4 = 4;
	ldi R24,4
	sts _encoder_state4,R24
	.dbline 136
; 		  break;
	xjmp L17
L38:
	.dbline 138
; 	 case 7:
; 	 	  encoder_state4 = 28;
	ldi R24,28
	sts _encoder_state4,R24
	.dbline 139
; 		  break;
	xjmp L17
L39:
	.dbline 143
; 
; 
; 	 case 8:
; 	 	  encoder_state4 = 16;
	ldi R24,16
	sts _encoder_state4,R24
	.dbline 144
; 		  break;
	xjmp L17
L40:
	.dbline 146
; 	 case 9:
; 	 	  encoder_state4 = 8;
	ldi R24,8
	sts _encoder_state4,R24
	.dbline 147
; 		  break;
	xjmp L17
L41:
	.dbline 149
; 	 case 10:
; 	 	  encoder_state4 = 8;
	ldi R24,8
	sts _encoder_state4,R24
	.dbline 150
; 		  break;
	xjmp L17
L42:
	.dbline 155
; 	 case 11:
; 	 	  //encoder_action4 = 1;
; 		  //encoder_state4 = 12;
; 		  
; 		  if (ch4_mute == YES){
	lds R24,_ch4_mute
	cpi R24,1
	brne L43
X14:
	.dbline 155
	.dbline 156
; 		  	 if ((encoder_state4+shaft) == encoder_state4_hold_up){
	lds R2,_encoder_state4
	add R2,R16
	lds R3,_encoder_state4_hold_up
	cp R2,R3
	brne L44
X15:
	.dbline 156
	.dbline 157
; 			 	mute4_rotations--;
	lds R24,_mute4_rotations
	subi R24,1
	sts _mute4_rotations,R24
	.dbline 158
; 				if (mute4_rotations == 0)
	tst R24
	brne L44
X16:
	.dbline 159
; 				   encoder_action4 = 1;
	ldi R24,1
	sts _encoder_action4,R24
	.dbline 160
; 				}
	.dbline 161
; 			 }
	xjmp L44
L43:
	.dbline 162
; 		  else{
	.dbline 163
; 		  	  encoder_state4_hold_up = 11;
	ldi R24,11
	sts _encoder_state4_hold_up,R24
	.dbline 164
; 			  encoder_action4 = 1;
	ldi R24,1
	sts _encoder_action4,R24
	.dbline 165
; 			  }
L44:
	.dbline 167
; 		  
; 		  encoder_state4 = 12;
	ldi R24,12
	sts _encoder_state4,R24
	.dbline 168
; 		  break;
	xjmp L17
L49:
	.dbline 172
; 
; 
; 	 case 12:
; 	 	  encoder_state4 = 12;
	ldi R24,12
	sts _encoder_state4,R24
	.dbline 173
; 		  break;
	xjmp L17
L50:
	.dbline 178
; 	 case 13:
; 	 	  //encoder_action4 = 1;
; 		  //encoder_state4 = 4;
; 		  
; 		  if (ch4_mute == YES){
	lds R24,_ch4_mute
	cpi R24,1
	brne L51
X17:
	.dbline 178
	.dbline 179
; 		  	 if ((encoder_state4+shaft) == encoder_state4_hold_up){
	lds R2,_encoder_state4
	add R2,R16
	lds R3,_encoder_state4_hold_up
	cp R2,R3
	brne L52
X18:
	.dbline 179
	.dbline 180
; 			 	mute4_rotations--;
	lds R24,_mute4_rotations
	subi R24,1
	sts _mute4_rotations,R24
	.dbline 181
; 				if (mute4_rotations == 0)
	tst R24
	brne L52
X19:
	.dbline 182
; 				   encoder_action4 = 1;
	ldi R24,1
	sts _encoder_action4,R24
	.dbline 183
; 				}
	.dbline 184
; 			 }
	xjmp L52
L51:
	.dbline 185
; 		  else{
	.dbline 186
; 		  	  encoder_state4_hold_up = 13;
	ldi R24,13
	sts _encoder_state4_hold_up,R24
	.dbline 187
; 			  encoder_action4 = 1;
	ldi R24,1
	sts _encoder_action4,R24
	.dbline 188
; 			  }
L52:
	.dbline 190
; 		  
; 		  encoder_state4 = 4;
	ldi R24,4
	sts _encoder_state4,R24
	.dbline 191
; 		  break;
	xjmp L17
L57:
	.dbline 193
; 	 case 14:
; 	 	  encoder_state4 = 24;
	ldi R24,24
	sts _encoder_state4,R24
	.dbline 194
; 		  break;
	xjmp L17
L58:
	.dbline 196
; 	 case 15:
; 	 	  encoder_state4 = 12;
	ldi R24,12
	sts _encoder_state4,R24
	.dbline 197
; 		  break;
	xjmp L17
L59:
	.dbline 201
; 
; 
; 	 case 16:
; 	 	  encoder_state4 = 16;
	ldi R24,16
	sts _encoder_state4,R24
	.dbline 202
; 		  break;
	xjmp L17
L60:
	.dbline 207
; 	 case 17:
; 	 	  //encoder_state4 = 20;
; 		  //encoder_action4 = 2;
; 		  
; 		  if (ch4_mute == YES){
	lds R24,_ch4_mute
	cpi R24,1
	brne L61
X20:
	.dbline 207
	.dbline 208
; 		  	 if ((encoder_state4+shaft) == encoder_state4_hold_down){
	lds R2,_encoder_state4
	add R2,R16
	lds R3,_encoder_state4_hold_down
	cp R2,R3
	brne L62
X21:
	.dbline 208
	.dbline 209
; 			 	mute4_rotations--;
	lds R24,_mute4_rotations
	subi R24,1
	sts _mute4_rotations,R24
	.dbline 210
; 				if (mute4_rotations == 0)
	tst R24
	brne L62
X22:
	.dbline 211
; 				   encoder_action4 = 2;
	ldi R24,2
	sts _encoder_action4,R24
	.dbline 212
; 				}
	.dbline 213
; 			 }
	xjmp L62
L61:
	.dbline 214
; 		  else{
	.dbline 215
; 		  	  encoder_state4_hold_down = 17;
	ldi R24,17
	sts _encoder_state4_hold_down,R24
	.dbline 216
; 			  encoder_action4 = 2;
	ldi R24,2
	sts _encoder_action4,R24
	.dbline 217
; 			  }
L62:
	.dbline 219
; 		  
; 		  encoder_state4 = 20;
	ldi R24,20
	sts _encoder_state4,R24
	.dbline 220
; 		  break;
	xjmp L17
L67:
	.dbline 222
; 	 case 18:
; 	 	  encoder_state4 = 8;
	ldi R24,8
	sts _encoder_state4,R24
	.dbline 223
; 		  break;
	xjmp L17
L68:
	.dbline 225
; 	 case 19:
; 	 	  encoder_state4 = 16;
	ldi R24,16
	sts _encoder_state4,R24
	.dbline 226
; 		  break;
	xjmp L17
L69:
	.dbline 230
; 
; 
; 	 case 20:
; 	 	  encoder_state4 = 0;
	clr R2
	sts _encoder_state4,R2
	.dbline 231
; 		  break;
	xjmp L17
L70:
	.dbline 233
; 	 case 21:
; 	 	  encoder_state4 = 20;
	ldi R24,20
	sts _encoder_state4,R24
	.dbline 234
; 		  break;
	xjmp L17
L71:
	.dbline 236
; 	 case 22:
; 	 	  encoder_state4 = 20;
	ldi R24,20
	sts _encoder_state4,R24
	.dbline 237
; 		  break;
	xjmp L17
L72:
	.dbline 242
; 	 case 23:
; 	 	  //encoder_action4 = 2;
; 		  //encoder_state4 = 28;
; 		  
; 		  if (ch4_mute == YES){
	lds R24,_ch4_mute
	cpi R24,1
	brne L73
X23:
	.dbline 242
	.dbline 243
; 		  	 if ((encoder_state4+shaft) == encoder_state4_hold_down){
	lds R2,_encoder_state4
	add R2,R16
	lds R3,_encoder_state4_hold_down
	cp R2,R3
	brne L74
X24:
	.dbline 243
	.dbline 244
; 			 	mute4_rotations--;
	lds R24,_mute4_rotations
	subi R24,1
	sts _mute4_rotations,R24
	.dbline 245
; 				if (mute4_rotations == 0)
	tst R24
	brne L74
X25:
	.dbline 246
; 				   encoder_action4 = 2;
	ldi R24,2
	sts _encoder_action4,R24
	.dbline 247
; 				}
	.dbline 248
; 			 }
	xjmp L74
L73:
	.dbline 249
; 		  else{
	.dbline 250
; 		  	  encoder_state4_hold_down = 23;
	ldi R24,23
	sts _encoder_state4_hold_down,R24
	.dbline 251
; 			  encoder_action4 = 2;
	ldi R24,2
	sts _encoder_action4,R24
	.dbline 252
; 			  }
L74:
	.dbline 254
; 		  
; 		  encoder_state4 = 28;
	ldi R24,28
	sts _encoder_state4,R24
	.dbline 255
; 		  break;
	xjmp L17
L79:
	.dbline 262
; 
; 
; 	 case 24:
; 	 	  //encoder_action4 = 2;
; 		  //encoder_state4 = 16;
; 		  
; 		  if (ch4_mute == YES){
	lds R24,_ch4_mute
	cpi R24,1
	brne L80
X26:
	.dbline 262
	.dbline 263
; 		  	 if ((encoder_state4+shaft) == encoder_state4_hold_down){
	lds R2,_encoder_state4
	add R2,R16
	lds R3,_encoder_state4_hold_down
	cp R2,R3
	brne L81
X27:
	.dbline 263
	.dbline 264
; 			 	mute4_rotations--;
	lds R24,_mute4_rotations
	subi R24,1
	sts _mute4_rotations,R24
	.dbline 265
; 				if (mute4_rotations == 0)
	tst R24
	brne L81
X28:
	.dbline 266
; 				   encoder_action4 = 2;
	ldi R24,2
	sts _encoder_action4,R24
	.dbline 267
; 				}
	.dbline 268
; 			 }
	xjmp L81
L80:
	.dbline 269
; 		  else{
	.dbline 270
; 		  	  encoder_state4_hold_down = 24;
	ldi R24,24
	sts _encoder_state4_hold_down,R24
	.dbline 271
; 			  encoder_action4 = 2;
	ldi R24,2
	sts _encoder_action4,R24
	.dbline 272
; 			  }
L81:
	.dbline 274
; 		  
; 		  encoder_state4 = 16;
	ldi R24,16
	sts _encoder_state4,R24
	.dbline 275
; 		  break;
	xjmp L17
L86:
	.dbline 277
; 	 case 25:
; 	 	  encoder_state4 = 24;
	ldi R24,24
	sts _encoder_state4,R24
	.dbline 278
; 		  break;
	xjmp L17
L87:
	.dbline 280
; 	 case 26:
; 	 	  encoder_state4 = 24;
	ldi R24,24
	sts _encoder_state4,R24
	.dbline 281
; 		  break;
	xjmp L17
L88:
	.dbline 283
; 	 case 27:
; 	 	  encoder_state4 = 12;
	ldi R24,12
	sts _encoder_state4,R24
	.dbline 284
; 		  break;
	xjmp L17
L89:
	.dbline 288
; 
; 
; 	 case 28:
; 	 	  encoder_state4 = 28;
	ldi R24,28
	sts _encoder_state4,R24
	.dbline 289
; 		  break;
	xjmp L17
L90:
	.dbline 291
; 	 case 29:
; 	 	  encoder_state4 = 4;
	ldi R24,4
	sts _encoder_state4,R24
	.dbline 292
; 		  break;
	xjmp L17
L91:
	.dbline 297
; 	 case 30:
; 	 	  //encoder_action4 = 2;
; 		  //encoder_state4 = 24;
; 		  
; 		  if (ch4_mute == YES){
	lds R24,_ch4_mute
	cpi R24,1
	brne L92
X29:
	.dbline 297
	.dbline 298
; 		  	 if ((encoder_state4+shaft) == encoder_state4_hold_down){
	lds R2,_encoder_state4
	add R2,R16
	lds R3,_encoder_state4_hold_down
	cp R2,R3
	brne L93
X30:
	.dbline 298
	.dbline 299
; 			 	mute4_rotations--;
	lds R24,_mute4_rotations
	subi R24,1
	sts _mute4_rotations,R24
	.dbline 300
; 				if (mute4_rotations == 0)
	tst R24
	brne L93
X31:
	.dbline 301
; 				   encoder_action4 = 2;
	ldi R24,2
	sts _encoder_action4,R24
	.dbline 302
; 				}
	.dbline 303
; 			 }
	xjmp L93
L92:
	.dbline 304
; 		  else{
	.dbline 305
; 		  	  encoder_state4_hold_down = 30;
	ldi R24,30
	sts _encoder_state4_hold_down,R24
	.dbline 306
; 			  encoder_action4 = 2;
	ldi R24,2
	sts _encoder_action4,R24
	.dbline 307
; 			  }
L93:
	.dbline 309
; 		  
; 		  encoder_state4 = 24;
	ldi R24,24
	sts _encoder_state4,R24
	.dbline 310
; 		  break;
	xjmp L17
L16:
	.dbline 312
; 	 default:
; 	 	  encoder_state4 = 28;
	ldi R24,28
	sts _encoder_state4,R24
	.dbline 313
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
	.dbfile C:\Ali\Projects\MLC8\Software\atmel\v205\encoder4.c
_switch4_counter::
	.blkb 1
	.dbsym e switch4_counter _switch4_counter c
_release4::
	.blkb 1
	.dbsym e release4 _release4 c
_encoder_action4::
	.blkb 1
	.dbsym e encoder_action4 _encoder_action4 C
_shaft_encoder4::
	.blkb 1
	.dbsym e shaft_encoder4 _shaft_encoder4 c
_encoder4_data::
	.blkb 1
	.dbsym e encoder4_data _encoder4_data c
_switch4::
	.blkb 2
	.dbsym e switch4 _switch4 i
; }
