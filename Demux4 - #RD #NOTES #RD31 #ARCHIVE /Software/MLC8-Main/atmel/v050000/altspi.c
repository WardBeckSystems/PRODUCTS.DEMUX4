/*******************************************************************************
 * FILENAME:
 *    altspi.c
 *
 * PROJECT:
 *    M6205
 *
 * FILE DESCRIPTION:
 *    Altera Serial Peripheral Interface.
 *
 * REVISION HISTORY:
 *    Glenn Greig (12 August 2010)
 *       Created.
 ******************************************************************************/

#include "altspi.h"

/**
 *  single byte read/write to the fpga.
 */
static unsigned char alteraRWByte(unsigned char odata)
{
   unsigned char ix;
   unsigned char idata = 0;
   unsigned char temp;

   for (ix = 0; ix < 8; ix++)
   {
      // clock out data on leading edge, MSB first
      if ((odata & BIT7) != 0)
         ALTERA_MOSI_HIGH;
      else
         ALTERA_MOSI_LOW;

      odata <<= 1;

      ALTERA_SCLK_HIGH;
      ALTERA_SCLK_LOW;

      // clock in data following trailing edge, MSB first
      idata <<= 1;
	  temp = ALTERA_MISO_READ;
	  
      if ((ALTERA_MISO_READ) != 0)
         idata |= 0x01;
      else
         idata |= 0x00;
   }
   return idata;
}

/**
 *  single register read/write operation to the fpga.
 */
static unsigned char alteraReadWrite(unsigned char addr, unsigned char data)
{
   // value stored in the register
   unsigned char regval;

   ALTERA_CS_HIGH;                     // chip select
   ALTERA_SCLK_LOW ;                   // clock to idle

   alteraRWByte(addr);                 // write the address
   regval = alteraRWByte(data);        // write the data

   // leave output pin in consistent state
   ALTERA_MOSI_LOW;
   ALTERA_CS_LOW;                      // deselect

   return regval;
}

/**
 *  read an 8-bit register value from the specified address
 */
unsigned char alteraRead(unsigned char address)
{
   return alteraReadWrite(address | ALTERA_READ_FLAG, 0);
}

/**
 *  write an 8-bit regval to the specified address
 */
void alteraWrite(unsigned char address, unsigned char regval)
{
   alteraReadWrite(address & ~ALTERA_READ_FLAG, regval);
}

/******************************************************************************/
/*  initialize the io pins to talk to the altera
/*
/*			   portc0 = spicntrl_sclk
/*			   portc1 = spicntrl serial data to fpga
/*			   portc2 = spicntrl_cs
/*			   portc3 = spicntrl serial data from fpga
/*
/******************************************************************************/
void  alteraInitSpi(void)
{
 
   // serial data out on PD0
   PORTC &= ~BIT1;
   DDRC |= BIT1;
   // SCLK on PE5
   PORTC &= ~BIT0;
   DDRC |= BIT0;
   // CS on PE7, active high 
   PORTC &= ~BIT2;
   DDRC |= BIT2;
   // SERIAL DATA FROM FPGA
   PORTC &= ~BIT3;
   DDRC &= ~BIT3;
   
   
}


