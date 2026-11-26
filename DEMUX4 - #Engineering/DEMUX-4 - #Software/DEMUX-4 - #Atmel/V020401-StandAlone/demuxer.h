#ifndef __DEMUXER_H
#define __DEMUXER_H

#include "common.h"
#include "xspi.h"

/** check hd group 1 to 8 channel active */
uint8 getHdChannelActive(uint8 gr);

/** set demux group 1 or 2 group selector */
void setDmxGroupSelect(uint8 gr, uint8 sel);

/** assert group 1 or 2 demuxer reset */
void setDemuxReset(uint8 gr);

/** clear group 1 or 2 demuxer reset */
void clearDemuxReset(uint8 gr);

/** set Swap AES */
void setSwapAes(void);
void setSwapAes2(void); //SA-Add

/** clear Swap AES */
void clearSwapAes(void);
void clearSwapAes2(void);

/** check demux audio detect */
uint8 getAudioDetect(uint8 gr);

void setAesGenReset(uint8 gr);
void clearAesGenReset(uint8 gr);


#endif