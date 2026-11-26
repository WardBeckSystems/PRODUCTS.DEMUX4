	.module control.c
	.area text(rom, con, rel)
	.dbfile H:\AMS8\AMS82\Software\Atmel\Ams8e-5\v200w\mode5\control.c
	.dbfunc e RETURN_FROM_INPUT_SCREEN _RETURN_FROM_INPUT_SCREEN fV
	.even
_RETURN_FROM_INPUT_SCREEN::
	.dbline -1
	.dbline 65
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
; 
; #define NO							0
; #define YES							1
; 
; #define SET1_ANALOG					0
; #define SET1_AES75					1
; #define SET1_AES110					2
; #define SET1_SDI12					3
; #define SET1_SDI34					4
; #define SET2_ANALOG					5
; #define SET2_AES75					6
; #define SET2_AES110					7
; #define SET2_SDI12					8
; #define SET2_SDI34					9
; #define SET3_ANALOG					10
; #define SET3_AES75					11
; #define SET3_AES110					12
; #define SET3_SDI12					13
; #define SET3_SDI34					14
; 
; #define SOURCE_SCREEN				1
; 
; #define MODE1				 1
; #define MODE2				 2
; #define MODE3				 3
; #define MODE4				 4
; #define MODE5				 5
; 
; #define SET1						1
; #define SET2						2
; #define SET3						3
; #define SET4						4
; 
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
; extern unsigned char prologic;
; 
; void RETURN_FROM_INPUT_SCREEN(void);
; void PROCESS_SOURCE_INCREMENT(void);
; void PROCESS_SOURCE_DECREMENT(void);
; extern void MODE5_SOURCE_INCREMENT(void);
; extern void MODE5_SOURCE_DECREMENT(void);
; 
; /*************************************************************/
; void RETURN_FROM_INPUT_SCREEN(void)
; {  // ANALOG - AES75 - AES110 - SDI1/2 - SDI3/4 - ASSIGNS - ANALOG
	.dbline 66
	lds R16,_source
	clr R17
	cpi R16,1
	ldi R30,0
	cpc R17,R30
	brne X1
	xjmp L18
X1:
	cpi R16,2
	ldi R30,0
	cpc R17,R30
	brne X2
	xjmp L31
X2:
	cpi R16,3
	ldi R30,0
	cpc R17,R30
	breq L5
	cpi R16,4
	ldi R30,0
	cpc R17,R30
	brne X3
	xjmp L44
X3:
	cpi R16,5
	ldi R30,0
	cpc R17,R30
	brne X4
	xjmp L57
X4:
	xjmp L2
X0:
	.dbline 66
;  switch(source){
L5:
	.dbline 68
;  	case ANALOG:
; 		 if (analog_enabled == NO){
	lds R2,_analog_enabled
	tst R2
	breq X5
	xjmp L3
X5:
	.dbline 68
	.dbline 69
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 70
; 			screen_display = SOURCE_SCREEN;
	sts _screen_display,R24
	.dbline 71
; 			screen = SOURCE_SCREEN;
	sts _screen,R24
	.dbline 72
; 		 	if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L8
	.dbline 72
	.dbline 73
; 		 	   source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 74
; 			   }
	xjmp L3
L8:
	.dbline 75
; 		    else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L10
	.dbline 75
	.dbline 76
; 		 		 source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 77
; 				 }
	xjmp L3
L10:
	.dbline 78
; 		    else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L12
	lds R24,_audio_source_max
	cpi R24,5
	brne L12
	.dbline 78
	.dbline 79
; 		 	     source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 80
; 			  	 }
	xjmp L3
L12:
	.dbline 81
; 		    else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L14
	lds R24,_audio_source_max
	cpi R24,5
	brne L14
	.dbline 81
	.dbline 82
; 		 	  	 source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 83
; 			  	 }
	xjmp L3
L14:
	.dbline 84
; 		    else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	breq X6
	xjmp L3
X6:
	.dbline 84
	.dbline 85
; 		 	  	 source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 86
; 			  	 }
	.dbline 87
; 			}
	.dbline 88
; 		 break;
	xjmp L3
L18:
	.dbline 91
; 
; 	case AES75:
; 		 if (aes75_enabled == NO){
	lds R2,_aes75_enabled
	tst R2
	breq X7
	xjmp L3
X7:
	.dbline 91
	.dbline 92
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 93
; 			screen_display = SOURCE_SCREEN;
	sts _screen_display,R24
	.dbline 94
; 			screen = SOURCE_SCREEN;
	sts _screen,R24
	.dbline 95
; 		 	if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L21
	.dbline 95
	.dbline 96
; 		 	   source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 97
; 			   }
	xjmp L3
L21:
	.dbline 98
; 		    else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L23
	lds R24,_audio_source_max
	cpi R24,5
	brne L23
	.dbline 98
	.dbline 99
; 		 	  	 source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 100
; 			  	 }
	xjmp L3
L23:
	.dbline 101
; 		    else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L25
	lds R24,_audio_source_max
	cpi R24,5
	brne L25
	.dbline 101
	.dbline 102
; 		 	  	 source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 103
; 			  	 }
	xjmp L3
L25:
	.dbline 104
; 		    else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L27
	.dbline 104
	.dbline 105
; 		 	  	 source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 106
; 			  	 }
	xjmp L3
L27:
	.dbline 107
; 		    else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	breq X8
	xjmp L3
X8:
	lds R24,_analog_available
	cpi R24,1
	breq X9
	xjmp L3
X9:
	.dbline 107
	.dbline 108
; 		 	  	 source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 109
; 			  	 }
	.dbline 110
; 		    }
	.dbline 111
; 		 break;
	xjmp L3
L31:
	.dbline 114
; 	
; 	case AES110:
; 		 if (aes110_enabled == NO){
	lds R2,_aes110_enabled
	tst R2
	breq X10
	xjmp L3
X10:
	.dbline 114
	.dbline 115
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 116
; 			screen_display = SOURCE_SCREEN;
	sts _screen_display,R24
	.dbline 117
; 			screen = SOURCE_SCREEN;
	sts _screen,R24
	.dbline 118
; 		 	if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L34
	lds R24,_audio_source_max
	cpi R24,5
	brne L34
	.dbline 118
	.dbline 119
; 		 	   source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 120
; 			   }
	xjmp L3
L34:
	.dbline 121
; 		    else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L36
	lds R24,_audio_source_max
	cpi R24,5
	brne L36
	.dbline 121
	.dbline 122
; 		 	  	 source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 123
; 			  	 }
	xjmp L3
L36:
	.dbline 124
; 		    else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L38
	.dbline 124
	.dbline 125
; 		 	  	 source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 126
; 			  	 }
	xjmp L3
L38:
	.dbline 127
; 		    else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L40
	lds R24,_analog_available
	cpi R24,1
	brne L40
	.dbline 127
	.dbline 128
; 		 	  	 source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 129
; 			  	 }
	xjmp L3
L40:
	.dbline 130
; 		    else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	breq X11
	xjmp L3
X11:
	.dbline 130
	.dbline 131
; 		 	 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 132
; 			 	 }
	.dbline 133
; 		 	}
	.dbline 134
; 		 break;
	xjmp L3
L44:
	.dbline 137
; 
; 	case SDI12:
; 		 if (sdi12_enabled == NO){
	lds R2,_sdi12_enabled
	tst R2
	breq X12
	xjmp L3
X12:
	.dbline 137
	.dbline 138
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 139
; 			screen_display = SOURCE_SCREEN;
	sts _screen_display,R24
	.dbline 140
; 			screen = SOURCE_SCREEN;
	sts _screen,R24
	.dbline 141
; 		 	if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L47
	lds R24,_audio_source_max
	cpi R24,5
	brne L47
	.dbline 141
	.dbline 142
; 		 	   source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 143
; 			   }
	xjmp L3
L47:
	.dbline 144
; 		    else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L49
	.dbline 144
	.dbline 145
; 		 	  	 source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 146
; 			  	 }
	xjmp L3
L49:
	.dbline 147
; 		    else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L51
	lds R24,_analog_available
	cpi R24,1
	brne L51
	.dbline 147
	.dbline 148
; 		 	  	 source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 149
; 			  	 }
	xjmp L3
L51:
	.dbline 150
; 		    else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L53
	.dbline 150
	.dbline 151
; 		 	 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 152
; 			 	 }
	xjmp L3
L53:
	.dbline 153
; 		    else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	breq X13
	xjmp L3
X13:
	.dbline 153
	.dbline 154
; 		 		 source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 155
; 				 }
	.dbline 156
; 		    }
	.dbline 157
; 		 break;
	xjmp L3
L57:
	.dbline 160
; 
; 	case SDI34:
; 		 if (sdi34_enabled == NO){
	lds R2,_sdi34_enabled
	tst R2
	brne L3
	.dbline 160
	.dbline 161
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 162
; 			screen_display = SOURCE_SCREEN;
	sts _screen_display,R24
	.dbline 163
; 			screen = SOURCE_SCREEN;
	sts _screen,R24
	.dbline 164
; 		 	if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L60
	.dbline 164
	.dbline 165
; 		 	   source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 166
; 			   }
	xjmp L3
L60:
	.dbline 167
; 		 	else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L62
	lds R24,_analog_available
	cpi R24,1
	brne L62
	.dbline 167
	.dbline 168
; 		 	  	 source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 169
; 			  	 }
	xjmp L3
L62:
	.dbline 170
; 		    else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L64
	.dbline 170
	.dbline 171
; 		 	 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 172
; 			 	 }
	xjmp L3
L64:
	.dbline 173
; 		    else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L66
	.dbline 173
	.dbline 174
; 		 		 source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 175
; 				 }
	xjmp L3
L66:
	.dbline 176
; 		    else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L3
	lds R24,_audio_source_max
	cpi R24,5
	brne L3
	.dbline 176
	.dbline 177
; 		 	  	 source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 178
; 			  	 }
	.dbline 179
; 		 	}
	.dbline 180
; 		 break;
	xjmp L3
L2:
	.dbline 183
	nop
	.dbline 184
L3:
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e PROCESS_SOURCE_INCREMENT _PROCESS_SOURCE_INCREMENT fV
	.even
_PROCESS_SOURCE_INCREMENT::
	xcall push_gset1
	.dbline -1
	.dbline 189
; 
; 	default:
; 			NOP();
; 			}
; }
; 
; /***************************************************************/
; void PROCESS_SOURCE_INCREMENT(void)
; {  // ANALOG - AES75 - AES110 - SDI1/2 - SDI3/4 - ASSIGNS - ANALOG
	.dbline 190
;  if (mode != MODE5){
	lds R24,_mode
	cpi R24,5
	brne X16
	xjmp L71
X16:
	.dbline 190
	.dbline 191
	lds R20,_source
	clr R21
	cpi R20,0
	cpc R20,R21
	brne X17
	xjmp L131
X17:
X14:
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	brne X18
	xjmp L87
X18:
	cpi R20,2
	ldi R30,0
	cpc R21,R30
	brne X19
	xjmp L98
X19:
	cpi R20,3
	ldi R30,0
	cpc R21,R30
	breq L76
	cpi R20,4
	ldi R30,0
	cpc R21,R30
	brne X20
	xjmp L109
X20:
	cpi R20,5
	ldi R30,0
	cpc R21,R30
	brne X21
	xjmp L120
X21:
	xjmp L73
X15:
	.dbline 191
;  	switch(source){
L76:
	.dbline 193
;  	 case ANALOG:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L77
	.dbline 193
	.dbline 194
; 		 	source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 195
; 			}
	xjmp L72
L77:
	.dbline 196
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L79
	.dbline 196
	.dbline 197
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 198
; 			}
	xjmp L72
L79:
	.dbline 199
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L81
	lds R24,_audio_source_max
	cpi R24,5
	brne L81
	.dbline 199
	.dbline 200
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 201
; 			  }
	xjmp L72
L81:
	.dbline 202
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L83
	lds R24,_audio_source_max
	cpi R24,5
	brne L83
	.dbline 202
	.dbline 203
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 204
; 			  }
	xjmp L72
L83:
	.dbline 205
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L85
	.dbline 205
	.dbline 206
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 207
; 			  }
	xjmp L72
L85:
	.dbline 209
; 		 else
; 		 	 source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 210
; 		 break;
	xjmp L72
L87:
	.dbline 213
; 
; 	 case AES75:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L88
	.dbline 213
	.dbline 214
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 215
; 			}
	xjmp L72
L88:
	.dbline 216
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L90
	lds R24,_audio_source_max
	cpi R24,5
	brne L90
	.dbline 216
	.dbline 217
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 218
; 			  }
	xjmp L72
L90:
	.dbline 219
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L92
	lds R24,_audio_source_max
	cpi R24,5
	brne L92
	.dbline 219
	.dbline 220
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 221
; 			  }
	xjmp L72
L92:
	.dbline 222
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L94
	.dbline 222
	.dbline 223
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 224
; 			  }
	xjmp L72
L94:
	.dbline 225
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L96
	lds R24,_analog_available
	cpi R24,1
	brne L96
	.dbline 225
	.dbline 226
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 227
; 			  }
	xjmp L72
L96:
	.dbline 229
; 		 else
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 230
; 		 break;
	xjmp L72
L98:
	.dbline 233
; 	
; 	 case AES110:
; 		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L99
	lds R24,_audio_source_max
	cpi R24,5
	brne L99
	.dbline 233
	.dbline 234
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 235
; 			  }
	xjmp L72
L99:
	.dbline 236
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L101
	lds R24,_audio_source_max
	cpi R24,5
	brne L101
	.dbline 236
	.dbline 237
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 238
; 			  }
	xjmp L72
L101:
	.dbline 239
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L103
	.dbline 239
	.dbline 240
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 241
; 			  }
	xjmp L72
L103:
	.dbline 242
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L105
	lds R24,_analog_available
	cpi R24,1
	brne L105
	.dbline 242
	.dbline 243
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 244
; 			  }
	xjmp L72
L105:
	.dbline 245
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L107
	.dbline 245
	.dbline 246
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 247
; 			 }
	xjmp L72
L107:
	.dbline 249
; 		 else
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 250
; 		 break;
	xjmp L72
L109:
	.dbline 253
; 
; 	 case SDI12:
; 		 if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L110
	lds R24,_audio_source_max
	cpi R24,5
	brne L110
	.dbline 253
	.dbline 254
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 255
; 			  }
	xjmp L72
L110:
	.dbline 256
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L112
	.dbline 256
	.dbline 257
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 258
; 			  }
	xjmp L72
L112:
	.dbline 259
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L114
	lds R24,_analog_available
	cpi R24,1
	brne L114
	.dbline 259
	.dbline 260
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 261
; 			  }
	xjmp L72
L114:
	.dbline 262
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L116
	.dbline 262
	.dbline 263
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 264
; 			 }
	xjmp L72
L116:
	.dbline 265
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L118
	.dbline 265
	.dbline 266
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 267
; 			}
	xjmp L72
L118:
	.dbline 269
; 		 else
; 		 	source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 270
; 		 break;
	xjmp L72
L120:
	.dbline 273
; 
; 	 case SDI34:
; 		 if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L121
	.dbline 273
	.dbline 274
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 275
; 			  }
	xjmp L72
L121:
	.dbline 276
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L123
	lds R24,_analog_available
	cpi R24,1
	brne L123
	.dbline 276
	.dbline 277
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 278
; 			  }
	xjmp L72
L123:
	.dbline 279
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L125
	.dbline 279
	.dbline 280
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 281
; 			 }
	xjmp L72
L125:
	.dbline 282
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L127
	.dbline 282
	.dbline 283
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 284
; 			}
	xjmp L72
L127:
	.dbline 285
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L129
	lds R24,_audio_source_max
	cpi R24,5
	brne L129
	.dbline 285
	.dbline 286
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 287
; 			  }
	xjmp L72
L129:
	.dbline 289
; 		 else
; 		 	source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 290
; 		 break;
	xjmp L72
L131:
	.dbline 293
; 
; 	 case ASSIGNS:
; 		 if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L132
	lds R24,_analog_available
	cpi R24,1
	brne L132
	.dbline 293
	.dbline 294
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 295
; 			  }
	xjmp L72
L132:
	.dbline 296
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L134
	.dbline 296
	.dbline 297
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 298
; 			 }
	xjmp L72
L134:
	.dbline 299
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L136
	.dbline 299
	.dbline 300
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 301
; 			}
	xjmp L72
L136:
	.dbline 302
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L138
	lds R24,_audio_source_max
	cpi R24,5
	brne L138
	.dbline 302
	.dbline 303
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 304
; 			  }
	xjmp L72
L138:
	.dbline 305
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L140
	lds R24,_audio_source_max
	cpi R24,5
	brne L140
	.dbline 305
	.dbline 306
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 307
; 			  }
	xjmp L72
L140:
	.dbline 309
; 		 else 
; 		 	source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 310
; 		 break;
	xjmp L72
L73:
	.dbline 313
; 		 
; 	 default:
; 			NOP();
	nop
	.dbline 314
; 			}
	.dbline 315
; 	 }
	xjmp L72
L71:
	.dbline 316
;   else if (mode == MODE5){
	lds R24,_mode
	cpi R24,5
	brne L142
	.dbline 316
	.dbline 317
;   	 MODE5_SOURCE_INCREMENT();
	xcall _MODE5_SOURCE_INCREMENT
	.dbline 318
; 	 if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L144
	.dbline 319
; 	 	prologic = NO;		 // IN SETUP 3 PROLOGIC DISABLE IS NO
	clr R2
	sts _prologic,R2
	xjmp L145
L144:
	.dbline 321
; 	 else 
; 	 	prologic = YES;		 
	ldi R24,1
	sts _prologic,R24
L145:
	.dbline 322
; 	 }
L142:
L72:
	.dbline -2
L70:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e PROCESS_SOURCE_DECREMENT _PROCESS_SOURCE_DECREMENT fV
	.even
_PROCESS_SOURCE_DECREMENT::
	xcall push_gset1
	.dbline -1
	.dbline 326
; }
; /*************************************************************/
; void PROCESS_SOURCE_DECREMENT(void)
; {  // ANALOG - ASSIGNS - SDI3/4 - SDI1/2 - AES110 - AES75 - ANALOG
	.dbline 327
;  if (mode != MODE5){
	lds R24,_mode
	cpi R24,5
	brne X24
	xjmp L147
X24:
	.dbline 327
	.dbline 328
	lds R20,_source
	clr R21
	cpi R20,0
	cpc R20,R21
	brne X25
	xjmp L207
X25:
X22:
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	brne X26
	xjmp L163
X26:
	cpi R20,2
	ldi R30,0
	cpc R21,R30
	brne X27
	xjmp L174
X27:
	cpi R20,3
	ldi R30,0
	cpc R21,R30
	breq L152
	cpi R20,4
	ldi R30,0
	cpc R21,R30
	brne X28
	xjmp L185
X28:
	cpi R20,5
	ldi R30,0
	cpc R21,R30
	brne X29
	xjmp L196
X29:
	xjmp L149
X23:
	.dbline 328
;   switch(source){
L152:
	.dbline 330
;  	case ANALOG:
; 		 if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L153
	.dbline 330
	.dbline 331
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 332
; 			  }
	xjmp L148
L153:
	.dbline 333
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L155
	lds R24,_audio_source_max
	cpi R24,5
	brne L155
	.dbline 333
	.dbline 334
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 335
; 			  }
	xjmp L148
L155:
	.dbline 336
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L157
	lds R24,_audio_source_max
	cpi R24,5
	brne L157
	.dbline 336
	.dbline 337
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 338
; 			  }
	xjmp L148
L157:
	.dbline 339
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L159
	.dbline 339
	.dbline 340
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 341
; 			}
	xjmp L148
L159:
	.dbline 342
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L161
	.dbline 342
	.dbline 343
; 		 	source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 344
; 			}
	xjmp L148
L161:
	.dbline 346
; 		 else
; 		 	 source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 347
; 		 break;
	xjmp L148
L163:
	.dbline 350
; 
; 	case AES75:
; 		 if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L164
	lds R24,_analog_available
	cpi R24,1
	brne L164
	.dbline 350
	.dbline 351
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 352
; 			  }
	xjmp L148
L164:
	.dbline 353
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L166
	.dbline 353
	.dbline 354
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 355
; 			  }
	xjmp L148
L166:
	.dbline 356
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L168
	lds R24,_audio_source_max
	cpi R24,5
	brne L168
	.dbline 356
	.dbline 357
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 358
; 			  }
	xjmp L148
L168:
	.dbline 359
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L170
	lds R24,_audio_source_max
	cpi R24,5
	brne L170
	.dbline 359
	.dbline 360
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 361
; 			  }
	xjmp L148
L170:
	.dbline 362
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L172
	.dbline 362
	.dbline 363
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 364
; 			}
	xjmp L148
L172:
	.dbline 366
; 		 else
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 367
; 		 break;
	xjmp L148
L174:
	.dbline 370
; 	
; 	case AES110:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L175
	.dbline 370
	.dbline 371
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 372
; 			 }
	xjmp L148
L175:
	.dbline 373
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L177
	lds R24,_analog_available
	cpi R24,1
	brne L177
	.dbline 373
	.dbline 374
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 375
; 			  }
	xjmp L148
L177:
	.dbline 376
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L179
	.dbline 376
	.dbline 377
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 378
; 			  }
	xjmp L148
L179:
	.dbline 379
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L181
	lds R24,_audio_source_max
	cpi R24,5
	brne L181
	.dbline 379
	.dbline 380
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 381
; 			  }
	xjmp L148
L181:
	.dbline 382
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L183
	lds R24,_audio_source_max
	cpi R24,5
	brne L183
	.dbline 382
	.dbline 383
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 384
; 			  }
	xjmp L148
L183:
	.dbline 386
; 		 else
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 387
; 		 break;
	xjmp L148
L185:
	.dbline 390
; 
; 	case SDI12:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L186
	.dbline 390
	.dbline 391
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 392
; 			}
	xjmp L148
L186:
	.dbline 393
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L188
	.dbline 393
	.dbline 394
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 395
; 			 }
	xjmp L148
L188:
	.dbline 396
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L190
	lds R24,_analog_available
	cpi R24,1
	brne L190
	.dbline 396
	.dbline 397
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 398
; 			  }
	xjmp L148
L190:
	.dbline 399
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L192
	.dbline 399
	.dbline 400
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 401
; 			  }
	xjmp L148
L192:
	.dbline 402
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L194
	lds R24,_audio_source_max
	cpi R24,5
	brne L194
	.dbline 402
	.dbline 403
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 404
; 			  }
	xjmp L148
L194:
	.dbline 406
; 		 else
; 		 	source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 407
; 		 break;
	xjmp L148
L196:
	.dbline 410
; 
; 	case SDI34:
; 		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L197
	lds R24,_audio_source_max
	cpi R24,5
	brne L197
	.dbline 410
	.dbline 411
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 412
; 			  }
	xjmp L148
L197:
	.dbline 413
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L199
	.dbline 413
	.dbline 414
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 415
; 			}
	xjmp L148
L199:
	.dbline 416
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L201
	.dbline 416
	.dbline 417
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 418
; 			 }
	xjmp L148
L201:
	.dbline 419
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L203
	lds R24,_analog_available
	cpi R24,1
	brne L203
	.dbline 419
	.dbline 420
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 421
; 			  }
	xjmp L148
L203:
	.dbline 422
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L205
	.dbline 422
	.dbline 423
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 424
; 			  }
	xjmp L148
L205:
	.dbline 426
; 		 else
; 		 	source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 427
; 		 break;
	xjmp L148
L207:
	.dbline 430
; 
; 	case ASSIGNS:
; 		 if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L208
	lds R24,_audio_source_max
	cpi R24,5
	brne L208
	.dbline 430
	.dbline 431
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 432
; 			  }
	xjmp L148
L208:
	.dbline 433
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L210
	lds R24,_audio_source_max
	cpi R24,5
	brne L210
	.dbline 433
	.dbline 434
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 435
; 			  }
	xjmp L148
L210:
	.dbline 436
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L212
	.dbline 436
	.dbline 437
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 438
; 			}
	xjmp L148
L212:
	.dbline 439
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L214
	.dbline 439
	.dbline 440
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 441
; 			 }
	xjmp L148
L214:
	.dbline 442
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L216
	lds R24,_analog_available
	cpi R24,1
	brne L216
	.dbline 442
	.dbline 443
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 444
; 			  }
	xjmp L148
L216:
	.dbline 446
; 		 else 
; 		 	source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 447
; 		 break;
	xjmp L148
L149:
	.dbline 450
; 		 
; 	default:
; 			NOP();
	nop
	.dbline 451
; 			}
	.dbline 452
; 	}
	xjmp L148
L147:
	.dbline 454
; 
;   else if (mode == MODE5){
	lds R24,_mode
	cpi R24,5
	brne L218
	.dbline 454
	.dbline 455
;   	 MODE5_SOURCE_DECREMENT();
	xcall _MODE5_SOURCE_DECREMENT
	.dbline 456
; 	 if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L220
	.dbline 457
; 	 	prologic = NO;		 // IN SETUP 3 PROLOGIC DISABLE IS NO
	clr R2
	sts _prologic,R2
	xjmp L221
L220:
	.dbline 459
; 	 else 
; 	 	prologic = YES;		 
	ldi R24,1
	sts _prologic,R24
L221:
	.dbline 460
; 	 }
L218:
L148:
	.dbline -2
L146:
	xcall pop_gset1
	.dbline 0 ; func end
	ret
	.dbend
