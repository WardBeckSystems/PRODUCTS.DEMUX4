	.module SIEMENS8-3.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\AMS82\Front\V030001\SIEMENS8-3.c
	.dbfunc e SIEMENS8_lcd_initialization _SIEMENS8_lcd_initialization fV
	.even
_SIEMENS8_lcd_initialization::
	.dbline -1
	.dbline 45
; #include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
; #include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.
; #include <eeprom.h>		//The EEPROM read and write functions
; 
; #define DISPLAY_MASK		 0xF8
; 
; #define UDC1						0x10
; #define UDC2						0x18
; #define UDC3						0x1C
; #define UDC4						0x1E
; #define UDC5						0x1F
; 
; #define SIEMENS_FLASH				PORTD |= 0x80
; #define SIEMENS_RESET				PORTD |= 0x40
; #define SIEMENS_WRITE				PORTE |= 0x40
; #define SIEMENS_READ				PORTE |= 0x80
; #define NOT_SIEMENS_WRITE			PORTE &= ~0x40
; #define NOT_SIEMENS_RESET			PORTD &= ~0x40
; #define NOT_SIEMENS_FLASH			PORTD &= ~0x80
; 
; #define SIEMENS_CHIPENABLE1			PORTE |= 0x20
; #define NOT_SIEMENS_CHIPENABLE1		PORTE &= ~0x20
; 
; #define SIEMENS_CHIPENABLE2			PORTE |= 0x10
; #define NOT_SIEMENS_CHIPENABLE2		PORTE &= ~0x10
; 
; #define SIEMENS_CHIPENABLE3			PORTD |= 0x10
; #define NOT_SIEMENS_CHIPENABLE3		PORTD &= ~0x10
; 
; void SIEMENS8_lcd_initialization(void);
; void SIEMENS8_lcd_display1(char *data1);
; void SIEMENS8_lcd_display2(char *data1);
; void SIEMENS8_lcd_display3(char *data1);
; void SIEMENS8_lcd_write_data(unsigned char data, unsigned char address_counter);
; 
; // from common.c
; 
; extern void watchdog_init(void);
; extern void wait_ms(int time);
; extern void wait_us(int time);
; extern void EEPROM_initialization(void);
; 
; /****************************************************************/
; void SIEMENS8_lcd_initialization(void)
; {
	.dbline 46
; 	 SIEMENS_RESET;		// RESET is high					  
	sbi 0x12,6
	.dbline 48
; 	 
; 	 NOT_SIEMENS_CHIPENABLE1;	// CE is high					  
	cbi 0x3,5
	.dbline 49
; 	 NOT_SIEMENS_CHIPENABLE2;	// CE is high					  
	cbi 0x3,4
	.dbline 50
; 	 NOT_SIEMENS_CHIPENABLE3;	// CE is high					  
	cbi 0x12,4
	.dbline 52
; 	 
; 	 NOT_SIEMENS_RESET;	// RESET is high					  
	cbi 0x12,6
	.dbline 54
; 	 
; 	 wait_ms(10);
	ldi R16,10
	ldi R17,0
	xcall _wait_ms
	.dbline 56
; 	 
; 	 SIEMENS_RESET;		// RESET is high					  
	sbi 0x12,6
	.dbline 58
; 	 
; 	 SIEMENS_CHIPENABLE1;		// CE is low
	sbi 0x3,5
	.dbline 59
; 	 SIEMENS_CHIPENABLE2;		// CE is low
	sbi 0x3,4
	.dbline 60
; 	 SIEMENS_CHIPENABLE3;		// CE is low
	sbi 0x12,4
	.dbline 62
; 	 
; 	 SIEMENS_FLASH;		// FL is high					  
	sbi 0x12,7
	.dbline 64
; 	 
;  	 NOT_SIEMENS_CHIPENABLE1;	// CE is high					  
	cbi 0x3,5
	.dbline 65
; 	 NOT_SIEMENS_CHIPENABLE2;	// CE is high					  
	cbi 0x3,4
	.dbline 66
; 	 NOT_SIEMENS_CHIPENABLE3;	// CE is high
	cbi 0x12,4
	.dbline 68
; 	 					  
; 	 PORTG |= 0x10;		// A4 is high					  
	lds R24,101
	ori R24,16
	sts 101,R24
	.dbline 69
; 	 PORTG &= ~0x08;	// A3 is low					  
	lds R24,101
	andi R24,247
	sts 101,R24
	.dbline 71
; 	 
; 	 PORTC = 0x00;			// Control word
	clr R2
	out 0x15,R2
	.dbline 73
; 
;  	 NOT_SIEMENS_WRITE;	// WR is low					  
	cbi 0x3,6
	.dbline 74
; 	 NOP();
	nop
	.dbline 75
; 	 SIEMENS_WRITE;		// WR is high					  
	sbi 0x3,6
	.dbline 77
; 
;  	 SIEMENS_CHIPENABLE1;		// CE is low
	sbi 0x3,5
	.dbline 78
; 	 SIEMENS_CHIPENABLE2;		// CE is low
	sbi 0x3,4
	.dbline 79
; 	 SIEMENS_CHIPENABLE3;		// CE is low
	sbi 0x12,4
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e SIEMENS8_lcd_display1 _SIEMENS8_lcd_display1 fV
; address_counter1 -> R10
;          data1 -> R20,R21
	.even
_SIEMENS8_lcd_display1::
	xcall push_xgset300C
	movw R20,R16
	.dbline -1
	.dbline 87
; 	 
; }
; 
; /****************************************************************/
; /*	This is the section for the SIEMENS display subroutines  */
; /****************************************************************/
; void SIEMENS8_lcd_display1(char *data1)
; {
	.dbline 88
;  unsigned char address_counter1=0;
	clr R10
	.dbline 91
;  
; 	// insert lcd_display here
; 	 NOT_SIEMENS_CHIPENABLE1;	// CE is high					  
	cbi 0x3,5
	xjmp L4
L3:
	.dbline 93
; 	 
; 	 while (*data1) {
	.dbline 94
; 	 	 SIEMENS8_lcd_write_data(*data1, address_counter1);		//write to DD RAM
	mov R18,R10
	movw R30,R20
	ldd R16,z+0
	xcall _SIEMENS8_lcd_write_data
	.dbline 95
; 		 data1++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 96
; 		 address_counter1++;
	inc R10
	.dbline 97
; 		 }
L4:
	.dbline 93
	movw R30,R20
	ldd R2,z+0
	tst R2
	brne L3
X0:
	.dbline 99
; 	
; 	 SIEMENS_CHIPENABLE1;		// CE is low					  
	sbi 0x3,5
	.dbline -2
L2:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r address_counter1 10 c
	.dbsym r data1 20 pc
	.dbend
	.dbfunc e SIEMENS8_lcd_display2 _SIEMENS8_lcd_display2 fV
; address_counter1 -> R10
;          data1 -> R20,R21
	.even
_SIEMENS8_lcd_display2::
	xcall push_xgset300C
	movw R20,R16
	.dbline -1
	.dbline 104
; 
; }
; /*********************************************************/
; void SIEMENS8_lcd_display2(char *data1)
; {
	.dbline 105
;  unsigned char address_counter1=0;
	clr R10
	.dbline 108
;  
; 	// insert lcd_display here
; 	 NOT_SIEMENS_CHIPENABLE2;	// CE is high					  
	cbi 0x3,4
	xjmp L8
L7:
	.dbline 110
; 	 
; 	 while (*data1) {
	.dbline 111
; 	 	 SIEMENS8_lcd_write_data(*data1, address_counter1);		//write to DD RAM
	mov R18,R10
	movw R30,R20
	ldd R16,z+0
	xcall _SIEMENS8_lcd_write_data
	.dbline 112
; 		 data1++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 113
; 		 address_counter1++;
	inc R10
	.dbline 114
; 		 }
L8:
	.dbline 110
	movw R30,R20
	ldd R2,z+0
	tst R2
	brne L7
X1:
	.dbline 116
; 	
; 	 SIEMENS_CHIPENABLE2;		// CE is low					  
	sbi 0x3,4
	.dbline -2
L6:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r address_counter1 10 c
	.dbsym r data1 20 pc
	.dbend
	.dbfunc e SIEMENS8_lcd_display3 _SIEMENS8_lcd_display3 fV
; address_counter1 -> R10
;          data1 -> R20,R21
	.even
_SIEMENS8_lcd_display3::
	xcall push_xgset300C
	movw R20,R16
	.dbline -1
	.dbline 121
; 
; }
; /*********************************************************/
; void SIEMENS8_lcd_display3(char *data1)
; {
	.dbline 122
;  unsigned char address_counter1=0;
	clr R10
	.dbline 125
;  
; 	// insert lcd_display here
; 	 NOT_SIEMENS_CHIPENABLE3;	// CE is high					  
	cbi 0x12,4
	xjmp L12
L11:
	.dbline 127
; 	 
; 	 while (*data1) {
	.dbline 128
; 	 	 SIEMENS8_lcd_write_data(*data1, address_counter1);		//write to DD RAM
	mov R18,R10
	movw R30,R20
	ldd R16,z+0
	xcall _SIEMENS8_lcd_write_data
	.dbline 129
; 		 data1++;
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 130
; 		 address_counter1++;
	inc R10
	.dbline 131
; 		 }
L12:
	.dbline 127
	movw R30,R20
	ldd R2,z+0
	tst R2
	brne L11
X2:
	.dbline 133
; 	
; 	 SIEMENS_CHIPENABLE3;		// CE is low					  
	sbi 0x12,4
	.dbline -2
L10:
	.dbline 0 ; func end
	xjmp pop_xgset300C
	.dbsym r address_counter1 10 c
	.dbsym r data1 20 pc
	.dbend
	.dbfunc e SIEMENS8_lcd_write_data _SIEMENS8_lcd_write_data fV
; address_counter -> R18
;           data -> R16
	.even
_SIEMENS8_lcd_write_data::
	.dbline -1
	.dbline 138
; 
; }	 
; /***************************************************************/
; void SIEMENS8_lcd_write_data(unsigned char data, unsigned char address_counter)
; {
	.dbline 141
;  	 
; 	 //PORTG = DISPLAY_MASK; 
; 	 PORTG = address_counter | DISPLAY_MASK; //RAM address
	mov R24,R18
	ori R24,248
	sts 101,R24
	.dbline 143
; 	 
; 	 PORTC = data;		// DATA word
	out 0x15,R16
	.dbline 145
; 
;  	 NOT_SIEMENS_WRITE;	// WR is low					  
	cbi 0x3,6
	.dbline 146
; 	 NOP();
	nop
	.dbline 147
; 	 SIEMENS_WRITE;		// WR is high					  
	sbi 0x3,6
	.dbline -2
L14:
	.dbline 0 ; func end
	ret
	.dbsym r address_counter 18 c
	.dbsym r data 16 c
	.dbend
; 	 
; }
; /***************************************************************
; void SIEMENS8_UDC_CREATOR(unsigned char udc_number, unsigned char udc_row)
; {
;  SIEMENS_RESET;			// RESET HIGH
;  SIEMENS_FLASH;			// FLASH HIGH
;  NOT_SIEMENS_CHIPENABLE; // CE is low
;  
;  PORTG = 0x00;		    // A4=0, A3=0					  
;  
;  PORTC = udc_number;	// SELECT UDC-X
;  
;  NOT_SIEMENS_WRITE;		// WR is low					  
;  NOP();
;  SIEMENS_WRITE;			// WR is high					  
; 
;  SIEMENS_CHIPENABLE;	// CE is high
;  
;  SIEMENS8_ROW_CREATOR(udc_row); // create 7 numbers
; }
; /*****************************************************************
; void SIEMENS8_ROW_CREATOR(unsigned char udc_row_data)
; {
;  unsigned char i = 0;
;  
;  while (i < 7){
;  	   SIEMENS_RESET;			// RESET HIGH
;  	   SIEMENS_FLASH;			// FLASH HIGH
;  	   NOT_SIEMENS_CHIPENABLE; 	   // CE is low
;  
;  	   PORTG = 0x08 + i;		   // A4=0, A3=1
; 	   
;  	   PORTC = udc_row_data;	   // SELECT UDC-1
;  
;  	   NOT_SIEMENS_WRITE;		   // WR is low					  
;  	   NOP();
;  	   SIEMENS_WRITE;			   // WR is high					  
; 
;  	   SIEMENS_CHIPENABLE;		   // CE is high
; 	   i++;
; 	   }
; }
; 
; /*** THIS IS THE END OF THE SIEMENS LCD DISPLAY SUBROUTINES ******/
; 
