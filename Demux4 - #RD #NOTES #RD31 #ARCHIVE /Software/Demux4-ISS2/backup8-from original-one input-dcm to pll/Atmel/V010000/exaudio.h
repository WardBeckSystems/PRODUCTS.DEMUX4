#ifndef __EXAUDIO_H
#define __EXAUDIO_H

#include "common.h"
#include "xspi.h"

#define EX_AUD_GRP1			0x00
#define EX_AUD_GRP2			0x01

#define AES_INPUT			0x00
#define AES_OUTPUT			0x01
 
/** Set External Audio Group 1 or 2 as In or Out */
void setAudGrpInOut(uint8 gr, uint8 io);

/** Initialize EX AES1 and EX AES3 as output */
void initExAes(void);

#endif
