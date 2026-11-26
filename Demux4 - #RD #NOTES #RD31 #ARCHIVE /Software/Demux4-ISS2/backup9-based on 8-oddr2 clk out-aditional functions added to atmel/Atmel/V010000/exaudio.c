#include "exaudio.h"

/**
 * set group 1 (ex AES1 and ex AES2) as output
 */
static void setGrpOneOutput(void)
{
   uint8 rmwReg;
   
   rmwReg = xRead(X_REG_EX_AUD_CTRL_A);
   rmwReg &= ~(Q2_ON);
   xWrite(X_REG_EX_AUD_CTRL_A, rmwReg);
   
   rmwReg = xRead(X_REG_EX_AUD_CTRL_B);
   rmwReg &= ~(GRP_1_IN_EN);
   xWrite(X_REG_EX_AUD_CTRL_B, rmwReg);
   
   rmwReg = xRead(X_REG_EX_AUD_CTRL_B);
   rmwReg |= (GRP_1_OUT_EN);
   xWrite(X_REG_EX_AUD_CTRL_B, rmwReg);
}

/**
 * set group 1 (ex AES1 and ex AES2) as input
 */
static void setGrpOneInput(void)
{
   uint8 rmwReg;
   
   rmwReg = xRead(X_REG_EX_AUD_CTRL_B);
   rmwReg &= ~(GRP_1_OUT_EN);
   xWrite(X_REG_EX_AUD_CTRL_B, rmwReg);
   
   rmwReg = xRead(X_REG_EX_AUD_CTRL_B);
   rmwReg |= (GRP_1_IN_EN);
   xWrite(X_REG_EX_AUD_CTRL_B, rmwReg);
   
   rmwReg = xRead(X_REG_EX_AUD_CTRL_A);
   rmwReg |= (Q2_ON);
   xWrite(X_REG_EX_AUD_CTRL_A, rmwReg);
}

/**
 * set group 2 (ex AES3 and ex AES4) as output
 */
static void setGrpTwoOutput(void)
{
   uint8 rmwReg;
   
   rmwReg = xRead(X_REG_EX_AUD_CTRL_A);
   rmwReg &= ~(Q4_ON);
   xWrite(X_REG_EX_AUD_CTRL_A, rmwReg);
   
   rmwReg = xRead(X_REG_EX_AUD_CTRL_B);
   rmwReg &= ~(GRP_2_IN_EN);
   xWrite(X_REG_EX_AUD_CTRL_B, rmwReg);
   
   rmwReg = xRead(X_REG_EX_AUD_CTRL_B);
   rmwReg |= (GRP_2_OUT_EN);
   xWrite(X_REG_EX_AUD_CTRL_B, rmwReg);
}

/**
 * set group 2 (ex AES3 and ex AES4) as input
 */
static void setGrpTwoInput(void)
{
   uint8 rmwReg;
   
   rmwReg = xRead(X_REG_EX_AUD_CTRL_B);
   rmwReg &= ~(GRP_2_OUT_EN);
   xWrite(X_REG_EX_AUD_CTRL_B, rmwReg);
   
   rmwReg = xRead(X_REG_EX_AUD_CTRL_B);
   rmwReg |= (GRP_2_IN_EN);
   xWrite(X_REG_EX_AUD_CTRL_B, rmwReg);
   
   rmwReg = xRead(X_REG_EX_AUD_CTRL_A);
   rmwReg |= (Q4_ON);
   xWrite(X_REG_EX_AUD_CTRL_A, rmwReg);
}

/**
 * Set External Audio Group 1 or 2 as In or Out
 */
void setAudGrpInOut(uint8 gr, uint8 io)
{
   if (gr)
   {
      if (io)
	  {
	     setGrpTwoOutput();
	  }
	  else
	  {
	     setGrpTwoInput();
	  }
   }
   else
   {
      if (io)
	  {
	     setGrpOneOutput();
	  }
	  else
	  {
	     setGrpOneInput();
	  }
   }
}

/**
 * Initialize EX AES1 and EX AES3 as output
 */
void initExAes(void)
{
  setAudGrpInOut(EX_AUD_GRP1, AES_OUTPUT);
  setAudGrpInOut(EX_AUD_GRP2, AES_OUTPUT);
}
