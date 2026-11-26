#ifndef __COMMON_H
#define __COMMON_H

#include <iom128v.h>
#include <macros.h>

#define YES						   1
#define NO						   0

#define NO_LOCK					   0
#define LOCK					   1

#define BIT15					   0x8000
#define BIT14					   0x4000
#define BIT13					   0x2000
#define BIT12					   0x1000
#define BIT11					   0x0800
#define BIT10					   0x0400
#define BIT9					   0x0200
#define BIT8					   0X0100
#define BIT7					   0x80
#define BIT6					   0x40
#define BIT5					   0x20
#define BIT4					   0x10
#define BIT3					   0x08
#define BIT2					   0x04
#define BIT1					   0x02
#define BIT0					   0x01

typedef unsigned char uint8;
typedef unsigned int  uint16;
typedef unsigned long uint32;
typedef signed   char int8;
typedef signed   int  int16;
typedef signed   long int32;
typedef unsigned char boolean;

#endif
