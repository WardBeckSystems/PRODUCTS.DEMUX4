#include "xspi.h"

/**
 * wait for some time
 */
static void wait(uint16 delay)
{
   while(delay)
   {
      WDR();
	  delay--;
   }
}

/**
 *  single byte read/write to the fpga.
 */
static uint8 xRWByte(uint8 odata)
{
   uint8 ix;
   uint8 idata = 0;

   for (ix = 0; ix < 8; ix++)
   {
      // clock out data on leading edge, MSB first
      if ((odata & BIT7) != 0)
         X_MOSI_HIGH;
      else
         X_MOSI_LOW;

      odata <<= 1;

//Ali-Rem	  wait(20);
	  wait(2); //Ali-Add

      X_SCLK_HIGH;
      
//Ali-Rem	  wait(40);
	  wait(4); //Ali-Add

	  X_SCLK_LOW;

//Ali-Rem	  wait(20);
	  wait(2); //Ali-Add
      // clock in data following trailing edge, MSB first
      idata <<= 1;
      if ((X_MISO_READ) != 0)
         idata |= 0x01;
      else
         idata |= 0x00;
   }
   return idata;
}

/**
 *  single register read/write operation to the fpga.
 */
static uint8 xReadWrite(uint8 addr, uint8 data)
{
   // value stored in the register
   uint8 regval;

   X_CS_HIGH;                     // chip select
   X_SCLK_LOW ;                   // clock to idle

   xRWByte(addr);                 // write the address
   regval = xRWByte(data);        // write the data

   // leave output pin in consistent state
   X_MOSI_LOW;
   X_CS_LOW;                      // deselect

   return regval;
}

/**
 *  read an 8-bit register value from the specified address
 */
uint8 xRead(uint8 address)
{
   return xReadWrite(address | X_READ_FLAG, 0);
}

/**
 *  write an 8-bit regval to the specified address
 */
void xWrite(uint8 address, uint8 regval)
{
   xReadWrite(address & ~X_READ_FLAG, regval);
}

/**
 *  initialize the io pins to talk to the fpga
 */
void  initXSpi(void)
{
   // init mosi, output
   X_MOSI_LOW;
   X_MOSI_DDR |= X_MOSI_BIT;
   // init sclk, output
   X_SCLK_LOW;
   X_SCLK_DDR |= X_SCLK_BIT;
   // init cs, output, active high 
   X_CS_LOW;
   X_CS_DDR |= X_CS_BIT;
   // init miso, input
   X_MISO_DDR &= ~X_MISO_BIT;
   //init spi reset, output
   X_RESET_DDR |= X_RESET_BIT;
   //reset spi
   X_RESET_ASSERT;
   wait(10);
   X_RESET_CLEAR;
}


