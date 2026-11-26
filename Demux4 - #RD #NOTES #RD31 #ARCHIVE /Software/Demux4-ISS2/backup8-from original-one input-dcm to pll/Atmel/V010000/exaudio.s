	.module exaudio.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\exaudio.c
	.dbfunc s setGrpOneOutput _setGrpOneOutput fV
;         rmwReg -> R20
	.even
_setGrpOneOutput:
	st -y,R10
	st -y,R20
	.dbline -1
	.dbline 7
; #include "exaudio.h"
; 
; /**
;  * set group 1 (ex AES1 and ex AES2) as output
;  */
; static void setGrpOneOutput(void)
; {
	.dbline 10
;    uint8 rmwReg;
;    
;    rmwReg = xRead(X_REG_EX_AUD_CTRL_A);
	ldi R16,11
	xcall _xRead
	mov R20,R16
	.dbline 11
;    rmwReg &= ~(Q2_ON);
	andi R20,254
	.dbline 12
;    xWrite(X_REG_EX_AUD_CTRL_A, rmwReg);
	mov R18,R20
	ldi R16,11
	xcall _xWrite
	.dbline 14
;    
;    rmwReg = xRead(X_REG_EX_AUD_CTRL_B);
	ldi R16,12
	xcall _xRead
	mov R20,R16
	.dbline 15
;    rmwReg &= ~(GRP_1_IN_EN);
	andi R20,254
	.dbline 16
;    xWrite(X_REG_EX_AUD_CTRL_B, rmwReg);
	mov R18,R20
	ldi R16,12
	xcall _xWrite
	.dbline 18
;    
;    rmwReg = xRead(X_REG_EX_AUD_CTRL_B);
	ldi R16,12
	xcall _xRead
	mov R10,R16
	mov R20,R10
	.dbline 19
;    rmwReg |= (GRP_1_OUT_EN);
	ori R20,16
	.dbline 20
;    xWrite(X_REG_EX_AUD_CTRL_B, rmwReg);
	mov R18,R20
	ldi R16,12
	xcall _xWrite
	.dbline -2
L1:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r rmwReg 20 c
	.dbend
	.dbfunc s setGrpOneInput _setGrpOneInput fV
;         rmwReg -> R20
	.even
_setGrpOneInput:
	st -y,R10
	st -y,R20
	.dbline -1
	.dbline 27
; }
; 
; /**
;  * set group 1 (ex AES1 and ex AES2) as input
;  */
; static void setGrpOneInput(void)
; {
	.dbline 30
;    uint8 rmwReg;
;    
;    rmwReg = xRead(X_REG_EX_AUD_CTRL_B);
	ldi R16,12
	xcall _xRead
	mov R20,R16
	.dbline 31
;    rmwReg &= ~(GRP_1_OUT_EN);
	andi R20,239
	.dbline 32
;    xWrite(X_REG_EX_AUD_CTRL_B, rmwReg);
	mov R18,R20
	ldi R16,12
	xcall _xWrite
	.dbline 34
;    
;    rmwReg = xRead(X_REG_EX_AUD_CTRL_B);
	ldi R16,12
	xcall _xRead
	mov R20,R16
	.dbline 35
;    rmwReg |= (GRP_1_IN_EN);
	ori R20,1
	.dbline 36
;    xWrite(X_REG_EX_AUD_CTRL_B, rmwReg);
	mov R18,R20
	ldi R16,12
	xcall _xWrite
	.dbline 38
;    
;    rmwReg = xRead(X_REG_EX_AUD_CTRL_A);
	ldi R16,11
	xcall _xRead
	mov R10,R16
	mov R20,R10
	.dbline 39
;    rmwReg |= (Q2_ON);
	ori R20,1
	.dbline 40
;    xWrite(X_REG_EX_AUD_CTRL_A, rmwReg);
	mov R18,R20
	ldi R16,11
	xcall _xWrite
	.dbline -2
L2:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r rmwReg 20 c
	.dbend
	.dbfunc s setGrpTwoOutput _setGrpTwoOutput fV
;         rmwReg -> R20
	.even
_setGrpTwoOutput:
	st -y,R10
	st -y,R20
	.dbline -1
	.dbline 47
; }
; 
; /**
;  * set group 2 (ex AES3 and ex AES4) as output
;  */
; static void setGrpTwoOutput(void)
; {
	.dbline 50
;    uint8 rmwReg;
;    
;    rmwReg = xRead(X_REG_EX_AUD_CTRL_A);
	ldi R16,11
	xcall _xRead
	mov R20,R16
	.dbline 51
;    rmwReg &= ~(Q4_ON);
	andi R20,251
	.dbline 52
;    xWrite(X_REG_EX_AUD_CTRL_A, rmwReg);
	mov R18,R20
	ldi R16,11
	xcall _xWrite
	.dbline 54
;    
;    rmwReg = xRead(X_REG_EX_AUD_CTRL_B);
	ldi R16,12
	xcall _xRead
	mov R20,R16
	.dbline 55
;    rmwReg &= ~(GRP_2_IN_EN);
	andi R20,253
	.dbline 56
;    xWrite(X_REG_EX_AUD_CTRL_B, rmwReg);
	mov R18,R20
	ldi R16,12
	xcall _xWrite
	.dbline 58
;    
;    rmwReg = xRead(X_REG_EX_AUD_CTRL_B);
	ldi R16,12
	xcall _xRead
	mov R10,R16
	mov R20,R10
	.dbline 59
;    rmwReg |= (GRP_2_OUT_EN);
	ori R20,32
	.dbline 60
;    xWrite(X_REG_EX_AUD_CTRL_B, rmwReg);
	mov R18,R20
	ldi R16,12
	xcall _xWrite
	.dbline -2
L3:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r rmwReg 20 c
	.dbend
	.dbfunc s setGrpTwoInput _setGrpTwoInput fV
;         rmwReg -> R20
	.even
_setGrpTwoInput:
	st -y,R10
	st -y,R20
	.dbline -1
	.dbline 67
; }
; 
; /**
;  * set group 2 (ex AES3 and ex AES4) as input
;  */
; static void setGrpTwoInput(void)
; {
	.dbline 70
;    uint8 rmwReg;
;    
;    rmwReg = xRead(X_REG_EX_AUD_CTRL_B);
	ldi R16,12
	xcall _xRead
	mov R20,R16
	.dbline 71
;    rmwReg &= ~(GRP_2_OUT_EN);
	andi R20,223
	.dbline 72
;    xWrite(X_REG_EX_AUD_CTRL_B, rmwReg);
	mov R18,R20
	ldi R16,12
	xcall _xWrite
	.dbline 74
;    
;    rmwReg = xRead(X_REG_EX_AUD_CTRL_B);
	ldi R16,12
	xcall _xRead
	mov R20,R16
	.dbline 75
;    rmwReg |= (GRP_2_IN_EN);
	ori R20,2
	.dbline 76
;    xWrite(X_REG_EX_AUD_CTRL_B, rmwReg);
	mov R18,R20
	ldi R16,12
	xcall _xWrite
	.dbline 78
;    
;    rmwReg = xRead(X_REG_EX_AUD_CTRL_A);
	ldi R16,11
	xcall _xRead
	mov R10,R16
	mov R20,R10
	.dbline 79
;    rmwReg |= (Q4_ON);
	ori R20,4
	.dbline 80
;    xWrite(X_REG_EX_AUD_CTRL_A, rmwReg);
	mov R18,R20
	ldi R16,11
	xcall _xWrite
	.dbline -2
L4:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r rmwReg 20 c
	.dbend
	.dbfunc e setAudGrpInOut _setAudGrpInOut fV
;             io -> R10
;             gr -> R12
	.even
_setAudGrpInOut::
	st -y,R10
	st -y,R12
	mov R10,R18
	mov R12,R16
	.dbline -1
	.dbline 87
; }
; 
; /**
;  * Set External Audio Group 1 or 2 as In or Out
;  */
; void setAudGrpInOut(uint8 gr, uint8 io)
; {
	.dbline 88
;    if (gr)
	tst R12
	breq L6
X0:
	.dbline 89
;    {
	.dbline 90
;       if (io)
	tst R10
	breq L8
X1:
	.dbline 91
; 	  {
	.dbline 92
; 	     setGrpTwoOutput();
	xcall _setGrpTwoOutput
	.dbline 93
; 	  }
	xjmp L7
L8:
	.dbline 95
; 	  else
; 	  {
	.dbline 96
; 	     setGrpTwoInput();
	xcall _setGrpTwoInput
	.dbline 97
; 	  }
	.dbline 98
;    }
	xjmp L7
L6:
	.dbline 100
;    else
;    {
	.dbline 101
;       if (io)
	tst R10
	breq L10
X2:
	.dbline 102
; 	  {
	.dbline 103
; 	     setGrpOneOutput();
	xcall _setGrpOneOutput
	.dbline 104
; 	  }
	xjmp L11
L10:
	.dbline 106
; 	  else
; 	  {
	.dbline 107
; 	     setGrpOneInput();
	xcall _setGrpOneInput
	.dbline 108
; 	  }
L11:
	.dbline 109
;    }
L7:
	.dbline -2
L5:
	.dbline 0 ; func end
	ld R12,y+
	ld R10,y+
	ret
	.dbsym r io 10 c
	.dbsym r gr 12 c
	.dbend
	.dbfunc e initExAes _initExAes fV
	.even
_initExAes::
	.dbline -1
	.dbline 116
; }
; 
; /**
;  * Initialize EX AES1 and EX AES3 as output
;  */
; void initExAes(void)
; {
	.dbline 117
;   setAudGrpInOut(EX_AUD_GRP1, AES_OUTPUT);
	ldi R18,1
	clr R16
	xcall _setAudGrpInOut
	.dbline 118
;   setAudGrpInOut(EX_AUD_GRP2, AES_OUTPUT);
	ldi R18,1
	ldi R16,1
	xcall _setAudGrpInOut
	.dbline -2
L12:
	.dbline 0 ; func end
	ret
	.dbend
; }
