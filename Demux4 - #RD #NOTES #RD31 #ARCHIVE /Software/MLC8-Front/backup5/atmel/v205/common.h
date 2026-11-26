#ifndef __COMMON_H
#define __COMMON_H

#include <iom128v.h>
#include <macros.h>

// bit macros for port io
#define  BIT0  0x01
#define  BIT1  0x02
#define  BIT2  0x04
#define  BIT3  0x08
#define  BIT4  0x10
#define  BIT5  0x20
#define  BIT6  0x40
#define  BIT7  0x80
///////////////////////////////////////

//Atmel Pin Definitions
//FPGA SPI Pins
#define X_CS_PORT				PORTB
#define X_CS_DDR	   			DDRB
#define X_CS_BIT	  			BIT7

#define X_SCLK_PORT   			PORTB
#define X_SCLK_DDR				DDRB
#define X_SCLK_BIT				BIT5

#define X_MOSI_PORT				PORTB
#define X_MOSI_DDR				DDRB
#define X_MOSI_BIT				BIT6

#define X_MISO_PORT				PORTB
#define X_MISO_PIN				PINB
#define X_MISO_DDR				DDRB
#define X_MISO_BIT				BIT3

#define X_RESET_PORT			PORTB
#define X_RESET_DDR				DDRB
#define X_RESET_BIT				BIT4

typedef unsigned char uchar;
typedef unsigned char uint8;
typedef unsigned int  uint16;
typedef unsigned long uint32;
typedef signed   char int8;
typedef signed   int  int16;
typedef signed   long int32;
typedef unsigned char boolean;

#endif
