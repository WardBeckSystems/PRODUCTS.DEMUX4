	.module si5335.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\si5335.c
	.dbfunc e si5335Reset _si5335Reset fV
;         rmwReg -> R20
	.even
_si5335Reset::
	st -y,R20
	.dbline -1
	.dbline 7
; #include "si5335.h"
; 
; /**
;  * Reset Si5335
;  */
; void si5335Reset(void)
; {
	.dbline 8
;    uint8 rmwReg = xRead(X_REG_SI5335_CTRL);
	ldi R16,8
	xcall _xRead
	mov R20,R16
	.dbline 11
; 
;    //make sure reset is not asserted
;    rmwReg &= ~SI5335_RESET;		 
	andi R20,254
	.dbline 12
;    xWrite(X_REG_SI5335_CTRL, rmwReg);
	mov R18,R20
	ldi R16,8
	xcall _xWrite
	.dbline 14
; 
;    wait(1000);
	ldi R16,1000
	ldi R17,3
	xcall _wait
	.dbline 17
; 
;    //assert reset
;    rmwReg |= SI5335_RESET;		 
	ori R20,1
	.dbline 18
;    xWrite(X_REG_SI5335_CTRL, rmwReg);
	mov R18,R20
	ldi R16,8
	xcall _xWrite
	.dbline 20
; 
;    wait(1000);
	ldi R16,1000
	ldi R17,3
	xcall _wait
	.dbline 23
;    
;    //take it out of reset
;    rmwReg &= ~SI5335_RESET;		 
	andi R20,254
	.dbline 24
;    xWrite(X_REG_SI5335_CTRL, rmwReg);
	mov R18,R20
	ldi R16,8
	xcall _xWrite
	.dbline -2
L1:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r rmwReg 20 c
	.dbend
	.dbfunc e si5335SetFsPlan _si5335SetFsPlan fV
;         rmwReg -> R20
;             fs -> R10
	.even
_si5335SetFsPlan::
	st -y,R10
	st -y,R20
	mov R10,R16
	.dbline -1
	.dbline 33
; }
; 
; /**
;  * Set the Frequency Plan for Si5335
;  * fs = 0 : CLK3 = RX_REF_CLK_1 = 148.5MHz
;  * fs = 1 : CLK3 = RX_REF_CLK_1 = 148.35MHz
;  */
; void si5335SetFsPlan(uint8 fs)
; {
	.dbline 34
;    uint8 rmwReg = xRead(X_REG_SI5335_CTRL);
	ldi R16,8
	xcall _xRead
	mov R20,R16
	.dbline 36
; 
;    if (fs)
	tst R10
	breq L3
X0:
	.dbline 37
;    	  rmwReg |= SI5335_FS1;
	ori R20,16
	xjmp L4
L3:
	.dbline 39
;    else
;    	  rmwReg &= ~SI5335_FS1;
	andi R20,239
L4:
	.dbline 41
;    	  		 
;    xWrite(X_REG_SI5335_CTRL, rmwReg);
	mov R18,R20
	ldi R16,8
	xcall _xWrite
	.dbline -2
L2:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r rmwReg 20 c
	.dbsym r fs 10 c
	.dbend
	.dbfunc e si5335SetAudioClock _si5335SetAudioClock fV
;         rmwReg -> R20
;             en -> R10
	.even
_si5335SetAudioClock::
	st -y,R10
	st -y,R20
	mov R10,R16
	.dbline -1
	.dbline 50
; }
; 
; /**
;  * Enable or Disable CLK0 = 135MHz
;  * en = 1 : 135MHz is on
;  * en = 0 : 135MHz is off
;  */
; void si5335SetAudioClock(uint8 en)
; {
	.dbline 51
;    uint8 rmwReg = xRead(X_REG_SI5335_CTRL);
	ldi R16,8
	xcall _xRead
	mov R20,R16
	.dbline 53
; 
;    if (en)
	tst R10
	breq L6
X1:
	.dbline 54
;    	  rmwReg &= ~SI5335_OEB0;
	andi R20,253
	xjmp L7
L6:
	.dbline 56
;    else
;    	  rmwReg |= SI5335_OEB0;
	ori R20,2
L7:
	.dbline 58
;    	  		 
;    xWrite(X_REG_SI5335_CTRL, rmwReg);
	mov R18,R20
	ldi R16,8
	xcall _xWrite
	.dbline -2
L5:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r rmwReg 20 c
	.dbsym r en 10 c
	.dbend
	.dbfunc e si5335SetRxRefClk2 _si5335SetRxRefClk2 fV
;         rmwReg -> R20
;             en -> R10
	.even
_si5335SetRxRefClk2::
	st -y,R10
	st -y,R20
	mov R10,R16
	.dbline -1
	.dbline 67
; }
; 
; /**
;  * Enable or Disable CLK2 = RX_REF_CLK_2 = 148.5MHz
;  * en = 1 : RX_REF_CLK_2 is on
;  * en = 0 : RX_REF_CLK_2 off
;  */
; void si5335SetRxRefClk2(uint8 en)
; {
	.dbline 68
;    uint8 rmwReg = xRead(X_REG_SI5335_CTRL);
	ldi R16,8
	xcall _xRead
	mov R20,R16
	.dbline 70
; 
;    if (en)
	tst R10
	breq L9
X2:
	.dbline 71
;    	  rmwReg &= ~SI5335_OEB2;
	andi R20,251
	xjmp L10
L9:
	.dbline 73
;    else
;    	  rmwReg |= SI5335_OEB2;
	ori R20,4
L10:
	.dbline 75
;    	  		 
;    xWrite(X_REG_SI5335_CTRL, rmwReg);
	mov R18,R20
	ldi R16,8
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
	.dbfunc e si5335SetRxRefClk1 _si5335SetRxRefClk1 fV
;         rmwReg -> R20
;             en -> R10
	.even
_si5335SetRxRefClk1::
	st -y,R10
	st -y,R20
	mov R10,R16
	.dbline -1
	.dbline 84
; }
; 
; /**
;  * Enable or Disable CLK3 = RX_REF_CLK_1 = 148.5MHz or 148.35
;  * en = 1 : RX_REF_CLK_1 is on
;  * en = 0 : RX_REF_CLK_1 off
;  */
; void si5335SetRxRefClk1(uint8 en)
; {
	.dbline 85
;    uint8 rmwReg = xRead(X_REG_SI5335_CTRL);
	ldi R16,8
	xcall _xRead
	mov R20,R16
	.dbline 87
; 
;    if (en)
	tst R10
	breq L12
X3:
	.dbline 88
;    	  rmwReg &= ~SI5335_OEB3;
	andi R20,247
	xjmp L13
L12:
	.dbline 90
;    else
;    	  rmwReg |= SI5335_OEB3;
	ori R20,8
L13:
	.dbline 92
;    	  		 
;    xWrite(X_REG_SI5335_CTRL, rmwReg);
	mov R18,R20
	ldi R16,8
	xcall _xWrite
	.dbline -2
L11:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r rmwReg 20 c
	.dbsym r en 10 c
	.dbend
	.dbfunc e initSi5335 _initSi5335 fV
	.even
_initSi5335::
	.dbline -1
	.dbline 99
; }
; 
; /**
;  * Initialize Si5335
;  */
; void initSi5335(void)
; {
	.dbline 100
;    si5335SetFsPlan(0);
	clr R16
	xcall _si5335SetFsPlan
	.dbline 101
;    si5335SetAudioClock(DISABLE);
	clr R16
	xcall _si5335SetAudioClock
	.dbline 103
; //   si5335SetAudioClock(ENABLE);
;    si5335SetRxRefClk2(ENABLE);
	ldi R16,1
	xcall _si5335SetRxRefClk2
	.dbline 104
;    si5335SetRxRefClk1(ENABLE);
	ldi R16,1
	xcall _si5335SetRxRefClk1
	.dbline 105
;    si5335Reset();
	xcall _si5335Reset
	.dbline -2
L14:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setupSi5335 _setupSi5335 fV
;          input -> R10
	.even
_setupSi5335::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 112
; }
; 
; /**
;  * Setup Si5335
;  */
; void setupSi5335(uint8 input)
; {
	.dbline 113
;    si5335SetFsPlan(0);
	clr R16
	xcall _si5335SetFsPlan
	.dbline 114
;    si5335SetAudioClock(DISABLE);
	clr R16
	xcall _si5335SetAudioClock
	.dbline 116
; 
;    if (input == RX1)
	tst R10
	brne L16
X4:
	.dbline 117
;    {
	.dbline 118
;       si5335SetRxRefClk2(DISABLE);
	clr R16
	xcall _si5335SetRxRefClk2
	.dbline 119
;       si5335SetRxRefClk1(ENABLE);
	ldi R16,1
	xcall _si5335SetRxRefClk1
	.dbline 120
;    }
	xjmp L17
L16:
	.dbline 122
;    else
;    {
	.dbline 123
;       si5335SetRxRefClk1(DISABLE);
	clr R16
	xcall _si5335SetRxRefClk1
	.dbline 124
;       si5335SetRxRefClk2(ENABLE);
	ldi R16,1
	xcall _si5335SetRxRefClk2
	.dbline 125
;    }
L17:
	.dbline 127
;    
;    si5335Reset();
	xcall _si5335Reset
	.dbline -2
L15:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r input 10 c
	.dbend
; }
; 
