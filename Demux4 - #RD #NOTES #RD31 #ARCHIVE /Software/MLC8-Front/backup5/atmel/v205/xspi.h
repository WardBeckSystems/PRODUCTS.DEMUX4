#ifndef __XSPI_H
#define __XSPI_H

#include "common.h"

// definition of registers
#define X_REG_PUSHBUTTON					0x04

// definition of values
#define X_READ_FLAG    0x80          // set MSB of address for read

#define X_CS_HIGH     	(X_CS_PORT |=  X_CS_BIT)
#define X_CS_LOW      	(X_CS_PORT &= ~X_CS_BIT)

#define X_SCLK_HIGH   	(X_SCLK_PORT |=  X_SCLK_BIT)
#define X_SCLK_LOW    	(X_SCLK_PORT &= ~X_SCLK_BIT)

#define X_MOSI_HIGH   	(X_MOSI_PORT |=  X_MOSI_BIT)
#define X_MOSI_LOW   	(X_MOSI_PORT &= ~X_MOSI_BIT)

#define X_MISO_READ   	(X_MISO_PIN & X_MISO_BIT)

#define X_RESET_ASSERT  (X_RESET_PORT &= ~X_RESET_BIT)
#define X_RESET_CLEAR	(X_RESET_PORT |=  X_RESET_BIT)

// function prototypes
/** initialize the io pins to talk to the fpga */
void  initXSpi(void);

/** read an 8-bit value from the specified address */
uint8 xRead(uint8 address);

/** write an 8-bit value to the specified address */
void xWrite(uint8 address, uint8 value);

#endif
