#include "si5324.h"

/**
 * Reset Si5324
 */
static void si5324Reset(uint8 device)
{
   uint8 rmwReg = xRead(X_REG_SI5324_CTRL2);

   if (device == 1)
   {

   	  //make sure reset is not asserted  
  	  rmwReg &= ~SI5324_1_RESET;		 
   	  xWrite(X_REG_SI5324_CTRL2, rmwReg);

   	  wait(1000);

   	  //assert reset
   	  rmwReg |= SI5324_1_RESET;		 
   	  xWrite(X_REG_SI5324_CTRL2, rmwReg);

   	  wait(1000);
   
   	  //take it out of reset
   	  rmwReg &= ~SI5324_1_RESET;		 
   	  xWrite(X_REG_SI5324_CTRL2, rmwReg);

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
 * Set clkin rate of Si5324
 */
static void si5324SetClkInRate(uint8 device, uint8 rate)
{
   uint8 rmwReg;
   uint8 rateReg;
   
   rateReg = rate & 0x07;
   
   if (device == 1)
   {
      rmwReg = sspiRead(SI5324_1, 55);
	  rmwReg &= ~0x07;
	  rmwReg |= rateReg;
	  sspiWrite(SI5324_1, 55, rmwReg);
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
	  //rmwReg |= 0x39; //SET LVDS
	  rmwReg &= ~0x3F; //SET CML
	  rmwReg |= (BIT5|BIT4|BIT0); //SET CML
	  sspiWrite(SI5324_1, 6, rmwReg);
   }
}

/**
 * Select FOS Ref
 */
static void si5324FosRefSel(uint8 device)
{
   uint8 rmwReg;

   if (device == 1)
   {
      rmwReg = sspiRead(SI5324_1, 7);
	  rmwReg &= ~0x07; 
	  sspiWrite(SI5324_1, 7, rmwReg);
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
	  rmwReg |= BIT4; // set SQ_ICAL to 1;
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
	  rmwReg &= ~(BIT3); //Enable output 2
	  rmwReg |= (BIT2); //Disable output 1
	  sspiWrite(SI5324_1, 10, rmwReg);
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
	  rmwReg &= ~BIT3;
	  sspiWrite(SI5324_1, 20, rmwReg);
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
   n1hsReg &= N1_HS_MASK;
   
   if (device == 1)
   {
      rmwReg = sspiRead(SI5324_1, 25);
	  rmwReg &= ~N1_HS_MASK;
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

   nc1ls3Reg = nc1ls3 & NC1_LS_MASK;
   
   if (device == 1)
   {
      rmwReg = sspiRead(SI5324_1, 31);
	  rmwReg &= ~NC1_LS_MASK;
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

   nc2ls3Reg = nc2ls3 & NC2_LS_MASK;
   
   if (device == 1)
   {
      rmwReg = sspiRead(SI5324_1, 34);
	  rmwReg &= ~NC2_LS_MASK;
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
   n2hsReg &= N2_HS_MASK;
   
   if (device == 1)
   {
      rmwReg = sspiRead(SI5324_1, 40);
	  rmwReg &= ~N2_HS_MASK;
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

   n2ls3Reg = n2ls3 & N2_LS_MASK;
   
   if (device == 1)
   {
      rmwReg = sspiRead(SI5324_1, 40);
	  rmwReg &= ~N2_LS_MASK;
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

   n313Reg = n313 & N31_MASK;
   
   if (device == 1)
   {
      rmwReg = sspiRead(SI5324_1, 43);
	  rmwReg &= ~N31_MASK;
	  rmwReg |= n313Reg;
	  sspiWrite(SI5324_1, 43, rmwReg);
	  sspiWrite(SI5324_1, 44, n312);
	  sspiWrite(SI5324_1, 45, n311);
   }
}

/**
 * setup pll parameters 
 */
void si5324SetupPll(uint8 device, uint8 standard)
{
   if (standard == LOCK_3GA)
   {
      si5324SetBW(device, 10);
	  si5324SetClkInRate(device, 3);
      si5324SetN1HS(device, N1_HS_3G);
	  si5324SetNC1LS(device, NC1_LS1_3G, NC1_LS2_3G, NC1_LS3_3G);
	  si5324SetNC2LS(device, NC2_LS1_3G, NC2_LS2_3G, NC2_LS3_3G);
	  si5324SetN2HS(device, N2_HS_3G);
	  si5324SetN2LS(device, N2_LS1_3G, N2_LS2_3G, N2_LS3_3G);
	  si5324SetN31(device, N31_1_3G, N31_2_3G, N31_3_3G);
   }
   else if (standard == LOCK_HD)
   {
      si5324SetBW(device, 10);
	  si5324SetClkInRate(device, 2);
      si5324SetN1HS(device, N1_HS_HD);
	  si5324SetNC1LS(device, NC1_LS1_HD, NC1_LS2_HD, NC1_LS3_HD);
	  si5324SetNC2LS(device, NC2_LS1_HD, NC2_LS2_HD, NC2_LS3_HD);
	  si5324SetN2HS(device, N2_HS_HD);
	  si5324SetN2LS(device, N2_LS1_HD, N2_LS2_HD, N2_LS3_HD);
	  si5324SetN31(device, N31_1_HD, N31_2_HD, N31_3_HD);
   }
   else if (standard == LOCK_SD)
   {
      si5324SetBW(device, 10);
	  si5324SetClkInRate(device, 0);
      si5324SetN1HS(device, N1_HS_SD);
	  si5324SetNC1LS(device, NC1_LS1_SD, NC1_LS2_SD, NC1_LS3_SD);
	  si5324SetNC2LS(device, NC2_LS1_SD, NC2_LS2_SD, NC2_LS3_SD);
	  si5324SetN2HS(device, N2_HS_SD);
	  si5324SetN2LS(device, N2_LS1_SD, N2_LS2_SD, N2_LS3_SD);
	  si5324SetN31(device, N31_1_SD, N31_2_SD, N31_3_SD);

/*
      si5324SetN1HS(device, N1_HS_HD);
	  si5324SetNC1LS(device, NC1_LS1_HD, NC1_LS2_HD, NC1_LS3_HD);
	  si5324SetNC2LS(device, 0xB, NC2_LS2_HD, NC2_LS3_HD);
	  si5324SetN2HS(device, 0x4);
	  si5324SetN2LS(device, 0x55, 0x1, N2_LS3_HD);
	  si5324SetN31(device, N31_1_HD, N31_2_HD, N31_3_HD);
*/
/*
      si5324SetN1HS(device, N1_HS_HD);
	  si5324SetNC1LS(device, NC1_LS1_HD, NC1_LS2_HD, NC1_LS3_HD);
	  si5324SetNC2LS(device, NC2_LS1_HD, NC2_LS2_HD, NC2_LS3_HD);
	  si5324SetN2HS(device, N2_HS_HD);
	  si5324SetN2LS(device, N2_LS1_HD, N2_LS2_HD, N2_LS3_HD);
	  si5324SetN31(device, N31_1_HD, N31_2_HD, N31_3_HD);
*/
   }

   si5324Ical(device);
}

/**
 * return the lock status on si5324
 */
uint8 si5324GetLockStatus(void)
{
   uint8 reg = sspiRead(SI5324_1, 130);
   
   if (reg & BIT0)
      return UNLOCKED;
   else
      return LOCKED;
}

/**
 * return the FOS status on si5324
 */
uint8 si5324GetFosStatus(void)
{
   uint8 reg = sspiRead(SI5324_1, 130);
   
   if (reg & BIT1)
      return UNLOCKED;
   else
      return LOCKED;
}

/**
 * return the LOS1 status on si5324
 */
uint8 si5324GetLos1Status(void)
{
   uint8 reg = sspiRead(SI5324_1, 129);
   
   if (reg & BIT1)
      return UNLOCKED;
   else
      return LOCKED;
}

/**
 * return the LOSX status on si5324
 */
uint8 si5324GetLosxStatus(void)
{
   uint8 reg = sspiRead(SI5324_1, 129);
   
   if (reg & BIT0)
      return UNLOCKED;
   else
      return LOCKED;
}

/**
 * return the LOS1 flag on si5324
 */
uint8 si5324GetLos1Flag(void)
{
   uint8 reg = sspiRead(SI5324_1, 131);
   
   if (reg & BIT1)
      return UNLOCKED;
   else
      return LOCKED;
}

/**
 * return the LOSX flag on si5324
 */
uint8 si5324GetLosxFlag(void)
{
   uint8 reg = sspiRead(SI5324_1, 131);
   
   if (reg & BIT0)
      return UNLOCKED;
   else
      return LOCKED;
}

/**
 * clear the LOS1 flag on si5324
 */
void si5324ClearLos1Flag(void)
{
   uint8 rmwReg = sspiRead(SI5324_1, 131);
   
   rmwReg &= ~BIT1;
   sspiWrite(SI5324_1, 131, rmwReg);
}

/**
 * clear the LOSX flag on si5324
 */
void si5324ClearLosxFlag(void)
{
   uint8 rmwReg = sspiRead(SI5324_1, 131);
   
   rmwReg &= ~BIT0;
   sspiWrite(SI5324_1, 131, rmwReg);
}

/**
 * return the LOL flag on si5324
 */
uint8 si5324GetLolFlag(void)
{
   uint8 reg = sspiRead(SI5324_1, 132);
   
   if (reg & BIT1)
      return UNLOCKED;
   else
      return LOCKED;
}

/**
 * return the FOS1 flag on si5324
 */
uint8 si5324GetFos1Flag(void)
{
   uint8 reg = sspiRead(SI5324_1, 132);
   
   if (reg & BIT2)
      return UNLOCKED;
   else
      return LOCKED;
}

/**
 * clear the LOL flag on si5324
 */
void si5324ClearLolFlag(void)
{
   uint8 rmwReg = sspiRead(SI5324_1, 132);
   
   rmwReg &= ~BIT1;
   sspiWrite(SI5324_1, 132, rmwReg);
}

/**
 * clear the FOS1 flag on si5324
 */
void si5324ClearFos1Flag(void)
{
   uint8 rmwReg = sspiRead(SI5324_1, 132);
   
   rmwReg &= ~BIT2;
   sspiWrite(SI5324_1, 132, rmwReg);
}

/**
 * Set LOCKT Value
 */
static void si5324SetLockT(uint8 device, uint8 val)
{
   uint8 rmwReg;
   uint8 lockt = val & 0x7;

   if (device == 1)
   {
      rmwReg = sspiRead(SI5324_1, 19);
	  rmwReg &= ~0x7;
	  rmwReg |= lockt;
	  //rmwReg |= (BIT7|BIT6|BIT5); //Enable FOS
	  sspiWrite(SI5324_1, 19, rmwReg);
   }
}

/**
 * Enable Fast Lock
 */
static void si5324SetFastLock(uint8 device)
{
   uint8 rmwReg;

   if (device == 1)
   {
      rmwReg = sspiRead(SI5324_1, 137);
	  rmwReg |= BIT0;
	  sspiWrite(SI5324_1, 137, rmwReg);
   }
}

/**
 * enable or disable bypass mode
 */
void si5324Bypass(uint8 en)
{
   uint8 rmwReg = sspiRead(SI5324_1, 0);
   
   if (en)
      rmwReg |= BIT1;
   else
      rmwReg &= ~BIT1;
	  
   sspiWrite(SI5324_1, 0, rmwReg);
}


/**
 * Initialize Si5324
 */
void initSi5324(uint8 device)
{
   si5324Reset(device);
   si5324SetOutLevel(device);
   si5324FosRefSel(device);
   si5324SetClockSelector(device);
   si5324SetManualClock(device);	 
   si5324SetInBuf(device);
   si5324SelectInput(device);
   si5324EnOuts(device);
   si5324SetC1B(device);
   si5324SetLockT(device, 0x01);
   si5324SetFastLock(device);
}


