	.module xspi.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\MLC8\Software\atmel\v205\xspi.c
	.dbfunc s wait _wait fV
;          delay -> R16,R17
	.even
_wait:
	.dbline -1
	.dbline 7
; #include "xspi.h"
; 
; /**
;  * wait for some time
;  */
; static void wait(uint16 delay)
; {
	xjmp L3
L2:
	.dbline 9
;    while(delay)
;    {
	.dbline 10
;       WDR();
	wdr
	.dbline 11
; 	  delay--;
	subi R16,1
	sbci R17,0
	.dbline 12
;    }
L3:
	.dbline 8
	cpi R16,0
	cpc R16,R17
	brne L2
X0:
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbsym r delay 16 i
	.dbend
	.dbfunc s xRWByte _xRWByte fc
;             ix -> R22
;          idata -> R20
;          odata -> R10
	.even
_xRWByte:
	xcall push_xgsetF00C
	mov R10,R16
	.dbline -1
	.dbline 19
; }
; 
; /**
;  *  single byte read/write to the fpga.
;  */
; static uint8 xRWByte(uint8 odata)
; {
	.dbline 21
;    uint8 ix;
;    uint8 idata = 0;
	clr R20
	.dbline 23
; 
;    for (ix = 0; ix < 8; ix++)
	clr R22
	xjmp L9
L6:
	.dbline 24
;    {
	.dbline 26
;       // clock out data on leading edge, MSB first
;       if ((odata & BIT7) != 0)
	sbrs R10,7
	rjmp L10
X1:
	.dbline 27
;          X_MOSI_HIGH;
	sbi 0x18,6
	xjmp L11
L10:
	.dbline 29
;       else
;          X_MOSI_LOW;
	cbi 0x18,6
L11:
	.dbline 31
; 
;       odata <<= 1;
	lsl R10
	.dbline 34
; 
; //Ali-Rem	  wait(20);
; 	  wait(2); //Ali-Add
	ldi R16,2
	ldi R17,0
	xcall _wait
	.dbline 36
; 
;       X_SCLK_HIGH;
	sbi 0x18,5
	.dbline 39
;       
; //Ali-Rem	  wait(40);
; 	  wait(4); //Ali-Add
	ldi R16,4
	ldi R17,0
	xcall _wait
	.dbline 41
; 
; 	  X_SCLK_LOW;
	cbi 0x18,5
	.dbline 44
; 
; //Ali-Rem	  wait(20);
; 	  wait(2); //Ali-Add
	ldi R16,2
	ldi R17,0
	xcall _wait
	.dbline 46
;       // clock in data following trailing edge, MSB first
;       idata <<= 1;
	lsl R20
	.dbline 47
;       if ((X_MISO_READ) != 0)
	sbis 0x16,3
	rjmp L12
X2:
	.dbline 48
;          idata |= 0x01;
	ori R20,1
	xjmp L13
L12:
	.dbline 50
;       else
;          idata |= 0x00;
L13:
	.dbline 51
;    }
L7:
	.dbline 23
	inc R22
L9:
	.dbline 23
	cpi R22,8
	brlo L6
X3:
	.dbline 52
;    return idata;
	mov R16,R20
	.dbline -2
L5:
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
	.dbline 59
; }
; 
; /**
;  *  single register read/write operation to the fpga.
;  */
; static uint8 xReadWrite(uint8 addr, uint8 data)
; {
	.dbline 63
;    // value stored in the register
;    uint8 regval;
; 
;    X_CS_HIGH;                     // chip select
	sbi 0x18,7
	.dbline 64
;    X_SCLK_LOW ;                   // clock to idle
	cbi 0x18,5
	.dbline 66
; 
;    xRWByte(addr);                 // write the address
	mov R16,R12
	xcall _xRWByte
	.dbline 67
;    regval = xRWByte(data);        // write the data
	mov R16,R10
	xcall _xRWByte
	mov R10,R16
	.dbline 70
; 
;    // leave output pin in consistent state
;    X_MOSI_LOW;
	cbi 0x18,6
	.dbline 71
;    X_CS_LOW;                      // deselect
	cbi 0x18,7
	.dbline 73
; 
;    return regval;
	.dbline -2
L14:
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
	.dbline 80
; }
; 
; /**
;  *  read an 8-bit register value from the specified address
;  */
; uint8 xRead(uint8 address)
; {
	.dbline 81
;    return xReadWrite(address | X_READ_FLAG, 0);
	clr R18
	mov R16,R20
	ori R16,128
	xcall _xReadWrite
	.dbline -2
L15:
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
	.dbline 88
; }
; 
; /**
;  *  write an 8-bit regval to the specified address
;  */
; void xWrite(uint8 address, uint8 regval)
; {
	.dbline 89
;    xReadWrite(address & ~X_READ_FLAG, regval);
	mov R18,R10
	mov R16,R20
	andi R16,127
	xcall _xReadWrite
	.dbline -2
L16:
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
	.dbline 96
; }
; 
; /**
;  *  initialize the io pins to talk to the fpga
;  */
; void  initXSpi(void)
; {
	.dbline 98
;    // init mosi, output
;    X_MOSI_LOW;
	cbi 0x18,6
	.dbline 99
;    X_MOSI_DDR |= X_MOSI_BIT;
	sbi 0x17,6
	.dbline 101
;    // init sclk, output
;    X_SCLK_LOW;
	cbi 0x18,5
	.dbline 102
;    X_SCLK_DDR |= X_SCLK_BIT;
	sbi 0x17,5
	.dbline 104
;    // init cs, output, active high 
;    X_CS_LOW;
	cbi 0x18,7
	.dbline 105
;    X_CS_DDR |= X_CS_BIT;
	sbi 0x17,7
	.dbline 107
;    // init miso, input
;    X_MISO_DDR &= ~X_MISO_BIT;
	cbi 0x17,3
	.dbline 109
;    //init spi reset, output
;    X_RESET_DDR |= X_RESET_BIT;
	sbi 0x17,4
	.dbline 111
;    //reset spi
;    X_RESET_ASSERT;
	cbi 0x18,4
	.dbline 112
;    wait(10);
	ldi R16,10
	ldi R17,0
	xcall _wait
	.dbline 113
;    X_RESET_CLEAR;
	sbi 0x18,4
	.dbline -2
L17:
	.dbline 0 ; func end
	ret
	.dbend
; }
; 
; 
