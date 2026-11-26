#ifndef __XSPI_H
#define __XSPI_H

#include <iom128v.h>
#include <macros.h>

#include "common.h"

// definition of registers
#define X_REG_SI5324_STAT					0x04
#define SI5324_1_C1B					BIT0

#define X_REG_SI5324_CTRL		  			0x05
#define SI5324_1_RESET					BIT0
#define SI5324_1_CS						BIT1

#define X_REG_SI5335_STAT					0x06
#define SI5335_LOS						BIT0

#define X_REG_SI5335_CTRL		  	  		0x07
#define SI5335_RESET					BIT0
#define SI5335_OEB0						BIT1
#define SI5335_OEB2						BIT2
#define SI5335_OEB3						BIT3
#define SI5335_FS1						BIT4

#define X_REG_CABLE_STAT		 	  		0x08
#define EQ_1_CD							BIT0
#define EQ_2_CD							BIT1

#define X_REG_CABLE_CTRL		 	 		0x09
#define CD_1_EQ_EN						BIT0

#define X_REG_EX_AUD_CTRL_A		  			0x0A
#define Q2_ON							BIT0
#define Q4_ON							BIT2

#define X_REG_EX_AUD_CTRL_B	  		  		0x0B
#define GRP_1_IN_EN						BIT0
#define GRP_2_IN_EN						BIT1
#define GRP_1_OUT_EN					BIT4
#define GRP_2_OUT_EN					BIT5

#define X_REG_RX1_STAT1						0x0C
#define RX1_MODE_LOCKED					BIT0
#define RX1_MODE_SD						BIT1
#define RX1_MODE_HD						BIT2
#define RX1_MODE_3G						BIT3
#define RX1_BIT_RATE					BIT4
#define RX1_LEVEL_B_3G					BIT5
#define RX1_T_SCAN						BIT6
#define RX1_T_LOCKED					BIT7

#define X_REG_RX1_STAT2 			  		0x0D
#define X_REG_RX1_VPID1			  			0x0E
#define X_REG_RX1_VPID2			 			0x0F
#define X_REG_RX1_VPID3 			  		0x10
#define X_REG_RX1_VPID4 			  		0x11

#define X_REG_RX2_STAT1 			  		0x12
#define RX2_MODE_LOCKED					BIT0
#define RX2_MODE_SD						BIT1
#define RX2_MODE_HD						BIT2
#define RX2_MODE_3G						BIT3
#define RX2_BIT_RATE					BIT4
#define RX2_LEVEL_B_3G					BIT5
#define RX2_T_SCAN						BIT6
#define RX2_T_LOCKED					BIT7

#define X_REG_RX2_STAT2 			  		0x13
#define X_REG_RX2_VPID1			  			0x14
#define X_REG_RX2_VPID2 			  		0x15
#define X_REG_RX2_VPID3 			  		0x16
#define X_REG_RX2_VPID4 			  		0x17
#define X_REG_RX_VPID_STAT 					0x18
#define X_REG_RX_CTRL						0x19
#define X_REG_TX1_CTRL 			  			0x1A
#define X_REG_TX1_VPID1 			  		0x1B
#define X_REG_TX1_VPID2 			  		0x1C
#define X_REG_TX1_VPID3 					0x1D
#define X_REG_TX1_VPID4 			  		0x1E
#define X_REG_TX1_VPID_LINE_F1_1			0x1F
#define X_REG_TX1_VPID_LINE_F1_2			0x20
#define X_REG_TX1_VPID_LINE_F2_1			0x21
#define X_REG_TX1_VPID_LINE_F2_2 			0x22
#define X_REG_GTP_STAT 			  			0x23
#define X_REG_GTP_CTRL						0x24
#define X_REG_RX1_DEMUX_STAT1				0x25
#define X_REG_RX1_DEMUX_STAT2 			  	0x26
#define X_REG_RX2_DEMUX_STAT1				0x27
#define X_REG_RX2_DEMUX_STAT2				0x28
#define X_REG_RX1_DEMUX_CTRL				0x29
#define X_REG_RX2_DEMUX_CTRL 				0x2A
#define X_REG_RX_DEMUX_CTRL					0x2B

// definition of values
#define X_READ_FLAG    0x80          // set MSB of address for read

// IO pins
#define X_CS_PORT		PORTC
#define X_CS_DDR	   	DDRC
#define X_CS_BIT	  	BIT1

#define X_SCLK_PORT   	PORTA
#define X_SCLK_DDR		DDRA
#define X_SCLK_BIT		BIT4

#define X_MOSI_PORT		PORTC
#define X_MOSI_DDR		DDRC
#define X_MOSI_BIT		BIT2

#define X_MISO_PORT		PORTC
#define X_MISO_PIN		PINC
#define X_MISO_DDR		DDRC
#define X_MISO_BIT		BIT3

#define X_CS_HIGH     	(X_CS_PORT |= X_CS_BIT)
#define X_CS_LOW      	(X_CS_PORT &= ~X_CS_BIT)

#define X_SCLK_HIGH   	(X_SCLK_PORT |= X_SCLK_BIT)
#define X_SCLK_LOW    	(X_SCLK_PORT &= ~X_SCLK_BIT)

#define X_MOSI_HIGH   	(X_MOSI_PORT |= X_MOSI_BIT)
#define X_MOSI_LOW   	(X_MOSI_PORT &= ~X_MOSI_BIT)

#define X_MISO_READ   	(X_MISO_PIN & X_MISO_BIT)

// function prototypes
/** initialize the io pins to talk to the fpga */
void  xInitSpi(void);

/** read an 8-bit value from the specified address */
uint8 xRead(uint8 address);

/** write an 8-bit value to the specified address */
void xWrite(uint8 address, uint8 value);

#endif
