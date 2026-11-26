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
                            text   00A8   1A58 =   6744. bytes (rel,con,rom)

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
       01EF  _processLockStatus
       020D  _debounceCableCd
       022C  _debounceTxClock
       024B  _debounceVidStandard
       026A  _debounceAudio1Detect
       0289  _debounceAudio2Detect
       02A8  _main
       03AE  si5324.c:si5324Reset
       03D5  _readC1bStat
       03E8  si5324.c:si5324SetBW
       0404  si5324.c:si5324SetClockSelector
       0417  si5324.c:si5324SetOutLevel
       042B  si5324.c:si5324SetManualClock
       043E  si5324.c:si5324SetInBuf
       0452  si5324.c:si5324SelectInput
       0466  si5324.c:si5324EnOuts
       047A  si5324.c:si5324Ical
       048D  si5324.c:si5324SetC1B
       04A1  si5324.c:si5324SetN1HS
       04BE  si5324.c:si5324SetNC1LS
       04E1  si5324.c:si5324SetNC2LS
       0504  si5324.c:si5324SetN2HS
       0521  si5324.c:si5324SetN2LS
       0544  si5324.c:si5324SetN31
       0567  _si5324SetupPll
       05E0  _si5324GetLockStatus
       05ED  si5324.c:si5324SetLockT
       0605  si5324.c:si5324SetFastLock
       0618  _initSi5324
       0631  _si5335Reset
       064F  _si5335SetFsPlan
       0662  _si5335SetAudioClock
       0675  _si5335SetRxRefClk2
       0688  _si5335SetRxRefClk1
       069B  _initSi5335
       06A5  _setupSi5335
       06B9  sspi.c:sspiSelect
       06C1  sspi.c:sspiWriteByte
       06D1  sspi.c:sspiReadByte
       06DF  _sspiWrite
       06F3  _sspiRead
       0708  _initSSpiSclk
       070B  xspi.c:xRWByte
       0730  xspi.c:xReadWrite
       0740  _xRead
       0748  _xWrite
       0753  _initXSpi
       0762  _initXilinxPins
       0771  _isFpgaReady
       0775  _enableFpga
       0777  _disableFpga
       0779  _getEqCD
       0791  _setCdEqEn
       07A4  _assertRstEqCdSr
       07B9  _clearRstEqCdSr
       07CE  _assertSetEqCdSr
       07DA  _clearSetEqCdSr
       07E6  exaudio.c:setGrpOneOutput
       0807  exaudio.c:setGrpOneInput
       0828  exaudio.c:setGrpTwoOutput
       0849  exaudio.c:setGrpTwoInput
       086A  _setAudGrpInOut
       087E  _initExAes
       0885  _getRxModeLocked
       089D  _getRxSdModeLocked
       08B5  _getRxHdModeLocked
       08CD  _getRx3gModeLocked
       08E5  _getRxM
       08FD  _getRx3gbLock
       0915  _getRxScan
       092D  _isRxTLock
       0945  _getRxTFormat
       0959  _getRxTRate
       0971  _getRxVpid1
       0981  _getRxVpid2
       0991  _getRxVpid3
       09A1  _getRxVpid4
       09B1  _isRxVpidValid
       09C5  _setRxReset
       09D8  _clearRxReset
       09EB  _setTxReset
       09F7  _clearTxReset
       0A03  _setTxInsertLn
       0A0F  _clearTxInsertLn
       0A1B  _setTxInsertEdh
       0A27  _clearTxInsertEdh
       0A33  _setTxInsertVpid
       0A3F  _clearTxInsertVpid
       0A4B  _setTxOverwriteVpid
       0A57  _clearTxOverwriteVpid
       0A63  _setTxEnVpidLineF2
       0A6F  _clearTxEnVpidLineF2
       0A7B  _setTxInsertCrc
       0A87  _clearTxInsertCrc
       0A93  _setTxVpidByte1
       0A9B  _setTxVpidByte2
       0AA3  _setTxVpidByte3
       0AAB  _setTxVpidByte4
       0AB3  _setTxVpidLnf1
       0AC8  _setTxVpidLnf2
       0ADD  _getRxUserClkLock
       0AF1  _getTxUserClkLock
       0AFD  _setRxGtpReset
       0B10  _clearRxGtpReset
       0B23  _setTxGtpReset
       0B2F  _clearTxGtpReset
       0B3B  _getVidInfo
       0B9B  _selectInput
       0BAE  _setRxPllReset
       0BC1  _clearRxPllReset
       0BD4  _setVidFifoReset
       0BE0  _clearVidFifoReset
       0BEC  _setTxDcmReset
       0BF8  _clearTxDcmReset
       0C04  _getVidStandard
       0C2A  _getHdChannelActive
       0C86  _setDmxGroupSelect
       0CB0  _setDemuxReset
       0CC5  _clearDemuxReset
       0CDA  _setSwapAes
       0CE6  _clearSwapAes
       0CF2  _getAudioDetect
       0D0A  _setAesGenReset
       0D1F  _clearAesGenReset
       0D34  pop_xgset30FC
       0D3D  push_xgsetF0FC
       0D3F  push_xgset30FC
       0D41  push_xgset00FC
       0D43  push_xgset003C
       0D48  push_xgset300C
       0D4D  pop_xgset300C
       0D52  push_xgsetF00C
       0D59  pop_xgsetF00C
       0D60  push_xgset303C
       0D67  pop_xgset303C
       0D6E  push_xgsetF03C
       0D77  pop_xgsetF03C
       0D80  __text_end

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

