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
                            text   00AA   19D2 =   6610. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0055  __start
       0055  __text_start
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
       00DC  _processUart
       00FC  _uart0_rx_isr
       0151  _getAudioGroups
       0175  _getSelectedInput
       0181  _processLockStatus
       019F  _debounceCableCd
       01BE  _debounceTxClock
       01DD  _debounceVidStandard
       01FC  _debounceAudio1Detect
       021B  _debounceAudio2Detect
       023A  _main
       036C  si5324.c:si5324Reset
       0393  _readC1bStat
       03A6  si5324.c:si5324SetBW
       03C2  si5324.c:si5324SetClockSelector
       03D5  si5324.c:si5324SetOutLevel
       03E9  si5324.c:si5324SetManualClock
       03FC  si5324.c:si5324SetInBuf
       0410  si5324.c:si5324SelectInput
       0424  si5324.c:si5324EnOuts
       0438  si5324.c:si5324Ical
       044B  si5324.c:si5324SetC1B
       045F  si5324.c:si5324SetN1HS
       047C  si5324.c:si5324SetNC1LS
       049F  si5324.c:si5324SetNC2LS
       04C2  si5324.c:si5324SetN2HS
       04DF  si5324.c:si5324SetN2LS
       0502  si5324.c:si5324SetN31
       0525  _si5324SetupPll
       059E  _si5324GetLockStatus
       05AB  si5324.c:si5324SetLockT
       05C3  si5324.c:si5324SetFastLock
       05D6  _initSi5324
       05EF  _si5335Reset
       060D  _si5335SetFsPlan
       0620  _si5335SetAudioClock
       0633  _si5335SetRxRefClk2
       0646  _si5335SetRxRefClk1
       0659  _initSi5335
       0663  _setupSi5335
       0677  sspi.c:sspiSelect
       067F  sspi.c:sspiWriteByte
       068F  sspi.c:sspiReadByte
       069D  _sspiWrite
       06B1  _sspiRead
       06C6  _initSSpiSclk
       06C9  xspi.c:xRWByte
       06EE  xspi.c:xReadWrite
       06FE  _xRead
       0706  _xWrite
       0711  _initXSpi
       0720  _initXilinxPins
       072F  _isFpgaReady
       0733  _enableFpga
       0735  _disableFpga
       0737  _getEqCD
       074F  _setCdEqEn
       0762  _assertRstEqCdSr
       0777  _clearRstEqCdSr
       078C  _assertSetEqCdSr
       0798  _clearSetEqCdSr
       07A4  exaudio.c:setGrpOneOutput
       07C5  exaudio.c:setGrpOneInput
       07E6  exaudio.c:setGrpTwoOutput
       0807  exaudio.c:setGrpTwoInput
       0828  _setAudGrpInOut
       083C  _initExAes
       0843  _getRxModeLocked
       085B  _getRxSdModeLocked
       0873  _getRxHdModeLocked
       088B  _getRx3gModeLocked
       08A3  _getRxM
       08BB  _getRx3gbLock
       08D3  _getRxScan
       08EB  _isRxTLock
       0903  _getRxTFormat
       0917  _getRxTRate
       092F  _getRxVpid1
       093F  _getRxVpid2
       094F  _getRxVpid3
       095F  _getRxVpid4
       096F  _isRxVpidValid
       0983  _setRxReset
       0996  _clearRxReset
       09A9  _setTxReset
       09B5  _clearTxReset
       09C1  _setTxInsertLn
       09CD  _clearTxInsertLn
       09D9  _setTxInsertEdh
       09E5  _clearTxInsertEdh
       09F1  _setTxInsertVpid
       09FD  _clearTxInsertVpid
       0A09  _setTxOverwriteVpid
       0A15  _clearTxOverwriteVpid
       0A21  _setTxEnVpidLineF2
       0A2D  _clearTxEnVpidLineF2
       0A39  _setTxInsertCrc
       0A45  _clearTxInsertCrc
       0A51  _setTxVpidByte1
       0A59  _setTxVpidByte2
       0A61  _setTxVpidByte3
       0A69  _setTxVpidByte4
       0A71  _setTxVpidLnf1
       0A86  _setTxVpidLnf2
       0A9B  _getRxUserClkLock
       0AAF  _getTxUserClkLock
       0ABB  _setRxGtpReset
       0ACE  _clearRxGtpReset
       0AE1  _setTxGtpReset
       0AED  _clearTxGtpReset
       0AF9  _getVidInfo
       0B59  _selectInput
       0B6C  _setRxPllReset
       0B7F  _clearRxPllReset
       0B92  _setVidFifoReset
       0B9E  _clearVidFifoReset
       0BAA  _setTxDcmReset
       0BB6  _clearTxDcmReset
       0BC2  _getVidStandard
       0BE8  _getHdChannelActive
       0C44  _setDmxGroupSelect
       0C6E  _setDemuxReset
       0C83  _clearDemuxReset
       0C98  _setSwapAes
       0CA4  _clearSwapAes
       0CB0  _getAudioDetect
       0CC8  _setAesGenReset
       0CDD  _clearAesGenReset
       0CF2  pop_xgset30FC
       0CFB  push_xgsetF0FC
       0CFD  push_xgset30FC
       0CFF  push_xgset00FC
       0D01  push_xgset003C
       0D06  push_xgset300C
       0D0B  pop_xgset300C
       0D10  push_xgsetF00C
       0D17  pop_xgsetF00C
       0D1E  push_xgset303C
       0D25  pop_xgset303C
       0D2C  push_xgsetF03C
       0D35  pop_xgsetF03C
       0D3E  __text_end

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
                          vector   0000   004C =     76. bytes (abs,ovr,rom)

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

