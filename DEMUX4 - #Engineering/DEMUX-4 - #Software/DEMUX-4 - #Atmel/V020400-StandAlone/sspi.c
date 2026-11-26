#include "sspi.h"

/**
 *  chip select is done by setting a register in the Altera FPGA
 */
static void sspiSelect(uint8 device)
{
   xWrite(X_REG_SI5324_CTRL1, device);
}

/**
 *  write a byte to the selected sspi device.
 */
static void sspiWriteByte(uint8 data)
{
   uint8 ix;

   // clock in data on falling edge, MSB first
   for (ix = 0; ix < 8; ix++)
   {
      if ((data & BIT7) != 0)
         SSPI_MOSI_HIGH;
      else
         SSPI_MOSI_LOW;

      data <<= 1;

      SSPI_SCLK_LOW;
      SSPI_SCLK_HIGH;
   }
}

/**
 *  read a byte from the selected sspi device.
 */
static uint8 sspiReadByte(void)
{
   uint8 ix;
   uint8 data = 0;

   for (ix = 0; ix < 8; ix++)
   {
      SSPI_SCLK_LOW;
      SSPI_SCLK_HIGH;

      data <<= 1;

      if (SSPI_MISO_READ != 0)
         data |= 0x01;
      else
         data |= 0x00;

   }
   return data;
}

/**
 *  write a 8-bit word to the selected sspi device.
 *
 *  Params:
 *     device - device to be selected
 *     addr   - address on device
 *     data   - value to be written
 */
void sspiWrite(uint8 device, uint8 addr, uint8 data)
{
   sspiSelect(device);

   // clock idles high
   SSPI_SCLK_HIGH;

   sspiWriteByte(SSPI_SET_ADDRESS);
   sspiWriteByte(addr);

   sspiWriteByte(SSPI_WRITE);
   sspiWriteByte(data);

   // deselect the device
   sspiSelect(SI5324_NON);
}

/**
 *  read a 8-bit word from the selected sspi device.
 *
 *  Params:
 *     device - device to be selected
 *     addr   - address on device
 *  Return:
 *     value read from the specified device and address
 *
 */
uint8 sspiRead(uint8 device, uint8 addr)
{
   uint8 data;
   
   sspiSelect(device);

   // clock idles high
   SSPI_SCLK_HIGH;

   sspiWriteByte(SSPI_SET_ADDRESS);
   sspiWriteByte(addr);

   sspiWriteByte(SSPI_READ);
   data = sspiReadByte();

   // deselect the device
   sspiSelect(SI5324_NON);
   
   return data;
}

/**
 *  initialize the io pin for Si5324 spi sclk
 */
void  initSSpiSclk(void)
{
   SSPI_SCLK_LOW;
   S_SCLK_DDR |= S_SCLK_BIT;
}


