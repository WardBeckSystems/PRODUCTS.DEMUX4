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
   uint8 rmwReg = xRead(X_REG_CABLE_CTRL);

   if (en)
      rmwReg |= CD_1_EQ_EN;
   else 
      rmwReg &= ~CD_1_EQ_EN;
	  
   xWrite(X_REG_CABLE_CTRL, rmwReg);
}

void assertRstEqCdSr(uint8 input)
{
   uint8 rmwReg = xRead(X_REG_CABLE_CTRL);

   if (input == RX1)
      rmwReg |= RST_EQ1_CD_SR;
   else if (input == RX2)
      rmwReg |= RST_EQ2_CD_SR;

   xWrite(X_REG_CABLE_CTRL, rmwReg);
}

void clearRstEqCdSr(uint8 input)
{
   uint8 rmwReg = xRead(X_REG_CABLE_CTRL);

   if (input == RX1)
      rmwReg &= ~RST_EQ1_CD_SR;
   else if (input == RX2)
      rmwReg &= ~RST_EQ2_CD_SR;
	  
   xWrite(X_REG_CABLE_CTRL, rmwReg);
}

void assertSetEqCdSr(void)
{
   uint8 rmwReg = xRead(X_REG_CABLE_CTRL);

   rmwReg |= SET_EQ_CD_SR;

   xWrite(X_REG_CABLE_CTRL, rmwReg);
}

void clearSetEqCdSr(void)
{
   uint8 rmwReg = xRead(X_REG_CABLE_CTRL);

   rmwReg &= ~SET_EQ_CD_SR;
	  
   xWrite(X_REG_CABLE_CTRL, rmwReg);
}

