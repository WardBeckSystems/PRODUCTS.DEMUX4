	.module control.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\AMS82\Front\V030001\control.c
	.dbfunc e RETURN_FROM_INPUT_SCREEN _RETURN_FROM_INPUT_SCREEN fV
	.even
_RETURN_FROM_INPUT_SCREEN::
	.dbline -1
	.dbline 95
; #include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
; #include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.
; #include <eeprom.h>		//The EEPROM read and write functions
; 
; #define AES75						1
; #define AES110						2
; #define ANALOG						3
; #define SDI12						4
; #define SDI34						5
; #define SDI56						6 //Ali-Add
; #define SDI78						7 //Ali-Add
; #define ASSIGNS						0
; #define INTERNAL					0
; 
; #define NO							0
; #define YES							1
; 
; /*Ali-Rem Start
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
; //Ali-Rem End */
; 
; //Ali-Add Start
; #define SET1_ANALOG					10
; #define SET1_AES75					11
; #define SET1_AES110					12
; #define SET1_SDI12					13
; #define SET1_SDI34					14
; #define SET1_SDI56					15
; #define SET1_SDI78					16
; #define SET2_ANALOG					17
; #define SET2_AES75					18
; #define SET2_AES110					19
; #define SET2_SDI12					20
; #define SET2_SDI34					21
; #define SET2_SDI56					22
; #define SET2_SDI78					23
; #define SET3_ANALOG					24
; #define SET3_AES75					25
; #define SET3_AES110					26
; #define SET3_SDI12					27
; #define SET3_SDI34					28
; #define SET3_SDI56					29
; #define SET3_SDI78					30
; //Ali-Add End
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
; extern unsigned char sdi56_enabled, sdi78_enabled; //Ali-Add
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
; //Ali-Rem {  // ANALOG - AES75 - AES110 - SDI1/2 - SDI3/4 - ASSIGNS - ANALOG
; {  // ANALOG - AES75 - AES110 - SDI1/2 - SDI3/4 - SDI5/6 - SDI7/8 - ASSIGNS - ANALOG //Ali-Add
	.dbline 96
;  switch(source){
	lds R16,_source
	clr R17
	cpi R16,1
	ldi R30,0
	cpc R17,R30
	brne X93
	xjmp L22
X93:
X0:
	cpi R16,2
	ldi R30,0
	cpc R17,R30
	brne X94
	xjmp L39
X94:
X1:
	cpi R16,3
	ldi R30,0
	cpc R17,R30
	breq L5
X2:
	cpi R16,4
	ldi R30,0
	cpc R17,R30
	brne X95
	xjmp L56
X95:
X3:
	cpi R16,5
	ldi R30,0
	cpc R17,R30
	brne X96
	xjmp L73
X96:
X4:
	cpi R16,6
	ldi R30,0
	cpc R17,R30
	brne X97
	xjmp L90
X97:
X5:
	cpi R16,7
	ldi R30,0
	cpc R17,R30
	brne X98
	xjmp L107
X98:
X6:
	xjmp L2
L5:
	.dbline 98
;  	case ANALOG:
; 		 if (analog_enabled == NO){
	lds R2,_analog_enabled
	tst R2
	breq X99
	xjmp L3
X99:
X7:
	.dbline 98
	.dbline 99
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 100
; 			screen_display = SOURCE_SCREEN;
	sts _screen_display,R24
	.dbline 101
; 			screen = SOURCE_SCREEN;
	sts _screen,R24
	.dbline 102
; 		 	if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L8
X8:
	.dbline 102
	.dbline 103
; 		 	   source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 104
; 			   }
	xjmp L3
L8:
	.dbline 105
; 		    else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L10
X9:
	.dbline 105
	.dbline 106
; 		 		 source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 107
; 				 }
	xjmp L3
L10:
	.dbline 109
; //Ali-Rem		    else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		    else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L12
X10:
	lds R24,_audio_source_max
	cpi R24,7
	brne L12
X11:
	.dbline 109
	.dbline 110
; 		 	     source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 111
; 			  	 }
	xjmp L3
L12:
	.dbline 113
; //Ali-Rem		    else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		    else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L14
X12:
	lds R24,_audio_source_max
	cpi R24,7
	brne L14
X13:
	.dbline 113
	.dbline 114
; 		 	  	 source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 115
; 			  	 }
	xjmp L3
L14:
	.dbline 117
; //Ali-Add Start
; 		    else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L16
X14:
	lds R24,_audio_source_max
	cpi R24,7
	brne L16
X15:
	.dbline 117
	.dbline 118
; 		 	  	 source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 119
; 			  	 }
	xjmp L3
L16:
	.dbline 120
; 		    else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L18
X16:
	lds R24,_audio_source_max
	cpi R24,7
	brne L18
X17:
	.dbline 120
	.dbline 121
; 		 	  	 source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 122
; 			  	 }
	xjmp L3
L18:
	.dbline 124
; //Ali-Add End
; 		    else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	breq X100
	xjmp L3
X100:
X18:
	.dbline 124
	.dbline 125
; 		 	  	 source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 126
; 			  	 }
	.dbline 127
; 			}
	.dbline 128
; 		 break;
	xjmp L3
L22:
	.dbline 131
; 
; 	case AES75:
; 		 if (aes75_enabled == NO){
	lds R2,_aes75_enabled
	tst R2
	breq X101
	xjmp L3
X101:
X19:
	.dbline 131
	.dbline 132
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 133
; 			screen_display = SOURCE_SCREEN;
	sts _screen_display,R24
	.dbline 134
; 			screen = SOURCE_SCREEN;
	sts _screen,R24
	.dbline 135
; 		 	if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L25
X20:
	.dbline 135
	.dbline 136
; 		 	   source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 137
; 			   }
	xjmp L3
L25:
	.dbline 139
; //Ali-Rem		    else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		    else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L27
X21:
	lds R24,_audio_source_max
	cpi R24,7
	brne L27
X22:
	.dbline 139
	.dbline 140
; 		 	  	 source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 141
; 			  	 }
	xjmp L3
L27:
	.dbline 143
; //Ali-Rem		    else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		    else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L29
X23:
	lds R24,_audio_source_max
	cpi R24,7
	brne L29
X24:
	.dbline 143
	.dbline 144
; 		 	  	 source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 145
; 			  	 }
	xjmp L3
L29:
	.dbline 147
; //Ali-Add Start
; 		    else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L31
X25:
	lds R24,_audio_source_max
	cpi R24,7
	brne L31
X26:
	.dbline 147
	.dbline 148
; 		 	  	 source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 149
; 			  	 }
	xjmp L3
L31:
	.dbline 150
; 		    else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L33
X27:
	lds R24,_audio_source_max
	cpi R24,7
	brne L33
X28:
	.dbline 150
	.dbline 151
; 		 	  	 source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 152
; 			  	 }
	xjmp L3
L33:
	.dbline 154
; //Ali-Add End
; 		    else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L35
X29:
	.dbline 154
	.dbline 155
; 		 	  	 source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 156
; 			  	 }
	xjmp L3
L35:
	.dbline 157
; 		    else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	breq X102
	xjmp L3
X102:
X30:
	lds R24,_analog_available
	cpi R24,1
	breq X103
	xjmp L3
X103:
X31:
	.dbline 157
	.dbline 158
; 		 	  	 source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 159
; 			  	 }
	.dbline 160
; 		    }
	.dbline 161
; 		 break;
	xjmp L3
L39:
	.dbline 164
; 	
; 	case AES110:
; 		 if (aes110_enabled == NO){
	lds R2,_aes110_enabled
	tst R2
	breq X104
	xjmp L3
X104:
X32:
	.dbline 164
	.dbline 165
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 166
; 			screen_display = SOURCE_SCREEN;
	sts _screen_display,R24
	.dbline 167
; 			screen = SOURCE_SCREEN;
	sts _screen,R24
	.dbline 169
; //Ali-Rem		 	if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 	if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L42
X33:
	lds R24,_audio_source_max
	cpi R24,7
	brne L42
X34:
	.dbline 169
	.dbline 170
; 		 	   source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 171
; 			   }
	xjmp L3
L42:
	.dbline 173
; //Ali-Rem		    else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		    else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L44
X35:
	lds R24,_audio_source_max
	cpi R24,7
	brne L44
X36:
	.dbline 173
	.dbline 174
; 		 	  	 source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 175
; 			  	 }
	xjmp L3
L44:
	.dbline 177
; //Ali-Add Start
; 		    else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L46
X37:
	lds R24,_audio_source_max
	cpi R24,7
	brne L46
X38:
	.dbline 177
	.dbline 178
; 		 	  	 source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 179
; 			  	 }
	xjmp L3
L46:
	.dbline 180
; 		    else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L48
X39:
	lds R24,_audio_source_max
	cpi R24,7
	brne L48
X40:
	.dbline 180
	.dbline 181
; 		 	  	 source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 182
; 			  	 }
	xjmp L3
L48:
	.dbline 184
; //Ali-Add End
; 		    else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L50
X41:
	.dbline 184
	.dbline 185
; 		 	  	 source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 186
; 			  	 }
	xjmp L3
L50:
	.dbline 187
; 		    else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L52
X42:
	lds R24,_analog_available
	cpi R24,1
	brne L52
X43:
	.dbline 187
	.dbline 188
; 		 	  	 source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 189
; 			  	 }
	xjmp L3
L52:
	.dbline 190
; 		    else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	breq X105
	xjmp L3
X105:
X44:
	.dbline 190
	.dbline 191
; 		 	 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 192
; 			 	 }
	.dbline 193
; 		 	}
	.dbline 194
; 		 break;
	xjmp L3
L56:
	.dbline 197
; 
; 	case SDI12:
; 		 if (sdi12_enabled == NO){
	lds R2,_sdi12_enabled
	tst R2
	breq X106
	xjmp L3
X106:
X45:
	.dbline 197
	.dbline 198
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 199
; 			screen_display = SOURCE_SCREEN;
	sts _screen_display,R24
	.dbline 200
; 			screen = SOURCE_SCREEN;
	sts _screen,R24
	.dbline 202
; //Ali-Rem		 	if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 	if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L59
X46:
	lds R24,_audio_source_max
	cpi R24,7
	brne L59
X47:
	.dbline 202
	.dbline 203
; 		 	   source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 204
; 			   }
	xjmp L3
L59:
	.dbline 206
; //Ali-Add Start
; 		    else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L61
X48:
	lds R24,_audio_source_max
	cpi R24,7
	brne L61
X49:
	.dbline 206
	.dbline 207
; 		 	  	 source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 208
; 			  	 }
	xjmp L3
L61:
	.dbline 209
; 		    else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L63
X50:
	lds R24,_audio_source_max
	cpi R24,7
	brne L63
X51:
	.dbline 209
	.dbline 210
; 		 	  	 source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 211
; 			  	 }
	xjmp L3
L63:
	.dbline 213
; //Ali-Add End
; 		    else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L65
X52:
	.dbline 213
	.dbline 214
; 		 	  	 source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 215
; 			  	 }
	xjmp L3
L65:
	.dbline 216
; 		    else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L67
X53:
	lds R24,_analog_available
	cpi R24,1
	brne L67
X54:
	.dbline 216
	.dbline 217
; 		 	  	 source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 218
; 			  	 }
	xjmp L3
L67:
	.dbline 219
; 		    else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L69
X55:
	.dbline 219
	.dbline 220
; 		 	 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 221
; 			 	 }
	xjmp L3
L69:
	.dbline 222
; 		    else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	breq X107
	xjmp L3
X107:
X56:
	.dbline 222
	.dbline 223
; 		 		 source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 224
; 				 }
	.dbline 225
; 		    }
	.dbline 226
; 		 break;
	xjmp L3
L73:
	.dbline 229
; 
; 	case SDI34:
; 		 if (sdi34_enabled == NO){
	lds R2,_sdi34_enabled
	tst R2
	breq X108
	xjmp L3
X108:
X57:
	.dbline 229
	.dbline 230
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 231
; 			screen_display = SOURCE_SCREEN;
	sts _screen_display,R24
	.dbline 232
; 			screen = SOURCE_SCREEN;
	sts _screen,R24
	.dbline 234
; //Ali-Add Start
; 		    if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L76
X58:
	lds R24,_audio_source_max
	cpi R24,7
	brne L76
X59:
	.dbline 234
	.dbline 235
; 		 	  	 source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 236
; 			  	 }
	xjmp L3
L76:
	.dbline 237
; 		    else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L78
X60:
	lds R24,_audio_source_max
	cpi R24,7
	brne L78
X61:
	.dbline 237
	.dbline 238
; 		 	  	 source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 239
; 			  	 }
	xjmp L3
L78:
	.dbline 242
; //Ali-Add End
; //Ali-Rem		 	if (audio_source_min == ASSIGNS){
; 		 	else if (audio_source_min == ASSIGNS){ //Ali-Add
	lds R2,_audio_source_min
	tst R2
	brne L80
X62:
	.dbline 242
	.dbline 243
; 		 	   source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 244
; 			   }
	xjmp L3
L80:
	.dbline 245
; 		 	else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L82
X63:
	lds R24,_analog_available
	cpi R24,1
	brne L82
X64:
	.dbline 245
	.dbline 246
; 		 	  	 source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 247
; 			  	 }
	xjmp L3
L82:
	.dbline 248
; 		    else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L84
X65:
	.dbline 248
	.dbline 249
; 		 	 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 250
; 			 	 }
	xjmp L3
L84:
	.dbline 251
; 		    else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L86
X66:
	.dbline 251
	.dbline 252
; 		 		 source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 253
; 				 }
	xjmp L3
L86:
	.dbline 255
; //Ali-Rem		    else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		    else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	breq X109
	xjmp L3
X109:
X67:
	lds R24,_audio_source_max
	cpi R24,7
	breq X110
	xjmp L3
X110:
X68:
	.dbline 255
	.dbline 256
; 		 	  	 source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 257
; 			  	 }
	.dbline 258
; 		 	}
	.dbline 259
; 		 break;
	xjmp L3
L90:
	.dbline 263
; 
; //Ali-Add Start
; 	case SDI56:
; 		 if (sdi56_enabled == NO){
	lds R2,_sdi56_enabled
	tst R2
	breq X111
	xjmp L3
X111:
X69:
	.dbline 263
	.dbline 264
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 265
; 			screen_display = SOURCE_SCREEN;
	sts _screen_display,R24
	.dbline 266
; 			screen = SOURCE_SCREEN;
	sts _screen,R24
	.dbline 267
; 		    if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L93
X70:
	lds R24,_audio_source_max
	cpi R24,7
	brne L93
X71:
	.dbline 267
	.dbline 268
; 		 	  	 source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 269
; 			  	 }
	xjmp L3
L93:
	.dbline 270
; 		 	else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L95
X72:
	.dbline 270
	.dbline 271
; 		 	   source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 272
; 			   }
	xjmp L3
L95:
	.dbline 273
; 		 	else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L97
X73:
	lds R24,_analog_available
	cpi R24,1
	brne L97
X74:
	.dbline 273
	.dbline 274
; 		 	  	 source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 275
; 			  	 }
	xjmp L3
L97:
	.dbline 276
; 		    else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L99
X75:
	.dbline 276
	.dbline 277
; 		 	 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 278
; 			 	 }
	xjmp L3
L99:
	.dbline 279
; 		    else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L101
X76:
	.dbline 279
	.dbline 280
; 		 		 source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 281
; 				 }
	xjmp L3
L101:
	.dbline 282
; 		    else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L103
X77:
	lds R24,_audio_source_max
	cpi R24,7
	brne L103
X78:
	.dbline 282
	.dbline 283
; 		 	  	 source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 284
; 			  	 }
	xjmp L3
L103:
	.dbline 285
; 		    else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi34_enabled
	cpi R24,1
	breq X112
	xjmp L3
X112:
X79:
	lds R24,_audio_source_max
	cpi R24,7
	breq X113
	xjmp L3
X113:
X80:
	.dbline 285
	.dbline 286
; 		 	  	 source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 287
; 			  	 }
	.dbline 288
; 		 	}
	.dbline 289
; 		 break;
	xjmp L3
L107:
	.dbline 292
; 
; 	case SDI78:
; 		 if (sdi78_enabled == NO){
	lds R2,_sdi78_enabled
	tst R2
	breq X114
	xjmp L3
X114:
X81:
	.dbline 292
	.dbline 293
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 294
; 			screen_display = SOURCE_SCREEN;
	sts _screen_display,R24
	.dbline 295
; 			screen = SOURCE_SCREEN;
	sts _screen,R24
	.dbline 296
; 		 	if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L110
X82:
	.dbline 296
	.dbline 297
; 		 	   source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 298
; 			   }
	xjmp L3
L110:
	.dbline 299
; 		 	else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L112
X83:
	lds R24,_analog_available
	cpi R24,1
	brne L112
X84:
	.dbline 299
	.dbline 300
; 		 	  	 source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 301
; 			  	 }
	xjmp L3
L112:
	.dbline 302
; 		    else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L114
X85:
	.dbline 302
	.dbline 303
; 		 	 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 304
; 			 	 }
	xjmp L3
L114:
	.dbline 305
; 		    else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L116
X86:
	.dbline 305
	.dbline 306
; 		 		 source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 307
; 				 }
	xjmp L3
L116:
	.dbline 308
; 		    else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L118
X87:
	lds R24,_audio_source_max
	cpi R24,7
	brne L118
X88:
	.dbline 308
	.dbline 309
; 		 	  	 source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 310
; 			  	 }
	xjmp L3
L118:
	.dbline 311
; 		    else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L120
X89:
	lds R24,_audio_source_max
	cpi R24,7
	brne L120
X90:
	.dbline 311
	.dbline 312
; 		 	  	 source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 313
; 			  	 }
	xjmp L3
L120:
	.dbline 314
; 		    else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L3
X91:
	lds R24,_audio_source_max
	cpi R24,7
	brne L3
X92:
	.dbline 314
	.dbline 315
; 		 	  	 source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 316
; 			  	 }
	.dbline 317
; 		 	}
	.dbline 318
; 		 break;
	xjmp L3
L2:
	.dbline 321
; //Ali-Add End
; 	default:
; 			NOP();
	nop
	.dbline 322
; 			}
L3:
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e PROCESS_SOURCE_INCREMENT _PROCESS_SOURCE_INCREMENT fV
	.even
_PROCESS_SOURCE_INCREMENT::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 328
; }
; 
; /***************************************************************/
; void PROCESS_SOURCE_INCREMENT(void)
; //Ali-Rem {  // ANALOG - AES75 - AES110 - SDI1/2 - SDI3/4 - ASSIGNS - ANALOG
; {  // ANALOG - AES75 - AES110 - SDI1/2 - SDI3/4 - SDI5/6 - SDI7/8 - ASSIGNS - ANALOG //Ali-Add
	.dbline 329
;  if (mode != MODE5){
	lds R24,_mode
	cpi R24,5
	brne X213
	xjmp L125
X213:
X115:
	.dbline 329
	.dbline 330
;  	switch(source){
	lds R20,_source
	clr R21
	cpi R20,0
	cpc R20,R21
	brne X214
	xjmp L235
X214:
X116:
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	brne X215
	xjmp L145
X215:
X117:
	cpi R20,2
	ldi R30,0
	cpc R21,R30
	brne X216
	xjmp L160
X216:
X118:
	cpi R20,3
	ldi R30,0
	cpc R21,R30
	breq L130
X119:
	cpi R20,4
	ldi R30,0
	cpc R21,R30
	brne X217
	xjmp L175
X217:
X120:
	cpi R20,5
	ldi R30,0
	cpc R21,R30
	brne X218
	xjmp L190
X218:
X121:
	cpi R20,6
	ldi R30,0
	cpc R21,R30
	brne X219
	xjmp L205
X219:
X122:
	cpi R20,7
	ldi R30,0
	cpc R21,R30
	brne X220
	xjmp L220
X220:
X123:
	xjmp L127
L130:
	.dbline 332
;  	 case ANALOG:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L131
X124:
	.dbline 332
	.dbline 333
; 		 	source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 334
; 			}
	xjmp L126
L131:
	.dbline 335
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L133
X125:
	.dbline 335
	.dbline 336
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 337
; 			}
	xjmp L126
L133:
	.dbline 339
; //Ali-Rem		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L135
X126:
	lds R24,_audio_source_max
	cpi R24,7
	brne L135
X127:
	.dbline 339
	.dbline 340
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 341
; 			  }
	xjmp L126
L135:
	.dbline 343
; //Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L137
X128:
	lds R24,_audio_source_max
	cpi R24,7
	brne L137
X129:
	.dbline 343
	.dbline 344
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 345
; 			  }
	xjmp L126
L137:
	.dbline 347
; //Ali-Add Start
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L139
X130:
	lds R24,_audio_source_max
	cpi R24,7
	brne L139
X131:
	.dbline 347
	.dbline 348
; 		 	  source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 349
; 			  }
	xjmp L126
L139:
	.dbline 350
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L141
X132:
	lds R24,_audio_source_max
	cpi R24,7
	brne L141
X133:
	.dbline 350
	.dbline 351
; 		 	  source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 352
; 			  }
	xjmp L126
L141:
	.dbline 354
; //Ali-Add End			  
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L143
X134:
	.dbline 354
	.dbline 355
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 356
; 			  }
	xjmp L126
L143:
	.dbline 358
; 		 else
; 		 	 source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 359
; 		 break;
	xjmp L126
L145:
	.dbline 362
; 
; 	 case AES75:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L146
X135:
	.dbline 362
	.dbline 363
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 364
; 			}
	xjmp L126
L146:
	.dbline 366
; //Ali-Rem		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L148
X136:
	lds R24,_audio_source_max
	cpi R24,7
	brne L148
X137:
	.dbline 366
	.dbline 367
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 368
; 			  }
	xjmp L126
L148:
	.dbline 370
; //Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L150
X138:
	lds R24,_audio_source_max
	cpi R24,7
	brne L150
X139:
	.dbline 370
	.dbline 371
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 372
; 			  }
	xjmp L126
L150:
	.dbline 374
; //Ali-Add Start
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L152
X140:
	lds R24,_audio_source_max
	cpi R24,7
	brne L152
X141:
	.dbline 374
	.dbline 375
; 		 	  source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 376
; 			  }
	xjmp L126
L152:
	.dbline 377
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L154
X142:
	lds R24,_audio_source_max
	cpi R24,7
	brne L154
X143:
	.dbline 377
	.dbline 378
; 		 	  source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 379
; 			  }
	xjmp L126
L154:
	.dbline 381
; //Ali-Add End			  
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L156
X144:
	.dbline 381
	.dbline 382
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 383
; 			  }
	xjmp L126
L156:
	.dbline 384
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L158
X145:
	lds R24,_analog_available
	cpi R24,1
	brne L158
X146:
	.dbline 384
	.dbline 385
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 386
; 			  }
	xjmp L126
L158:
	.dbline 388
; 		 else
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 389
; 		 break;
	xjmp L126
L160:
	.dbline 393
; 	
; 	 case AES110:
; //Ali-Rem		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L161
X147:
	lds R24,_audio_source_max
	cpi R24,7
	brne L161
X148:
	.dbline 393
	.dbline 394
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 395
; 			  }
	xjmp L126
L161:
	.dbline 397
; //Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L163
X149:
	lds R24,_audio_source_max
	cpi R24,7
	brne L163
X150:
	.dbline 397
	.dbline 398
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 399
; 			  }
	xjmp L126
L163:
	.dbline 401
; //Ali-Add Start
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L165
X151:
	lds R24,_audio_source_max
	cpi R24,7
	brne L165
X152:
	.dbline 401
	.dbline 402
; 		 	  source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 403
; 			  }
	xjmp L126
L165:
	.dbline 404
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L167
X153:
	lds R24,_audio_source_max
	cpi R24,7
	brne L167
X154:
	.dbline 404
	.dbline 405
; 		 	  source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 406
; 			  }
	xjmp L126
L167:
	.dbline 408
; //Ali-Add End			  
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L169
X155:
	.dbline 408
	.dbline 409
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 410
; 			  }
	xjmp L126
L169:
	.dbline 411
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L171
X156:
	lds R24,_analog_available
	cpi R24,1
	brne L171
X157:
	.dbline 411
	.dbline 412
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 413
; 			  }
	xjmp L126
L171:
	.dbline 414
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L173
X158:
	.dbline 414
	.dbline 415
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 416
; 			 }
	xjmp L126
L173:
	.dbline 418
; 		 else
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 419
; 		 break;
	xjmp L126
L175:
	.dbline 423
; 
; 	 case SDI12:
; //Ali-Rem		 if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L176
X159:
	lds R24,_audio_source_max
	cpi R24,7
	brne L176
X160:
	.dbline 423
	.dbline 424
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 425
; 			  }
	xjmp L126
L176:
	.dbline 427
; //Ali-Add Start
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L178
X161:
	lds R24,_audio_source_max
	cpi R24,7
	brne L178
X162:
	.dbline 427
	.dbline 428
; 		 	  source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 429
; 			  }
	xjmp L126
L178:
	.dbline 430
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L180
X163:
	lds R24,_audio_source_max
	cpi R24,7
	brne L180
X164:
	.dbline 430
	.dbline 431
; 		 	  source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 432
; 			  }
	xjmp L126
L180:
	.dbline 434
; //Ali-Add End			  
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L182
X165:
	.dbline 434
	.dbline 435
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 436
; 			  }
	xjmp L126
L182:
	.dbline 437
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L184
X166:
	lds R24,_analog_available
	cpi R24,1
	brne L184
X167:
	.dbline 437
	.dbline 438
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 439
; 			  }
	xjmp L126
L184:
	.dbline 440
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L186
X168:
	.dbline 440
	.dbline 441
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 442
; 			 }
	xjmp L126
L186:
	.dbline 443
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L188
X169:
	.dbline 443
	.dbline 444
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 445
; 			}
	xjmp L126
L188:
	.dbline 447
; 		 else
; 		 	source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 448
; 		 break;
	xjmp L126
L190:
	.dbline 452
; 
; 	 case SDI34:
; //Ali-Add Start
; 		 if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L191
X170:
	lds R24,_audio_source_max
	cpi R24,7
	brne L191
X171:
	.dbline 452
	.dbline 453
; 		 	  source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 454
; 			  }
	xjmp L126
L191:
	.dbline 455
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L193
X172:
	lds R24,_audio_source_max
	cpi R24,7
	brne L193
X173:
	.dbline 455
	.dbline 456
; 		 	  source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 457
; 			  }
	xjmp L126
L193:
	.dbline 460
; //Ali-Add End			  
; //Ali-Rem		 if (audio_source_min == ASSIGNS){
; 		 else if (audio_source_min == ASSIGNS){ //Ali-Add
	lds R2,_audio_source_min
	tst R2
	brne L195
X174:
	.dbline 460
	.dbline 461
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 462
; 			  }
	xjmp L126
L195:
	.dbline 463
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L197
X175:
	lds R24,_analog_available
	cpi R24,1
	brne L197
X176:
	.dbline 463
	.dbline 464
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 465
; 			  }
	xjmp L126
L197:
	.dbline 466
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L199
X177:
	.dbline 466
	.dbline 467
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 468
; 			 }
	xjmp L126
L199:
	.dbline 469
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L201
X178:
	.dbline 469
	.dbline 470
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 471
; 			}
	xjmp L126
L201:
	.dbline 473
; //Ali-Rem		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L203
X179:
	lds R24,_audio_source_max
	cpi R24,7
	brne L203
X180:
	.dbline 473
	.dbline 474
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 475
; 			  }
	xjmp L126
L203:
	.dbline 477
; 		 else
; 		 	source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 478
; 		 break;
	xjmp L126
L205:
	.dbline 482
; 
; //Ali-Add Start
; 	 case SDI56:
; 		 if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L206
X181:
	lds R24,_audio_source_max
	cpi R24,7
	brne L206
X182:
	.dbline 482
	.dbline 483
; 		 	  source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 484
; 			  }
	xjmp L126
L206:
	.dbline 485
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L208
X183:
	.dbline 485
	.dbline 486
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 487
; 			  }
	xjmp L126
L208:
	.dbline 488
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L210
X184:
	lds R24,_analog_available
	cpi R24,1
	brne L210
X185:
	.dbline 488
	.dbline 489
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 490
; 			  }
	xjmp L126
L210:
	.dbline 491
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L212
X186:
	.dbline 491
	.dbline 492
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 493
; 			 }
	xjmp L126
L212:
	.dbline 494
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L214
X187:
	.dbline 494
	.dbline 495
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 496
; 			}
	xjmp L126
L214:
	.dbline 497
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L216
X188:
	lds R24,_audio_source_max
	cpi R24,7
	brne L216
X189:
	.dbline 497
	.dbline 498
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 499
; 			  }
	xjmp L126
L216:
	.dbline 500
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L218
X190:
	lds R24,_audio_source_max
	cpi R24,7
	brne L218
X191:
	.dbline 500
	.dbline 501
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 502
; 			  }
	xjmp L126
L218:
	.dbline 504
; 		 else
; 		 	source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 505
; 		 break;
	xjmp L126
L220:
	.dbline 508
; 
; 	 case SDI78:
; 		 if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L221
X192:
	.dbline 508
	.dbline 509
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 510
; 			  }
	xjmp L126
L221:
	.dbline 511
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L223
X193:
	lds R24,_analog_available
	cpi R24,1
	brne L223
X194:
	.dbline 511
	.dbline 512
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 513
; 			  }
	xjmp L126
L223:
	.dbline 514
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L225
X195:
	.dbline 514
	.dbline 515
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 516
; 			 }
	xjmp L126
L225:
	.dbline 517
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L227
X196:
	.dbline 517
	.dbline 518
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 519
; 			}
	xjmp L126
L227:
	.dbline 520
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L229
X197:
	lds R24,_audio_source_max
	cpi R24,7
	brne L229
X198:
	.dbline 520
	.dbline 521
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 522
; 			  }
	xjmp L126
L229:
	.dbline 523
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L231
X199:
	lds R24,_audio_source_max
	cpi R24,7
	brne L231
X200:
	.dbline 523
	.dbline 524
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 525
; 			  }
	xjmp L126
L231:
	.dbline 526
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L233
X201:
	lds R24,_audio_source_max
	cpi R24,7
	brne L233
X202:
	.dbline 526
	.dbline 527
; 		 	  source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 528
; 			  }
	xjmp L126
L233:
	.dbline 530
; 		 else
; 		 	source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 531
; 		 break;
	xjmp L126
L235:
	.dbline 535
; //Ali-Add End
; 
; 	 case ASSIGNS:
; 		 if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L236
X203:
	lds R24,_analog_available
	cpi R24,1
	brne L236
X204:
	.dbline 535
	.dbline 536
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 537
; 			  }
	xjmp L126
L236:
	.dbline 538
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L238
X205:
	.dbline 538
	.dbline 539
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 540
; 			 }
	xjmp L126
L238:
	.dbline 541
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L240
X206:
	.dbline 541
	.dbline 542
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 543
; 			}
	xjmp L126
L240:
	.dbline 545
; //Ali-Rem		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L242
X207:
	lds R24,_audio_source_max
	cpi R24,7
	brne L242
X208:
	.dbline 545
	.dbline 546
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 547
; 			  }
	xjmp L126
L242:
	.dbline 549
; //Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L244
X209:
	lds R24,_audio_source_max
	cpi R24,5
	brne L244
X210:
	.dbline 549
	.dbline 550
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 551
; 			  }
	xjmp L126
L244:
	.dbline 553
; 		 else 
; 		 	source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 554
; 		 break;
	xjmp L126
L127:
	.dbline 557
; 		 
; 	 default:
; 			NOP();
	nop
	.dbline 558
; 			}
	.dbline 559
; 	 }
	xjmp L126
L125:
	.dbline 560
;   else if (mode == MODE5){
	lds R24,_mode
	cpi R24,5
	brne L246
X211:
	.dbline 560
	.dbline 561
;   	 MODE5_SOURCE_INCREMENT();
	xcall _MODE5_SOURCE_INCREMENT
	.dbline 562
; 	 if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L248
X212:
	.dbline 563
; 	 	prologic = NO;		 // IN SETUP 3 PROLOGIC DISABLE IS NO
	clr R2
	sts _prologic,R2
	xjmp L249
L248:
	.dbline 565
; 	 else 
; 	 	prologic = YES;		 
	ldi R24,1
	sts _prologic,R24
L249:
	.dbline 566
; 	 }
L246:
L126:
	.dbline -2
L124:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbend
	.dbfunc e PROCESS_SOURCE_DECREMENT _PROCESS_SOURCE_DECREMENT fV
	.even
_PROCESS_SOURCE_DECREMENT::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 571
; }
; /*************************************************************/
; void PROCESS_SOURCE_DECREMENT(void)
; //Ali-Rem{  // ANALOG - ASSIGNS - SDI3/4 - SDI1/2 - AES110 - AES75 - ANALOG
; {  // ANALOG - ASSIGNS - SDI7/8 - SDI5/6 - SDI3/4 - SDI1/2 - AES110 - AES75 - ANALOG //Ali-Add
	.dbline 572
;  if (mode != MODE5){
	lds R24,_mode
	cpi R24,5
	brne X323
	xjmp L251
X323:
X221:
	.dbline 572
	.dbline 573
;   switch(source){
	lds R20,_source
	clr R21
	cpi R20,0
	cpc R20,R21
	brne X324
	xjmp L361
X324:
X222:
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	brne X325
	xjmp L271
X325:
X223:
	cpi R20,2
	ldi R30,0
	cpc R21,R30
	brne X326
	xjmp L286
X326:
X224:
	cpi R20,3
	ldi R30,0
	cpc R21,R30
	breq L256
X225:
	cpi R20,4
	ldi R30,0
	cpc R21,R30
	brne X327
	xjmp L301
X327:
X226:
	cpi R20,5
	ldi R30,0
	cpc R21,R30
	brne X328
	xjmp L316
X328:
X227:
	cpi R20,6
	ldi R30,0
	cpc R21,R30
	brne X329
	xjmp L331
X329:
X228:
	cpi R20,7
	ldi R30,0
	cpc R21,R30
	brne X330
	xjmp L346
X330:
X229:
	xjmp L253
L256:
	.dbline 575
;  	case ANALOG:
; 		 if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L257
X230:
	.dbline 575
	.dbline 576
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 577
; 			  }
	xjmp L252
L257:
	.dbline 579
; //Ali-Add Start
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L259
X231:
	lds R24,_audio_source_max
	cpi R24,7
	brne L259
X232:
	.dbline 579
	.dbline 580
; 		 	  source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 581
; 			  }
	xjmp L252
L259:
	.dbline 582
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L261
X233:
	lds R24,_audio_source_max
	cpi R24,7
	brne L261
X234:
	.dbline 582
	.dbline 583
; 		 	  source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 584
; 			  }
	xjmp L252
L261:
	.dbline 587
; //Ali-Add End
; //Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L263
X235:
	lds R24,_audio_source_max
	cpi R24,7
	brne L263
X236:
	.dbline 587
	.dbline 588
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 589
; 			  }
	xjmp L252
L263:
	.dbline 591
; //Ali-Rem		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L265
X237:
	lds R24,_audio_source_max
	cpi R24,7
	brne L265
X238:
	.dbline 591
	.dbline 592
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 593
; 			  }
	xjmp L252
L265:
	.dbline 594
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L267
X239:
	.dbline 594
	.dbline 595
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 596
; 			}
	xjmp L252
L267:
	.dbline 597
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L269
X240:
	.dbline 597
	.dbline 598
; 		 	source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 599
; 			}
	xjmp L252
L269:
	.dbline 601
; 		 else
; 		 	 source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 602
; 		 break;
	xjmp L252
L271:
	.dbline 605
; 
; 	case AES75:
; 		 if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L272
X241:
	lds R24,_analog_available
	cpi R24,1
	brne L272
X242:
	.dbline 605
	.dbline 606
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 607
; 			  }
	xjmp L252
L272:
	.dbline 608
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L274
X243:
	.dbline 608
	.dbline 609
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 610
; 			  }
	xjmp L252
L274:
	.dbline 612
; //Ali-Add Start
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L276
X244:
	lds R24,_audio_source_max
	cpi R24,7
	brne L276
X245:
	.dbline 612
	.dbline 613
; 		 	  source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 614
; 			  }
	xjmp L252
L276:
	.dbline 615
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L278
X246:
	lds R24,_audio_source_max
	cpi R24,7
	brne L278
X247:
	.dbline 615
	.dbline 616
; 		 	  source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 617
; 			  }
	xjmp L252
L278:
	.dbline 620
; //Ali-Add End
; //Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L280
X248:
	lds R24,_audio_source_max
	cpi R24,7
	brne L280
X249:
	.dbline 620
	.dbline 621
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 622
; 			  }
	xjmp L252
L280:
	.dbline 624
; //Ali-Rem		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L282
X250:
	lds R24,_audio_source_max
	cpi R24,7
	brne L282
X251:
	.dbline 624
	.dbline 625
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 626
; 			  }
	xjmp L252
L282:
	.dbline 627
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L284
X252:
	.dbline 627
	.dbline 628
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 629
; 			}
	xjmp L252
L284:
	.dbline 631
; 		 else
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 632
; 		 break;
	xjmp L252
L286:
	.dbline 635
; 	
; 	case AES110:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L287
X253:
	.dbline 635
	.dbline 636
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 637
; 			 }
	xjmp L252
L287:
	.dbline 638
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L289
X254:
	lds R24,_analog_available
	cpi R24,1
	brne L289
X255:
	.dbline 638
	.dbline 639
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 640
; 			  }
	xjmp L252
L289:
	.dbline 641
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L291
X256:
	.dbline 641
	.dbline 642
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 643
; 			  }
	xjmp L252
L291:
	.dbline 645
; //Ali-Add Start
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L293
X257:
	lds R24,_audio_source_max
	cpi R24,7
	brne L293
X258:
	.dbline 645
	.dbline 646
; 		 	  source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 647
; 			  }
	xjmp L252
L293:
	.dbline 648
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L295
X259:
	lds R24,_audio_source_max
	cpi R24,7
	brne L295
X260:
	.dbline 648
	.dbline 649
; 		 	  source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 650
; 			  }
	xjmp L252
L295:
	.dbline 653
; //Ali-Add End
; //Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L297
X261:
	lds R24,_audio_source_max
	cpi R24,7
	brne L297
X262:
	.dbline 653
	.dbline 654
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 655
; 			  }
	xjmp L252
L297:
	.dbline 657
; //Ali-Rem		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L299
X263:
	lds R24,_audio_source_max
	cpi R24,7
	brne L299
X264:
	.dbline 657
	.dbline 658
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 659
; 			  }
	xjmp L252
L299:
	.dbline 661
; 		 else
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 662
; 		 break;
	xjmp L252
L301:
	.dbline 665
; 
; 	case SDI12:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L302
X265:
	.dbline 665
	.dbline 666
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 667
; 			}
	xjmp L252
L302:
	.dbline 668
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L304
X266:
	.dbline 668
	.dbline 669
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 670
; 			 }
	xjmp L252
L304:
	.dbline 671
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L306
X267:
	lds R24,_analog_available
	cpi R24,1
	brne L306
X268:
	.dbline 671
	.dbline 672
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 673
; 			  }
	xjmp L252
L306:
	.dbline 674
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L308
X269:
	.dbline 674
	.dbline 675
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 676
; 			  }
	xjmp L252
L308:
	.dbline 678
; //Ali-Add Start
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L310
X270:
	lds R24,_audio_source_max
	cpi R24,7
	brne L310
X271:
	.dbline 678
	.dbline 679
; 		 	  source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 680
; 			  }
	xjmp L252
L310:
	.dbline 681
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L312
X272:
	lds R24,_audio_source_max
	cpi R24,7
	brne L312
X273:
	.dbline 681
	.dbline 682
; 		 	  source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 683
; 			  }
	xjmp L252
L312:
	.dbline 686
; //Ali-Add End
; //Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L314
X274:
	lds R24,_audio_source_max
	cpi R24,7
	brne L314
X275:
	.dbline 686
	.dbline 687
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 688
; 			  }
	xjmp L252
L314:
	.dbline 690
; 		 else
; 		 	source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 691
; 		 break;
	xjmp L252
L316:
	.dbline 695
; 
; 	case SDI34:
; //Ali-Rem		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L317
X276:
	lds R24,_audio_source_max
	cpi R24,7
	brne L317
X277:
	.dbline 695
	.dbline 696
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 697
; 			  }
	xjmp L252
L317:
	.dbline 698
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L319
X278:
	.dbline 698
	.dbline 699
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 700
; 			}
	xjmp L252
L319:
	.dbline 701
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L321
X279:
	.dbline 701
	.dbline 702
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 703
; 			 }
	xjmp L252
L321:
	.dbline 704
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L323
X280:
	lds R24,_analog_available
	cpi R24,1
	brne L323
X281:
	.dbline 704
	.dbline 705
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 706
; 			  }
	xjmp L252
L323:
	.dbline 707
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L325
X282:
	.dbline 707
	.dbline 708
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 709
; 			  }
	xjmp L252
L325:
	.dbline 711
; //Ali-Add Start
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L327
X283:
	lds R24,_audio_source_max
	cpi R24,7
	brne L327
X284:
	.dbline 711
	.dbline 712
; 		 	  source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 713
; 			  }
	xjmp L252
L327:
	.dbline 714
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L329
X285:
	lds R24,_audio_source_max
	cpi R24,7
	brne L329
X286:
	.dbline 714
	.dbline 715
; 		 	  source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 716
; 			  }
	xjmp L252
L329:
	.dbline 719
; //Ali-Add End
; 		 else
; 		 	source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 720
; 		 break;
	xjmp L252
L331:
	.dbline 724
; 
; //Ali-Add Start
; 	case SDI56:
; 		 if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L332
X287:
	lds R24,_audio_source_max
	cpi R24,7
	brne L332
X288:
	.dbline 724
	.dbline 725
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 726
; 			  }
	xjmp L252
L332:
	.dbline 727
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L334
X289:
	lds R24,_audio_source_max
	cpi R24,7
	brne L334
X290:
	.dbline 727
	.dbline 728
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 729
; 			  }
	xjmp L252
L334:
	.dbline 730
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L336
X291:
	.dbline 730
	.dbline 731
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 732
; 			}
	xjmp L252
L336:
	.dbline 733
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L338
X292:
	.dbline 733
	.dbline 734
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 735
; 			 }
	xjmp L252
L338:
	.dbline 736
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L340
X293:
	lds R24,_analog_available
	cpi R24,1
	brne L340
X294:
	.dbline 736
	.dbline 737
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 738
; 			  }
	xjmp L252
L340:
	.dbline 739
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L342
X295:
	.dbline 739
	.dbline 740
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 741
; 			  }
	xjmp L252
L342:
	.dbline 742
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L344
X296:
	lds R24,_audio_source_max
	cpi R24,7
	brne L344
X297:
	.dbline 742
	.dbline 743
; 		 	  source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 744
; 			  }
	xjmp L252
L344:
	.dbline 746
; 		 else
; 		 	source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 747
; 		 break;
	xjmp L252
L346:
	.dbline 750
; 
; 	case SDI78:
; 		 if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L347
X298:
	lds R24,_audio_source_max
	cpi R24,7
	brne L347
X299:
	.dbline 750
	.dbline 751
; 		 	  source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 752
; 			  }
	xjmp L252
L347:
	.dbline 753
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L349
X300:
	lds R24,_audio_source_max
	cpi R24,7
	brne L349
X301:
	.dbline 753
	.dbline 754
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 755
; 			  }
	xjmp L252
L349:
	.dbline 756
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L351
X302:
	lds R24,_audio_source_max
	cpi R24,7
	brne L351
X303:
	.dbline 756
	.dbline 757
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 758
; 			  }
	xjmp L252
L351:
	.dbline 759
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L353
X304:
	.dbline 759
	.dbline 760
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 761
; 			}
	xjmp L252
L353:
	.dbline 762
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L355
X305:
	.dbline 762
	.dbline 763
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 764
; 			 }
	xjmp L252
L355:
	.dbline 765
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L357
X306:
	lds R24,_analog_available
	cpi R24,1
	brne L357
X307:
	.dbline 765
	.dbline 766
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 767
; 			  }
	xjmp L252
L357:
	.dbline 768
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L359
X308:
	.dbline 768
	.dbline 769
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 770
; 			  }
	xjmp L252
L359:
	.dbline 772
; 		 else
; 		 	source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 773
; 		 break;
	xjmp L252
L361:
	.dbline 778
; //Ali-Add End
; 
; 	case ASSIGNS:
; //Ali-Add Start
; 		 if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L362
X309:
	lds R24,_audio_source_max
	cpi R24,7
	brne L362
X310:
	.dbline 778
	.dbline 779
; 		 	  source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 780
; 			  }
	xjmp L252
L362:
	.dbline 781
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L364
X311:
	lds R24,_audio_source_max
	cpi R24,7
	brne L364
X312:
	.dbline 781
	.dbline 782
; 		 	  source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 783
; 			  }
	xjmp L252
L364:
	.dbline 786
; //Ali-Add End
; //Ali-Rem		 if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L366
X313:
	lds R24,_audio_source_max
	cpi R24,7
	brne L366
X314:
	.dbline 786
	.dbline 787
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 788
; 			  }
	xjmp L252
L366:
	.dbline 790
; //Ali-Rem		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L368
X315:
	lds R24,_audio_source_max
	cpi R24,7
	brne L368
X316:
	.dbline 790
	.dbline 791
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 792
; 			  }
	xjmp L252
L368:
	.dbline 793
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L370
X317:
	.dbline 793
	.dbline 794
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 795
; 			}
	xjmp L252
L370:
	.dbline 796
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L372
X318:
	.dbline 796
	.dbline 797
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 798
; 			 }
	xjmp L252
L372:
	.dbline 799
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L374
X319:
	lds R24,_analog_available
	cpi R24,1
	brne L374
X320:
	.dbline 799
	.dbline 800
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 801
; 			  }
	xjmp L252
L374:
	.dbline 803
; 		 else 
; 		 	source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 804
; 		 break;
	xjmp L252
L253:
	.dbline 807
; 		 
; 	default:
; 			NOP();
	nop
	.dbline 808
; 			}
	.dbline 809
; 	}
	xjmp L252
L251:
	.dbline 811
; 
;   else if (mode == MODE5){
	lds R24,_mode
	cpi R24,5
	brne L376
X321:
	.dbline 811
	.dbline 812
;   	 MODE5_SOURCE_DECREMENT();
	xcall _MODE5_SOURCE_DECREMENT
	.dbline 813
; 	 if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L378
X322:
	.dbline 814
; 	 	prologic = NO;		 // IN SETUP 3 PROLOGIC DISABLE IS NO
	clr R2
	sts _prologic,R2
	xjmp L379
L378:
	.dbline 816
; 	 else 
; 	 	prologic = YES;		 
	ldi R24,1
	sts _prologic,R24
L379:
	.dbline 817
; 	 }
L376:
L252:
	.dbline -2
L250:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbend
; }
; 
