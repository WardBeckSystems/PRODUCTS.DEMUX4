	.module cable.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\V010000\cable.c
	.dbfunc e getEqCD _getEqCD fc
;            reg -> R20
;         device -> R22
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
; uint8 getEqCD(uint8 device)
; {
	.dbline 8
;    uint8 reg = xRead(X_REG_CABLE_STAT);
	ldi R16,8
	xcall _xRead
	mov R20,R16
	.dbline 10
;    
;    if (device == 1)
	cpi R22,1
	brne L2
X0:
	.dbline 11
;       return (reg & EQ_1_CD);
	andi R16,1
	xjmp L1
L2:
	.dbline 12
;    else if (device == 2)
	cpi R22,2
	brne L4
X1:
	.dbline 13
;       return (reg & EQ_2_CD);
	mov R16,R20
	andi R16,2
	xjmp L1
L4:
	.dbline 14
;    else return 0;
	clr R16
	.dbline -2
L1:
	.dbline 0 ; func end
	ld R22,y+
	ld R20,y+
	ret
	.dbsym r reg 20 c
	.dbsym r device 22 c
	.dbend
	.dbfunc e setCdEqEn _setCdEqEn fV
;             en -> R10
	.even
_setCdEqEn::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 21
; }
; 
; /**
;  * Set EQ Enable of the cable driver
;  */
; void setCdEqEn(uint8 en)
; {
	.dbline 22
;    if (en)
	tst R10
	breq L7
X2:
	.dbline 23
;       xWrite(X_REG_CABLE_CTRL, CD_1_EQ_EN);
	ldi R18,1
	ldi R16,9
	xcall _xWrite
	xjmp L8
L7:
	.dbline 25
;    else
;       xWrite(X_REG_CABLE_CTRL, 0);
	clr R18
	ldi R16,9
	xcall _xWrite
L8:
	.dbline -2
L6:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r en 10 c
	.dbend
; }
