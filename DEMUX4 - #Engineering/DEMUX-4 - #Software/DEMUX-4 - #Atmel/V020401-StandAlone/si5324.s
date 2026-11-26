	.module si5324.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\si5324.c
	.dbfunc s si5324Reset _si5324Reset fV
;         rmwReg -> R20
;         device -> R22
	.even
_si5324Reset:
	st -y,R20
	st -y,R22
	mov R22,R16
	.dbline -1
	.dbline 7
; #include "si5324.h"
; 
; /**
;  * Reset Si5324
;  */
; static void si5324Reset(uint8 device)
; {
	.dbline 8
;    uint8 rmwReg = xRead(X_REG_SI5324_CTRL2);
	ldi R16,6
	xcall _xRead
	mov R20,R16
	.dbline 10
; 
;    if (device == 1)
	cpi R22,1
	brne L2
X0:
	.dbline 11
;    {
	.dbline 14
; 
;    	  //make sure reset is not asserted  
;   	  rmwReg &= ~SI5324_1_RESET;		 
	andi R20,254
	.dbline 15
;    	  xWrite(X_REG_SI5324_CTRL2, rmwReg);
	mov R18,R20
	ldi R16,6
	xcall _xWrite
	.dbline 17
; 
;    	  wait(1000);
	ldi R16,1000
	ldi R17,3
	xcall _wait
	.dbline 20
; 
;    	  //assert reset
;    	  rmwReg |= SI5324_1_RESET;		 
	ori R20,1
	.dbline 21
;    	  xWrite(X_REG_SI5324_CTRL2, rmwReg);
	mov R18,R20
	ldi R16,6
	xcall _xWrite
	.dbline 23
; 
;    	  wait(1000);
	ldi R16,1000
	ldi R17,3
	xcall _wait
	.dbline 26
;    
;    	  //take it out of reset
;    	  rmwReg &= ~SI5324_1_RESET;		 
	andi R20,254
	.dbline 27
;    	  xWrite(X_REG_SI5324_CTRL2, rmwReg);
	mov R18,R20
	ldi R16,6
	xcall _xWrite
	.dbline 29
; 
;    	  wait(1000);
	ldi R16,1000
	ldi R17,3
	xcall _wait
	.dbline 30
;    }
L2:
	.dbline -2
L1:
	.dbline 0 ; func end
	ld R22,y+
	ld R20,y+
	ret
	.dbsym r rmwReg 20 c
	.dbsym r device 22 c
	.dbend
	.dbfunc e readC1bStat _readC1bStat fc
;           data -> R10
;         device -> R20
	.even
_readC1bStat::
	st -y,R10
	st -y,R20
	mov R20,R16
	.dbline -1
	.dbline 38
; }
; 
; /**
;  * Read C1B Status of Si5324
;  * C1B = 0 => CLKIN LOS
;  */
; uint8 readC1bStat(uint8 device)
; {
	.dbline 39
;    uint8 data = xRead(X_REG_SI5324_STAT);
	ldi R16,4
	xcall _xRead
	mov R10,R16
	.dbline 41
;    
;    if (device == 1)
	cpi R20,1
	brne L5
X1:
	.dbline 42
;    {
	.dbline 43
;       if (data & SI5324_1_C1B)
	sbrs R16,0
	rjmp L7
X2:
	.dbline 44
;          return 1;
	ldi R16,1
	xjmp L4
L7:
	.dbline 46
;       else 
;          return 0;
	clr R16
	xjmp L4
L5:
	.dbline 49
;    }
;    else
;    {
	.dbline 50
;       return 0;
	clr R16
	.dbline -2
L4:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r data 10 c
	.dbsym r device 20 c
	.dbend
	.dbfunc s si5324SetBW _si5324SetBW fV
;         rmwReg -> R20
;          bwReg -> R22
;             bw -> R22
;         device -> R20
	.even
_si5324SetBW:
	st -y,R20
	st -y,R22
	mov R22,R18
	mov R20,R16
	sbiw R28,1
	.dbline -1
	.dbline 58
;    }
; }
; 
; /**
;  * Set Band Width of Si5324
;  */
; static void si5324SetBW(uint8 device, uint8 bw)
; {
	.dbline 62
;    uint8 rmwReg;
;    uint8 bwReg;
;    
;    bwReg = bw << 4;
	mov R24,R22
	andi R24,#0x0F
	swap R24
	mov R22,R24
	.dbline 63
;    bwReg &= 0xF0;
	andi R22,240
	.dbline 65
;    
;    if (device == 1)
	cpi R20,1
	brne L10
X3:
	.dbline 66
;    {
	.dbline 67
;       rmwReg = sspiRead(SI5324_1, 2);
	ldi R18,2
	ldi R16,1
	xcall _sspiRead
	mov R20,R16
	.dbline 68
; 	  rmwReg &= 0x0F;
	andi R20,15
	.dbline 69
; 	  rmwReg |= bwReg;
	or R20,R22
	.dbline 70
; 	  sspiWrite(SI5324_1, 2, rmwReg);
	std y+0,R20
	ldi R18,2
	ldi R16,1
	xcall _sspiWrite
	.dbline 71
;    }
L10:
	.dbline -2
L9:
	.dbline 0 ; func end
	adiw R28,1
	ld R22,y+
	ld R20,y+
	ret
	.dbsym r rmwReg 20 c
	.dbsym r bwReg 22 c
	.dbsym r bw 22 c
	.dbsym r device 20 c
	.dbend
	.dbfunc s si5324SetClockSelector _si5324SetClockSelector fV
;         rmwReg -> R20
;         device -> R20
	.even
_si5324SetClockSelector:
	st -y,R20
	mov R20,R16
	sbiw R28,1
	.dbline -1
	.dbline 78
; } 
; 
; /**
;  * Set Clock Selection input as internal regiser not the CS_CA
;  */
; static void si5324SetClockSelector(uint8 device)
; {
	.dbline 81
;    uint8 rmwReg;
; 
;    if (device == 1)
	cpi R20,1
	brne L13
X4:
	.dbline 82
;    {
	.dbline 83
;       rmwReg = sspiRead(SI5324_1, 21);
	ldi R18,21
	ldi R16,1
	xcall _sspiRead
	mov R20,R16
	.dbline 84
; 	  rmwReg &= ~(BIT1|BIT0);
	andi R20,252
	.dbline 85
; 	  sspiWrite(SI5324_1, 21, rmwReg);
	std y+0,R20
	ldi R18,21
	ldi R16,1
	xcall _sspiWrite
	.dbline 86
;    }
L13:
	.dbline -2
L12:
	.dbline 0 ; func end
	adiw R28,1
	ld R20,y+
	ret
	.dbsym r rmwReg 20 c
	.dbsym r device 20 c
	.dbend
	.dbfunc s si5324SetOutLevel _si5324SetOutLevel fV
;         rmwReg -> R20
;         device -> R20
	.even
_si5324SetOutLevel:
	st -y,R20
	mov R20,R16
	sbiw R28,1
	.dbline -1
	.dbline 93
; }
; 
; /**
;  * Set Output Level as LVDS
;  */
; static void si5324SetOutLevel(uint8 device)
; {
	.dbline 96
;    uint8 rmwReg;
; 
;    if (device == 1)
	cpi R20,1
	brne L16
X5:
	.dbline 97
;    {
	.dbline 98
;       rmwReg = sspiRead(SI5324_1, 6);
	ldi R18,6
	ldi R16,1
	xcall _sspiRead
	mov R20,R16
	.dbline 100
; //	  rmwReg |= 0x3F;
; 	  rmwReg |= 0x39;//out2 = lvds
	ori R20,57
	.dbline 101
; 	  rmwReg &= ~(BIT2|BIT1); //out1 = disabled
	andi R20,249
	.dbline 102
; 	  sspiWrite(SI5324_1, 6, rmwReg);
	std y+0,R20
	ldi R18,6
	ldi R16,1
	xcall _sspiWrite
	.dbline 103
;    }
L16:
	.dbline -2
L15:
	.dbline 0 ; func end
	adiw R28,1
	ld R20,y+
	ret
	.dbsym r rmwReg 20 c
	.dbsym r device 20 c
	.dbend
	.dbfunc s si5324SetManualClock _si5324SetManualClock fV
;         rmwReg -> R20
;         device -> R20
	.even
_si5324SetManualClock:
	st -y,R20
	mov R20,R16
	sbiw R28,1
	.dbline -1
	.dbline 110
; }
; 
; /**
;  * Set Clock Selection as manual
;  */
; static void si5324SetManualClock(uint8 device)
; {
	.dbline 113
;    uint8 rmwReg;
; 
;    if (device == 1)
	cpi R20,1
	brne L19
X6:
	.dbline 114
;    {
	.dbline 115
;       rmwReg = sspiRead(SI5324_1, 4);
	ldi R18,4
	ldi R16,1
	xcall _sspiRead
	mov R20,R16
	.dbline 116
; 	  rmwReg &= ~(BIT7|BIT6);
	andi R20,63
	.dbline 117
; 	  sspiWrite(SI5324_1, 4, rmwReg);
	std y+0,R20
	ldi R18,4
	ldi R16,1
	xcall _sspiWrite
	.dbline 118
;    }
L19:
	.dbline -2
L18:
	.dbline 0 ; func end
	adiw R28,1
	ld R20,y+
	ret
	.dbsym r rmwReg 20 c
	.dbsym r device 20 c
	.dbend
	.dbfunc s si5324SetInBuf _si5324SetInBuf fV
;         rmwReg -> R20
;         device -> R20
	.even
_si5324SetInBuf:
	st -y,R20
	mov R20,R16
	sbiw R28,1
	.dbline -1
	.dbline 125
; }
; 
; /**
;  * set input buffers
;  */
; static void si5324SetInBuf(uint8 device)
; {
	.dbline 128
;    uint8 rmwReg;
; 
;    if (device == 1)
	cpi R20,1
	brne L22
X7:
	.dbline 129
;    {
	.dbline 130
;       rmwReg = sspiRead(SI5324_1, 11);
	ldi R18,11
	ldi R16,1
	xcall _sspiRead
	mov R20,R16
	.dbline 131
; 	  rmwReg |= BIT1;
	ori R20,2
	.dbline 132
; 	  rmwReg &= ~BIT0;
	andi R20,254
	.dbline 133
; 	  sspiWrite(SI5324_1, 11, rmwReg);
	std y+0,R20
	ldi R18,11
	ldi R16,1
	xcall _sspiWrite
	.dbline 134
;    }
L22:
	.dbline -2
L21:
	.dbline 0 ; func end
	adiw R28,1
	ld R20,y+
	ret
	.dbsym r rmwReg 20 c
	.dbsym r device 20 c
	.dbend
	.dbfunc s si5324SelectInput _si5324SelectInput fV
;         rmwReg -> R20
;         device -> R20
	.even
_si5324SelectInput:
	st -y,R20
	mov R20,R16
	sbiw R28,1
	.dbline -1
	.dbline 141
; }
; 
; /**
;  * Select Input 1
;  */
; static void si5324SelectInput(uint8 device)
; {
	.dbline 144
;    uint8 rmwReg;
; 
;    if (device == 1)
	cpi R20,1
	brne L25
X8:
	.dbline 145
;    {
	.dbline 146
;       rmwReg = sspiRead(SI5324_1, 3);
	ldi R18,3
	ldi R16,1
	xcall _sspiRead
	mov R20,R16
	.dbline 147
; 	  rmwReg &= ~(BIT7|BIT6);
	andi R20,63
	.dbline 148
; 	  rmwReg |= BIT4; //SQ_ICAL
	ori R20,16
	.dbline 149
; 	  sspiWrite(SI5324_1, 3, rmwReg);
	std y+0,R20
	ldi R18,3
	ldi R16,1
	xcall _sspiWrite
	.dbline 150
;    }
L25:
	.dbline -2
L24:
	.dbline 0 ; func end
	adiw R28,1
	ld R20,y+
	ret
	.dbsym r rmwReg 20 c
	.dbsym r device 20 c
	.dbend
	.dbfunc s si5324EnOuts _si5324EnOuts fV
;         rmwReg -> R20
;         device -> R20
	.even
_si5324EnOuts:
	st -y,R20
	mov R20,R16
	sbiw R28,1
	.dbline -1
	.dbline 157
; }
; 
; /**
;  * Enable Both Outputs
;  */
; static void si5324EnOuts(uint8 device)
; {
	.dbline 160
;    uint8 rmwReg;
; 
;    if (device == 1)
	cpi R20,1
	brne L28
X9:
	.dbline 161
;    {
	.dbline 162
;       rmwReg = sspiRead(SI5324_1, 10);
	ldi R18,10
	ldi R16,1
	xcall _sspiRead
	mov R20,R16
	.dbline 164
; //	  rmwReg &= ~(BIT3|BIT2);
; 	  rmwReg &= ~(BIT3); //Enable out2
	andi R20,247
	.dbline 165
; 	  rmwReg |= (BIT2); //Disable out1
	ori R20,4
	.dbline 166
; 	  sspiWrite(SI5324_1, 10, rmwReg);
	std y+0,R20
	ldi R18,10
	ldi R16,1
	xcall _sspiWrite
	.dbline 167
;    }
L28:
	.dbline -2
L27:
	.dbline 0 ; func end
	adiw R28,1
	ld R20,y+
	ret
	.dbsym r rmwReg 20 c
	.dbsym r device 20 c
	.dbend
	.dbfunc s si5324Ical _si5324Ical fV
;         rmwReg -> R20
;         device -> R20
	.even
_si5324Ical:
	st -y,R20
	mov R20,R16
	sbiw R28,1
	.dbline -1
	.dbline 174
; }
; 
; /**
;  * Start Internal Calibration
;  */
; static void si5324Ical(uint8 device)
; {
	.dbline 177
;    uint8 rmwReg;
;    
;    if (device == 1)
	cpi R20,1
	brne L31
X10:
	.dbline 178
;    {
	.dbline 179
;       rmwReg = sspiRead(SI5324_1, 136);
	ldi R18,136
	ldi R16,1
	xcall _sspiRead
	mov R20,R16
	.dbline 180
; 	  rmwReg |= BIT6;
	ori R20,64
	.dbline 181
; 	  sspiWrite(SI5324_1, 136, rmwReg);
	std y+0,R20
	ldi R18,136
	ldi R16,1
	xcall _sspiWrite
	.dbline 182
;    }
L31:
	.dbline -2
L30:
	.dbline 0 ; func end
	adiw R28,1
	ld R20,y+
	ret
	.dbsym r rmwReg 20 c
	.dbsym r device 20 c
	.dbend
	.dbfunc s si5324SetC1B _si5324SetC1B fV
;         rmwReg -> R20
;         device -> R20
	.even
_si5324SetC1B:
	st -y,R20
	mov R20,R16
	sbiw R28,1
	.dbline -1
	.dbline 189
; }
; 
; /**
;  * Set C1B as output for CLKIN1 BAD
;  */
; static void si5324SetC1B(uint8 device)
; {
	.dbline 192
;    uint8 rmwReg;
; 
;    if (device == 1)
	cpi R20,1
	brne L34
X11:
	.dbline 193
;    {
	.dbline 194
;       rmwReg = sspiRead(SI5324_1, 20);
	ldi R18,20
	ldi R16,1
	xcall _sspiRead
	mov R20,R16
	.dbline 195
; 	  rmwReg |= BIT2;
	ori R20,4
	.dbline 196
; 	  rmwReg &= ~BIT0;
	andi R20,254
	.dbline 197
; 	  sspiWrite(SI5324_1, 20, rmwReg);
	std y+0,R20
	ldi R18,20
	ldi R16,1
	xcall _sspiWrite
	.dbline 198
;    }
L34:
	.dbline -2
L33:
	.dbline 0 ; func end
	adiw R28,1
	ld R20,y+
	ret
	.dbsym r rmwReg 20 c
	.dbsym r device 20 c
	.dbend
	.dbfunc s si5324SetN1HS _si5324SetN1HS fV
;         rmwReg -> R20
;        n1hsReg -> R22
;           n1hs -> R10
;         device -> R20
	.even
_si5324SetN1HS:
	xcall push_xgsetF00C
	mov R10,R18
	mov R20,R16
	sbiw R28,1
	.dbline -1
	.dbline 205
; } 
; 
; /**
;  * Set N1_HS
;  */
; static void si5324SetN1HS(uint8 device, uint8 n1hs)
; {
	.dbline 209
;    uint8 rmwReg;
;    uint8 n1hsReg;
; 
;    n1hsReg = n1hs << 5;
	mov R22,R10
	lsl R22
	lsl R22
	lsl R22
	lsl R22
	lsl R22
	.dbline 210
;    n1hsReg &= N1_HS_MASK;
	andi R22,224
	.dbline 212
;    
;    if (device == 1)
	cpi R20,1
	brne L37
X12:
	.dbline 213
;    {
	.dbline 214
;       rmwReg = sspiRead(SI5324_1, 25);
	ldi R18,25
	ldi R16,1
	xcall _sspiRead
	mov R20,R16
	.dbline 215
; 	  rmwReg &= ~N1_HS_MASK;
	andi R20,31
	.dbline 216
; 	  rmwReg |= n1hsReg;
	or R20,R22
	.dbline 217
; 	  sspiWrite(SI5324_1, 25, rmwReg);
	std y+0,R20
	ldi R18,25
	ldi R16,1
	xcall _sspiWrite
	.dbline 218
;    }
L37:
	.dbline -2
L36:
	.dbline 0 ; func end
	adiw R28,1
	xjmp pop_xgsetF00C
	.dbsym r rmwReg 20 c
	.dbsym r n1hsReg 22 c
	.dbsym r n1hs 10 c
	.dbsym r device 20 c
	.dbend
	.dbfunc s si5324SetNC1LS _si5324SetNC1LS fV
;      nc1ls3Reg -> R22
;         rmwReg -> R20
;         nc1ls3 -> y+9
;         nc1ls2 -> y+7
;         nc1ls1 -> R10
;         device -> R20
	.even
_si5324SetNC1LS:
	xcall push_xgsetF00C
	mov R10,R18
	mov R20,R16
	sbiw R28,1
	.dbline -1
	.dbline 225
; }
; 		 
; /**
;  * Set NC1_LS
;  */
; static void si5324SetNC1LS(uint8 device, uint8 nc1ls1, uint8 nc1ls2, uint8 nc1ls3)
; {
	.dbline 229
;    uint8 rmwReg;
;    uint8 nc1ls3Reg;
; 
;    nc1ls3Reg = nc1ls3 & NC1_LS_MASK;
	ldd R22,y+9
	andi R22,15
	.dbline 231
;    
;    if (device == 1)
	cpi R20,1
	brne L40
X13:
	.dbline 232
;    {
	.dbline 233
;       rmwReg = sspiRead(SI5324_1, 31);
	ldi R18,31
	ldi R16,1
	xcall _sspiRead
	mov R20,R16
	.dbline 234
; 	  rmwReg &= ~NC1_LS_MASK;
	andi R20,240
	.dbline 235
; 	  rmwReg |= nc1ls3Reg;
	or R20,R22
	.dbline 236
; 	  sspiWrite(SI5324_1, 31, rmwReg);
	std y+0,R20
	ldi R18,31
	ldi R16,1
	xcall _sspiWrite
	.dbline 237
; 	  sspiWrite(SI5324_1, 32, nc1ls2);
	ldd R0,y+7
	std y+0,R0
	ldi R18,32
	ldi R16,1
	xcall _sspiWrite
	.dbline 238
; 	  sspiWrite(SI5324_1, 33, nc1ls1);
	std y+0,R10
	ldi R18,33
	ldi R16,1
	xcall _sspiWrite
	.dbline 239
;    }
L40:
	.dbline -2
L39:
	.dbline 0 ; func end
	adiw R28,1
	xjmp pop_xgsetF00C
	.dbsym r nc1ls3Reg 22 c
	.dbsym r rmwReg 20 c
	.dbsym l nc1ls3 9 c
	.dbsym l nc1ls2 7 c
	.dbsym r nc1ls1 10 c
	.dbsym r device 20 c
	.dbend
	.dbfunc s si5324SetNC2LS _si5324SetNC2LS fV
;      nc2ls3Reg -> R22
;         rmwReg -> R20
;         nc2ls3 -> y+9
;         nc2ls2 -> y+7
;         nc2ls1 -> R10
;         device -> R20
	.even
_si5324SetNC2LS:
	xcall push_xgsetF00C
	mov R10,R18
	mov R20,R16
	sbiw R28,1
	.dbline -1
	.dbline 246
; }
; 
; /**
;  * Set NC2_LS
;  */
; static void si5324SetNC2LS(uint8 device, uint8 nc2ls1, uint8 nc2ls2, uint8 nc2ls3)
; {
	.dbline 250
;    uint8 rmwReg;
;    uint8 nc2ls3Reg;
; 
;    nc2ls3Reg = nc2ls3 & NC2_LS_MASK;
	ldd R22,y+9
	andi R22,15
	.dbline 252
;    
;    if (device == 1)
	cpi R20,1
	brne L43
X14:
	.dbline 253
;    {
	.dbline 254
;       rmwReg = sspiRead(SI5324_1, 34);
	ldi R18,34
	ldi R16,1
	xcall _sspiRead
	mov R20,R16
	.dbline 255
; 	  rmwReg &= ~NC2_LS_MASK;
	andi R20,240
	.dbline 256
; 	  rmwReg |= nc2ls3Reg;
	or R20,R22
	.dbline 257
; 	  sspiWrite(SI5324_1, 34, rmwReg);
	std y+0,R20
	ldi R18,34
	ldi R16,1
	xcall _sspiWrite
	.dbline 258
; 	  sspiWrite(SI5324_1, 35, nc2ls2);
	ldd R0,y+7
	std y+0,R0
	ldi R18,35
	ldi R16,1
	xcall _sspiWrite
	.dbline 259
; 	  sspiWrite(SI5324_1, 36, nc2ls1);
	std y+0,R10
	ldi R18,36
	ldi R16,1
	xcall _sspiWrite
	.dbline 260
;    }
L43:
	.dbline -2
L42:
	.dbline 0 ; func end
	adiw R28,1
	xjmp pop_xgsetF00C
	.dbsym r nc2ls3Reg 22 c
	.dbsym r rmwReg 20 c
	.dbsym l nc2ls3 9 c
	.dbsym l nc2ls2 7 c
	.dbsym r nc2ls1 10 c
	.dbsym r device 20 c
	.dbend
	.dbfunc s si5324SetN2HS _si5324SetN2HS fV
;         rmwReg -> R20
;        n2hsReg -> R22
;           n2hs -> R10
;         device -> R20
	.even
_si5324SetN2HS:
	xcall push_xgsetF00C
	mov R10,R18
	mov R20,R16
	sbiw R28,1
	.dbline -1
	.dbline 267
; }
; 
; /**
;  * Set N2_HS
;  */
; static void si5324SetN2HS(uint8 device, uint8 n2hs)
; {
	.dbline 271
;    uint8 rmwReg;
;    uint8 n2hsReg;
; 
;    n2hsReg = n2hs << 5;
	mov R22,R10
	lsl R22
	lsl R22
	lsl R22
	lsl R22
	lsl R22
	.dbline 272
;    n2hsReg &= N2_HS_MASK;
	andi R22,224
	.dbline 274
;    
;    if (device == 1)
	cpi R20,1
	brne L46
X15:
	.dbline 275
;    {
	.dbline 276
;       rmwReg = sspiRead(SI5324_1, 40);
	ldi R18,40
	ldi R16,1
	xcall _sspiRead
	mov R20,R16
	.dbline 277
; 	  rmwReg &= ~N2_HS_MASK;
	andi R20,31
	.dbline 278
; 	  rmwReg |= n2hsReg;
	or R20,R22
	.dbline 279
; 	  sspiWrite(SI5324_1, 40, rmwReg);
	std y+0,R20
	ldi R18,40
	ldi R16,1
	xcall _sspiWrite
	.dbline 280
;    }
L46:
	.dbline -2
L45:
	.dbline 0 ; func end
	adiw R28,1
	xjmp pop_xgsetF00C
	.dbsym r rmwReg 20 c
	.dbsym r n2hsReg 22 c
	.dbsym r n2hs 10 c
	.dbsym r device 20 c
	.dbend
	.dbfunc s si5324SetN2LS _si5324SetN2LS fV
;       n2ls3Reg -> R22
;         rmwReg -> R20
;          n2ls3 -> y+9
;          n2ls2 -> y+7
;          n2ls1 -> R10
;         device -> R20
	.even
_si5324SetN2LS:
	xcall push_xgsetF00C
	mov R10,R18
	mov R20,R16
	sbiw R28,1
	.dbline -1
	.dbline 287
; }
; 
; /**
;  * Set N2_LS
;  */
; static void si5324SetN2LS(uint8 device, uint8 n2ls1, uint8 n2ls2, uint8 n2ls3)
; {
	.dbline 291
;    uint8 rmwReg;
;    uint8 n2ls3Reg;
; 
;    n2ls3Reg = n2ls3 & N2_LS_MASK;
	ldd R22,y+9
	andi R22,15
	.dbline 293
;    
;    if (device == 1)
	cpi R20,1
	brne L49
X16:
	.dbline 294
;    {
	.dbline 295
;       rmwReg = sspiRead(SI5324_1, 40);
	ldi R18,40
	ldi R16,1
	xcall _sspiRead
	mov R20,R16
	.dbline 296
; 	  rmwReg &= ~N2_LS_MASK;
	andi R20,240
	.dbline 297
; 	  rmwReg |= n2ls3Reg;
	or R20,R22
	.dbline 298
; 	  sspiWrite(SI5324_1, 40, rmwReg);
	std y+0,R20
	ldi R18,40
	ldi R16,1
	xcall _sspiWrite
	.dbline 299
; 	  sspiWrite(SI5324_1, 41, n2ls2);
	ldd R0,y+7
	std y+0,R0
	ldi R18,41
	ldi R16,1
	xcall _sspiWrite
	.dbline 300
; 	  sspiWrite(SI5324_1, 42, n2ls1);
	std y+0,R10
	ldi R18,42
	ldi R16,1
	xcall _sspiWrite
	.dbline 301
;    }
L49:
	.dbline -2
L48:
	.dbline 0 ; func end
	adiw R28,1
	xjmp pop_xgsetF00C
	.dbsym r n2ls3Reg 22 c
	.dbsym r rmwReg 20 c
	.dbsym l n2ls3 9 c
	.dbsym l n2ls2 7 c
	.dbsym r n2ls1 10 c
	.dbsym r device 20 c
	.dbend
	.dbfunc s si5324SetN31 _si5324SetN31 fV
;        n313Reg -> R22
;         rmwReg -> R20
;           n313 -> y+9
;           n312 -> y+7
;           n311 -> R10
;         device -> R20
	.even
_si5324SetN31:
	xcall push_xgsetF00C
	mov R10,R18
	mov R20,R16
	sbiw R28,1
	.dbline -1
	.dbline 308
; }
; 
; /**
;  * Set N31
;  */
; static void si5324SetN31(uint8 device, uint8 n311, uint8 n312, uint8 n313)
; {
	.dbline 312
;    uint8 rmwReg;
;    uint8 n313Reg;
; 
;    n313Reg = n313 & N31_MASK;
	ldd R22,y+9
	andi R22,7
	.dbline 314
;    
;    if (device == 1)
	cpi R20,1
	brne L52
X17:
	.dbline 315
;    {
	.dbline 316
;       rmwReg = sspiRead(SI5324_1, 43);
	ldi R18,43
	ldi R16,1
	xcall _sspiRead
	mov R20,R16
	.dbline 317
; 	  rmwReg &= ~N31_MASK;
	andi R20,248
	.dbline 318
; 	  rmwReg |= n313Reg;
	or R20,R22
	.dbline 319
; 	  sspiWrite(SI5324_1, 43, rmwReg);
	std y+0,R20
	ldi R18,43
	ldi R16,1
	xcall _sspiWrite
	.dbline 320
; 	  sspiWrite(SI5324_1, 44, n312);
	ldd R0,y+7
	std y+0,R0
	ldi R18,44
	ldi R16,1
	xcall _sspiWrite
	.dbline 321
; 	  sspiWrite(SI5324_1, 45, n311);
	std y+0,R10
	ldi R18,45
	ldi R16,1
	xcall _sspiWrite
	.dbline 322
;    }
L52:
	.dbline -2
L51:
	.dbline 0 ; func end
	adiw R28,1
	xjmp pop_xgsetF00C
	.dbsym r n313Reg 22 c
	.dbsym r rmwReg 20 c
	.dbsym l n313 9 c
	.dbsym l n312 7 c
	.dbsym r n311 10 c
	.dbsym r device 20 c
	.dbend
	.dbfunc e si5324SetupPll _si5324SetupPll fV
;       standard -> R20
;         device -> R10
	.even
_si5324SetupPll::
	st -y,R10
	st -y,R20
	mov R20,R18
	mov R10,R16
	sbiw R28,3
	.dbline -1
	.dbline 329
; }
; 
; /**
;  * setup pll parameters 
;  */
; void si5324SetupPll(uint8 device, uint8 standard)
; {
	.dbline 330
;    if (standard == LOCK_3GA)
	cpi R20,3
	brne L55
X18:
	.dbline 331
;    {
	.dbline 332
;       si5324SetBW(device, 10);
	ldi R18,10
	mov R16,R10
	xcall _si5324SetBW
	.dbline 333
;       si5324SetN1HS(device, N1_HS_3G);
	ldi R18,2
	mov R16,R10
	xcall _si5324SetN1HS
	.dbline 334
; 	  si5324SetNC1LS(device, NC1_LS1_3G, NC1_LS2_3G, NC1_LS3_3G);
	clr R2
	std y+2,R2
	std y+0,R2
	ldi R18,11
	mov R16,R10
	xcall _si5324SetNC1LS
	.dbline 335
; 	  si5324SetNC2LS(device, NC2_LS1_3G, NC2_LS2_3G, NC2_LS3_3G);
	clr R2
	std y+2,R2
	std y+0,R2
	ldi R18,5
	mov R16,R10
	xcall _si5324SetNC2LS
	.dbline 336
; 	  si5324SetN2HS(device, N2_HS_3G);
	ldi R18,6
	mov R16,R10
	xcall _si5324SetN2HS
	.dbline 337
; 	  si5324SetN2LS(device, N2_LS1_3G, N2_LS2_3G, N2_LS3_3G);
	clr R2
	std y+2,R2
	ldi R24,1
	std y+0,R24
	ldi R18,13
	mov R16,R10
	xcall _si5324SetN2LS
	.dbline 338
; 	  si5324SetN31(device, N31_1_3G, N31_2_3G, N31_3_3G);
	clr R2
	std y+2,R2
	std y+0,R2
	ldi R18,74
	mov R16,R10
	xcall _si5324SetN31
	.dbline 339
;    }
	xjmp L56
L55:
	.dbline 340
;    else if (standard == LOCK_HD)
	cpi R20,2
	brne L57
X19:
	.dbline 341
;    {
	.dbline 342
;       si5324SetBW(device, 10);
	ldi R18,10
	mov R16,R10
	xcall _si5324SetBW
	.dbline 343
;       si5324SetN1HS(device, N1_HS_HD);
	ldi R18,2
	mov R16,R10
	xcall _si5324SetN1HS
	.dbline 344
; 	  si5324SetNC1LS(device, NC1_LS1_HD, NC1_LS2_HD, NC1_LS3_HD);
	clr R2
	std y+2,R2
	std y+0,R2
	ldi R18,11
	mov R16,R10
	xcall _si5324SetNC1LS
	.dbline 345
; 	  si5324SetNC2LS(device, NC2_LS1_HD, NC2_LS2_HD, NC2_LS3_HD);
	clr R2
	std y+2,R2
	std y+0,R2
	ldi R18,11
	mov R16,R10
	xcall _si5324SetNC2LS
	.dbline 346
; 	  si5324SetN2HS(device, N2_HS_HD);
	ldi R18,4
	mov R16,R10
	xcall _si5324SetN2HS
	.dbline 347
; 	  si5324SetN2LS(device, N2_LS1_HD, N2_LS2_HD, N2_LS3_HD);
	clr R2
	std y+2,R2
	ldi R24,1
	std y+0,R24
	ldi R18,85
	mov R16,R10
	xcall _si5324SetN2LS
	.dbline 348
; 	  si5324SetN31(device, N31_1_HD, N31_2_HD, N31_3_HD);
	clr R2
	std y+2,R2
	std y+0,R2
	ldi R18,37
	mov R16,R10
	xcall _si5324SetN31
	.dbline 349
;    }
	xjmp L58
L57:
	.dbline 350
;    else if (standard == LOCK_SD)
	cpi R20,1
	brne L59
X20:
	.dbline 351
;    {
	.dbline 352
;       si5324SetBW(device, 10);
	ldi R18,10
	mov R16,R10
	xcall _si5324SetBW
	.dbline 353
;       si5324SetN1HS(device, N1_HS_SD);
	ldi R18,5
	mov R16,R10
	xcall _si5324SetN1HS
	.dbline 354
; 	  si5324SetNC1LS(device, NC1_LS1_SD, NC1_LS2_SD, NC1_LS3_SD);
	clr R2
	std y+2,R2
	std y+0,R2
	ldi R18,21
	mov R16,R10
	xcall _si5324SetNC1LS
	.dbline 355
; 	  si5324SetNC2LS(device, NC2_LS1_SD, NC2_LS2_SD, NC2_LS3_SD);
	clr R2
	std y+2,R2
	std y+0,R2
	ldi R18,3
	mov R16,R10
	xcall _si5324SetNC2LS
	.dbline 356
; 	  si5324SetN2HS(device, N2_HS_SD);
	ldi R18,3
	mov R16,R10
	xcall _si5324SetN2HS
	.dbline 357
; 	  si5324SetN2LS(device, N2_LS1_SD, N2_LS2_SD, N2_LS3_SD);
	clr R2
	std y+2,R2
	ldi R24,1
	std y+0,R24
	ldi R18,139
	mov R16,R10
	xcall _si5324SetN2LS
	.dbline 358
; 	  si5324SetN31(device, N31_1_SD, N31_2_SD, N31_3_SD);
	clr R2
	std y+2,R2
	std y+0,R2
	ldi R18,13
	mov R16,R10
	xcall _si5324SetN31
	.dbline 376
; 
; /*
;       si5324SetN1HS(device, N1_HS_HD);
; 	  si5324SetNC1LS(device, NC1_LS1_HD, NC1_LS2_HD, NC1_LS3_HD);
; 	  si5324SetNC2LS(device, 0xB, NC2_LS2_HD, NC2_LS3_HD);
; 	  si5324SetN2HS(device, 0x4);
; 	  si5324SetN2LS(device, 0x55, 0x1, N2_LS3_HD);
; 	  si5324SetN31(device, N31_1_HD, N31_2_HD, N31_3_HD);
; */
; /*
;       si5324SetN1HS(device, N1_HS_HD);
; 	  si5324SetNC1LS(device, NC1_LS1_HD, NC1_LS2_HD, NC1_LS3_HD);
; 	  si5324SetNC2LS(device, NC2_LS1_HD, NC2_LS2_HD, NC2_LS3_HD);
; 	  si5324SetN2HS(device, N2_HS_HD);
; 	  si5324SetN2LS(device, N2_LS1_HD, N2_LS2_HD, N2_LS3_HD);
; 	  si5324SetN31(device, N31_1_HD, N31_2_HD, N31_3_HD);
; */
;    }
L59:
L58:
L56:
	.dbline 378
; 
;    si5324Ical(device);
	mov R16,R10
	xcall _si5324Ical
	.dbline -2
L54:
	.dbline 0 ; func end
	adiw R28,3
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r standard 20 c
	.dbsym r device 10 c
	.dbend
	.dbfunc e si5324GetLockStatus _si5324GetLockStatus fc
;            reg -> R10
	.even
_si5324GetLockStatus::
	st -y,R10
	.dbline -1
	.dbline 385
; }
; 
; /**
;  * return the lock status on si5324
;  */
; uint8 si5324GetLockStatus(void)
; {
	.dbline 386
;    uint8 reg = sspiRead(SI5324_1, 130);
	ldi R18,130
	ldi R16,1
	xcall _sspiRead
	mov R10,R16
	.dbline 388
;    
;    if (reg & BIT0)
	sbrs R16,0
	rjmp L62
X21:
	.dbline 389
;       return UNLOCKED;
	clr R16
	xjmp L61
L62:
	.dbline 391
;    else
;       return LOCKED;
	ldi R16,1
	.dbline -2
L61:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r reg 10 c
	.dbend
	.dbfunc s si5324SetLockT _si5324SetLockT fV
;          lockt -> R22
;         rmwReg -> R20
;            val -> R22
;         device -> R20
	.even
_si5324SetLockT:
	st -y,R20
	st -y,R22
	mov R22,R18
	mov R20,R16
	sbiw R28,1
	.dbline -1
	.dbline 398
; }
; 
; /**
;  * Set LOCKT Value
;  */
; static void si5324SetLockT(uint8 device, uint8 val)
; {
	.dbline 400
;    uint8 rmwReg;
;    uint8 lockt = val & 0x7;
	andi R22,7
	.dbline 402
; 
;    if (device == 1)
	cpi R20,1
	brne L65
X22:
	.dbline 403
;    {
	.dbline 404
;       rmwReg = sspiRead(SI5324_1, 19);
	ldi R18,19
	ldi R16,1
	xcall _sspiRead
	mov R20,R16
	.dbline 405
; 	  rmwReg &= ~0x7;
	andi R20,248
	.dbline 406
; 	  rmwReg |= lockt;
	or R20,R22
	.dbline 407
; 	  sspiWrite(SI5324_1, 19, rmwReg);
	std y+0,R20
	ldi R18,19
	ldi R16,1
	xcall _sspiWrite
	.dbline 408
;    }
L65:
	.dbline -2
L64:
	.dbline 0 ; func end
	adiw R28,1
	ld R22,y+
	ld R20,y+
	ret
	.dbsym r lockt 22 c
	.dbsym r rmwReg 20 c
	.dbsym r val 22 c
	.dbsym r device 20 c
	.dbend
	.dbfunc s si5324SetFastLock _si5324SetFastLock fV
;         rmwReg -> R20
;         device -> R20
	.even
_si5324SetFastLock:
	st -y,R20
	mov R20,R16
	sbiw R28,1
	.dbline -1
	.dbline 415
; }
; 
; /**
;  * Enable Fast Lock
;  */
; static void si5324SetFastLock(uint8 device)
; {
	.dbline 418
;    uint8 rmwReg;
; 
;    if (device == 1)
	cpi R20,1
	brne L68
X23:
	.dbline 419
;    {
	.dbline 420
;       rmwReg = sspiRead(SI5324_1, 137);
	ldi R18,137
	ldi R16,1
	xcall _sspiRead
	mov R20,R16
	.dbline 421
; 	  rmwReg |= BIT0;
	ori R20,1
	.dbline 422
; 	  sspiWrite(SI5324_1, 137, rmwReg);
	std y+0,R20
	ldi R18,137
	ldi R16,1
	xcall _sspiWrite
	.dbline 423
;    }
L68:
	.dbline -2
L67:
	.dbline 0 ; func end
	adiw R28,1
	ld R20,y+
	ret
	.dbsym r rmwReg 20 c
	.dbsym r device 20 c
	.dbend
	.dbfunc e initSi5324 _initSi5324 fV
;         device -> R10
	.even
_initSi5324::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 434
; }
; 
; 
; 
; 
; 
; /**
;  * Initialize Si5324
;  */
; void initSi5324(uint8 device)
; {
	.dbline 435
;    si5324Reset(device);
	mov R16,R10
	xcall _si5324Reset
	.dbline 436
;    si5324SetOutLevel(device);
	mov R16,R10
	xcall _si5324SetOutLevel
	.dbline 437
;    si5324SetClockSelector(device);
	mov R16,R10
	xcall _si5324SetClockSelector
	.dbline 438
;    si5324SetManualClock(device);	 
	mov R16,R10
	xcall _si5324SetManualClock
	.dbline 439
;    si5324SetInBuf(device);
	mov R16,R10
	xcall _si5324SetInBuf
	.dbline 440
;    si5324SelectInput(device);
	mov R16,R10
	xcall _si5324SelectInput
	.dbline 441
;    si5324EnOuts(device);
	mov R16,R10
	xcall _si5324EnOuts
	.dbline 442
;    si5324SetC1B(device);
	mov R16,R10
	xcall _si5324SetC1B
	.dbline 443
;    si5324SetLockT(device, 0x01);
	ldi R18,1
	mov R16,R10
	xcall _si5324SetLockT
	.dbline 444
;    si5324SetFastLock(device);
	mov R16,R10
	xcall _si5324SetFastLock
	.dbline -2
L70:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r device 10 c
	.dbend
; }
; 
; 
