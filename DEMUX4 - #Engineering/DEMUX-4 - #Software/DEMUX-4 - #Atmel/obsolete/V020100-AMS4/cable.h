#ifndef __CABLE_H
#define __CABLE_H

#include "common.h"
#include "xspi.h"

/** Check Carrier Detect of each cable equalizer */
uint8 getEqCD(uint8 input);

/** Set EQ Enable of the cable driver */
void setCdEqEn(uint8 en);

void assertRstEqCdSr(uint8 input);
void clearRstEqCdSr(uint8 input);

void assertSetEqCdSr(void);
void clearSetEqCdSr(void);

#endif