	.module demuxer.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\demuxer.c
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
	.dbfunc e setDmxGroupSelect _setDmxGroupSelect fV
;           mask -> R22
;            reg -> R20
;         rmwReg -> R10
;            sel -> R20
;             gr -> R12
	.even
_setDmxGroupSelect::
	xcall push_xgsetF03C
	mov R20,R18
	mov R12,R16
	.dbline -1
	.dbline 66
; }
; 
; /**
;  * set demux group 1 or 2 group selector
;  */
; void setDmxGroupSelect(uint8 gr, uint8 sel)
; {
	.dbline 71
;    uint8 reg;
;    uint8 rmwReg;
;    uint8 mask; 
; 	
;    reg = sel & 0x03;
	andi R20,3
	.dbline 73
; 	
;    if (gr == 1)
	mov R24,R12
	cpi R24,1
	brne L19
X8:
	.dbline 74
;    {
	.dbline 75
;       reg <<= DMX_GR1_SELECT;
	.dbline 76
; 	  mask = 0x03 << DMX_GR1_SELECT;
	ldi R22,3
	.dbline 77
; 	  rmwReg = xRead(X_REG_DEMUX_CTRL1);
	ldi R16,42
	xcall _xRead
	mov R10,R16
	.dbline 78
; 	  rmwReg &= ~mask;
	mov R2,R22
	com R2
	and R10,R2
	.dbline 79
; 	  rmwReg |= reg;
	or R10,R20
	.dbline 80
; 	  xWrite(X_REG_DEMUX_CTRL1, rmwReg);
	mov R18,R10
	ldi R16,42
	xcall _xWrite
	.dbline 81
;    }
	xjmp L20
L19:
	.dbline 82
;    else if (gr == 2)
	mov R24,R12
	cpi R24,2
	brne L21
X9:
	.dbline 83
;    {
	.dbline 84
;       reg <<= DMX_GR2_SELECT;
	lsl R20
	lsl R20
	.dbline 85
; 	  mask = 0x03 << DMX_GR2_SELECT;
	ldi R22,12
	.dbline 86
; 	  rmwReg = xRead(X_REG_DEMUX_CTRL1);
	ldi R16,42
	xcall _xRead
	mov R10,R16
	.dbline 87
; 	  rmwReg &= ~mask;
	mov R2,R22
	com R2
	and R10,R2
	.dbline 88
; 	  rmwReg |= reg;
	or R10,R20
	.dbline 89
; 	  xWrite(X_REG_DEMUX_CTRL1, rmwReg);
	mov R18,R10
	ldi R16,42
	xcall _xWrite
	.dbline 90
;    }
L21:
L20:
	.dbline -2
L18:
	.dbline 0 ; func end
	xjmp pop_xgsetF03C
	.dbsym r mask 22 c
	.dbsym r reg 20 c
	.dbsym r rmwReg 10 c
	.dbsym r sel 20 c
	.dbsym r gr 12 c
	.dbend
	.dbfunc e setDemuxReset _setDemuxReset fV
;         rmwReg -> R20
;             gr -> R22
	.even
_setDemuxReset::
	st -y,R20
	st -y,R22
	mov R22,R16
	.dbline -1
	.dbline 97
; }
; 
; /**
;  * assert group 1 or 2 demuxer reset
;  */
; void setDemuxReset(uint8 gr)
; {
	.dbline 98
;    uint8 rmwReg = xRead(X_REG_DEMUX_CTRL3);
	ldi R16,44
	xcall _xRead
	mov R20,R16
	.dbline 100
;    
;    if (gr == 1)
	cpi R22,1
	brne L24
X10:
	.dbline 101
;       rmwReg |= DMX_GR1_RESET;
	ori R20,1
	xjmp L25
L24:
	.dbline 102
;    else if (gr == 2)
	cpi R22,2
	brne L26
X11:
	.dbline 103
;       rmwReg |= DMX_GR2_RESET;
	ori R20,2
L26:
L25:
	.dbline 105
; 
;    xWrite(X_REG_DEMUX_CTRL3, rmwReg);   
	mov R18,R20
	ldi R16,44
	xcall _xWrite
	.dbline -2
L23:
	.dbline 0 ; func end
	ld R22,y+
	ld R20,y+
	ret
	.dbsym r rmwReg 20 c
	.dbsym r gr 22 c
	.dbend
	.dbfunc e clearDemuxReset _clearDemuxReset fV
;         rmwReg -> R20
;             gr -> R22
	.even
_clearDemuxReset::
	st -y,R20
	st -y,R22
	mov R22,R16
	.dbline -1
	.dbline 112
; }
; 
; /**
;  * clear group 1 or 2 demuxer reset
;  */
; void clearDemuxReset(uint8 gr)
; {
	.dbline 113
;    uint8 rmwReg = xRead(X_REG_DEMUX_CTRL3);
	ldi R16,44
	xcall _xRead
	mov R20,R16
	.dbline 115
;    
;    if (gr == 1)
	cpi R22,1
	brne L29
X12:
	.dbline 116
;       rmwReg &= ~DMX_GR1_RESET;
	andi R20,254
	xjmp L30
L29:
	.dbline 117
;    else if (gr == 2)
	cpi R22,2
	brne L31
X13:
	.dbline 118
;       rmwReg &= ~DMX_GR2_RESET;
	andi R20,253
L31:
L30:
	.dbline 120
; 
;    xWrite(X_REG_DEMUX_CTRL3, rmwReg);   
	mov R18,R20
	ldi R16,44
	xcall _xWrite
	.dbline -2
L28:
	.dbline 0 ; func end
	ld R22,y+
	ld R20,y+
	ret
	.dbsym r rmwReg 20 c
	.dbsym r gr 22 c
	.dbend
	.dbfunc e setSwapAes _setSwapAes fV
;         rmwReg -> R20
	.even
_setSwapAes::
	st -y,R20
	.dbline -1
	.dbline 127
; }
; 
; /**
;  * set Swap AES 
;  */
; void setSwapAes(void)
; {
	.dbline 128
;    uint8 rmwReg = xRead(X_REG_INT_AES_CTRL);
	ldi R16,46
	xcall _xRead
	mov R20,R16
	.dbline 130
;    
;    rmwReg |= SWAP_AES;   
	ori R20,1
	.dbline 131
;    xWrite(X_REG_INT_AES_CTRL,rmwReg); 
	mov R18,R20
	ldi R16,46
	xcall _xWrite
	.dbline -2
L33:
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
	.dbline 138
; }
; 
; /**
;  * clear Swap AES
;  */
; void clearSwapAes(void)
; {
	.dbline 139
;    uint8 rmwReg = xRead(X_REG_INT_AES_CTRL);
	ldi R16,46
	xcall _xRead
	mov R20,R16
	.dbline 141
;    
;    rmwReg &= ~SWAP_AES;   
	andi R20,254
	.dbline 142
;    xWrite(X_REG_INT_AES_CTRL,rmwReg); 
	mov R18,R20
	ldi R16,46
	xcall _xWrite
	.dbline -2
L34:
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
	.dbline 149
; }
; 
; /**
;  * check demux audio detect
;  */
; uint8 getAudioDetect(uint8 gr)
; {
	.dbline 150
;    uint8 reg = 0;
	clr R20
	.dbline 152
; 	
;    if (gr == 1)
	cpi R22,1
	brne L36
X14:
	.dbline 153
;    {
	.dbline 154
; 	  reg = xRead(X_REG_HD_DEMUX_STAT1);
	ldi R16,38
	xcall _xRead
	mov R20,R16
	.dbline 155
; 	  reg &= DMX_GR1_DETECTED;
	andi R20,1
	.dbline 156
;    }
	xjmp L37
L36:
	.dbline 157
;    else if (gr == 2)
	cpi R22,2
	brne L38
X15:
	.dbline 158
;    {
	.dbline 159
; 	  reg = xRead(X_REG_HD_DEMUX_STAT1);
	ldi R16,38
	xcall _xRead
	mov R20,R16
	.dbline 160
; 	  reg &= DMX_GR2_DETECTED;
	andi R20,2
	.dbline 161
; 	  reg >>= 1;
	lsr R20
	.dbline 162
;    }
L38:
L37:
	.dbline 164
; 	
;    return reg;
	mov R16,R20
	.dbline -2
L35:
	.dbline 0 ; func end
	ld R22,y+
	ld R20,y+
	ret
	.dbsym r reg 20 c
	.dbsym r gr 22 c
	.dbend
	.dbfunc e setAesGenReset _setAesGenReset fV
;         rmwReg -> R20
;             gr -> R22
	.even
_setAesGenReset::
	st -y,R20
	st -y,R22
	mov R22,R16
	.dbline -1
	.dbline 170
; }
; 
; /**
;  */
; void setAesGenReset(uint8 gr)
; {
	.dbline 171
;    uint8 rmwReg = xRead(X_REG_INT_AES_CTRL);
	ldi R16,46
	xcall _xRead
	mov R20,R16
	.dbline 173
;    
;    if (gr == 1)
	cpi R22,1
	brne L41
X16:
	.dbline 174
;       rmwReg |= RST_GR1_AES;
	ori R20,2
	xjmp L42
L41:
	.dbline 175
;    else if (gr == 2)   
	cpi R22,2
	brne L43
X17:
	.dbline 176
;       rmwReg |= RST_GR2_AES;
	ori R20,4
L43:
L42:
	.dbline 178
; 
;    xWrite(X_REG_INT_AES_CTRL,rmwReg); 
	mov R18,R20
	ldi R16,46
	xcall _xWrite
	.dbline -2
L40:
	.dbline 0 ; func end
	ld R22,y+
	ld R20,y+
	ret
	.dbsym r rmwReg 20 c
	.dbsym r gr 22 c
	.dbend
	.dbfunc e clearAesGenReset _clearAesGenReset fV
;         rmwReg -> R20
;             gr -> R22
	.even
_clearAesGenReset::
	st -y,R20
	st -y,R22
	mov R22,R16
	.dbline -1
	.dbline 184
; }
; 
; /**
;  */
; void clearAesGenReset(uint8 gr)
; {
	.dbline 185
;    uint8 rmwReg = xRead(X_REG_INT_AES_CTRL);
	ldi R16,46
	xcall _xRead
	mov R20,R16
	.dbline 187
;    
;    if (gr == 1)
	cpi R22,1
	brne L46
X18:
	.dbline 188
;       rmwReg &= ~RST_GR1_AES;
	andi R20,253
	xjmp L47
L46:
	.dbline 189
;    else if (gr == 2)   
	cpi R22,2
	brne L48
X19:
	.dbline 190
;       rmwReg &= ~RST_GR2_AES;
	andi R20,251
L48:
L47:
	.dbline 192
; 
;    xWrite(X_REG_INT_AES_CTRL,rmwReg); 
	mov R18,R20
	ldi R16,46
	xcall _xWrite
	.dbline -2
L45:
	.dbline 0 ; func end
	ld R22,y+
	ld R20,y+
	ret
	.dbsym r rmwReg 20 c
	.dbsym r gr 22 c
	.dbend
	.dbfunc e setSwapAes2 _setSwapAes2 fV
;         rmwReg -> R20
	.even
_setSwapAes2::
	st -y,R20
	.dbline -1
	.dbline 200
; }
; 
; //SA-Add Start
; /**
;  * set Swap AES 
;  */
; void setSwapAes2(void)
; {
	.dbline 201
;    uint8 rmwReg = xRead(X_REG_INT_AES_CTRL);
	ldi R16,46
	xcall _xRead
	mov R20,R16
	.dbline 203
;    
;    rmwReg |= SWAP_AES2;   
	ori R20,8
	.dbline 204
;    xWrite(X_REG_INT_AES_CTRL,rmwReg); 
	mov R18,R20
	ldi R16,46
	xcall _xWrite
	.dbline -2
L50:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r rmwReg 20 c
	.dbend
	.dbfunc e clearSwapAes2 _clearSwapAes2 fV
;         rmwReg -> R20
	.even
_clearSwapAes2::
	st -y,R20
	.dbline -1
	.dbline 211
; }
; 
; /**
;  * clear Swap AES
;  */
; void clearSwapAes2(void)
; {
	.dbline 212
;    uint8 rmwReg = xRead(X_REG_INT_AES_CTRL);
	ldi R16,46
	xcall _xRead
	mov R20,R16
	.dbline 214
;    
;    rmwReg &= ~SWAP_AES2;   
	andi R20,247
	.dbline 215
;    xWrite(X_REG_INT_AES_CTRL,rmwReg); 
	mov R18,R20
	ldi R16,46
	xcall _xWrite
	.dbline -2
L51:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r rmwReg 20 c
	.dbend
; }
; //SA-Add End
