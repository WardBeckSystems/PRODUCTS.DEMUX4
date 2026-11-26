#include "cable.h"

/**
 * Check Carrier Detect of each cable equalizer
 */
uint8 getEqCD(uint8 device)
{
   uint8 reg = xRead(X_REG_CABLE_STAT);
   
   if (device == 1)
      return (reg & EQ_1_CD);
   else if (device == 2)
      return (reg & EQ_2_CD);
   else return 0;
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
