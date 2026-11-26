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
 * set demux group 1 or 2 group selector
 */
void setDmxGroupSelect(uint8 gr, uint8 sel)
{
   uint8 reg;
   uint8 rmwReg;
   uint8 mask; 
	
   reg = sel & 0x03;
	
   if (gr == 1)
   {
      reg <<= DMX_GR1_SELECT;
	  mask = 0x03 << DMX_GR1_SELECT;
	  rmwReg = xRead(X_REG_DEMUX_CTRL1);
	  rmwReg &= ~mask;
	  rmwReg |= reg;
	  xWrite(X_REG_DEMUX_CTRL1, rmwReg);
   }
   else if (gr == 2)
   {
      reg <<= DMX_GR2_SELECT;
	  mask = 0x03 << DMX_GR2_SELECT;
	  rmwReg = xRead(X_REG_DEMUX_CTRL1);
	  rmwReg &= ~mask;
	  rmwReg |= reg;
	  xWrite(X_REG_DEMUX_CTRL1, rmwReg);
   }
}

/**
 * assert group 1 or 2 demuxer reset
 */
void setDemuxReset(uint8 gr)
{
   uint8 rmwReg = xRead(X_REG_DEMUX_CTRL3);
   
   if (gr == 1)
      rmwReg |= DMX_GR1_RESET;
   else if (gr == 2)
      rmwReg |= DMX_GR2_RESET;

   xWrite(X_REG_DEMUX_CTRL3, rmwReg);   
}

/**
 * clear group 1 or 2 demuxer reset
 */
void clearDemuxReset(uint8 gr)
{
   uint8 rmwReg = xRead(X_REG_DEMUX_CTRL3);
   
   if (gr == 1)
      rmwReg &= ~DMX_GR1_RESET;
   else if (gr == 2)
      rmwReg &= ~DMX_GR2_RESET;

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
	  reg &= DMX_GR1_DETECTED;
   }
   else if (gr == 2)
   {
	  reg = xRead(X_REG_HD_DEMUX_STAT1);
	  reg &= DMX_GR2_DETECTED;
	  reg >>= 1;
   }
	
   return reg;
}

/**
 */
void setAesGenReset(uint8 gr)
{
   uint8 rmwReg = xRead(X_REG_INT_AES_CTRL);
   
   if (gr == 1)
      rmwReg |= RST_GR1_AES;
   else if (gr == 2)   
      rmwReg |= RST_GR2_AES;

   xWrite(X_REG_INT_AES_CTRL,rmwReg); 
}

/**
 */
void clearAesGenReset(uint8 gr)
{
   uint8 rmwReg = xRead(X_REG_INT_AES_CTRL);
   
   if (gr == 1)
      rmwReg &= ~RST_GR1_AES;
   else if (gr == 2)   
      rmwReg &= ~RST_GR2_AES;

   xWrite(X_REG_INT_AES_CTRL,rmwReg); 
}

//SA-Add Start
/**
 * set Swap AES 
 */
void setSwapAes2(void)
{
   uint8 rmwReg = xRead(X_REG_INT_AES_CTRL);
   
   rmwReg |= SWAP_AES2;   
   xWrite(X_REG_INT_AES_CTRL,rmwReg); 
}

/**
 * clear Swap AES
 */
void clearSwapAes2(void)
{
   uint8 rmwReg = xRead(X_REG_INT_AES_CTRL);
   
   rmwReg &= ~SWAP_AES2;   
   xWrite(X_REG_INT_AES_CTRL,rmwReg); 
}
//SA-Add End
