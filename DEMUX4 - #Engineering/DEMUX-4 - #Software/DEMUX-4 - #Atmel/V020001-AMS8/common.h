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

#define  BIT8  0x0100
#define  BIT9  0x0200
#define  BIT10 0x0400
#define  BIT11 0x0800
#define  BIT12 0x1000
#define  BIT13 0x2000
#define  BIT14 0x4000
#define  BIT15 0x8000
///////////////////////////////////////

//Atmel Pin Definitions
//LED Pins
#define SDI_LED_PORT			PORTE
#define SDI_LED_DDR				DDRE
#define SDI_LED_BIT				BIT7

#define GR1_LED_PORT			PORTE
#define GR1_LED_DDR				DDRE
#define GR1_LED_BIT				BIT6

#define GR2_LED_PORT			PORTE
#define GR2_LED_DDR				DDRE
#define GR2_LED_BIT				BIT5 

//FPGA SPI Pins
#define X_CS_PORT				PORTC
#define X_CS_DDR	   			DDRC
#define X_CS_BIT	  			BIT1

#define X_SCLK_PORT   			PORTA
#define X_SCLK_DDR				DDRA
#define X_SCLK_BIT				BIT4

#define X_MOSI_PORT				PORTC
#define X_MOSI_DDR				DDRC
#define X_MOSI_BIT				BIT2

#define X_MISO_PORT				PORTC
#define X_MISO_PIN				PINC
#define X_MISO_DDR				DDRC
#define X_MISO_BIT				BIT3

#define X_RESET_PORT			PORTC
#define X_RESET_DDR				DDRC
#define X_RESET_BIT				BIT0

#define S_SCLK_PORT   			PORTC
#define S_SCLK_DDR				DDRC
#define S_SCLK_BIT				BIT4

//FPGA Control Pins
#define XILINX_RESET_PORT		PORTD
#define XILINX_RESET_DDR		DDRD
#define XILINX_RESET_BIT		BIT0

#define XILINX_READY_PORT		PORTG
#define XILINX_READY_DDR		DDRG
#define XILINX_READY_PIN		PING
#define XILINX_READY_BIT		BIT3

//UART Control Pins
#define UART_TX_RX_PORT			PORTE
#define UART_TX_RX_DDR			DDRE
#define UART_TX_RX_BIT			BIT3

#define UART_U7_TX_EN			UART_TX_RX_PORT |= UART_TX_RX_BIT 						
#define UART_U7_RX_EN			UART_TX_RX_PORT &= ~UART_TX_RX_BIT 						

//Temporary test Pins Start
#define TEST_PORT 	   			PORTB
#define TEST_DDR				DDRB
#define TP1						BIT0
#define TP2						BIT1
#define TP3						BIT2
#define TP4						BIT3
#define TP5						BIT4
#define TP6						BIT5
#define TP7						BIT6
#define TP8						BIT7
// Temporary test Pins End 

///////////////////////////////////////

#define LOCKED 		   	 	0x01
#define UNLOCKED	   		0x00
#define LOCK_SD				0x01
#define LOCK_HD				0x02
#define LOCK_3GA			0x03
#define LOCK_3GB			0x04

#define T_RATE_NONE			0x00
#define T_RATE_23_98		0x02
#define T_RATE_24			0x03
#define T_RATE_47_95		0x04
#define T_RATE_25			0x05
#define T_RATE_29_97		0x06
#define T_RATE_30			0x07
#define T_RATE_48			0x08
#define T_RATE_50			0x09
#define T_RATE_59_94		0x0A
#define T_RATE_OTHER		0x0B

#define T_FAMILY_1080		0x00
#define T_FAMILY_720		0x01
#define T_FAMILY_NTSC		0x08
#define T_FAMILY_PAL		0x09
#define T_FAMILY_UNKNOWN	0x0F

#define VID_FMT_NTSC		0
#define VID_FMT_PAL			1
#define VID_FMT_720_P_23	2
#define VID_FMT_720_P_24	3
#define VID_FMT_720_P_25	4
#define VID_FMT_720_P_29	5
#define VID_FMT_720_P_30	6
#define VID_FMT_720_P_50	7
#define VID_FMT_720_P_59	8
#define VID_FMT_720_P_60	9
#define VID_FMT_1080_P_23	10
#define VID_FMT_1080_P_24	11
#define VID_FMT_1080_P_25	12
#define VID_FMT_1080_P_29	13
#define VID_FMT_1080_P_30	14
#define VID_FMT_1080_I_50	15
#define VID_FMT_1080_I_59	16
#define VID_FMT_1080_I_60	17
#define VID_FMT_1080_P_50	18
#define VID_FMT_1080_P_59	19
#define VID_FMT_1080_P_60	20
#define VID_FMT_UNKNOWN		21

#define RX1			   		0x00
#define RX2			  		0x01

#define M_1000	       		0x00
#define M_1001 	   			0x01

#define INTERLACED			0x00
#define PROGRESSIVE			0x01

#define YES					0x01
#define NO					0x00

#define ON					0x01
#define OFF					0x00

#define ENABLE				0x01
#define DISABLE				0x00

#define NULL  ((void *) 0)

#define AUDIO_GROUP1 	    1
#define	AUDIO_GROUP2		2
#define AUDIO_GROUP3		3
#define AUDIO_GROUP4		4

typedef unsigned char uchar;
typedef unsigned char uint8;
typedef unsigned int  uint16;
typedef unsigned long uint32;
typedef signed   char int8;
typedef signed   int  int16;
typedef signed   long int32;
typedef unsigned char boolean;

// structure holding the video information
typedef struct _VidInfo
{
   uint8    standard;        // no_lock, sd, hd, 3G 
   uint8    format;          // format identifier
   uint8    mValue;          // rate divisor
   uint8    scan;      		 // interlaced or progressive
   uint8	rate;			 // frequency    
} VidInfo;

/** wait some time */
void wait(uint16 delay);

#endif
