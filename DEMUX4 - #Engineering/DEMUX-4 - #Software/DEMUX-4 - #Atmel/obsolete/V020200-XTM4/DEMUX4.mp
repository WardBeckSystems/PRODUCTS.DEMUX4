NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   008C   001B =     27. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       008C  __idata_start
       00A7  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   00A8   1A4C =   6732. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0054  __text_start
       0054  __start
       0076  _exit
       0077  _initPorts
       008E  _wait
       0096  _initWatchDog
       009A  _initLeds
       00A1  _setSdiLed
       00A7  _setGr1Led
       00AD  _setGr2Led
       00B3  _initTestPins
       00B8  _setTestPin
       00BC  _clearTestPin
       00C2  _initUartControlPin
       00C5  _initUart0
       00DB  _uart0RxReset
       00DF  _uart0Transmit
       00E3  _processUart
       0139  _uart0Receive
       0149  _uart0_rx_isr
       0182  _uart0_tx_isr
       018A  _initTimer0
       0193  _timer0_ocm_isr
       01C7  _getAudioGroups
       01EB  _getSelectedInput
       01F7  _processLockStatus
       0215  _debounceCableCd
       0234  _debounceTxClock
       0253  _debounceVidStandard
       0272  _debounceAudio1Detect
       0291  _debounceAudio2Detect
       02B0  _main
       03A8  si5324.c:si5324Reset
       03CF  _readC1bStat
       03E2  si5324.c:si5324SetBW
       03FE  si5324.c:si5324SetClockSelector
       0411  si5324.c:si5324SetOutLevel
       0425  si5324.c:si5324SetManualClock
       0438  si5324.c:si5324SetInBuf
       044C  si5324.c:si5324SelectInput
       0460  si5324.c:si5324EnOuts
       0474  si5324.c:si5324Ical
       0487  si5324.c:si5324SetC1B
       049B  si5324.c:si5324SetN1HS
       04B8  si5324.c:si5324SetNC1LS
       04DB  si5324.c:si5324SetNC2LS
       04FE  si5324.c:si5324SetN2HS
       051B  si5324.c:si5324SetN2LS
       053E  si5324.c:si5324SetN31
       0561  _si5324SetupPll
       05DA  _si5324GetLockStatus
       05E7  si5324.c:si5324SetLockT
       05FF  si5324.c:si5324SetFastLock
       0612  _initSi5324
       062B  _si5335Reset
       0649  _si5335SetFsPlan
       065C  _si5335SetAudioClock
       066F  _si5335SetRxRefClk2
       0682  _si5335SetRxRefClk1
       0695  _initSi5335
       069F  _setupSi5335
       06B3  sspi.c:sspiSelect
       06BB  sspi.c:sspiWriteByte
       06CB  sspi.c:sspiReadByte
       06D9  _sspiWrite
       06ED  _sspiRead
       0702  _initSSpiSclk
       0705  xspi.c:xRWByte
       072A  xspi.c:xReadWrite
       073A  _xRead
       0742  _xWrite
       074D  _initXSpi
       075C  _initXilinxPins
       076B  _isFpgaReady
       076F  _enableFpga
       0771  _disableFpga
       0773  _getEqCD
       078B  _setCdEqEn
       079E  _assertRstEqCdSr
       07B3  _clearRstEqCdSr
       07C8  _assertSetEqCdSr
       07D4  _clearSetEqCdSr
       07E0  exaudio.c:setGrpOneOutput
       0801  exaudio.c:setGrpOneInput
       0822  exaudio.c:setGrpTwoOutput
       0843  exaudio.c:setGrpTwoInput
       0864  _setAudGrpInOut
       0878  _initExAes
       087F  _getRxModeLocked
       0897  _getRxSdModeLocked
       08AF  _getRxHdModeLocked
       08C7  _getRx3gModeLocked
       08DF  _getRxM
       08F7  _getRx3gbLock
       090F  _getRxScan
       0927  _isRxTLock
       093F  _getRxTFormat
       0953  _getRxTRate
       096B  _getRxVpid1
       097B  _getRxVpid2
       098B  _getRxVpid3
       099B  _getRxVpid4
       09AB  _isRxVpidValid
       09BF  _setRxReset
       09D2  _clearRxReset
       09E5  _setTxReset
       09F1  _clearTxReset
       09FD  _setTxInsertLn
       0A09  _clearTxInsertLn
       0A15  _setTxInsertEdh
       0A21  _clearTxInsertEdh
       0A2D  _setTxInsertVpid
       0A39  _clearTxInsertVpid
       0A45  _setTxOverwriteVpid
       0A51  _clearTxOverwriteVpid
       0A5D  _setTxEnVpidLineF2
       0A69  _clearTxEnVpidLineF2
       0A75  _setTxInsertCrc
       0A81  _clearTxInsertCrc
       0A8D  _setTxVpidByte1
       0A95  _setTxVpidByte2
       0A9D  _setTxVpidByte3
       0AA5  _setTxVpidByte4
       0AAD  _setTxVpidLnf1
       0AC2  _setTxVpidLnf2
       0AD7  _getRxUserClkLock
       0AEB  _getTxUserClkLock
       0AF7  _setRxGtpReset
       0B0A  _clearRxGtpReset
       0B1D  _setTxGtpReset
       0B29  _clearTxGtpReset
       0B35  _getVidInfo
       0B95  _selectInput
       0BA8  _setRxPllReset
       0BBB  _clearRxPllReset
       0BCE  _setVidFifoReset
       0BDA  _clearVidFifoReset
       0BE6  _setTxDcmReset
       0BF2  _clearTxDcmReset
       0BFE  _getVidStandard
       0C24  _getHdChannelActive
       0C80  _setDmxGroupSelect
       0CAA  _setDemuxReset
       0CBF  _clearDemuxReset
       0CD4  _setSwapAes
       0CE0  _clearSwapAes
       0CEC  _getAudioDetect
       0D04  _setAesGenReset
       0D19  _clearAesGenReset
       0D2E  pop_xgset30FC
       0D37  push_xgsetF0FC
       0D39  push_xgset30FC
       0D3B  push_xgset00FC
       0D3D  push_xgset003C
       0D42  push_xgset300C
       0D47  pop_xgset300C
       0D4C  push_xgsetF00C
       0D53  pop_xgsetF00C
       0D5A  push_xgset303C
       0D61  pop_xgset303C
       0D68  push_xgsetF03C
       0D71  pop_xgsetF03C
       0D7A  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   001B =     27. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  _test1
       0100  __data_start
       0101  _test2
       0102  _iCal
       0103  _input
       0104  _pInput
       0105  _group1
       0106  _group2
       0107  _pGroup1
       0108  _pGroup2
       0109  _cableCd
       010A  _cableCounter
       010C  _rxDataPointer
       010E  _vidStandard
       010F  _pStandard
       0110  _txClock
       0111  _txClockCounter
       0113  _rxLockCounter
       0115  _uart_byte1
       0116  _pSwapAud
       0117  _audio1DetectCounter
       0119  _audio2DetectCounter
       011B  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   011B   0018 =     24. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       011B  __bss_start
       011B  _gr2Audio
       011C  _gr1Audio
       011D  _swapAud
       011E  _audio_swap1
       011F  _uart0_tx_data
       0120  _uart_rx_data1
       0121  _uart_rx_data0
       0122  _vidInfo
       0127  _input_select1
       0128  _audio_select1
       0129  _rxDataBuffer
       0133  __bss_end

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
<library>	[ gpop4.s, gpush.s, gpushx.s, gpushz.s, gpusha.s, gpushb.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x8c
data = 0x100
eeprom:0.4096
bootloader:0x1F800.0x20000

