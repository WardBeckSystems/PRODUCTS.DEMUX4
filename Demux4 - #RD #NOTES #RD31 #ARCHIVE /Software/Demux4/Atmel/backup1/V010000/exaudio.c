#include "exaudio.h"

/**
 * set group 1 (ex AES1 and ex AES2) as output
 */
void setGrpOneOutput(void)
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
void setGrpOneInput(void)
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
 * set group 2 (ex AES1 and ex AES2) as output
 */
void setGrpTwoOutput(void)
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
 * set group 2 (ex AES1 and ex AES2) as input
 */
void setGrpTwoInput(void)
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


