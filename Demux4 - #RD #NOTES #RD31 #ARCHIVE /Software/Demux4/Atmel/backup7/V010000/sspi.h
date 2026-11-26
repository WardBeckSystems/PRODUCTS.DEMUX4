#ifndef __SSPI_H
#define __SSPI_H

#include "common.h"
#include "xspi.h"

// IO pins are same as fpga
//#define SSPI_SCLK_HIGH     X_SCLK_LOW
//#define SSPI_SCLK_LOW      X_SCLK_HIGH

#define SSPI_SCLK_HIGH     S_SCLK_PORT &= ~S_SCLK_BIT
#define SSPI_SCLK_LOW      S_SCLK_PORT |= S_SCLK_BIT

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
#define SI5324_CS_MASK			0x02

/** write a 8-bit word to the selected sspi device. */
void sspiWrite(uint8 device, uint8 addr, uint8 data);

/** read a 8-bit word from the selected sspi device. */
uint8 sspiRead(uint8 device, uint8 addr);

/**  initialize the io pin for Si5324 spi sclk */
void  initSSpiSclk(void);


#endif
