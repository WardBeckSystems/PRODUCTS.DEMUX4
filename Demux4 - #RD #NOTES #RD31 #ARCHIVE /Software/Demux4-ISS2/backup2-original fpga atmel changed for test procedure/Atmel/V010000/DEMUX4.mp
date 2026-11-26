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
                            text   00A8   1BD4 =   7124. bytes (rel,con,rom)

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
       0483  si5324.c:si5324Reset
       04AA  _readC1bStat
       04BD  si5324.c:si5324SetBW
       04D9  si5324.c:si5324SetClockSelector
       04EC  si5324.c:si5324SetOutLevel
       04FF  si5324.c:si5324SetManualClock
       0512  si5324.c:si5324SetInBuf
       0526  si5324.c:si5324SelectInput
       0539  si5324.c:si5324EnOuts
       054C  si5324.c:si5324Ical
       055F  si5324.c:si5324SetC1B
       0573  si5324.c:si5324SetN1HS
       0590  si5324.c:si5324SetNC1LS
       05B3  si5324.c:si5324SetNC2LS
       05D6  si5324.c:si5324SetN2HS
       05F3  si5324.c:si5324SetN2LS
       0616  si5324.c:si5324SetN31
       0639  _si5324SetupPll
       06B2  _si5324GetLockStatus
       06BF  si5324.c:si5324SetLockT
       06D7  si5324.c:si5324SetFastLock
       06EA  _initSi5324
       0703  _si5335Reset
       0721  _si5335SetFsPlan
       0734  _si5335SetAudioClock
       0747  _si5335SetRxRefClk2
       075A  _si5335SetRxRefClk1
       076D  _initSi5335
       0777  sspi.c:sspiSelect
       077F  sspi.c:sspiWriteByte
       078F  sspi.c:sspiReadByte
       079D  _sspiWrite
       07B1  _sspiRead
       07C6  _initSSpiSclk
       07C9  xspi.c:xRWByte
       07EE  xspi.c:xReadWrite
       07FE  _xRead
       0806  _xWrite
       0811  _initXSpi
       0820  _initXilinxPins
       082F  _isFpgaReady
       0833  _enableFpga
       0835  _disableFpga
       0837  _getEqCD
       084F  _setCdEqEn
       0862  _assertRstEqCdSr
       0877  _clearRstEqCdSr
       088C  _assertSetEqCdSr
       0898  _clearSetEqCdSr
       08A4  exaudio.c:setGrpOneOutput
       08C5  exaudio.c:setGrpOneInput
       08E6  exaudio.c:setGrpTwoOutput
       0907  exaudio.c:setGrpTwoInput
       0928  _setAudGrpInOut
       093C  _initExAes
       0943  _getRxModeLocked
       095B  _getRxSdModeLocked
       0973  _getRxHdModeLocked
       098B  _getRx3gModeLocked
       09A3  _getRxM
       09BB  _getRx3gbLock
       09D3  _getRxScan
       09EB  _isRxTLock
       0A03  _getRxTFormat
       0A17  _getRxTRate
       0A2F  _getRxVpid1
       0A3F  _getRxVpid2
       0A4F  _getRxVpid3
       0A5F  _getRxVpid4
       0A6F  _isRxVpidValid
       0A83  _setRxReset
       0A96  _clearRxReset
       0AA9  _setTxReset
       0AB5  _clearTxReset
       0AC1  _setTxInsertLn
       0ACD  _clearTxInsertLn
       0AD9  _setTxInsertEdh
       0AE5  _clearTxInsertEdh
       0AF1  _setTxInsertVpid
       0AFD  _clearTxInsertVpid
       0B09  _setTxOverwriteVpid
       0B15  _clearTxOverwriteVpid
       0B21  _setTxEnVpidLineF2
       0B2D  _clearTxEnVpidLineF2
       0B39  _setTxInsertCrc
       0B45  _clearTxInsertCrc
       0B51  _setTxVpidByte1
       0B59  _setTxVpidByte2
       0B61  _setTxVpidByte3
       0B69  _setTxVpidByte4
       0B71  _setTxVpidLnf1
       0B86  _setTxVpidLnf2
       0B9B  _getRxUserClkLock
       0BAF  _getTxUserClkLock
       0BBB  _setRxGtpReset
       0BCE  _clearRxGtpReset
       0BE1  _setTxGtpReset
       0BED  _clearTxGtpReset
       0BF9  _getVidInfo
       0C59  _selectInput
       0C6C  _setRxPllReset
       0C7F  _clearRxPllReset
       0C92  _setVidFifoReset
       0C9E  _clearVidFifoReset
       0CAA  _setTxDcmReset
       0CB6  _clearTxDcmReset
       0CC2  _getVidStandard
       0CE8  _getHdChannelActive
       0D44  _setDmxGroupSelect
       0D6E  _setDemuxReset
       0D83  _clearDemuxReset
       0D98  _setSwapAes
       0DA4  _clearSwapAes
       0DB0  _getAudioDetect
       0DC8  _setAesGenReset
       0DDD  _clearAesGenReset
       0DF2  pop_xgset30FC
       0DFB  push_xgsetF0FC
       0DFD  push_xgset30FC
       0DFF  push_xgset00FC
       0E01  push_xgset003C
       0E06  push_xgset300C
       0E0B  pop_xgset300C
       0E10  push_xgsetF00C
       0E17  pop_xgsetF00C
       0E1E  push_xgset303C
       0E25  pop_xgset303C
       0E2C  push_xgsetF03C
       0E35  pop_xgsetF03C
       0E3E  __text_end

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

