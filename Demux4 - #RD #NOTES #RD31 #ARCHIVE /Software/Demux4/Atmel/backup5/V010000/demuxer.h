#ifndef __DEMUXER_H
#define __DEMUXER_H

#include "common.h"
#include "xspi.h"

/** check hd group 1 to 8 channel active */
uint8 getHdChannelActive(uint8 gr);

/** set hd group 1 to 8 group selector */
void setHdGroupSelect(uint8 input, uint8 gr, uint8 sel);

/** assert hd group 1 to 8 demuxer reset */
void setHdDemuxReset(uint8 input, uint8 gr);

/** clear hd group 1 to 8 demuxer reset */
void clearHdDemuxReset(uint8 input, uint8 gr);

/** set Swap AES */
void setSwapAes(void);

/** clear Swap AES */
void clearSwapAes(void);

/** check demux audio detect */
uint8 getAudioDetect(uint8 gr);


#endif