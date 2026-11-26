	.module AMS82.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\AMS82\Front\V040000\AMS82.c
	.dbfunc e port_init _port_init fV
	.even
_port_init::
	.dbline -1
	.dbline 14
; #include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
; #include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.
; #include <eeprom.h>		//The EEPROM read and write functions
; #include "AMS82.h"
; 
; void port_init(void);
; void uart0_init(void);
; void UART0_disable(void);
; void UART0_enable(void);
; void uart1_init(void);
; 
; /****************************************************************/
; void port_init(void)
; {
	.dbline 15
;  PORTA = 0x00;
	clr R2
	out 0x1b,R2
	.dbline 16
;  DDRA  = 0xFF;
	ldi R24,255
	out 0x1a,R24
	.dbline 18
;  
;  PORTB = 0xFF;
	out 0x18,R24
	.dbline 19
;  DDRB  = 0x00;
	out 0x17,R2
	.dbline 21
;  
;  PORTC = 0x00; //m103 output only
	out 0x15,R2
	.dbline 22
;  DDRC  = 0xFF;
	out 0x14,R24
	.dbline 24
;  
;  PORTD = 0x2F;
	ldi R24,47
	out 0x12,R24
	.dbline 25
;  DDRD  = 0xF0;
	ldi R24,240
	out 0x11,R24
	.dbline 27
;  
;  PORTE = 0x1F;
	ldi R24,31
	out 0x3,R24
	.dbline 28
;  DDRE  = 0xF0;
	ldi R24,240
	out 0x2,R24
	.dbline 30
;  
;  PORTF = 0xF3;
	ldi R24,243
	sts 98,R24
	.dbline 31
;  DDRF  = 0x0C;
	ldi R24,12
	sts 97,R24
	.dbline 33
;  
;  PORTG = 0x00;
	sts 101,R2
	.dbline 34
;  DDRG  = 0x1F;
	ldi R24,31
	sts 100,R24
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e uart0_init _uart0_init fV
	.even
_uart0_init::
	.dbline -1
	.dbline 44
; }
; /***************************************************************/
; //UART0 initialisation
; // desired baud rate: 9600
; // actual: baud rate:9600 (0.0%)
; // char size: 8 bit
; // parity: Disabled
; 
; void uart0_init(void)
; {
	.dbline 45
;  UCSR0B = 0x00; //disable while setting baud rate
	clr R2
	out 0xa,R2
	.dbline 46
;  UCSR0A = 0x00;
	out 0xb,R2
	.dbline 47
;  UCSR0C = 0x06;
	ldi R24,6
	sts 149,R24
	.dbline 48
;  UBRR0L = 0x1F; //set baud rate lo
	ldi R24,31
	out 0x9,R24
	.dbline 49
;  UBRR0H = 0x00; //set baud rate hi
	sts 144,R2
	.dbline 51
;  //UCSR0B = 0x18;
;  UCSR0B = 0x98;
	ldi R24,152
	out 0xa,R24
	.dbline 53
; 
;  PORTF |= 0x08; //set U15 to be TX
	lds R24,98
	ori R24,8
	sts 98,R24
	.dbline 54
;  PORTF &= ~0x04; //set U16 to be RX
	lds R24,98
	andi R24,251
	sts 98,R24
	.dbline -2
L2:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART0_disable _UART0_disable fV
	.even
_UART0_disable::
	.dbline -1
	.dbline 59
;  
; }
; 
; void UART0_disable(void)
; {
	.dbline 60
;  UCSR0B &= ~0x80;
	cbi 0xa,7
	.dbline -2
L3:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART0_enable _UART0_enable fV
	.even
_UART0_enable::
	.dbline -1
	.dbline 64
; }
; 
; void UART0_enable(void)
; {
	.dbline 65
;  UCSR0B |= 0x80;
	sbi 0xa,7
	.dbline -2
L4:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e uart1_init _uart1_init fV
	.even
_uart1_init::
	.dbline -1
	.dbline 75
; }
; /**************************************************************/
; //UART1 initialisation
; // desired baud rate:9600
; // actual baud rate:9600 (0.0%)
; // char size: 8 bit
; // parity: Disabled
; 
; void uart1_init(void)
; {
	.dbline 76
;  UCSR1B = 0x00; //disable while setting baud rate
	clr R2
	sts 154,R2
	.dbline 77
;  UCSR1A = 0x00;
	sts 155,R2
	.dbline 78
;  UCSR1C = 0x06;
	ldi R24,6
	sts 157,R24
	.dbline 79
;  UBRR1L = 0x1F; //set baud rate lo
	ldi R24,31
	sts 153,R24
	.dbline 80
;  UBRR1H = 0x00; //set baud rate hi
	sts 152,R2
	.dbline 81
;  UCSR1B = 0x18;
	ldi R24,24
	sts 154,R24
	.dbline -2
L5:
	.dbline 0 ; func end
	ret
	.dbend
;  
;  //PORTF |= 0x20; //set U22 to be TX
;  //PORTF &= ~0x10; //set U23 to be RX
;  
; }
; /**** THIS IS THE END OF THE INITIALIZATION SUBROUTINES *********/
