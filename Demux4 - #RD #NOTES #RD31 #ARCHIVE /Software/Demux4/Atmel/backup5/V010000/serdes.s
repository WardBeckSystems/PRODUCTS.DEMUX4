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
	ldi R16,19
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
	ldi R16,13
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
	ldi R16,19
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
	ldi R16,13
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
	ldi R16,19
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
	ldi R16,13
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
	ldi R16,19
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
	ldi R16,13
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
	ldi R16,19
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
	ldi R16,13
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
;       return M_1001;
	ldi R16,1
	xjmp L21
L24:
	.dbline 130
;    else
;       return M_1000;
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
	ldi R16,19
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
	ldi R16,13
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
;       return YES;
	ldi R16,1
	xjmp L26
L29:
	.dbline 156
;    else
;       return NO;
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
	ldi R16,19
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
	ldi R16,13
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
;       return PROGRESSIVE;
	ldi R16,1
	xjmp L31
L34:
	.dbline 182
;    else
;       return INTERLACED;
	clr R16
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
	ldi R16,19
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
	ldi R16,13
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
	.dbfunc e getRxTFormat _getRxTFormat fc
;            reg -> R20
;          input -> R10
	.even
_getRxTFormat::
	st -y,R10
	st -y,R20
	mov R10,R16
	.dbline -1
	.dbline 217
; }
; 
; /**
;  * get RX 1 or 2 format 
;  * input = 0 , RX1
;  * input = 1 , RX2
;  */
; uint8 getRxTFormat(uint8 input)
; {
	.dbline 220
;    uint8 reg;
;    
;    if (input)
	tst R10
	breq L42
X16:
	.dbline 221
;    {
	.dbline 222
;       reg = xRead(X_REG_RX2_STAT2);
	ldi R16,20
	xcall _xRead
	mov R20,R16
	.dbline 223
; 	  reg &= RX2_T_FAMILY;
	andi R20,15
	.dbline 224
;    }
	xjmp L43
L42:
	.dbline 226
;    else
;    {
	.dbline 227
;       reg = xRead(X_REG_RX1_STAT2);
	ldi R16,14
	xcall _xRead
	mov R20,R16
	.dbline 228
; 	  reg &= RX1_T_FAMILY;
	andi R20,15
	.dbline 229
;    }
L43:
	.dbline 231
;    
;    return reg;
	mov R16,R20
	.dbline -2
L41:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r reg 20 c
	.dbsym r input 10 c
	.dbend
	.dbfunc e getRxTRate _getRxTRate fc
;            reg -> R20
;          input -> R10
	.even
_getRxTRate::
	st -y,R10
	st -y,R20
	mov R10,R16
	.dbline -1
	.dbline 240
; }
; 
; /**
;  * get RX 1 or 2 rate 
;  * input = 0 , RX1
;  * input = 1 , RX2
;  */
; uint8 getRxTRate(uint8 input)
; {
	.dbline 243
;    uint8 reg;
;    
;    if (input)
	tst R10
	breq L45
X17:
	.dbline 244
;    {
	.dbline 245
;       reg = xRead(X_REG_RX2_STAT2);
	ldi R16,20
	xcall _xRead
	mov R20,R16
	.dbline 246
; 	  reg &= RX2_T_RATE;
	andi R20,240
	.dbline 247
;    }
	xjmp L46
L45:
	.dbline 249
;    else
;    {
	.dbline 250
;       reg = xRead(X_REG_RX1_STAT2);
	ldi R16,14
	xcall _xRead
	mov R20,R16
	.dbline 251
; 	  reg &= RX1_T_RATE;
	andi R20,240
	.dbline 252
;    }
L46:
	.dbline 254
;    
;    reg >>= 4;
	mov R24,R20
	swap R24
	andi R24,#0x0F
	mov R20,R24
	.dbline 256
;    
;    return reg;
	mov R16,R24
	.dbline -2
L44:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r reg 20 c
	.dbsym r input 10 c
	.dbend
	.dbfunc e getRxVpid1 _getRxVpid1 fc
;            reg -> R10
;          input -> R10
	.even
_getRxVpid1::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 265
; }
; 
; /**
;  * get RX 1 or 2 VPID BYTE 1 
;  * input = 0 , RX1
;  * input = 1 , RX2
;  */
; uint8 getRxVpid1(uint8 input)
; {
	.dbline 268
;    uint8 reg;
;    
;    if (input)
	tst R10
	breq L48
X18:
	.dbline 269
;    {
	.dbline 270
;       reg = xRead(X_REG_RX2_VPID1);
	ldi R16,21
	xcall _xRead
	mov R10,R16
	.dbline 271
;    }
	xjmp L49
L48:
	.dbline 273
;    else
;    {
	.dbline 274
;       reg = xRead(X_REG_RX1_VPID1);
	ldi R16,15
	xcall _xRead
	mov R10,R16
	.dbline 275
;    }
L49:
	.dbline 277
;    
;    return reg;
	mov R16,R10
	.dbline -2
L47:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r reg 10 c
	.dbsym r input 10 c
	.dbend
	.dbfunc e getRxVpid2 _getRxVpid2 fc
;            reg -> R10
;          input -> R10
	.even
_getRxVpid2::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 286
; }
; 
; /**
;  * get RX 1 or 2 VPID BYTE 2 
;  * input = 0 , RX1
;  * input = 1 , RX2
;  */
; uint8 getRxVpid2(uint8 input)
; {
	.dbline 289
;    uint8 reg;
;    
;    if (input)
	tst R10
	breq L51
X19:
	.dbline 290
;    {
	.dbline 291
;       reg = xRead(X_REG_RX2_VPID2);
	ldi R16,22
	xcall _xRead
	mov R10,R16
	.dbline 292
;    }
	xjmp L52
L51:
	.dbline 294
;    else
;    {
	.dbline 295
;       reg = xRead(X_REG_RX1_VPID2);
	ldi R16,16
	xcall _xRead
	mov R10,R16
	.dbline 296
;    }
L52:
	.dbline 298
;    
;    return reg;
	mov R16,R10
	.dbline -2
L50:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r reg 10 c
	.dbsym r input 10 c
	.dbend
	.dbfunc e getRxVpid3 _getRxVpid3 fc
;            reg -> R10
;          input -> R10
	.even
_getRxVpid3::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 307
; }
; 
; /**
;  * get RX 1 or 2 VPID BYTE 3 
;  * input = 0 , RX1
;  * input = 1 , RX2
;  */
; uint8 getRxVpid3(uint8 input)
; {
	.dbline 310
;    uint8 reg;
;    
;    if (input)
	tst R10
	breq L54
X20:
	.dbline 311
;    {
	.dbline 312
;       reg = xRead(X_REG_RX2_VPID3);
	ldi R16,23
	xcall _xRead
	mov R10,R16
	.dbline 313
;    }
	xjmp L55
L54:
	.dbline 315
;    else
;    {
	.dbline 316
;       reg = xRead(X_REG_RX1_VPID3);
	ldi R16,17
	xcall _xRead
	mov R10,R16
	.dbline 317
;    }
L55:
	.dbline 319
;    
;    return reg;
	mov R16,R10
	.dbline -2
L53:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r reg 10 c
	.dbsym r input 10 c
	.dbend
	.dbfunc e getRxVpid4 _getRxVpid4 fc
;            reg -> R10
;          input -> R10
	.even
_getRxVpid4::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 328
; }
; 
; /**
;  * get RX 1 or 2 VPID BYTE 4 
;  * input = 0 , RX1
;  * input = 1 , RX2
;  */
; uint8 getRxVpid4(uint8 input)
; {
	.dbline 331
;    uint8 reg;
;    
;    if (input)
	tst R10
	breq L57
X21:
	.dbline 332
;    {
	.dbline 333
;       reg = xRead(X_REG_RX2_VPID4);
	ldi R16,24
	xcall _xRead
	mov R10,R16
	.dbline 334
;    }
	xjmp L58
L57:
	.dbline 336
;    else
;    {
	.dbline 337
;       reg = xRead(X_REG_RX1_VPID4);
	ldi R16,18
	xcall _xRead
	mov R10,R16
	.dbline 338
;    }
L58:
	.dbline 340
;    
;    return reg;
	mov R16,R10
	.dbline -2
L56:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r reg 10 c
	.dbsym r input 10 c
	.dbend
	.dbfunc e isRxVpidValid _isRxVpidValid fc
;            reg -> R20
;          input -> R10
	.even
_isRxVpidValid::
	st -y,R10
	st -y,R20
	mov R10,R16
	.dbline -1
	.dbline 349
; }
; 
; /**
;  * check if RX 1 or 2 VPID is Valid 
;  * input = 0 , RX1
;  * input = 1 , RX2
;  */
; uint8 isRxVpidValid(uint8 input)
; {
	.dbline 350
;    uint8 reg = xRead(X_REG_RX_VPID_STAT);
	ldi R16,25
	xcall _xRead
	mov R20,R16
	.dbline 352
;    
;    if (input)
	tst R10
	breq L60
X22:
	.dbline 353
;    {
	.dbline 354
;       reg &= RX2_A_VPID_VALID;
	andi R20,2
	.dbline 355
;    }
	xjmp L61
L60:
	.dbline 357
;    else
;    {
	.dbline 358
;       reg &= RX1_A_VPID_VALID;
	andi R20,1
	.dbline 359
;    }
L61:
	.dbline 361
;    
;    if (reg)
	tst R20
	breq L62
X23:
	.dbline 362
;    	  return YES;
	ldi R16,1
	xjmp L59
L62:
	.dbline 364
;    else
;      return NO;
	clr R16
	.dbline -2
L59:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r reg 20 c
	.dbsym r input 10 c
	.dbend
	.dbfunc e setRxReset _setRxReset fV
;         rmwReg -> R20
;          input -> R10
	.even
_setRxReset::
	st -y,R10
	st -y,R20
	mov R10,R16
	.dbline -1
	.dbline 373
; }
; 
; /**
;  * assert RX 1 or 2 rx_rst 
;  * input = 0 , RX1
;  * input = 1 , RX2
;  */
; void setRxReset(uint8 input)
; {
	.dbline 374
;    uint8 rmwReg = xRead(X_REG_RX_CTRL);
	ldi R16,26
	xcall _xRead
	mov R20,R16
	.dbline 376
;    
;    if (input)
	tst R10
	breq L65
X24:
	.dbline 377
;    {
	.dbline 378
;       rmwReg |= RX2_RST;
	ori R20,2
	.dbline 379
;    }
	xjmp L66
L65:
	.dbline 381
;    else
;    {
	.dbline 382
;       rmwReg |= RX1_RST;
	ori R20,1
	.dbline 383
;    }
L66:
	.dbline 385
;    
;    xWrite(X_REG_RX_CTRL,rmwReg); 
	mov R18,R20
	ldi R16,26
	xcall _xWrite
	.dbline -2
L64:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r rmwReg 20 c
	.dbsym r input 10 c
	.dbend
	.dbfunc e clearRxReset _clearRxReset fV
;         rmwReg -> R20
;          input -> R10
	.even
_clearRxReset::
	st -y,R10
	st -y,R20
	mov R10,R16
	.dbline -1
	.dbline 394
; }
; 
; /**
;  * clear RX 1 or 2 rx_rst 
;  * input = 0 , RX1
;  * input = 1 , RX2
;  */
; void clearRxReset(uint8 input)
; {
	.dbline 395
;    uint8 rmwReg = xRead(X_REG_RX_CTRL);
	ldi R16,26
	xcall _xRead
	mov R20,R16
	.dbline 397
;    
;    if (input)
	tst R10
	breq L68
X25:
	.dbline 398
;    {
	.dbline 399
;       rmwReg &= ~RX2_RST;
	andi R20,253
	.dbline 400
;    }
	xjmp L69
L68:
	.dbline 402
;    else
;    {
	.dbline 403
;       rmwReg &= ~RX1_RST;
	andi R20,254
	.dbline 404
;    }
L69:
	.dbline 406
;    
;    xWrite(X_REG_RX_CTRL,rmwReg); 
	mov R18,R20
	ldi R16,26
	xcall _xWrite
	.dbline -2
L67:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r rmwReg 20 c
	.dbsym r input 10 c
	.dbend
	.dbfunc e setTxReset _setTxReset fV
;         rmwReg -> R20
	.even
_setTxReset::
	st -y,R20
	.dbline -1
	.dbline 413
; }
; 
; /**
;  * assert TX 1 tx_rst 
;  */
; void setTxReset(void)
; {
	.dbline 414
;    uint8 rmwReg = xRead(X_REG_TX1_CTRL1);
	ldi R16,27
	xcall _xRead
	mov R20,R16
	.dbline 416
;    
;    rmwReg |= TX1_RST;   
	ori R20,1
	.dbline 417
;    xWrite(X_REG_TX1_CTRL1,rmwReg); 
	mov R18,R20
	ldi R16,27
	xcall _xWrite
	.dbline -2
L70:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r rmwReg 20 c
	.dbend
	.dbfunc e clearTxReset _clearTxReset fV
;         rmwReg -> R20
	.even
_clearTxReset::
	st -y,R20
	.dbline -1
	.dbline 424
; }
; 
; /**
;  * clear TX 1 tx_rst 
;  */
; void clearTxReset(void)
; {
	.dbline 425
;    uint8 rmwReg = xRead(X_REG_TX1_CTRL1);
	ldi R16,27
	xcall _xRead
	mov R20,R16
	.dbline 427
;    
;    rmwReg &= ~TX1_RST;   
	andi R20,254
	.dbline 428
;    xWrite(X_REG_TX1_CTRL1,rmwReg); 
	mov R18,R20
	ldi R16,27
	xcall _xWrite
	.dbline -2
L71:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r rmwReg 20 c
	.dbend
	.dbfunc e setTxInsertLn _setTxInsertLn fV
;         rmwReg -> R20
	.even
_setTxInsertLn::
	st -y,R20
	.dbline -1
	.dbline 435
; }
; 
; /**
;  * assert TX 1 insert line number 
;  */
; void setTxInsertLn(void)
; {
	.dbline 436
;    uint8 rmwReg = xRead(X_REG_TX1_CTRL1);
	ldi R16,27
	xcall _xRead
	mov R20,R16
	.dbline 438
;    
;    rmwReg |= TX1_INSERT_LN;   
	ori R20,2
	.dbline 439
;    xWrite(X_REG_TX1_CTRL1,rmwReg); 
	mov R18,R20
	ldi R16,27
	xcall _xWrite
	.dbline -2
L72:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r rmwReg 20 c
	.dbend
	.dbfunc e clearTxInsertLn _clearTxInsertLn fV
;         rmwReg -> R20
	.even
_clearTxInsertLn::
	st -y,R20
	.dbline -1
	.dbline 446
; }
; 
; /**
;  * clear TX 1 insert line number 
;  */
; void clearTxInsertLn(void)
; {
	.dbline 447
;    uint8 rmwReg = xRead(X_REG_TX1_CTRL1);
	ldi R16,27
	xcall _xRead
	mov R20,R16
	.dbline 449
;    
;    rmwReg &= ~TX1_INSERT_LN;   
	andi R20,253
	.dbline 450
;    xWrite(X_REG_TX1_CTRL1,rmwReg); 
	mov R18,R20
	ldi R16,27
	xcall _xWrite
	.dbline -2
L73:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r rmwReg 20 c
	.dbend
	.dbfunc e setTxInsertEdh _setTxInsertEdh fV
;         rmwReg -> R20
	.even
_setTxInsertEdh::
	st -y,R20
	.dbline -1
	.dbline 457
; }
; 
; /**
;  * assert TX 1 insert edh 
;  */
; void setTxInsertEdh(void)
; {
	.dbline 458
;    uint8 rmwReg = xRead(X_REG_TX1_CTRL1);
	ldi R16,27
	xcall _xRead
	mov R20,R16
	.dbline 460
;    
;    rmwReg |= TX1_INSERT_EDH;   
	ori R20,4
	.dbline 461
;    xWrite(X_REG_TX1_CTRL1,rmwReg); 
	mov R18,R20
	ldi R16,27
	xcall _xWrite
	.dbline -2
L74:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r rmwReg 20 c
	.dbend
	.dbfunc e clearTxInsertEdh _clearTxInsertEdh fV
;         rmwReg -> R20
	.even
_clearTxInsertEdh::
	st -y,R20
	.dbline -1
	.dbline 468
; }
; 
; /**
;  * clear TX 1 insert edh 
;  */
; void clearTxInsertEdh(void)
; {
	.dbline 469
;    uint8 rmwReg = xRead(X_REG_TX1_CTRL1);
	ldi R16,27
	xcall _xRead
	mov R20,R16
	.dbline 471
;    
;    rmwReg &= ~TX1_INSERT_EDH;   
	andi R20,251
	.dbline 472
;    xWrite(X_REG_TX1_CTRL1,rmwReg); 
	mov R18,R20
	ldi R16,27
	xcall _xWrite
	.dbline -2
L75:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r rmwReg 20 c
	.dbend
	.dbfunc e setTxInsertVpid _setTxInsertVpid fV
;         rmwReg -> R20
	.even
_setTxInsertVpid::
	st -y,R20
	.dbline -1
	.dbline 479
; }
; 
; /**
;  * assert TX 1 insert vpid 
;  */
; void setTxInsertVpid(void)
; {
	.dbline 480
;    uint8 rmwReg = xRead(X_REG_TX1_CTRL1);
	ldi R16,27
	xcall _xRead
	mov R20,R16
	.dbline 482
;    
;    rmwReg |= TX1_INSERT_VPID;   
	ori R20,8
	.dbline 483
;    xWrite(X_REG_TX1_CTRL1,rmwReg); 
	mov R18,R20
	ldi R16,27
	xcall _xWrite
	.dbline -2
L76:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r rmwReg 20 c
	.dbend
	.dbfunc e clearTxInsertVpid _clearTxInsertVpid fV
;         rmwReg -> R20
	.even
_clearTxInsertVpid::
	st -y,R20
	.dbline -1
	.dbline 490
; }
; 
; /**
;  * clear TX 1 insert vpid 
;  */
; void clearTxInsertVpid(void)
; {
	.dbline 491
;    uint8 rmwReg = xRead(X_REG_TX1_CTRL1);
	ldi R16,27
	xcall _xRead
	mov R20,R16
	.dbline 493
;    
;    rmwReg &= ~TX1_INSERT_VPID;   
	andi R20,247
	.dbline 494
;    xWrite(X_REG_TX1_CTRL1,rmwReg); 
	mov R18,R20
	ldi R16,27
	xcall _xWrite
	.dbline -2
L77:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r rmwReg 20 c
	.dbend
	.dbfunc e setTxOverwriteVpid _setTxOverwriteVpid fV
;         rmwReg -> R20
	.even
_setTxOverwriteVpid::
	st -y,R20
	.dbline -1
	.dbline 501
; }
; 
; /**
;  * assert TX 1 overwrite vpid 
;  */
; void setTxOverwriteVpid(void)
; {
	.dbline 502
;    uint8 rmwReg = xRead(X_REG_TX1_CTRL1);
	ldi R16,27
	xcall _xRead
	mov R20,R16
	.dbline 504
;    
;    rmwReg |= TX1_OVERWRITE_VPID;   
	ori R20,16
	.dbline 505
;    xWrite(X_REG_TX1_CTRL1,rmwReg); 
	mov R18,R20
	ldi R16,27
	xcall _xWrite
	.dbline -2
L78:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r rmwReg 20 c
	.dbend
	.dbfunc e clearTxOverwriteVpid _clearTxOverwriteVpid fV
;         rmwReg -> R20
	.even
_clearTxOverwriteVpid::
	st -y,R20
	.dbline -1
	.dbline 512
; }
; 
; /**
;  * clear TX 1 overwrite vpid 
;  */
; void clearTxOverwriteVpid(void)
; {
	.dbline 513
;    uint8 rmwReg = xRead(X_REG_TX1_CTRL1);
	ldi R16,27
	xcall _xRead
	mov R20,R16
	.dbline 515
;    
;    rmwReg &= ~TX1_OVERWRITE_VPID;   
	andi R20,239
	.dbline 516
;    xWrite(X_REG_TX1_CTRL1,rmwReg); 
	mov R18,R20
	ldi R16,27
	xcall _xWrite
	.dbline -2
L79:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r rmwReg 20 c
	.dbend
	.dbfunc e setTxEnVpidLineF2 _setTxEnVpidLineF2 fV
;         rmwReg -> R20
	.even
_setTxEnVpidLineF2::
	st -y,R20
	.dbline -1
	.dbline 523
; }
; 
; /**
;  * enable TX 1 vpid line for frame 2
;  */
; void setTxEnVpidLineF2(void)
; {
	.dbline 524
;    uint8 rmwReg = xRead(X_REG_TX1_CTRL1);
	ldi R16,27
	xcall _xRead
	mov R20,R16
	.dbline 526
;    
;    rmwReg |= TX1_VPID_LINE_F2_EN;   
	ori R20,32
	.dbline 527
;    xWrite(X_REG_TX1_CTRL1,rmwReg); 
	mov R18,R20
	ldi R16,27
	xcall _xWrite
	.dbline -2
L80:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r rmwReg 20 c
	.dbend
	.dbfunc e clearTxEnVpidLineF2 _clearTxEnVpidLineF2 fV
;         rmwReg -> R20
	.even
_clearTxEnVpidLineF2::
	st -y,R20
	.dbline -1
	.dbline 534
; }
; 
; /**
;  * disable TX 1 vpid line for frame 2 
;  */
; void clearTxEnVpidLineF2(void)
; {
	.dbline 535
;    uint8 rmwReg = xRead(X_REG_TX1_CTRL1);
	ldi R16,27
	xcall _xRead
	mov R20,R16
	.dbline 537
;    
;    rmwReg &= ~TX1_VPID_LINE_F2_EN;   
	andi R20,223
	.dbline 538
;    xWrite(X_REG_TX1_CTRL1,rmwReg); 
	mov R18,R20
	ldi R16,27
	xcall _xWrite
	.dbline -2
L81:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r rmwReg 20 c
	.dbend
	.dbfunc e setTxInsertCrc _setTxInsertCrc fV
;         rmwReg -> R20
	.even
_setTxInsertCrc::
	st -y,R20
	.dbline -1
	.dbline 545
; }
; 
; /**
;  * assert TX 1 insert crc 
;  */
; void setTxInsertCrc(void)
; {
	.dbline 546
;    uint8 rmwReg = xRead(X_REG_TX1_CTRL1);
	ldi R16,27
	xcall _xRead
	mov R20,R16
	.dbline 548
;    
;    rmwReg |= TX1_INSERT_CRC;   
	ori R20,64
	.dbline 549
;    xWrite(X_REG_TX1_CTRL1,rmwReg); 
	mov R18,R20
	ldi R16,27
	xcall _xWrite
	.dbline -2
L82:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r rmwReg 20 c
	.dbend
	.dbfunc e clearTxInsertCrc _clearTxInsertCrc fV
;         rmwReg -> R20
	.even
_clearTxInsertCrc::
	st -y,R20
	.dbline -1
	.dbline 556
; }
; 
; /**
;  * clear TX 1 insert crc 
;  */
; void clearTxInsertCrc(void)
; {
	.dbline 557
;    uint8 rmwReg = xRead(X_REG_TX1_CTRL1);
	ldi R16,27
	xcall _xRead
	mov R20,R16
	.dbline 559
;    
;    rmwReg &= ~TX1_INSERT_CRC;   
	andi R20,191
	.dbline 560
;    xWrite(X_REG_TX1_CTRL1,rmwReg); 
	mov R18,R20
	ldi R16,27
	xcall _xWrite
	.dbline -2
L83:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r rmwReg 20 c
	.dbend
	.dbfunc e setTxVpidByte1 _setTxVpidByte1 fV
;           vpid -> R10
	.even
_setTxVpidByte1::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 567
; }
; 
; /**
;  * set TX 1 vpid byte 1 
;  */
; void setTxVpidByte1(uint8 vpid)
; {
	.dbline 568
;    xWrite(X_REG_TX1_VPID1,vpid); 
	mov R18,R10
	ldi R16,28
	xcall _xWrite
	.dbline -2
L84:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r vpid 10 c
	.dbend
	.dbfunc e setTxVpidByte2 _setTxVpidByte2 fV
;           vpid -> R10
	.even
_setTxVpidByte2::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 575
; }
; 
; /**
;  * set TX 1 vpid byte 2 
;  */
; void setTxVpidByte2(uint8 vpid)
; {
	.dbline 576
;    xWrite(X_REG_TX1_VPID2,vpid); 
	mov R18,R10
	ldi R16,29
	xcall _xWrite
	.dbline -2
L85:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r vpid 10 c
	.dbend
	.dbfunc e setTxVpidByte3 _setTxVpidByte3 fV
;           vpid -> R10
	.even
_setTxVpidByte3::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 583
; }
; 
; /**
;  * set TX 1 vpid byte 3 
;  */
; void setTxVpidByte3(uint8 vpid)
; {
	.dbline 584
;    xWrite(X_REG_TX1_VPID3,vpid); 
	mov R18,R10
	ldi R16,30
	xcall _xWrite
	.dbline -2
L86:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r vpid 10 c
	.dbend
	.dbfunc e setTxVpidByte4 _setTxVpidByte4 fV
;           vpid -> R10
	.even
_setTxVpidByte4::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 591
; }
; 
; /**
;  * set TX 1 vpid byte 4 
;  */
; void setTxVpidByte4(uint8 vpid)
; {
	.dbline 592
;    xWrite(X_REG_TX1_VPID4,vpid); 
	mov R18,R10
	ldi R16,31
	xcall _xWrite
	.dbline -2
L87:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r vpid 10 c
	.dbend
	.dbfunc e setTxVpidLnf1 _setTxVpidLnf1 fV
;            reg -> R10
;             ln -> R20,R21
	.even
_setTxVpidLnf1::
	xcall push_xgset300C
	movw R20,R16
	.dbline -1
	.dbline 599
; }
; 
; /**
;  * set TX 1 vpid line number for frame 1 
;  */
; void setTxVpidLnf1(uint16 ln)
; {
	.dbline 600
;    uint8 reg = ln & 0xFF;
	movw R24,R20
	andi R25,0
	.dbline 602
;    
;    xWrite(X_REG_TX1_VPID_LINE_F1_1,reg);
	mov R18,R24
	ldi R16,32
	xcall _xWrite
	.dbline 603
;    reg = (ln >> 8) & 0x07;
	movw R24,R20
	mov R24,R25
	clr R25
	andi R24,7
	andi R25,0
	mov R10,R24
	.dbline 604
;    xWrite(X_REG_TX1_VPID_LINE_F1_2,reg);
	mov R18,R24
	ldi R16,33
	xcall _xWrite
	.dbline -2
L88:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r reg 10 c
	.dbsym r ln 20 i
	.dbend
	.dbfunc e setTxVpidLnf2 _setTxVpidLnf2 fV
;            reg -> R10
;             ln -> R20,R21
	.even
_setTxVpidLnf2::
	xcall push_xgset300C
	movw R20,R16
	.dbline -1
	.dbline 611
; }
; 
; /**
;  * set TX 1 vpid line number for frame 2 
;  */
; void setTxVpidLnf2(uint16 ln)
; {
	.dbline 612
;    uint8 reg = ln & 0xFF;
	movw R24,R20
	andi R25,0
	.dbline 614
;    
;    xWrite(X_REG_TX1_VPID_LINE_F2_1,reg);
	mov R18,R24
	ldi R16,34
	xcall _xWrite
	.dbline 615
;    reg = (ln >> 8) & 0x07;
	movw R24,R20
	mov R24,R25
	clr R25
	andi R24,7
	andi R25,0
	mov R10,R24
	.dbline 616
;    xWrite(X_REG_TX1_VPID_LINE_F2_2,reg);
	mov R18,R24
	ldi R16,35
	xcall _xWrite
	.dbline -2
L89:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r reg 10 c
	.dbsym r ln 20 i
	.dbend
	.dbfunc e getRxUserClkLock _getRxUserClkLock fc
;            reg -> R20
;          input -> R10
	.even
_getRxUserClkLock::
	st -y,R10
	st -y,R20
	mov R10,R16
	.dbline -1
	.dbline 625
; }
; 
; /**
;  * check if RX 1 or 2 rxusrclk is locked 
;  * input = 0 , RX1
;  * input = 1 , RX2
;  */
; uint8 getRxUserClkLock(uint8 input)
; {
	.dbline 626
;    uint8 reg = xRead(X_REG_GTP_STAT);
	ldi R16,36
	xcall _xRead
	mov R20,R16
	.dbline 628
;    
;    if (input)
	tst R10
	breq L91
X26:
	.dbline 629
;    {
	.dbline 630
;       reg &= RXUSRCLK2_LOCKED;
	andi R20,2
	.dbline 631
;    }
	xjmp L92
L91:
	.dbline 633
;    else
;    {
	.dbline 634
;       reg &= RXUSRCLK1_LOCKED;
	andi R20,1
	.dbline 635
;    }
L92:
	.dbline 637
;    
;    if (reg)
	tst R20
	breq L93
X27:
	.dbline 638
;    	  return LOCKED;
	ldi R16,1
	xjmp L90
L93:
	.dbline 640
;    else
;      return UNLOCKED;
	clr R16
	.dbline -2
L90:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r reg 20 c
	.dbsym r input 10 c
	.dbend
	.dbfunc e getTxUserClkLock _getTxUserClkLock fc
;            reg -> R20
	.even
_getTxUserClkLock::
	st -y,R20
	.dbline -1
	.dbline 649
; }
; 
; /**
;  * check if TX 1 txusrclk is locked 
;  * input = 0 , RX1
;  * input = 1 , RX2
;  */
; uint8 getTxUserClkLock(void)
; {
	.dbline 650
;    uint8 reg = xRead(X_REG_GTP_STAT);
	ldi R16,36
	xcall _xRead
	mov R20,R16
	.dbline 652
;    
;    reg &= TXUSRCLK1_LOCKED;
	andi R20,4
	.dbline 654
;    
;    if (reg)
	breq L96
X28:
	.dbline 655
;    	  return LOCKED;
	ldi R16,1
	xjmp L95
L96:
	.dbline 657
;    else
;      return UNLOCKED;
	clr R16
	.dbline -2
L95:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r reg 20 c
	.dbend
	.dbfunc e setRxGtpReset _setRxGtpReset fV
;         rmwReg -> R20
;          input -> R10
	.even
_setRxGtpReset::
	st -y,R10
	st -y,R20
	mov R10,R16
	.dbline -1
	.dbline 664
; }
; 
; /**
;  * assert RX 1 or 2 gtp_reset
;  */
; void setRxGtpReset(uint8 input)
; {
	.dbline 665
;    uint8 rmwReg = xRead(X_REG_GTP_CTRL);
	ldi R16,37
	xcall _xRead
	mov R20,R16
	.dbline 667
;    
;    if (input)
	tst R10
	breq L99
X29:
	.dbline 668
;       rmwReg |= GTP1_GTPRESET0;
	ori R20,4
	xjmp L100
L99:
	.dbline 670
;    else
;       rmwReg |= GTP0_GTPRESET1;
	ori R20,2
L100:
	.dbline 672
; 	  
;    xWrite(X_REG_GTP_CTRL, rmwReg);
	mov R18,R20
	ldi R16,37
	xcall _xWrite
	.dbline -2
L98:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r rmwReg 20 c
	.dbsym r input 10 c
	.dbend
	.dbfunc e clearRxGtpReset _clearRxGtpReset fV
;         rmwReg -> R20
;          input -> R10
	.even
_clearRxGtpReset::
	st -y,R10
	st -y,R20
	mov R10,R16
	.dbline -1
	.dbline 679
; }
; 
; /**
;  * clear RX 1 or 2 gtp_reset
;  */
; void clearRxGtpReset(uint8 input)
; {
	.dbline 680
;    uint8 rmwReg = xRead(X_REG_GTP_CTRL);
	ldi R16,37
	xcall _xRead
	mov R20,R16
	.dbline 682
;    
;    if (input)
	tst R10
	breq L102
X30:
	.dbline 683
;       rmwReg &= ~GTP1_GTPRESET0;
	andi R20,251
	xjmp L103
L102:
	.dbline 685
;    else
;       rmwReg &= ~GTP0_GTPRESET1;
	andi R20,253
L103:
	.dbline 687
; 	  
;    xWrite(X_REG_GTP_CTRL, rmwReg);
	mov R18,R20
	ldi R16,37
	xcall _xWrite
	.dbline -2
L101:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r rmwReg 20 c
	.dbsym r input 10 c
	.dbend
	.dbfunc e setTxGtpReset _setTxGtpReset fV
;         rmwReg -> R20
	.even
_setTxGtpReset::
	st -y,R20
	.dbline -1
	.dbline 694
; }
; 
; /**
;  * assert TX 1 gtp_reset
;  */
; void setTxGtpReset(void)
; {
	.dbline 695
;    uint8 rmwReg = xRead(X_REG_GTP_CTRL);
	ldi R16,37
	xcall _xRead
	mov R20,R16
	.dbline 697
;    
;    rmwReg |= GTP0_GTPRESET0;
	ori R20,1
	.dbline 698
;    xWrite(X_REG_GTP_CTRL, rmwReg);
	mov R18,R20
	ldi R16,37
	xcall _xWrite
	.dbline -2
L104:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r rmwReg 20 c
	.dbend
	.dbfunc e clearTxGtpReset _clearTxGtpReset fV
;         rmwReg -> R20
	.even
_clearTxGtpReset::
	st -y,R20
	.dbline -1
	.dbline 705
; }
; 
; /**
;  * clear TX 1 gtp_reset
;  */
; void clearTxGtpReset(void)
; {
	.dbline 706
;    uint8 rmwReg = xRead(X_REG_GTP_CTRL);
	ldi R16,37
	xcall _xRead
	mov R20,R16
	.dbline 708
;    
;    rmwReg &= ~GTP0_GTPRESET0;
	andi R20,254
	.dbline 709
;    xWrite(X_REG_GTP_CTRL, rmwReg);
	mov R18,R20
	ldi R16,37
	xcall _xWrite
	.dbline -2
L105:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r rmwReg 20 c
	.dbend
	.dbfunc e getVidInfo _getVidInfo fV
	.dbstruct 0 5 _VidInfo
	.dbfield 0 standard c
	.dbfield 1 format c
	.dbfield 2 mValue c
	.dbfield 3 scan c
	.dbfield 4 rate c
	.dbend
;         locked -> R14
;           info -> R20,R21
;             cd -> R12
;          input -> R10
	.even
_getVidInfo::
	xcall push_xgset30FC
	mov R12,R18
	mov R10,R16
	ldd R20,y+8
	ldd R21,y+9
	.dbline -1
	.dbline 716
; }
; 
; /**
;  * Read Video information from FPGA
;  */
; void getVidInfo(uint8 input, uint8 cd, VidInfo *info)
; {
	.dbline 717
;    uint8 locked = getRxModeLocked(input);
	mov R16,R10
	xcall _getRxModeLocked
	mov R14,R16
	.dbline 719
;    
;    if (info == NULL)
	cpi R20,0
	cpc R20,R21
	brne L107
X31:
	.dbline 720
;       return;
	xjmp L106
L107:
	.dbline 722
; 
;    info -> standard = UNLOCKED;
	clr R2
	movw R30,R20
	std z+0,R2
	.dbline 723
;    info -> format = 0;
	std z+1,R2
	.dbline 724
;    info -> mValue = 0;
	std z+2,R2
	.dbline 725
;    info -> scan = 0;
	std z+3,R2
	.dbline 726
;    info -> rate = 0;
	std z+4,R2
	.dbline 728
; 	  
;    if (cd && getRxModeLocked(input))
	tst R12
	brne X39
	xjmp L109
X39:
X32:
	mov R16,R10
	xcall _getRxModeLocked
	tst R16
	brne X40
	xjmp L109
X40:
X33:
	.dbline 729
;    {
	.dbline 730
;       if (getRxSdModeLocked(input))
	mov R16,R10
	xcall _getRxSdModeLocked
	mov R12,R16
	tst R16
	breq L111
X34:
	.dbline 731
;       {
	.dbline 732
; 	     info -> standard = LOCK_SD;
	ldi R24,1
	movw R30,R20
	std z+0,R24
	.dbline 733
; 	  }
	xjmp L112
L111:
	.dbline 734
; 	  else if (getRxHdModeLocked(input))
	mov R16,R10
	xcall _getRxHdModeLocked
	mov R12,R16
	tst R16
	breq L113
X35:
	.dbline 735
; 	  {
	.dbline 736
; 	     info -> standard = LOCK_HD;
	ldi R24,2
	movw R30,R20
	std z+0,R24
	.dbline 737
; 	  }
	xjmp L114
L113:
	.dbline 738
; 	  else if (getRx3gModeLocked(input))
	mov R16,R10
	xcall _getRx3gModeLocked
	mov R12,R16
	tst R16
	breq L115
X36:
	.dbline 739
; 	  {
	.dbline 740
; 	     if (getRx3gbLock(input))
	mov R16,R10
	xcall _getRx3gbLock
	mov R12,R16
	tst R16
	breq L117
X37:
	.dbline 741
; 		    info -> standard = LOCK_3GB;
	ldi R24,4
	movw R30,R20
	std z+0,R24
	xjmp L118
L117:
	.dbline 743
; 		 else
; 		    info -> standard = LOCK_3GA;
	ldi R24,3
	movw R30,R20
	std z+0,R24
L118:
	.dbline 744
; 	  }
L115:
L114:
L112:
	.dbline 746
; 	  
; 	  info -> mValue = getRxM(input);
	mov R16,R10
	xcall _getRxM
	mov R12,R16
	movw R30,R20
	std z+2,R12
	.dbline 748
; 	  
; 	  if (isRxTLock(input))
	mov R16,R10
	xcall _isRxTLock
	mov R12,R16
	tst R16
	breq L119
X38:
	.dbline 749
; 	  {
	.dbline 750
; 	     info -> scan = getRxScan(input);
	mov R16,R10
	xcall _getRxScan
	mov R12,R16
	movw R30,R20
	std z+3,R12
	.dbline 751
; 		 info -> format = getRxTFormat(input);
	mov R16,R10
	xcall _getRxTFormat
	mov R12,R16
	movw R30,R20
	std z+1,R12
	.dbline 752
; 	  	 info -> rate = getRxTRate(input);
	mov R16,R10
	xcall _getRxTRate
	mov R10,R16
	movw R30,R20
	std z+4,R10
	.dbline 753
; 	  }
	xjmp L120
L119:
	.dbline 755
; 	  else
; 	  {
	.dbline 756
; 	     info -> scan = 0;
	clr R2
	movw R30,R20
	std z+3,R2
	.dbline 757
; 		 info -> format = 0;
	std z+1,R2
	.dbline 758
; 	  	 info -> rate = 0;
	std z+4,R2
	.dbline 759
; 	  } 
L120:
	.dbline 760
;    }
L109:
	.dbline -2
L106:
	.dbline 0 ; func end
	xjmp pop_xgset30FC
	.dbsym r locked 14 c
	.dbsym r info 20 pS[_VidInfo]
	.dbsym r cd 12 c
	.dbsym r input 10 c
	.dbend
	.dbfunc e selectInput _selectInput fV
;         rmwReg -> R20
;          input -> R22
	.even
_selectInput::
	st -y,R20
	st -y,R22
	mov R22,R16
	.dbline -1
	.dbline 767
; }
; 
; /**
;  * Select the desired input
;  */
; void selectInput(uint8 input)
; {
	.dbline 768
;    uint8 rmwReg = xRead(X_REG_TX1_CTRL1);
	ldi R16,27
	xcall _xRead
	mov R20,R16
	.dbline 770
;    
;    if (input == RX2)
	cpi R22,1
	brne L122
X41:
	.dbline 771
;       rmwReg |= TX1_STREAM_SELECT;
	ori R20,128
	xjmp L123
L122:
	.dbline 773
;    else
;       rmwReg &= ~TX1_STREAM_SELECT;
	andi R20,127
L123:
	.dbline 775
; 
;    xWrite(X_REG_TX1_CTRL1, rmwReg);
	mov R18,R20
	ldi R16,27
	xcall _xWrite
	.dbline -2
L121:
	.dbline 0 ; func end
	ld R22,y+
	ld R20,y+
	ret
	.dbsym r rmwReg 20 c
	.dbsym r input 22 c
	.dbend
	.dbfunc e setRxPllReset _setRxPllReset fV
;         rmwReg -> R20
;          input -> R10
	.even
_setRxPllReset::
	st -y,R10
	st -y,R20
	mov R10,R16
	.dbline -1
	.dbline 784
; }
; 
; /**
;  * assert RX 1 or 2 rx_pll_rst 
;  * input = 0 , RX1
;  * input = 1 , RX2
;  */
; void setRxPllReset(uint8 input)
; {
	.dbline 785
;    uint8 rmwReg = xRead(X_REG_RX_CTRL);
	ldi R16,26
	xcall _xRead
	mov R20,R16
	.dbline 787
;    
;    if (input)
	tst R10
	breq L125
X42:
	.dbline 788
;    {
	.dbline 789
;       rmwReg |= RX2_PLL_RST;
	ori R20,8
	.dbline 790
;    }
	xjmp L126
L125:
	.dbline 792
;    else
;    {
	.dbline 793
;       rmwReg |= RX1_PLL_RST;
	ori R20,4
	.dbline 794
;    }
L126:
	.dbline 796
;    
;    xWrite(X_REG_RX_CTRL,rmwReg); 
	mov R18,R20
	ldi R16,26
	xcall _xWrite
	.dbline -2
L124:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r rmwReg 20 c
	.dbsym r input 10 c
	.dbend
	.dbfunc e clearRxPllReset _clearRxPllReset fV
;         rmwReg -> R20
;          input -> R10
	.even
_clearRxPllReset::
	st -y,R10
	st -y,R20
	mov R10,R16
	.dbline -1
	.dbline 805
; }
; 
; /**
;  * clear RX 1 or 2 rx_pll_rst 
;  * input = 0 , RX1
;  * input = 1 , RX2
;  */
; void clearRxPllReset(uint8 input)
; {
	.dbline 806
;    uint8 rmwReg = xRead(X_REG_RX_CTRL);
	ldi R16,26
	xcall _xRead
	mov R20,R16
	.dbline 808
;    
;    if (input)
	tst R10
	breq L128
X43:
	.dbline 809
;    {
	.dbline 810
;       rmwReg &= ~RX2_PLL_RST;
	andi R20,247
	.dbline 811
;    }
	xjmp L129
L128:
	.dbline 813
;    else
;    {
	.dbline 814
;       rmwReg &= ~RX1_PLL_RST;
	andi R20,251
	.dbline 815
;    }
L129:
	.dbline 817
;    
;    xWrite(X_REG_RX_CTRL,rmwReg); 
	mov R18,R20
	ldi R16,26
	xcall _xWrite
	.dbline -2
L127:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r rmwReg 20 c
	.dbsym r input 10 c
	.dbend
	.dbfunc e setVidFifoReset _setVidFifoReset fV
;         rmwReg -> R20
	.even
_setVidFifoReset::
	st -y,R20
	.dbline -1
	.dbline 824
; }
; 
; /**
;  * assert Vid Fifo Reset 
;  */
; void setVidFifoReset(void)
; {
	.dbline 825
;    uint8 rmwReg = xRead(X_REG_TX1_CTRL2);
	ldi R16,45
	xcall _xRead
	mov R20,R16
	.dbline 827
;    
;    rmwReg |= TX1_VID_FIFO_RST;   
	ori R20,1
	.dbline 828
;    xWrite(X_REG_TX1_CTRL2,rmwReg); 
	mov R18,R20
	ldi R16,45
	xcall _xWrite
	.dbline -2
L130:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r rmwReg 20 c
	.dbend
	.dbfunc e clearVidFifoReset _clearVidFifoReset fV
;         rmwReg -> R20
	.even
_clearVidFifoReset::
	st -y,R20
	.dbline -1
	.dbline 835
; }
; 
; /**
;  * clear Vid Fifo Reset
;  */
; void clearVidFifoReset(void)
; {
	.dbline 836
;    uint8 rmwReg = xRead(X_REG_TX1_CTRL2);
	ldi R16,45
	xcall _xRead
	mov R20,R16
	.dbline 838
;    
;    rmwReg &= ~TX1_VID_FIFO_RST;   
	andi R20,254
	.dbline 839
;    xWrite(X_REG_TX1_CTRL2,rmwReg); 
	mov R18,R20
	ldi R16,45
	xcall _xWrite
	.dbline -2
L131:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r rmwReg 20 c
	.dbend
	.dbfunc e setTxDcmReset _setTxDcmReset fV
;         rmwReg -> R20
	.even
_setTxDcmReset::
	st -y,R20
	.dbline -1
	.dbline 846
; }
; 
; /**
;  * assert Tx Dcm Reset 
;  */
; void setTxDcmReset(void)
; {
	.dbline 847
;    uint8 rmwReg = xRead(X_REG_TX1_CTRL2);
	ldi R16,45
	xcall _xRead
	mov R20,R16
	.dbline 849
;    
;    rmwReg |= TX1_DCM_RESET;   
	ori R20,2
	.dbline 850
;    xWrite(X_REG_TX1_CTRL2,rmwReg); 
	mov R18,R20
	ldi R16,45
	xcall _xWrite
	.dbline -2
L132:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r rmwReg 20 c
	.dbend
	.dbfunc e clearTxDcmReset _clearTxDcmReset fV
;         rmwReg -> R20
	.even
_clearTxDcmReset::
	st -y,R20
	.dbline -1
	.dbline 857
; }
; 
; /**
;  * clear Tx Dcm Reset
;  */
; void clearTxDcmReset(void)
; {
	.dbline 858
;    uint8 rmwReg = xRead(X_REG_TX1_CTRL2);
	ldi R16,45
	xcall _xRead
	mov R20,R16
	.dbline 860
;    
;    rmwReg &= ~TX1_DCM_RESET;   
	andi R20,253
	.dbline 861
;    xWrite(X_REG_TX1_CTRL2,rmwReg); 
	mov R18,R20
	ldi R16,45
	xcall _xWrite
	.dbline -2
L133:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r rmwReg 20 c
	.dbend
	.dbfunc e getVidStandard _getVidStandard fc
;       standard -> R20
;             cd -> R12
;          input -> R10
	.even
_getVidStandard::
	xcall push_xgset303C
	mov R12,R18
	mov R10,R16
	.dbline -1
	.dbline 874
; }
; 
; 
; 
; 
; 
; 
; 
; /**
;  * Read Video standard information from FPGA
;  */
; uint8 getVidStandard(uint8 input, uint8 cd)
; {
	.dbline 877
;    uint8 standard;
;    
;    if (cd == UNLOCKED)
	tst R12
	brne L135
X44:
	.dbline 878
;    {
	.dbline 879
;       standard = UNLOCKED;
	clr R20
	.dbline 880
;    }
	xjmp L136
L135:
	.dbline 881
;    else if (getRxModeLocked(input))
	mov R16,R10
	xcall _getRxModeLocked
	tst R16
	breq L137
X45:
	.dbline 882
;    {
	.dbline 883
;       if (getRxSdModeLocked(input))
	mov R16,R10
	xcall _getRxSdModeLocked
	tst R16
	breq L139
X46:
	.dbline 884
;       {
	.dbline 885
; 	     standard = LOCK_SD;
	ldi R20,1
	.dbline 886
; 	  }
	xjmp L138
L139:
	.dbline 887
; 	  else if (getRxHdModeLocked(input))
	mov R16,R10
	xcall _getRxHdModeLocked
	mov R12,R16
	tst R16
	breq L141
X47:
	.dbline 888
; 	  {
	.dbline 889
; 	     standard = LOCK_HD;
	ldi R20,2
	.dbline 890
; 	  }
	xjmp L138
L141:
	.dbline 891
; 	  else if (getRx3gModeLocked(input))
	mov R16,R10
	xcall _getRx3gModeLocked
	mov R12,R16
	tst R16
	breq L138
X48:
	.dbline 892
; 	  {
	.dbline 893
; 	     if (getRx3gbLock(input))
	mov R16,R10
	xcall _getRx3gbLock
	mov R10,R16
	tst R16
	breq L145
X49:
	.dbline 894
; 		    standard = LOCK_3GB;
	ldi R20,4
	xjmp L138
L145:
	.dbline 896
; 		 else
; 		    standard = LOCK_3GA;
	ldi R20,3
	.dbline 897
; 	  }
	.dbline 898
;    }
	xjmp L138
L137:
	.dbline 900
;    else
;    {
	.dbline 901
;       standard = UNLOCKED;
	clr R20
	.dbline 902
;    }
L138:
L136:
	.dbline 904
;    
;    return standard;
	mov R16,R20
	.dbline -2
L134:
	.dbline 0 ; func end
	xjmp pop_xgset303C
	.dbsym r standard 20 c
	.dbsym r cd 12 c
	.dbsym r input 10 c
	.dbend
; }
