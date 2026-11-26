#ifndef __SERDES_H
#define __SERDES_H

#include <iom128v.h>
#include <macros.h>

#include "common.h"
#include "xspi.h"

/** Check if RX 1 or 2 is locked */
uint8 getRxModeLocked(uint8 input);

/** Check if RX 1 or 2 is locked as SD */
uint8 getRxSdModeLocked(uint8 input);

/** Check if RX 1 or 2 is locked as HD */
uint8 getRxHdModeLocked(uint8 input);

/** Check if RX 1 or 2 is locked as 3G */
uint8 getRx3gModeLocked(uint8 input);

/** Check if RX 1 or 2 is Non integer (1/1.001) */
uint8 getRxM(uint8 input);

/** Check if RX 1 or 2 is Locked to 3G Level B */
uint8 getRx3gbLock(uint8 input);

/** Check if RX 1 or 2 is Interlaced or Progressive */
uint8 getRxScan(uint8 input);

/** Check if RX 1 or 2 format is detected */
uint8 isRxTLock(uint8 input);



#endif