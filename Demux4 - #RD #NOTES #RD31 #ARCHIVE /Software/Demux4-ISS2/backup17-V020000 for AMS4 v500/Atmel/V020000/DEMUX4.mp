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
                            text   00A8   1A78 =   6776. bytes (rel,con,rom)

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
       014F  _uart0Receive
       015F  _uart0_rx_isr
       0198  _uart0_tx_isr
       01A0  _initTimer0
       01A9  _timer0_ocm_isr
       01DD  _getAudioGroups
       0201  _getSelectedInput
       020D  _processLockStatus
       022B  _debounceCableCd
       024A  _debounceTxClock
       0269  _debounceVidStandard
       0288  _debounceAudio1Detect
       02A7  _debounceAudio2Detect
       02C6  _main
       03BE  si5324.c:si5324Reset
       03E5  _readC1bStat
       03F8  si5324.c:si5324SetBW
       0414  si5324.c:si5324SetClockSelector
       0427  si5324.c:si5324SetOutLevel
       043B  si5324.c:si5324SetManualClock
       044E  si5324.c:si5324SetInBuf
       0462  si5324.c:si5324SelectInput
       0476  si5324.c:si5324EnOuts
       048A  si5324.c:si5324Ical
       049D  si5324.c:si5324SetC1B
       04B1  si5324.c:si5324SetN1HS
       04CE  si5324.c:si5324SetNC1LS
       04F1  si5324.c:si5324SetNC2LS
       0514  si5324.c:si5324SetN2HS
       0531  si5324.c:si5324SetN2LS
       0554  si5324.c:si5324SetN31
       0577  _si5324SetupPll
       05F0  _si5324GetLockStatus
       05FD  si5324.c:si5324SetLockT
       0615  si5324.c:si5324SetFastLock
       0628  _initSi5324
       0641  _si5335Reset
       065F  _si5335SetFsPlan
       0672  _si5335SetAudioClock
       0685  _si5335SetRxRefClk2
       0698  _si5335SetRxRefClk1
       06AB  _initSi5335
       06B5  _setupSi5335
       06C9  sspi.c:sspiSelect
       06D1  sspi.c:sspiWriteByte
       06E1  sspi.c:sspiReadByte
       06EF  _sspiWrite
       0703  _sspiRead
       0718  _initSSpiSclk
       071B  xspi.c:xRWByte
       0740  xspi.c:xReadWrite
       0750  _xRead
       0758  _xWrite
       0763  _initXSpi
       0772  _initXilinxPins
       0781  _isFpgaReady
       0785  _enableFpga
       0787  _disableFpga
       0789  _getEqCD
       07A1  _setCdEqEn
       07B4  _assertRstEqCdSr
       07C9  _clearRstEqCdSr
       07DE  _assertSetEqCdSr
       07EA  _clearSetEqCdSr
       07F6  exaudio.c:setGrpOneOutput
       0817  exaudio.c:setGrpOneInput
       0838  exaudio.c:setGrpTwoOutput
       0859  exaudio.c:setGrpTwoInput
       087A  _setAudGrpInOut
       088E  _initExAes
       0895  _getRxModeLocked
       08AD  _getRxSdModeLocked
       08C5  _getRxHdModeLocked
       08DD  _getRx3gModeLocked
       08F5  _getRxM
       090D  _getRx3gbLock
       0925  _getRxScan
       093D  _isRxTLock
       0955  _getRxTFormat
       0969  _getRxTRate
       0981  _getRxVpid1
       0991  _getRxVpid2
       09A1  _getRxVpid3
       09B1  _getRxVpid4
       09C1  _isRxVpidValid
       09D5  _setRxReset
       09E8  _clearRxReset
       09FB  _setTxReset
       0A07  _clearTxReset
       0A13  _setTxInsertLn
       0A1F  _clearTxInsertLn
       0A2B  _setTxInsertEdh
       0A37  _clearTxInsertEdh
       0A43  _setTxInsertVpid
       0A4F  _clearTxInsertVpid
       0A5B  _setTxOverwriteVpid
       0A67  _clearTxOverwriteVpid
       0A73  _setTxEnVpidLineF2
       0A7F  _clearTxEnVpidLineF2
       0A8B  _setTxInsertCrc
       0A97  _clearTxInsertCrc
       0AA3  _setTxVpidByte1
       0AAB  _setTxVpidByte2
       0AB3  _setTxVpidByte3
       0ABB  _setTxVpidByte4
       0AC3  _setTxVpidLnf1
       0AD8  _setTxVpidLnf2
       0AED  _getRxUserClkLock
       0B01  _getTxUserClkLock
       0B0D  _setRxGtpReset
       0B20  _clearRxGtpReset
       0B33  _setTxGtpReset
       0B3F  _clearTxGtpReset
       0B4B  _getVidInfo
       0BAB  _selectInput
       0BBE  _setRxPllReset
       0BD1  _clearRxPllReset
       0BE4  _setVidFifoReset
       0BF0  _clearVidFifoReset
       0BFC  _setTxDcmReset
       0C08  _clearTxDcmReset
       0C14  _getVidStandard
       0C3A  _getHdChannelActive
       0C96  _setDmxGroupSelect
       0CC0  _setDemuxReset
       0CD5  _clearDemuxReset
       0CEA  _setSwapAes
       0CF6  _clearSwapAes
       0D02  _getAudioDetect
       0D1A  _setAesGenReset
       0D2F  _clearAesGenReset
       0D44  pop_xgset30FC
       0D4D  push_xgsetF0FC
       0D4F  push_xgset30FC
       0D51  push_xgset00FC
       0D53  push_xgset003C
       0D58  push_xgset300C
       0D5D  pop_xgset300C
       0D62  push_xgsetF00C
       0D69  pop_xgsetF00C
       0D70  push_xgset303C
       0D77  pop_xgset303C
       0D7E  push_xgsetF03C
       0D87  pop_xgsetF03C
       0D90  __text_end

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

