	.module si5324.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\V010000\si5324.c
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
;    uint8 rmwReg = xRead(X_REG_SI5324_CTRL);
	ldi R16,5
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
;    	  xWrite(X_REG_SI5324_CTRL, rmwReg);
	mov R18,R20
	ldi R16,5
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
;    	  xWrite(X_REG_SI5324_CTRL, rmwReg);
	mov R18,R20
	ldi R16,5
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
;    	  xWrite(X_REG_SI5324_CTRL, rmwReg);
	mov R18,R20
	ldi R16,5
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
	ldi R16,2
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
	ldi R16,2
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
	ldi R16,2
	xcall _sspiRead
	mov R20,R16
	.dbline 84
; 	  rmwReg &= ~(BIT1|BIT0);
	andi R20,252
	.dbline 85
; 	  sspiWrite(SI5324_1, 21, rmwReg);
	std y+0,R20
	ldi R18,21
	ldi R16,2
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
	ldi R16,2
	xcall _sspiRead
	mov R20,R16
	.dbline 99
; 	  rmwReg |= 0x3F;
	ori R20,63
	.dbline 100
; 	  sspiWrite(SI5324_1, 6, rmwReg);
	std y+0,R20
	ldi R18,6
	ldi R16,2
	xcall _sspiWrite
	.dbline 101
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
	.dbline 108
; }
; 
; /**
;  * Set Clock Selection as manual
;  */
; static void si5324SetManualClock(uint8 device)
; {
	.dbline 111
;    uint8 rmwReg;
; 
;    if (device == 1)
	cpi R20,1
	brne L19
X6:
	.dbline 112
;    {
	.dbline 113
;       rmwReg = sspiRead(SI5324_1, 4);
	ldi R18,4
	ldi R16,2
	xcall _sspiRead
	mov R20,R16
	.dbline 114
; 	  rmwReg &= ~(BIT7|BIT6);
	andi R20,63
	.dbline 115
; 	  sspiWrite(SI5324_1, 4, rmwReg);
	std y+0,R20
	ldi R18,4
	ldi R16,2
	xcall _sspiWrite
	.dbline 116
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
	.dbline 123
; }
; 
; /**
;  * set input buffers
;  */
; static void si5324SetInBuf(uint8 device)
; {
	.dbline 126
;    uint8 rmwReg;
; 
;    if (device == 1)
	cpi R20,1
	brne L22
X7:
	.dbline 127
;    {
	.dbline 128
;       rmwReg = sspiRead(SI5324_1, 11);
	ldi R18,11
	ldi R16,2
	xcall _sspiRead
	mov R20,R16
	.dbline 129
; 	  rmwReg |= BIT1;
	ori R20,2
	.dbline 130
; 	  rmwReg &= ~BIT0;
	andi R20,254
	.dbline 131
; 	  sspiWrite(SI5324_1, 11, rmwReg);
	std y+0,R20
	ldi R18,11
	ldi R16,2
	xcall _sspiWrite
	.dbline 132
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
	.dbline 139
; }
; 
; /**
;  * Select Input 1
;  */
; static void si5324SelectInput(uint8 device)
; {
	.dbline 142
;    uint8 rmwReg;
; 
;    if (device == 1)
	cpi R20,1
	brne L25
X8:
	.dbline 143
;    {
	.dbline 144
;       rmwReg = sspiRead(SI5324_1, 3);
	ldi R18,3
	ldi R16,2
	xcall _sspiRead
	mov R20,R16
	.dbline 145
; 	  rmwReg &= ~(BIT7|BIT6);
	andi R20,63
	.dbline 146
; 	  sspiWrite(SI5324_1, 3, rmwReg);
	std y+0,R20
	ldi R18,3
	ldi R16,2
	xcall _sspiWrite
	.dbline 147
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
	.dbline 154
; }
; 
; /**
;  * Enable Both Outputs
;  */
; static void si5324EnOuts(uint8 device)
; {
	.dbline 157
;    uint8 rmwReg;
; 
;    if (device == 1)
	cpi R20,1
	brne L28
X9:
	.dbline 158
;    {
	.dbline 159
;       rmwReg = sspiRead(SI5324_1, 10);
	ldi R18,10
	ldi R16,2
	xcall _sspiRead
	mov R20,R16
	.dbline 160
; 	  rmwReg &= ~(BIT3|BIT2);
	andi R20,243
	.dbline 161
; 	  sspiWrite(SI5324_1, 10, rmwReg);
	std y+0,R20
	ldi R18,10
	ldi R16,2
	xcall _sspiWrite
	.dbline 162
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
	.dbline 169
; }
; 
; /**
;  * Set N1_HS
;  */
; static void si5324SetN1HS(uint8 device, uint8 n1hs)
; {
	.dbline 173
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
	.dbline 174
;    n1hsReg &= 0xE0;
	andi R22,224
	.dbline 176
;    
;    if (device == 1)
	cpi R20,1
	brne L31
X10:
	.dbline 177
;    {
	.dbline 178
;       rmwReg = sspiRead(SI5324_1, 25);
	ldi R18,25
	ldi R16,2
	xcall _sspiRead
	mov R20,R16
	.dbline 179
; 	  rmwReg &= 0x1F;
	andi R20,31
	.dbline 180
; 	  rmwReg |= n1hsReg;
	or R20,R22
	.dbline 181
; 	  sspiWrite(SI5324_1, 25, rmwReg);
	std y+0,R20
	ldi R18,25
	ldi R16,2
	xcall _sspiWrite
	.dbline 182
;    }
L31:
	.dbline -2
L30:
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
	.dbline 189
; }
; 
; /**
;  * Set NC1_LS
;  */
; static void si5324SetNC1LS(uint8 device, uint8 nc1ls1, uint8 nc1ls2, uint8 nc1ls3)
; {
	.dbline 193
;    uint8 rmwReg;
;    uint8 nc1ls3Reg;
; 
;    nc1ls3Reg = nc1ls3 & 0x0F;
	ldd R22,y+9
	andi R22,15
	.dbline 195
;    
;    if (device == 1)
	cpi R20,1
	brne L34
X11:
	.dbline 196
;    {
	.dbline 197
;       rmwReg = sspiRead(SI5324_1, 31);
	ldi R18,31
	ldi R16,2
	xcall _sspiRead
	mov R20,R16
	.dbline 198
; 	  rmwReg &= 0xF0;
	andi R20,240
	.dbline 199
; 	  rmwReg |= nc1ls3Reg;
	or R20,R22
	.dbline 200
; 	  sspiWrite(SI5324_1, 31, rmwReg);
	std y+0,R20
	ldi R18,31
	ldi R16,2
	xcall _sspiWrite
	.dbline 201
; 	  sspiWrite(SI5324_1, 32, nc1ls2);
	ldd R0,y+7
	std y+0,R0
	ldi R18,32
	ldi R16,2
	xcall _sspiWrite
	.dbline 202
; 	  sspiWrite(SI5324_1, 33, nc1ls1);
	std y+0,R10
	ldi R18,33
	ldi R16,2
	xcall _sspiWrite
	.dbline 203
;    }
L34:
	.dbline -2
L33:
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
	.dbline 210
; }
; 
; /**
;  * Set NC2_LS
;  */
; static void si5324SetNC2LS(uint8 device, uint8 nc2ls1, uint8 nc2ls2, uint8 nc2ls3)
; {
	.dbline 214
;    uint8 rmwReg;
;    uint8 nc2ls3Reg;
; 
;    nc2ls3Reg = nc2ls3 & 0x0F;
	ldd R22,y+9
	andi R22,15
	.dbline 216
;    
;    if (device == 1)
	cpi R20,1
	brne L37
X12:
	.dbline 217
;    {
	.dbline 218
;       rmwReg = sspiRead(SI5324_1, 34);
	ldi R18,34
	ldi R16,2
	xcall _sspiRead
	mov R20,R16
	.dbline 219
; 	  rmwReg &= 0xF0;
	andi R20,240
	.dbline 220
; 	  rmwReg |= nc2ls3Reg;
	or R20,R22
	.dbline 221
; 	  sspiWrite(SI5324_1, 34, rmwReg);
	std y+0,R20
	ldi R18,34
	ldi R16,2
	xcall _sspiWrite
	.dbline 222
; 	  sspiWrite(SI5324_1, 35, nc2ls2);
	ldd R0,y+7
	std y+0,R0
	ldi R18,35
	ldi R16,2
	xcall _sspiWrite
	.dbline 223
; 	  sspiWrite(SI5324_1, 36, nc2ls1);
	std y+0,R10
	ldi R18,36
	ldi R16,2
	xcall _sspiWrite
	.dbline 224
;    }
L37:
	.dbline -2
L36:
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
	.dbline 231
; }
; 
; /**
;  * Set N2_HS
;  */
; static void si5324SetN2HS(uint8 device, uint8 n2hs)
; {
	.dbline 235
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
	.dbline 236
;    n2hsReg &= 0xE0;
	andi R22,224
	.dbline 238
;    
;    if (device == 1)
	cpi R20,1
	brne L40
X13:
	.dbline 239
;    {
	.dbline 240
;       rmwReg = sspiRead(SI5324_1, 40);
	ldi R18,40
	ldi R16,2
	xcall _sspiRead
	mov R20,R16
	.dbline 241
; 	  rmwReg &= 0x1F;
	andi R20,31
	.dbline 242
; 	  rmwReg |= n2hsReg;
	or R20,R22
	.dbline 243
; 	  sspiWrite(SI5324_1, 40, rmwReg);
	std y+0,R20
	ldi R18,40
	ldi R16,2
	xcall _sspiWrite
	.dbline 244
;    }
L40:
	.dbline -2
L39:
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
	.dbline 251
; }
; 
; /**
;  * Set N2_LS
;  */
; static void si5324SetN2LS(uint8 device, uint8 n2ls1, uint8 n2ls2, uint8 n2ls3)
; {
	.dbline 255
;    uint8 rmwReg;
;    uint8 n2ls3Reg;
; 
;    n2ls3Reg = n2ls3 & 0x0F;
	ldd R22,y+9
	andi R22,15
	.dbline 257
;    
;    if (device == 1)
	cpi R20,1
	brne L43
X14:
	.dbline 258
;    {
	.dbline 259
;       rmwReg = sspiRead(SI5324_1, 40);
	ldi R18,40
	ldi R16,2
	xcall _sspiRead
	mov R20,R16
	.dbline 260
; 	  rmwReg &= 0xF0;
	andi R20,240
	.dbline 261
; 	  rmwReg |= n2ls3Reg;
	or R20,R22
	.dbline 262
; 	  sspiWrite(SI5324_1, 40, rmwReg);
	std y+0,R20
	ldi R18,40
	ldi R16,2
	xcall _sspiWrite
	.dbline 263
; 	  sspiWrite(SI5324_1, 41, n2ls2);
	ldd R0,y+7
	std y+0,R0
	ldi R18,41
	ldi R16,2
	xcall _sspiWrite
	.dbline 264
; 	  sspiWrite(SI5324_1, 42, n2ls1);
	std y+0,R10
	ldi R18,42
	ldi R16,2
	xcall _sspiWrite
	.dbline 265
;    }
L43:
	.dbline -2
L42:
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
	.dbline 272
; }
; 
; /**
;  * Set N31
;  */
; static void si5324SetN31(uint8 device, uint8 n311, uint8 n312, uint8 n313)
; {
	.dbline 276
;    uint8 rmwReg;
;    uint8 n313Reg;
; 
;    n313Reg = n313 & 0x07;
	ldd R22,y+9
	andi R22,7
	.dbline 278
;    
;    if (device == 1)
	cpi R20,1
	brne L46
X15:
	.dbline 279
;    {
	.dbline 280
;       rmwReg = sspiRead(SI5324_1, 43);
	ldi R18,43
	ldi R16,2
	xcall _sspiRead
	mov R20,R16
	.dbline 281
; 	  rmwReg &= 0xF8;
	andi R20,248
	.dbline 282
; 	  rmwReg |= n313Reg;
	or R20,R22
	.dbline 283
; 	  sspiWrite(SI5324_1, 43, rmwReg);
	std y+0,R20
	ldi R18,43
	ldi R16,2
	xcall _sspiWrite
	.dbline 284
; 	  sspiWrite(SI5324_1, 44, n312);
	ldd R0,y+7
	std y+0,R0
	ldi R18,44
	ldi R16,2
	xcall _sspiWrite
	.dbline 285
; 	  sspiWrite(SI5324_1, 45, n311);
	std y+0,R10
	ldi R18,45
	ldi R16,2
	xcall _sspiWrite
	.dbline 286
;    }
L46:
	.dbline -2
L45:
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
	.dbfunc s si5324Ical _si5324Ical fV
;         rmwReg -> R20
;         device -> R20
	.even
_si5324Ical:
	st -y,R20
	mov R20,R16
	sbiw R28,1
	.dbline -1
	.dbline 293
; }
; 
; /**
;  * Start Internal Calibration
;  */
; static void si5324Ical(uint8 device)
; {
	.dbline 296
;    uint8 rmwReg;
;    
;    if (device == 1)
	cpi R20,1
	brne L49
X16:
	.dbline 297
;    {
	.dbline 298
;       rmwReg = sspiRead(SI5324_1, 136);
	ldi R18,136
	ldi R16,2
	xcall _sspiRead
	mov R20,R16
	.dbline 299
; 	  rmwReg |= BIT6;
	ori R20,64
	.dbline 300
; 	  sspiWrite(SI5324_1, 136, rmwReg);
	std y+0,R20
	ldi R18,136
	ldi R16,2
	xcall _sspiWrite
	.dbline 301
;    }
L49:
	.dbline -2
L48:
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
	.dbline 308
; }
; 
; /**
;  * Set C1B as output for CLKIN1 BAD
;  */
; static void si5324SetC1B(uint8 device)
; {
	.dbline 311
;    uint8 rmwReg;
; 
;    if (device == 1)
	cpi R20,1
	brne L52
X17:
	.dbline 312
;    {
	.dbline 313
;       rmwReg = sspiRead(SI5324_1, 20);
	ldi R18,20
	ldi R16,2
	xcall _sspiRead
	mov R20,R16
	.dbline 314
; 	  rmwReg |= BIT2;
	ori R20,4
	.dbline 315
; 	  rmwReg &= ~BIT0;
	andi R20,254
	.dbline 316
; 	  sspiWrite(SI5324_1, 20, rmwReg);
	std y+0,R20
	ldi R18,20
	ldi R16,2
	xcall _sspiWrite
	.dbline 317
;    }
L52:
	.dbline -2
L51:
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
	.dbline 324
; } 
; 
; /**
;  * Initialize Si5324
;  */
; void initSi5324(uint8 device)
; {
	.dbline 325
;    si5324Reset(device);
	mov R16,R10
	xcall _si5324Reset
	.dbline 326
;    si5324SetOutLevel(device);
	mov R16,R10
	xcall _si5324SetOutLevel
	.dbline 327
;    si5324SetClockSelector(device);
	mov R16,R10
	xcall _si5324SetClockSelector
	.dbline 328
;    si5324SetManualClock(device);	 
	mov R16,R10
	xcall _si5324SetManualClock
	.dbline 329
;    si5324SetInBuf(device);
	mov R16,R10
	xcall _si5324SetInBuf
	.dbline 330
;    si5324SelectInput(device);
	mov R16,R10
	xcall _si5324SelectInput
	.dbline 331
;    si5324EnOuts(device);
	mov R16,R10
	xcall _si5324EnOuts
	.dbline 332
;    si5324SetC1B(device);
	mov R16,R10
	xcall _si5324SetC1B
	.dbline -2
L54:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r device 10 c
	.dbend
; }
; 
; 
