	.module sspi.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\sspi.c
	.dbfunc s sspiSelect _sspiSelect fV
;         device -> R10
	.even
_sspiSelect:
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 7
; #include "sspi.h"
; 
; /**
;  *  chip select is done by setting a register in the Altera FPGA
;  */
; static void sspiSelect(uint8 device)
; {
	.dbline 8
;    xWrite(X_REG_SI5324_CTRL1, device);
	mov R18,R10
	ldi R16,5
	xcall _xWrite
	.dbline -2
L1:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r device 10 c
	.dbend
	.dbfunc s sspiWriteByte _sspiWriteByte fV
;             ix -> R20
;           data -> R16
	.even
_sspiWriteByte:
	st -y,R20
	.dbline -1
	.dbline 15
; }
; 
; /**
;  *  write a byte to the selected sspi device.
;  */
; static void sspiWriteByte(uint8 data)
; {
	.dbline 19
;    uint8 ix;
; 
;    // clock in data on falling edge, MSB first
;    for (ix = 0; ix < 8; ix++)
	clr R20
	xjmp L6
L3:
	.dbline 20
;    {
	.dbline 21
;       if ((data & BIT7) != 0)
	sbrs R16,7
	rjmp L7
X0:
	.dbline 22
;          SSPI_MOSI_HIGH;
	sbi 0x15,2
	xjmp L8
L7:
	.dbline 24
;       else
;          SSPI_MOSI_LOW;
	cbi 0x15,2
L8:
	.dbline 26
; 
;       data <<= 1;
	lsl R16
	.dbline 28
; 
;       SSPI_SCLK_LOW;
	sbi 0x15,4
	.dbline 29
;       SSPI_SCLK_HIGH;
	cbi 0x15,4
	.dbline 30
;    }
L4:
	.dbline 19
	inc R20
L6:
	.dbline 19
	cpi R20,8
	brlo L3
X1:
	.dbline -2
L2:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r ix 20 c
	.dbsym r data 16 c
	.dbend
	.dbfunc s sspiReadByte _sspiReadByte fc
;             ix -> R18
;           data -> R16
	.even
_sspiReadByte:
	.dbline -1
	.dbline 37
; }
; 
; /**
;  *  read a byte from the selected sspi device.
;  */
; static uint8 sspiReadByte(void)
; {
	.dbline 39
;    uint8 ix;
;    uint8 data = 0;
	clr R16
	.dbline 41
; 
;    for (ix = 0; ix < 8; ix++)
	clr R18
	xjmp L13
L10:
	.dbline 42
;    {
	.dbline 43
;       SSPI_SCLK_LOW;
	sbi 0x15,4
	.dbline 44
;       SSPI_SCLK_HIGH;
	cbi 0x15,4
	.dbline 46
; 
;       data <<= 1;
	lsl R16
	.dbline 48
; 
;       if (SSPI_MISO_READ != 0)
	sbis 0x13,3
	rjmp L14
X2:
	.dbline 49
;          data |= 0x01;
	ori R16,1
	xjmp L15
L14:
	.dbline 51
;       else
;          data |= 0x00;
L15:
	.dbline 53
; 
;    }
L11:
	.dbline 41
	inc R18
L13:
	.dbline 41
	cpi R18,8
	brlo L10
X3:
	.dbline 54
;    return data;
	.dbline -2
L9:
	.dbline 0 ; func end
	ret
	.dbsym r ix 18 c
	.dbsym r data 16 c
	.dbend
	.dbfunc e sspiWrite _sspiWrite fV
;           data -> y+2
;           addr -> R10
;         device -> R12
	.even
_sspiWrite::
	st -y,R10
	st -y,R12
	mov R10,R18
	mov R12,R16
	.dbline -1
	.dbline 66
; }
; 
; /**
;  *  write a 8-bit word to the selected sspi device.
;  *
;  *  Params:
;  *     device - device to be selected
;  *     addr   - address on device
;  *     data   - value to be written
;  */
; void sspiWrite(uint8 device, uint8 addr, uint8 data)
; {
	.dbline 67
;    sspiSelect(device);
	mov R16,R12
	xcall _sspiSelect
	.dbline 70
; 
;    // clock idles high
;    SSPI_SCLK_HIGH;
	cbi 0x15,4
	.dbline 72
; 
;    sspiWriteByte(SSPI_SET_ADDRESS);
	clr R16
	xcall _sspiWriteByte
	.dbline 73
;    sspiWriteByte(addr);
	mov R16,R10
	xcall _sspiWriteByte
	.dbline 75
; 
;    sspiWriteByte(SSPI_WRITE);
	ldi R16,64
	xcall _sspiWriteByte
	.dbline 76
;    sspiWriteByte(data);
	ldd R16,y+2
	xcall _sspiWriteByte
	.dbline 79
; 
;    // deselect the device
;    sspiSelect(SI5324_NON);
	clr R16
	xcall _sspiSelect
	.dbline -2
L16:
	.dbline 0 ; func end
	ld R12,y+
	ld R10,y+
	ret
	.dbsym l data 2 c
	.dbsym r addr 10 c
	.dbsym r device 12 c
	.dbend
	.dbfunc e sspiRead _sspiRead fc
;           data -> R10
;           addr -> R10
;         device -> R12
	.even
_sspiRead::
	st -y,R10
	st -y,R12
	mov R10,R18
	mov R12,R16
	.dbline -1
	.dbline 93
; }
; 
; /**
;  *  read a 8-bit word from the selected sspi device.
;  *
;  *  Params:
;  *     device - device to be selected
;  *     addr   - address on device
;  *  Return:
;  *     value read from the specified device and address
;  *
;  */
; uint8 sspiRead(uint8 device, uint8 addr)
; {
	.dbline 96
;    uint8 data;
;    
;    sspiSelect(device);
	mov R16,R12
	xcall _sspiSelect
	.dbline 99
; 
;    // clock idles high
;    SSPI_SCLK_HIGH;
	cbi 0x15,4
	.dbline 101
; 
;    sspiWriteByte(SSPI_SET_ADDRESS);
	clr R16
	xcall _sspiWriteByte
	.dbline 102
;    sspiWriteByte(addr);
	mov R16,R10
	xcall _sspiWriteByte
	.dbline 104
; 
;    sspiWriteByte(SSPI_READ);
	ldi R16,128
	xcall _sspiWriteByte
	.dbline 105
;    data = sspiReadByte();
	xcall _sspiReadByte
	mov R10,R16
	.dbline 108
; 
;    // deselect the device
;    sspiSelect(SI5324_NON);
	clr R16
	xcall _sspiSelect
	.dbline 110
;    
;    return data;
	mov R16,R10
	.dbline -2
L17:
	.dbline 0 ; func end
	ld R12,y+
	ld R10,y+
	ret
	.dbsym r data 10 c
	.dbsym r addr 10 c
	.dbsym r device 12 c
	.dbend
	.dbfunc e initSSpiSclk _initSSpiSclk fV
	.even
_initSSpiSclk::
	.dbline -1
	.dbline 117
; }
; 
; /**
;  *  initialize the io pin for Si5324 spi sclk
;  */
; void  initSSpiSclk(void)
; {
	.dbline 118
;    SSPI_SCLK_LOW;
	sbi 0x15,4
	.dbline 119
;    S_SCLK_DDR |= S_SCLK_BIT;
	sbi 0x14,4
	.dbline -2
L18:
	.dbline 0 ; func end
	ret
	.dbend
; }
; 
; 
