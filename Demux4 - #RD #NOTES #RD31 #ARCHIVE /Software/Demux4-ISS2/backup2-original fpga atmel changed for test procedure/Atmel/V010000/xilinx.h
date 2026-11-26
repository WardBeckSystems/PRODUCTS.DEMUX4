#ifndef __XILINX_H
#define __XILINX_H

#include "common.h"

/** initialize pins for controlling fpga */
void initXilinxPins(void);

/** Check if fpga is Configured */
uint8 isFpgaReady(void);

/** take the fpga out of reset */
void enableFpga(void);

/** put the fpga in reset */
void disableFpga(void);

#endif
