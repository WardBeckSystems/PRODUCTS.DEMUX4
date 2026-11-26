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
                            text   00A8   1AC8 =   6856. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0054  __start
       0054  __text_start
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
       03FD  si5324.c:si5324Reset
       0424  _readC1bStat
       0437  si5324.c:si5324SetBW
       0453  si5324.c:si5324SetClockSelector
       0466  si5324.c:si5324SetOutLevel
       0479  si5324.c:si5324SetManualClock
       048C  si5324.c:si5324SetInBuf
       04A0  si5324.c:si5324SelectInput
       04B3  si5324.c:si5324EnOuts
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
       06F1  sspi.c:sspiSelect
       06F9  sspi.c:sspiWriteByte
       0709  sspi.c:sspiReadByte
       0717  _sspiWrite
       072B  _sspiRead
       0740  _initSSpiSclk
       0743  xspi.c:xRWByte
       0768  xspi.c:xReadWrite
       0778  _xRead
       0780  _xWrite
       078B  _initXSpi
       079A  _initXilinxPins
       07A9  _isFpgaReady
       07AD  _enableFpga
       07AF  _disableFpga
       07B1  _getEqCD
       07C9  _setCdEqEn
       07DC  _assertRstEqCdSr
       07F1  _clearRstEqCdSr
       0806  _assertSetEqCdSr
       0812  _clearSetEqCdSr
       081E  exaudio.c:setGrpOneOutput
       083F  exaudio.c:setGrpOneInput
       0860  exaudio.c:setGrpTwoOutput
       0881  exaudio.c:setGrpTwoInput
       08A2  _setAudGrpInOut
       08B6  _initExAes
       08BD  _getRxModeLocked
       08D5  _getRxSdModeLocked
       08ED  _getRxHdModeLocked
       0905  _getRx3gModeLocked
       091D  _getRxM
       0935  _getRx3gbLock
       094D  _getRxScan
       0965  _isRxTLock
       097D  _getRxTFormat
       0991  _getRxTRate
       09A9  _getRxVpid1
       09B9  _getRxVpid2
       09C9  _getRxVpid3
       09D9  _getRxVpid4
       09E9  _isRxVpidValid
       09FD  _setRxReset
       0A10  _clearRxReset
       0A23  _setTxReset
       0A2F  _clearTxReset
       0A3B  _setTxInsertLn
       0A47  _clearTxInsertLn
       0A53  _setTxInsertEdh
       0A5F  _clearTxInsertEdh
       0A6B  _setTxInsertVpid
       0A77  _clearTxInsertVpid
       0A83  _setTxOverwriteVpid
       0A8F  _clearTxOverwriteVpid
       0A9B  _setTxEnVpidLineF2
       0AA7  _clearTxEnVpidLineF2
       0AB3  _setTxInsertCrc
       0ABF  _clearTxInsertCrc
       0ACB  _setTxVpidByte1
       0AD3  _setTxVpidByte2
       0ADB  _setTxVpidByte3
       0AE3  _setTxVpidByte4
       0AEB  _setTxVpidLnf1
       0B00  _setTxVpidLnf2
       0B15  _getRxUserClkLock
       0B29  _getTxUserClkLock
       0B35  _setRxGtpReset
       0B48  _clearRxGtpReset
       0B5B  _setTxGtpReset
       0B67  _clearTxGtpReset
       0B73  _getVidInfo
       0BD3  _selectInput
       0BE6  _setRxPllReset
       0BF9  _clearRxPllReset
       0C0C  _setVidFifoReset
       0C18  _clearVidFifoReset
       0C24  _setTxDcmReset
       0C30  _clearTxDcmReset
       0C3C  _getVidStandard
       0C62  _getHdChannelActive
       0CBE  _setDmxGroupSelect
       0CE8  _setDemuxReset
       0CFD  _clearDemuxReset
       0D12  _setSwapAes
       0D1E  _clearSwapAes
       0D2A  _getAudioDetect
       0D42  _setAesGenReset
       0D57  _clearAesGenReset
       0D6C  pop_xgset30FC
       0D75  push_xgsetF0FC
       0D77  push_xgset30FC
       0D79  push_xgset00FC
       0D7B  push_xgset003C
       0D80  push_xgset300C
       0D85  pop_xgset300C
       0D8A  push_xgsetF00C
       0D91  pop_xgsetF00C
       0D98  push_xgset303C
       0D9F  pop_xgset303C
       0DA6  push_xgsetF03C
       0DAF  pop_xgsetF03C
       0DB8  __text_end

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

