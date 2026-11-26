NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   008C   001E =     30. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       008C  __idata_start
       00AA  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   00AA   1AEE =   6894. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0055  __text_start
       0055  __start
       0077  _exit
       0078  _initPorts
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
       0202  _getSelectedInput
       020E  _processLockStatus
       022C  _debounceCableCd
       024B  _debounceTxClock
       026A  _debounceVidStandard
       0289  _debounceAudio1Detect
       02A8  _debounceAudio2Detect
       02C7  _main
       03FA  si5324.c:si5324Reset
       0421  _readC1bStat
       0434  si5324.c:si5324SetBW
       0450  si5324.c:si5324SetClockSelector
       0463  si5324.c:si5324SetOutLevel
       0477  si5324.c:si5324SetManualClock
       048A  si5324.c:si5324SetInBuf
       049E  si5324.c:si5324SelectInput
       04B2  si5324.c:si5324EnOuts
       04C6  si5324.c:si5324Ical
       04D9  si5324.c:si5324SetC1B
       04ED  si5324.c:si5324SetN1HS
       050A  si5324.c:si5324SetNC1LS
       052D  si5324.c:si5324SetNC2LS
       0550  si5324.c:si5324SetN2HS
       056D  si5324.c:si5324SetN2LS
       0590  si5324.c:si5324SetN31
       05B3  _si5324SetupPll
       062C  _si5324GetLockStatus
       0639  si5324.c:si5324SetLockT
       0651  si5324.c:si5324SetFastLock
       0664  _initSi5324
       067D  _si5335Reset
       069B  _si5335SetFsPlan
       06AE  _si5335SetAudioClock
       06C1  _si5335SetRxRefClk2
       06D4  _si5335SetRxRefClk1
       06E7  _initSi5335
       06F1  _setupSi5335
       0705  sspi.c:sspiSelect
       070D  sspi.c:sspiWriteByte
       071D  sspi.c:sspiReadByte
       072B  _sspiWrite
       073F  _sspiRead
       0754  _initSSpiSclk
       0757  xspi.c:xRWByte
       077C  xspi.c:xReadWrite
       078C  _xRead
       0794  _xWrite
       079F  _initXSpi
       07AE  _initXilinxPins
       07BD  _isFpgaReady
       07C1  _enableFpga
       07C3  _disableFpga
       07C5  _getEqCD
       07DD  _setCdEqEn
       07F0  _assertRstEqCdSr
       0805  _clearRstEqCdSr
       081A  _assertSetEqCdSr
       0826  _clearSetEqCdSr
       0832  exaudio.c:setGrpOneOutput
       0853  exaudio.c:setGrpOneInput
       0874  exaudio.c:setGrpTwoOutput
       0895  exaudio.c:setGrpTwoInput
       08B6  _setAudGrpInOut
       08CA  _initExAes
       08D1  _getRxModeLocked
       08E9  _getRxSdModeLocked
       0901  _getRxHdModeLocked
       0919  _getRx3gModeLocked
       0931  _getRxM
       0949  _getRx3gbLock
       0961  _getRxScan
       0979  _isRxTLock
       0991  _getRxTFormat
       09A5  _getRxTRate
       09BD  _getRxVpid1
       09CD  _getRxVpid2
       09DD  _getRxVpid3
       09ED  _getRxVpid4
       09FD  _isRxVpidValid
       0A11  _setRxReset
       0A24  _clearRxReset
       0A37  _setTxReset
       0A43  _clearTxReset
       0A4F  _setTxInsertLn
       0A5B  _clearTxInsertLn
       0A67  _setTxInsertEdh
       0A73  _clearTxInsertEdh
       0A7F  _setTxInsertVpid
       0A8B  _clearTxInsertVpid
       0A97  _setTxOverwriteVpid
       0AA3  _clearTxOverwriteVpid
       0AAF  _setTxEnVpidLineF2
       0ABB  _clearTxEnVpidLineF2
       0AC7  _setTxInsertCrc
       0AD3  _clearTxInsertCrc
       0ADF  _setTxVpidByte1
       0AE7  _setTxVpidByte2
       0AEF  _setTxVpidByte3
       0AF7  _setTxVpidByte4
       0AFF  _setTxVpidLnf1
       0B14  _setTxVpidLnf2
       0B29  _getRxUserClkLock
       0B3D  _getTxUserClkLock
       0B49  _setRxGtpReset
       0B5C  _clearRxGtpReset
       0B6F  _setTxGtpReset
       0B7B  _clearTxGtpReset
       0B87  _getVidInfo
       0BE7  _selectInput
       0BFA  _setRxPllReset
       0C0D  _clearRxPllReset
       0C20  _setVidFifoReset
       0C2C  _clearVidFifoReset
       0C38  _setTxDcmReset
       0C44  _clearTxDcmReset
       0C50  _getVidStandard
       0C76  _getHdChannelActive
       0CD2  _setDmxGroupSelect
       0CFC  _setDemuxReset
       0D11  _clearDemuxReset
       0D26  _setSwapAes
       0D32  _clearSwapAes
       0D3E  _getAudioDetect
       0D56  _setAesGenReset
       0D6B  _clearAesGenReset
       0D80  pop_xgset30FC
       0D89  push_xgsetF0FC
       0D8B  push_xgset30FC
       0D8D  push_xgset00FC
       0D8F  push_xgset003C
       0D94  push_xgset300C
       0D99  pop_xgset300C
       0D9E  push_xgsetF00C
       0DA5  pop_xgsetF00C
       0DAC  push_xgset303C
       0DB3  pop_xgset303C
       0DBA  push_xgsetF03C
       0DC3  pop_xgsetF03C
       0DCC  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   001E =     30. bytes (rel,con,ram)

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
       011B  _unlock_counter
       011D  _lock3gb
       011E  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   011E   0018 =     24. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       011E  __bss_start
       011E  _gr2Audio
       011F  _gr1Audio
       0120  _swapAud
       0121  _audio_swap1
       0122  _uart0_tx_data
       0123  _uart_rx_data1
       0124  _uart_rx_data0
       0125  _vidInfo
       012A  _input_select1
       012B  _audio_select1
       012C  _rxDataBuffer
       0136  __bss_end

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

