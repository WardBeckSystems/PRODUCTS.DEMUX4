#include "si5335.h"

/**
 * Reset Si5335
 */
void si5335Reset(void)
{
   uint8 rmwReg = xRead(X_REG_SI5335_CTRL);

   //make sure reset is not asserted
   rmwReg &= ~SI5335_RESET;		 
   xWrite(X_REG_SI5335_CTRL, rmwReg);

   wait(1000);

   //assert reset
   rmwReg |= SI5335_RESET;		 
   xWrite(X_REG_SI5335_CTRL, rmwReg);

   wait(1000);
   
   //take it out of reset
   rmwReg &= ~SI5335_RESET;		 
   xWrite(X_REG_SI5335_CTRL, rmwReg);
}

/**
 * Set the Frequency Plan for Si5335
 * fs = 0 : CLK3 = RX_REF_CLK_1 = 148.5MHz
 * fs = 1 : CLK3 = RX_REF_CLK_1 = 148.35MHz
 */
void si5335SetFsPlan(uint8 fs)
{
   uint8 rmwReg = xRead(X_REG_SI5335_CTRL);

   if (fs)
   	  rmwReg |= SI5335_FS1;
   else
   	  rmwReg &= ~SI5335_FS1;
   	  		 
   xWrite(X_REG_SI5335_CTRL, rmwReg);
}

/**
 * Enable or Disable CLK0 = 135MHz
 * en = 1 : 135MHz is on
 * en = 0 : 135MHz is off
 */
void si5335SetAudioClock(uint8 en)
{
   uint8 rmwReg = xRead(X_REG_SI5335_CTRL);

   if (en)
   	  rmwReg &= ~SI5335_OEB0;
   else
   	  rmwReg |= SI5335_OEB0;
   	  		 
   xWrite(X_REG_SI5335_CTRL, rmwReg);
}

/**
 * Enable or Disable CLK2 = RX_REF_CLK_2 = 148.5MHz
 * en = 1 : RX_REF_CLK_2 is on
 * en = 0 : RX_REF_CLK_2 off
 */
void si5335SetRxRefClk2(uint8 en)
{
   uint8 rmwReg = xRead(X_REG_SI5335_CTRL);

   if (en)
   	  rmwReg &= ~SI5335_OEB2;
   else
   	  rmwReg |= SI5335_OEB2;
   	  		 
   xWrite(X_REG_SI5335_CTRL, rmwReg);
}

/**
 * Enable or Disable CLK3 = RX_REF_CLK_1 = 148.5MHz or 148.35
 * en = 1 : RX_REF_CLK_1 is on
 * en = 0 : RX_REF_CLK_1 off
 */
void si5335SetRxRefClk1(uint8 en)
{
   uint8 rmwReg = xRead(X_REG_SI5335_CTRL);

   if (en)
   	  rmwReg &= ~SI5335_OEB3;
   else
   	  rmwReg |= SI5335_OEB3;
   	  		 
   xWrite(X_REG_SI5335_CTRL, rmwReg);
}

/**
 * Initialize Si5335
 */
void initSi5335(void)
{
   si5335SetFsPlan(0);
   si5335SetAudioClock(DISABLE);
//   si5335SetAudioClock(ENABLE);
   si5335SetRxRefClk2(ENABLE);
   si5335SetRxRefClk1(ENABLE);
   si5335Reset();
}

/**
 * Setup Si5335
 */
void setupSi5335(uint8 input)
{
   si5335SetFsPlan(0);
   si5335SetAudioClock(DISABLE);

   if (input == RX1)
   {
      si5335SetRxRefClk2(DISABLE);
      si5335SetRxRefClk1(ENABLE);
   }
   else
   {
      si5335SetRxRefClk1(DISABLE);
      si5335SetRxRefClk2(ENABLE);
   }
   
   si5335Reset();
}

