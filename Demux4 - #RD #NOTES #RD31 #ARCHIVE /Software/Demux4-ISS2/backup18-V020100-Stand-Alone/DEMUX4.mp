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
                            text   00A8   1A94 =   6804. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0054  __text_start
       0054  __start
       0076  _exit
       0077  _initPorts
       008F  _wait
       0097  _initWatchDog
       009B  _initLeds
       00A2  _setSdiLed
       00A8  _setGr1Led
       00AE  _setGr2Led
       00B4  _initTestPins
       00B9  _setTestPin
       00BD  _clearTestPin
       00C3  _initUartControlPin
       00C6  _initUart0
       00DC  _uart0RxReset
       00E0  _uart0Transmit
       00E4  _processUart
       0150  _uart0Receive
       0160  _uart0_rx_isr
       0199  _uart0_tx_isr
       01A1  _initTimer0
       01AA  _timer0_ocm_isr
       01DE  _getAudioGroups
       020D  _getSelectedInput
       021B  _processLockStatus
       0239  _debounceCableCd
       0258  _debounceTxClock
       0277  _debounceVidStandard
       0296  _debounceAudio1Detect
       02B5  _debounceAudio2Detect
       02D4  _main
       03CC  si5324.c:si5324Reset
       03F3  _readC1bStat
       0406  si5324.c:si5324SetBW
       0422  si5324.c:si5324SetClockSelector
       0435  si5324.c:si5324SetOutLevel
       0449  si5324.c:si5324SetManualClock
       045C  si5324.c:si5324SetInBuf
       0470  si5324.c:si5324SelectInput
       0484  si5324.c:si5324EnOuts
       0498  si5324.c:si5324Ical
       04AB  si5324.c:si5324SetC1B
       04BF  si5324.c:si5324SetN1HS
       04DC  si5324.c:si5324SetNC1LS
       04FF  si5324.c:si5324SetNC2LS
       0522  si5324.c:si5324SetN2HS
       053F  si5324.c:si5324SetN2LS
       0562  si5324.c:si5324SetN31
       0585  _si5324SetupPll
       05FE  _si5324GetLockStatus
       060B  si5324.c:si5324SetLockT
       0623  si5324.c:si5324SetFastLock
       0636  _initSi5324
       064F  _si5335Reset
       066D  _si5335SetFsPlan
       0680  _si5335SetAudioClock
       0693  _si5335SetRxRefClk2
       06A6  _si5335SetRxRefClk1
       06B9  _initSi5335
       06C3  _setupSi5335
       06D7  sspi.c:sspiSelect
       06DF  sspi.c:sspiWriteByte
       06EF  sspi.c:sspiReadByte
       06FD  _sspiWrite
       0711  _sspiRead
       0726  _initSSpiSclk
       0729  xspi.c:xRWByte
       074E  xspi.c:xReadWrite
       075E  _xRead
       0766  _xWrite
       0771  _initXSpi
       0780  _initXilinxPins
       078F  _isFpgaReady
       0793  _enableFpga
       0795  _disableFpga
       0797  _getEqCD
       07AF  _setCdEqEn
       07C2  _assertRstEqCdSr
       07D7  _clearRstEqCdSr
       07EC  _assertSetEqCdSr
       07F8  _clearSetEqCdSr
       0804  exaudio.c:setGrpOneOutput
       0825  exaudio.c:setGrpOneInput
       0846  exaudio.c:setGrpTwoOutput
       0867  exaudio.c:setGrpTwoInput
       0888  _setAudGrpInOut
       089C  _initExAes
       08A3  _getRxModeLocked
       08BB  _getRxSdModeLocked
       08D3  _getRxHdModeLocked
       08EB  _getRx3gModeLocked
       0903  _getRxM
       091B  _getRx3gbLock
       0933  _getRxScan
       094B  _isRxTLock
       0963  _getRxTFormat
       0977  _getRxTRate
       098F  _getRxVpid1
       099F  _getRxVpid2
       09AF  _getRxVpid3
       09BF  _getRxVpid4
       09CF  _isRxVpidValid
       09E3  _setRxReset
       09F6  _clearRxReset
       0A09  _setTxReset
       0A15  _clearTxReset
       0A21  _setTxInsertLn
       0A2D  _clearTxInsertLn
       0A39  _setTxInsertEdh
       0A45  _clearTxInsertEdh
       0A51  _setTxInsertVpid
       0A5D  _clearTxInsertVpid
       0A69  _setTxOverwriteVpid
       0A75  _clearTxOverwriteVpid
       0A81  _setTxEnVpidLineF2
       0A8D  _clearTxEnVpidLineF2
       0A99  _setTxInsertCrc
       0AA5  _clearTxInsertCrc
       0AB1  _setTxVpidByte1
       0AB9  _setTxVpidByte2
       0AC1  _setTxVpidByte3
       0AC9  _setTxVpidByte4
       0AD1  _setTxVpidLnf1
       0AE6  _setTxVpidLnf2
       0AFB  _getRxUserClkLock
       0B0F  _getTxUserClkLock
       0B1B  _setRxGtpReset
       0B2E  _clearRxGtpReset
       0B41  _setTxGtpReset
       0B4D  _clearTxGtpReset
       0B59  _getVidInfo
       0BB9  _selectInput
       0BCC  _setRxPllReset
       0BDF  _clearRxPllReset
       0BF2  _setVidFifoReset
       0BFE  _clearVidFifoReset
       0C0A  _setTxDcmReset
       0C16  _clearTxDcmReset
       0C22  _getVidStandard
       0C48  _getHdChannelActive
       0CA4  _setDmxGroupSelect
       0CCE  _setDemuxReset
       0CE3  _clearDemuxReset
       0CF8  _setSwapAes
       0D04  _clearSwapAes
       0D10  _getAudioDetect
       0D28  _setAesGenReset
       0D3D  _clearAesGenReset
       0D52  pop_xgset30FC
       0D5B  push_xgsetF0FC
       0D5D  push_xgset30FC
       0D5F  push_xgset00FC
       0D61  push_xgset003C
       0D66  push_xgset300C
       0D6B  pop_xgset300C
       0D70  push_xgsetF00C
       0D77  pop_xgsetF00C
       0D7E  push_xgset303C
       0D85  pop_xgset303C
       0D8C  push_xgsetF03C
       0D95  pop_xgsetF03C
       0D9E  __text_end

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
                             bss   011B   001B =     27. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       011B  _gr2Audio
       011B  __bss_start
       011C  _gr1Audio
       011D  _swapAud
       011E  _audio_swap1
       011F  _uart0_tx_data
       0120  _uart_rx_data1
       0121  _uart_rx_data0
       0122  _vidInfo
       0127  _input_selectSA
       0128  _audio_selectSA1
       0129  _audio_selectSA2
       012A  _input_select1
       012B  _audio_select1
       012C  _rxDataBuffer
       0136  __bss_end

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

