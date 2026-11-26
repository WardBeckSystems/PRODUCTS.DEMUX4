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
 * enable = 1 : 135MHz is on
 * enable = 0 : 135MHz is off
 */
void si5335SetAudioClock(uint8 enable)
{
   uint8 rmwReg = xRead(X_REG_SI5335_CTRL);

   if (enable)
   	  rmwReg &= ~SI5335_OEB0;
   else
   	  rmwReg |= SI5335_OEB0;
   	  		 
   xWrite(X_REG_SI5335_CTRL, rmwReg);
}

/**
 * Enable or Disable CLK2 = RX_REF_CLK_2 = 148.5MHz
 * enable = 1 : RX_REF_CLK_2 is on
 * enable = 0 : RX_REF_CLK_2 off
 */
void si5335SetRxRefClk2(uint8 enable)
{
   uint8 rmwReg = xRead(X_REG_SI5335_CTRL);

   if (enable)
   	  rmwReg &= ~SI5335_OEB2;
   else
   	  rmwReg |= SI5335_OEB2;
   	  		 
   xWrite(X_REG_SI5335_CTRL, rmwReg);
}

/**
 * Enable or Disable CLK3 = RX_REF_CLK_1 = 148.5MHz or 148.35
 * enable = 1 : RX_REF_CLK_2 is on
 * enable = 0 : RX_REF_CLK_2 off
 */
void si5335SetRxRefClk1(uint8 enable)
{
   uint8 rmwReg = xRead(X_REG_SI5335_CTRL);

   if (enable)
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
   si5335SetFsPlan(1);
   si5335SetAudioClock(0);
   si5335SetRxRefClk2(0);
   si5335SetRxRefClk1(1);
   si5335Reset();
}


