#include "serdes.h"

/**
 * Check if RX 1 or 2 is locked
 * input = 0 , RX1
 * input = 1 , RX2
 */
uint8 getRxModeLocked(uint8 input)
{
   uint8 reg;
   
   if (input)
   {
      reg = xRead(X_REG_RX2_STAT1);
	  reg &= RX2_MODE_LOCKED;
   }
   else
   {
      reg = xRead(X_REG_RX1_STAT1);
	  reg &= RX1_MODE_LOCKED;
   }
   
   if (reg)
      return LOCKED;
   else
      return UNLOCKED;
}

/**
 * Check if RX 1 or 2 is locked as SD
 * input = 0 , RX1
 * input = 1 , RX2
 */
uint8 getRxSdModeLocked(uint8 input)
{
   uint8 reg;
   
   if (input)
   {
      reg = xRead(X_REG_RX2_STAT1);
	  reg &= RX2_MODE_SD;
   }
   else
   {
      reg = xRead(X_REG_RX1_STAT1);
	  reg &= RX1_MODE_SD;
   }
   
   if (reg)
      return LOCKED;
   else
      return UNLOCKED;
}

/**
 * Check if RX 1 or 2 is locked as HD
 * input = 0 , RX1
 * input = 1 , RX2
 */
uint8 getRxHdModeLocked(uint8 input)
{
   uint8 reg;
   
   if (input)
   {
      reg = xRead(X_REG_RX2_STAT1);
	  reg &= RX2_MODE_HD;
   }
   else
   {
      reg = xRead(X_REG_RX1_STAT1);
	  reg &= RX1_MODE_HD;
   }
   
   if (reg)
      return LOCKED;
   else
      return UNLOCKED;
}

/**
 * Check if RX 1 or 2 is locked as 3G
 * input = 0 , RX1
 * input = 1 , RX2
 */
uint8 getRx3gModeLocked(uint8 input)
{
   uint8 reg;
   
   if (input)
   {
      reg = xRead(X_REG_RX2_STAT1);
	  reg &= RX2_MODE_3G;
   }
   else
   {
      reg = xRead(X_REG_RX1_STAT1);
	  reg &= RX1_MODE_3G;
   }
   
   if (reg)
      return LOCKED;
   else
      return UNLOCKED;
}

/**
 * Check if RX 1 or 2 is Non integer (1/1.001)
 * input = 0 , RX1
 * input = 1 , RX2
 */
uint8 getRxM(uint8 input)
{
   uint8 reg;
   
   if (input)
   {
      reg = xRead(X_REG_RX2_STAT1);
	  reg &= RX2_BIT_RATE;
   }
   else
   {
      reg = xRead(X_REG_RX1_STAT1);
	  reg &= RX1_BIT_RATE;
   }
   
   if (reg)
      return NON_INT_FORMAT;
   else
      return INT_FORMAT;
}

/**
 * Check if RX 1 or 2 is Locked to 3G Level B
 * input = 0 , RX1
 * input = 1 , RX2
 */
uint8 getRx3gbLock(uint8 input)
{
   uint8 reg;
   
   if (input)
   {
      reg = xRead(X_REG_RX2_STAT1);
	  reg &= RX2_LEVEL_B_3G;
   }
   else
   {
      reg = xRead(X_REG_RX1_STAT1);
	  reg &= RX1_LEVEL_B_3G;
   }
   
   if (reg)
      return LOCKED_3GB;
   else
      return LOCKED_3GA;
}

/**
 * Check if RX 1 or 2 is Interlaced or Progressive
 * input = 0 , RX1
 * input = 1 , RX2
 */
uint8 getRxScan(uint8 input)
{
   uint8 reg;
   
   if (input)
   {
      reg = xRead(X_REG_RX2_STAT1);
	  reg &= RX2_T_SCAN;
   }
   else
   {
      reg = xRead(X_REG_RX1_STAT1);
	  reg &= RX1_T_SCAN;
   }
   
   if (reg)
      return INTERLACED;
   else
      return PROGRESSIVE;
}

/**
 * Check if RX 1 or 2 format is detected
 * input = 0 , RX1
 * input = 1 , RX2
 */
uint8 isRxTLock(uint8 input)
{
   uint8 reg;
   
   if (input)
   {
      reg = xRead(X_REG_RX2_STAT1);
	  reg &= RX2_T_LOCKED;
   }
   else
   {
      reg = xRead(X_REG_RX1_STAT1);
	  reg &= RX1_T_LOCKED;
   }
   
   if (reg)
      return YES;
   else
      return NO;
}


