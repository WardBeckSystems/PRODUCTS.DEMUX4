	.module xspi.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\xspi.c
	.dbfunc s xRWByte _xRWByte fc
;             ix -> R22
;          idata -> R20
;          odata -> R10
	.even
_xRWByte:
	xcall push_xgsetF00C
	mov R10,R16
	.dbline -1
	.dbline 7
; #include "xspi.h"
; 
; /**
;  *  single byte read/write to the fpga.
;  */
; static uint8 xRWByte(uint8 odata)
; {
	.dbline 9
;    uint8 ix;
;    uint8 idata = 0;
	clr R20
	.dbline 11
; 
;    for (ix = 0; ix < 8; ix++)
	clr R22
	xjmp L5
L2:
	.dbline 12
;    {
	.dbline 14
;       // clock out data on leading edge, MSB first
;       if ((odata & BIT7) != 0)
	sbrs R10,7
	rjmp L6
X0:
	.dbline 15
;          X_MOSI_HIGH;
	sbi 0x15,2
	xjmp L7
L6:
	.dbline 17
;       else
;          X_MOSI_LOW;
	cbi 0x15,2
L7:
	.dbline 19
; 
;       odata <<= 1;
	lsl R10
	.dbline 21
; 
; 	  wait(20);
	ldi R16,20
	ldi R17,0
	xcall _wait
	.dbline 23
; 
;       X_SCLK_HIGH;
	sbi 0x1b,4
	.dbline 25
;       
; 	  wait(40);
	ldi R16,40
	ldi R17,0
	xcall _wait
	.dbline 27
; 
; 	  X_SCLK_LOW;
	cbi 0x1b,4
	.dbline 29
; 
; 	  wait(20);
	ldi R16,20
	ldi R17,0
	xcall _wait
	.dbline 31
;       // clock in data following trailing edge, MSB first
;       idata <<= 1;
	lsl R20
	.dbline 32
;       if ((X_MISO_READ) != 0)
	sbis 0x13,3
	rjmp L8
X1:
	.dbline 33
;          idata |= 0x01;
	ori R20,1
	xjmp L9
L8:
	.dbline 35
;       else
;          idata |= 0x00;
L9:
	.dbline 36
;    }
L3:
	.dbline 11
	inc R22
L5:
	.dbline 11
	cpi R22,8
	brlo L2
X2:
	.dbline 37
;    return idata;
	mov R16,R20
	.dbline -2
L1:
	.dbline 0 ; func end
	xjmp pop_xgsetF00C
	.dbsym r ix 22 c
	.dbsym r idata 20 c
	.dbsym r odata 10 c
	.dbend
	.dbfunc s xReadWrite _xReadWrite fc
;         regval -> R10
;           data -> R10
;           addr -> R12
	.even
_xReadWrite:
	st -y,R10
	st -y,R12
	mov R10,R18
	mov R12,R16
	.dbline -1
	.dbline 44
; }
; 
; /**
;  *  single register read/write operation to the fpga.
;  */
; static uint8 xReadWrite(uint8 addr, uint8 data)
; {
	.dbline 48
;    // value stored in the register
;    uint8 regval;
; 
;    X_CS_HIGH;                     // chip select
	sbi 0x15,1
	.dbline 49
;    X_SCLK_LOW ;                   // clock to idle
	cbi 0x1b,4
	.dbline 51
; 
;    xRWByte(addr);                 // write the address
	mov R16,R12
	xcall _xRWByte
	.dbline 52
;    regval = xRWByte(data);        // write the data
	mov R16,R10
	xcall _xRWByte
	mov R10,R16
	.dbline 55
; 
;    // leave output pin in consistent state
;    X_MOSI_LOW;
	cbi 0x15,2
	.dbline 56
;    X_CS_LOW;                      // deselect
	cbi 0x15,1
	.dbline 58
; 
;    return regval;
	.dbline -2
L10:
	.dbline 0 ; func end
	ld R12,y+
	ld R10,y+
	ret
	.dbsym r regval 10 c
	.dbsym r data 10 c
	.dbsym r addr 12 c
	.dbend
	.dbfunc e xRead _xRead fc
;        address -> R20
	.even
_xRead::
	st -y,R20
	mov R20,R16
	.dbline -1
	.dbline 65
; }
; 
; /**
;  *  read an 8-bit register value from the specified address
;  */
; uint8 xRead(uint8 address)
; {
	.dbline 66
;    return xReadWrite(address | X_READ_FLAG, 0);
	clr R18
	mov R16,R20
	ori R16,128
	xcall _xReadWrite
	.dbline -2
L11:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r address 20 c
	.dbend
	.dbfunc e xWrite _xWrite fV
;         regval -> R10
;        address -> R20
	.even
_xWrite::
	st -y,R10
	st -y,R20
	mov R10,R18
	mov R20,R16
	.dbline -1
	.dbline 73
; }
; 
; /**
;  *  write an 8-bit regval to the specified address
;  */
; void xWrite(uint8 address, uint8 regval)
; {
	.dbline 74
;    xReadWrite(address & ~X_READ_FLAG, regval);
	mov R18,R10
	mov R16,R20
	andi R16,127
	xcall _xReadWrite
	.dbline -2
L12:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r regval 10 c
	.dbsym r address 20 c
	.dbend
	.dbfunc e initXSpi _initXSpi fV
	.even
_initXSpi::
	.dbline -1
	.dbline 81
; }
; 
; /**
;  *  initialize the io pins to talk to the fpga
;  */
; void  initXSpi(void)
; {
	.dbline 83
;    // init mosi, output
;    X_MOSI_LOW;
	cbi 0x15,2
	.dbline 84
;    X_MOSI_DDR |= X_MOSI_BIT;
	sbi 0x14,2
	.dbline 86
;    // init sclk, output
;    X_SCLK_LOW;
	cbi 0x1b,4
	.dbline 87
;    X_SCLK_DDR |= X_SCLK_BIT;
	sbi 0x1a,4
	.dbline 89
;    // init cs, output, active high 
;    X_CS_LOW;
	cbi 0x15,1
	.dbline 90
;    X_CS_DDR |= X_CS_BIT;
	sbi 0x14,1
	.dbline 92
;    // init miso, input
;    X_MISO_DDR &= ~X_MISO_BIT;
	cbi 0x14,3
	.dbline 94
;    //init spi reset, output
;    X_RESET_DDR |= X_RESET_BIT;
	sbi 0x14,0
	.dbline 96
;    //reset spi
;    X_RESET_ASSERT;
	cbi 0x15,0
	.dbline 97
;    wait(10);
	ldi R16,10
	ldi R17,0
	xcall _wait
	.dbline 98
;    X_RESET_CLEAR;
	sbi 0x15,0
	.dbline -2
L13:
	.dbline 0 ; func end
	ret
	.dbend
; }
; 
; 
