	.module exaudio.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\V010000\exaudio.c
	.dbfunc e setGrpOneOutput _setGrpOneOutput fV
;         rmwReg -> R20
	.even
_setGrpOneOutput::
	st -y,R10
	st -y,R20
	.dbline -1
	.dbline 7
; #include "exaudio.h"
; 
; /**
;  * set group 1 (ex AES1 and ex AES2) as output
;  */
; void setGrpOneOutput(void)
; {
	.dbline 10
;    uint8 rmwReg;
;    
;    rmwReg = xRead(X_REG_EX_AUD_CTRL_A);
	ldi R16,10
	xcall _xRead
	mov R20,R16
	.dbline 11
;    rmwReg &= ~(Q2_ON);
	andi R20,254
	.dbline 12
;    xWrite(X_REG_EX_AUD_CTRL_A, rmwReg);
	mov R18,R20
	ldi R16,10
	xcall _xWrite
	.dbline 14
;    
;    rmwReg = xRead(X_REG_EX_AUD_CTRL_B);
	ldi R16,11
	xcall _xRead
	mov R20,R16
	.dbline 15
;    rmwReg &= ~(GRP_1_IN_EN);
	andi R20,254
	.dbline 16
;    xWrite(X_REG_EX_AUD_CTRL_B, rmwReg);
	mov R18,R20
	ldi R16,11
	xcall _xWrite
	.dbline 18
;    
;    rmwReg = xRead(X_REG_EX_AUD_CTRL_B);
	ldi R16,11
	xcall _xRead
	mov R10,R16
	mov R20,R10
	.dbline 19
;    rmwReg |= (GRP_1_OUT_EN);
	ori R20,16
	.dbline 20
;    xWrite(X_REG_EX_AUD_CTRL_B, rmwReg);
	mov R18,R20
	ldi R16,11
	xcall _xWrite
	.dbline -2
L1:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r rmwReg 20 c
	.dbend
	.dbfunc e setGrpOneInput _setGrpOneInput fV
;         rmwReg -> R20
	.even
_setGrpOneInput::
	st -y,R10
	st -y,R20
	.dbline -1
	.dbline 27
; }
; 
; /**
;  * set group 1 (ex AES1 and ex AES2) as input
;  */
; void setGrpOneInput(void)
; {
	.dbline 30
;    uint8 rmwReg;
;    
;    rmwReg = xRead(X_REG_EX_AUD_CTRL_B);
	ldi R16,11
	xcall _xRead
	mov R20,R16
	.dbline 31
;    rmwReg &= ~(GRP_1_OUT_EN);
	andi R20,239
	.dbline 32
;    xWrite(X_REG_EX_AUD_CTRL_B, rmwReg);
	mov R18,R20
	ldi R16,11
	xcall _xWrite
	.dbline 34
;    
;    rmwReg = xRead(X_REG_EX_AUD_CTRL_B);
	ldi R16,11
	xcall _xRead
	mov R20,R16
	.dbline 35
;    rmwReg |= (GRP_1_IN_EN);
	ori R20,1
	.dbline 36
;    xWrite(X_REG_EX_AUD_CTRL_B, rmwReg);
	mov R18,R20
	ldi R16,11
	xcall _xWrite
	.dbline 38
;    
;    rmwReg = xRead(X_REG_EX_AUD_CTRL_A);
	ldi R16,10
	xcall _xRead
	mov R10,R16
	mov R20,R10
	.dbline 39
;    rmwReg |= (Q2_ON);
	ori R20,1
	.dbline 40
;    xWrite(X_REG_EX_AUD_CTRL_A, rmwReg);
	mov R18,R20
	ldi R16,10
	xcall _xWrite
	.dbline -2
L2:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r rmwReg 20 c
	.dbend
	.dbfunc e setGrpTwoOutput _setGrpTwoOutput fV
;         rmwReg -> R20
	.even
_setGrpTwoOutput::
	st -y,R10
	st -y,R20
	.dbline -1
	.dbline 47
; }
; 
; /**
;  * set group 2 (ex AES1 and ex AES2) as output
;  */
; void setGrpTwoOutput(void)
; {
	.dbline 50
;    uint8 rmwReg;
;    
;    rmwReg = xRead(X_REG_EX_AUD_CTRL_A);
	ldi R16,10
	xcall _xRead
	mov R20,R16
	.dbline 51
;    rmwReg &= ~(Q4_ON);
	andi R20,251
	.dbline 52
;    xWrite(X_REG_EX_AUD_CTRL_A, rmwReg);
	mov R18,R20
	ldi R16,10
	xcall _xWrite
	.dbline 54
;    
;    rmwReg = xRead(X_REG_EX_AUD_CTRL_B);
	ldi R16,11
	xcall _xRead
	mov R20,R16
	.dbline 55
;    rmwReg &= ~(GRP_2_IN_EN);
	andi R20,253
	.dbline 56
;    xWrite(X_REG_EX_AUD_CTRL_B, rmwReg);
	mov R18,R20
	ldi R16,11
	xcall _xWrite
	.dbline 58
;    
;    rmwReg = xRead(X_REG_EX_AUD_CTRL_B);
	ldi R16,11
	xcall _xRead
	mov R10,R16
	mov R20,R10
	.dbline 59
;    rmwReg |= (GRP_2_OUT_EN);
	ori R20,32
	.dbline 60
;    xWrite(X_REG_EX_AUD_CTRL_B, rmwReg);
	mov R18,R20
	ldi R16,11
	xcall _xWrite
	.dbline -2
L3:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r rmwReg 20 c
	.dbend
	.dbfunc e setGrpTwoInput _setGrpTwoInput fV
;         rmwReg -> R20
	.even
_setGrpTwoInput::
	st -y,R10
	st -y,R20
	.dbline -1
	.dbline 67
; }
; 
; /**
;  * set group 2 (ex AES1 and ex AES2) as input
;  */
; void setGrpTwoInput(void)
; {
	.dbline 70
;    uint8 rmwReg;
;    
;    rmwReg = xRead(X_REG_EX_AUD_CTRL_B);
	ldi R16,11
	xcall _xRead
	mov R20,R16
	.dbline 71
;    rmwReg &= ~(GRP_2_OUT_EN);
	andi R20,223
	.dbline 72
;    xWrite(X_REG_EX_AUD_CTRL_B, rmwReg);
	mov R18,R20
	ldi R16,11
	xcall _xWrite
	.dbline 74
;    
;    rmwReg = xRead(X_REG_EX_AUD_CTRL_B);
	ldi R16,11
	xcall _xRead
	mov R20,R16
	.dbline 75
;    rmwReg |= (GRP_2_IN_EN);
	ori R20,2
	.dbline 76
;    xWrite(X_REG_EX_AUD_CTRL_B, rmwReg);
	mov R18,R20
	ldi R16,11
	xcall _xWrite
	.dbline 78
;    
;    rmwReg = xRead(X_REG_EX_AUD_CTRL_A);
	ldi R16,10
	xcall _xRead
	mov R10,R16
	mov R20,R10
	.dbline 79
;    rmwReg |= (Q4_ON);
	ori R20,4
	.dbline 80
;    xWrite(X_REG_EX_AUD_CTRL_A, rmwReg);
	mov R18,R20
	ldi R16,10
	xcall _xWrite
	.dbline -2
L4:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r rmwReg 20 c
	.dbend
; }
; 
; 
