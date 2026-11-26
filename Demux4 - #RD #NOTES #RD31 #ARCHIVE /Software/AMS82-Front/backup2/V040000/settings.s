	.module settings.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\AMS82\Front\V040000\settings.c
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AMS82\Front\V040000\settings.c
_output4_settings::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AMS82\Front\V040000\settings.c
	.dbsym e output4_settings _output4_settings c
_cal_level::
	.blkb 1
	.area idata
	.byte 41
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AMS82\Front\V040000\settings.c
	.dbsym e cal_level _cal_level c
_cal_hundreds::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AMS82\Front\V040000\settings.c
	.dbsym e cal_hundreds _cal_hundreds c
_cal_tens::
	.blkb 1
	.area idata
	.byte 4
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AMS82\Front\V040000\settings.c
	.dbsym e cal_tens _cal_tens c
_cal_ones::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AMS82\Front\V040000\settings.c
	.dbsym e cal_ones _cal_ones c
_output4_setup::
	.blkb 2
	.area idata
	.byte 'O,'u
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AMS82\Front\V040000\settings.c
	.blkb 2
	.area idata
	.byte 't,52
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AMS82\Front\V040000\settings.c
	.blkb 2
	.area idata
	.byte 32,'I
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AMS82\Front\V040000\settings.c
	.blkb 2
	.area idata
	.byte 'n,52
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AMS82\Front\V040000\settings.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AMS82\Front\V040000\settings.c
	.dbsym e output4_setup _output4_setup A[9:9]c
_cal_setup::
	.blkb 2
	.area idata
	.byte 'C,'a
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AMS82\Front\V040000\settings.c
	.blkb 2
	.area idata
	.byte 'l,32
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AMS82\Front\V040000\settings.c
	.blkb 2
	.area idata
	.byte 32,32
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AMS82\Front\V040000\settings.c
	.blkb 2
	.area idata
	.byte 'd,'B
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AMS82\Front\V040000\settings.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AMS82\Front\V040000\settings.c
	.dbsym e cal_setup _cal_setup A[9:9]c
_dialnorm_setup::
	.blkb 2
	.area idata
	.byte 'D,'n
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AMS82\Front\V040000\settings.c
	.blkb 2
	.area idata
	.byte 32,32
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AMS82\Front\V040000\settings.c
	.blkb 2
	.area idata
	.byte 'E,'n
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AMS82\Front\V040000\settings.c
	.blkb 2
	.area idata
	.byte 'b,'d
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AMS82\Front\V040000\settings.c
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AMS82\Front\V040000\settings.c
	.dbsym e dialnorm_setup _dialnorm_setup A[9:9]c
_dialnorm_settings::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\AMS82\Front\V040000\settings.c
	.dbsym e dialnorm_settings _dialnorm_settings c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\AMS82\Front\V040000\settings.c
	.dbfunc e PROCESS_DIALNORM_SETTINGS_INFORMATION _PROCESS_DIALNORM_SETTINGS_INFORMATION fV
	.even
_PROCESS_DIALNORM_SETTINGS_INFORMATION::
	.dbline -1
	.dbline 33
; #include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
; #include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.
; #include <eeprom.h>		//The EEPROM read and write functions
; #include "AMS82.h"
; 
; #define CAL_MAX		   	     	 51
; #define CAL_MIN 		   		 39
; #define CAL_START_UP			 41
; #define CAL_HUND_START			 0
; #define CAL_TENS_START			 4
; #define CAL_ONES_START			 1
; 
; #define Cal_Offset			 5
; #define Cal_Number_Offset	 6
; #define Dialnorm_Offset		 4
; #define Off_Offset			 2
; 
; #define Volume_Max		   	     76
; 
; unsigned char output4_settings = IN4;
; unsigned char cal_level = CAL_START_UP, cal_hundreds = CAL_HUND_START, cal_tens = CAL_TENS_START, cal_ones = CAL_ONES_START;
; char output4_setup[] = {chO, chu, cht, NO4, SPACE, chI, chn, NO4, NULL};
; char cal_setup[] = {chC, cha, chl, SPACE, SPACE, SPACE, chd, chB, NULL};
; char dialnorm_setup[] = {chD, chn, SPACE, SPACE, chE, chn, chb, chd, NULL};
; unsigned char dialnorm_settings = YES;
; 
; void PROCESS_DIALNORM_SETTINGS_INFORMATION(void);
; void PROCESS_OUTPUT4_INFORMATION(void);
; void PROCESS_CALIBRATION_INFORMATION(void);
; 
; /*************************************************************/
; void PROCESS_DIALNORM_SETTINGS_INFORMATION(void)
; {
	.dbline 34
;  if (dialnorm_settings == YES){
	lds R24,_dialnorm_settings
	cpi R24,1
	brne L2
X0:
	.dbline 34
	.dbline 35
;  	*(dialnorm_setup + Dialnorm_Offset + 0) = chE;
	ldi R24,69
	sts _dialnorm_setup+4,R24
	.dbline 36
; 	*(dialnorm_setup + Dialnorm_Offset + 1) = chn;
	ldi R24,110
	sts _dialnorm_setup+4+1,R24
	.dbline 37
;  	*(dialnorm_setup + Dialnorm_Offset + 2) = chb;
	ldi R24,98
	sts _dialnorm_setup+4+2,R24
	.dbline 38
;  	*(dialnorm_setup + Dialnorm_Offset + 3) = chd;
	ldi R24,100
	sts _dialnorm_setup+4+3,R24
	.dbline 39
; 	}
	xjmp L3
L2:
	.dbline 41
;  //else if (dialnorm_settings == NO){
;  else{
	.dbline 42
;     dialnorm_settings = NO;
	clr R2
	sts _dialnorm_settings,R2
	.dbline 43
; 	*(dialnorm_setup + Dialnorm_Offset + 0) = chD;
	ldi R24,68
	sts _dialnorm_setup+4,R24
	.dbline 44
; 	*(dialnorm_setup + Dialnorm_Offset + 1) = chs;
	ldi R24,115
	sts _dialnorm_setup+4+1,R24
	.dbline 45
;  	*(dialnorm_setup + Dialnorm_Offset + 2) = chb;
	ldi R24,98
	sts _dialnorm_setup+4+2,R24
	.dbline 46
;  	*(dialnorm_setup + Dialnorm_Offset + 3) = chd;
	ldi R24,100
	sts _dialnorm_setup+4+3,R24
	.dbline 47
; 	}
L3:
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e PROCESS_OUTPUT4_INFORMATION _PROCESS_OUTPUT4_INFORMATION fV
	.even
_PROCESS_OUTPUT4_INFORMATION::
	.dbline -1
	.dbline 51
; }
; /*************************************************************/
; void PROCESS_OUTPUT4_INFORMATION(void)
; {
	.dbline 52
;  if (output4_settings == MON){
	lds R24,_output4_settings
	cpi R24,1
	brne L19
X1:
	.dbline 52
	.dbline 53
;  	*(output4_setup + Dialnorm_Offset + 0) = SPACE;
	ldi R24,32
	sts _output4_setup+4,R24
	.dbline 54
; 	*(output4_setup + Dialnorm_Offset + 1) = chM;
	ldi R24,77
	sts _output4_setup+4+1,R24
	.dbline 55
;  	*(output4_setup + Dialnorm_Offset + 2) = cho;
	ldi R24,111
	sts _output4_setup+4+2,R24
	.dbline 56
;  	*(output4_setup + Dialnorm_Offset + 3) = chn;
	ldi R24,110
	sts _output4_setup+4+3,R24
	.dbline 57
; 	}
	xjmp L20
L19:
	.dbline 59
;  //else if (dialnorm_settings == NO){
;  else{
	.dbline 60
;  	output4_settings = IN4;
	clr R2
	sts _output4_settings,R2
	.dbline 61
; 	*(output4_setup + Dialnorm_Offset + 0) = SPACE;
	ldi R24,32
	sts _output4_setup+4,R24
	.dbline 62
; 	*(output4_setup + Dialnorm_Offset + 1) = chI;
	ldi R24,73
	sts _output4_setup+4+1,R24
	.dbline 63
;  	*(output4_setup + Dialnorm_Offset + 2) = chn;
	ldi R24,110
	sts _output4_setup+4+2,R24
	.dbline 64
;  	*(output4_setup + Dialnorm_Offset + 3) = NO4;
	ldi R24,52
	sts _output4_setup+4+3,R24
	.dbline 65
; 	}
L20:
	.dbline -2
L18:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e PROCESS_CALIBRATION_INFORMATION _PROCESS_CALIBRATION_INFORMATION fV
	.area  func_lit(rom, con, rel)
L367:
	.word `L63
	.word `L67
	.word `L71
	.word `L75
	.word `L79
	.word `L83
	.word `L87
	.word `L91
	.word `L95
	.word `L99
	.word `L103
	.word `L107
	.word `L111
	.word `L115
	.word `L119
	.word `L123
	.word `L127
	.word `L131
	.word `L135
	.word `L139
	.word `L143
	.word `L147
	.word `L151
	.word `L155
	.word `L159
	.word `L163
	.word `L167
	.word `L171
	.word `L175
	.word `L179
	.word `L183
	.word `L187
	.word `L191
	.word `L195
	.word `L199
	.word `L203
	.word `L207
	.word `L211
	.word `L215
	.word `L219
	.word `L223
	.word `L227
	.word `L231
	.word `L235
	.word `L239
	.word `L243
	.word `L247
	.word `L251
	.word `L255
	.word `L259
	.word `L263
	.word `L267
	.word `L271
	.word `L275
	.word `L279
	.word `L283
	.word `L287
	.word `L291
	.word `L295
	.word `L299
	.word `L303
	.word `L307
	.word `L311
	.word `L315
	.word `L319
	.word `L323
	.word `L327
	.word `L331
	.word `L335
	.word `L339
	.word `L343
	.word `L347
	.word `L351
	.word `L355
	.word `L359
	.word `L363
	.area text(rom, con, rel)
	.even
_PROCESS_CALIBRATION_INFORMATION::
	xcall push_xgset300C
	.dbline -1
	.dbline 69
; }
; /*************************************************************/
; void PROCESS_CALIBRATION_INFORMATION(void)
; {
	.dbline 71
;   
;  cal_hundreds = cal_level/100;
	ldi R17,100
	lds R16,_cal_level
	xcall div8u
	sts _cal_hundreds,R16
	.dbline 72
;  cal_tens = ((cal_level/10) - (cal_hundreds*10));
	mov R2,R16
	ldi R24,10
	mul R24,R2
	movw R2,R0
	ldi R17,10
	lds R16,_cal_level
	xcall div8u
	mov R4,R16
	sub R4,R2
	sts _cal_tens,R4
	.dbline 73
;  cal_ones = cal_level - ((cal_level/10)*10);
	lds R2,_cal_level
	ldi R17,10
	mov R16,R2
	xcall div8u
	ldi R24,10
	mul R24,R16
	sub R2,R0
	sts _cal_ones,R2
	.dbline 77
; 
;  //*(cal_setup + dB_Offset) = chd;
;  //*(cal_setup + dB_Offset + 1) = chB;
;  *(cal_setup + Off_Offset + 1) = SPACE; 
	ldi R24,32
	sts _cal_setup+2+1,R24
	.dbline 78
;  *(cal_setup + Off_Offset + 2) = SPACE;
	sts _cal_setup+2+2,R24
	.dbline 79
;  *(cal_setup + Off_Offset + 3) = SPACE;
	sts _cal_setup+2+3,R24
	.dbline 81
; 				 
;  if (cal_level == 0){
	lds R2,_cal_level
	tst R2
	brne L42
X2:
	.dbline 81
	.dbline 82
;  	*(cal_setup + Off_Offset + 1) = chO;
	ldi R24,79
	sts _cal_setup+2+1,R24
	.dbline 83
; 	*(cal_setup + Off_Offset + 2) = chF;
	ldi R24,70
	sts _cal_setup+2+2,R24
	.dbline 84
; 	*(cal_setup + Off_Offset + 3) = chF;
	sts _cal_setup+2+3,R24
	.dbline 87
; 	//*(cal_setup + dB_Offset) = SPACE;
;  	//*(cal_setup + dB_Offset + 1) = SPACE;
;  	}
	xjmp L43
L42:
	.dbline 88
;  else if ((cal_level > 0) && (cal_level <= 60)){
	lds R2,_cal_level
	ldi R24,0
	cp R24,R2
	brsh L50
X3:
	ldi R24,60
	cp R24,R2
	brlo L50
X4:
	.dbline 88
	.dbline 89
;  	*(cal_setup + Cal_Offset) = DASH;
	ldi R24,45
	sts _cal_setup+5,R24
	.dbline 90
; 	}
	xjmp L51
L50:
	.dbline 91
;  else if (cal_level == 61){
	lds R24,_cal_level
	cpi R24,61
	brne L53
X5:
	.dbline 91
	.dbline 92
;  	*(cal_setup + Cal_Offset) = SPACE;
	ldi R24,32
	sts _cal_setup+5,R24
	.dbline 93
; 	}
	xjmp L54
L53:
	.dbline 94
;  else if ((cal_level > 61) && (cal_level <= Volume_Max)){
	lds R10,_cal_level
	ldi R24,61
	cp R24,R10
	brsh L56
X6:
	ldi R24,76
	cp R24,R10
	brlo L56
X7:
	.dbline 94
	.dbline 95
;  	*(cal_setup + Cal_Offset) = PLUS;
	ldi R24,43
	sts _cal_setup+5,R24
	.dbline 96
; 	}
	xjmp L57
L56:
	.dbline 97
;  else{
	.dbline 98
;  	  cal_level = 41;
	ldi R24,41
	sts _cal_level,R24
	.dbline 99
; 	  *(cal_setup + Cal_Offset) = DASH;
	ldi R24,45
	sts _cal_setup+5,R24
	.dbline 100
; 	  }
L57:
L54:
L51:
L43:
	.dbline 102
; 	  
;  switch(cal_level){
	lds R20,_cal_level
	clr R21
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	brge X11
	xjmp L61
X11:
X8:
	ldi R24,76
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge X12
	xjmp L61
X12:
X9:
	ldi R24,<L367
	ldi R25,>L367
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
X10:
	.dbfile C:\Ali\Projects\AMS82\Front\V040000\settings.c
	.dbline 102
	.dbline 104
;  	default:
; 		;
	.dbline 105
; 		break;
L63:
	.dbline 107
; 	case 1:	  		   		// -60.0
; 		*(cal_setup + Cal_Number_Offset) = NO6;
	ldi R24,54
	sts _cal_setup+6,R24
	.dbline 108
; 		*(cal_setup + Cal_Number_Offset + 1) = NO0;
	ldi R24,48
	sts _cal_setup+6+1,R24
	.dbline 109
; 		break;
	xjmp L61
L67:
	.dbline 111
; 	case 2:	  	  			// -59.0
; 		*(cal_setup + Cal_Number_Offset) = NO5;
	ldi R24,53
	sts _cal_setup+6,R24
	.dbline 112
; 		*(cal_setup + Cal_Number_Offset + 1) = NO9;
	ldi R24,57
	sts _cal_setup+6+1,R24
	.dbline 113
; 		break;
	xjmp L61
L71:
	.dbline 115
; 	case 3:	  	  			// -58.0
; 		*(cal_setup + Cal_Number_Offset) = NO5;
	ldi R24,53
	sts _cal_setup+6,R24
	.dbline 116
; 		*(cal_setup + Cal_Number_Offset + 1) = NO8;
	ldi R24,56
	sts _cal_setup+6+1,R24
	.dbline 117
; 		break;
	xjmp L61
L75:
	.dbline 119
; 	case 4:	  	  			// -57.0
; 		*(cal_setup + Cal_Number_Offset) = NO5;
	ldi R24,53
	sts _cal_setup+6,R24
	.dbline 120
; 		*(cal_setup + Cal_Number_Offset + 1) = NO7;
	ldi R24,55
	sts _cal_setup+6+1,R24
	.dbline 121
; 		break;
	xjmp L61
L79:
	.dbline 123
; 	case 5:	  	  			// -56.0
; 		*(cal_setup + Cal_Number_Offset) = NO5;
	ldi R24,53
	sts _cal_setup+6,R24
	.dbline 124
; 		*(cal_setup + Cal_Number_Offset + 1) = NO6;
	ldi R24,54
	sts _cal_setup+6+1,R24
	.dbline 125
; 		break;
	xjmp L61
L83:
	.dbline 127
; 	case 6:	  	  		// -55.0
; 		*(cal_setup + Cal_Number_Offset) = NO5;
	ldi R24,53
	sts _cal_setup+6,R24
	.dbline 128
; 		*(cal_setup + Cal_Number_Offset + 1) = NO5;
	sts _cal_setup+6+1,R24
	.dbline 129
; 		break;
	xjmp L61
L87:
	.dbline 131
; 	case 7:	  	  		// -54.0
; 		*(cal_setup + Cal_Number_Offset) = NO5;
	ldi R24,53
	sts _cal_setup+6,R24
	.dbline 132
; 		*(cal_setup + Cal_Number_Offset + 1) = NO4;
	ldi R24,52
	sts _cal_setup+6+1,R24
	.dbline 133
; 		break;
	xjmp L61
L91:
	.dbline 135
; 	case 8:	  	  		// -53.0
; 		*(cal_setup + Cal_Number_Offset) = NO5;
	ldi R24,53
	sts _cal_setup+6,R24
	.dbline 136
; 		*(cal_setup + Cal_Number_Offset + 1) = NO3;
	ldi R24,51
	sts _cal_setup+6+1,R24
	.dbline 137
; 		break;
	xjmp L61
L95:
	.dbline 139
; 	case 9:	  	  		// -52.0
; 		*(cal_setup + Cal_Number_Offset) = NO5;
	ldi R24,53
	sts _cal_setup+6,R24
	.dbline 140
; 		*(cal_setup + Cal_Number_Offset + 1) = NO2;
	ldi R24,50
	sts _cal_setup+6+1,R24
	.dbline 141
; 		break;
	xjmp L61
L99:
	.dbline 143
; 	case 10:	  	  		// -51.0
; 		*(cal_setup + Cal_Number_Offset) = NO5;
	ldi R24,53
	sts _cal_setup+6,R24
	.dbline 144
; 		*(cal_setup + Cal_Number_Offset + 1) = NO1;
	ldi R24,49
	sts _cal_setup+6+1,R24
	.dbline 145
; 		break;
	xjmp L61
L103:
	.dbline 147
; 	case 11:	  	  		// -50.0
; 		*(cal_setup + Cal_Number_Offset) = NO5;
	ldi R24,53
	sts _cal_setup+6,R24
	.dbline 148
; 		*(cal_setup + Cal_Number_Offset + 1) = NO0;
	ldi R24,48
	sts _cal_setup+6+1,R24
	.dbline 149
; 		break;
	xjmp L61
L107:
	.dbline 151
; 	case 12:	  	  		// -49.0
; 		*(cal_setup + Cal_Number_Offset) = NO4;
	ldi R24,52
	sts _cal_setup+6,R24
	.dbline 152
; 		*(cal_setup + Cal_Number_Offset + 1) = NO9;
	ldi R24,57
	sts _cal_setup+6+1,R24
	.dbline 153
; 		break;
	xjmp L61
L111:
	.dbline 155
; 	case 13:	  	  		// -48.0
; 		*(cal_setup + Cal_Number_Offset) = NO4;
	ldi R24,52
	sts _cal_setup+6,R24
	.dbline 156
; 		*(cal_setup + Cal_Number_Offset + 1) = NO8;
	ldi R24,56
	sts _cal_setup+6+1,R24
	.dbline 157
; 		break;
	xjmp L61
L115:
	.dbline 159
; 	case 14:  	  			// -47.0
; 		*(cal_setup + Cal_Number_Offset) = NO4;
	ldi R24,52
	sts _cal_setup+6,R24
	.dbline 160
; 		*(cal_setup + Cal_Number_Offset + 1) = NO7;
	ldi R24,55
	sts _cal_setup+6+1,R24
	.dbline 161
; 		break;
	xjmp L61
L119:
	.dbline 163
; 	case 15:  	  			// -46.0
; 		*(cal_setup + Cal_Number_Offset) = NO4;
	ldi R24,52
	sts _cal_setup+6,R24
	.dbline 164
; 		*(cal_setup + Cal_Number_Offset + 1) = NO6;
	ldi R24,54
	sts _cal_setup+6+1,R24
	.dbline 165
; 		break;
	xjmp L61
L123:
	.dbline 167
; 	case 16:	  	  		// -45.0
; 		*(cal_setup + Cal_Number_Offset) = NO4;
	ldi R24,52
	sts _cal_setup+6,R24
	.dbline 168
; 		*(cal_setup + Cal_Number_Offset + 1) = NO5;
	ldi R24,53
	sts _cal_setup+6+1,R24
	.dbline 169
; 		break;
	xjmp L61
L127:
	.dbline 171
; 	case 17:	  	  		// -44.0
; 		*(cal_setup + Cal_Number_Offset) = NO4;
	ldi R24,52
	sts _cal_setup+6,R24
	.dbline 172
; 		*(cal_setup + Cal_Number_Offset + 1) = NO4;
	sts _cal_setup+6+1,R24
	.dbline 173
; 		break;
	xjmp L61
L131:
	.dbline 175
; 	case 18:	  	  		// -43.0
; 		*(cal_setup + Cal_Number_Offset) = NO4;
	ldi R24,52
	sts _cal_setup+6,R24
	.dbline 176
; 		*(cal_setup + Cal_Number_Offset + 1) = NO3;
	ldi R24,51
	sts _cal_setup+6+1,R24
	.dbline 177
; 		break;
	xjmp L61
L135:
	.dbline 179
; 	case 19:	  	  		// -42.0
; 		*(cal_setup + Cal_Number_Offset) = NO4;
	ldi R24,52
	sts _cal_setup+6,R24
	.dbline 180
; 		*(cal_setup + Cal_Number_Offset + 1) = NO2;
	ldi R24,50
	sts _cal_setup+6+1,R24
	.dbline 181
; 		break;
	xjmp L61
L139:
	.dbline 183
; 	case 20:	  	  		// -41.0
; 		*(cal_setup + Cal_Number_Offset) = NO4;
	ldi R24,52
	sts _cal_setup+6,R24
	.dbline 184
; 		*(cal_setup + Cal_Number_Offset + 1) = NO1;
	ldi R24,49
	sts _cal_setup+6+1,R24
	.dbline 185
; 		break;
	xjmp L61
L143:
	.dbline 187
; 	case 21:	  	  		// -40.0
; 		*(cal_setup + Cal_Number_Offset) = NO4;
	ldi R24,52
	sts _cal_setup+6,R24
	.dbline 188
; 		*(cal_setup + Cal_Number_Offset + 1) = NO0;
	ldi R24,48
	sts _cal_setup+6+1,R24
	.dbline 189
; 		break;
	xjmp L61
L147:
	.dbline 191
; 	case 22:  	  			// -39.0
; 		*(cal_setup + Cal_Number_Offset) = NO3;
	ldi R24,51
	sts _cal_setup+6,R24
	.dbline 192
; 		*(cal_setup + Cal_Number_Offset + 1) = NO9;
	ldi R24,57
	sts _cal_setup+6+1,R24
	.dbline 193
; 		break;
	xjmp L61
L151:
	.dbline 195
; 	case 23:  	  			// -38.0
; 		*(cal_setup + Cal_Number_Offset) = NO3;
	ldi R24,51
	sts _cal_setup+6,R24
	.dbline 196
; 		*(cal_setup + Cal_Number_Offset + 1) = NO8;
	ldi R24,56
	sts _cal_setup+6+1,R24
	.dbline 197
; 		break;
	xjmp L61
L155:
	.dbline 199
; 	case 24:  	  			// -37.0
; 		*(cal_setup + Cal_Number_Offset) = NO3;
	ldi R24,51
	sts _cal_setup+6,R24
	.dbline 200
; 		*(cal_setup + Cal_Number_Offset + 1) = NO7;
	ldi R24,55
	sts _cal_setup+6+1,R24
	.dbline 201
; 		break;
	xjmp L61
L159:
	.dbline 203
; 	case 25:  	  			// -36.0
; 		*(cal_setup + Cal_Number_Offset) = NO3;
	ldi R24,51
	sts _cal_setup+6,R24
	.dbline 204
; 		*(cal_setup + Cal_Number_Offset + 1) = NO6;
	ldi R24,54
	sts _cal_setup+6+1,R24
	.dbline 205
; 		break;
	xjmp L61
L163:
	.dbline 207
; 	case 26:	  	  		// -35.0
; 		*(cal_setup + Cal_Number_Offset) = NO3;
	ldi R24,51
	sts _cal_setup+6,R24
	.dbline 208
; 		*(cal_setup + Cal_Number_Offset + 1) = NO5;
	ldi R24,53
	sts _cal_setup+6+1,R24
	.dbline 209
; 		break;
	xjmp L61
L167:
	.dbline 211
; 	case 27:	  	  		// -34.0
; 		*(cal_setup + Cal_Number_Offset) = NO3;
	ldi R24,51
	sts _cal_setup+6,R24
	.dbline 212
; 		*(cal_setup + Cal_Number_Offset + 1) = NO4;
	ldi R24,52
	sts _cal_setup+6+1,R24
	.dbline 213
; 		break;
	xjmp L61
L171:
	.dbline 215
; 	case 28:	  	  		// -33.0
; 		*(cal_setup + Cal_Number_Offset) = NO3;
	ldi R24,51
	sts _cal_setup+6,R24
	.dbline 216
; 		*(cal_setup + Cal_Number_Offset + 1) = NO3;
	sts _cal_setup+6+1,R24
	.dbline 217
; 		break;
	xjmp L61
L175:
	.dbline 219
; 	case 29:	  	  		// -32.0
; 		*(cal_setup + Cal_Number_Offset) = NO3;
	ldi R24,51
	sts _cal_setup+6,R24
	.dbline 220
; 		*(cal_setup + Cal_Number_Offset + 1) = NO2;
	ldi R24,50
	sts _cal_setup+6+1,R24
	.dbline 221
; 		break;
	xjmp L61
L179:
	.dbline 223
; 	case 30:	  	  		// -31.0
; 		*(cal_setup + Cal_Number_Offset) = NO3;
	ldi R24,51
	sts _cal_setup+6,R24
	.dbline 224
; 		*(cal_setup + Cal_Number_Offset + 1) = NO1;
	ldi R24,49
	sts _cal_setup+6+1,R24
	.dbline 225
; 		break;
	xjmp L61
L183:
	.dbline 227
; 	case 31:	  	  		// -30.0
; 		*(cal_setup + Cal_Number_Offset) = NO3;
	ldi R24,51
	sts _cal_setup+6,R24
	.dbline 228
; 		*(cal_setup + Cal_Number_Offset + 1) = NO0;
	ldi R24,48
	sts _cal_setup+6+1,R24
	.dbline 229
; 		break;
	xjmp L61
L187:
	.dbline 231
; 	case 32:	  	  		// -29.0
; 		*(cal_setup + Cal_Number_Offset) = NO2;
	ldi R24,50
	sts _cal_setup+6,R24
	.dbline 232
; 		*(cal_setup + Cal_Number_Offset + 1) = NO9;
	ldi R24,57
	sts _cal_setup+6+1,R24
	.dbline 233
; 		break;
	xjmp L61
L191:
	.dbline 235
; 	case 33:	  	  		// -28.0
; 		*(cal_setup + Cal_Number_Offset) = NO2;
	ldi R24,50
	sts _cal_setup+6,R24
	.dbline 236
; 		*(cal_setup + Cal_Number_Offset + 1) = NO8;
	ldi R24,56
	sts _cal_setup+6+1,R24
	.dbline 237
; 		break;
	xjmp L61
L195:
	.dbline 239
; 	case 34:  	  			// -27.0
; 		*(cal_setup + Cal_Number_Offset) = NO2;
	ldi R24,50
	sts _cal_setup+6,R24
	.dbline 240
; 		*(cal_setup + Cal_Number_Offset + 1) = NO7;
	ldi R24,55
	sts _cal_setup+6+1,R24
	.dbline 241
; 		break;
	xjmp L61
L199:
	.dbline 243
; 	case 35:  	  			// -26.0
; 		*(cal_setup + Cal_Number_Offset) = NO2;
	ldi R24,50
	sts _cal_setup+6,R24
	.dbline 244
; 		*(cal_setup + Cal_Number_Offset + 1) = NO6;
	ldi R24,54
	sts _cal_setup+6+1,R24
	.dbline 245
; 		break;
	xjmp L61
L203:
	.dbline 247
; 	case 36:	  	  		// -25.0
; 		*(cal_setup + Cal_Number_Offset) = NO2;
	ldi R24,50
	sts _cal_setup+6,R24
	.dbline 248
; 		*(cal_setup + Cal_Number_Offset + 1) = NO5;
	ldi R24,53
	sts _cal_setup+6+1,R24
	.dbline 249
; 		break;
	xjmp L61
L207:
	.dbline 251
; 	case 37:	  	  		// -24.0
; 		*(cal_setup + Cal_Number_Offset) = NO2;
	ldi R24,50
	sts _cal_setup+6,R24
	.dbline 252
; 		*(cal_setup + Cal_Number_Offset + 1) = NO4;
	ldi R24,52
	sts _cal_setup+6+1,R24
	.dbline 253
; 		break;
	xjmp L61
L211:
	.dbline 255
; 	case 38:	  	  		// -23.0
; 		*(cal_setup + Cal_Number_Offset) = NO2;
	ldi R24,50
	sts _cal_setup+6,R24
	.dbline 256
; 		*(cal_setup + Cal_Number_Offset + 1) = NO3;
	ldi R24,51
	sts _cal_setup+6+1,R24
	.dbline 257
; 		break;
	xjmp L61
L215:
	.dbline 259
; 	case 39:	  	  		// -22.0
; 		*(cal_setup + Cal_Number_Offset) = NO2;
	ldi R24,50
	sts _cal_setup+6,R24
	.dbline 260
; 		*(cal_setup + Cal_Number_Offset + 1) = NO2;
	sts _cal_setup+6+1,R24
	.dbline 261
; 		break;
	xjmp L61
L219:
	.dbline 263
; 	case 40:	  	  		// -21.0
; 		*(cal_setup + Cal_Number_Offset) = NO2;
	ldi R24,50
	sts _cal_setup+6,R24
	.dbline 264
; 		*(cal_setup + Cal_Number_Offset + 1) = NO1;
	ldi R24,49
	sts _cal_setup+6+1,R24
	.dbline 265
; 		break;
	xjmp L61
L223:
	.dbline 267
; 	case 41:	  	  		// -20.0
; 		*(cal_setup + Cal_Number_Offset) = NO2;
	ldi R24,50
	sts _cal_setup+6,R24
	.dbline 268
; 		*(cal_setup + Cal_Number_Offset + 1) = NO0;
	ldi R24,48
	sts _cal_setup+6+1,R24
	.dbline 269
; 		break;
	xjmp L61
L227:
	.dbline 271
; 	case 42:  	  			// -19.0
; 		*(cal_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _cal_setup+6,R24
	.dbline 272
; 		*(cal_setup + Cal_Number_Offset + 1) = NO9;
	ldi R24,57
	sts _cal_setup+6+1,R24
	.dbline 273
; 		break;
	xjmp L61
L231:
	.dbline 275
; 	case 43:  	  			// -18.0
; 		*(cal_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _cal_setup+6,R24
	.dbline 276
; 		*(cal_setup + Cal_Number_Offset + 1) = NO8;
	ldi R24,56
	sts _cal_setup+6+1,R24
	.dbline 277
; 		break;
	xjmp L61
L235:
	.dbline 279
; 	case 44:  	  			// -17.0
; 		*(cal_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _cal_setup+6,R24
	.dbline 280
; 		*(cal_setup + Cal_Number_Offset + 1) = NO7;
	ldi R24,55
	sts _cal_setup+6+1,R24
	.dbline 281
; 		break;
	xjmp L61
L239:
	.dbline 283
; 	case 45:  	  			// -16.0
; 		*(cal_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _cal_setup+6,R24
	.dbline 284
; 		*(cal_setup + Cal_Number_Offset + 1) = NO6;
	ldi R24,54
	sts _cal_setup+6+1,R24
	.dbline 285
; 		break;
	xjmp L61
L243:
	.dbline 287
; 	case 46:	  	  		// -15.0
; 		*(cal_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _cal_setup+6,R24
	.dbline 288
; 		*(cal_setup + Cal_Number_Offset + 1) = NO5;
	ldi R24,53
	sts _cal_setup+6+1,R24
	.dbline 289
; 		break;
	xjmp L61
L247:
	.dbline 291
; 	case 47:	  	  		// -14.0
; 		*(cal_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _cal_setup+6,R24
	.dbline 292
; 		*(cal_setup + Cal_Number_Offset + 1) = NO4;
	ldi R24,52
	sts _cal_setup+6+1,R24
	.dbline 293
; 		break;
	xjmp L61
L251:
	.dbline 295
; 	case 48:	  	  		// -13.0
; 		*(cal_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _cal_setup+6,R24
	.dbline 296
; 		*(cal_setup + Cal_Number_Offset + 1) = NO3;
	ldi R24,51
	sts _cal_setup+6+1,R24
	.dbline 297
; 		break;
	xjmp L61
L255:
	.dbline 299
; 	case 49:	  	  		// -12.0
; 		*(cal_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _cal_setup+6,R24
	.dbline 300
; 		*(cal_setup + Cal_Number_Offset + 1) = NO2;
	ldi R24,50
	sts _cal_setup+6+1,R24
	.dbline 301
; 		break;
	xjmp L61
L259:
	.dbline 303
; 	case 50:	  	  		// -11.0
; 		*(cal_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _cal_setup+6,R24
	.dbline 304
; 		*(cal_setup + Cal_Number_Offset + 1) = NO1;
	sts _cal_setup+6+1,R24
	.dbline 305
; 		break;
	xjmp L61
L263:
	.dbline 307
; 	case 51:	  	  		// -10.0
; 		*(cal_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _cal_setup+6,R24
	.dbline 308
; 		*(cal_setup + Cal_Number_Offset + 1) = NO0;
	ldi R24,48
	sts _cal_setup+6+1,R24
	.dbline 309
; 		break;
	xjmp L61
L267:
	.dbline 311
; 	case 52:	  	  		// -9.0
; 		*(cal_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _cal_setup+6,R24
	.dbline 312
; 		*(cal_setup + Cal_Number_Offset + 1) = NO9;
	ldi R24,57
	sts _cal_setup+6+1,R24
	.dbline 313
; 		break;
	xjmp L61
L271:
	.dbline 315
; 	case 53:	  	  		// -8.0
; 		*(cal_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _cal_setup+6,R24
	.dbline 316
; 		*(cal_setup + Cal_Number_Offset + 1) = NO8;
	ldi R24,56
	sts _cal_setup+6+1,R24
	.dbline 317
; 		break;
	xjmp L61
L275:
	.dbline 319
; 	case 54:  	  			// -7.0
; 		*(cal_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _cal_setup+6,R24
	.dbline 320
; 		*(cal_setup + Cal_Number_Offset + 1) = NO7;
	ldi R24,55
	sts _cal_setup+6+1,R24
	.dbline 321
; 		break;
	xjmp L61
L279:
	.dbline 323
; 	case 55:  	  			// -6.0
; 		*(cal_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _cal_setup+6,R24
	.dbline 324
; 		*(cal_setup + Cal_Number_Offset + 1) = NO6;
	ldi R24,54
	sts _cal_setup+6+1,R24
	.dbline 325
; 		break;
	xjmp L61
L283:
	.dbline 327
; 	case 56:	  	  		// -5.0
; 		*(cal_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _cal_setup+6,R24
	.dbline 328
; 		*(cal_setup + Cal_Number_Offset + 1) = NO5;
	ldi R24,53
	sts _cal_setup+6+1,R24
	.dbline 329
; 		break;
	xjmp L61
L287:
	.dbline 331
; 	case 57:	  	  		// -4.0
; 		*(cal_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _cal_setup+6,R24
	.dbline 332
; 		*(cal_setup + Cal_Number_Offset + 1) = NO4;
	ldi R24,52
	sts _cal_setup+6+1,R24
	.dbline 333
; 		break;
	xjmp L61
L291:
	.dbline 335
; 	case 58:	  	  		// -3.0
; 		*(cal_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _cal_setup+6,R24
	.dbline 336
; 		*(cal_setup + Cal_Number_Offset + 1) = NO3;
	ldi R24,51
	sts _cal_setup+6+1,R24
	.dbline 337
; 		break;
	xjmp L61
L295:
	.dbline 339
; 	case 59:	  	  		// -2.0
; 		*(cal_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _cal_setup+6,R24
	.dbline 340
; 		*(cal_setup + Cal_Number_Offset + 1) = NO2;
	ldi R24,50
	sts _cal_setup+6+1,R24
	.dbline 341
; 		break;
	xjmp L61
L299:
	.dbline 343
; 	case 60:	  	  		// -1.0
; 		*(cal_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _cal_setup+6,R24
	.dbline 344
; 		*(cal_setup + Cal_Number_Offset + 1) = NO1;
	ldi R24,49
	sts _cal_setup+6+1,R24
	.dbline 345
; 		break;
	xjmp L61
L303:
	.dbline 347
; 	case 61:	  	  		// 0.0
; 		*(cal_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _cal_setup+6,R24
	.dbline 348
; 		*(cal_setup + Cal_Number_Offset + 1) = NO0;
	ldi R24,48
	sts _cal_setup+6+1,R24
	.dbline 349
; 		break;
	xjmp L61
L307:
	.dbline 351
; 	case 62:	  	  		// 1.0
; 		*(cal_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _cal_setup+6,R24
	.dbline 352
; 		*(cal_setup + Cal_Number_Offset + 1) = NO1;
	ldi R24,49
	sts _cal_setup+6+1,R24
	.dbline 353
; 		break;
	xjmp L61
L311:
	.dbline 355
; 	case 63:	  	  		// 2.0
; 		*(cal_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _cal_setup+6,R24
	.dbline 356
; 		*(cal_setup + Cal_Number_Offset + 1) = NO2;
	ldi R24,50
	sts _cal_setup+6+1,R24
	.dbline 357
; 		break;
	xjmp L61
L315:
	.dbline 359
; 	case 64:  	  			// 3.0
; 		*(cal_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _cal_setup+6,R24
	.dbline 360
; 		*(cal_setup + Cal_Number_Offset + 1) = NO3;
	ldi R24,51
	sts _cal_setup+6+1,R24
	.dbline 361
; 		break;
	xjmp L61
L319:
	.dbline 363
; 	case 65:  	  			// 4.0
; 		*(cal_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _cal_setup+6,R24
	.dbline 364
; 		*(cal_setup + Cal_Number_Offset + 1) = NO4;
	ldi R24,52
	sts _cal_setup+6+1,R24
	.dbline 365
; 		break;
	xjmp L61
L323:
	.dbline 367
; 	case 66:	  	  		// 5.0
; 		*(cal_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _cal_setup+6,R24
	.dbline 368
; 		*(cal_setup + Cal_Number_Offset + 1) = NO5;
	ldi R24,53
	sts _cal_setup+6+1,R24
	.dbline 369
; 		break;
	xjmp L61
L327:
	.dbline 371
; 	case 67:	  	  		// 6.0
; 		*(cal_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _cal_setup+6,R24
	.dbline 372
; 		*(cal_setup + Cal_Number_Offset + 1) = NO6;
	ldi R24,54
	sts _cal_setup+6+1,R24
	.dbline 373
; 		break;
	xjmp L61
L331:
	.dbline 375
; 	case 68:	  	  		// 7.0
; 		*(cal_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _cal_setup+6,R24
	.dbline 376
; 		*(cal_setup + Cal_Number_Offset + 1) = NO7;
	ldi R24,55
	sts _cal_setup+6+1,R24
	.dbline 377
; 		break;
	xjmp L61
L335:
	.dbline 379
; 	case 69:	  	  		// 8.0
; 		*(cal_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _cal_setup+6,R24
	.dbline 380
; 		*(cal_setup + Cal_Number_Offset + 1) = NO8;
	ldi R24,56
	sts _cal_setup+6+1,R24
	.dbline 381
; 		break;
	xjmp L61
L339:
	.dbline 383
; 	case 70:	  	  		// 9.0
; 		*(cal_setup + Cal_Number_Offset) = SPACE;
	ldi R24,32
	sts _cal_setup+6,R24
	.dbline 384
; 		*(cal_setup + Cal_Number_Offset + 1) = NO9;
	ldi R24,57
	sts _cal_setup+6+1,R24
	.dbline 385
; 		break;
	xjmp L61
L343:
	.dbline 387
; 	case 71:	  	  		// 10.0
; 		*(cal_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _cal_setup+6,R24
	.dbline 388
; 		*(cal_setup + Cal_Number_Offset + 1) = NO0;
	ldi R24,48
	sts _cal_setup+6+1,R24
	.dbline 389
; 		break;
	xjmp L61
L347:
	.dbline 391
; 	case 72:	  	  		// 11.0
; 		*(cal_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _cal_setup+6,R24
	.dbline 392
; 		*(cal_setup + Cal_Number_Offset + 1) = NO1;
	sts _cal_setup+6+1,R24
	.dbline 393
; 		break;
	xjmp L61
L351:
	.dbline 395
; 	case 73:	  	  		// 12.0
; 		*(cal_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _cal_setup+6,R24
	.dbline 396
; 		*(cal_setup + Cal_Number_Offset + 1) = NO2;
	ldi R24,50
	sts _cal_setup+6+1,R24
	.dbline 397
; 		break;
	xjmp L61
L355:
	.dbline 399
; 	case 74:	  	  		// 13.0
; 		*(cal_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _cal_setup+6,R24
	.dbline 400
; 		*(cal_setup + Cal_Number_Offset + 1) = NO3;
	ldi R24,51
	sts _cal_setup+6+1,R24
	.dbline 401
; 		break;
	xjmp L61
L359:
	.dbline 403
; 	case 75:	  	  		// 14.0
; 		*(cal_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _cal_setup+6,R24
	.dbline 404
; 		*(cal_setup + Cal_Number_Offset + 1) = NO4;
	ldi R24,52
	sts _cal_setup+6+1,R24
	.dbline 405
; 		break;
	xjmp L61
L363:
	.dbline 407
; 	case 76:	  	  		// 15.0
; 		*(cal_setup + Cal_Number_Offset) = NO1;
	ldi R24,49
	sts _cal_setup+6,R24
	.dbline 408
; 		*(cal_setup + Cal_Number_Offset + 1) = NO5;
	ldi R24,53
	sts _cal_setup+6+1,R24
	.dbline 409
; 		break;
L61:
	.dbline -2
L35:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbend
; 	}
; }
