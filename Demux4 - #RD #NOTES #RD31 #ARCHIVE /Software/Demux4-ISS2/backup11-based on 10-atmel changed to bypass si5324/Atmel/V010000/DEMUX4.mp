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
                            text   00A8   1D14 =   7444. bytes (rel,con,rom)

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
       0225  _debounceCableCd
       0244  _debounceTxClock
       0263  _debounceVidStandard
       0282  _debounceAudio1Detect
       02A1  _debounceAudio2Detect
       02C0  _main
       0437  si5324.c:si5324Reset
       045E  _readC1bStat
       0471  si5324.c:si5324SetBW
       048D  si5324.c:si5324SetClkInRate
       04A5  si5324.c:si5324SetClockSelector
       04B8  si5324.c:si5324SetOutLevel
       04CC  si5324.c:si5324FosRefSel
       04DF  si5324.c:si5324SetManualClock
       04F2  si5324.c:si5324SetInBuf
       0506  si5324.c:si5324SelectInput
       051A  si5324.c:si5324EnOuts
       052E  si5324.c:si5324Ical
       0541  si5324.c:si5324SetC1B
       0556  si5324.c:si5324SetN1HS
       0573  si5324.c:si5324SetNC1LS
       0596  si5324.c:si5324SetNC2LS
       05B9  si5324.c:si5324SetN2HS
       05D6  si5324.c:si5324SetN2LS
       05F9  si5324.c:si5324SetN31
       061C  _si5324SetupPll
       069E  _si5324GetLockStatus
       06AB  _si5324GetFosStatus
       06B8  _si5324GetLos1Status
       06C5  _si5324GetLosxStatus
       06D2  _si5324GetLos1Flag
       06DF  _si5324GetLosxFlag
       06EC  _si5324ClearLos1Flag
       06FC  _si5324ClearLosxFlag
       070C  _si5324GetLolFlag
       0719  _si5324GetFos1Flag
       0726  _si5324ClearLolFlag
       0736  _si5324ClearFos1Flag
       0746  si5324.c:si5324SetLockT
       075E  si5324.c:si5324SetFastLock
       0771  _si5324Bypass
       0788  _initSi5324
       07A3  _si5335Reset
       07C1  _si5335SetFsPlan
       07D4  _si5335SetAudioClock
       07E7  _si5335SetRxRefClk2
       07FA  _si5335SetRxRefClk1
       080D  _initSi5335
       0817  sspi.c:sspiSelect
       081F  sspi.c:sspiWriteByte
       082F  sspi.c:sspiReadByte
       083D  _sspiWrite
       0851  _sspiRead
       0866  _initSSpiSclk
       0869  xspi.c:xRWByte
       088E  xspi.c:xReadWrite
       089E  _xRead
       08A6  _xWrite
       08B1  _initXSpi
       08C0  _initXilinxPins
       08CF  _isFpgaReady
       08D3  _enableFpga
       08D5  _disableFpga
       08D7  _getEqCD
       08EF  _setCdEqEn
       0902  _assertRstEqCdSr
       0917  _clearRstEqCdSr
       092C  _assertSetEqCdSr
       0938  _clearSetEqCdSr
       0944  exaudio.c:setGrpOneOutput
       0965  exaudio.c:setGrpOneInput
       0986  exaudio.c:setGrpTwoOutput
       09A7  exaudio.c:setGrpTwoInput
       09C8  _setAudGrpInOut
       09DC  _initExAes
       09E3  _getRxModeLocked
       09FB  _getRxSdModeLocked
       0A13  _getRxHdModeLocked
       0A2B  _getRx3gModeLocked
       0A43  _getRxM
       0A5B  _getRx3gbLock
       0A73  _getRxScan
       0A8B  _isRxTLock
       0AA3  _getRxTFormat
       0AB7  _getRxTRate
       0ACF  _getRxVpid1
       0ADF  _getRxVpid2
       0AEF  _getRxVpid3
       0AFF  _getRxVpid4
       0B0F  _isRxVpidValid
       0B23  _setRxReset
       0B36  _clearRxReset
       0B49  _setTxReset
       0B55  _clearTxReset
       0B61  _setTxInsertLn
       0B6D  _clearTxInsertLn
       0B79  _setTxInsertEdh
       0B85  _clearTxInsertEdh
       0B91  _setTxInsertVpid
       0B9D  _clearTxInsertVpid
       0BA9  _setTxOverwriteVpid
       0BB5  _clearTxOverwriteVpid
       0BC1  _setTxEnVpidLineF2
       0BCD  _clearTxEnVpidLineF2
       0BD9  _setTxInsertCrc
       0BE5  _clearTxInsertCrc
       0BF1  _setTxVpidByte1
       0BF9  _setTxVpidByte2
       0C01  _setTxVpidByte3
       0C09  _setTxVpidByte4
       0C11  _setTxVpidLnf1
       0C26  _setTxVpidLnf2
       0C3B  _getRxUserClkLock
       0C4F  _getTxUserClkLock
       0C5B  _setRxGtpReset
       0C6E  _clearRxGtpReset
       0C81  _setTxGtpReset
       0C8D  _clearTxGtpReset
       0C99  _getVidInfo
       0CF9  _selectInput
       0D0C  _setRxPllReset
       0D1F  _clearRxPllReset
       0D32  _setVidFifoReset
       0D3E  _clearVidFifoReset
       0D4A  _setTxDcmReset
       0D56  _clearTxDcmReset
       0D62  _getVidStandard
       0D88  _getHdChannelActive
       0DE4  _setDmxGroupSelect
       0E0E  _setDemuxReset
       0E23  _clearDemuxReset
       0E38  _setSwapAes
       0E44  _clearSwapAes
       0E50  _getAudioDetect
       0E68  _setAesGenReset
       0E7D  _clearAesGenReset
       0E92  pop_xgset30FC
       0E9B  push_xgsetF0FC
       0E9D  push_xgset30FC
       0E9F  push_xgset00FC
       0EA1  push_xgset003C
       0EA6  push_xgset300C
       0EAB  pop_xgset300C
       0EB0  push_xgsetF00C
       0EB7  pop_xgsetF00C
       0EBE  push_xgset303C
       0EC5  pop_xgset303C
       0ECC  push_xgsetF03C
       0ED5  pop_xgsetF03C
       0EDE  __text_end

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

