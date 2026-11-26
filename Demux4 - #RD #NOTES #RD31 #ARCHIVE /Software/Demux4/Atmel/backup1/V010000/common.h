#ifndef __COMMON_H
#define __COMMON_H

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

#define LOCKED 		   	 	0x01
#define UNLOCKED	   		0x00

#define RX1			   		0x00
#define RX2			  		0x01

#define INT_FORMAT	       	0x00
#define NON_INT_FORMAT 	   	0x01

#define LOCKED_3GB			0x01
#define LOCKED_3GA			0x00

#define INTERLACED			0x00
#define PROGRESSIVE			0x01

#define YES					0x01
#define NO					0x00

typedef unsigned char uchar;
typedef unsigned char uint8;
typedef unsigned int  uint16;
typedef unsigned long uint32;
typedef signed   char int8;
typedef signed   int  int16;
typedef signed   long int32;
typedef unsigned char boolean;

/** wait some time */
void wait(uint16 delay);

#endif
