#include "demuxer.h"

/**
 * check hd group 1 to 8 channel active
 */
uint8 getHdChannelActive(uint8 gr)
{
   uint8 reg = 0;
	
   if (gr == 1)
   {
	  reg = xRead(X_REG_HD_DEMUX_STAT1);
	  reg >>= HD_GR1_ACTIVE_CHAN;
	  reg &= 0x0F;
   }
   else if (gr == 2)
   {
	  reg = xRead(X_REG_HD_DEMUX_STAT1);
	  reg >>= HD_GR2_ACTIVE_CHAN;
	  reg &= 0x0F;
   }
   else if (gr == 3)
   {
	  reg = xRead(X_REG_HD_DEMUX_STAT2);
	  reg >>= HD_GR3_ACTIVE_CHAN;
	  reg &= 0x0F;
   }
   else if (gr == 4)
   {
	  reg = xRead(X_REG_HD_DEMUX_STAT2);
	  reg >>= HD_GR4_ACTIVE_CHAN;
	  reg &= 0x0F;
   }
   else if (gr == 5)
   {
	  reg = xRead(X_REG_HD_DEMUX_STAT3);
	  reg >>= HD_GR5_ACTIVE_CHAN;
	  reg &= 0x0F;
   }
   else if (gr == 6)
   {
	  reg = xRead(X_REG_HD_DEMUX_STAT3);
	  reg >>= HD_GR6_ACTIVE_CHAN;
	  reg &= 0x0F;
   }
   else if (gr == 7)
   {
	  reg = xRead(X_REG_HD_DEMUX_STAT4);
	  reg >>= HD_GR7_ACTIVE_CHAN;
	  reg &= 0x0F;
   }
   else if (gr == 8)
   {
	  reg = xRead(X_REG_HD_DEMUX_STAT4);
	  reg >>= HD_GR8_ACTIVE_CHAN;
	  reg &= 0x0F;
   }
	
   return reg;
}

/**
 * set hd group 1 to 8 group selector
 */
void setHdGroupSelect(uint8 input, uint8 gr, uint8 sel)
{
   uint8 reg;
   uint8 rmwReg;
   uint8 mask; 
	
   reg = sel & 0x03;
	
   if (input == RX1)
   {
      if (gr == 1)
      {
         reg <<= HD_GR1_SELECT;
	  	 mask = 0x03 << HD_GR1_SELECT;
	  	 rmwReg = xRead(X_REG_DEMUX_CTRL1);
	  	 rmwReg &= ~mask;
	  	 rmwReg |= reg;
	  	 xWrite(X_REG_DEMUX_CTRL1, rmwReg);
      }
   	  else if (gr == 2)
   	  {
         reg <<= HD_GR2_SELECT;
	  	 mask = 0x03 << HD_GR2_SELECT;
	  	 rmwReg = xRead(X_REG_DEMUX_CTRL1);
	  	 rmwReg &= ~mask;
	  	 rmwReg |= reg;
	  	 xWrite(X_REG_DEMUX_CTRL1, rmwReg);
      }
   	  else if (gr == 3)
  	  {
	     reg <<= HD_GR3_SELECT;
	  	 mask = 0x03 << HD_GR3_SELECT;
	  	 rmwReg = xRead(X_REG_DEMUX_CTRL1);
	  	 rmwReg &= ~mask;
	  	 rmwReg |= reg;
	  	 xWrite(X_REG_DEMUX_CTRL1, rmwReg);
      }
   	  else if (gr == 4)
  	  {
	     reg <<= HD_GR4_SELECT;
	  	 mask = 0x03 << HD_GR4_SELECT;
	  	 rmwReg = xRead(X_REG_DEMUX_CTRL1);
	  	 rmwReg &= ~mask;
	  	 rmwReg |= reg;
	  	 xWrite(X_REG_DEMUX_CTRL1, rmwReg);
      }
   }
   else if (input == RX2)
   {	  
      if (gr == 1)
   	  {
	     reg <<= HD_GR5_SELECT;
	  	 mask = 0x03 << HD_GR5_SELECT;
	  	 rmwReg = xRead(X_REG_HD_DEMUX_CTRL2);
	 	 rmwReg &= ~mask;
	  	 rmwReg |= reg;
	  	 xWrite(X_REG_HD_DEMUX_CTRL2, rmwReg);
      }
   	  else if (gr == 2)
   	  {
	     reg <<= HD_GR6_SELECT;
	  	 mask = 0x03 << HD_GR6_SELECT;
	  	 rmwReg = xRead(X_REG_HD_DEMUX_CTRL2);
	  	 rmwReg &= ~mask;
	  	 rmwReg |= reg;
	  	 xWrite(X_REG_HD_DEMUX_CTRL2, rmwReg);
      }
   	  else if (gr == 3)
      {
	     reg <<= HD_GR7_SELECT;
	  	 mask = 0x03 << HD_GR7_SELECT;
	  	 rmwReg = xRead(X_REG_HD_DEMUX_CTRL2);
	  	 rmwReg &= ~mask;
	  	 rmwReg |= reg;
	  	 xWrite(X_REG_HD_DEMUX_CTRL2, rmwReg);
      }
   	  else if (gr == 4)
   	  {
	     reg <<= HD_GR8_SELECT;
	  	 mask = 0x03 << HD_GR8_SELECT;
	  	 rmwReg = xRead(X_REG_HD_DEMUX_CTRL2);
	  	 rmwReg &= ~mask;
	  	 rmwReg |= reg;
	 	 xWrite(X_REG_HD_DEMUX_CTRL2, rmwReg);
      }
   }	  
}

/**
 * assert hd group 1 to 8 demuxer reset
 */
void setHdDemuxReset(uint8 input, uint8 gr)
{
   uint8 rmwReg = xRead(X_REG_DEMUX_CTRL3);
   
   if (input == RX1)
   {
      if (gr == 1)
         rmwReg |= HD_GR1_RESET;
      else if (gr == 2)
         rmwReg |= HD_GR2_RESET;
      else if (gr == 3)
         rmwReg |= HD_GR3_RESET;
      else if (gr == 4)
         rmwReg |= HD_GR4_RESET;
   }
   else if (input == RX2)
   {		 
      if (gr == 1)
         rmwReg |= HD_GR5_RESET;
      else if (gr == 2)
         rmwReg |= HD_GR6_RESET;
      else if (gr == 3)
         rmwReg |= HD_GR7_RESET;
      else if (gr == 4)
         rmwReg |= HD_GR8_RESET;
   }
   xWrite(X_REG_DEMUX_CTRL3, rmwReg);   
}

/**
 * clear hd group 1 to 8 demuxer reset
 */
void clearHdDemuxReset(uint8 input, uint8 gr)
{
   uint8 rmwReg = xRead(X_REG_DEMUX_CTRL3);
   
   if (input == RX1)
   {
      if (gr == 1)
         rmwReg &= ~HD_GR1_RESET;
      else if (gr == 2)
         rmwReg &= ~HD_GR2_RESET;
      else if (gr == 3)
         rmwReg &= ~HD_GR3_RESET;
      else if (gr == 4)
         rmwReg &= ~HD_GR4_RESET;
   }
   else if (input == RX2)
   {		 
      if (gr == 1)
         rmwReg &= ~HD_GR5_RESET;
      else if (gr == 2)
         rmwReg &= ~HD_GR6_RESET;
      else if (gr == 3)
         rmwReg &= ~HD_GR7_RESET;
      else if (gr == 4)
         rmwReg &= ~HD_GR8_RESET;
   }
   xWrite(X_REG_DEMUX_CTRL3, rmwReg);   
}

/**
 * set Swap AES 
 */
void setSwapAes(void)
{
   uint8 rmwReg = xRead(X_REG_INT_AES_CTRL);
   
   rmwReg |= SWAP_AES;   
   xWrite(X_REG_INT_AES_CTRL,rmwReg); 
}

/**
 * clear Swap AES
 */
void clearSwapAes(void)
{
   uint8 rmwReg = xRead(X_REG_INT_AES_CTRL);
   
   rmwReg &= ~SWAP_AES;   
   xWrite(X_REG_INT_AES_CTRL,rmwReg); 
}

/**
 * check demux audio detect
 */
uint8 getAudioDetect(uint8 gr)
{
   uint8 reg = 0;
	
   if (gr == 1)
   {
	  reg = xRead(X_REG_HD_DEMUX_STAT1);
	  reg &= BIT0;
   }
   else if (gr == 2)
   {
	  reg = xRead(X_REG_HD_DEMUX_STAT1);
	  reg &= BIT1;
	  reg >>= 1;
   }
	
   return reg;
}
