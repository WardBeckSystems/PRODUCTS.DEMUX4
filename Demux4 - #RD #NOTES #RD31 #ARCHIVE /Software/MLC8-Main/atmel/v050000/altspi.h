/*******************************************************************************
 * FILENAME:
 *    altspi.h
 *
 * PROJECT:
 *    M6205
 *
 * FILE DESCRIPTION:
 *    Altera Serial Peripheral Interface.
 *
 * REVISION HISTORY:
 *    Glenn Greig (12 August 2010)
 *       Created.
 ******************************************************************************/

#ifndef _ALTSPI_H
#define _ALTSPI_H

#include <iom128v.h>
#include <macros.h>

#include "common.h"
//#include "common/types.h"

// definition of registers
#define ALTERA_REG_LED_1    0x0F          // controls the main LEDs
#define ALTERA_REG_LED_2    0x0E          // secondary LED register
#define ALTERA_REG_EXT_CS   0x11          // controls CS to Gennum devices

// definition of values
#define ALTERA_CS_GS2970    0x01          // selects the GS2970
#define ALTERA_CS_GS2962    0x02          // selects the GS2962
#define ALTERA_CS_NONE      0x00          // deselect all devices

#define ALTERA_READ_FLAG    0x80          // set MSB of address for read

// IO pins
#define ALTERA_CS_HIGH     (PORTC |= BIT2)   // CS on PC2, active high
#define ALTERA_CS_LOW      (PORTC &= ~BIT2)

#define ALTERA_SCLK_HIGH   (PORTC |= BIT0)   // SCLK on PC0
#define ALTERA_SCLK_LOW    (PORTC &= ~BIT0)

#define ALTERA_MOSI_HIGH   (PORTC |= BIT1)   // serial data out on PC1
#define ALTERA_MOSI_LOW    (PORTC &= ~BIT1)

#define ALTERA_MISO_READ   (PINC & BIT3)     // serial data in on PC3

// function prototypes

/** initialize the io pins to talk to the altera */
void  alteraInitSpi(void);

/** read an 8-bit value from the specified address */
unsigned char alteraRead(unsigned char address);

/** write an 8-bit value to the specified address */
void alteraWrite(unsigned char address, unsigned char value);

#endif
