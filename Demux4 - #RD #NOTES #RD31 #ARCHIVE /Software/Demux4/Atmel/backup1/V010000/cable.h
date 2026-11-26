#ifndef __CABLE_H
#define __CABLE_H

#include <iom128v.h>
#include <macros.h>

#include "common.h"
#include "xspi.h"

/** Check Carrier Detect of each cable equalizer */
uint8 getEqCD(uint8 device);

/** Set EQ Enable of the cable driver */
void setCdEqEn(uint8 en);

#endif