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
                            text   00A8   1A68 =   6760. bytes (rel,con,rom)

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
       03B6  si5324.c:si5324Reset
       03DD  _readC1bStat
       03F0  si5324.c:si5324SetBW
       040C  si5324.c:si5324SetClockSelector
       041F  si5324.c:si5324SetOutLevel
       0433  si5324.c:si5324SetManualClock
       0446  si5324.c:si5324SetInBuf
       045A  si5324.c:si5324SelectInput
       046E  si5324.c:si5324EnOuts
       0482  si5324.c:si5324Ical
       0495  si5324.c:si5324SetC1B
       04A9  si5324.c:si5324SetN1HS
       04C6  si5324.c:si5324SetNC1LS
       04E9  si5324.c:si5324SetNC2LS
       050C  si5324.c:si5324SetN2HS
       0529  si5324.c:si5324SetN2LS
       054C  si5324.c:si5324SetN31
       056F  _si5324SetupPll
       05E8  _si5324GetLockStatus
       05F5  si5324.c:si5324SetLockT
       060D  si5324.c:si5324SetFastLock
       0620  _initSi5324
       0639  _si5335Reset
       0657  _si5335SetFsPlan
       066A  _si5335SetAudioClock
       067D  _si5335SetRxRefClk2
       0690  _si5335SetRxRefClk1
       06A3  _initSi5335
       06AD  _setupSi5335
       06C1  sspi.c:sspiSelect
       06C9  sspi.c:sspiWriteByte
       06D9  sspi.c:sspiReadByte
       06E7  _sspiWrite
       06FB  _sspiRead
       0710  _initSSpiSclk
       0713  xspi.c:xRWByte
       0738  xspi.c:xReadWrite
       0748  _xRead
       0750  _xWrite
       075B  _initXSpi
       076A  _initXilinxPins
       0779  _isFpgaReady
       077D  _enableFpga
       077F  _disableFpga
       0781  _getEqCD
       0799  _setCdEqEn
       07AC  _assertRstEqCdSr
       07C1  _clearRstEqCdSr
       07D6  _assertSetEqCdSr
       07E2  _clearSetEqCdSr
       07EE  exaudio.c:setGrpOneOutput
       080F  exaudio.c:setGrpOneInput
       0830  exaudio.c:setGrpTwoOutput
       0851  exaudio.c:setGrpTwoInput
       0872  _setAudGrpInOut
       0886  _initExAes
       088D  _getRxModeLocked
       08A5  _getRxSdModeLocked
       08BD  _getRxHdModeLocked
       08D5  _getRx3gModeLocked
       08ED  _getRxM
       0905  _getRx3gbLock
       091D  _getRxScan
       0935  _isRxTLock
       094D  _getRxTFormat
       0961  _getRxTRate
       0979  _getRxVpid1
       0989  _getRxVpid2
       0999  _getRxVpid3
       09A9  _getRxVpid4
       09B9  _isRxVpidValid
       09CD  _setRxReset
       09E0  _clearRxReset
       09F3  _setTxReset
       09FF  _clearTxReset
       0A0B  _setTxInsertLn
       0A17  _clearTxInsertLn
       0A23  _setTxInsertEdh
       0A2F  _clearTxInsertEdh
       0A3B  _setTxInsertVpid
       0A47  _clearTxInsertVpid
       0A53  _setTxOverwriteVpid
       0A5F  _clearTxOverwriteVpid
       0A6B  _setTxEnVpidLineF2
       0A77  _clearTxEnVpidLineF2
       0A83  _setTxInsertCrc
       0A8F  _clearTxInsertCrc
       0A9B  _setTxVpidByte1
       0AA3  _setTxVpidByte2
       0AAB  _setTxVpidByte3
       0AB3  _setTxVpidByte4
       0ABB  _setTxVpidLnf1
       0AD0  _setTxVpidLnf2
       0AE5  _getRxUserClkLock
       0AF9  _getTxUserClkLock
       0B05  _setRxGtpReset
       0B18  _clearRxGtpReset
       0B2B  _setTxGtpReset
       0B37  _clearTxGtpReset
       0B43  _getVidInfo
       0BA3  _selectInput
       0BB6  _setRxPllReset
       0BC9  _clearRxPllReset
       0BDC  _setVidFifoReset
       0BE8  _clearVidFifoReset
       0BF4  _setTxDcmReset
       0C00  _clearTxDcmReset
       0C0C  _getVidStandard
       0C32  _getHdChannelActive
       0C8E  _setDmxGroupSelect
       0CB8  _setDemuxReset
       0CCD  _clearDemuxReset
       0CE2  _setSwapAes
       0CEE  _clearSwapAes
       0CFA  _getAudioDetect
       0D12  _setAesGenReset
       0D27  _clearAesGenReset
       0D3C  pop_xgset30FC
       0D45  push_xgsetF0FC
       0D47  push_xgset30FC
       0D49  push_xgset00FC
       0D4B  push_xgset003C
       0D50  push_xgset300C
       0D55  pop_xgset300C
       0D5A  push_xgsetF00C
       0D61  pop_xgsetF00C
       0D68  push_xgset303C
       0D6F  pop_xgset303C
       0D76  push_xgsetF03C
       0D7F  pop_xgsetF03C
       0D88  __text_end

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

C:\iccv715avr\lib\crtatmega.o	[ crtatmega.s ]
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

