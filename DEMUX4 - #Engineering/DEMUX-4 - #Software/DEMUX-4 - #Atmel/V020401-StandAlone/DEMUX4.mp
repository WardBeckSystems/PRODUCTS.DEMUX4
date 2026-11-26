NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   008C   0022 =     34. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       008C  __idata_start
       00AE  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   00AE   1BC4 =   7108. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0057  __text_start
       0057  __start
       0079  _exit
       007A  _initPorts
       0092  _wait
       009A  _initWatchDog
       009E  _initLeds
       00A5  _setSdiLed
       00AB  _setGr1Led
       00B1  _setGr2Led
       00B7  _initTestPins
       00BC  _setTestPin
       00C0  _clearTestPin
       00C6  _initUartControlPin
       00C9  _initUart0
       00DF  _uart0RxReset
       00E3  _uart0Transmit
       00E7  _processUart
       0153  _uart0Receive
       0163  _uart0_rx_isr
       019C  _uart0_tx_isr
       01A4  _initTimer0
       01AD  _timer0_ocm_isr
       01E1  _getSaGrpSel
       01F9  _getSaPrSel
       0209  _getAudioGroups
       025E  _getSelectedInput
       0263  _processLockStatus
       0281  _debounceCableCd
       02A0  _debounceTxClock
       02BF  _debounceVidStandard
       02DE  _debounceAudio1Detect
       02FD  _debounceAudio2Detect
       031C  _main
       044F  si5324.c:si5324Reset
       0476  _readC1bStat
       0489  si5324.c:si5324SetBW
       04A5  si5324.c:si5324SetClockSelector
       04B8  si5324.c:si5324SetOutLevel
       04CC  si5324.c:si5324SetManualClock
       04DF  si5324.c:si5324SetInBuf
       04F3  si5324.c:si5324SelectInput
       0507  si5324.c:si5324EnOuts
       051B  si5324.c:si5324Ical
       052E  si5324.c:si5324SetC1B
       0542  si5324.c:si5324SetN1HS
       055F  si5324.c:si5324SetNC1LS
       0582  si5324.c:si5324SetNC2LS
       05A5  si5324.c:si5324SetN2HS
       05C2  si5324.c:si5324SetN2LS
       05E5  si5324.c:si5324SetN31
       0608  _si5324SetupPll
       0681  _si5324GetLockStatus
       068E  si5324.c:si5324SetLockT
       06A6  si5324.c:si5324SetFastLock
       06B9  _initSi5324
       06D2  _si5335Reset
       06F0  _si5335SetFsPlan
       0703  _si5335SetAudioClock
       0716  _si5335SetRxRefClk2
       0729  _si5335SetRxRefClk1
       073C  _initSi5335
       0746  _setupSi5335
       075A  sspi.c:sspiSelect
       0762  sspi.c:sspiWriteByte
       0772  sspi.c:sspiReadByte
       0780  _sspiWrite
       0794  _sspiRead
       07A9  _initSSpiSclk
       07AC  xspi.c:xRWByte
       07D1  xspi.c:xReadWrite
       07E1  _xRead
       07E9  _xWrite
       07F4  _initXSpi
       0803  _initXilinxPins
       0812  _isFpgaReady
       0816  _enableFpga
       0818  _disableFpga
       081A  _getEqCD
       0832  _setCdEqEn
       0845  _assertRstEqCdSr
       085A  _clearRstEqCdSr
       086F  _assertSetEqCdSr
       087B  _clearSetEqCdSr
       0887  exaudio.c:setGrpOneOutput
       08A8  exaudio.c:setGrpOneInput
       08C9  exaudio.c:setGrpTwoOutput
       08EA  exaudio.c:setGrpTwoInput
       090B  _setAudGrpInOut
       091F  _initExAes
       0926  _getRxModeLocked
       093E  _getRxSdModeLocked
       0956  _getRxHdModeLocked
       096E  _getRx3gModeLocked
       0986  _getRxM
       099E  _getRx3gbLock
       09B6  _getRxScan
       09CE  _isRxTLock
       09E6  _getRxTFormat
       09FA  _getRxTRate
       0A12  _getRxVpid1
       0A22  _getRxVpid2
       0A32  _getRxVpid3
       0A42  _getRxVpid4
       0A52  _isRxVpidValid
       0A66  _setRxReset
       0A79  _clearRxReset
       0A8C  _setTxReset
       0A98  _clearTxReset
       0AA4  _setTxInsertLn
       0AB0  _clearTxInsertLn
       0ABC  _setTxInsertEdh
       0AC8  _clearTxInsertEdh
       0AD4  _setTxInsertVpid
       0AE0  _clearTxInsertVpid
       0AEC  _setTxOverwriteVpid
       0AF8  _clearTxOverwriteVpid
       0B04  _setTxEnVpidLineF2
       0B10  _clearTxEnVpidLineF2
       0B1C  _setTxInsertCrc
       0B28  _clearTxInsertCrc
       0B34  _setTxVpidByte1
       0B3C  _setTxVpidByte2
       0B44  _setTxVpidByte3
       0B4C  _setTxVpidByte4
       0B54  _setTxVpidLnf1
       0B69  _setTxVpidLnf2
       0B7E  _getRxUserClkLock
       0B92  _getTxUserClkLock
       0B9E  _setRxGtpReset
       0BB1  _clearRxGtpReset
       0BC4  _setTxGtpReset
       0BD0  _clearTxGtpReset
       0BDC  _getVidInfo
       0C3C  _selectInput
       0C4F  _setRxPllReset
       0C62  _clearRxPllReset
       0C75  _setVidFifoReset
       0C81  _clearVidFifoReset
       0C8D  _setTxDcmReset
       0C99  _clearTxDcmReset
       0CA5  _getVidStandard
       0CCB  _getHdChannelActive
       0D27  _setDmxGroupSelect
       0D51  _setDemuxReset
       0D66  _clearDemuxReset
       0D7B  _setSwapAes
       0D87  _clearSwapAes
       0D93  _getAudioDetect
       0DAB  _setAesGenReset
       0DC0  _clearAesGenReset
       0DD5  _setSwapAes2
       0DE1  _clearSwapAes2
       0DED  pop_xgset30FC
       0DF6  push_xgsetF0FC
       0DF8  push_xgset30FC
       0DFA  push_xgset00FC
       0DFC  push_xgset003C
       0E01  push_xgset300C
       0E06  pop_xgset300C
       0E0B  push_xgsetF00C
       0E12  pop_xgsetF00C
       0E19  push_xgset303C
       0E20  pop_xgset303C
       0E27  push_xgsetF03C
       0E30  pop_xgsetF03C
       0E39  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0022 =     34. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  __data_start
       0100  _test1
       0101  _test2
       0102  _iCal
       0103  _input
       0104  _pInput
       0105  _group1
       0106  _group2
       0107  _pGroup1
       0108  _pGroup2
       0109  _pair1
       010A  _pair2
       010B  _pPair1
       010C  _pPair2
       010D  _cableCd
       010E  _cableCounter
       0110  _rxDataPointer
       0112  _vidStandard
       0113  _pStandard
       0114  _txClock
       0115  _txClockCounter
       0117  _rxLockCounter
       0119  _uart_byte1
       011A  _pSwapAud
       011B  _audio1DetectCounter
       011D  _audio2DetectCounter
       011F  _unlock_counter
       0121  _lock3gb
       0122  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0122   0019 =     25. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0122  __bss_start
       0122  _gr2Audio
       0123  _gr1Audio
       0124  _swapAud
       0125  _audio_swap1
       0126  _uart0_tx_data
       0127  _uart_rx_data1
       0128  _uart_rx_data0
       0129  _vidInfo
       012E  _input_select1
       012F  _audio_select_SA
       0130  _audio_select1
       0131  _rxDataBuffer
       013B  __bss_end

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

