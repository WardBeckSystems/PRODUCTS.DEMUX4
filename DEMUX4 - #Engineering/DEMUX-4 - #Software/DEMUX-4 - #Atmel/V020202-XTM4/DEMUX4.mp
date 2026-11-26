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
                            text   00AA   1ADE =   6878. bytes (rel,con,rom)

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
       013A  _uart0Receive
       014A  _uart0_rx_isr
       0183  _uart0_tx_isr
       018B  _initTimer0
       0194  _timer0_ocm_isr
       01C8  _getAudioGroups
       01EC  _getSelectedInput
       01F8  _processLockStatus
       0216  _debounceCableCd
       0235  _debounceTxClock
       0254  _debounceVidStandard
       0273  _debounceAudio1Detect
       0292  _debounceAudio2Detect
       02B1  _main
       03F2  si5324.c:si5324Reset
       0419  _readC1bStat
       042C  si5324.c:si5324SetBW
       0448  si5324.c:si5324SetClockSelector
       045B  si5324.c:si5324SetOutLevel
       046F  si5324.c:si5324SetManualClock
       0482  si5324.c:si5324SetInBuf
       0496  si5324.c:si5324SelectInput
       04AA  si5324.c:si5324EnOuts
       04BE  si5324.c:si5324Ical
       04D1  si5324.c:si5324SetC1B
       04E5  si5324.c:si5324SetN1HS
       0502  si5324.c:si5324SetNC1LS
       0525  si5324.c:si5324SetNC2LS
       0548  si5324.c:si5324SetN2HS
       0565  si5324.c:si5324SetN2LS
       0588  si5324.c:si5324SetN31
       05AB  _si5324SetupPll
       0624  _si5324GetLockStatus
       0631  si5324.c:si5324SetLockT
       0649  si5324.c:si5324SetFastLock
       065C  _initSi5324
       0675  _si5335Reset
       0693  _si5335SetFsPlan
       06A6  _si5335SetAudioClock
       06B9  _si5335SetRxRefClk2
       06CC  _si5335SetRxRefClk1
       06DF  _initSi5335
       06E9  _setupSi5335
       06FD  sspi.c:sspiSelect
       0705  sspi.c:sspiWriteByte
       0715  sspi.c:sspiReadByte
       0723  _sspiWrite
       0737  _sspiRead
       074C  _initSSpiSclk
       074F  xspi.c:xRWByte
       0774  xspi.c:xReadWrite
       0784  _xRead
       078C  _xWrite
       0797  _initXSpi
       07A6  _initXilinxPins
       07B5  _isFpgaReady
       07B9  _enableFpga
       07BB  _disableFpga
       07BD  _getEqCD
       07D5  _setCdEqEn
       07E8  _assertRstEqCdSr
       07FD  _clearRstEqCdSr
       0812  _assertSetEqCdSr
       081E  _clearSetEqCdSr
       082A  exaudio.c:setGrpOneOutput
       084B  exaudio.c:setGrpOneInput
       086C  exaudio.c:setGrpTwoOutput
       088D  exaudio.c:setGrpTwoInput
       08AE  _setAudGrpInOut
       08C2  _initExAes
       08C9  _getRxModeLocked
       08E1  _getRxSdModeLocked
       08F9  _getRxHdModeLocked
       0911  _getRx3gModeLocked
       0929  _getRxM
       0941  _getRx3gbLock
       0959  _getRxScan
       0971  _isRxTLock
       0989  _getRxTFormat
       099D  _getRxTRate
       09B5  _getRxVpid1
       09C5  _getRxVpid2
       09D5  _getRxVpid3
       09E5  _getRxVpid4
       09F5  _isRxVpidValid
       0A09  _setRxReset
       0A1C  _clearRxReset
       0A2F  _setTxReset
       0A3B  _clearTxReset
       0A47  _setTxInsertLn
       0A53  _clearTxInsertLn
       0A5F  _setTxInsertEdh
       0A6B  _clearTxInsertEdh
       0A77  _setTxInsertVpid
       0A83  _clearTxInsertVpid
       0A8F  _setTxOverwriteVpid
       0A9B  _clearTxOverwriteVpid
       0AA7  _setTxEnVpidLineF2
       0AB3  _clearTxEnVpidLineF2
       0ABF  _setTxInsertCrc
       0ACB  _clearTxInsertCrc
       0AD7  _setTxVpidByte1
       0ADF  _setTxVpidByte2
       0AE7  _setTxVpidByte3
       0AEF  _setTxVpidByte4
       0AF7  _setTxVpidLnf1
       0B0C  _setTxVpidLnf2
       0B21  _getRxUserClkLock
       0B35  _getTxUserClkLock
       0B41  _setRxGtpReset
       0B54  _clearRxGtpReset
       0B67  _setTxGtpReset
       0B73  _clearTxGtpReset
       0B7F  _getVidInfo
       0BDF  _selectInput
       0BF2  _setRxPllReset
       0C05  _clearRxPllReset
       0C18  _setVidFifoReset
       0C24  _clearVidFifoReset
       0C30  _setTxDcmReset
       0C3C  _clearTxDcmReset
       0C48  _getVidStandard
       0C6E  _getHdChannelActive
       0CCA  _setDmxGroupSelect
       0CF4  _setDemuxReset
       0D09  _clearDemuxReset
       0D1E  _setSwapAes
       0D2A  _clearSwapAes
       0D36  _getAudioDetect
       0D4E  _setAesGenReset
       0D63  _clearAesGenReset
       0D78  pop_xgset30FC
       0D81  push_xgsetF0FC
       0D83  push_xgset30FC
       0D85  push_xgset00FC
       0D87  push_xgset003C
       0D8C  push_xgset300C
       0D91  pop_xgset300C
       0D96  push_xgsetF00C
       0D9D  pop_xgsetF00C
       0DA4  push_xgset303C
       0DAB  pop_xgset303C
       0DB2  push_xgsetF03C
       0DBB  pop_xgsetF03C
       0DC4  __text_end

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

