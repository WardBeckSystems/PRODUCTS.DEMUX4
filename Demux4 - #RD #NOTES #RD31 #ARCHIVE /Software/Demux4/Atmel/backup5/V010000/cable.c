#include "cable.h"

/**
 * Check Carrier Detect of each cable equalizer
 */
uint8 getEqCD(uint8 input)
{
   uint8 reg = xRead(X_REG_CABLE_STAT);
   
   if (input == RX1)
      reg &= EQ_1_CD;
   else if (input == RX2)
      reg &= EQ_2_CD;
   else 
      reg = 0xFF;
   if (reg)
      return UNLOCKED;
   else
      return LOCKED;   	  
}

/**
 * Set EQ Enable of the cable driver
 */
void setCdEqEn(uint8 en)
{
   if (en)
      xWrite(X_REG_CABLE_CTRL, CD_1_EQ_EN);
   else
      xWrite(X_REG_CABLE_CTRL, 0);
}
