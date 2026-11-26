	.module serdes.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\V010000\serdes.c
	.dbfunc e getRxModeLocked _getRxModeLocked fc
;            reg -> R20
;          input -> R10
	.even
_getRxModeLocked::
	st -y,R10
	st -y,R20
	mov R10,R16
	.dbline -1
	.dbline 9
; #include "serdes.h"
; 
; /**
;  * Check if RX 1 or 2 is locked
;  * input = 0 , RX1
;  * input = 1 , RX2
;  */
; uint8 getRxModeLocked(uint8 input)
; {
	.dbline 12
;    uint8 reg;
;    
;    if (input)
	tst R10
	breq L2
X0:
	.dbline 13
;    {
	.dbline 14
;       reg = xRead(X_REG_RX2_STAT1);
	ldi R16,18
	xcall _xRead
	mov R20,R16
	.dbline 15
; 	  reg &= RX2_MODE_LOCKED;
	andi R20,1
	.dbline 16
;    }
	xjmp L3
L2:
	.dbline 18
;    else
;    {
	.dbline 19
;       reg = xRead(X_REG_RX1_STAT1);
	ldi R16,12
	xcall _xRead
	mov R20,R16
	.dbline 20
; 	  reg &= RX1_MODE_LOCKED;
	andi R20,1
	.dbline 21
;    }
L3:
	.dbline 23
;    
;    if (reg)
	tst R20
	breq L4
X1:
	.dbline 24
;       return LOCKED;
	ldi R16,1
	xjmp L1
L4:
	.dbline 26
;    else
;       return UNLOCKED;
	clr R16
	.dbline -2
L1:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r reg 20 c
	.dbsym r input 10 c
	.dbend
	.dbfunc e getRxSdModeLocked _getRxSdModeLocked fc
;            reg -> R20
;          input -> R10
	.even
_getRxSdModeLocked::
	st -y,R10
	st -y,R20
	mov R10,R16
	.dbline -1
	.dbline 35
; }
; 
; /**
;  * Check if RX 1 or 2 is locked as SD
;  * input = 0 , RX1
;  * input = 1 , RX2
;  */
; uint8 getRxSdModeLocked(uint8 input)
; {
	.dbline 38
;    uint8 reg;
;    
;    if (input)
	tst R10
	breq L7
X2:
	.dbline 39
;    {
	.dbline 40
;       reg = xRead(X_REG_RX2_STAT1);
	ldi R16,18
	xcall _xRead
	mov R20,R16
	.dbline 41
; 	  reg &= RX2_MODE_SD;
	andi R20,2
	.dbline 42
;    }
	xjmp L8
L7:
	.dbline 44
;    else
;    {
	.dbline 45
;       reg = xRead(X_REG_RX1_STAT1);
	ldi R16,12
	xcall _xRead
	mov R20,R16
	.dbline 46
; 	  reg &= RX1_MODE_SD;
	andi R20,2
	.dbline 47
;    }
L8:
	.dbline 49
;    
;    if (reg)
	tst R20
	breq L9
X3:
	.dbline 50
;       return LOCKED;
	ldi R16,1
	xjmp L6
L9:
	.dbline 52
;    else
;       return UNLOCKED;
	clr R16
	.dbline -2
L6:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r reg 20 c
	.dbsym r input 10 c
	.dbend
	.dbfunc e getRxHdModeLocked _getRxHdModeLocked fc
;            reg -> R20
;          input -> R10
	.even
_getRxHdModeLocked::
	st -y,R10
	st -y,R20
	mov R10,R16
	.dbline -1
	.dbline 61
; }
; 
; /**
;  * Check if RX 1 or 2 is locked as HD
;  * input = 0 , RX1
;  * input = 1 , RX2
;  */
; uint8 getRxHdModeLocked(uint8 input)
; {
	.dbline 64
;    uint8 reg;
;    
;    if (input)
	tst R10
	breq L12
X4:
	.dbline 65
;    {
	.dbline 66
;       reg = xRead(X_REG_RX2_STAT1);
	ldi R16,18
	xcall _xRead
	mov R20,R16
	.dbline 67
; 	  reg &= RX2_MODE_HD;
	andi R20,4
	.dbline 68
;    }
	xjmp L13
L12:
	.dbline 70
;    else
;    {
	.dbline 71
;       reg = xRead(X_REG_RX1_STAT1);
	ldi R16,12
	xcall _xRead
	mov R20,R16
	.dbline 72
; 	  reg &= RX1_MODE_HD;
	andi R20,4
	.dbline 73
;    }
L13:
	.dbline 75
;    
;    if (reg)
	tst R20
	breq L14
X5:
	.dbline 76
;       return LOCKED;
	ldi R16,1
	xjmp L11
L14:
	.dbline 78
;    else
;       return UNLOCKED;
	clr R16
	.dbline -2
L11:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r reg 20 c
	.dbsym r input 10 c
	.dbend
	.dbfunc e getRx3gModeLocked _getRx3gModeLocked fc
;            reg -> R20
;          input -> R10
	.even
_getRx3gModeLocked::
	st -y,R10
	st -y,R20
	mov R10,R16
	.dbline -1
	.dbline 87
; }
; 
; /**
;  * Check if RX 1 or 2 is locked as 3G
;  * input = 0 , RX1
;  * input = 1 , RX2
;  */
; uint8 getRx3gModeLocked(uint8 input)
; {
	.dbline 90
;    uint8 reg;
;    
;    if (input)
	tst R10
	breq L17
X6:
	.dbline 91
;    {
	.dbline 92
;       reg = xRead(X_REG_RX2_STAT1);
	ldi R16,18
	xcall _xRead
	mov R20,R16
	.dbline 93
; 	  reg &= RX2_MODE_3G;
	andi R20,8
	.dbline 94
;    }
	xjmp L18
L17:
	.dbline 96
;    else
;    {
	.dbline 97
;       reg = xRead(X_REG_RX1_STAT1);
	ldi R16,12
	xcall _xRead
	mov R20,R16
	.dbline 98
; 	  reg &= RX1_MODE_3G;
	andi R20,8
	.dbline 99
;    }
L18:
	.dbline 101
;    
;    if (reg)
	tst R20
	breq L19
X7:
	.dbline 102
;       return LOCKED;
	ldi R16,1
	xjmp L16
L19:
	.dbline 104
;    else
;       return UNLOCKED;
	clr R16
	.dbline -2
L16:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r reg 20 c
	.dbsym r input 10 c
	.dbend
	.dbfunc e getRxM _getRxM fc
;            reg -> R20
;          input -> R10
	.even
_getRxM::
	st -y,R10
	st -y,R20
	mov R10,R16
	.dbline -1
	.dbline 113
; }
; 
; /**
;  * Check if RX 1 or 2 is Non integer (1/1.001)
;  * input = 0 , RX1
;  * input = 1 , RX2
;  */
; uint8 getRxM(uint8 input)
; {
	.dbline 116
;    uint8 reg;
;    
;    if (input)
	tst R10
	breq L22
X8:
	.dbline 117
;    {
	.dbline 118
;       reg = xRead(X_REG_RX2_STAT1);
	ldi R16,18
	xcall _xRead
	mov R20,R16
	.dbline 119
; 	  reg &= RX2_BIT_RATE;
	andi R20,16
	.dbline 120
;    }
	xjmp L23
L22:
	.dbline 122
;    else
;    {
	.dbline 123
;       reg = xRead(X_REG_RX1_STAT1);
	ldi R16,12
	xcall _xRead
	mov R20,R16
	.dbline 124
; 	  reg &= RX1_BIT_RATE;
	andi R20,16
	.dbline 125
;    }
L23:
	.dbline 127
;    
;    if (reg)
	tst R20
	breq L24
X9:
	.dbline 128
;       return NON_INT_FORMAT;
	ldi R16,1
	xjmp L21
L24:
	.dbline 130
;    else
;       return INT_FORMAT;
	clr R16
	.dbline -2
L21:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r reg 20 c
	.dbsym r input 10 c
	.dbend
	.dbfunc e getRx3gbLock _getRx3gbLock fc
;            reg -> R20
;          input -> R10
	.even
_getRx3gbLock::
	st -y,R10
	st -y,R20
	mov R10,R16
	.dbline -1
	.dbline 139
; }
; 
; /**
;  * Check if RX 1 or 2 is Locked to 3G Level B
;  * input = 0 , RX1
;  * input = 1 , RX2
;  */
; uint8 getRx3gbLock(uint8 input)
; {
	.dbline 142
;    uint8 reg;
;    
;    if (input)
	tst R10
	breq L27
X10:
	.dbline 143
;    {
	.dbline 144
;       reg = xRead(X_REG_RX2_STAT1);
	ldi R16,18
	xcall _xRead
	mov R20,R16
	.dbline 145
; 	  reg &= RX2_LEVEL_B_3G;
	andi R20,32
	.dbline 146
;    }
	xjmp L28
L27:
	.dbline 148
;    else
;    {
	.dbline 149
;       reg = xRead(X_REG_RX1_STAT1);
	ldi R16,12
	xcall _xRead
	mov R20,R16
	.dbline 150
; 	  reg &= RX1_LEVEL_B_3G;
	andi R20,32
	.dbline 151
;    }
L28:
	.dbline 153
;    
;    if (reg)
	tst R20
	breq L29
X11:
	.dbline 154
;       return LOCKED_3GB;
	ldi R16,1
	xjmp L26
L29:
	.dbline 156
;    else
;       return LOCKED_3GA;
	clr R16
	.dbline -2
L26:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r reg 20 c
	.dbsym r input 10 c
	.dbend
	.dbfunc e getRxScan _getRxScan fc
;            reg -> R20
;          input -> R10
	.even
_getRxScan::
	st -y,R10
	st -y,R20
	mov R10,R16
	.dbline -1
	.dbline 165
; }
; 
; /**
;  * Check if RX 1 or 2 is Interlaced or Progressive
;  * input = 0 , RX1
;  * input = 1 , RX2
;  */
; uint8 getRxScan(uint8 input)
; {
	.dbline 168
;    uint8 reg;
;    
;    if (input)
	tst R10
	breq L32
X12:
	.dbline 169
;    {
	.dbline 170
;       reg = xRead(X_REG_RX2_STAT1);
	ldi R16,18
	xcall _xRead
	mov R20,R16
	.dbline 171
; 	  reg &= RX2_T_SCAN;
	andi R20,64
	.dbline 172
;    }
	xjmp L33
L32:
	.dbline 174
;    else
;    {
	.dbline 175
;       reg = xRead(X_REG_RX1_STAT1);
	ldi R16,12
	xcall _xRead
	mov R20,R16
	.dbline 176
; 	  reg &= RX1_T_SCAN;
	andi R20,64
	.dbline 177
;    }
L33:
	.dbline 179
;    
;    if (reg)
	tst R20
	breq L34
X13:
	.dbline 180
;       return INTERLACED;
	clr R16
	xjmp L31
L34:
	.dbline 182
;    else
;       return PROGRESSIVE;
	ldi R16,1
	.dbline -2
L31:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r reg 20 c
	.dbsym r input 10 c
	.dbend
	.dbfunc e isRxTLock _isRxTLock fc
;            reg -> R20
;          input -> R10
	.even
_isRxTLock::
	st -y,R10
	st -y,R20
	mov R10,R16
	.dbline -1
	.dbline 191
; }
; 
; /**
;  * Check if RX 1 or 2 format is detected
;  * input = 0 , RX1
;  * input = 1 , RX2
;  */
; uint8 isRxTLock(uint8 input)
; {
	.dbline 194
;    uint8 reg;
;    
;    if (input)
	tst R10
	breq L37
X14:
	.dbline 195
;    {
	.dbline 196
;       reg = xRead(X_REG_RX2_STAT1);
	ldi R16,18
	xcall _xRead
	mov R20,R16
	.dbline 197
; 	  reg &= RX2_T_LOCKED;
	andi R20,128
	.dbline 198
;    }
	xjmp L38
L37:
	.dbline 200
;    else
;    {
	.dbline 201
;       reg = xRead(X_REG_RX1_STAT1);
	ldi R16,12
	xcall _xRead
	mov R20,R16
	.dbline 202
; 	  reg &= RX1_T_LOCKED;
	andi R20,128
	.dbline 203
;    }
L38:
	.dbline 205
;    
;    if (reg)
	tst R20
	breq L39
X15:
	.dbline 206
;       return YES;
	ldi R16,1
	xjmp L36
L39:
	.dbline 208
;    else
;       return NO;
	clr R16
	.dbline -2
L36:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r reg 20 c
	.dbsym r input 10 c
	.dbend
; }
; 
; 
