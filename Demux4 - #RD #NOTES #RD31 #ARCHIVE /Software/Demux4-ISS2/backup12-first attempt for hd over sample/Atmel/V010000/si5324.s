	.module si5324.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\DEMUX4\Software\Atmel\V010000\si5324.c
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
	.dbfunc s si5324SetClkInRate _si5324SetClkInRate fV
;        rateReg -> R22
;         rmwReg -> R20
;           rate -> R22
;         device -> R20
	.even
_si5324SetClkInRate:
	st -y,R20
	st -y,R22
	mov R22,R18
	mov R20,R16
	sbiw R28,1
	.dbline -1
	.dbline 78
; } 
; 
; /**
;  * Set clkin rate of Si5324
;  */
; static void si5324SetClkInRate(uint8 device, uint8 rate)
; {
	.dbline 82
;    uint8 rmwReg;
;    uint8 rateReg;
;    
;    rateReg = rate & 0x07;
	andi R22,7
	.dbline 84
;    
;    if (device == 1)
	cpi R20,1
	brne L13
X4:
	.dbline 85
;    {
	.dbline 86
;       rmwReg = sspiRead(SI5324_1, 55);
	ldi R18,55
	ldi R16,1
	xcall _sspiRead
	mov R20,R16
	.dbline 87
; 	  rmwReg &= ~0x07;
	andi R20,248
	.dbline 88
; 	  rmwReg |= rateReg;
	or R20,R22
	.dbline 89
; 	  sspiWrite(SI5324_1, 55, rmwReg);
	std y+0,R20
	ldi R18,55
	ldi R16,1
	xcall _sspiWrite
	.dbline 90
;    }
L13:
	.dbline -2
L12:
	.dbline 0 ; func end
	adiw R28,1
	ld R22,y+
	ld R20,y+
	ret
	.dbsym r rateReg 22 c
	.dbsym r rmwReg 20 c
	.dbsym r rate 22 c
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
	.dbline 97
; } 
; 
; /**
;  * Set Clock Selection input as internal regiser not the CS_CA
;  */
; static void si5324SetClockSelector(uint8 device)
; {
	.dbline 100
;    uint8 rmwReg;
; 
;    if (device == 1)
	cpi R20,1
	brne L16
X5:
	.dbline 101
;    {
	.dbline 102
;       rmwReg = sspiRead(SI5324_1, 21);
	ldi R18,21
	ldi R16,1
	xcall _sspiRead
	mov R20,R16
	.dbline 103
; 	  rmwReg &= ~(BIT1|BIT0);
	andi R20,252
	.dbline 104
; 	  sspiWrite(SI5324_1, 21, rmwReg);
	std y+0,R20
	ldi R18,21
	ldi R16,1
	xcall _sspiWrite
	.dbline 105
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
	.dbfunc s si5324SetOutLevel _si5324SetOutLevel fV
;         rmwReg -> R20
;         device -> R20
	.even
_si5324SetOutLevel:
	st -y,R20
	mov R20,R16
	sbiw R28,1
	.dbline -1
	.dbline 112
; }
; 
; /**
;  * Set Output Level as LVDS
;  */
; static void si5324SetOutLevel(uint8 device)
; {
	.dbline 115
;    uint8 rmwReg;
; 
;    if (device == 1)
	cpi R20,1
	brne L19
X6:
	.dbline 116
;    {
	.dbline 117
;       rmwReg = sspiRead(SI5324_1, 6);
	ldi R18,6
	ldi R16,1
	xcall _sspiRead
	mov R20,R16
	.dbline 119
; 	  //rmwReg |= 0x39; //SET LVDS
; 	  rmwReg &= ~0x3F; //SET CML
	andi R20,192
	.dbline 120
; 	  rmwReg |= (BIT5|BIT4|BIT0); //SET CML
	ori R20,49
	.dbline 121
; 	  sspiWrite(SI5324_1, 6, rmwReg);
	std y+0,R20
	ldi R18,6
	ldi R16,1
	xcall _sspiWrite
	.dbline 122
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
	.dbfunc s si5324FosRefSel _si5324FosRefSel fV
;         rmwReg -> R20
;         device -> R20
	.even
_si5324FosRefSel:
	st -y,R20
	mov R20,R16
	sbiw R28,1
	.dbline -1
	.dbline 129
; }
; 
; /**
;  * Select FOS Ref
;  */
; static void si5324FosRefSel(uint8 device)
; {
	.dbline 132
;    uint8 rmwReg;
; 
;    if (device == 1)
	cpi R20,1
	brne L22
X7:
	.dbline 133
;    {
	.dbline 134
;       rmwReg = sspiRead(SI5324_1, 7);
	ldi R18,7
	ldi R16,1
	xcall _sspiRead
	mov R20,R16
	.dbline 135
; 	  rmwReg &= ~0x07; 
	andi R20,248
	.dbline 136
; 	  sspiWrite(SI5324_1, 7, rmwReg);
	std y+0,R20
	ldi R18,7
	ldi R16,1
	xcall _sspiWrite
	.dbline 137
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
	.dbfunc s si5324SetManualClock _si5324SetManualClock fV
;         rmwReg -> R20
;         device -> R20
	.even
_si5324SetManualClock:
	st -y,R20
	mov R20,R16
	sbiw R28,1
	.dbline -1
	.dbline 144
; }
; 
; /**
;  * Set Clock Selection as manual
;  */
; static void si5324SetManualClock(uint8 device)
; {
	.dbline 147
;    uint8 rmwReg;
; 
;    if (device == 1)
	cpi R20,1
	brne L25
X8:
	.dbline 148
;    {
	.dbline 149
;       rmwReg = sspiRead(SI5324_1, 4);
	ldi R18,4
	ldi R16,1
	xcall _sspiRead
	mov R20,R16
	.dbline 150
; 	  rmwReg &= ~(BIT7|BIT6);
	andi R20,63
	.dbline 151
; 	  sspiWrite(SI5324_1, 4, rmwReg);
	std y+0,R20
	ldi R18,4
	ldi R16,1
	xcall _sspiWrite
	.dbline 152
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
	.dbfunc s si5324SetInBuf _si5324SetInBuf fV
;         rmwReg -> R20
;         device -> R20
	.even
_si5324SetInBuf:
	st -y,R20
	mov R20,R16
	sbiw R28,1
	.dbline -1
	.dbline 159
; }
; 
; /**
;  * set input buffers
;  */
; static void si5324SetInBuf(uint8 device)
; {
	.dbline 162
;    uint8 rmwReg;
; 
;    if (device == 1)
	cpi R20,1
	brne L28
X9:
	.dbline 163
;    {
	.dbline 164
;       rmwReg = sspiRead(SI5324_1, 11);
	ldi R18,11
	ldi R16,1
	xcall _sspiRead
	mov R20,R16
	.dbline 165
; 	  rmwReg |= BIT1;
	ori R20,2
	.dbline 166
; 	  rmwReg &= ~BIT0;
	andi R20,254
	.dbline 167
; 	  sspiWrite(SI5324_1, 11, rmwReg);
	std y+0,R20
	ldi R18,11
	ldi R16,1
	xcall _sspiWrite
	.dbline 168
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
	.dbfunc s si5324SelectInput _si5324SelectInput fV
;         rmwReg -> R20
;         device -> R20
	.even
_si5324SelectInput:
	st -y,R20
	mov R20,R16
	sbiw R28,1
	.dbline -1
	.dbline 175
; }
; 
; /**
;  * Select Input 1
;  */
; static void si5324SelectInput(uint8 device)
; {
	.dbline 178
;    uint8 rmwReg;
; 
;    if (device == 1)
	cpi R20,1
	brne L31
X10:
	.dbline 179
;    {
	.dbline 180
;       rmwReg = sspiRead(SI5324_1, 3);
	ldi R18,3
	ldi R16,1
	xcall _sspiRead
	mov R20,R16
	.dbline 181
; 	  rmwReg &= ~(BIT7|BIT6);
	andi R20,63
	.dbline 182
; 	  rmwReg |= BIT4; // set SQ_ICAL to 1;
	ori R20,16
	.dbline 183
; 	  sspiWrite(SI5324_1, 3, rmwReg);
	std y+0,R20
	ldi R18,3
	ldi R16,1
	xcall _sspiWrite
	.dbline 184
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
	.dbfunc s si5324EnOuts _si5324EnOuts fV
;         rmwReg -> R20
;         device -> R20
	.even
_si5324EnOuts:
	st -y,R20
	mov R20,R16
	sbiw R28,1
	.dbline -1
	.dbline 191
; }
; 
; /**
;  * Enable Both Outputs
;  */
; static void si5324EnOuts(uint8 device)
; {
	.dbline 194
;    uint8 rmwReg;
; 
;    if (device == 1)
	cpi R20,1
	brne L34
X11:
	.dbline 195
;    {
	.dbline 196
;       rmwReg = sspiRead(SI5324_1, 10);
	ldi R18,10
	ldi R16,1
	xcall _sspiRead
	mov R20,R16
	.dbline 197
; 	  rmwReg &= ~(BIT3); //Enable output 2
	andi R20,247
	.dbline 198
; 	  rmwReg |= (BIT2); //Disable output 1
	ori R20,4
	.dbline 199
; 	  sspiWrite(SI5324_1, 10, rmwReg);
	std y+0,R20
	ldi R18,10
	ldi R16,1
	xcall _sspiWrite
	.dbline 200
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
	.dbfunc s si5324Ical _si5324Ical fV
;         rmwReg -> R20
;         device -> R20
	.even
_si5324Ical:
	st -y,R20
	mov R20,R16
	sbiw R28,1
	.dbline -1
	.dbline 207
; }
; 
; /**
;  * Start Internal Calibration
;  */
; static void si5324Ical(uint8 device)
; {
	.dbline 210
;    uint8 rmwReg;
;    
;    if (device == 1)
	cpi R20,1
	brne L37
X12:
	.dbline 211
;    {
	.dbline 212
;       rmwReg = sspiRead(SI5324_1, 136);
	ldi R18,136
	ldi R16,1
	xcall _sspiRead
	mov R20,R16
	.dbline 213
; 	  rmwReg |= BIT6;
	ori R20,64
	.dbline 214
; 	  sspiWrite(SI5324_1, 136, rmwReg);
	std y+0,R20
	ldi R18,136
	ldi R16,1
	xcall _sspiWrite
	.dbline 215
;    }
L37:
	.dbline -2
L36:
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
	.dbline 222
; }
; 
; /**
;  * Set C1B as output for CLKIN1 BAD
;  */
; static void si5324SetC1B(uint8 device)
; {
	.dbline 225
;    uint8 rmwReg;
; 
;    if (device == 1)
	cpi R20,1
	brne L40
X13:
	.dbline 226
;    {
	.dbline 227
;       rmwReg = sspiRead(SI5324_1, 20);
	ldi R18,20
	ldi R16,1
	xcall _sspiRead
	mov R20,R16
	.dbline 228
; 	  rmwReg |= BIT2;
	ori R20,4
	.dbline 229
; 	  rmwReg &= ~BIT0;
	andi R20,254
	.dbline 230
; 	  rmwReg &= ~BIT3;
	andi R20,247
	.dbline 231
; 	  sspiWrite(SI5324_1, 20, rmwReg);
	std y+0,R20
	ldi R18,20
	ldi R16,1
	xcall _sspiWrite
	.dbline 232
;    }
L40:
	.dbline -2
L39:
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
	.dbline 239
; } 
; 
; /**
;  * Set N1_HS
;  */
; static void si5324SetN1HS(uint8 device, uint8 n1hs)
; {
	.dbline 243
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
	.dbline 244
;    n1hsReg &= N1_HS_MASK;
	andi R22,224
	.dbline 246
;    
;    if (device == 1)
	cpi R20,1
	brne L43
X14:
	.dbline 247
;    {
	.dbline 248
;       rmwReg = sspiRead(SI5324_1, 25);
	ldi R18,25
	ldi R16,1
	xcall _sspiRead
	mov R20,R16
	.dbline 249
; 	  rmwReg &= ~N1_HS_MASK;
	andi R20,31
	.dbline 250
; 	  rmwReg |= n1hsReg;
	or R20,R22
	.dbline 251
; 	  sspiWrite(SI5324_1, 25, rmwReg);
	std y+0,R20
	ldi R18,25
	ldi R16,1
	xcall _sspiWrite
	.dbline 252
;    }
L43:
	.dbline -2
L42:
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
	.dbline 259
; }
; 		 
; /**
;  * Set NC1_LS
;  */
; static void si5324SetNC1LS(uint8 device, uint8 nc1ls1, uint8 nc1ls2, uint8 nc1ls3)
; {
	.dbline 263
;    uint8 rmwReg;
;    uint8 nc1ls3Reg;
; 
;    nc1ls3Reg = nc1ls3 & NC1_LS_MASK;
	ldd R22,y+9
	andi R22,15
	.dbline 265
;    
;    if (device == 1)
	cpi R20,1
	brne L46
X15:
	.dbline 266
;    {
	.dbline 267
;       rmwReg = sspiRead(SI5324_1, 31);
	ldi R18,31
	ldi R16,1
	xcall _sspiRead
	mov R20,R16
	.dbline 268
; 	  rmwReg &= ~NC1_LS_MASK;
	andi R20,240
	.dbline 269
; 	  rmwReg |= nc1ls3Reg;
	or R20,R22
	.dbline 270
; 	  sspiWrite(SI5324_1, 31, rmwReg);
	std y+0,R20
	ldi R18,31
	ldi R16,1
	xcall _sspiWrite
	.dbline 271
; 	  sspiWrite(SI5324_1, 32, nc1ls2);
	ldd R0,y+7
	std y+0,R0
	ldi R18,32
	ldi R16,1
	xcall _sspiWrite
	.dbline 272
; 	  sspiWrite(SI5324_1, 33, nc1ls1);
	std y+0,R10
	ldi R18,33
	ldi R16,1
	xcall _sspiWrite
	.dbline 273
;    }
L46:
	.dbline -2
L45:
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
	.dbline 280
; }
; 
; /**
;  * Set NC2_LS
;  */
; static void si5324SetNC2LS(uint8 device, uint8 nc2ls1, uint8 nc2ls2, uint8 nc2ls3)
; {
	.dbline 284
;    uint8 rmwReg;
;    uint8 nc2ls3Reg;
; 
;    nc2ls3Reg = nc2ls3 & NC2_LS_MASK;
	ldd R22,y+9
	andi R22,15
	.dbline 286
;    
;    if (device == 1)
	cpi R20,1
	brne L49
X16:
	.dbline 287
;    {
	.dbline 288
;       rmwReg = sspiRead(SI5324_1, 34);
	ldi R18,34
	ldi R16,1
	xcall _sspiRead
	mov R20,R16
	.dbline 289
; 	  rmwReg &= ~NC2_LS_MASK;
	andi R20,240
	.dbline 290
; 	  rmwReg |= nc2ls3Reg;
	or R20,R22
	.dbline 291
; 	  sspiWrite(SI5324_1, 34, rmwReg);
	std y+0,R20
	ldi R18,34
	ldi R16,1
	xcall _sspiWrite
	.dbline 292
; 	  sspiWrite(SI5324_1, 35, nc2ls2);
	ldd R0,y+7
	std y+0,R0
	ldi R18,35
	ldi R16,1
	xcall _sspiWrite
	.dbline 293
; 	  sspiWrite(SI5324_1, 36, nc2ls1);
	std y+0,R10
	ldi R18,36
	ldi R16,1
	xcall _sspiWrite
	.dbline 294
;    }
L49:
	.dbline -2
L48:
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
	.dbline 301
; }
; 
; /**
;  * Set N2_HS
;  */
; static void si5324SetN2HS(uint8 device, uint8 n2hs)
; {
	.dbline 305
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
	.dbline 306
;    n2hsReg &= N2_HS_MASK;
	andi R22,224
	.dbline 308
;    
;    if (device == 1)
	cpi R20,1
	brne L52
X17:
	.dbline 309
;    {
	.dbline 310
;       rmwReg = sspiRead(SI5324_1, 40);
	ldi R18,40
	ldi R16,1
	xcall _sspiRead
	mov R20,R16
	.dbline 311
; 	  rmwReg &= ~N2_HS_MASK;
	andi R20,31
	.dbline 312
; 	  rmwReg |= n2hsReg;
	or R20,R22
	.dbline 313
; 	  sspiWrite(SI5324_1, 40, rmwReg);
	std y+0,R20
	ldi R18,40
	ldi R16,1
	xcall _sspiWrite
	.dbline 314
;    }
L52:
	.dbline -2
L51:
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
	.dbline 321
; }
; 
; /**
;  * Set N2_LS
;  */
; static void si5324SetN2LS(uint8 device, uint8 n2ls1, uint8 n2ls2, uint8 n2ls3)
; {
	.dbline 325
;    uint8 rmwReg;
;    uint8 n2ls3Reg;
; 
;    n2ls3Reg = n2ls3 & N2_LS_MASK;
	ldd R22,y+9
	andi R22,15
	.dbline 327
;    
;    if (device == 1)
	cpi R20,1
	brne L55
X18:
	.dbline 328
;    {
	.dbline 329
;       rmwReg = sspiRead(SI5324_1, 40);
	ldi R18,40
	ldi R16,1
	xcall _sspiRead
	mov R20,R16
	.dbline 330
; 	  rmwReg &= ~N2_LS_MASK;
	andi R20,240
	.dbline 331
; 	  rmwReg |= n2ls3Reg;
	or R20,R22
	.dbline 332
; 	  sspiWrite(SI5324_1, 40, rmwReg);
	std y+0,R20
	ldi R18,40
	ldi R16,1
	xcall _sspiWrite
	.dbline 333
; 	  sspiWrite(SI5324_1, 41, n2ls2);
	ldd R0,y+7
	std y+0,R0
	ldi R18,41
	ldi R16,1
	xcall _sspiWrite
	.dbline 334
; 	  sspiWrite(SI5324_1, 42, n2ls1);
	std y+0,R10
	ldi R18,42
	ldi R16,1
	xcall _sspiWrite
	.dbline 335
;    }
L55:
	.dbline -2
L54:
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
	.dbline 342
; }
; 
; /**
;  * Set N31
;  */
; static void si5324SetN31(uint8 device, uint8 n311, uint8 n312, uint8 n313)
; {
	.dbline 346
;    uint8 rmwReg;
;    uint8 n313Reg;
; 
;    n313Reg = n313 & N31_MASK;
	ldd R22,y+9
	andi R22,7
	.dbline 348
;    
;    if (device == 1)
	cpi R20,1
	brne L58
X19:
	.dbline 349
;    {
	.dbline 350
;       rmwReg = sspiRead(SI5324_1, 43);
	ldi R18,43
	ldi R16,1
	xcall _sspiRead
	mov R20,R16
	.dbline 351
; 	  rmwReg &= ~N31_MASK;
	andi R20,248
	.dbline 352
; 	  rmwReg |= n313Reg;
	or R20,R22
	.dbline 353
; 	  sspiWrite(SI5324_1, 43, rmwReg);
	std y+0,R20
	ldi R18,43
	ldi R16,1
	xcall _sspiWrite
	.dbline 354
; 	  sspiWrite(SI5324_1, 44, n312);
	ldd R0,y+7
	std y+0,R0
	ldi R18,44
	ldi R16,1
	xcall _sspiWrite
	.dbline 355
; 	  sspiWrite(SI5324_1, 45, n311);
	std y+0,R10
	ldi R18,45
	ldi R16,1
	xcall _sspiWrite
	.dbline 356
;    }
L58:
	.dbline -2
L57:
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
	.dbline 363
; }
; 
; /**
;  * setup pll parameters 
;  */
; void si5324SetupPll(uint8 device, uint8 standard)
; {
	.dbline 364
;    if (standard == LOCK_3GA)
	cpi R20,3
	brne L61
X20:
	.dbline 365
;    {
	.dbline 366
;       si5324SetBW(device, 10);
	ldi R18,10
	mov R16,R10
	xcall _si5324SetBW
	.dbline 367
; 	  si5324SetClkInRate(device, 3);
	ldi R18,3
	mov R16,R10
	xcall _si5324SetClkInRate
	.dbline 368
;       si5324SetN1HS(device, N1_HS_3G);
	ldi R18,2
	mov R16,R10
	xcall _si5324SetN1HS
	.dbline 369
; 	  si5324SetNC1LS(device, NC1_LS1_3G, NC1_LS2_3G, NC1_LS3_3G);
	clr R2
	std y+2,R2
	std y+0,R2
	ldi R18,11
	mov R16,R10
	xcall _si5324SetNC1LS
	.dbline 370
; 	  si5324SetNC2LS(device, NC2_LS1_3G, NC2_LS2_3G, NC2_LS3_3G);
	clr R2
	std y+2,R2
	std y+0,R2
	ldi R18,5
	mov R16,R10
	xcall _si5324SetNC2LS
	.dbline 371
; 	  si5324SetN2HS(device, N2_HS_3G);
	ldi R18,6
	mov R16,R10
	xcall _si5324SetN2HS
	.dbline 372
; 	  si5324SetN2LS(device, N2_LS1_3G, N2_LS2_3G, N2_LS3_3G);
	clr R2
	std y+2,R2
	ldi R24,1
	std y+0,R24
	ldi R18,13
	mov R16,R10
	xcall _si5324SetN2LS
	.dbline 373
; 	  si5324SetN31(device, N31_1_3G, N31_2_3G, N31_3_3G);
	clr R2
	std y+2,R2
	std y+0,R2
	ldi R18,74
	mov R16,R10
	xcall _si5324SetN31
	.dbline 374
;    }
	xjmp L62
L61:
	.dbline 375
;    else if (standard == LOCK_HD)
	cpi R20,2
	brne L63
X21:
	.dbline 376
;    {
	.dbline 377
;       si5324SetBW(device, 10);
	ldi R18,10
	mov R16,R10
	xcall _si5324SetBW
	.dbline 378
; 	  si5324SetClkInRate(device, 2);
	ldi R18,2
	mov R16,R10
	xcall _si5324SetClkInRate
	.dbline 379
;       si5324SetN1HS(device, N1_HS_HD);
	ldi R18,4
	mov R16,R10
	xcall _si5324SetN1HS
	.dbline 380
; 	  si5324SetNC1LS(device, NC1_LS1_HD, NC1_LS2_HD, NC1_LS3_HD);
	clr R2
	std y+2,R2
	std y+0,R2
	ldi R18,13
	mov R16,R10
	xcall _si5324SetNC1LS
	.dbline 381
; 	  si5324SetNC2LS(device, NC2_LS1_HD, NC2_LS2_HD, NC2_LS3_HD);
	clr R2
	std y+2,R2
	std y+0,R2
	ldi R18,13
	mov R16,R10
	xcall _si5324SetNC2LS
	.dbline 382
; 	  si5324SetN2HS(device, N2_HS_HD);
	ldi R18,6
	mov R16,R10
	xcall _si5324SetN2HS
	.dbline 383
; 	  si5324SetN2LS(device, N2_LS1_HD, N2_LS2_HD, N2_LS3_HD);
	clr R2
	std y+2,R2
	ldi R24,1
	std y+0,R24
	ldi R18,23
	mov R16,R10
	xcall _si5324SetN2LS
	.dbline 384
; 	  si5324SetN31(device, N31_1_HD, N31_2_HD, N31_3_HD);
	clr R2
	std y+2,R2
	std y+0,R2
	ldi R18,74
	mov R16,R10
	xcall _si5324SetN31
	.dbline 385
;    }
	xjmp L64
L63:
	.dbline 386
;    else if (standard == LOCK_SD)
	cpi R20,1
	brne L65
X22:
	.dbline 387
;    {
	.dbline 388
;       si5324SetBW(device, 10);
	ldi R18,10
	mov R16,R10
	xcall _si5324SetBW
	.dbline 389
; 	  si5324SetClkInRate(device, 0);
	clr R18
	mov R16,R10
	xcall _si5324SetClkInRate
	.dbline 390
;       si5324SetN1HS(device, N1_HS_SD);
	ldi R18,5
	mov R16,R10
	xcall _si5324SetN1HS
	.dbline 391
; 	  si5324SetNC1LS(device, NC1_LS1_SD, NC1_LS2_SD, NC1_LS3_SD);
	clr R2
	std y+2,R2
	std y+0,R2
	ldi R18,21
	mov R16,R10
	xcall _si5324SetNC1LS
	.dbline 392
; 	  si5324SetNC2LS(device, NC2_LS1_SD, NC2_LS2_SD, NC2_LS3_SD);
	clr R2
	std y+2,R2
	std y+0,R2
	ldi R18,3
	mov R16,R10
	xcall _si5324SetNC2LS
	.dbline 393
; 	  si5324SetN2HS(device, N2_HS_SD);
	ldi R18,3
	mov R16,R10
	xcall _si5324SetN2HS
	.dbline 394
; 	  si5324SetN2LS(device, N2_LS1_SD, N2_LS2_SD, N2_LS3_SD);
	clr R2
	std y+2,R2
	ldi R24,1
	std y+0,R24
	ldi R18,139
	mov R16,R10
	xcall _si5324SetN2LS
	.dbline 395
; 	  si5324SetN31(device, N31_1_SD, N31_2_SD, N31_3_SD);
	clr R2
	std y+2,R2
	std y+0,R2
	ldi R18,13
	mov R16,R10
	xcall _si5324SetN31
	.dbline 413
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
L65:
L64:
L62:
	.dbline 415
; 
;    si5324Ical(device);
	mov R16,R10
	xcall _si5324Ical
	.dbline -2
L60:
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
	.dbline 422
; }
; 
; /**
;  * return the lock status on si5324
;  */
; uint8 si5324GetLockStatus(void)
; {
	.dbline 423
;    uint8 reg = sspiRead(SI5324_1, 130);
	ldi R18,130
	ldi R16,1
	xcall _sspiRead
	mov R10,R16
	.dbline 425
;    
;    if (reg & BIT0)
	sbrs R16,0
	rjmp L68
X23:
	.dbline 426
;       return UNLOCKED;
	clr R16
	xjmp L67
L68:
	.dbline 428
;    else
;       return LOCKED;
	ldi R16,1
	.dbline -2
L67:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r reg 10 c
	.dbend
	.dbfunc e si5324GetFosStatus _si5324GetFosStatus fc
;            reg -> R10
	.even
_si5324GetFosStatus::
	st -y,R10
	.dbline -1
	.dbline 435
; }
; 
; /**
;  * return the FOS status on si5324
;  */
; uint8 si5324GetFosStatus(void)
; {
	.dbline 436
;    uint8 reg = sspiRead(SI5324_1, 130);
	ldi R18,130
	ldi R16,1
	xcall _sspiRead
	mov R10,R16
	.dbline 438
;    
;    if (reg & BIT1)
	sbrs R16,1
	rjmp L71
X24:
	.dbline 439
;       return UNLOCKED;
	clr R16
	xjmp L70
L71:
	.dbline 441
;    else
;       return LOCKED;
	ldi R16,1
	.dbline -2
L70:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r reg 10 c
	.dbend
	.dbfunc e si5324GetLos1Status _si5324GetLos1Status fc
;            reg -> R10
	.even
_si5324GetLos1Status::
	st -y,R10
	.dbline -1
	.dbline 448
; }
; 
; /**
;  * return the LOS1 status on si5324
;  */
; uint8 si5324GetLos1Status(void)
; {
	.dbline 449
;    uint8 reg = sspiRead(SI5324_1, 129);
	ldi R18,129
	ldi R16,1
	xcall _sspiRead
	mov R10,R16
	.dbline 451
;    
;    if (reg & BIT1)
	sbrs R16,1
	rjmp L74
X25:
	.dbline 452
;       return UNLOCKED;
	clr R16
	xjmp L73
L74:
	.dbline 454
;    else
;       return LOCKED;
	ldi R16,1
	.dbline -2
L73:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r reg 10 c
	.dbend
	.dbfunc e si5324GetLosxStatus _si5324GetLosxStatus fc
;            reg -> R10
	.even
_si5324GetLosxStatus::
	st -y,R10
	.dbline -1
	.dbline 461
; }
; 
; /**
;  * return the LOSX status on si5324
;  */
; uint8 si5324GetLosxStatus(void)
; {
	.dbline 462
;    uint8 reg = sspiRead(SI5324_1, 129);
	ldi R18,129
	ldi R16,1
	xcall _sspiRead
	mov R10,R16
	.dbline 464
;    
;    if (reg & BIT0)
	sbrs R16,0
	rjmp L77
X26:
	.dbline 465
;       return UNLOCKED;
	clr R16
	xjmp L76
L77:
	.dbline 467
;    else
;       return LOCKED;
	ldi R16,1
	.dbline -2
L76:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r reg 10 c
	.dbend
	.dbfunc e si5324GetLos1Flag _si5324GetLos1Flag fc
;            reg -> R10
	.even
_si5324GetLos1Flag::
	st -y,R10
	.dbline -1
	.dbline 474
; }
; 
; /**
;  * return the LOS1 flag on si5324
;  */
; uint8 si5324GetLos1Flag(void)
; {
	.dbline 475
;    uint8 reg = sspiRead(SI5324_1, 131);
	ldi R18,131
	ldi R16,1
	xcall _sspiRead
	mov R10,R16
	.dbline 477
;    
;    if (reg & BIT1)
	sbrs R16,1
	rjmp L80
X27:
	.dbline 478
;       return UNLOCKED;
	clr R16
	xjmp L79
L80:
	.dbline 480
;    else
;       return LOCKED;
	ldi R16,1
	.dbline -2
L79:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r reg 10 c
	.dbend
	.dbfunc e si5324GetLosxFlag _si5324GetLosxFlag fc
;            reg -> R10
	.even
_si5324GetLosxFlag::
	st -y,R10
	.dbline -1
	.dbline 487
; }
; 
; /**
;  * return the LOSX flag on si5324
;  */
; uint8 si5324GetLosxFlag(void)
; {
	.dbline 488
;    uint8 reg = sspiRead(SI5324_1, 131);
	ldi R18,131
	ldi R16,1
	xcall _sspiRead
	mov R10,R16
	.dbline 490
;    
;    if (reg & BIT0)
	sbrs R16,0
	rjmp L83
X28:
	.dbline 491
;       return UNLOCKED;
	clr R16
	xjmp L82
L83:
	.dbline 493
;    else
;       return LOCKED;
	ldi R16,1
	.dbline -2
L82:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r reg 10 c
	.dbend
	.dbfunc e si5324ClearLos1Flag _si5324ClearLos1Flag fV
;         rmwReg -> R20
	.even
_si5324ClearLos1Flag::
	st -y,R20
	sbiw R28,1
	.dbline -1
	.dbline 500
; }
; 
; /**
;  * clear the LOS1 flag on si5324
;  */
; void si5324ClearLos1Flag(void)
; {
	.dbline 501
;    uint8 rmwReg = sspiRead(SI5324_1, 131);
	ldi R18,131
	ldi R16,1
	xcall _sspiRead
	mov R20,R16
	.dbline 503
;    
;    rmwReg &= ~BIT1;
	andi R20,253
	.dbline 504
;    sspiWrite(SI5324_1, 131, rmwReg);
	std y+0,R20
	ldi R18,131
	ldi R16,1
	xcall _sspiWrite
	.dbline -2
L85:
	.dbline 0 ; func end
	adiw R28,1
	ld R20,y+
	ret
	.dbsym r rmwReg 20 c
	.dbend
	.dbfunc e si5324ClearLosxFlag _si5324ClearLosxFlag fV
;         rmwReg -> R20
	.even
_si5324ClearLosxFlag::
	st -y,R20
	sbiw R28,1
	.dbline -1
	.dbline 511
; }
; 
; /**
;  * clear the LOSX flag on si5324
;  */
; void si5324ClearLosxFlag(void)
; {
	.dbline 512
;    uint8 rmwReg = sspiRead(SI5324_1, 131);
	ldi R18,131
	ldi R16,1
	xcall _sspiRead
	mov R20,R16
	.dbline 514
;    
;    rmwReg &= ~BIT0;
	andi R20,254
	.dbline 515
;    sspiWrite(SI5324_1, 131, rmwReg);
	std y+0,R20
	ldi R18,131
	ldi R16,1
	xcall _sspiWrite
	.dbline -2
L86:
	.dbline 0 ; func end
	adiw R28,1
	ld R20,y+
	ret
	.dbsym r rmwReg 20 c
	.dbend
	.dbfunc e si5324GetLolFlag _si5324GetLolFlag fc
;            reg -> R10
	.even
_si5324GetLolFlag::
	st -y,R10
	.dbline -1
	.dbline 522
; }
; 
; /**
;  * return the LOL flag on si5324
;  */
; uint8 si5324GetLolFlag(void)
; {
	.dbline 523
;    uint8 reg = sspiRead(SI5324_1, 132);
	ldi R18,132
	ldi R16,1
	xcall _sspiRead
	mov R10,R16
	.dbline 525
;    
;    if (reg & BIT1)
	sbrs R16,1
	rjmp L88
X29:
	.dbline 526
;       return UNLOCKED;
	clr R16
	xjmp L87
L88:
	.dbline 528
;    else
;       return LOCKED;
	ldi R16,1
	.dbline -2
L87:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r reg 10 c
	.dbend
	.dbfunc e si5324GetFos1Flag _si5324GetFos1Flag fc
;            reg -> R10
	.even
_si5324GetFos1Flag::
	st -y,R10
	.dbline -1
	.dbline 535
; }
; 
; /**
;  * return the FOS1 flag on si5324
;  */
; uint8 si5324GetFos1Flag(void)
; {
	.dbline 536
;    uint8 reg = sspiRead(SI5324_1, 132);
	ldi R18,132
	ldi R16,1
	xcall _sspiRead
	mov R10,R16
	.dbline 538
;    
;    if (reg & BIT2)
	sbrs R16,2
	rjmp L91
X30:
	.dbline 539
;       return UNLOCKED;
	clr R16
	xjmp L90
L91:
	.dbline 541
;    else
;       return LOCKED;
	ldi R16,1
	.dbline -2
L90:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r reg 10 c
	.dbend
	.dbfunc e si5324ClearLolFlag _si5324ClearLolFlag fV
;         rmwReg -> R20
	.even
_si5324ClearLolFlag::
	st -y,R20
	sbiw R28,1
	.dbline -1
	.dbline 548
; }
; 
; /**
;  * clear the LOL flag on si5324
;  */
; void si5324ClearLolFlag(void)
; {
	.dbline 549
;    uint8 rmwReg = sspiRead(SI5324_1, 132);
	ldi R18,132
	ldi R16,1
	xcall _sspiRead
	mov R20,R16
	.dbline 551
;    
;    rmwReg &= ~BIT1;
	andi R20,253
	.dbline 552
;    sspiWrite(SI5324_1, 132, rmwReg);
	std y+0,R20
	ldi R18,132
	ldi R16,1
	xcall _sspiWrite
	.dbline -2
L93:
	.dbline 0 ; func end
	adiw R28,1
	ld R20,y+
	ret
	.dbsym r rmwReg 20 c
	.dbend
	.dbfunc e si5324ClearFos1Flag _si5324ClearFos1Flag fV
;         rmwReg -> R20
	.even
_si5324ClearFos1Flag::
	st -y,R20
	sbiw R28,1
	.dbline -1
	.dbline 559
; }
; 
; /**
;  * clear the FOS1 flag on si5324
;  */
; void si5324ClearFos1Flag(void)
; {
	.dbline 560
;    uint8 rmwReg = sspiRead(SI5324_1, 132);
	ldi R18,132
	ldi R16,1
	xcall _sspiRead
	mov R20,R16
	.dbline 562
;    
;    rmwReg &= ~BIT2;
	andi R20,251
	.dbline 563
;    sspiWrite(SI5324_1, 132, rmwReg);
	std y+0,R20
	ldi R18,132
	ldi R16,1
	xcall _sspiWrite
	.dbline -2
L94:
	.dbline 0 ; func end
	adiw R28,1
	ld R20,y+
	ret
	.dbsym r rmwReg 20 c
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
	.dbline 570
; }
; 
; /**
;  * Set LOCKT Value
;  */
; static void si5324SetLockT(uint8 device, uint8 val)
; {
	.dbline 572
;    uint8 rmwReg;
;    uint8 lockt = val & 0x7;
	andi R22,7
	.dbline 574
; 
;    if (device == 1)
	cpi R20,1
	brne L96
X31:
	.dbline 575
;    {
	.dbline 576
;       rmwReg = sspiRead(SI5324_1, 19);
	ldi R18,19
	ldi R16,1
	xcall _sspiRead
	mov R20,R16
	.dbline 577
; 	  rmwReg &= ~0x7;
	andi R20,248
	.dbline 578
; 	  rmwReg |= lockt;
	or R20,R22
	.dbline 580
; 	  //rmwReg |= (BIT7|BIT6|BIT5); //Enable FOS
; 	  sspiWrite(SI5324_1, 19, rmwReg);
	std y+0,R20
	ldi R18,19
	ldi R16,1
	xcall _sspiWrite
	.dbline 581
;    }
L96:
	.dbline -2
L95:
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
	.dbline 588
; }
; 
; /**
;  * Enable Fast Lock
;  */
; static void si5324SetFastLock(uint8 device)
; {
	.dbline 591
;    uint8 rmwReg;
; 
;    if (device == 1)
	cpi R20,1
	brne L99
X32:
	.dbline 592
;    {
	.dbline 593
;       rmwReg = sspiRead(SI5324_1, 137);
	ldi R18,137
	ldi R16,1
	xcall _sspiRead
	mov R20,R16
	.dbline 594
; 	  rmwReg |= BIT0;
	ori R20,1
	.dbline 595
; 	  sspiWrite(SI5324_1, 137, rmwReg);
	std y+0,R20
	ldi R18,137
	ldi R16,1
	xcall _sspiWrite
	.dbline 596
;    }
L99:
	.dbline -2
L98:
	.dbline 0 ; func end
	adiw R28,1
	ld R20,y+
	ret
	.dbsym r rmwReg 20 c
	.dbsym r device 20 c
	.dbend
	.dbfunc e si5324Bypass _si5324Bypass fV
;         rmwReg -> R20
;             en -> R10
	.even
_si5324Bypass::
	st -y,R10
	st -y,R20
	mov R10,R16
	sbiw R28,1
	.dbline -1
	.dbline 603
; }
; 
; /**
;  * enable or disable bypass mode
;  */
; void si5324Bypass(uint8 en)
; {
	.dbline 604
;    uint8 rmwReg = sspiRead(SI5324_1, 0);
	clr R18
	ldi R16,1
	xcall _sspiRead
	mov R20,R16
	.dbline 606
;    
;    if (en)
	tst R10
	breq L102
X33:
	.dbline 607
;       rmwReg |= BIT1;
	ori R20,2
	xjmp L103
L102:
	.dbline 609
;    else
;       rmwReg &= ~BIT1;
	andi R20,253
L103:
	.dbline 611
; 	  
;    sspiWrite(SI5324_1, 0, rmwReg);
	std y+0,R20
	clr R18
	ldi R16,1
	xcall _sspiWrite
	.dbline -2
L101:
	.dbline 0 ; func end
	adiw R28,1
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r rmwReg 20 c
	.dbsym r en 10 c
	.dbend
	.dbfunc e initSi5324 _initSi5324 fV
;         device -> R10
	.even
_initSi5324::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 619
; }
; 
; 
; /**
;  * Initialize Si5324
;  */
; void initSi5324(uint8 device)
; {
	.dbline 620
;    si5324Reset(device);
	mov R16,R10
	xcall _si5324Reset
	.dbline 621
;    si5324SetOutLevel(device);
	mov R16,R10
	xcall _si5324SetOutLevel
	.dbline 622
;    si5324FosRefSel(device);
	mov R16,R10
	xcall _si5324FosRefSel
	.dbline 623
;    si5324SetClockSelector(device);
	mov R16,R10
	xcall _si5324SetClockSelector
	.dbline 624
;    si5324SetManualClock(device);	 
	mov R16,R10
	xcall _si5324SetManualClock
	.dbline 625
;    si5324SetInBuf(device);
	mov R16,R10
	xcall _si5324SetInBuf
	.dbline 626
;    si5324SelectInput(device);
	mov R16,R10
	xcall _si5324SelectInput
	.dbline 627
;    si5324EnOuts(device);
	mov R16,R10
	xcall _si5324EnOuts
	.dbline 628
;    si5324SetC1B(device);
	mov R16,R10
	xcall _si5324SetC1B
	.dbline 629
;    si5324SetLockT(device, 0x01);
	ldi R18,1
	mov R16,R10
	xcall _si5324SetLockT
	.dbline 630
;    si5324SetFastLock(device);
	mov R16,R10
	xcall _si5324SetFastLock
	.dbline -2
L104:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r device 10 c
	.dbend
; }
; 
; 
