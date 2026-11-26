NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   008C   096C =   2412. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0046  __text_start
       0046  __start
       0068  _exit
       0069  _initPorts
       007F  _wait
       0087  _watchDogInit
       008B  _initDevices
       0099  _main
       009A  si5324.c:si5324Reset
       00C1  _readC1bStat
       00D4  si5324.c:si5324SetBW
       00F0  si5324.c:si5324SetClockSelector
       0103  si5324.c:si5324SetOutLevel
       0116  si5324.c:si5324SetManualClock
       0129  si5324.c:si5324SetInBuf
       013D  si5324.c:si5324SelectInput
       0150  si5324.c:si5324EnOuts
       0163  si5324.c:si5324SetN1HS
       0180  si5324.c:si5324SetNC1LS
       01A3  si5324.c:si5324SetNC2LS
       01C6  si5324.c:si5324SetN2HS
       01E3  si5324.c:si5324SetN2LS
       0206  si5324.c:si5324SetN31
       0229  si5324.c:si5324Ical
       023C  si5324.c:si5324SetC1B
       0250  _initSi5324
       0264  _si5335Reset
       0282  _si5335SetFsPlan
       0295  _si5335SetAudioClock
       02A8  _si5335SetRxRefClk2
       02BB  _si5335SetRxRefClk1
       02CE  _initSi5335
       02D8  sspi.c:sspiSelect
       02E7  sspi.c:sspiWriteByte
       02F7  sspi.c:sspiReadByte
       0305  _sspiWrite
       0319  _sspiRead
       032E  xspi.c:xRWByte
       0347  xspi.c:xReadWrite
       0357  _xRead
       035F  _xWrite
       036A  _xInitSpi
       0372  _initXilinxPins
       037F  _isFPGAReady
       0383  _enableFPGA
       0385  _disableFPGA
       0387  _getEqCD
       039B  _setCdEqEn
       03AA  _setGrpOneOutput
       03CB  _setGrpOneInput
       03EC  _setGrpTwoOutput
       040D  _setGrpTwoInput
       042E  _getRxModeLocked
       0446  _getRxSdModeLocked
       045E  _getRxHdModeLocked
       0476  _getRx3gModeLocked
       048E  _getRxM
       04A6  _getRx3gbLock
       04BE  _getRxScan
       04D6  _isRxTLock
       04EE  push_xgsetF00C
       04F5  pop_xgsetF00C
       04FC  __text_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   0004 =      4. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avr\lib\crtatmega.o	[ crtatmega.s ]
demux4.o	[ demux4.c ]
si5324.o	[ si5324.c ]
si5335.o	[ si5335.c ]
sspi.o	[ sspi.c ]
xspi.o	[ xspi.c ]
xilinx.o	[ xilinx.c ]
cable.o	[ cable.c ]
exaudio.o	[ exaudio.c ]
serdes.o	[ serdes.c ]
<library>	[ gpushz.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x8c
data = 0x100
eeprom:0.4096
bootloader:0x1F800.0x20000

