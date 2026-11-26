	.module demuxer.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\V010000\demuxer.c
	.dbfunc e getHdChannelActive _getHdChannelActive fc
;            reg -> R20
;             gr -> R22
	.even
_getHdChannelActive::
	xcall push_xgsetF00C
	mov R22,R16
	.dbline -1
	.dbline 7
; #include "demuxer.h"
; 
; /**
;  * check hd group 1 to 8 channel active
;  */
; uint8 getHdChannelActive(uint8 gr)
; {
	.dbline 8
;    uint8 reg = 0;
	clr R20
	.dbline 10
; 	
;    if (gr == 1)
	cpi R22,1
	brne L2
X0:
	.dbline 11
;    {
	.dbline 12
; 	  reg = xRead(X_REG_HD_DEMUX_STAT1);
	ldi R16,38
	xcall _xRead
	mov R20,R16
	.dbline 13
; 	  reg >>= HD_GR1_ACTIVE_CHAN;
	.dbline 14
; 	  reg &= 0x0F;
	andi R20,15
	.dbline 15
;    }
	xjmp L3
L2:
	.dbline 16
;    else if (gr == 2)
	cpi R22,2
	brne L4
X1:
	.dbline 17
;    {
	.dbline 18
; 	  reg = xRead(X_REG_HD_DEMUX_STAT1);
	ldi R16,38
	xcall _xRead
	mov R20,R16
	.dbline 19
; 	  reg >>= HD_GR2_ACTIVE_CHAN;
	mov R24,R20
	swap R24
	andi R24,#0x0F
	mov R20,R24
	.dbline 20
; 	  reg &= 0x0F;
	andi R20,15
	.dbline 21
;    }
	xjmp L5
L4:
	.dbline 22
;    else if (gr == 3)
	cpi R22,3
	brne L6
X2:
	.dbline 23
;    {
	.dbline 24
; 	  reg = xRead(X_REG_HD_DEMUX_STAT2);
	ldi R16,39
	xcall _xRead
	mov R10,R16
	mov R20,R10
	.dbline 25
; 	  reg >>= HD_GR3_ACTIVE_CHAN;
	.dbline 26
; 	  reg &= 0x0F;
	andi R20,15
	.dbline 27
;    }
	xjmp L7
L6:
	.dbline 28
;    else if (gr == 4)
	cpi R22,4
	brne L8
X3:
	.dbline 29
;    {
	.dbline 30
; 	  reg = xRead(X_REG_HD_DEMUX_STAT2);
	ldi R16,39
	xcall _xRead
	mov R10,R16
	mov R20,R10
	.dbline 31
; 	  reg >>= HD_GR4_ACTIVE_CHAN;
	mov R24,R20
	swap R24
	andi R24,#0x0F
	mov R20,R24
	.dbline 32
; 	  reg &= 0x0F;
	andi R20,15
	.dbline 33
;    }
	xjmp L9
L8:
	.dbline 34
;    else if (gr == 5)
	cpi R22,5
	brne L10
X4:
	.dbline 35
;    {
	.dbline 36
; 	  reg = xRead(X_REG_HD_DEMUX_STAT3);
	ldi R16,40
	xcall _xRead
	mov R10,R16
	mov R20,R10
	.dbline 37
; 	  reg >>= HD_GR5_ACTIVE_CHAN;
	.dbline 38
; 	  reg &= 0x0F;
	andi R20,15
	.dbline 39
;    }
	xjmp L11
L10:
	.dbline 40
;    else if (gr == 6)
	cpi R22,6
	brne L12
X5:
	.dbline 41
;    {
	.dbline 42
; 	  reg = xRead(X_REG_HD_DEMUX_STAT3);
	ldi R16,40
	xcall _xRead
	mov R10,R16
	mov R20,R10
	.dbline 43
; 	  reg >>= HD_GR6_ACTIVE_CHAN;
	mov R24,R20
	swap R24
	andi R24,#0x0F
	mov R20,R24
	.dbline 44
; 	  reg &= 0x0F;
	andi R20,15
	.dbline 45
;    }
	xjmp L13
L12:
	.dbline 46
;    else if (gr == 7)
	cpi R22,7
	brne L14
X6:
	.dbline 47
;    {
	.dbline 48
; 	  reg = xRead(X_REG_HD_DEMUX_STAT4);
	ldi R16,41
	xcall _xRead
	mov R10,R16
	mov R20,R10
	.dbline 49
; 	  reg >>= HD_GR7_ACTIVE_CHAN;
	.dbline 50
; 	  reg &= 0x0F;
	andi R20,15
	.dbline 51
;    }
	xjmp L15
L14:
	.dbline 52
;    else if (gr == 8)
	cpi R22,8
	brne L16
X7:
	.dbline 53
;    {
	.dbline 54
; 	  reg = xRead(X_REG_HD_DEMUX_STAT4);
	ldi R16,41
	xcall _xRead
	mov R10,R16
	mov R20,R10
	.dbline 55
; 	  reg >>= HD_GR8_ACTIVE_CHAN;
	mov R24,R20
	swap R24
	andi R24,#0x0F
	mov R20,R24
	.dbline 56
; 	  reg &= 0x0F;
	andi R20,15
	.dbline 57
;    }
L16:
L15:
L13:
L11:
L9:
L7:
L5:
L3:
	.dbline 59
; 	
;    return reg;
	mov R16,R20
	.dbline -2
L1:
	.dbline 0 ; func end
	xjmp pop_xgsetF00C
	.dbsym r reg 20 c
	.dbsym r gr 22 c
	.dbend
	.dbfunc e setHdGroupSelect _setHdGroupSelect fV
;           mask -> R22
;            reg -> R20
;         rmwReg -> R10
;            sel -> y+14
;             gr -> R12
;          input -> y+10
	.even
_setHdGroupSelect::
	xcall push_arg4
	xcall push_xgsetF0FC
	mov R12,R18
	.dbline -1
	.dbline 66
; }
; 
; /**
;  * set hd group 1 to 8 group selector
;  */
; void setHdGroupSelect(uint8 input, uint8 gr, uint8 sel)
; {
	.dbline 71
;    uint8 reg;
;    uint8 rmwReg;
;    uint8 mask; 
; 	
;    reg = sel & 0x03;
	ldd R20,y+14
	andi R20,3
	.dbline 73
; 	
;    if (input == RX1)
	ldd R0,y+10
	tst R0
	breq X18
	xjmp L19
X18:
X8:
	.dbline 74
;    {
	.dbline 75
;       if (gr == 1)
	mov R24,R12
	cpi R24,1
	brne L21
X9:
	.dbline 76
;       {
	.dbline 77
;          reg <<= HD_GR1_SELECT;
	.dbline 78
; 	  	 mask = 0x03 << HD_GR1_SELECT;
	ldi R22,3
	.dbline 79
; 	  	 rmwReg = xRead(X_REG_DEMUX_CTRL1);
	ldi R16,42
	xcall _xRead
	mov R10,R16
	.dbline 80
; 	  	 rmwReg &= ~mask;
	mov R2,R22
	com R2
	and R10,R2
	.dbline 81
; 	  	 rmwReg |= reg;
	or R10,R20
	.dbline 82
; 	  	 xWrite(X_REG_DEMUX_CTRL1, rmwReg);
	mov R18,R10
	ldi R16,42
	xcall _xWrite
	.dbline 83
;       }
	xjmp L20
L21:
	.dbline 84
;    	  else if (gr == 2)
	mov R24,R12
	cpi R24,2
	brne L23
X10:
	.dbline 85
;    	  {
	.dbline 86
;          reg <<= HD_GR2_SELECT;
	lsl R20
	lsl R20
	.dbline 87
; 	  	 mask = 0x03 << HD_GR2_SELECT;
	ldi R22,12
	.dbline 88
; 	  	 rmwReg = xRead(X_REG_DEMUX_CTRL1);
	ldi R16,42
	xcall _xRead
	mov R10,R16
	.dbline 89
; 	  	 rmwReg &= ~mask;
	mov R2,R22
	com R2
	and R10,R2
	.dbline 90
; 	  	 rmwReg |= reg;
	or R10,R20
	.dbline 91
; 	  	 xWrite(X_REG_DEMUX_CTRL1, rmwReg);
	mov R18,R10
	ldi R16,42
	xcall _xWrite
	.dbline 92
;       }
	xjmp L20
L23:
	.dbline 93
;    	  else if (gr == 3)
	mov R24,R12
	cpi R24,3
	brne L25
X11:
	.dbline 94
;   	  {
	.dbline 95
; 	     reg <<= HD_GR3_SELECT;
	mov R24,R20
	andi R24,#0x0F
	swap R24
	mov R20,R24
	.dbline 96
; 	  	 mask = 0x03 << HD_GR3_SELECT;
	ldi R22,48
	.dbline 97
; 	  	 rmwReg = xRead(X_REG_DEMUX_CTRL1);
	ldi R16,42
	xcall _xRead
	mov R14,R16
	mov R10,R14
	.dbline 98
; 	  	 rmwReg &= ~mask;
	mov R2,R22
	com R2
	and R10,R2
	.dbline 99
; 	  	 rmwReg |= reg;
	or R10,R20
	.dbline 100
; 	  	 xWrite(X_REG_DEMUX_CTRL1, rmwReg);
	mov R18,R10
	ldi R16,42
	xcall _xWrite
	.dbline 101
;       }
	xjmp L20
L25:
	.dbline 102
;    	  else if (gr == 4)
	mov R24,R12
	cpi R24,4
	breq X19
	xjmp L20
X19:
X12:
	.dbline 103
;   	  {
	.dbline 104
; 	     reg <<= HD_GR4_SELECT;
	lsl R20
	lsl R20
	lsl R20
	lsl R20
	lsl R20
	lsl R20
	.dbline 105
; 	  	 mask = 0x03 << HD_GR4_SELECT;
	ldi R22,192
	.dbline 106
; 	  	 rmwReg = xRead(X_REG_DEMUX_CTRL1);
	ldi R16,42
	xcall _xRead
	mov R14,R16
	mov R10,R14
	.dbline 107
; 	  	 rmwReg &= ~mask;
	mov R2,R22
	com R2
	and R10,R2
	.dbline 108
; 	  	 rmwReg |= reg;
	or R10,R20
	.dbline 109
; 	  	 xWrite(X_REG_DEMUX_CTRL1, rmwReg);
	mov R18,R10
	ldi R16,42
	xcall _xWrite
	.dbline 110
;       }
	.dbline 111
;    }
	xjmp L20
L19:
	.dbline 112
;    else if (input == RX2)
	ldd R24,y+10
	cpi R24,1
	breq X20
	xjmp L29
X20:
X13:
	.dbline 113
;    {	  
	.dbline 114
;       if (gr == 1)
	mov R24,R12
	cpi R24,1
	brne L31
X14:
	.dbline 115
;    	  {
	.dbline 116
; 	     reg <<= HD_GR5_SELECT;
	.dbline 117
; 	  	 mask = 0x03 << HD_GR5_SELECT;
	ldi R22,3
	.dbline 118
; 	  	 rmwReg = xRead(X_REG_HD_DEMUX_CTRL2);
	ldi R16,43
	xcall _xRead
	mov R14,R16
	mov R10,R14
	.dbline 119
; 	 	 rmwReg &= ~mask;
	mov R2,R22
	com R2
	and R10,R2
	.dbline 120
; 	  	 rmwReg |= reg;
	or R10,R20
	.dbline 121
; 	  	 xWrite(X_REG_HD_DEMUX_CTRL2, rmwReg);
	mov R18,R10
	ldi R16,43
	xcall _xWrite
	.dbline 122
;       }
	xjmp L32
L31:
	.dbline 123
;    	  else if (gr == 2)
	mov R24,R12
	cpi R24,2
	brne L33
X15:
	.dbline 124
;    	  {
	.dbline 125
; 	     reg <<= HD_GR6_SELECT;
	lsl R20
	lsl R20
	.dbline 126
; 	  	 mask = 0x03 << HD_GR6_SELECT;
	ldi R22,12
	.dbline 127
; 	  	 rmwReg = xRead(X_REG_HD_DEMUX_CTRL2);
	ldi R16,43
	xcall _xRead
	mov R14,R16
	mov R10,R14
	.dbline 128
; 	  	 rmwReg &= ~mask;
	mov R2,R22
	com R2
	and R10,R2
	.dbline 129
; 	  	 rmwReg |= reg;
	or R10,R20
	.dbline 130
; 	  	 xWrite(X_REG_HD_DEMUX_CTRL2, rmwReg);
	mov R18,R10
	ldi R16,43
	xcall _xWrite
	.dbline 131
;       }
	xjmp L34
L33:
	.dbline 132
;    	  else if (gr == 3)
	mov R24,R12
	cpi R24,3
	brne L35
X16:
	.dbline 133
;       {
	.dbline 134
; 	     reg <<= HD_GR7_SELECT;
	mov R24,R20
	andi R24,#0x0F
	swap R24
	mov R20,R24
	.dbline 135
; 	  	 mask = 0x03 << HD_GR7_SELECT;
	ldi R22,48
	.dbline 136
; 	  	 rmwReg = xRead(X_REG_HD_DEMUX_CTRL2);
	ldi R16,43
	xcall _xRead
	mov R14,R16
	mov R10,R14
	.dbline 137
; 	  	 rmwReg &= ~mask;
	mov R2,R22
	com R2
	and R10,R2
	.dbline 138
; 	  	 rmwReg |= reg;
	or R10,R20
	.dbline 139
; 	  	 xWrite(X_REG_HD_DEMUX_CTRL2, rmwReg);
	mov R18,R10
	ldi R16,43
	xcall _xWrite
	.dbline 140
;       }
	xjmp L36
L35:
	.dbline 141
;    	  else if (gr == 4)
	mov R24,R12
	cpi R24,4
	brne L37
X17:
	.dbline 142
;    	  {
	.dbline 143
; 	     reg <<= HD_GR8_SELECT;
	lsl R20
	lsl R20
	lsl R20
	lsl R20
	lsl R20
	lsl R20
	.dbline 144
; 	  	 mask = 0x03 << HD_GR8_SELECT;
	ldi R22,192
	.dbline 145
; 	  	 rmwReg = xRead(X_REG_HD_DEMUX_CTRL2);
	ldi R16,43
	xcall _xRead
	mov R12,R16
	mov R10,R12
	.dbline 146
; 	  	 rmwReg &= ~mask;
	mov R2,R22
	com R2
	and R10,R2
	.dbline 147
; 	  	 rmwReg |= reg;
	or R10,R20
	.dbline 148
; 	 	 xWrite(X_REG_HD_DEMUX_CTRL2, rmwReg);
	mov R18,R10
	ldi R16,43
	xcall _xWrite
	.dbline 149
;       }
L37:
L36:
L34:
L32:
	.dbline 150
;    }	  
L29:
L20:
	.dbline -2
L18:
	.dbline 0 ; func end
	xcall pop_xgsetF0FC
	adiw R28,4
	ret
	.dbsym r mask 22 c
	.dbsym r reg 20 c
	.dbsym r rmwReg 10 c
	.dbsym l sel 14 c
	.dbsym r gr 12 c
	.dbsym l input 10 c
	.dbend
	.dbfunc e setHdDemuxReset _setHdDemuxReset fV
;         rmwReg -> R20
;             gr -> R22
;          input -> R10
	.even
_setHdDemuxReset::
	xcall push_xgsetF00C
	mov R22,R18
	mov R10,R16
	.dbline -1
	.dbline 157
; }
; 
; /**
;  * assert hd group 1 to 8 demuxer reset
;  */
; void setHdDemuxReset(uint8 input, uint8 gr)
; {
	.dbline 158
;    uint8 rmwReg = xRead(X_REG_DEMUX_CTRL3);
	ldi R16,44
	xcall _xRead
	mov R20,R16
	.dbline 160
;    
;    if (input == RX1)
	tst R10
	brne L40
X21:
	.dbline 161
;    {
	.dbline 162
;       if (gr == 1)
	cpi R22,1
	brne L42
X22:
	.dbline 163
;          rmwReg |= HD_GR1_RESET;
	ori R20,1
	xjmp L41
L42:
	.dbline 164
;       else if (gr == 2)
	cpi R22,2
	brne L44
X23:
	.dbline 165
;          rmwReg |= HD_GR2_RESET;
	ori R20,2
	xjmp L41
L44:
	.dbline 166
;       else if (gr == 3)
	cpi R22,3
	brne L46
X24:
	.dbline 167
;          rmwReg |= HD_GR3_RESET;
	ori R20,4
	xjmp L41
L46:
	.dbline 168
;       else if (gr == 4)
	cpi R22,4
	brne L41
X25:
	.dbline 169
;          rmwReg |= HD_GR4_RESET;
	ori R20,8
	.dbline 170
;    }
	xjmp L41
L40:
	.dbline 171
;    else if (input == RX2)
	mov R24,R10
	cpi R24,1
	brne L50
X26:
	.dbline 172
;    {		 
	.dbline 173
;       if (gr == 1)
	cpi R22,1
	brne L52
X27:
	.dbline 174
;          rmwReg |= HD_GR5_RESET;
	ori R20,16
	xjmp L53
L52:
	.dbline 175
;       else if (gr == 2)
	cpi R22,2
	brne L54
X28:
	.dbline 176
;          rmwReg |= HD_GR6_RESET;
	ori R20,32
	xjmp L55
L54:
	.dbline 177
;       else if (gr == 3)
	cpi R22,3
	brne L56
X29:
	.dbline 178
;          rmwReg |= HD_GR7_RESET;
	ori R20,64
	xjmp L57
L56:
	.dbline 179
;       else if (gr == 4)
	cpi R22,4
	brne L58
X30:
	.dbline 180
;          rmwReg |= HD_GR8_RESET;
	ori R20,128
L58:
L57:
L55:
L53:
	.dbline 181
;    }
L50:
L41:
	.dbline 182
;    xWrite(X_REG_DEMUX_CTRL3, rmwReg);   
	mov R18,R20
	ldi R16,44
	xcall _xWrite
	.dbline -2
L39:
	.dbline 0 ; func end
	xjmp pop_xgsetF00C
	.dbsym r rmwReg 20 c
	.dbsym r gr 22 c
	.dbsym r input 10 c
	.dbend
	.dbfunc e clearHdDemuxReset _clearHdDemuxReset fV
;         rmwReg -> R20
;             gr -> R22
;          input -> R10
	.even
_clearHdDemuxReset::
	xcall push_xgsetF00C
	mov R22,R18
	mov R10,R16
	.dbline -1
	.dbline 189
; }
; 
; /**
;  * clear hd group 1 to 8 demuxer reset
;  */
; void clearHdDemuxReset(uint8 input, uint8 gr)
; {
	.dbline 190
;    uint8 rmwReg = xRead(X_REG_DEMUX_CTRL3);
	ldi R16,44
	xcall _xRead
	mov R20,R16
	.dbline 192
;    
;    if (input == RX1)
	tst R10
	brne L61
X31:
	.dbline 193
;    {
	.dbline 194
;       if (gr == 1)
	cpi R22,1
	brne L63
X32:
	.dbline 195
;          rmwReg &= ~HD_GR1_RESET;
	andi R20,254
	xjmp L62
L63:
	.dbline 196
;       else if (gr == 2)
	cpi R22,2
	brne L65
X33:
	.dbline 197
;          rmwReg &= ~HD_GR2_RESET;
	andi R20,253
	xjmp L62
L65:
	.dbline 198
;       else if (gr == 3)
	cpi R22,3
	brne L67
X34:
	.dbline 199
;          rmwReg &= ~HD_GR3_RESET;
	andi R20,251
	xjmp L62
L67:
	.dbline 200
;       else if (gr == 4)
	cpi R22,4
	brne L62
X35:
	.dbline 201
;          rmwReg &= ~HD_GR4_RESET;
	andi R20,247
	.dbline 202
;    }
	xjmp L62
L61:
	.dbline 203
;    else if (input == RX2)
	mov R24,R10
	cpi R24,1
	brne L71
X36:
	.dbline 204
;    {		 
	.dbline 205
;       if (gr == 1)
	cpi R22,1
	brne L73
X37:
	.dbline 206
;          rmwReg &= ~HD_GR5_RESET;
	andi R20,239
	xjmp L74
L73:
	.dbline 207
;       else if (gr == 2)
	cpi R22,2
	brne L75
X38:
	.dbline 208
;          rmwReg &= ~HD_GR6_RESET;
	andi R20,223
	xjmp L76
L75:
	.dbline 209
;       else if (gr == 3)
	cpi R22,3
	brne L77
X39:
	.dbline 210
;          rmwReg &= ~HD_GR7_RESET;
	andi R20,191
	xjmp L78
L77:
	.dbline 211
;       else if (gr == 4)
	cpi R22,4
	brne L79
X40:
	.dbline 212
;          rmwReg &= ~HD_GR8_RESET;
	andi R20,127
L79:
L78:
L76:
L74:
	.dbline 213
;    }
L71:
L62:
	.dbline 214
;    xWrite(X_REG_DEMUX_CTRL3, rmwReg);   
	mov R18,R20
	ldi R16,44
	xcall _xWrite
	.dbline -2
L60:
	.dbline 0 ; func end
	xjmp pop_xgsetF00C
	.dbsym r rmwReg 20 c
	.dbsym r gr 22 c
	.dbsym r input 10 c
	.dbend
	.dbfunc e setSwapAes _setSwapAes fV
;         rmwReg -> R20
	.even
_setSwapAes::
	st -y,R20
	.dbline -1
	.dbline 221
; }
; 
; /**
;  * set Swap AES 
;  */
; void setSwapAes(void)
; {
	.dbline 222
;    uint8 rmwReg = xRead(X_REG_INT_AES_CTRL);
	ldi R16,46
	xcall _xRead
	mov R20,R16
	.dbline 224
;    
;    rmwReg |= SWAP_AES;   
	ori R20,1
	.dbline 225
;    xWrite(X_REG_INT_AES_CTRL,rmwReg); 
	mov R18,R20
	ldi R16,46
	xcall _xWrite
	.dbline -2
L81:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r rmwReg 20 c
	.dbend
	.dbfunc e clearSwapAes _clearSwapAes fV
;         rmwReg -> R20
	.even
_clearSwapAes::
	st -y,R20
	.dbline -1
	.dbline 232
; }
; 
; /**
;  * clear Swap AES
;  */
; void clearSwapAes(void)
; {
	.dbline 233
;    uint8 rmwReg = xRead(X_REG_INT_AES_CTRL);
	ldi R16,46
	xcall _xRead
	mov R20,R16
	.dbline 235
;    
;    rmwReg &= ~SWAP_AES;   
	andi R20,254
	.dbline 236
;    xWrite(X_REG_INT_AES_CTRL,rmwReg); 
	mov R18,R20
	ldi R16,46
	xcall _xWrite
	.dbline -2
L82:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r rmwReg 20 c
	.dbend
	.dbfunc e getAudioDetect _getAudioDetect fc
;            reg -> R20
;             gr -> R22
	.even
_getAudioDetect::
	st -y,R20
	st -y,R22
	mov R22,R16
	.dbline -1
	.dbline 243
; }
; 
; /**
;  * check demux audio detect
;  */
; uint8 getAudioDetect(uint8 gr)
; {
	.dbline 244
;    uint8 reg = 0;
	clr R20
	.dbline 246
; 	
;    if (gr == 1)
	cpi R22,1
	brne L84
X41:
	.dbline 247
;    {
	.dbline 248
; 	  reg = xRead(X_REG_HD_DEMUX_STAT1);
	ldi R16,38
	xcall _xRead
	mov R20,R16
	.dbline 249
; 	  reg &= BIT0;
	andi R20,1
	.dbline 250
;    }
	xjmp L85
L84:
	.dbline 251
;    else if (gr == 2)
	cpi R22,2
	brne L86
X42:
	.dbline 252
;    {
	.dbline 253
; 	  reg = xRead(X_REG_HD_DEMUX_STAT1);
	ldi R16,38
	xcall _xRead
	mov R20,R16
	.dbline 254
; 	  reg &= BIT1;
	andi R20,2
	.dbline 255
; 	  reg >>= 1;
	lsr R20
	.dbline 256
;    }
L86:
L85:
	.dbline 258
; 	
;    return reg;
	mov R16,R20
	.dbline -2
L83:
	.dbline 0 ; func end
	ld R22,y+
	ld R20,y+
	ret
	.dbsym r reg 20 c
	.dbsym r gr 22 c
	.dbend
; }
