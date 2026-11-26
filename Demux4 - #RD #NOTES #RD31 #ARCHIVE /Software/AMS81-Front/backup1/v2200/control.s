	.module control.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\AMS8-5\v2200\control.c
	.dbfunc e RETURN_FROM_INPUT_SCREEN _RETURN_FROM_INPUT_SCREEN fV
	.even
_RETURN_FROM_INPUT_SCREEN::
	.dbline -1
	.dbline 25
; #include "common.h"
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
	.dbline 26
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
	.dbline 28
;  	case ANALOG:
; 		 if (analog_enabled == NO){
	lds R2,_analog_enabled
	tst R2
	breq X99
	xjmp L3
X99:
X7:
	.dbline 28
	.dbline 29
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 30
; 			screen_display = SOURCE_SCREEN;
	sts _screen_display,R24
	.dbline 31
; 			screen = SOURCE_SCREEN;
	sts _screen,R24
	.dbline 32
; 		 	if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L8
X8:
	.dbline 32
	.dbline 33
; 		 	   source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 34
; 			   }
	xjmp L3
L8:
	.dbline 35
; 		    else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L10
X9:
	.dbline 35
	.dbline 36
; 		 		 source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 37
; 				 }
	xjmp L3
L10:
	.dbline 39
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
	.dbline 39
	.dbline 40
; 		 	     source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 41
; 			  	 }
	xjmp L3
L12:
	.dbline 43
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
	.dbline 43
	.dbline 44
; 		 	  	 source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 45
; 			  	 }
	xjmp L3
L14:
	.dbline 47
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
	.dbline 47
	.dbline 48
; 		 	  	 source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 49
; 			  	 }
	xjmp L3
L16:
	.dbline 50
; 		    else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L18
X16:
	lds R24,_audio_source_max
	cpi R24,7
	brne L18
X17:
	.dbline 50
	.dbline 51
; 		 	  	 source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 52
; 			  	 }
	xjmp L3
L18:
	.dbline 54
; //Ali-Add End
; 		    else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	breq X100
	xjmp L3
X100:
X18:
	.dbline 54
	.dbline 55
; 		 	  	 source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 56
; 			  	 }
	.dbline 57
; 			}
	.dbline 58
; 		 break;
	xjmp L3
L22:
	.dbline 61
; 
; 	case AES75:
; 		 if (aes75_enabled == NO){
	lds R2,_aes75_enabled
	tst R2
	breq X101
	xjmp L3
X101:
X19:
	.dbline 61
	.dbline 62
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 63
; 			screen_display = SOURCE_SCREEN;
	sts _screen_display,R24
	.dbline 64
; 			screen = SOURCE_SCREEN;
	sts _screen,R24
	.dbline 65
; 		 	if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L25
X20:
	.dbline 65
	.dbline 66
; 		 	   source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 67
; 			   }
	xjmp L3
L25:
	.dbline 69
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
	.dbline 69
	.dbline 70
; 		 	  	 source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 71
; 			  	 }
	xjmp L3
L27:
	.dbline 73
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
	.dbline 73
	.dbline 74
; 		 	  	 source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 75
; 			  	 }
	xjmp L3
L29:
	.dbline 77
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
	.dbline 77
	.dbline 78
; 		 	  	 source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 79
; 			  	 }
	xjmp L3
L31:
	.dbline 80
; 		    else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L33
X27:
	lds R24,_audio_source_max
	cpi R24,7
	brne L33
X28:
	.dbline 80
	.dbline 81
; 		 	  	 source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 82
; 			  	 }
	xjmp L3
L33:
	.dbline 84
; //Ali-Add End
; 		    else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L35
X29:
	.dbline 84
	.dbline 85
; 		 	  	 source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 86
; 			  	 }
	xjmp L3
L35:
	.dbline 87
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
	.dbline 87
	.dbline 88
; 		 	  	 source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 89
; 			  	 }
	.dbline 90
; 		    }
	.dbline 91
; 		 break;
	xjmp L3
L39:
	.dbline 94
; 	
; 	case AES110:
; 		 if (aes110_enabled == NO){
	lds R2,_aes110_enabled
	tst R2
	breq X104
	xjmp L3
X104:
X32:
	.dbline 94
	.dbline 95
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 96
; 			screen_display = SOURCE_SCREEN;
	sts _screen_display,R24
	.dbline 97
; 			screen = SOURCE_SCREEN;
	sts _screen,R24
	.dbline 99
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
	.dbline 99
	.dbline 100
; 		 	   source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 101
; 			   }
	xjmp L3
L42:
	.dbline 103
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
	.dbline 103
	.dbline 104
; 		 	  	 source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 105
; 			  	 }
	xjmp L3
L44:
	.dbline 107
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
	.dbline 107
	.dbline 108
; 		 	  	 source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 109
; 			  	 }
	xjmp L3
L46:
	.dbline 110
; 		    else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L48
X39:
	lds R24,_audio_source_max
	cpi R24,7
	brne L48
X40:
	.dbline 110
	.dbline 111
; 		 	  	 source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 112
; 			  	 }
	xjmp L3
L48:
	.dbline 114
; //Ali-Add End
; 		    else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L50
X41:
	.dbline 114
	.dbline 115
; 		 	  	 source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 116
; 			  	 }
	xjmp L3
L50:
	.dbline 117
; 		    else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L52
X42:
	lds R24,_analog_available
	cpi R24,1
	brne L52
X43:
	.dbline 117
	.dbline 118
; 		 	  	 source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 119
; 			  	 }
	xjmp L3
L52:
	.dbline 120
; 		    else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	breq X105
	xjmp L3
X105:
X44:
	.dbline 120
	.dbline 121
; 		 	 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 122
; 			 	 }
	.dbline 123
; 		 	}
	.dbline 124
; 		 break;
	xjmp L3
L56:
	.dbline 127
; 
; 	case SDI12:
; 		 if (sdi12_enabled == NO){
	lds R2,_sdi12_enabled
	tst R2
	breq X106
	xjmp L3
X106:
X45:
	.dbline 127
	.dbline 128
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 129
; 			screen_display = SOURCE_SCREEN;
	sts _screen_display,R24
	.dbline 130
; 			screen = SOURCE_SCREEN;
	sts _screen,R24
	.dbline 132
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
	.dbline 132
	.dbline 133
; 		 	   source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 134
; 			   }
	xjmp L3
L59:
	.dbline 136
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
	.dbline 136
	.dbline 137
; 		 	  	 source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 138
; 			  	 }
	xjmp L3
L61:
	.dbline 139
; 		    else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L63
X50:
	lds R24,_audio_source_max
	cpi R24,7
	brne L63
X51:
	.dbline 139
	.dbline 140
; 		 	  	 source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 141
; 			  	 }
	xjmp L3
L63:
	.dbline 143
; //Ali-Add End
; 		    else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L65
X52:
	.dbline 143
	.dbline 144
; 		 	  	 source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 145
; 			  	 }
	xjmp L3
L65:
	.dbline 146
; 		    else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L67
X53:
	lds R24,_analog_available
	cpi R24,1
	brne L67
X54:
	.dbline 146
	.dbline 147
; 		 	  	 source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 148
; 			  	 }
	xjmp L3
L67:
	.dbline 149
; 		    else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L69
X55:
	.dbline 149
	.dbline 150
; 		 	 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 151
; 			 	 }
	xjmp L3
L69:
	.dbline 152
; 		    else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	breq X107
	xjmp L3
X107:
X56:
	.dbline 152
	.dbline 153
; 		 		 source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 154
; 				 }
	.dbline 155
; 		    }
	.dbline 156
; 		 break;
	xjmp L3
L73:
	.dbline 159
; 
; 	case SDI34:
; 		 if (sdi34_enabled == NO){
	lds R2,_sdi34_enabled
	tst R2
	breq X108
	xjmp L3
X108:
X57:
	.dbline 159
	.dbline 160
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 161
; 			screen_display = SOURCE_SCREEN;
	sts _screen_display,R24
	.dbline 162
; 			screen = SOURCE_SCREEN;
	sts _screen,R24
	.dbline 164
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
	.dbline 164
	.dbline 165
; 		 	  	 source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 166
; 			  	 }
	xjmp L3
L76:
	.dbline 167
; 		    else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L78
X60:
	lds R24,_audio_source_max
	cpi R24,7
	brne L78
X61:
	.dbline 167
	.dbline 168
; 		 	  	 source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 169
; 			  	 }
	xjmp L3
L78:
	.dbline 172
; //Ali-Add End
; //Ali-Rem		 	if (audio_source_min == ASSIGNS){
; 		 	else if (audio_source_min == ASSIGNS){ //Ali-Add
	lds R2,_audio_source_min
	tst R2
	brne L80
X62:
	.dbline 172
	.dbline 173
; 		 	   source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 174
; 			   }
	xjmp L3
L80:
	.dbline 175
; 		 	else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L82
X63:
	lds R24,_analog_available
	cpi R24,1
	brne L82
X64:
	.dbline 175
	.dbline 176
; 		 	  	 source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 177
; 			  	 }
	xjmp L3
L82:
	.dbline 178
; 		    else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L84
X65:
	.dbline 178
	.dbline 179
; 		 	 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 180
; 			 	 }
	xjmp L3
L84:
	.dbline 181
; 		    else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L86
X66:
	.dbline 181
	.dbline 182
; 		 		 source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 183
; 				 }
	xjmp L3
L86:
	.dbline 185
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
	.dbline 185
	.dbline 186
; 		 	  	 source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 187
; 			  	 }
	.dbline 188
; 		 	}
	.dbline 189
; 		 break;
	xjmp L3
L90:
	.dbline 193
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
	.dbline 193
	.dbline 194
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 195
; 			screen_display = SOURCE_SCREEN;
	sts _screen_display,R24
	.dbline 196
; 			screen = SOURCE_SCREEN;
	sts _screen,R24
	.dbline 197
; 		    if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L93
X70:
	lds R24,_audio_source_max
	cpi R24,7
	brne L93
X71:
	.dbline 197
	.dbline 198
; 		 	  	 source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 199
; 			  	 }
	xjmp L3
L93:
	.dbline 200
; 		 	else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L95
X72:
	.dbline 200
	.dbline 201
; 		 	   source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 202
; 			   }
	xjmp L3
L95:
	.dbline 203
; 		 	else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L97
X73:
	lds R24,_analog_available
	cpi R24,1
	brne L97
X74:
	.dbline 203
	.dbline 204
; 		 	  	 source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 205
; 			  	 }
	xjmp L3
L97:
	.dbline 206
; 		    else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L99
X75:
	.dbline 206
	.dbline 207
; 		 	 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 208
; 			 	 }
	xjmp L3
L99:
	.dbline 209
; 		    else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L101
X76:
	.dbline 209
	.dbline 210
; 		 		 source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 211
; 				 }
	xjmp L3
L101:
	.dbline 212
; 		    else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L103
X77:
	lds R24,_audio_source_max
	cpi R24,7
	brne L103
X78:
	.dbline 212
	.dbline 213
; 		 	  	 source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 214
; 			  	 }
	xjmp L3
L103:
	.dbline 215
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
	.dbline 215
	.dbline 216
; 		 	  	 source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 217
; 			  	 }
	.dbline 218
; 		 	}
	.dbline 219
; 		 break;
	xjmp L3
L107:
	.dbline 222
; 
; 	case SDI78:
; 		 if (sdi78_enabled == NO){
	lds R2,_sdi78_enabled
	tst R2
	breq X114
	xjmp L3
X114:
X81:
	.dbline 222
	.dbline 223
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 224
; 			screen_display = SOURCE_SCREEN;
	sts _screen_display,R24
	.dbline 225
; 			screen = SOURCE_SCREEN;
	sts _screen,R24
	.dbline 226
; 		 	if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L110
X82:
	.dbline 226
	.dbline 227
; 		 	   source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 228
; 			   }
	xjmp L3
L110:
	.dbline 229
; 		 	else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L112
X83:
	lds R24,_analog_available
	cpi R24,1
	brne L112
X84:
	.dbline 229
	.dbline 230
; 		 	  	 source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 231
; 			  	 }
	xjmp L3
L112:
	.dbline 232
; 		    else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L114
X85:
	.dbline 232
	.dbline 233
; 		 	 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 234
; 			 	 }
	xjmp L3
L114:
	.dbline 235
; 		    else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L116
X86:
	.dbline 235
	.dbline 236
; 		 		 source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 237
; 				 }
	xjmp L3
L116:
	.dbline 238
; 		    else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L118
X87:
	lds R24,_audio_source_max
	cpi R24,7
	brne L118
X88:
	.dbline 238
	.dbline 239
; 		 	  	 source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 240
; 			  	 }
	xjmp L3
L118:
	.dbline 241
; 		    else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L120
X89:
	lds R24,_audio_source_max
	cpi R24,7
	brne L120
X90:
	.dbline 241
	.dbline 242
; 		 	  	 source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 243
; 			  	 }
	xjmp L3
L120:
	.dbline 244
; 		    else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L3
X91:
	lds R24,_audio_source_max
	cpi R24,7
	brne L3
X92:
	.dbline 244
	.dbline 245
; 		 	  	 source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 246
; 			  	 }
	.dbline 247
; 		 	}
	.dbline 248
; 		 break;
	xjmp L3
L2:
	.dbline 251
; //Ali-Add End
; 	default:
; 			NOP();
	nop
	.dbline 252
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
	.dbline 258
; }
; 
; /***************************************************************/
; void PROCESS_SOURCE_INCREMENT(void)
; //Ali-Rem {  // ANALOG - AES75 - AES110 - SDI1/2 - SDI3/4 - ASSIGNS - ANALOG
; {  // ANALOG - AES75 - AES110 - SDI1/2 - SDI3/4 - SDI5/6 - SDI7/8 - ASSIGNS - ANALOG //Ali-Add
	.dbline 259
;  if (mode != MODE5){
	lds R24,_mode
	cpi R24,5
	brne X213
	xjmp L125
X213:
X115:
	.dbline 259
	.dbline 260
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
	.dbline 262
;  	 case ANALOG:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L131
X124:
	.dbline 262
	.dbline 263
; 		 	source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 264
; 			}
	xjmp L126
L131:
	.dbline 265
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L133
X125:
	.dbline 265
	.dbline 266
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 267
; 			}
	xjmp L126
L133:
	.dbline 269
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
	.dbline 269
	.dbline 270
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 271
; 			  }
	xjmp L126
L135:
	.dbline 273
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
	.dbline 273
	.dbline 274
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 275
; 			  }
	xjmp L126
L137:
	.dbline 277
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
	.dbline 277
	.dbline 278
; 		 	  source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 279
; 			  }
	xjmp L126
L139:
	.dbline 280
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L141
X132:
	lds R24,_audio_source_max
	cpi R24,7
	brne L141
X133:
	.dbline 280
	.dbline 281
; 		 	  source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 282
; 			  }
	xjmp L126
L141:
	.dbline 284
; //Ali-Add End			  
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L143
X134:
	.dbline 284
	.dbline 285
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 286
; 			  }
	xjmp L126
L143:
	.dbline 288
; 		 else
; 		 	 source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 289
; 		 break;
	xjmp L126
L145:
	.dbline 292
; 
; 	 case AES75:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L146
X135:
	.dbline 292
	.dbline 293
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 294
; 			}
	xjmp L126
L146:
	.dbline 296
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
	.dbline 296
	.dbline 297
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 298
; 			  }
	xjmp L126
L148:
	.dbline 300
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
	.dbline 300
	.dbline 301
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 302
; 			  }
	xjmp L126
L150:
	.dbline 304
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
	.dbline 304
	.dbline 305
; 		 	  source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 306
; 			  }
	xjmp L126
L152:
	.dbline 307
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L154
X142:
	lds R24,_audio_source_max
	cpi R24,7
	brne L154
X143:
	.dbline 307
	.dbline 308
; 		 	  source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 309
; 			  }
	xjmp L126
L154:
	.dbline 311
; //Ali-Add End			  
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L156
X144:
	.dbline 311
	.dbline 312
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 313
; 			  }
	xjmp L126
L156:
	.dbline 314
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L158
X145:
	lds R24,_analog_available
	cpi R24,1
	brne L158
X146:
	.dbline 314
	.dbline 315
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 316
; 			  }
	xjmp L126
L158:
	.dbline 318
; 		 else
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 319
; 		 break;
	xjmp L126
L160:
	.dbline 323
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
	.dbline 323
	.dbline 324
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 325
; 			  }
	xjmp L126
L161:
	.dbline 327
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
	.dbline 327
	.dbline 328
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 329
; 			  }
	xjmp L126
L163:
	.dbline 331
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
	.dbline 331
	.dbline 332
; 		 	  source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 333
; 			  }
	xjmp L126
L165:
	.dbline 334
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L167
X153:
	lds R24,_audio_source_max
	cpi R24,7
	brne L167
X154:
	.dbline 334
	.dbline 335
; 		 	  source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 336
; 			  }
	xjmp L126
L167:
	.dbline 338
; //Ali-Add End			  
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L169
X155:
	.dbline 338
	.dbline 339
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 340
; 			  }
	xjmp L126
L169:
	.dbline 341
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L171
X156:
	lds R24,_analog_available
	cpi R24,1
	brne L171
X157:
	.dbline 341
	.dbline 342
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 343
; 			  }
	xjmp L126
L171:
	.dbline 344
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L173
X158:
	.dbline 344
	.dbline 345
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 346
; 			 }
	xjmp L126
L173:
	.dbline 348
; 		 else
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 349
; 		 break;
	xjmp L126
L175:
	.dbline 353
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
	.dbline 353
	.dbline 354
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 355
; 			  }
	xjmp L126
L176:
	.dbline 357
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
	.dbline 357
	.dbline 358
; 		 	  source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 359
; 			  }
	xjmp L126
L178:
	.dbline 360
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L180
X163:
	lds R24,_audio_source_max
	cpi R24,7
	brne L180
X164:
	.dbline 360
	.dbline 361
; 		 	  source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 362
; 			  }
	xjmp L126
L180:
	.dbline 364
; //Ali-Add End			  
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L182
X165:
	.dbline 364
	.dbline 365
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 366
; 			  }
	xjmp L126
L182:
	.dbline 367
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L184
X166:
	lds R24,_analog_available
	cpi R24,1
	brne L184
X167:
	.dbline 367
	.dbline 368
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 369
; 			  }
	xjmp L126
L184:
	.dbline 370
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L186
X168:
	.dbline 370
	.dbline 371
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 372
; 			 }
	xjmp L126
L186:
	.dbline 373
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L188
X169:
	.dbline 373
	.dbline 374
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 375
; 			}
	xjmp L126
L188:
	.dbline 377
; 		 else
; 		 	source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 378
; 		 break;
	xjmp L126
L190:
	.dbline 382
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
	.dbline 382
	.dbline 383
; 		 	  source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 384
; 			  }
	xjmp L126
L191:
	.dbline 385
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L193
X172:
	lds R24,_audio_source_max
	cpi R24,7
	brne L193
X173:
	.dbline 385
	.dbline 386
; 		 	  source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 387
; 			  }
	xjmp L126
L193:
	.dbline 390
; //Ali-Add End			  
; //Ali-Rem		 if (audio_source_min == ASSIGNS){
; 		 else if (audio_source_min == ASSIGNS){ //Ali-Add
	lds R2,_audio_source_min
	tst R2
	brne L195
X174:
	.dbline 390
	.dbline 391
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 392
; 			  }
	xjmp L126
L195:
	.dbline 393
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L197
X175:
	lds R24,_analog_available
	cpi R24,1
	brne L197
X176:
	.dbline 393
	.dbline 394
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 395
; 			  }
	xjmp L126
L197:
	.dbline 396
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L199
X177:
	.dbline 396
	.dbline 397
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 398
; 			 }
	xjmp L126
L199:
	.dbline 399
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L201
X178:
	.dbline 399
	.dbline 400
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 401
; 			}
	xjmp L126
L201:
	.dbline 403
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
	.dbline 403
	.dbline 404
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 405
; 			  }
	xjmp L126
L203:
	.dbline 407
; 		 else
; 		 	source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 408
; 		 break;
	xjmp L126
L205:
	.dbline 412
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
	.dbline 412
	.dbline 413
; 		 	  source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 414
; 			  }
	xjmp L126
L206:
	.dbline 415
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L208
X183:
	.dbline 415
	.dbline 416
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 417
; 			  }
	xjmp L126
L208:
	.dbline 418
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L210
X184:
	lds R24,_analog_available
	cpi R24,1
	brne L210
X185:
	.dbline 418
	.dbline 419
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 420
; 			  }
	xjmp L126
L210:
	.dbline 421
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L212
X186:
	.dbline 421
	.dbline 422
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 423
; 			 }
	xjmp L126
L212:
	.dbline 424
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L214
X187:
	.dbline 424
	.dbline 425
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 426
; 			}
	xjmp L126
L214:
	.dbline 427
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L216
X188:
	lds R24,_audio_source_max
	cpi R24,7
	brne L216
X189:
	.dbline 427
	.dbline 428
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 429
; 			  }
	xjmp L126
L216:
	.dbline 430
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L218
X190:
	lds R24,_audio_source_max
	cpi R24,7
	brne L218
X191:
	.dbline 430
	.dbline 431
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 432
; 			  }
	xjmp L126
L218:
	.dbline 434
; 		 else
; 		 	source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 435
; 		 break;
	xjmp L126
L220:
	.dbline 438
; 
; 	 case SDI78:
; 		 if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L221
X192:
	.dbline 438
	.dbline 439
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 440
; 			  }
	xjmp L126
L221:
	.dbline 441
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L223
X193:
	lds R24,_analog_available
	cpi R24,1
	brne L223
X194:
	.dbline 441
	.dbline 442
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 443
; 			  }
	xjmp L126
L223:
	.dbline 444
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L225
X195:
	.dbline 444
	.dbline 445
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 446
; 			 }
	xjmp L126
L225:
	.dbline 447
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L227
X196:
	.dbline 447
	.dbline 448
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 449
; 			}
	xjmp L126
L227:
	.dbline 450
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L229
X197:
	lds R24,_audio_source_max
	cpi R24,7
	brne L229
X198:
	.dbline 450
	.dbline 451
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 452
; 			  }
	xjmp L126
L229:
	.dbline 453
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L231
X199:
	lds R24,_audio_source_max
	cpi R24,7
	brne L231
X200:
	.dbline 453
	.dbline 454
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 455
; 			  }
	xjmp L126
L231:
	.dbline 456
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L233
X201:
	lds R24,_audio_source_max
	cpi R24,7
	brne L233
X202:
	.dbline 456
	.dbline 457
; 		 	  source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 458
; 			  }
	xjmp L126
L233:
	.dbline 460
; 		 else
; 		 	source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 461
; 		 break;
	xjmp L126
L235:
	.dbline 465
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
	.dbline 465
	.dbline 466
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 467
; 			  }
	xjmp L126
L236:
	.dbline 468
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L238
X205:
	.dbline 468
	.dbline 469
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 470
; 			 }
	xjmp L126
L238:
	.dbline 471
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L240
X206:
	.dbline 471
	.dbline 472
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 473
; 			}
	xjmp L126
L240:
	.dbline 475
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
	.dbline 475
	.dbline 476
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 477
; 			  }
	xjmp L126
L242:
	.dbline 479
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
	.dbline 479
	.dbline 480
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 481
; 			  }
	xjmp L126
L244:
	.dbline 483
; 		 else 
; 		 	source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 484
; 		 break;
	xjmp L126
L127:
	.dbline 487
; 		 
; 	 default:
; 			NOP();
	nop
	.dbline 488
; 			}
	.dbline 489
; 	 }
	xjmp L126
L125:
	.dbline 490
;   else if (mode == MODE5){
	lds R24,_mode
	cpi R24,5
	brne L246
X211:
	.dbline 490
	.dbline 491
;   	 MODE5_SOURCE_INCREMENT();
	xcall _MODE5_SOURCE_INCREMENT
	.dbline 492
; 	 if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L248
X212:
	.dbline 493
; 	 	prologic = NO;		 // IN SETUP 3 PROLOGIC DISABLE IS NO
	clr R2
	sts _prologic,R2
	xjmp L249
L248:
	.dbline 495
; 	 else 
; 	 	prologic = YES;		 
	ldi R24,1
	sts _prologic,R24
L249:
	.dbline 496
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
	.dbline 501
; }
; /*************************************************************/
; void PROCESS_SOURCE_DECREMENT(void)
; //Ali-Rem{  // ANALOG - ASSIGNS - SDI3/4 - SDI1/2 - AES110 - AES75 - ANALOG
; {  // ANALOG - ASSIGNS - SDI7/8 - SDI5/6 - SDI3/4 - SDI1/2 - AES110 - AES75 - ANALOG //Ali-Add
	.dbline 502
;  if (mode != MODE5){
	lds R24,_mode
	cpi R24,5
	brne X323
	xjmp L251
X323:
X221:
	.dbline 502
	.dbline 503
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
	.dbline 505
;  	case ANALOG:
; 		 if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L257
X230:
	.dbline 505
	.dbline 506
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 507
; 			  }
	xjmp L252
L257:
	.dbline 509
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
	.dbline 509
	.dbline 510
; 		 	  source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 511
; 			  }
	xjmp L252
L259:
	.dbline 512
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L261
X233:
	lds R24,_audio_source_max
	cpi R24,7
	brne L261
X234:
	.dbline 512
	.dbline 513
; 		 	  source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 514
; 			  }
	xjmp L252
L261:
	.dbline 517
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
	.dbline 517
	.dbline 518
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 519
; 			  }
	xjmp L252
L263:
	.dbline 521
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
	.dbline 521
	.dbline 522
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 523
; 			  }
	xjmp L252
L265:
	.dbline 524
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L267
X239:
	.dbline 524
	.dbline 525
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 526
; 			}
	xjmp L252
L267:
	.dbline 527
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L269
X240:
	.dbline 527
	.dbline 528
; 		 	source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 529
; 			}
	xjmp L252
L269:
	.dbline 531
; 		 else
; 		 	 source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 532
; 		 break;
	xjmp L252
L271:
	.dbline 535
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
	.dbline 535
	.dbline 536
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 537
; 			  }
	xjmp L252
L272:
	.dbline 538
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L274
X243:
	.dbline 538
	.dbline 539
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 540
; 			  }
	xjmp L252
L274:
	.dbline 542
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
	.dbline 542
	.dbline 543
; 		 	  source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 544
; 			  }
	xjmp L252
L276:
	.dbline 545
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L278
X246:
	lds R24,_audio_source_max
	cpi R24,7
	brne L278
X247:
	.dbline 545
	.dbline 546
; 		 	  source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 547
; 			  }
	xjmp L252
L278:
	.dbline 550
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
	.dbline 550
	.dbline 551
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 552
; 			  }
	xjmp L252
L280:
	.dbline 554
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
	.dbline 554
	.dbline 555
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 556
; 			  }
	xjmp L252
L282:
	.dbline 557
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L284
X252:
	.dbline 557
	.dbline 558
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 559
; 			}
	xjmp L252
L284:
	.dbline 561
; 		 else
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 562
; 		 break;
	xjmp L252
L286:
	.dbline 565
; 	
; 	case AES110:
; 		 if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L287
X253:
	.dbline 565
	.dbline 566
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 567
; 			 }
	xjmp L252
L287:
	.dbline 568
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L289
X254:
	lds R24,_analog_available
	cpi R24,1
	brne L289
X255:
	.dbline 568
	.dbline 569
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 570
; 			  }
	xjmp L252
L289:
	.dbline 571
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L291
X256:
	.dbline 571
	.dbline 572
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 573
; 			  }
	xjmp L252
L291:
	.dbline 575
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
	.dbline 575
	.dbline 576
; 		 	  source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 577
; 			  }
	xjmp L252
L293:
	.dbline 578
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L295
X259:
	lds R24,_audio_source_max
	cpi R24,7
	brne L295
X260:
	.dbline 578
	.dbline 579
; 		 	  source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 580
; 			  }
	xjmp L252
L295:
	.dbline 583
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
	.dbline 583
	.dbline 584
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 585
; 			  }
	xjmp L252
L297:
	.dbline 587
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
	.dbline 587
	.dbline 588
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 589
; 			  }
	xjmp L252
L299:
	.dbline 591
; 		 else
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 592
; 		 break;
	xjmp L252
L301:
	.dbline 595
; 
; 	case SDI12:
; 		 if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L302
X265:
	.dbline 595
	.dbline 596
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 597
; 			}
	xjmp L252
L302:
	.dbline 598
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L304
X266:
	.dbline 598
	.dbline 599
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 600
; 			 }
	xjmp L252
L304:
	.dbline 601
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L306
X267:
	lds R24,_analog_available
	cpi R24,1
	brne L306
X268:
	.dbline 601
	.dbline 602
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 603
; 			  }
	xjmp L252
L306:
	.dbline 604
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L308
X269:
	.dbline 604
	.dbline 605
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 606
; 			  }
	xjmp L252
L308:
	.dbline 608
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
	.dbline 608
	.dbline 609
; 		 	  source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 610
; 			  }
	xjmp L252
L310:
	.dbline 611
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L312
X272:
	lds R24,_audio_source_max
	cpi R24,7
	brne L312
X273:
	.dbline 611
	.dbline 612
; 		 	  source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 613
; 			  }
	xjmp L252
L312:
	.dbline 616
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
	.dbline 616
	.dbline 617
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 618
; 			  }
	xjmp L252
L314:
	.dbline 620
; 		 else
; 		 	source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 621
; 		 break;
	xjmp L252
L316:
	.dbline 625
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
	.dbline 625
	.dbline 626
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 627
; 			  }
	xjmp L252
L317:
	.dbline 628
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L319
X278:
	.dbline 628
	.dbline 629
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 630
; 			}
	xjmp L252
L319:
	.dbline 631
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L321
X279:
	.dbline 631
	.dbline 632
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 633
; 			 }
	xjmp L252
L321:
	.dbline 634
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L323
X280:
	lds R24,_analog_available
	cpi R24,1
	brne L323
X281:
	.dbline 634
	.dbline 635
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 636
; 			  }
	xjmp L252
L323:
	.dbline 637
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L325
X282:
	.dbline 637
	.dbline 638
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 639
; 			  }
	xjmp L252
L325:
	.dbline 641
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
	.dbline 641
	.dbline 642
; 		 	  source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 643
; 			  }
	xjmp L252
L327:
	.dbline 644
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L329
X285:
	lds R24,_audio_source_max
	cpi R24,7
	brne L329
X286:
	.dbline 644
	.dbline 645
; 		 	  source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 646
; 			  }
	xjmp L252
L329:
	.dbline 649
; //Ali-Add End
; 		 else
; 		 	source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 650
; 		 break;
	xjmp L252
L331:
	.dbline 654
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
	.dbline 654
	.dbline 655
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 656
; 			  }
	xjmp L252
L332:
	.dbline 657
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L334
X289:
	lds R24,_audio_source_max
	cpi R24,7
	brne L334
X290:
	.dbline 657
	.dbline 658
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 659
; 			  }
	xjmp L252
L334:
	.dbline 660
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L336
X291:
	.dbline 660
	.dbline 661
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 662
; 			}
	xjmp L252
L336:
	.dbline 663
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L338
X292:
	.dbline 663
	.dbline 664
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 665
; 			 }
	xjmp L252
L338:
	.dbline 666
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L340
X293:
	lds R24,_analog_available
	cpi R24,1
	brne L340
X294:
	.dbline 666
	.dbline 667
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 668
; 			  }
	xjmp L252
L340:
	.dbline 669
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L342
X295:
	.dbline 669
	.dbline 670
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 671
; 			  }
	xjmp L252
L342:
	.dbline 672
; 		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi78_enabled
	cpi R24,1
	brne L344
X296:
	lds R24,_audio_source_max
	cpi R24,7
	brne L344
X297:
	.dbline 672
	.dbline 673
; 		 	  source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 674
; 			  }
	xjmp L252
L344:
	.dbline 676
; 		 else
; 		 	source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 677
; 		 break;
	xjmp L252
L346:
	.dbline 680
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
	.dbline 680
	.dbline 681
; 		 	  source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 682
; 			  }
	xjmp L252
L347:
	.dbline 683
; 		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi34_enabled
	cpi R24,1
	brne L349
X300:
	lds R24,_audio_source_max
	cpi R24,7
	brne L349
X301:
	.dbline 683
	.dbline 684
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 685
; 			  }
	xjmp L252
L349:
	.dbline 686
; 		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi12_enabled
	cpi R24,1
	brne L351
X302:
	lds R24,_audio_source_max
	cpi R24,7
	brne L351
X303:
	.dbline 686
	.dbline 687
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 688
; 			  }
	xjmp L252
L351:
	.dbline 689
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L353
X304:
	.dbline 689
	.dbline 690
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 691
; 			}
	xjmp L252
L353:
	.dbline 692
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L355
X305:
	.dbline 692
	.dbline 693
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 694
; 			 }
	xjmp L252
L355:
	.dbline 695
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L357
X306:
	lds R24,_analog_available
	cpi R24,1
	brne L357
X307:
	.dbline 695
	.dbline 696
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 697
; 			  }
	xjmp L252
L357:
	.dbline 698
; 		 else if (audio_source_min == ASSIGNS){
	lds R2,_audio_source_min
	tst R2
	brne L359
X308:
	.dbline 698
	.dbline 699
; 		 	  source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 700
; 			  }
	xjmp L252
L359:
	.dbline 702
; 		 else
; 		 	source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 703
; 		 break;
	xjmp L252
L361:
	.dbline 708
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
	.dbline 708
	.dbline 709
; 		 	  source = SDI78;
	ldi R24,7
	sts _source,R24
	.dbline 710
; 			  }
	xjmp L252
L362:
	.dbline 711
; 		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
	lds R24,_sdi56_enabled
	cpi R24,1
	brne L364
X311:
	lds R24,_audio_source_max
	cpi R24,7
	brne L364
X312:
	.dbline 711
	.dbline 712
; 		 	  source = SDI56;
	ldi R24,6
	sts _source,R24
	.dbline 713
; 			  }
	xjmp L252
L364:
	.dbline 716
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
	.dbline 716
	.dbline 717
; 		 	  source = SDI34;
	ldi R24,5
	sts _source,R24
	.dbline 718
; 			  }
	xjmp L252
L366:
	.dbline 720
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
	.dbline 720
	.dbline 721
; 		 	  source = SDI12;
	ldi R24,4
	sts _source,R24
	.dbline 722
; 			  }
	xjmp L252
L368:
	.dbline 723
; 		 else if (aes110_enabled == YES){
	lds R24,_aes110_enabled
	cpi R24,1
	brne L370
X317:
	.dbline 723
	.dbline 724
; 		 	source = AES110;
	ldi R24,2
	sts _source,R24
	.dbline 725
; 			}
	xjmp L252
L370:
	.dbline 726
; 		 else if (aes75_enabled == YES){
	lds R24,_aes75_enabled
	cpi R24,1
	brne L372
X318:
	.dbline 726
	.dbline 727
; 		 	 source = AES75;
	ldi R24,1
	sts _source,R24
	.dbline 728
; 			 }
	xjmp L252
L372:
	.dbline 729
; 		 else if ((analog_enabled == YES) && (analog_available == YES)){
	lds R24,_analog_enabled
	cpi R24,1
	brne L374
X319:
	lds R24,_analog_available
	cpi R24,1
	brne L374
X320:
	.dbline 729
	.dbline 730
; 		 	  source = ANALOG;
	ldi R24,3
	sts _source,R24
	.dbline 731
; 			  }
	xjmp L252
L374:
	.dbline 733
; 		 else 
; 		 	source = ASSIGNS;
	clr R2
	sts _source,R2
	.dbline 734
; 		 break;
	xjmp L252
L253:
	.dbline 737
; 		 
; 	default:
; 			NOP();
	nop
	.dbline 738
; 			}
	.dbline 739
; 	}
	xjmp L252
L251:
	.dbline 741
; 
;   else if (mode == MODE5){
	lds R24,_mode
	cpi R24,5
	brne L376
X321:
	.dbline 741
	.dbline 742
;   	 MODE5_SOURCE_DECREMENT();
	xcall _MODE5_SOURCE_DECREMENT
	.dbline 743
; 	 if (mode5_setup == SET3)
	lds R24,_mode5_setup
	cpi R24,3
	brne L378
X322:
	.dbline 744
; 	 	prologic = NO;		 // IN SETUP 3 PROLOGIC DISABLE IS NO
	clr R2
	sts _prologic,R2
	xjmp L379
L378:
	.dbline 746
; 	 else 
; 	 	prologic = YES;		 
	ldi R24,1
	sts _prologic,R24
L379:
	.dbline 747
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
