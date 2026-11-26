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
                            text   00A8   1D16 =   7446. bytes (rel,con,rom)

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
       0438  si5324.c:si5324Reset
       045F  _readC1bStat
       0472  si5324.c:si5324SetBW
       048E  si5324.c:si5324SetClkInRate
       04A6  si5324.c:si5324SetClockSelector
       04B9  si5324.c:si5324SetOutLevel
       04CD  si5324.c:si5324FosRefSel
       04E0  si5324.c:si5324SetManualClock
       04F3  si5324.c:si5324SetInBuf
       0507  si5324.c:si5324SelectInput
       051B  si5324.c:si5324EnOuts
       052F  si5324.c:si5324Ical
       0542  si5324.c:si5324SetC1B
       0557  si5324.c:si5324SetN1HS
       0574  si5324.c:si5324SetNC1LS
       0597  si5324.c:si5324SetNC2LS
       05BA  si5324.c:si5324SetN2HS
       05D7  si5324.c:si5324SetN2LS
       05FA  si5324.c:si5324SetN31
       061D  _si5324SetupPll
       069F  _si5324GetLockStatus
       06AC  _si5324GetFosStatus
       06B9  _si5324GetLos1Status
       06C6  _si5324GetLosxStatus
       06D3  _si5324GetLos1Flag
       06E0  _si5324GetLosxFlag
       06ED  _si5324ClearLos1Flag
       06FD  _si5324ClearLosxFlag
       070D  _si5324GetLolFlag
       071A  _si5324GetFos1Flag
       0727  _si5324ClearLolFlag
       0737  _si5324ClearFos1Flag
       0747  si5324.c:si5324SetLockT
       075F  si5324.c:si5324SetFastLock
       0772  _si5324Bypass
       0789  _initSi5324
       07A4  _si5335Reset
       07C2  _si5335SetFsPlan
       07D5  _si5335SetAudioClock
       07E8  _si5335SetRxRefClk2
       07FB  _si5335SetRxRefClk1
       080E  _initSi5335
       0818  sspi.c:sspiSelect
       0820  sspi.c:sspiWriteByte
       0830  sspi.c:sspiReadByte
       083E  _sspiWrite
       0852  _sspiRead
       0867  _initSSpiSclk
       086A  xspi.c:xRWByte
       088F  xspi.c:xReadWrite
       089F  _xRead
       08A7  _xWrite
       08B2  _initXSpi
       08C1  _initXilinxPins
       08D0  _isFpgaReady
       08D4  _enableFpga
       08D6  _disableFpga
       08D8  _getEqCD
       08F0  _setCdEqEn
       0903  _assertRstEqCdSr
       0918  _clearRstEqCdSr
       092D  _assertSetEqCdSr
       0939  _clearSetEqCdSr
       0945  exaudio.c:setGrpOneOutput
       0966  exaudio.c:setGrpOneInput
       0987  exaudio.c:setGrpTwoOutput
       09A8  exaudio.c:setGrpTwoInput
       09C9  _setAudGrpInOut
       09DD  _initExAes
       09E4  _getRxModeLocked
       09FC  _getRxSdModeLocked
       0A14  _getRxHdModeLocked
       0A2C  _getRx3gModeLocked
       0A44  _getRxM
       0A5C  _getRx3gbLock
       0A74  _getRxScan
       0A8C  _isRxTLock
       0AA4  _getRxTFormat
       0AB8  _getRxTRate
       0AD0  _getRxVpid1
       0AE0  _getRxVpid2
       0AF0  _getRxVpid3
       0B00  _getRxVpid4
       0B10  _isRxVpidValid
       0B24  _setRxReset
       0B37  _clearRxReset
       0B4A  _setTxReset
       0B56  _clearTxReset
       0B62  _setTxInsertLn
       0B6E  _clearTxInsertLn
       0B7A  _setTxInsertEdh
       0B86  _clearTxInsertEdh
       0B92  _setTxInsertVpid
       0B9E  _clearTxInsertVpid
       0BAA  _setTxOverwriteVpid
       0BB6  _clearTxOverwriteVpid
       0BC2  _setTxEnVpidLineF2
       0BCE  _clearTxEnVpidLineF2
       0BDA  _setTxInsertCrc
       0BE6  _clearTxInsertCrc
       0BF2  _setTxVpidByte1
       0BFA  _setTxVpidByte2
       0C02  _setTxVpidByte3
       0C0A  _setTxVpidByte4
       0C12  _setTxVpidLnf1
       0C27  _setTxVpidLnf2
       0C3C  _getRxUserClkLock
       0C50  _getTxUserClkLock
       0C5C  _setRxGtpReset
       0C6F  _clearRxGtpReset
       0C82  _setTxGtpReset
       0C8E  _clearTxGtpReset
       0C9A  _getVidInfo
       0CFA  _selectInput
       0D0D  _setRxPllReset
       0D20  _clearRxPllReset
       0D33  _setVidFifoReset
       0D3F  _clearVidFifoReset
       0D4B  _setTxDcmReset
       0D57  _clearTxDcmReset
       0D63  _getVidStandard
       0D89  _getHdChannelActive
       0DE5  _setDmxGroupSelect
       0E0F  _setDemuxReset
       0E24  _clearDemuxReset
       0E39  _setSwapAes
       0E45  _clearSwapAes
       0E51  _getAudioDetect
       0E69  _setAesGenReset
       0E7E  _clearAesGenReset
       0E93  pop_xgset30FC
       0E9C  push_xgsetF0FC
       0E9E  push_xgset30FC
       0EA0  push_xgset00FC
       0EA2  push_xgset003C
       0EA7  push_xgset300C
       0EAC  pop_xgset300C
       0EB1  push_xgsetF00C
       0EB8  pop_xgsetF00C
       0EBF  push_xgset303C
       0EC6  pop_xgset303C
       0ECD  push_xgsetF03C
       0ED6  pop_xgsetF03C
       0EDF  __text_end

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

