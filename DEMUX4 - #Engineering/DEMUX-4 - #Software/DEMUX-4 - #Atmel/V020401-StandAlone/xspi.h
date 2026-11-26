#ifndef __XSPI_H
#define __XSPI_H

#include "common.h"

// definition of registers
#define X_REG_SI5324_STAT					0x04
#define SI5324_1_C1B					BIT0

#define X_REG_SI5324_CTRL1		  			0x05
#define SI5324_1_CS						BIT0

#define X_REG_SI5324_CTRL2		  			0x06
#define SI5324_1_RESET					BIT0

#define X_REG_SI5335_STAT					0x07
#define SI5335_LOS						BIT0

#define X_REG_SI5335_CTRL		  	  		0x08
#define SI5335_RESET					BIT0
#define SI5335_OEB0						BIT1
#define SI5335_OEB2						BIT2
#define SI5335_OEB3						BIT3
#define SI5335_FS1						BIT4

#define X_REG_CABLE_STAT		 	  		0x09
#define EQ_1_CD							BIT0
#define EQ_2_CD							BIT1

#define X_REG_CABLE_CTRL		 	 		0x0A
#define CD_1_EQ_EN						BIT0
#define RST_EQ1_CD_SR					BIT2
#define RST_EQ2_CD_SR					BIT3
#define SET_EQ_CD_SR					BIT4

#define X_REG_EX_AUD_CTRL_A		  			0x0B
#define Q2_ON							BIT0
#define Q4_ON							BIT2

#define X_REG_EX_AUD_CTRL_B	  		  		0x0C
#define GRP_1_IN_EN						BIT0
#define GRP_2_IN_EN						BIT1
#define GRP_1_OUT_EN					BIT4
#define GRP_2_OUT_EN					BIT5

#define X_REG_RX1_STAT1						0x0D
#define RX1_MODE_LOCKED					BIT0
#define RX1_MODE_SD						BIT1
#define RX1_MODE_HD						BIT2
#define RX1_MODE_3G						BIT3
#define RX1_BIT_RATE					BIT4
#define RX1_LEVEL_B_3G					BIT5
#define RX1_T_SCAN						BIT6
#define RX1_T_LOCKED					BIT7

#define X_REG_RX1_STAT2 			  		0x0E
#define RX1_T_FAMILY					0x0F
#define RX1_T_RATE						0xF0

#define X_REG_RX1_VPID1			  			0x0F
#define X_REG_RX1_VPID2			 			0x10
#define X_REG_RX1_VPID3 			  		0x11
#define X_REG_RX1_VPID4 			  		0x12

#define X_REG_RX2_STAT1 			  		0x13
#define RX2_MODE_LOCKED					BIT0
#define RX2_MODE_SD						BIT1
#define RX2_MODE_HD						BIT2
#define RX2_MODE_3G						BIT3
#define RX2_BIT_RATE					BIT4
#define RX2_LEVEL_B_3G					BIT5
#define RX2_T_SCAN						BIT6
#define RX2_T_LOCKED					BIT7

#define X_REG_RX2_STAT2 			  		0x14
#define RX2_T_FAMILY					0x0F
#define RX2_T_RATE						0xF0

#define X_REG_RX2_VPID1			  			0x15
#define X_REG_RX2_VPID2 			  		0x16
#define X_REG_RX2_VPID3 			  		0x17
#define X_REG_RX2_VPID4 			  		0x18

#define X_REG_RX_VPID_STAT 					0x19
#define RX1_A_VPID_VALID				BIT0
#define RX2_A_VPID_VALID				BIT1

#define X_REG_RX_CTRL						0x1A
#define RX1_RST							BIT0
#define RX2_RST							BIT1
#define RX1_PLL_RST						BIT2
#define RX2_PLL_RST						BIT3

#define X_REG_TX1_CTRL1 			  		0x1B
#define TX1_RST							BIT0
#define TX1_INSERT_LN					BIT1
#define TX1_INSERT_EDH					BIT2
#define TX1_INSERT_VPID					BIT3
#define TX1_OVERWRITE_VPID				BIT4
#define TX1_VPID_LINE_F2_EN				BIT5
#define TX1_INSERT_CRC					BIT6
#define TX1_STREAM_SELECT				BIT7

#define X_REG_TX1_CTRL2						0x2D
#define TX1_VID_FIFO_RST				BIT0
#define TX1_DCM_RESET					BIT1

#define X_REG_TX1_VPID1 			  		0x1C
#define X_REG_TX1_VPID2 			  		0x1D
#define X_REG_TX1_VPID3 					0x1E
#define X_REG_TX1_VPID4 			  		0x1F
#define X_REG_TX1_VPID_LINE_F1_1			0x20
#define X_REG_TX1_VPID_LINE_F1_2			0x21
#define X_REG_TX1_VPID_LINE_F2_1			0x22
#define X_REG_TX1_VPID_LINE_F2_2 			0x23

#define X_REG_GTP_STAT 			  			0x24
#define RXUSRCLK1_LOCKED				BIT0
#define RXUSRCLK2_LOCKED				BIT1
#define TXUSRCLK1_LOCKED				BIT2

#define X_REG_GTP_CTRL						0x25
#define GTP0_GTPRESET0					BIT0
#define GTP0_GTPRESET1					BIT1
#define GTP1_GTPRESET0					BIT2

#define X_REG_HD_DEMUX_STAT1				0x26
#define DMX_GR1_DETECTED				BIT0
#define DMX_GR2_DETECTED				BIT1

#define HD_GR1_ACTIVE_CHAN					0
#define HD_GR2_ACTIVE_CHAN					4


#define X_REG_HD_DEMUX_STAT2 			  	0x27
#define HD_GR3_ACTIVE_CHAN				0
#define HD_GR4_ACTIVE_CHAN				4

#define X_REG_HD_DEMUX_STAT3				0x28
#define HD_GR5_ACTIVE_CHAN				0
#define HD_GR6_ACTIVE_CHAN				4

#define X_REG_HD_DEMUX_STAT4				0x29
#define HD_GR7_ACTIVE_CHAN				0
#define HD_GR8_ACTIVE_CHAN				4

#define X_REG_DEMUX_CTRL1				    0x2A
#define DMX_GR1_SELECT					0
#define DMX_GR2_SELECT					2
	
#define X_REG_HD_DEMUX_CTRL2 				0x2B
#define HD_GR5_SELECT					0
#define HD_GR6_SELECT					2
#define HD_GR7_SELECT					4
#define HD_GR8_SELECT					6

#define X_REG_DEMUX_CTRL3				    0x2C
#define DMX_GR1_RESET					BIT0
#define DMX_GR2_RESET					BIT1
#define HD_GR3_RESET					BIT2
#define HD_GR4_RESET					BIT3
#define HD_GR5_RESET					BIT4
#define HD_GR6_RESET					BIT5
#define HD_GR7_RESET					BIT6
#define HD_GR8_RESET					BIT7

#define X_REG_INT_AES_CTRL					0x2E
#define SWAP_AES						BIT0
#define RST_GR1_AES						BIT1
#define RST_GR2_AES						BIT2
#define SWAP_AES2						BIT3 //SA-Add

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
