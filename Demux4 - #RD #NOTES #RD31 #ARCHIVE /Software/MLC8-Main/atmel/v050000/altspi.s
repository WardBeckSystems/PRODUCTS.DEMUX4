	.module altspi.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\MLC8\mianboard\v050000\altspi.c
	.dbfunc s alteraRWByte _alteraRWByte fc
;           temp -> R10
;             ix -> R22
;          idata -> R20
;          odata -> R16
	.even
_alteraRWByte:
	xcall push_xgsetF00C
	.dbline -1
	.dbline 22
; /*******************************************************************************
;  * FILENAME:
;  *    altspi.c
;  *
;  * PROJECT:
;  *    M6205
;  *
;  * FILE DESCRIPTION:
;  *    Altera Serial Peripheral Interface.
;  *
;  * REVISION HISTORY:
;  *    Glenn Greig (12 August 2010)
;  *       Created.
;  ******************************************************************************/
; 
; #include "altspi.h"
; 
; /**
;  *  single byte read/write to the fpga.
;  */
; static unsigned char alteraRWByte(unsigned char odata)
; {
	.dbline 24
;    unsigned char ix;
;    unsigned char idata = 0;
	clr R20
	.dbline 27
;    unsigned char temp;
; 
;    for (ix = 0; ix < 8; ix++)
	clr R22
	xjmp L5
L2:
	.dbline 28
;    {
	.dbline 30
;       // clock out data on leading edge, MSB first
;       if ((odata & BIT7) != 0)
	sbrs R16,7
	rjmp L6
X0:
	.dbline 31
;          ALTERA_MOSI_HIGH;
	sbi 0x15,1
	xjmp L7
L6:
	.dbline 33
;       else
;          ALTERA_MOSI_LOW;
	cbi 0x15,1
L7:
	.dbline 35
; 
;       odata <<= 1;
	lsl R16
	.dbline 37
; 
;       ALTERA_SCLK_HIGH;
	sbi 0x15,0
	.dbline 38
;       ALTERA_SCLK_LOW;
	cbi 0x15,0
	.dbline 41
; 
;       // clock in data following trailing edge, MSB first
;       idata <<= 1;
	lsl R20
	.dbline 42
; 	  temp = ALTERA_MISO_READ;
	in R24,0x13
	andi R24,8
	mov R10,R24
	.dbline 44
; 	  
;       if ((ALTERA_MISO_READ) != 0)
	sbis 0x13,3
	rjmp L8
X1:
	.dbline 45
;          idata |= 0x01;
	ori R20,1
	xjmp L9
L8:
	.dbline 47
;       else
;          idata |= 0x00;
L9:
	.dbline 48
;    }
L3:
	.dbline 27
	inc R22
L5:
	.dbline 27
	cpi R22,8
	brlo L2
X2:
	.dbline 49
;    return idata;
	mov R16,R20
	.dbline -2
L1:
	.dbline 0 ; func end
	xjmp pop_xgsetF00C
	.dbsym r temp 10 c
	.dbsym r ix 22 c
	.dbsym r idata 20 c
	.dbsym r odata 16 c
	.dbend
	.dbfunc s alteraReadWrite _alteraReadWrite fc
;         regval -> R10
;           data -> R10
;           addr -> R12
	.even
_alteraReadWrite:
	st -y,R10
	st -y,R12
	mov R10,R18
	mov R12,R16
	.dbline -1
	.dbline 56
; }
; 
; /**
;  *  single register read/write operation to the fpga.
;  */
; static unsigned char alteraReadWrite(unsigned char addr, unsigned char data)
; {
	.dbline 60
;    // value stored in the register
;    unsigned char regval;
; 
;    ALTERA_CS_HIGH;                     // chip select
	sbi 0x15,2
	.dbline 61
;    ALTERA_SCLK_LOW ;                   // clock to idle
	cbi 0x15,0
	.dbline 63
; 
;    alteraRWByte(addr);                 // write the address
	mov R16,R12
	xcall _alteraRWByte
	.dbline 64
;    regval = alteraRWByte(data);        // write the data
	mov R16,R10
	xcall _alteraRWByte
	mov R10,R16
	.dbline 67
; 
;    // leave output pin in consistent state
;    ALTERA_MOSI_LOW;
	cbi 0x15,1
	.dbline 68
;    ALTERA_CS_LOW;                      // deselect
	cbi 0x15,2
	.dbline 70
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
	.dbfunc e alteraRead _alteraRead fc
;        address -> R20
	.even
_alteraRead::
	st -y,R20
	mov R20,R16
	.dbline -1
	.dbline 77
; }
; 
; /**
;  *  read an 8-bit register value from the specified address
;  */
; unsigned char alteraRead(unsigned char address)
; {
	.dbline 78
;    return alteraReadWrite(address | ALTERA_READ_FLAG, 0);
	clr R18
	mov R16,R20
	ori R16,128
	xcall _alteraReadWrite
	.dbline -2
L11:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r address 20 c
	.dbend
	.dbfunc e alteraWrite _alteraWrite fV
;         regval -> R10
;        address -> R20
	.even
_alteraWrite::
	st -y,R10
	st -y,R20
	mov R10,R18
	mov R20,R16
	.dbline -1
	.dbline 85
; }
; 
; /**
;  *  write an 8-bit regval to the specified address
;  */
; void alteraWrite(unsigned char address, unsigned char regval)
; {
	.dbline 86
;    alteraReadWrite(address & ~ALTERA_READ_FLAG, regval);
	mov R18,R10
	mov R16,R20
	andi R16,127
	xcall _alteraReadWrite
	.dbline -2
L12:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r regval 10 c
	.dbsym r address 20 c
	.dbend
	.dbfunc e alteraInitSpi _alteraInitSpi fV
	.even
_alteraInitSpi::
	.dbline -1
	.dbline 99
; }
; 
; /******************************************************************************/
; /*  initialize the io pins to talk to the altera
; /*
; /*			   portc0 = spicntrl_sclk
; /*			   portc1 = spicntrl serial data to fpga
; /*			   portc2 = spicntrl_cs
; /*			   portc3 = spicntrl serial data from fpga
; /*
; /******************************************************************************/
; void  alteraInitSpi(void)
; {
	.dbline 102
;  
;    // serial data out on PD0
;    PORTC &= ~BIT1;
	cbi 0x15,1
	.dbline 103
;    DDRC |= BIT1;
	sbi 0x14,1
	.dbline 105
;    // SCLK on PE5
;    PORTC &= ~BIT0;
	cbi 0x15,0
	.dbline 106
;    DDRC |= BIT0;
	sbi 0x14,0
	.dbline 108
;    // CS on PE7, active high 
;    PORTC &= ~BIT2;
	cbi 0x15,2
	.dbline 109
;    DDRC |= BIT2;
	sbi 0x14,2
	.dbline 111
;    // SERIAL DATA FROM FPGA
;    PORTC &= ~BIT3;
	cbi 0x15,3
	.dbline 112
;    DDRC &= ~BIT3;
	cbi 0x14,3
	.dbline -2
L13:
	.dbline 0 ; func end
	ret
	.dbend
;    
;    
; }
; 
; 
