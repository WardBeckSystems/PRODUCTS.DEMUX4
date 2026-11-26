#ifndef __SERDES_H
#define __SERDES_H

#include "common.h"
#include "xspi.h"

/** Check if RX 1 or 2 is locked */
uint8 getRxModeLocked(uint8 input);

/** Check if RX 1 or 2 is locked as SD */
uint8 getRxSdModeLocked(uint8 input);

/** Check if RX 1 or 2 is locked as HD */
uint8 getRxHdModeLocked(uint8 input);

/** Check if RX 1 or 2 is locked as 3G */
uint8 getRx3gModeLocked(uint8 input);

/** Check if RX 1 or 2 is Non integer (1/1.001) */
uint8 getRxM(uint8 input);

/** Check if RX 1 or 2 is Locked to 3G Level B */
uint8 getRx3gbLock(uint8 input);

/** Check if RX 1 or 2 is Interlaced or Progressive */
uint8 getRxScan(uint8 input);

/** Check if RX 1 or 2 format is detected */
uint8 isRxTLock(uint8 input);

/** get RX 1 or 2 format */
uint8 getRxTFormat(uint8 input);

/** get RX 1 or 2 rate */
uint8 getRxTRate(uint8 input);

/** get RX 1 or 2 VPID BYTE 1 */
uint8 getRxVpid1(uint8 input);

/** get RX 1 or 2 VPID BYTE 2 */
uint8 getRxVpid2(uint8 input);

/** get RX 1 or 2 VPID BYTE 3 */
uint8 getRxVpid3(uint8 input);

/** get RX 1 or 2 VPID BYTE 4 */
uint8 getRxVpid4(uint8 input);

/** check if RX 1 or 2 VPID is Valid */
uint8 isRxVpidValid(uint8 input);

/** assert RX 1 or 2 rx_rst */
void setRxReset(uint8 input);

/** clear RX 1 or 2 rx_rst */
void clearRxReset(uint8 input);

/** assert TX 1 tx_rst */
void setTxReset(void);

/** clear TX 1 tx_rst */
void clearTxReset(void);

/** assert TX 1 insert line number */
void setTxInsertLn(void);

/** clear TX 1 insert line number */
void clearTxInsertLn(void);

/** assert TX 1 insert edh */
void setTxInsertEdh(void);

/** clear TX 1 insert edh */
void clearTxInsertEdh(void);

/** assert TX 1 insert vpid */
void setTxInsertVpid(void);

/** clear TX 1 insert vpid */
void clearTxInsertVpid(void);

/** assert TX 1 overwrite vpid */
void setTxOverwriteVpid(void);

/** clear TX 1 overwrite vpid */
void clearTxOverwriteVpid(void);

/** enable TX 1 vpid line for frame 2 */
void setTxEnVpidLineF2(void);

/** disable TX 1 vpid line for frame 2 */
void clearTxEnVpidLineF2(void);

/** assert TX 1 insert crc */
void setTxInsertCrc(void);

/** clear TX 1 insert crc */
void clearTxInsertCrc(void);

/** set TX 1 vpid byte 1 */
void setTxVpidByte1(uint8 vpid);

/** set TX 1 vpid byte 2 */
void setTxVpidByte2(uint8 vpid);

/** set TX 1 vpid byte 3 */
void setTxVpidByte3(uint8 vpid);

/** set TX 1 vpid byte 4 */
void setTxVpidByte4(uint8 vpid);

/** set TX 1 vpid line number for frame 1 */
void setTxVpidLnf1(uint16 ln);

/** set TX 1 vpid line number for frame 2 */
void setTxVpidLnf2(uint16 ln);

/** check if RX 1 or 2 rxusrclk is locked */
uint8 getRxUserClkLock(uint8 input);

/** check if TX 1 txusrclk is locked */
uint8 getTxUserClkLock(void);

/** assert Rx 1 or 2 gtp_reset */
void setRxGtpReset(uint8 input);

/** clear RX 1 or 2 gtp_reset */
void clearRxGtpReset(uint8 input);

/** assert TX 1 gtp_reset */
void setTxGtpReset(void);

/** clear TX 1 gtp_reset */
void clearTxGtpReset(void);

/** Read Video information from FPGA */
void getVidInfo(uint8 input, uint8 cd, VidInfo *info);

/** Select the desired input */
void selectInput(uint8 input);

/** assert RX 1 or 2 rx_pll_rst */
void setRxPllReset(uint8 input);

/** clear RX 1 or 2 rx_pll_rst */
void clearRxPllReset(uint8 input);

uint8 getVidStandard(uint8 input, uint8 cd);

/** assert Vid Fifo Reset */
void setVidFifoReset(void);

/** clear Vid Fifo Reset */
void clearVidFifoReset(void);

/** assert Tx Dcm Reset */
void setTxDcmReset(void);

/** clear Tx Dcm Reset */
void clearTxDcmReset(void);


#endif