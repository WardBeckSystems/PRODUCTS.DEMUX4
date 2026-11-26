NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   008C   0016 =     22. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       008C  __idata_start
       00A2  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   00A2   19AA =   6570. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0051  __text_start
       0051  __start
       0073  _exit
       0074  _initPorts
       008B  _wait
       0093  _initWatchDog
       0097  _initLeds
       009E  _setSdiLed
       00A4  _setGr1Led
       00AA  _setGr2Led
       00B0  _initTestPins
       00B5  _setTestPin
       00B9  _clearTestPin
       00BF  _initUartControlPin
       00C2  _initUart0
       00D8  _uart0RxReset
       00DC  _uart0Transmit
       00E0  _processUart
       014C  _uart0Receive
       015C  _uart0_rx_isr
       0195  _uart0_tx_isr
       019D  _initTimer0
       01A6  _timer0_ocm_isr
       01DA  _setAudioGroups
       0204  _setInputVideo
       020B  _processLockStatus
       0226  _debounceCableCd
       023C  _debounceTxClock
       0252  _debounceRxLock
       0268  _main
       0316  si5324.c:si5324Reset
       033D  _readC1bStat
       0350  si5324.c:si5324SetBW
       036C  si5324.c:si5324SetClockSelector
       037F  si5324.c:si5324SetOutLevel
       0392  si5324.c:si5324SetManualClock
       03A5  si5324.c:si5324SetInBuf
       03B9  si5324.c:si5324SelectInput
       03CC  si5324.c:si5324EnOuts
       03DF  si5324.c:si5324Ical
       03F2  si5324.c:si5324SetC1B
       0406  si5324.c:si5324SetN1HS
       0423  si5324.c:si5324SetNC1LS
       0446  si5324.c:si5324SetNC2LS
       0469  si5324.c:si5324SetN2HS
       0486  si5324.c:si5324SetN2LS
       04A9  si5324.c:si5324SetN31
       04CC  _si5324SetupPll
       0545  _si5324GetLockStatus
       0552  si5324.c:si5324SetLockT
       056A  si5324.c:si5324SetFastLock
       057D  _initSi5324
       0596  _si5335Reset
       05B4  _si5335SetFsPlan
       05C7  _si5335SetAudioClock
       05DA  _si5335SetRxRefClk2
       05ED  _si5335SetRxRefClk1
       0600  _initSi5335
       060A  sspi.c:sspiSelect
       0612  sspi.c:sspiWriteByte
       0622  sspi.c:sspiReadByte
       0630  _sspiWrite
       0644  _sspiRead
       0659  _initSSpiSclk
       065C  xspi.c:xRWByte
       0681  xspi.c:xReadWrite
       0691  _xRead
       0699  _xWrite
       06A4  _initXSpi
       06AC  _initXilinxPins
       06BB  _isFpgaReady
       06BF  _enableFpga
       06C1  _disableFpga
       06C3  _getEqCD
       06DB  _setCdEqEn
       06EA  exaudio.c:setGrpOneOutput
       070B  exaudio.c:setGrpOneInput
       072C  exaudio.c:setGrpTwoOutput
       074D  exaudio.c:setGrpTwoInput
       076E  _setAudGrpInOut
       0782  _initExAes
       0789  _getRxModeLocked
       07A1  _getRxSdModeLocked
       07B9  _getRxHdModeLocked
       07D1  _getRx3gModeLocked
       07E9  _getRxM
       0801  _getRx3gbLock
       0819  _getRxScan
       0831  _isRxTLock
       0849  _getRxTFormat
       085D  _getRxTRate
       0875  _getRxVpid1
       0885  _getRxVpid2
       0895  _getRxVpid3
       08A5  _getRxVpid4
       08B5  _isRxVpidValid
       08C9  _setRxReset
       08DC  _clearRxReset
       08EF  _setTxReset
       08FB  _clearTxReset
       0907  _setTxInsertLn
       0913  _clearTxInsertLn
       091F  _setTxInsertEdh
       092B  _clearTxInsertEdh
       0937  _setTxInsertVpid
       0943  _clearTxInsertVpid
       094F  _setTxOverwriteVpid
       095B  _clearTxOverwriteVpid
       0967  _setTxEnVpidLineF2
       0973  _clearTxEnVpidLineF2
       097F  _setTxInsertCrc
       098B  _clearTxInsertCrc
       0997  _setTxVpidByte1
       099F  _setTxVpidByte2
       09A7  _setTxVpidByte3
       09AF  _setTxVpidByte4
       09B7  _setTxVpidLnf1
       09CC  _setTxVpidLnf2
       09E1  _getRxUserClkLock
       09F5  _getTxUserClkLock
       0A01  _setRxGtpReset
       0A14  _clearRxGtpReset
       0A27  _setTxGtpReset
       0A33  _clearTxGtpReset
       0A3F  _getVidInfo
       0A9F  _selectInput
       0AB2  _setRxPllReset
       0AC5  _clearRxPllReset
       0AD8  _setVidFifoReset
       0AE4  _clearVidFifoReset
       0AF0  _setTxDcmReset
       0AFC  _clearTxDcmReset
       0B08  _getVidStandard
       0B33  _getHdChannelActive
       0B8F  _setHdGroupSelect
       0C48  _setHdDemuxReset
       0C7A  _clearHdDemuxReset
       0CAC  _setSwapAes
       0CB8  _clearSwapAes
       0CC4  _getAudioDetect
       0CDC  push_arg4
       0CDE  push_arg2
       0CE1  pop_xgset30FC
       0CEA  pop_xgsetF0FC
       0CF5  push_xgsetF0FC
       0CF7  push_xgset30FC
       0CF9  push_xgset00FC
       0CFB  push_xgset003C
       0D00  push_xgset300C
       0D05  pop_xgset300C
       0D0A  push_xgsetF00C
       0D11  pop_xgsetF00C
       0D18  push_xgset303C
       0D1F  pop_xgset303C
       0D26  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0016 =     22. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  _fpgaTimer
       0100  __data_start
       0102  _test1
       0103  _test2
       0104  _iCal
       0105  _input
       0106  _pInput
       0107  _group1
       0108  _group2
       0109  _pGroup1
       010A  _pGroup2
       010B  _cableCd
       010C  _cableCounter
       010D  _rxDataPointer
       010F  _vidStandard
       0110  _pStandard
       0111  _txClock
       0112  _txClockCounter
       0113  _rxLockCounter
       0114  _uart_byte1
       0115  _pSwapAud
       0116  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0116   0017 =     23. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0116  __bss_start
       0116  _gr1Audio
       0117  _swapAud
       0118  _audio_swap1
       0119  _uart0_tx_data
       011A  _uart_rx_data1
       011B  _uart_rx_data0
       011C  _vidInfo
       0121  _input_select1
       0122  _audio_select1
       0123  _rxDataBuffer
       012D  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   0054 =     84. bytes (abs,ovr,rom)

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
demuxer.o	[ demuxer.c ]
<library>	[ asave.s, gpop4.s, gpop5.s, gpush.s, gpushx.s, gpushz.s, gpusha.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x8c
data = 0x100
eeprom:0.4096
bootloader:0x1F800.0x20000

