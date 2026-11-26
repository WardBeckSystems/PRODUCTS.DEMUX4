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
                            text   00A8   1A6E =   6766. bytes (rel,con,rom)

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
       0208  _processLockStatus
       0226  _debounceCableCd
       0245  _debounceTxClock
       0264  _debounceVidStandard
       0283  _debounceAudio1Detect
       02A2  _debounceAudio2Detect
       02C1  _main
       03B9  si5324.c:si5324Reset
       03E0  _readC1bStat
       03F3  si5324.c:si5324SetBW
       040F  si5324.c:si5324SetClockSelector
       0422  si5324.c:si5324SetOutLevel
       0436  si5324.c:si5324SetManualClock
       0449  si5324.c:si5324SetInBuf
       045D  si5324.c:si5324SelectInput
       0471  si5324.c:si5324EnOuts
       0485  si5324.c:si5324Ical
       0498  si5324.c:si5324SetC1B
       04AC  si5324.c:si5324SetN1HS
       04C9  si5324.c:si5324SetNC1LS
       04EC  si5324.c:si5324SetNC2LS
       050F  si5324.c:si5324SetN2HS
       052C  si5324.c:si5324SetN2LS
       054F  si5324.c:si5324SetN31
       0572  _si5324SetupPll
       05EB  _si5324GetLockStatus
       05F8  si5324.c:si5324SetLockT
       0610  si5324.c:si5324SetFastLock
       0623  _initSi5324
       063C  _si5335Reset
       065A  _si5335SetFsPlan
       066D  _si5335SetAudioClock
       0680  _si5335SetRxRefClk2
       0693  _si5335SetRxRefClk1
       06A6  _initSi5335
       06B0  _setupSi5335
       06C4  sspi.c:sspiSelect
       06CC  sspi.c:sspiWriteByte
       06DC  sspi.c:sspiReadByte
       06EA  _sspiWrite
       06FE  _sspiRead
       0713  _initSSpiSclk
       0716  xspi.c:xRWByte
       073B  xspi.c:xReadWrite
       074B  _xRead
       0753  _xWrite
       075E  _initXSpi
       076D  _initXilinxPins
       077C  _isFpgaReady
       0780  _enableFpga
       0782  _disableFpga
       0784  _getEqCD
       079C  _setCdEqEn
       07AF  _assertRstEqCdSr
       07C4  _clearRstEqCdSr
       07D9  _assertSetEqCdSr
       07E5  _clearSetEqCdSr
       07F1  exaudio.c:setGrpOneOutput
       0812  exaudio.c:setGrpOneInput
       0833  exaudio.c:setGrpTwoOutput
       0854  exaudio.c:setGrpTwoInput
       0875  _setAudGrpInOut
       0889  _initExAes
       0890  _getRxModeLocked
       08A8  _getRxSdModeLocked
       08C0  _getRxHdModeLocked
       08D8  _getRx3gModeLocked
       08F0  _getRxM
       0908  _getRx3gbLock
       0920  _getRxScan
       0938  _isRxTLock
       0950  _getRxTFormat
       0964  _getRxTRate
       097C  _getRxVpid1
       098C  _getRxVpid2
       099C  _getRxVpid3
       09AC  _getRxVpid4
       09BC  _isRxVpidValid
       09D0  _setRxReset
       09E3  _clearRxReset
       09F6  _setTxReset
       0A02  _clearTxReset
       0A0E  _setTxInsertLn
       0A1A  _clearTxInsertLn
       0A26  _setTxInsertEdh
       0A32  _clearTxInsertEdh
       0A3E  _setTxInsertVpid
       0A4A  _clearTxInsertVpid
       0A56  _setTxOverwriteVpid
       0A62  _clearTxOverwriteVpid
       0A6E  _setTxEnVpidLineF2
       0A7A  _clearTxEnVpidLineF2
       0A86  _setTxInsertCrc
       0A92  _clearTxInsertCrc
       0A9E  _setTxVpidByte1
       0AA6  _setTxVpidByte2
       0AAE  _setTxVpidByte3
       0AB6  _setTxVpidByte4
       0ABE  _setTxVpidLnf1
       0AD3  _setTxVpidLnf2
       0AE8  _getRxUserClkLock
       0AFC  _getTxUserClkLock
       0B08  _setRxGtpReset
       0B1B  _clearRxGtpReset
       0B2E  _setTxGtpReset
       0B3A  _clearTxGtpReset
       0B46  _getVidInfo
       0BA6  _selectInput
       0BB9  _setRxPllReset
       0BCC  _clearRxPllReset
       0BDF  _setVidFifoReset
       0BEB  _clearVidFifoReset
       0BF7  _setTxDcmReset
       0C03  _clearTxDcmReset
       0C0F  _getVidStandard
       0C35  _getHdChannelActive
       0C91  _setDmxGroupSelect
       0CBB  _setDemuxReset
       0CD0  _clearDemuxReset
       0CE5  _setSwapAes
       0CF1  _clearSwapAes
       0CFD  _getAudioDetect
       0D15  _setAesGenReset
       0D2A  _clearAesGenReset
       0D3F  pop_xgset30FC
       0D48  push_xgsetF0FC
       0D4A  push_xgset30FC
       0D4C  push_xgset00FC
       0D4E  push_xgset003C
       0D53  push_xgset300C
       0D58  pop_xgset300C
       0D5D  push_xgsetF00C
       0D64  pop_xgsetF00C
       0D6B  push_xgset303C
       0D72  pop_xgset303C
       0D79  push_xgsetF03C
       0D82  pop_xgsetF03C
       0D8B  __text_end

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

