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
	.dbline 16
;    if (reg)
	tst R20
	breq L6
X2:
	.dbline 17
;       return UNLOCKED;
	clr R16
	xjmp L1
L6:
	.dbline 19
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
	.dbline 26
; }
; 
; /**
;  * Set EQ Enable of the cable driver
;  */
; void setCdEqEn(uint8 en)
; {
	.dbline 27
;    if (en)
	tst R10
	breq L9
X3:
	.dbline 28
;       xWrite(X_REG_CABLE_CTRL, CD_1_EQ_EN);
	ldi R18,1
	ldi R16,10
	xcall _xWrite
	xjmp L10
L9:
	.dbline 30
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
; }
