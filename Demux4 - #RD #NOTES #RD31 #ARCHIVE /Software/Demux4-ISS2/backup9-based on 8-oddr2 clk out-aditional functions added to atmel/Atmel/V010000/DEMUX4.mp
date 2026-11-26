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
                            text   00A8   1C96 =   7318. bytes (rel,con,rom)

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
       040E  si5324.c:si5324Reset
       0435  _readC1bStat
       0448  si5324.c:si5324SetBW
       0464  si5324.c:si5324SetClkInRate
       047C  si5324.c:si5324SetClockSelector
       048F  si5324.c:si5324SetOutLevel
       04A3  si5324.c:si5324FosRefSel
       04B6  si5324.c:si5324SetManualClock
       04C9  si5324.c:si5324SetInBuf
       04DD  si5324.c:si5324SelectInput
       04F1  si5324.c:si5324EnOuts
       0505  si5324.c:si5324Ical
       0518  si5324.c:si5324SetC1B
       052D  si5324.c:si5324SetN1HS
       054A  si5324.c:si5324SetNC1LS
       056D  si5324.c:si5324SetNC2LS
       0590  si5324.c:si5324SetN2HS
       05AD  si5324.c:si5324SetN2LS
       05D0  si5324.c:si5324SetN31
       05F3  _si5324SetupPll
       0675  _si5324GetLockStatus
       0682  _si5324GetFosStatus
       068F  _si5324GetLos1Status
       069C  _si5324GetLosxStatus
       06A9  _si5324GetLos1Flag
       06B6  _si5324GetLosxFlag
       06C3  _si5324ClearLos1Flag
       06D3  _si5324ClearLosxFlag
       06E3  _si5324GetLolFlag
       06F0  _si5324GetFos1Flag
       06FD  _si5324ClearLolFlag
       070D  _si5324ClearFos1Flag
       071D  si5324.c:si5324SetLockT
       0736  si5324.c:si5324SetFastLock
       0749  _initSi5324
       0764  _si5335Reset
       0782  _si5335SetFsPlan
       0795  _si5335SetAudioClock
       07A8  _si5335SetRxRefClk2
       07BB  _si5335SetRxRefClk1
       07CE  _initSi5335
       07D8  sspi.c:sspiSelect
       07E0  sspi.c:sspiWriteByte
       07F0  sspi.c:sspiReadByte
       07FE  _sspiWrite
       0812  _sspiRead
       0827  _initSSpiSclk
       082A  xspi.c:xRWByte
       084F  xspi.c:xReadWrite
       085F  _xRead
       0867  _xWrite
       0872  _initXSpi
       0881  _initXilinxPins
       0890  _isFpgaReady
       0894  _enableFpga
       0896  _disableFpga
       0898  _getEqCD
       08B0  _setCdEqEn
       08C3  _assertRstEqCdSr
       08D8  _clearRstEqCdSr
       08ED  _assertSetEqCdSr
       08F9  _clearSetEqCdSr
       0905  exaudio.c:setGrpOneOutput
       0926  exaudio.c:setGrpOneInput
       0947  exaudio.c:setGrpTwoOutput
       0968  exaudio.c:setGrpTwoInput
       0989  _setAudGrpInOut
       099D  _initExAes
       09A4  _getRxModeLocked
       09BC  _getRxSdModeLocked
       09D4  _getRxHdModeLocked
       09EC  _getRx3gModeLocked
       0A04  _getRxM
       0A1C  _getRx3gbLock
       0A34  _getRxScan
       0A4C  _isRxTLock
       0A64  _getRxTFormat
       0A78  _getRxTRate
       0A90  _getRxVpid1
       0AA0  _getRxVpid2
       0AB0  _getRxVpid3
       0AC0  _getRxVpid4
       0AD0  _isRxVpidValid
       0AE4  _setRxReset
       0AF7  _clearRxReset
       0B0A  _setTxReset
       0B16  _clearTxReset
       0B22  _setTxInsertLn
       0B2E  _clearTxInsertLn
       0B3A  _setTxInsertEdh
       0B46  _clearTxInsertEdh
       0B52  _setTxInsertVpid
       0B5E  _clearTxInsertVpid
       0B6A  _setTxOverwriteVpid
       0B76  _clearTxOverwriteVpid
       0B82  _setTxEnVpidLineF2
       0B8E  _clearTxEnVpidLineF2
       0B9A  _setTxInsertCrc
       0BA6  _clearTxInsertCrc
       0BB2  _setTxVpidByte1
       0BBA  _setTxVpidByte2
       0BC2  _setTxVpidByte3
       0BCA  _setTxVpidByte4
       0BD2  _setTxVpidLnf1
       0BE7  _setTxVpidLnf2
       0BFC  _getRxUserClkLock
       0C10  _getTxUserClkLock
       0C1C  _setRxGtpReset
       0C2F  _clearRxGtpReset
       0C42  _setTxGtpReset
       0C4E  _clearTxGtpReset
       0C5A  _getVidInfo
       0CBA  _selectInput
       0CCD  _setRxPllReset
       0CE0  _clearRxPllReset
       0CF3  _setVidFifoReset
       0CFF  _clearVidFifoReset
       0D0B  _setTxDcmReset
       0D17  _clearTxDcmReset
       0D23  _getVidStandard
       0D49  _getHdChannelActive
       0DA5  _setDmxGroupSelect
       0DCF  _setDemuxReset
       0DE4  _clearDemuxReset
       0DF9  _setSwapAes
       0E05  _clearSwapAes
       0E11  _getAudioDetect
       0E29  _setAesGenReset
       0E3E  _clearAesGenReset
       0E53  pop_xgset30FC
       0E5C  push_xgsetF0FC
       0E5E  push_xgset30FC
       0E60  push_xgset00FC
       0E62  push_xgset003C
       0E67  push_xgset300C
       0E6C  pop_xgset300C
       0E71  push_xgsetF00C
       0E78  pop_xgsetF00C
       0E7F  push_xgset303C
       0E86  pop_xgset303C
       0E8D  push_xgsetF03C
       0E96  pop_xgsetF03C
       0E9F  __text_end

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

