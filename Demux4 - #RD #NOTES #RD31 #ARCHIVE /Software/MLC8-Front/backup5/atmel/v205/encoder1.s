	.module encoder1.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\MLC8\Software\atmel\v205\encoder1.c
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\MLC8\Software\atmel\v205\encoder1.c
_encoder_state1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\MLC8\Software\atmel\v205\encoder1.c
	.dbsym e encoder_state1 _encoder_state1 c
_encoder_state1_hold_up::
	.blkb 1
	.area idata
	.byte 13
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\MLC8\Software\atmel\v205\encoder1.c
	.dbsym e encoder_state1_hold_up _encoder_state1_hold_up c
_encoder_state1_hold_down::
	.blkb 1
	.area idata
	.byte 30
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\MLC8\Software\atmel\v205\encoder1.c
	.dbsym e encoder_state1_hold_down _encoder_state1_hold_down c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\MLC8\Software\atmel\v205\encoder1.c
	.dbfunc e READ_ENCODER1 _READ_ENCODER1 fc
;              i -> R16
	.even
_READ_ENCODER1::
	.dbline -1
	.dbline 30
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
; unsigned int switch1;	  	  		// these hold the status of the encoder switches
; unsigned char encoder1_data;	// these hold the status of all encoder I/O
; unsigned char shaft_encoder1;  // these hold the status of the encoder shaft
; signed char encoder_action1; // these hold the appropriate action as a result of the shaft encoder
; unsigned char encoder_state1 = 0; // these hold the state machine status of the shaft encoder
; unsigned char release1, switch1_counter;
; unsigned char encoder_state1_hold_up = 13, encoder_state1_hold_down = 30;
; extern unsigned char ch1_mute;
; extern unsigned char mute1_rotations;
; 
; #define NO							0
; #define YES							1
; 
; /*****************************************************************/
; 
; unsigned char READ_ENCODER1(void)
; {
	.dbline 35
; 	 unsigned char i;
; 	 
; 	 /* Read Portc pins */
; 
; 	 i = PINA;
	in R16,0x19
	.dbline 37
; 	 
; 	 return i;
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbsym r i 16 c
	.dbend
	.dbfunc e DEBOUNCE_ENCODER1 _DEBOUNCE_ENCODER1 fV
	.even
_DEBOUNCE_ENCODER1::
	.dbline -1
	.dbline 41
; }	 
; /**************************************************************/
; void DEBOUNCE_ENCODER1(void)
; {
	.dbline 42
;  if (release1 == 1){
	lds R24,_release1
	cpi R24,1
	brne L3
X0:
	.dbline 42
	.dbline 43
;  	if (switch1_counter < SWITCH1_DEBOUNCE)
	lds R24,_switch1_counter
	cpi R24,255
	brsh L5
X1:
	.dbline 44
; 	   ++switch1_counter;
	subi R24,255    ; addi 1
	sts _switch1_counter,R24
	xjmp L6
L5:
	.dbline 45
; 	else{
	.dbline 46
; 		switch1_counter = 0;
	clr R2
	sts _switch1_counter,R2
	.dbline 47
; 		release1 = 0;
	sts _release1,R2
	.dbline 48
; 		switch1 = 0;
	clr R3
	sts _switch1+1,R3
	sts _switch1,R2
	.dbline 49
; 		}
L6:
	.dbline 50
; 	}
L3:
	.dbline -2
L2:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e READ_SHAFT_ENCODER1 _READ_SHAFT_ENCODER1 fc
;              i -> R16
	.even
_READ_SHAFT_ENCODER1::
	.dbline -1
	.dbline 54
; }
; /****************************************************************/
; unsigned char READ_SHAFT_ENCODER1(void)
; {
	.dbline 59
; 	 unsigned char i;
; 	 
; 	 /* Read Portf pins */
; 
; 	 i = PINF;
	in R16,0x0
	.dbline 61
; 	 
; 	 return i;
	.dbline -2
L7:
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
	.dbline 65
; }	
; /**************************************************************/
; void TRANSLATE_SHAFT_ENCODER1(unsigned char encoder1)
; {
	.dbline 66
; 	 switch (encoder1 & 0x03){
	mov R20,R16
	clr R21
	andi R20,3
	andi R21,0
	cpi R20,0
	cpc R20,R21
	breq L12
X2:
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	breq L14
X3:
	cpi R20,2
	ldi R30,0
	cpc R21,R30
	breq L13
X4:
	xjmp L9
L12:
	.dbline 68
; 	 	case 0:
; 	 		 shaft_encoder1 = 0;	   // encoder1 switch is pressed
	clr R2
	sts _shaft_encoder1,R2
	.dbline 69
; 			 break;
	xjmp L10
L13:
	.dbline 71
; 	 	case 2:
; 	 		 shaft_encoder1 = 1;
	ldi R24,1
	sts _shaft_encoder1,R24
	.dbline 72
; 			 break;
	xjmp L10
L14:
	.dbline 74
; 	 	case 1:
; 	 		 shaft_encoder1 = 2;
	ldi R24,2
	sts _shaft_encoder1,R24
	.dbline 75
; 			 break;
	xjmp L10
L9:
	.dbline 77
; 	 	default:
; 	 		 shaft_encoder1 = 3;
	ldi R24,3
	sts _shaft_encoder1,R24
	.dbline 78
; 		}	
L10:
	.dbline -2
L8:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r encoder1 16 c
	.dbend
	.dbfunc e PROCESS_SHAFT_ENCODER1 _PROCESS_SHAFT_ENCODER1 fV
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
_PROCESS_SHAFT_ENCODER1::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 82
; }
; /***************************************************************/
; void PROCESS_SHAFT_ENCODER1(unsigned char shaft)
; {
	.dbline 85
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
	.dbfile C:\Ali\Projects\MLC8\Software\atmel\v205\encoder1.c
	.dbline 85
L19:
	.dbline 87
; 	 case 0:
; 	 	  encoder_state1 = 0;
	clr R2
	sts _encoder_state1,R2
	.dbline 88
; 		  break;
	xjmp L17
L20:
	.dbline 90
; 	 case 1:
; 	 	  encoder_state1 = 20;
	ldi R24,20
	sts _encoder_state1,R24
	.dbline 91
; 		  break;
	xjmp L17
L21:
	.dbline 96
; 	 case 2: 
; 	 	  //encoder_state1 = 8;
; 		  //encoder_action1 = 1;
; 		  
; 		  if (ch1_mute == YES){
	lds R24,_ch1_mute
	cpi R24,1
	brne L22
X8:
	.dbline 96
	.dbline 97
; 		  	 if ((encoder_state1+shaft) == encoder_state1_hold_up){
	lds R2,_encoder_state1
	add R2,R16
	lds R3,_encoder_state1_hold_up
	cp R2,R3
	brne L23
X9:
	.dbline 97
	.dbline 98
; 			 	mute1_rotations--;
	lds R24,_mute1_rotations
	subi R24,1
	sts _mute1_rotations,R24
	.dbline 99
; 				if (mute1_rotations == 0)
	tst R24
	brne L23
X10:
	.dbline 100
; 				   encoder_action1 = 1;
	ldi R24,1
	sts _encoder_action1,R24
	.dbline 101
; 				}
	.dbline 102
; 			 }
	xjmp L23
L22:
	.dbline 103
; 		  else{
	.dbline 104
; 		  	  encoder_state1_hold_up = 2;
	ldi R24,2
	sts _encoder_state1_hold_up,R24
	.dbline 105
; 			  encoder_action1 = 1;
	ldi R24,1
	sts _encoder_action1,R24
	.dbline 106
; 			  }
L23:
	.dbline 108
; 		  
; 		  encoder_state1 = 8;
	ldi R24,8
	sts _encoder_state1,R24
	.dbline 109
; 		  break;
	xjmp L17
L28:
	.dbline 111
; 	 case 3:
; 	 	  encoder_state1 = 0;
	clr R2
	sts _encoder_state1,R2
	.dbline 112
; 		  break;
	xjmp L17
L29:
	.dbline 118
; 
; 
; 	 case 4:
; 	 	  //encoder_state1 = 0;
; 		  //encoder_action1 = 1;
; 		  if (ch1_mute == YES){
	lds R24,_ch1_mute
	cpi R24,1
	brne L30
X11:
	.dbline 118
	.dbline 119
; 		  	 if ((encoder_state1+shaft) == encoder_state1_hold_up){
	lds R2,_encoder_state1
	add R2,R16
	lds R3,_encoder_state1_hold_up
	cp R2,R3
	brne L31
X12:
	.dbline 119
	.dbline 120
; 			 	mute1_rotations--;
	lds R24,_mute1_rotations
	subi R24,1
	sts _mute1_rotations,R24
	.dbline 121
; 				if (mute1_rotations == 0)
	tst R24
	brne L31
X13:
	.dbline 122
; 				   encoder_action1 = 1;
	ldi R24,1
	sts _encoder_action1,R24
	.dbline 123
; 				}
	.dbline 124
; 			 }
	xjmp L31
L30:
	.dbline 125
; 		  else{
	.dbline 126
; 		  	  encoder_state1_hold_up = 4;
	ldi R24,4
	sts _encoder_state1_hold_up,R24
	.dbline 127
; 			  encoder_action1 = 1;
	ldi R24,1
	sts _encoder_action1,R24
	.dbline 128
; 			  }
L31:
	.dbline 130
; 		  
; 		  encoder_state1 = 0;
	clr R2
	sts _encoder_state1,R2
	.dbline 131
; 		  break;
	xjmp L17
L36:
	.dbline 133
; 	 case 5:
; 	 	  encoder_state1 = 4;
	ldi R24,4
	sts _encoder_state1,R24
	.dbline 134
; 		  break;
	xjmp L17
L37:
	.dbline 136
; 	 case 6:
; 	 	  encoder_state1 = 4;
	ldi R24,4
	sts _encoder_state1,R24
	.dbline 137
; 		  break;
	xjmp L17
L38:
	.dbline 139
; 	 case 7:
; 	 	  encoder_state1 = 28;
	ldi R24,28
	sts _encoder_state1,R24
	.dbline 140
; 		  break;
	xjmp L17
L39:
	.dbline 144
; 
; 
; 	 case 8:
; 	 	  encoder_state1 = 16;
	ldi R24,16
	sts _encoder_state1,R24
	.dbline 145
; 		  break;
	xjmp L17
L40:
	.dbline 147
; 	 case 9:
; 	 	  encoder_state1 = 8;
	ldi R24,8
	sts _encoder_state1,R24
	.dbline 148
; 		  break;
	xjmp L17
L41:
	.dbline 150
; 	 case 10:
; 	 	  encoder_state1 = 8;
	ldi R24,8
	sts _encoder_state1,R24
	.dbline 151
; 		  break;
	xjmp L17
L42:
	.dbline 156
; 	 case 11:
; 	 	  //encoder_state1 = 12;
; 		  //encoder_action1 = 1;
; 		  
; 		  if (ch1_mute == YES){
	lds R24,_ch1_mute
	cpi R24,1
	brne L43
X14:
	.dbline 156
	.dbline 157
; 		  	 if ((encoder_state1+shaft) == encoder_state1_hold_up){
	lds R2,_encoder_state1
	add R2,R16
	lds R3,_encoder_state1_hold_up
	cp R2,R3
	brne L44
X15:
	.dbline 157
	.dbline 158
; 			 	mute1_rotations--;
	lds R24,_mute1_rotations
	subi R24,1
	sts _mute1_rotations,R24
	.dbline 159
; 				if (mute1_rotations == 0)
	tst R24
	brne L44
X16:
	.dbline 160
; 				   encoder_action1 = 1;
	ldi R24,1
	sts _encoder_action1,R24
	.dbline 161
; 				}
	.dbline 162
; 			 }
	xjmp L44
L43:
	.dbline 163
; 		  else{
	.dbline 164
; 		  	  encoder_state1_hold_up = 11;
	ldi R24,11
	sts _encoder_state1_hold_up,R24
	.dbline 165
; 			  encoder_action1 = 1;
	ldi R24,1
	sts _encoder_action1,R24
	.dbline 166
; 			  }
L44:
	.dbline 168
; 		  
; 		  encoder_state1 = 12;
	ldi R24,12
	sts _encoder_state1,R24
	.dbline 169
; 		  break;
	xjmp L17
L49:
	.dbline 173
; 
; 
; 	 case 12:
; 	 	  encoder_state1 = 12;
	ldi R24,12
	sts _encoder_state1,R24
	.dbline 174
; 		  break;
	xjmp L17
L50:
	.dbline 179
; 	 case 13:
; 	 	  //encoder_state1 = 4;
; 		  //encoder_action1 = 1;
; 		 
; 		  if (ch1_mute == YES){
	lds R24,_ch1_mute
	cpi R24,1
	brne L51
X17:
	.dbline 179
	.dbline 180
; 		  	 if ((encoder_state1+shaft) == encoder_state1_hold_up){
	lds R2,_encoder_state1
	add R2,R16
	lds R3,_encoder_state1_hold_up
	cp R2,R3
	brne L52
X18:
	.dbline 180
	.dbline 181
; 			 	mute1_rotations--;
	lds R24,_mute1_rotations
	subi R24,1
	sts _mute1_rotations,R24
	.dbline 182
; 				if (mute1_rotations == 0)
	tst R24
	brne L52
X19:
	.dbline 183
; 				   encoder_action1 = 1;
	ldi R24,1
	sts _encoder_action1,R24
	.dbline 184
; 				}
	.dbline 185
; 			 }
	xjmp L52
L51:
	.dbline 186
; 		  else{
	.dbline 187
; 		  	  encoder_state1_hold_up = 13;
	ldi R24,13
	sts _encoder_state1_hold_up,R24
	.dbline 188
; 			  encoder_action1 = 1;
	ldi R24,1
	sts _encoder_action1,R24
	.dbline 189
; 			  }
L52:
	.dbline 191
; 		  
; 		  encoder_state1 = 4;
	ldi R24,4
	sts _encoder_state1,R24
	.dbline 192
; 		  break;
	xjmp L17
L57:
	.dbline 194
; 	 case 14:
; 	 	  encoder_state1 = 24;
	ldi R24,24
	sts _encoder_state1,R24
	.dbline 195
; 		  break;
	xjmp L17
L58:
	.dbline 197
; 	 case 15:
; 	 	  encoder_state1 = 12;
	ldi R24,12
	sts _encoder_state1,R24
	.dbline 198
; 		  break;
	xjmp L17
L59:
	.dbline 202
; 
; 
; 	 case 16:
; 	 	  encoder_state1 = 16;
	ldi R24,16
	sts _encoder_state1,R24
	.dbline 203
; 		  break;
	xjmp L17
L60:
	.dbline 208
; 	 case 17:
; 	 	  //encoder_state1 = 20;
; 		  //encoder_action1 = 2;
; 		  
; 		  if (ch1_mute == YES){
	lds R24,_ch1_mute
	cpi R24,1
	brne L61
X20:
	.dbline 208
	.dbline 209
; 		  	 if ((encoder_state1+shaft) == encoder_state1_hold_down){
	lds R2,_encoder_state1
	add R2,R16
	lds R3,_encoder_state1_hold_down
	cp R2,R3
	brne L62
X21:
	.dbline 209
	.dbline 210
; 			 	mute1_rotations--;
	lds R24,_mute1_rotations
	subi R24,1
	sts _mute1_rotations,R24
	.dbline 211
; 				if (mute1_rotations == 0)
	tst R24
	brne L62
X22:
	.dbline 212
; 				   encoder_action1 = 2;
	ldi R24,2
	sts _encoder_action1,R24
	.dbline 213
; 				}
	.dbline 214
; 			 }
	xjmp L62
L61:
	.dbline 215
; 		  else{
	.dbline 216
; 		  	  encoder_state1_hold_down = 17;
	ldi R24,17
	sts _encoder_state1_hold_down,R24
	.dbline 217
; 			  encoder_action1 = 2;
	ldi R24,2
	sts _encoder_action1,R24
	.dbline 218
; 			  }
L62:
	.dbline 220
; 		  
; 		  encoder_state1 = 20;
	ldi R24,20
	sts _encoder_state1,R24
	.dbline 221
; 		  break;
	xjmp L17
L67:
	.dbline 223
; 	 case 18:
; 	 	  encoder_state1 = 8;
	ldi R24,8
	sts _encoder_state1,R24
	.dbline 224
; 		  break;
	xjmp L17
L68:
	.dbline 226
; 	 case 19:
; 	 	  encoder_state1 = 16;
	ldi R24,16
	sts _encoder_state1,R24
	.dbline 227
; 		  break;
	xjmp L17
L69:
	.dbline 231
; 
; 
; 	 case 20:
; 	 	  encoder_state1 = 0;
	clr R2
	sts _encoder_state1,R2
	.dbline 232
; 		  break;
	xjmp L17
L70:
	.dbline 234
; 	 case 21:
; 	 	  encoder_state1 = 20;
	ldi R24,20
	sts _encoder_state1,R24
	.dbline 235
; 		  break;
	xjmp L17
L71:
	.dbline 237
; 	 case 22:
; 	 	  encoder_state1 = 20;
	ldi R24,20
	sts _encoder_state1,R24
	.dbline 238
; 		  break;
	xjmp L17
L72:
	.dbline 243
; 	 case 23:
; 	 	  //encoder_state1 = 28;
; 		  //encoder_action1 = 2;
; 		  
; 		  if (ch1_mute == YES){
	lds R24,_ch1_mute
	cpi R24,1
	brne L73
X23:
	.dbline 243
	.dbline 244
; 		  	 if ((encoder_state1+shaft) == encoder_state1_hold_down){
	lds R2,_encoder_state1
	add R2,R16
	lds R3,_encoder_state1_hold_down
	cp R2,R3
	brne L74
X24:
	.dbline 244
	.dbline 245
; 			 	mute1_rotations--;
	lds R24,_mute1_rotations
	subi R24,1
	sts _mute1_rotations,R24
	.dbline 246
; 				if (mute1_rotations == 0)
	tst R24
	brne L74
X25:
	.dbline 247
; 				   encoder_action1 = 2;
	ldi R24,2
	sts _encoder_action1,R24
	.dbline 248
; 				}
	.dbline 249
; 			 }
	xjmp L74
L73:
	.dbline 250
; 		  else{
	.dbline 251
; 		  	  encoder_state1_hold_down = 23;
	ldi R24,23
	sts _encoder_state1_hold_down,R24
	.dbline 252
; 			  encoder_action1 = 2;
	ldi R24,2
	sts _encoder_action1,R24
	.dbline 253
; 			  }
L74:
	.dbline 255
; 		  
; 		  encoder_state1 = 28;
	ldi R24,28
	sts _encoder_state1,R24
	.dbline 256
; 		  break;
	xjmp L17
L79:
	.dbline 263
; 
; 
; 	 case 24:
; 	 	  //encoder_state1 = 16;
; 		  //encoder_action1 = 2;
; 		  
; 		  if (ch1_mute == YES){
	lds R24,_ch1_mute
	cpi R24,1
	brne L80
X26:
	.dbline 263
	.dbline 264
; 		  	 if ((encoder_state1+shaft) == encoder_state1_hold_down){
	lds R2,_encoder_state1
	add R2,R16
	lds R3,_encoder_state1_hold_down
	cp R2,R3
	brne L81
X27:
	.dbline 264
	.dbline 265
; 			 	mute1_rotations--;
	lds R24,_mute1_rotations
	subi R24,1
	sts _mute1_rotations,R24
	.dbline 266
; 				if (mute1_rotations == 0)
	tst R24
	brne L81
X28:
	.dbline 267
; 				   encoder_action1 = 2;
	ldi R24,2
	sts _encoder_action1,R24
	.dbline 268
; 				}
	.dbline 269
; 			 }
	xjmp L81
L80:
	.dbline 270
; 		  else{
	.dbline 271
; 		  	  encoder_state1_hold_down = 24;
	ldi R24,24
	sts _encoder_state1_hold_down,R24
	.dbline 272
; 			  encoder_action1 = 2;
	ldi R24,2
	sts _encoder_action1,R24
	.dbline 273
; 			  }
L81:
	.dbline 275
; 		  
; 		  encoder_state1 = 16;
	ldi R24,16
	sts _encoder_state1,R24
	.dbline 276
; 		  break;
	xjmp L17
L86:
	.dbline 278
; 	 case 25:
; 	 	  encoder_state1 = 24;
	ldi R24,24
	sts _encoder_state1,R24
	.dbline 279
; 		  break;
	xjmp L17
L87:
	.dbline 281
; 	 case 26:
; 	 	  encoder_state1 = 24;
	ldi R24,24
	sts _encoder_state1,R24
	.dbline 282
; 		  break;
	xjmp L17
L88:
	.dbline 284
; 	 case 27:
; 	 	  encoder_state1 = 12;
	ldi R24,12
	sts _encoder_state1,R24
	.dbline 285
; 		  break;
	xjmp L17
L89:
	.dbline 289
; 
; 
; 	 case 28:
; 	 	  encoder_state1 = 28;
	ldi R24,28
	sts _encoder_state1,R24
	.dbline 290
; 		  break;
	xjmp L17
L90:
	.dbline 292
; 	 case 29:
; 	 	  encoder_state1 = 4;
	ldi R24,4
	sts _encoder_state1,R24
	.dbline 293
; 		  break;
	xjmp L17
L91:
	.dbline 298
; 	 case 30:
; 	 	  //encoder_state1 = 24;
; 		  //encoder_action1 = 2;
; 		  
; 		  if (ch1_mute == YES){
	lds R24,_ch1_mute
	cpi R24,1
	brne L92
X29:
	.dbline 298
	.dbline 299
; 		  	 if ((encoder_state1+shaft) == encoder_state1_hold_down){
	lds R2,_encoder_state1
	add R2,R16
	lds R3,_encoder_state1_hold_down
	cp R2,R3
	brne L93
X30:
	.dbline 299
	.dbline 300
; 			 	mute1_rotations--;
	lds R24,_mute1_rotations
	subi R24,1
	sts _mute1_rotations,R24
	.dbline 301
; 				if (mute1_rotations == 0)
	tst R24
	brne L93
X31:
	.dbline 302
; 				   encoder_action1 = 2;
	ldi R24,2
	sts _encoder_action1,R24
	.dbline 303
; 				}
	.dbline 304
; 			 }
	xjmp L93
L92:
	.dbline 305
; 		  else{
	.dbline 306
; 		  	  encoder_state1_hold_down = 30;
	ldi R24,30
	sts _encoder_state1_hold_down,R24
	.dbline 307
; 			  encoder_action1 = 2;
	ldi R24,2
	sts _encoder_action1,R24
	.dbline 308
; 			  }
L93:
	.dbline 310
; 		  
; 		  encoder_state1 = 24;
	ldi R24,24
	sts _encoder_state1,R24
	.dbline 311
; 		  break;
	xjmp L17
L16:
	.dbline 313
; 	 default:
; 	 	  encoder_state1 = 28;
	ldi R24,28
	sts _encoder_state1,R24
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
	.dbfile C:\Ali\Projects\MLC8\Software\atmel\v205\encoder1.c
_switch1_counter::
	.blkb 1
	.dbsym e switch1_counter _switch1_counter c
_release1::
	.blkb 1
	.dbsym e release1 _release1 c
_encoder_action1::
	.blkb 1
	.dbsym e encoder_action1 _encoder_action1 C
_shaft_encoder1::
	.blkb 1
	.dbsym e shaft_encoder1 _shaft_encoder1 c
_encoder1_data::
	.blkb 1
	.dbsym e encoder1_data _encoder1_data c
_switch1::
	.blkb 2
	.dbsym e switch1 _switch1 i
; }
