NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   008C   0016 =     22. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       008C  __idata_start
       00A2  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   00A2   1942 =   6466. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0051  __start
       0051  __text_start
       0073  _exit
       0074  _initPorts
       008B  _wait
       0093  _initWatchDog
       0097  _initLeds
       009E  _setSdiLed
       00A4  _setGr1Led
       00AA  _setGr2Led
       00B0  _initTestPins
       00B5  _setTestPin
       00B9  _clearTestPin
       00BF  _initUartControlPin
       00C2  _initUart0
       00D8  _uart0RxReset
       00DC  _uart0Transmit
       00E0  _processUart
       0136  _uart0Receive
       0146  _uart0_rx_isr
       017F  _uart0_tx_isr
       0187  _initTimer0
       0190  _timer0_ocm_isr
       01C4  _setAudioGroups
       01EE  _setInputVideo
       01F5  _processLockStatus
       0210  _debounceCableCd
       0226  _debounceTxClock
       023C  _debounceRxLock
       0252  _main
       02FA  si5324.c:si5324Reset
       0321  _readC1bStat
       0334  si5324.c:si5324SetBW
       0350  si5324.c:si5324SetClockSelector
       0363  si5324.c:si5324SetOutLevel
       0376  si5324.c:si5324SetManualClock
       0389  si5324.c:si5324SetInBuf
       039D  si5324.c:si5324SelectInput
       03B0  si5324.c:si5324EnOuts
       03C3  si5324.c:si5324Ical
       03D6  si5324.c:si5324SetC1B
       03EA  si5324.c:si5324SetN1HS
       0407  si5324.c:si5324SetNC1LS
       042A  si5324.c:si5324SetNC2LS
       044D  si5324.c:si5324SetN2HS
       046A  si5324.c:si5324SetN2LS
       048D  si5324.c:si5324SetN31
       04B0  _si5324SetupPll
       0529  _si5324GetLockStatus
       0536  si5324.c:si5324SetLockT
       054E  si5324.c:si5324SetFastLock
       0561  _initSi5324
       057A  _si5335Reset
       0598  _si5335SetFsPlan
       05AB  _si5335SetAudioClock
       05BE  _si5335SetRxRefClk2
       05D1  _si5335SetRxRefClk1
       05E4  _initSi5335
       05EE  sspi.c:sspiSelect
       05F6  sspi.c:sspiWriteByte
       0606  sspi.c:sspiReadByte
       0614  _sspiWrite
       0628  _sspiRead
       063D  _initSSpiSclk
       0640  xspi.c:xRWByte
       0665  xspi.c:xReadWrite
       0675  _xRead
       067D  _xWrite
       0688  _initXSpi
       0690  _initXilinxPins
       069F  _isFpgaReady
       06A3  _enableFpga
       06A5  _disableFpga
       06A7  _getEqCD
       06BF  _setCdEqEn
       06CE  exaudio.c:setGrpOneOutput
       06EF  exaudio.c:setGrpOneInput
       0710  exaudio.c:setGrpTwoOutput
       0731  exaudio.c:setGrpTwoInput
       0752  _setAudGrpInOut
       0766  _initExAes
       076D  _getRxModeLocked
       0785  _getRxSdModeLocked
       079D  _getRxHdModeLocked
       07B5  _getRx3gModeLocked
       07CD  _getRxM
       07E5  _getRx3gbLock
       07FD  _getRxScan
       0815  _isRxTLock
       082D  _getRxTFormat
       0841  _getRxTRate
       0859  _getRxVpid1
       0869  _getRxVpid2
       0879  _getRxVpid3
       0889  _getRxVpid4
       0899  _isRxVpidValid
       08AD  _setRxReset
       08C0  _clearRxReset
       08D3  _setTxReset
       08DF  _clearTxReset
       08EB  _setTxInsertLn
       08F7  _clearTxInsertLn
       0903  _setTxInsertEdh
       090F  _clearTxInsertEdh
       091B  _setTxInsertVpid
       0927  _clearTxInsertVpid
       0933  _setTxOverwriteVpid
       093F  _clearTxOverwriteVpid
       094B  _setTxEnVpidLineF2
       0957  _clearTxEnVpidLineF2
       0963  _setTxInsertCrc
       096F  _clearTxInsertCrc
       097B  _setTxVpidByte1
       0983  _setTxVpidByte2
       098B  _setTxVpidByte3
       0993  _setTxVpidByte4
       099B  _setTxVpidLnf1
       09B0  _setTxVpidLnf2
       09C5  _getRxUserClkLock
       09D9  _getTxUserClkLock
       09E5  _setRxGtpReset
       09F8  _clearRxGtpReset
       0A0B  _setTxGtpReset
       0A17  _clearTxGtpReset
       0A23  _getVidInfo
       0A83  _selectInput
       0A96  _setRxPllReset
       0AA9  _clearRxPllReset
       0ABC  _setVidFifoReset
       0AC8  _clearVidFifoReset
       0AD4  _setTxDcmReset
       0AE0  _clearTxDcmReset
       0AEC  _getVidStandard
       0B17  _getHdChannelActive
       0B73  _setHdGroupSelect
       0C2C  _setHdDemuxReset
       0C5E  _clearHdDemuxReset
       0C90  _setSwapAes
       0C9C  _clearSwapAes
       0CA8  push_arg4
       0CAA  push_arg2
       0CAD  pop_xgset30FC
       0CB6  pop_xgsetF0FC
       0CC1  push_xgsetF0FC
       0CC3  push_xgset30FC
       0CC5  push_xgset00FC
       0CC7  push_xgset003C
       0CCC  push_xgset300C
       0CD1  pop_xgset300C
       0CD6  push_xgsetF00C
       0CDD  pop_xgsetF00C
       0CE4  push_xgset303C
       0CEB  pop_xgset303C
       0CF2  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0016 =     22. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  _fpgaTimer
       0100  __data_start
       0102  _test1
       0103  _test2
       0104  _iCal
       0105  _input
       0106  _pInput
       0107  _group1
       0108  _group2
       0109  _pGroup1
       010A  _pGroup2
       010B  _cableCd
       010C  _cableCounter
       010D  _rxDataPointer
       010F  _vidStandard
       0110  _pStandard
       0111  _txClock
       0112  _txClockCounter
       0113  _rxLockCounter
       0114  _uart_byte1
       0115  _pSwapAud
       0116  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0116   0016 =     22. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0116  __bss_start
       0116  _swapAud
       0117  _audio_swap1
       0118  _uart0_tx_data
       0119  _uart_rx_data1
       011A  _uart_rx_data0
       011B  _vidInfo
       0120  _input_select1
       0121  _audio_select1
       0122  _rxDataBuffer
       012C  __bss_end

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
<library>	[ asave.s, gpop4.s, gpop5.s, gpush.s, gpushx.s, gpushz.s, gpusha.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x8c
data = 0x100
eeprom:0.4096
bootloader:0x1F800.0x20000

