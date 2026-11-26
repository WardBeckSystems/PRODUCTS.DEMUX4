#include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
#include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.
#include <eeprom.h>		//The EEPROM read and write functions
#include "AMS82.h"

void port_init(void);
void uart0_init(void);
void UART0_disable(void);
void UART0_enable(void);
void uart1_init(void);

/****************************************************************/
void port_init(void)
{
 PORTA = 0x00;
 DDRA  = 0xFF;
 
 PORTB = 0xFF;
 DDRB  = 0x00;
 
 PORTC = 0x00; //m103 output only
 DDRC  = 0xFF;
 
 PORTD = 0x2F;
 DDRD  = 0xF0;
 
 PORTE = 0x1F;
 DDRE  = 0xF0;
 
 PORTF = 0xF3;
 DDRF  = 0x0C;
 
 PORTG = 0x00;
 DDRG  = 0x1F;
}
/***************************************************************/
//UART0 initialisation
// desired baud rate: 9600
// actual: baud rate:9600 (0.0%)
// char size: 8 bit
// parity: Disabled

void uart0_init(void)
{
 UCSR0B = 0x00; //disable while setting baud rate
 UCSR0A = 0x00;
 UCSR0C = 0x06;
 UBRR0L = 0x1F; //set baud rate lo
 UBRR0H = 0x00; //set baud rate hi
 //UCSR0B = 0x18;
 UCSR0B = 0x98;

 PORTF |= 0x08; //set U15 to be TX
 PORTF &= ~0x04; //set U16 to be RX
 
}

void UART0_disable(void)
{
 UCSR0B &= ~0x80;
}

void UART0_enable(void)
{
 UCSR0B |= 0x80;
}
/**************************************************************/
//UART1 initialisation
// desired baud rate:9600
// actual baud rate:9600 (0.0%)
// char size: 8 bit
// parity: Disabled

void uart1_init(void)
{
 UCSR1B = 0x00; //disable while setting baud rate
 UCSR1A = 0x00;
 UCSR1C = 0x06;
 UBRR1L = 0x1F; //set baud rate lo
 UBRR1H = 0x00; //set baud rate hi
 UCSR1B = 0x18;
 
 //PORTF |= 0x20; //set U22 to be TX
 //PORTF &= ~0x10; //set U23 to be RX
 
}
/**** THIS IS THE END OF THE INITIALIZATION SUBROUTINES *********/
