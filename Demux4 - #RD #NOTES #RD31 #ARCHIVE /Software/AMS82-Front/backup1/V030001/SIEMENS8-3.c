#include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
#include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.
#include <eeprom.h>		//The EEPROM read and write functions

#define DISPLAY_MASK		 0xF8

#define UDC1						0x10
#define UDC2						0x18
#define UDC3						0x1C
#define UDC4						0x1E
#define UDC5						0x1F

#define SIEMENS_FLASH				PORTD |= 0x80
#define SIEMENS_RESET				PORTD |= 0x40
#define SIEMENS_WRITE				PORTE |= 0x40
#define SIEMENS_READ				PORTE |= 0x80
#define NOT_SIEMENS_WRITE			PORTE &= ~0x40
#define NOT_SIEMENS_RESET			PORTD &= ~0x40
#define NOT_SIEMENS_FLASH			PORTD &= ~0x80

#define SIEMENS_CHIPENABLE1			PORTE |= 0x20
#define NOT_SIEMENS_CHIPENABLE1		PORTE &= ~0x20

#define SIEMENS_CHIPENABLE2			PORTE |= 0x10
#define NOT_SIEMENS_CHIPENABLE2		PORTE &= ~0x10

#define SIEMENS_CHIPENABLE3			PORTD |= 0x10
#define NOT_SIEMENS_CHIPENABLE3		PORTD &= ~0x10

void SIEMENS8_lcd_initialization(void);
void SIEMENS8_lcd_display1(char *data1);
void SIEMENS8_lcd_display2(char *data1);
void SIEMENS8_lcd_display3(char *data1);
void SIEMENS8_lcd_write_data(unsigned char data, unsigned char address_counter);

// from common.c

extern void watchdog_init(void);
extern void wait_ms(int time);
extern void wait_us(int time);
extern void EEPROM_initialization(void);

/****************************************************************/
void SIEMENS8_lcd_initialization(void)
{
	 SIEMENS_RESET;		// RESET is high					  
	 
	 NOT_SIEMENS_CHIPENABLE1;	// CE is high					  
	 NOT_SIEMENS_CHIPENABLE2;	// CE is high					  
	 NOT_SIEMENS_CHIPENABLE3;	// CE is high					  
	 
	 NOT_SIEMENS_RESET;	// RESET is high					  
	 
	 wait_ms(10);
	 
	 SIEMENS_RESET;		// RESET is high					  
	 
	 SIEMENS_CHIPENABLE1;		// CE is low
	 SIEMENS_CHIPENABLE2;		// CE is low
	 SIEMENS_CHIPENABLE3;		// CE is low
	 
	 SIEMENS_FLASH;		// FL is high					  
	 
 	 NOT_SIEMENS_CHIPENABLE1;	// CE is high					  
	 NOT_SIEMENS_CHIPENABLE2;	// CE is high					  
	 NOT_SIEMENS_CHIPENABLE3;	// CE is high
	 					  
	 PORTG |= 0x10;		// A4 is high					  
	 PORTG &= ~0x08;	// A3 is low					  
	 
	 PORTC = 0x00;			// Control word

 	 NOT_SIEMENS_WRITE;	// WR is low					  
	 NOP();
	 SIEMENS_WRITE;		// WR is high					  

 	 SIEMENS_CHIPENABLE1;		// CE is low
	 SIEMENS_CHIPENABLE2;		// CE is low
	 SIEMENS_CHIPENABLE3;		// CE is low
	 
}

/****************************************************************/
/*	This is the section for the SIEMENS display subroutines  */
/****************************************************************/
void SIEMENS8_lcd_display1(char *data1)
{
 unsigned char address_counter1=0;
 
	// insert lcd_display here
	 NOT_SIEMENS_CHIPENABLE1;	// CE is high					  
	 
	 while (*data1) {
	 	 SIEMENS8_lcd_write_data(*data1, address_counter1);		//write to DD RAM
		 data1++;
		 address_counter1++;
		 }
	
	 SIEMENS_CHIPENABLE1;		// CE is low					  

}
/*********************************************************/
void SIEMENS8_lcd_display2(char *data1)
{
 unsigned char address_counter1=0;
 
	// insert lcd_display here
	 NOT_SIEMENS_CHIPENABLE2;	// CE is high					  
	 
	 while (*data1) {
	 	 SIEMENS8_lcd_write_data(*data1, address_counter1);		//write to DD RAM
		 data1++;
		 address_counter1++;
		 }
	
	 SIEMENS_CHIPENABLE2;		// CE is low					  

}
/*********************************************************/
void SIEMENS8_lcd_display3(char *data1)
{
 unsigned char address_counter1=0;
 
	// insert lcd_display here
	 NOT_SIEMENS_CHIPENABLE3;	// CE is high					  
	 
	 while (*data1) {
	 	 SIEMENS8_lcd_write_data(*data1, address_counter1);		//write to DD RAM
		 data1++;
		 address_counter1++;
		 }
	
	 SIEMENS_CHIPENABLE3;		// CE is low					  

}	 
/***************************************************************/
void SIEMENS8_lcd_write_data(unsigned char data, unsigned char address_counter)
{
 	 
	 //PORTG = DISPLAY_MASK; 
	 PORTG = address_counter | DISPLAY_MASK; //RAM address
	 
	 PORTC = data;		// DATA word

 	 NOT_SIEMENS_WRITE;	// WR is low					  
	 NOP();
	 SIEMENS_WRITE;		// WR is high					  
	 
}
/***************************************************************
void SIEMENS8_UDC_CREATOR(unsigned char udc_number, unsigned char udc_row)
{
 SIEMENS_RESET;			// RESET HIGH
 SIEMENS_FLASH;			// FLASH HIGH
 NOT_SIEMENS_CHIPENABLE; // CE is low
 
 PORTG = 0x00;		    // A4=0, A3=0					  
 
 PORTC = udc_number;	// SELECT UDC-X
 
 NOT_SIEMENS_WRITE;		// WR is low					  
 NOP();
 SIEMENS_WRITE;			// WR is high					  

 SIEMENS_CHIPENABLE;	// CE is high
 
 SIEMENS8_ROW_CREATOR(udc_row); // create 7 numbers
}
/*****************************************************************
void SIEMENS8_ROW_CREATOR(unsigned char udc_row_data)
{
 unsigned char i = 0;
 
 while (i < 7){
 	   SIEMENS_RESET;			// RESET HIGH
 	   SIEMENS_FLASH;			// FLASH HIGH
 	   NOT_SIEMENS_CHIPENABLE; 	   // CE is low
 
 	   PORTG = 0x08 + i;		   // A4=0, A3=1
	   
 	   PORTC = udc_row_data;	   // SELECT UDC-1
 
 	   NOT_SIEMENS_WRITE;		   // WR is low					  
 	   NOP();
 	   SIEMENS_WRITE;			   // WR is high					  

 	   SIEMENS_CHIPENABLE;		   // CE is high
	   i++;
	   }
}

/*** THIS IS THE END OF THE SIEMENS LCD DISPLAY SUBROUTINES ******/

