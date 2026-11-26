	.module cable.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\cable.c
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
;         rmwReg -> R20
;             en -> R10
	.even
_setCdEqEn::
	st -y,R10
	st -y,R20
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
;    uint8 rmwReg = xRead(X_REG_CABLE_CTRL);
	ldi R16,10
	xcall _xRead
	mov R20,R16
	.dbline 30
; 
;    if (en)
	tst R10
	breq L9
X3:
	.dbline 31
;    	  rmwReg |= CD_1_EQ_EN;
	ori R20,1
	xjmp L10
L9:
	.dbline 33
;    else
;    	  rmwReg &= ~CD_1_EQ_EN;
	andi R20,254
L10:
	.dbline 35
; 
;    xWrite(X_REG_CABLE_CTRL, rmwReg);
	mov R18,R20
	ldi R16,10
	xcall _xWrite
	.dbline -2
L8:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r rmwReg 20 c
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
	.dbline 39
; }
; 
; void assertRstEqCdSr(uint8 input)
; {
	.dbline 40
;    uint8 rmwReg = xRead(X_REG_CABLE_CTRL);
	ldi R16,10
	xcall _xRead
	mov R20,R16
	.dbline 42
; 
;    if (input == RX1)
	tst R22
	brne L12
X4:
	.dbline 43
;       rmwReg |= RST_EQ1_CD_SR;
	ori R20,4
	xjmp L13
L12:
	.dbline 44
;    else if (input == RX2)
	cpi R22,1
	brne L14
X5:
	.dbline 45
;       rmwReg |= RST_EQ2_CD_SR;
	ori R20,8
L14:
L13:
	.dbline 47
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
	.dbline 51
; }
; 
; void clearRstEqCdSr(uint8 input)
; {
	.dbline 52
;    uint8 rmwReg = xRead(X_REG_CABLE_CTRL);
	ldi R16,10
	xcall _xRead
	mov R20,R16
	.dbline 54
; 
;    if (input == RX1)
	tst R22
	brne L17
X6:
	.dbline 55
;       rmwReg &= ~RST_EQ1_CD_SR;
	andi R20,251
	xjmp L18
L17:
	.dbline 56
;    else if (input == RX2)
	cpi R22,1
	brne L19
X7:
	.dbline 57
;       rmwReg &= ~RST_EQ2_CD_SR;
	andi R20,247
L19:
L18:
	.dbline 59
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
	.dbline 63
; }
; 
; void assertSetEqCdSr(void)
; {
	.dbline 64
;    uint8 rmwReg = xRead(X_REG_CABLE_CTRL);
	ldi R16,10
	xcall _xRead
	mov R20,R16
	.dbline 66
; 
;    rmwReg |= SET_EQ_CD_SR;
	ori R20,16
	.dbline 68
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
	.dbline 72
; }
; 
; void clearSetEqCdSr(void)
; {
	.dbline 73
;    uint8 rmwReg = xRead(X_REG_CABLE_CTRL);
	ldi R16,10
	xcall _xRead
	mov R20,R16
	.dbline 75
; 
;    rmwReg &= ~SET_EQ_CD_SR;
	andi R20,239
	.dbline 77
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
