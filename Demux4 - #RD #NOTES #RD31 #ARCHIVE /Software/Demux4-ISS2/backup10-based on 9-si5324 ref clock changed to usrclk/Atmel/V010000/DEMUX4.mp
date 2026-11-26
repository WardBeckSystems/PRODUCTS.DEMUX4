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
                            text   00A8   1BE4 =   7140. bytes (rel,con,rom)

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
       03B6  si5324.c:si5324Reset
       03DD  _readC1bStat
       03F0  si5324.c:si5324SetBW
       040C  si5324.c:si5324SetClkInRate
       0424  si5324.c:si5324SetClockSelector
       0437  si5324.c:si5324SetOutLevel
       044B  si5324.c:si5324FosRefSel
       045E  si5324.c:si5324SetManualClock
       0471  si5324.c:si5324SetInBuf
       0485  si5324.c:si5324SelectInput
       0499  si5324.c:si5324EnOuts
       04AD  si5324.c:si5324Ical
       04C0  si5324.c:si5324SetC1B
       04D5  si5324.c:si5324SetN1HS
       04F2  si5324.c:si5324SetNC1LS
       0515  si5324.c:si5324SetNC2LS
       0538  si5324.c:si5324SetN2HS
       0555  si5324.c:si5324SetN2LS
       0578  si5324.c:si5324SetN31
       059B  _si5324SetupPll
       061D  _si5324GetLockStatus
       062A  _si5324GetFosStatus
       0637  _si5324GetLos1Status
       0644  _si5324GetLosxStatus
       0651  _si5324GetLos1Flag
       065E  _si5324GetLosxFlag
       066B  _si5324ClearLos1Flag
       067B  _si5324ClearLosxFlag
       068B  _si5324GetLolFlag
       0698  _si5324GetFos1Flag
       06A5  _si5324ClearLolFlag
       06B5  _si5324ClearFos1Flag
       06C5  si5324.c:si5324SetLockT
       06DD  si5324.c:si5324SetFastLock
       06F0  _initSi5324
       070B  _si5335Reset
       0729  _si5335SetFsPlan
       073C  _si5335SetAudioClock
       074F  _si5335SetRxRefClk2
       0762  _si5335SetRxRefClk1
       0775  _initSi5335
       077F  sspi.c:sspiSelect
       0787  sspi.c:sspiWriteByte
       0797  sspi.c:sspiReadByte
       07A5  _sspiWrite
       07B9  _sspiRead
       07CE  _initSSpiSclk
       07D1  xspi.c:xRWByte
       07F6  xspi.c:xReadWrite
       0806  _xRead
       080E  _xWrite
       0819  _initXSpi
       0828  _initXilinxPins
       0837  _isFpgaReady
       083B  _enableFpga
       083D  _disableFpga
       083F  _getEqCD
       0857  _setCdEqEn
       086A  _assertRstEqCdSr
       087F  _clearRstEqCdSr
       0894  _assertSetEqCdSr
       08A0  _clearSetEqCdSr
       08AC  exaudio.c:setGrpOneOutput
       08CD  exaudio.c:setGrpOneInput
       08EE  exaudio.c:setGrpTwoOutput
       090F  exaudio.c:setGrpTwoInput
       0930  _setAudGrpInOut
       0944  _initExAes
       094B  _getRxModeLocked
       0963  _getRxSdModeLocked
       097B  _getRxHdModeLocked
       0993  _getRx3gModeLocked
       09AB  _getRxM
       09C3  _getRx3gbLock
       09DB  _getRxScan
       09F3  _isRxTLock
       0A0B  _getRxTFormat
       0A1F  _getRxTRate
       0A37  _getRxVpid1
       0A47  _getRxVpid2
       0A57  _getRxVpid3
       0A67  _getRxVpid4
       0A77  _isRxVpidValid
       0A8B  _setRxReset
       0A9E  _clearRxReset
       0AB1  _setTxReset
       0ABD  _clearTxReset
       0AC9  _setTxInsertLn
       0AD5  _clearTxInsertLn
       0AE1  _setTxInsertEdh
       0AED  _clearTxInsertEdh
       0AF9  _setTxInsertVpid
       0B05  _clearTxInsertVpid
       0B11  _setTxOverwriteVpid
       0B1D  _clearTxOverwriteVpid
       0B29  _setTxEnVpidLineF2
       0B35  _clearTxEnVpidLineF2
       0B41  _setTxInsertCrc
       0B4D  _clearTxInsertCrc
       0B59  _setTxVpidByte1
       0B61  _setTxVpidByte2
       0B69  _setTxVpidByte3
       0B71  _setTxVpidByte4
       0B79  _setTxVpidLnf1
       0B8E  _setTxVpidLnf2
       0BA3  _getRxUserClkLock
       0BB7  _getTxUserClkLock
       0BC3  _setRxGtpReset
       0BD6  _clearRxGtpReset
       0BE9  _setTxGtpReset
       0BF5  _clearTxGtpReset
       0C01  _getVidInfo
       0C61  _selectInput
       0C74  _setRxPllReset
       0C87  _clearRxPllReset
       0C9A  _setVidFifoReset
       0CA6  _clearVidFifoReset
       0CB2  _setTxDcmReset
       0CBE  _clearTxDcmReset
       0CCA  _getVidStandard
       0CF0  _getHdChannelActive
       0D4C  _setDmxGroupSelect
       0D76  _setDemuxReset
       0D8B  _clearDemuxReset
       0DA0  _setSwapAes
       0DAC  _clearSwapAes
       0DB8  _getAudioDetect
       0DD0  _setAesGenReset
       0DE5  _clearAesGenReset
       0DFA  pop_xgset30FC
       0E03  push_xgsetF0FC
       0E05  push_xgset30FC
       0E07  push_xgset00FC
       0E09  push_xgset003C
       0E0E  push_xgset300C
       0E13  pop_xgset300C
       0E18  push_xgsetF00C
       0E1F  pop_xgsetF00C
       0E26  push_xgset303C
       0E2D  pop_xgset303C
       0E34  push_xgsetF03C
       0E3D  pop_xgsetF03C
       0E46  __text_end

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

