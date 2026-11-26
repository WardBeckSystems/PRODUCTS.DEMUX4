#include "si5324.h"

/**
 * Reset Si5324
 */
static void si5324Reset(uint8 device)
{
   uint8 rmwReg = xRead(X_REG_SI5324_CTRL);

   if (device == 1)
   {

   	  //make sure reset is not asserted  
  	  rmwReg &= ~SI5324_1_RESET;		 
   	  xWrite(X_REG_SI5324_CTRL, rmwReg);

   	  wait(1000);

   	  //assert reset
   	  rmwReg |= SI5324_1_RESET;		 
   	  xWrite(X_REG_SI5324_CTRL, rmwReg);

   	  wait(1000);
   
   	  //take it out of reset
   	  rmwReg &= ~SI5324_1_RESET;		 
   	  xWrite(X_REG_SI5324_CTRL, rmwReg);

   	  wait(1000);
   }
}

/**
 * Read C1B Status of Si5324
 * C1B = 0 => CLKIN LOS
 */
uint8 readC1bStat(uint8 device)
{
   uint8 data = xRead(X_REG_SI5324_STAT);
   
   if (device == 1)
   {
      if (data & SI5324_1_C1B)
         return 1;
      else 
         return 0;
   }
   else
   {
      return 0;
   }
}

/**
 * Set Band Width of Si5324
 */
static void si5324SetBW(uint8 device, uint8 bw)
{
   uint8 rmwReg;
   uint8 bwReg;
   
   bwReg = bw << 4;
   bwReg &= 0xF0;
   
   if (device == 1)
   {
      rmwReg = sspiRead(SI5324_1, 2);
	  rmwReg &= 0x0F;
	  rmwReg |= bwReg;
	  sspiWrite(SI5324_1, 2, rmwReg);
   }
} 

/**
 * Set Clock Selection input as internal regiser not the CS_CA
 */
static void si5324SetClockSelector(uint8 device)
{
   uint8 rmwReg;

   if (device == 1)
   {
      rmwReg = sspiRead(SI5324_1, 21);
	  rmwReg &= ~(BIT1|BIT0);
	  sspiWrite(SI5324_1, 21, rmwReg);
   }
}

/**
 * Set Output Level as LVDS
 */
static void si5324SetOutLevel(uint8 device)
{
   uint8 rmwReg;

   if (device == 1)
   {
      rmwReg = sspiRead(SI5324_1, 6);
	  rmwReg |= 0x3F;
	  sspiWrite(SI5324_1, 6, rmwReg);
   }
}

/**
 * Set Clock Selection as manual
 */
static void si5324SetManualClock(uint8 device)
{
   uint8 rmwReg;

   if (device == 1)
   {
      rmwReg = sspiRead(SI5324_1, 4);
	  rmwReg &= ~(BIT7|BIT6);
	  sspiWrite(SI5324_1, 4, rmwReg);
   }
}

/**
 * set input buffers
 */
static void si5324SetInBuf(uint8 device)
{
   uint8 rmwReg;

   if (device == 1)
   {
      rmwReg = sspiRead(SI5324_1, 11);
	  rmwReg |= BIT1;
	  rmwReg &= ~BIT0;
	  sspiWrite(SI5324_1, 11, rmwReg);
   }
}

/**
 * Select Input 1
 */
static void si5324SelectInput(uint8 device)
{
   uint8 rmwReg;

   if (device == 1)
   {
      rmwReg = sspiRead(SI5324_1, 3);
	  rmwReg &= ~(BIT7|BIT6);
	  sspiWrite(SI5324_1, 3, rmwReg);
   }
}

/**
 * Enable Both Outputs
 */
static void si5324EnOuts(uint8 device)
{
   uint8 rmwReg;

   if (device == 1)
   {
      rmwReg = sspiRead(SI5324_1, 10);
	  rmwReg &= ~(BIT3|BIT2);
	  sspiWrite(SI5324_1, 10, rmwReg);
   }
}

/**
 * Set N1_HS
 */
static void si5324SetN1HS(uint8 device, uint8 n1hs)
{
   uint8 rmwReg;
   uint8 n1hsReg;

   n1hsReg = n1hs << 5;
   n1hsReg &= 0xE0;
   
   if (device == 1)
   {
      rmwReg = sspiRead(SI5324_1, 25);
	  rmwReg &= 0x1F;
	  rmwReg |= n1hsReg;
	  sspiWrite(SI5324_1, 25, rmwReg);
   }
}

/**
 * Set NC1_LS
 */
static void si5324SetNC1LS(uint8 device, uint8 nc1ls1, uint8 nc1ls2, uint8 nc1ls3)
{
   uint8 rmwReg;
   uint8 nc1ls3Reg;

   nc1ls3Reg = nc1ls3 & 0x0F;
   
   if (device == 1)
   {
      rmwReg = sspiRead(SI5324_1, 31);
	  rmwReg &= 0xF0;
	  rmwReg |= nc1ls3Reg;
	  sspiWrite(SI5324_1, 31, rmwReg);
	  sspiWrite(SI5324_1, 32, nc1ls2);
	  sspiWrite(SI5324_1, 33, nc1ls1);
   }
}

/**
 * Set NC2_LS
 */
static void si5324SetNC2LS(uint8 device, uint8 nc2ls1, uint8 nc2ls2, uint8 nc2ls3)
{
   uint8 rmwReg;
   uint8 nc2ls3Reg;

   nc2ls3Reg = nc2ls3 & 0x0F;
   
   if (device == 1)
   {
      rmwReg = sspiRead(SI5324_1, 34);
	  rmwReg &= 0xF0;
	  rmwReg |= nc2ls3Reg;
	  sspiWrite(SI5324_1, 34, rmwReg);
	  sspiWrite(SI5324_1, 35, nc2ls2);
	  sspiWrite(SI5324_1, 36, nc2ls1);
   }
}

/**
 * Set N2_HS
 */
static void si5324SetN2HS(uint8 device, uint8 n2hs)
{
   uint8 rmwReg;
   uint8 n2hsReg;

   n2hsReg = n2hs << 5;
   n2hsReg &= 0xE0;
   
   if (device == 1)
   {
      rmwReg = sspiRead(SI5324_1, 40);
	  rmwReg &= 0x1F;
	  rmwReg |= n2hsReg;
	  sspiWrite(SI5324_1, 40, rmwReg);
   }
}

/**
 * Set N2_LS
 */
static void si5324SetN2LS(uint8 device, uint8 n2ls1, uint8 n2ls2, uint8 n2ls3)
{
   uint8 rmwReg;
   uint8 n2ls3Reg;

   n2ls3Reg = n2ls3 & 0x0F;
   
   if (device == 1)
   {
      rmwReg = sspiRead(SI5324_1, 40);
	  rmwReg &= 0xF0;
	  rmwReg |= n2ls3Reg;
	  sspiWrite(SI5324_1, 40, rmwReg);
	  sspiWrite(SI5324_1, 41, n2ls2);
	  sspiWrite(SI5324_1, 42, n2ls1);
   }
}

/**
 * Set N31
 */
static void si5324SetN31(uint8 device, uint8 n311, uint8 n312, uint8 n313)
{
   uint8 rmwReg;
   uint8 n313Reg;

   n313Reg = n313 & 0x07;
   
   if (device == 1)
   {
      rmwReg = sspiRead(SI5324_1, 43);
	  rmwReg &= 0xF8;
	  rmwReg |= n313Reg;
	  sspiWrite(SI5324_1, 43, rmwReg);
	  sspiWrite(SI5324_1, 44, n312);
	  sspiWrite(SI5324_1, 45, n311);
   }
}

/**
 * Start Internal Calibration
 */
static void si5324Ical(uint8 device)
{
   uint8 rmwReg;
   
   if (device == 1)
   {
      rmwReg = sspiRead(SI5324_1, 136);
	  rmwReg |= BIT6;
	  sspiWrite(SI5324_1, 136, rmwReg);
   }
}

/**
 * Set C1B as output for CLKIN1 BAD
 */
static void si5324SetC1B(uint8 device)
{
   uint8 rmwReg;

   if (device == 1)
   {
      rmwReg = sspiRead(SI5324_1, 20);
	  rmwReg |= BIT2;
	  rmwReg &= ~BIT0;
	  sspiWrite(SI5324_1, 20, rmwReg);
   }
} 

/**
 * Initialize Si5324
 */
void initSi5324(uint8 device)
{
   si5324Reset(device);
   si5324SetOutLevel(device);
   si5324SetClockSelector(device);
   si5324SetManualClock(device);	 
   si5324SetInBuf(device);
   si5324SelectInput(device);
   si5324EnOuts(device);
   si5324SetC1B(device);
}


