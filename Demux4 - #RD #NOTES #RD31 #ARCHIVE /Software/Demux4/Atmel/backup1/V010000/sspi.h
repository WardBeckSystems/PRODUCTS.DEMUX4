#ifndef __SSPI_H
#define __SSPI_H

#include <iom128v.h>
#include <macros.h>

#include "common.h"
#include "xspi.h"

// IO pins are same as fpga
#define SSPI_SCLK_HIGH     X_SCLK_HIGH
#define SSPI_SCLK_LOW      X_SCLK_LOW

#define SSPI_MOSI_HIGH     X_MOSI_HIGH
#define SSPI_MOSI_LOW      X_MOSI_LOW

#define SSPI_MISO_READ     X_MISO_READ

//SSPI Commands
#define SSPI_SET_ADDRESS   		0x00
#define	SSPI_WRITE				0x40
#define SSPI_READ				0x80

//SSPI Devices
#define SI5324_1				SI5324_1_CS
#define SI5324_NON				0x00

/** write a 8-bit word to the selected sspi device. */
void sspiWrite(uint8 device, uint8 addr, uint8 data);

/** read a 8-bit word from the selected sspi device. */
uint8 sspiRead(uint8 device, uint8 addr);

#endif
