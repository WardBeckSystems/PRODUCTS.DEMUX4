	.module cable.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\V010000\cable.c
	.dbfunc e getEqCD _getEqCD fc
;            reg -> R20
;          input -> R22
	.even
_getEqCD::
	st -y,R20
	st -y,R22
	mov R22,R16
	.dbline -1
	.dbline 7
; #include "cable.h"
; 
; /**
;  * Check Carrier Detect of each cable equalizer
;  */
; uint8 getEqCD(uint8 input)
; {
	.dbline 8
;    uint8 reg = xRead(X_REG_CABLE_STAT);
	ldi R16,9
	xcall _xRead
	mov R20,R16
	.dbline 10
;    
;    if (input == RX1)
	tst R22
	brne L2
X0:
	.dbline 11
;       reg &= EQ_1_CD;
	andi R20,1
	xjmp L3
L2:
	.dbline 12
;    else if (input == RX2)
	cpi R22,1
	brne L4
X1:
	.dbline 13
;       reg &= EQ_2_CD;
	andi R20,2
	xjmp L5
L4:
	.dbline 15
;    else 
;       reg = 0xFF;
	ldi R20,255
L5:
L3:
	.dbline 17
; 
;    if (reg)
	tst R20
	breq L6
X2:
	.dbline 18
;       return UNLOCKED;
	clr R16
	xjmp L1
L6:
	.dbline 20
;    else
;       return LOCKED;   	  
	ldi R16,1
	.dbline -2
L1:
	.dbline 0 ; func end
	ld R22,y+
	ld R20,y+
	ret
	.dbsym r reg 20 c
	.dbsym r input 22 c
	.dbend
	.dbfunc e setCdEqEn _setCdEqEn fV
;             en -> R10
	.even
_setCdEqEn::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 27
; }
; 
; /**
;  * Set EQ Enable of the cable driver
;  */
; void setCdEqEn(uint8 en)
; {
	.dbline 28
;    if (en)
	tst R10
	breq L9
X3:
	.dbline 29
;       xWrite(X_REG_CABLE_CTRL, CD_1_EQ_EN);
	ldi R18,1
	ldi R16,10
	xcall _xWrite
	xjmp L10
L9:
	.dbline 31
;    else
;       xWrite(X_REG_CABLE_CTRL, 0);
	clr R18
	ldi R16,10
	xcall _xWrite
L10:
	.dbline -2
L8:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r en 10 c
	.dbend
	.dbfunc e assertRstEqCdSr _assertRstEqCdSr fV
;         rmwReg -> R20
;          input -> R22
	.even
_assertRstEqCdSr::
	st -y,R20
	st -y,R22
	mov R22,R16
	.dbline -1
	.dbline 35
; }
; 
; void assertRstEqCdSr(uint8 input)
; {
	.dbline 36
;    uint8 rmwReg = xRead(X_REG_CABLE_STAT);
	ldi R16,9
	xcall _xRead
	mov R20,R16
	.dbline 38
; 
;    if (input == RX1)
	tst R22
	brne L12
X4:
	.dbline 39
;       rmwReg |= RST_EQ1_CD_SR;
	ori R20,4
	xjmp L13
L12:
	.dbline 40
;    else if (input == RX2)
	cpi R22,1
	brne L14
X5:
	.dbline 41
;       rmwReg |= RST_EQ2_CD_SR;
	ori R20,8
L14:
L13:
	.dbline 43
; 	  
;    xWrite(X_REG_CABLE_CTRL, rmwReg);
	mov R18,R20
	ldi R16,10
	xcall _xWrite
	.dbline -2
L11:
	.dbline 0 ; func end
	ld R22,y+
	ld R20,y+
	ret
	.dbsym r rmwReg 20 c
	.dbsym r input 22 c
	.dbend
	.dbfunc e clearRstEqCdSr _clearRstEqCdSr fV
;         rmwReg -> R20
;          input -> R22
	.even
_clearRstEqCdSr::
	st -y,R20
	st -y,R22
	mov R22,R16
	.dbline -1
	.dbline 47
; }
; 
; void clearRstEqCdSr(uint8 input)
; {
	.dbline 48
;    uint8 rmwReg = xRead(X_REG_CABLE_STAT);
	ldi R16,9
	xcall _xRead
	mov R20,R16
	.dbline 50
; 
;    if (input == RX1)
	tst R22
	brne L17
X6:
	.dbline 51
;       rmwReg &= ~RST_EQ1_CD_SR;
	andi R20,251
	xjmp L18
L17:
	.dbline 52
;    else if (input == RX2)
	cpi R22,1
	brne L19
X7:
	.dbline 53
;       rmwReg &= ~RST_EQ2_CD_SR;
	andi R20,247
L19:
L18:
	.dbline 55
; 	  
;    xWrite(X_REG_CABLE_CTRL, rmwReg);
	mov R18,R20
	ldi R16,10
	xcall _xWrite
	.dbline -2
L16:
	.dbline 0 ; func end
	ld R22,y+
	ld R20,y+
	ret
	.dbsym r rmwReg 20 c
	.dbsym r input 22 c
	.dbend
	.dbfunc e assertSetEqCdSr _assertSetEqCdSr fV
;         rmwReg -> R20
	.even
_assertSetEqCdSr::
	st -y,R20
	.dbline -1
	.dbline 59
; }
; 
; void assertSetEqCdSr(void)
; {
	.dbline 60
;    uint8 rmwReg = xRead(X_REG_CABLE_STAT);
	ldi R16,9
	xcall _xRead
	mov R20,R16
	.dbline 62
; 
;    rmwReg |= SET_EQ_CD_SR;
	ori R20,16
	.dbline 64
; 
;    xWrite(X_REG_CABLE_CTRL, rmwReg);
	mov R18,R20
	ldi R16,10
	xcall _xWrite
	.dbline -2
L21:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r rmwReg 20 c
	.dbend
	.dbfunc e clearSetEqCdSr _clearSetEqCdSr fV
;         rmwReg -> R20
	.even
_clearSetEqCdSr::
	st -y,R20
	.dbline -1
	.dbline 68
; }
; 
; void clearSetEqCdSr(void)
; {
	.dbline 69
;    uint8 rmwReg = xRead(X_REG_CABLE_STAT);
	ldi R16,9
	xcall _xRead
	mov R20,R16
	.dbline 71
; 
;    rmwReg &= ~SET_EQ_CD_SR;
	andi R20,239
	.dbline 73
; 	  
;    xWrite(X_REG_CABLE_CTRL, rmwReg);
	mov R18,R20
	ldi R16,10
	xcall _xWrite
	.dbline -2
L22:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r rmwReg 20 c
	.dbend
; }
; 
