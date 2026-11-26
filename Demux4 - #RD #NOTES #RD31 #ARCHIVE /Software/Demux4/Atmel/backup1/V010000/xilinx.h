#ifndef __XILINX_H
#define __XILINX_H

#include <iom128v.h>
#include <macros.h>

#include "common.h"

#define XILINX_RESET_PORT		PORTC
#define XILINX_RESET_DDR		DDRC
#define XILINX_RESET_BIT		BIT0

#define XILINX_READY_PORT		PORTG
#define XILINX_READY_DDR		DDRG
#define XILINX_READY_PIN		PING
#define XILINX_READY_BIT		BIT3

/** initialize pins for controlling fpga */
void initXilinxPins(void);

/** Check if fpga is Configured */
uint8 isFPGAReady(void);

/** take the fpga out of reset */
void enableFPGA(void);

/** put the fpga in reset */
void disableFPGA(void);

#endif
