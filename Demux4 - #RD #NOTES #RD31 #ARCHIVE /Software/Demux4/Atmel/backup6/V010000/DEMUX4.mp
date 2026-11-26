NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   008C   0017 =     23. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       008C  __idata_start
       00A3  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   00A4   19E2 =   6626. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0052  __start
       0052  __text_start
       0074  _exit
       0075  _initPorts
       008C  _wait
       0094  _initWatchDog
       0098  _initLeds
       009F  _setSdiLed
       00A5  _setGr1Led
       00AB  _setGr2Led
       00B1  _initTestPins
       00B6  _setTestPin
       00BA  _clearTestPin
       00C0  _initUartControlPin
       00C3  _initUart0
       00D9  _uart0RxReset
       00DD  _uart0Transmit
       00E1  _processUart
       014D  _uart0Receive
       015D  _uart0_rx_isr
       0196  _uart0_tx_isr
       019E  _initTimer0
       01A7  _timer0_ocm_isr
       01DB  _setAudioGroups
       0205  _setInputVideo
       020C  _processLockStatus
       0227  _debounceCableCd
       023D  _debounceTxClock
       0253  _debounceRxLock
       0269  _debounceAudioDetect
       027F  _main
       0333  si5324.c:si5324Reset
       035A  _readC1bStat
       036D  si5324.c:si5324SetBW
       0389  si5324.c:si5324SetClockSelector
       039C  si5324.c:si5324SetOutLevel
       03AF  si5324.c:si5324SetManualClock
       03C2  si5324.c:si5324SetInBuf
       03D6  si5324.c:si5324SelectInput
       03E9  si5324.c:si5324EnOuts
       03FC  si5324.c:si5324Ical
       040F  si5324.c:si5324SetC1B
       0423  si5324.c:si5324SetN1HS
       0440  si5324.c:si5324SetNC1LS
       0463  si5324.c:si5324SetNC2LS
       0486  si5324.c:si5324SetN2HS
       04A3  si5324.c:si5324SetN2LS
       04C6  si5324.c:si5324SetN31
       04E9  _si5324SetupPll
       0562  _si5324GetLockStatus
       056F  si5324.c:si5324SetLockT
       0587  si5324.c:si5324SetFastLock
       059A  _initSi5324
       05B3  _si5335Reset
       05D1  _si5335SetFsPlan
       05E4  _si5335SetAudioClock
       05F7  _si5335SetRxRefClk2
       060A  _si5335SetRxRefClk1
       061D  _initSi5335
       0627  sspi.c:sspiSelect
       062F  sspi.c:sspiWriteByte
       063F  sspi.c:sspiReadByte
       064D  _sspiWrite
       0661  _sspiRead
       0676  _initSSpiSclk
       0679  xspi.c:xRWByte
       069E  xspi.c:xReadWrite
       06AE  _xRead
       06B6  _xWrite
       06C1  _initXSpi
       06C9  _initXilinxPins
       06D8  _isFpgaReady
       06DC  _enableFpga
       06DE  _disableFpga
       06E0  _getEqCD
       06F8  _setCdEqEn
       0707  exaudio.c:setGrpOneOutput
       0728  exaudio.c:setGrpOneInput
       0749  exaudio.c:setGrpTwoOutput
       076A  exaudio.c:setGrpTwoInput
       078B  _setAudGrpInOut
       079F  _initExAes
       07A6  _getRxModeLocked
       07BE  _getRxSdModeLocked
       07D6  _getRxHdModeLocked
       07EE  _getRx3gModeLocked
       0806  _getRxM
       081E  _getRx3gbLock
       0836  _getRxScan
       084E  _isRxTLock
       0866  _getRxTFormat
       087A  _getRxTRate
       0892  _getRxVpid1
       08A2  _getRxVpid2
       08B2  _getRxVpid3
       08C2  _getRxVpid4
       08D2  _isRxVpidValid
       08E6  _setRxReset
       08F9  _clearRxReset
       090C  _setTxReset
       0918  _clearTxReset
       0924  _setTxInsertLn
       0930  _clearTxInsertLn
       093C  _setTxInsertEdh
       0948  _clearTxInsertEdh
       0954  _setTxInsertVpid
       0960  _clearTxInsertVpid
       096C  _setTxOverwriteVpid
       0978  _clearTxOverwriteVpid
       0984  _setTxEnVpidLineF2
       0990  _clearTxEnVpidLineF2
       099C  _setTxInsertCrc
       09A8  _clearTxInsertCrc
       09B4  _setTxVpidByte1
       09BC  _setTxVpidByte2
       09C4  _setTxVpidByte3
       09CC  _setTxVpidByte4
       09D4  _setTxVpidLnf1
       09E9  _setTxVpidLnf2
       09FE  _getRxUserClkLock
       0A12  _getTxUserClkLock
       0A1E  _setRxGtpReset
       0A31  _clearRxGtpReset
       0A44  _setTxGtpReset
       0A50  _clearTxGtpReset
       0A5C  _getVidInfo
       0ABC  _selectInput
       0ACF  _setRxPllReset
       0AE2  _clearRxPllReset
       0AF5  _setVidFifoReset
       0B01  _clearVidFifoReset
       0B0D  _setTxDcmReset
       0B19  _clearTxDcmReset
       0B25  _getVidStandard
       0B50  _getHdChannelActive
       0BAC  _setHdGroupSelect
       0C65  _setHdDemuxReset
       0C97  _clearHdDemuxReset
       0CC9  _setSwapAes
       0CD5  _clearSwapAes
       0CE1  _getAudioDetect
       0CF9  push_arg4
       0CFB  push_arg2
       0CFE  pop_xgset30FC
       0D07  pop_xgsetF0FC
       0D12  push_xgsetF0FC
       0D14  push_xgset30FC
       0D16  push_xgset00FC
       0D18  push_xgset003C
       0D1D  push_xgset300C
       0D22  pop_xgset300C
       0D27  push_xgsetF00C
       0D2E  pop_xgsetF00C
       0D35  push_xgset303C
       0D3C  pop_xgset303C
       0D43  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0017 =     23. bytes (rel,con,ram)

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
       0116  _audioDetectCounter
       0117  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0117   0017 =     23. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0117  __bss_start
       0117  _gr1Audio
       0118  _swapAud
       0119  _audio_swap1
       011A  _uart0_tx_data
       011B  _uart_rx_data1
       011C  _uart_rx_data0
       011D  _vidInfo
       0122  _input_select1
       0123  _audio_select1
       0124  _rxDataBuffer
       012E  __bss_end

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

