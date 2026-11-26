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
      return M_1001;
   else
      return M_1000;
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
      return YES;
   else
      return NO;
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
      return PROGRESSIVE;
   else
      return INTERLACED;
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

/**
 * get RX 1 or 2 format 
 * input = 0 , RX1
 * input = 1 , RX2
 */
uint8 getRxTFormat(uint8 input)
{
   uint8 reg;
   
   if (input)
   {
      reg = xRead(X_REG_RX2_STAT2);
	  reg &= RX2_T_FAMILY;
   }
   else
   {
      reg = xRead(X_REG_RX1_STAT2);
	  reg &= RX1_T_FAMILY;
   }
   
   return reg;
}

/**
 * get RX 1 or 2 rate 
 * input = 0 , RX1
 * input = 1 , RX2
 */
uint8 getRxTRate(uint8 input)
{
   uint8 reg;
   
   if (input)
   {
      reg = xRead(X_REG_RX2_STAT2);
	  reg &= RX2_T_RATE;
   }
   else
   {
      reg = xRead(X_REG_RX1_STAT2);
	  reg &= RX1_T_RATE;
   }
   
   reg >>= 4;
   
   return reg;
}

/**
 * get RX 1 or 2 VPID BYTE 1 
 * input = 0 , RX1
 * input = 1 , RX2
 */
uint8 getRxVpid1(uint8 input)
{
   uint8 reg;
   
   if (input)
   {
      reg = xRead(X_REG_RX2_VPID1);
   }
   else
   {
      reg = xRead(X_REG_RX1_VPID1);
   }
   
   return reg;
}

/**
 * get RX 1 or 2 VPID BYTE 2 
 * input = 0 , RX1
 * input = 1 , RX2
 */
uint8 getRxVpid2(uint8 input)
{
   uint8 reg;
   
   if (input)
   {
      reg = xRead(X_REG_RX2_VPID2);
   }
   else
   {
      reg = xRead(X_REG_RX1_VPID2);
   }
   
   return reg;
}

/**
 * get RX 1 or 2 VPID BYTE 3 
 * input = 0 , RX1
 * input = 1 , RX2
 */
uint8 getRxVpid3(uint8 input)
{
   uint8 reg;
   
   if (input)
   {
      reg = xRead(X_REG_RX2_VPID3);
   }
   else
   {
      reg = xRead(X_REG_RX1_VPID3);
   }
   
   return reg;
}

/**
 * get RX 1 or 2 VPID BYTE 4 
 * input = 0 , RX1
 * input = 1 , RX2
 */
uint8 getRxVpid4(uint8 input)
{
   uint8 reg;
   
   if (input)
   {
      reg = xRead(X_REG_RX2_VPID4);
   }
   else
   {
      reg = xRead(X_REG_RX1_VPID4);
   }
   
   return reg;
}

/**
 * check if RX 1 or 2 VPID is Valid 
 * input = 0 , RX1
 * input = 1 , RX2
 */
uint8 isRxVpidValid(uint8 input)
{
   uint8 reg = xRead(X_REG_RX_VPID_STAT);
   
   if (input)
   {
      reg &= RX2_A_VPID_VALID;
   }
   else
   {
      reg &= RX1_A_VPID_VALID;
   }
   
   if (reg)
   	  return YES;
   else
     return NO;
}

/**
 * assert RX 1 or 2 rx_rst 
 * input = 0 , RX1
 * input = 1 , RX2
 */
void setRxReset(uint8 input)
{
   uint8 rmwReg = xRead(X_REG_RX_CTRL);
   
   if (input)
   {
      rmwReg |= RX2_RST;
   }
   else
   {
      rmwReg |= RX1_RST;
   }
   
   xWrite(X_REG_RX_CTRL,rmwReg); 
}

/**
 * clear RX 1 or 2 rx_rst 
 * input = 0 , RX1
 * input = 1 , RX2
 */
void clearRxReset(uint8 input)
{
   uint8 rmwReg = xRead(X_REG_RX_CTRL);
   
   if (input)
   {
      rmwReg &= ~RX2_RST;
   }
   else
   {
      rmwReg &= ~RX1_RST;
   }
   
   xWrite(X_REG_RX_CTRL,rmwReg); 
}

/**
 * assert TX 1 tx_rst 
 */
void setTxReset(void)
{
   uint8 rmwReg = xRead(X_REG_TX1_CTRL1);
   
   rmwReg |= TX1_RST;   
   xWrite(X_REG_TX1_CTRL1,rmwReg); 
}

/**
 * clear TX 1 tx_rst 
 */
void clearTxReset(void)
{
   uint8 rmwReg = xRead(X_REG_TX1_CTRL1);
   
   rmwReg &= ~TX1_RST;   
   xWrite(X_REG_TX1_CTRL1,rmwReg); 
}

/**
 * assert TX 1 insert line number 
 */
void setTxInsertLn(void)
{
   uint8 rmwReg = xRead(X_REG_TX1_CTRL1);
   
   rmwReg |= TX1_INSERT_LN;   
   xWrite(X_REG_TX1_CTRL1,rmwReg); 
}

/**
 * clear TX 1 insert line number 
 */
void clearTxInsertLn(void)
{
   uint8 rmwReg = xRead(X_REG_TX1_CTRL1);
   
   rmwReg &= ~TX1_INSERT_LN;   
   xWrite(X_REG_TX1_CTRL1,rmwReg); 
}

/**
 * assert TX 1 insert edh 
 */
void setTxInsertEdh(void)
{
   uint8 rmwReg = xRead(X_REG_TX1_CTRL1);
   
   rmwReg |= TX1_INSERT_EDH;   
   xWrite(X_REG_TX1_CTRL1,rmwReg); 
}

/**
 * clear TX 1 insert edh 
 */
void clearTxInsertEdh(void)
{
   uint8 rmwReg = xRead(X_REG_TX1_CTRL1);
   
   rmwReg &= ~TX1_INSERT_EDH;   
   xWrite(X_REG_TX1_CTRL1,rmwReg); 
}

/**
 * assert TX 1 insert vpid 
 */
void setTxInsertVpid(void)
{
   uint8 rmwReg = xRead(X_REG_TX1_CTRL1);
   
   rmwReg |= TX1_INSERT_VPID;   
   xWrite(X_REG_TX1_CTRL1,rmwReg); 
}

/**
 * clear TX 1 insert vpid 
 */
void clearTxInsertVpid(void)
{
   uint8 rmwReg = xRead(X_REG_TX1_CTRL1);
   
   rmwReg &= ~TX1_INSERT_VPID;   
   xWrite(X_REG_TX1_CTRL1,rmwReg); 
}

/**
 * assert TX 1 overwrite vpid 
 */
void setTxOverwriteVpid(void)
{
   uint8 rmwReg = xRead(X_REG_TX1_CTRL1);
   
   rmwReg |= TX1_OVERWRITE_VPID;   
   xWrite(X_REG_TX1_CTRL1,rmwReg); 
}

/**
 * clear TX 1 overwrite vpid 
 */
void clearTxOverwriteVpid(void)
{
   uint8 rmwReg = xRead(X_REG_TX1_CTRL1);
   
   rmwReg &= ~TX1_OVERWRITE_VPID;   
   xWrite(X_REG_TX1_CTRL1,rmwReg); 
}

/**
 * enable TX 1 vpid line for frame 2
 */
void setTxEnVpidLineF2(void)
{
   uint8 rmwReg = xRead(X_REG_TX1_CTRL1);
   
   rmwReg |= TX1_VPID_LINE_F2_EN;   
   xWrite(X_REG_TX1_CTRL1,rmwReg); 
}

/**
 * disable TX 1 vpid line for frame 2 
 */
void clearTxEnVpidLineF2(void)
{
   uint8 rmwReg = xRead(X_REG_TX1_CTRL1);
   
   rmwReg &= ~TX1_VPID_LINE_F2_EN;   
   xWrite(X_REG_TX1_CTRL1,rmwReg); 
}

/**
 * assert TX 1 insert crc 
 */
void setTxInsertCrc(void)
{
   uint8 rmwReg = xRead(X_REG_TX1_CTRL1);
   
   rmwReg |= TX1_INSERT_CRC;   
   xWrite(X_REG_TX1_CTRL1,rmwReg); 
}

/**
 * clear TX 1 insert crc 
 */
void clearTxInsertCrc(void)
{
   uint8 rmwReg = xRead(X_REG_TX1_CTRL1);
   
   rmwReg &= ~TX1_INSERT_CRC;   
   xWrite(X_REG_TX1_CTRL1,rmwReg); 
}

/**
 * set TX 1 vpid byte 1 
 */
void setTxVpidByte1(uint8 vpid)
{
   xWrite(X_REG_TX1_VPID1,vpid); 
}

/**
 * set TX 1 vpid byte 2 
 */
void setTxVpidByte2(uint8 vpid)
{
   xWrite(X_REG_TX1_VPID2,vpid); 
}

/**
 * set TX 1 vpid byte 3 
 */
void setTxVpidByte3(uint8 vpid)
{
   xWrite(X_REG_TX1_VPID3,vpid); 
}

/**
 * set TX 1 vpid byte 4 
 */
void setTxVpidByte4(uint8 vpid)
{
   xWrite(X_REG_TX1_VPID4,vpid); 
}

/**
 * set TX 1 vpid line number for frame 1 
 */
void setTxVpidLnf1(uint16 ln)
{
   uint8 reg = ln & 0xFF;
   
   xWrite(X_REG_TX1_VPID_LINE_F1_1,reg);
   reg = (ln >> 8) & 0x07;
   xWrite(X_REG_TX1_VPID_LINE_F1_2,reg);
}

/**
 * set TX 1 vpid line number for frame 2 
 */
void setTxVpidLnf2(uint16 ln)
{
   uint8 reg = ln & 0xFF;
   
   xWrite(X_REG_TX1_VPID_LINE_F2_1,reg);
   reg = (ln >> 8) & 0x07;
   xWrite(X_REG_TX1_VPID_LINE_F2_2,reg);
}

/**
 * check if RX 1 or 2 rxusrclk is locked 
 * input = 0 , RX1
 * input = 1 , RX2
 */
uint8 getRxUserClkLock(uint8 input)
{
   uint8 reg = xRead(X_REG_GTP_STAT);
   
   if (input)
   {
      reg &= RXUSRCLK2_LOCKED;
   }
   else
   {
      reg &= RXUSRCLK1_LOCKED;
   }
   
   if (reg)
   	  return LOCKED;
   else
     return UNLOCKED;
}

/**
 * check if TX 1 txusrclk is locked 
 * input = 0 , RX1
 * input = 1 , RX2
 */
uint8 getTxUserClkLock(void)
{
   uint8 reg = xRead(X_REG_GTP_STAT);
   
   reg &= TXUSRCLK1_LOCKED;
   
   if (reg)
   	  return LOCKED;
   else
     return UNLOCKED;
}

/**
 * assert RX 1 or 2 gtp_reset
 */
void setRxGtpReset(uint8 input)
{
   uint8 rmwReg = xRead(X_REG_GTP_CTRL);
   
   if (input)
      rmwReg |= GTP1_GTPRESET0;
   else
      rmwReg |= GTP0_GTPRESET1;
	  
   xWrite(X_REG_GTP_CTRL, rmwReg);
}

/**
 * clear RX 1 or 2 gtp_reset
 */
void clearRxGtpReset(uint8 input)
{
   uint8 rmwReg = xRead(X_REG_GTP_CTRL);
   
   if (input)
      rmwReg &= ~GTP1_GTPRESET0;
   else
      rmwReg &= ~GTP0_GTPRESET1;
	  
   xWrite(X_REG_GTP_CTRL, rmwReg);
}

/**
 * assert TX 1 gtp_reset
 */
void setTxGtpReset(void)
{
   uint8 rmwReg = xRead(X_REG_GTP_CTRL);
   
   rmwReg |= GTP0_GTPRESET0;
   xWrite(X_REG_GTP_CTRL, rmwReg);
}

/**
 * clear TX 1 gtp_reset
 */
void clearTxGtpReset(void)
{
   uint8 rmwReg = xRead(X_REG_GTP_CTRL);
   
   rmwReg &= ~GTP0_GTPRESET0;
   xWrite(X_REG_GTP_CTRL, rmwReg);
}

/**
 * Read Video information from FPGA
 */
void getVidInfo(uint8 input, uint8 cd, VidInfo *info)
{
   uint8 locked = getRxModeLocked(input);
   
   if (info == NULL)
      return;

   info -> standard = UNLOCKED;
   info -> format = 0;
   info -> mValue = 0;
   info -> scan = 0;
   info -> rate = 0;
	  
   if (cd && getRxModeLocked(input))
   {
      if (getRxSdModeLocked(input))
      {
	     info -> standard = LOCK_SD;
	  }
	  else if (getRxHdModeLocked(input))
	  {
	     info -> standard = LOCK_HD;
	  }
	  else if (getRx3gModeLocked(input))
	  {
	     if (getRx3gbLock(input))
		    info -> standard = LOCK_3GB;
		 else
		    info -> standard = LOCK_3GA;
	  }
	  
	  info -> mValue = getRxM(input);
	  
	  if (isRxTLock(input))
	  {
	     info -> scan = getRxScan(input);
		 info -> format = getRxTFormat(input);
	  	 info -> rate = getRxTRate(input);
	  }
	  else
	  {
	     info -> scan = 0;
		 info -> format = 0;
	  	 info -> rate = 0;
	  } 
   }
}

/**
 * Select the desired input
 */
void selectInput(uint8 input)
{
   uint8 rmwReg = xRead(X_REG_TX1_CTRL1);
   
   if (input == RX2)
      rmwReg |= TX1_STREAM_SELECT;
   else
      rmwReg &= ~TX1_STREAM_SELECT;

   xWrite(X_REG_TX1_CTRL1, rmwReg);
}

/**
 * assert RX 1 or 2 rx_pll_rst 
 * input = 0 , RX1
 * input = 1 , RX2
 */
void setRxPllReset(uint8 input)
{
   uint8 rmwReg = xRead(X_REG_RX_CTRL);
   
   if (input)
   {
      rmwReg |= RX2_PLL_RST;
   }
   else
   {
      rmwReg |= RX1_PLL_RST;
   }
   
   xWrite(X_REG_RX_CTRL,rmwReg); 
}

/**
 * clear RX 1 or 2 rx_pll_rst 
 * input = 0 , RX1
 * input = 1 , RX2
 */
void clearRxPllReset(uint8 input)
{
   uint8 rmwReg = xRead(X_REG_RX_CTRL);
   
   if (input)
   {
      rmwReg &= ~RX2_PLL_RST;
   }
   else
   {
      rmwReg &= ~RX1_PLL_RST;
   }
   
   xWrite(X_REG_RX_CTRL,rmwReg); 
}

/**
 * assert Vid Fifo Reset 
 */
void setVidFifoReset(void)
{
   uint8 rmwReg = xRead(X_REG_TX1_CTRL2);
   
   rmwReg |= TX1_VID_FIFO_RST;   
   xWrite(X_REG_TX1_CTRL2,rmwReg); 
}

/**
 * clear Vid Fifo Reset
 */
void clearVidFifoReset(void)
{
   uint8 rmwReg = xRead(X_REG_TX1_CTRL2);
   
   rmwReg &= ~TX1_VID_FIFO_RST;   
   xWrite(X_REG_TX1_CTRL2,rmwReg); 
}

/**
 * assert Tx Dcm Reset 
 */
void setTxDcmReset(void)
{
   uint8 rmwReg = xRead(X_REG_TX1_CTRL2);
   
   rmwReg |= TX1_DCM_RESET;   
   xWrite(X_REG_TX1_CTRL2,rmwReg); 
}

/**
 * clear Tx Dcm Reset
 */
void clearTxDcmReset(void)
{
   uint8 rmwReg = xRead(X_REG_TX1_CTRL2);
   
   rmwReg &= ~TX1_DCM_RESET;   
   xWrite(X_REG_TX1_CTRL2,rmwReg); 
}







/**
 * Read Video standard information from FPGA
 */
uint8 getVidStandard(uint8 input, uint8 cd)
{
   uint8 standard;
   
   if (cd == UNLOCKED)
   {
      standard = UNLOCKED;
   }
   else if (getRxModeLocked(input))
   {
      if (getRxSdModeLocked(input))
      {
	     standard = LOCK_SD;
	  }
	  else if (getRxHdModeLocked(input))
	  {
	     standard = LOCK_HD;
	  }
	  else if (getRx3gModeLocked(input))
	  {
	     if (getRx3gbLock(input))
		    standard = LOCK_3GB;
		 else
		    standard = LOCK_3GA;
	  }
   }
   else
   {
      standard = UNLOCKED;
   }
   
   return standard;
}
