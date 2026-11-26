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
                            text   00AA   1AF4 =   6900. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0055  __text_start
       0055  __start
       0077  _exit
       0078  _initPorts
       0090  _wait
       0098  _initWatchDog
       009C  _initLeds
       00A3  _setSdiLed
       00A9  _setGr1Led
       00AF  _setGr2Led
       00B5  _initTestPins
       00BA  _setTestPin
       00BE  _clearTestPin
       00C4  _initUartControlPin
       00C7  _initUart0
       00DD  _uart0RxReset
       00E1  _uart0Transmit
       00E5  _processUart
       0151  _uart0Receive
       0161  _uart0_rx_isr
       019A  _uart0_tx_isr
       01A2  _initTimer0
       01AB  _timer0_ocm_isr
       01DF  _getSaAudSel
       01EA  _getAudioGroups
       020C  _getSelectedInput
       0211  _processLockStatus
       022F  _debounceCableCd
       024E  _debounceTxClock
       026D  _debounceVidStandard
       028C  _debounceAudio1Detect
       02AB  _debounceAudio2Detect
       02CA  _main
       03FD  si5324.c:si5324Reset
       0424  _readC1bStat
       0437  si5324.c:si5324SetBW
       0453  si5324.c:si5324SetClockSelector
       0466  si5324.c:si5324SetOutLevel
       047A  si5324.c:si5324SetManualClock
       048D  si5324.c:si5324SetInBuf
       04A1  si5324.c:si5324SelectInput
       04B5  si5324.c:si5324EnOuts
       04C9  si5324.c:si5324Ical
       04DC  si5324.c:si5324SetC1B
       04F0  si5324.c:si5324SetN1HS
       050D  si5324.c:si5324SetNC1LS
       0530  si5324.c:si5324SetNC2LS
       0553  si5324.c:si5324SetN2HS
       0570  si5324.c:si5324SetN2LS
       0593  si5324.c:si5324SetN31
       05B6  _si5324SetupPll
       062F  _si5324GetLockStatus
       063C  si5324.c:si5324SetLockT
       0654  si5324.c:si5324SetFastLock
       0667  _initSi5324
       0680  _si5335Reset
       069E  _si5335SetFsPlan
       06B1  _si5335SetAudioClock
       06C4  _si5335SetRxRefClk2
       06D7  _si5335SetRxRefClk1
       06EA  _initSi5335
       06F4  _setupSi5335
       0708  sspi.c:sspiSelect
       0710  sspi.c:sspiWriteByte
       0720  sspi.c:sspiReadByte
       072E  _sspiWrite
       0742  _sspiRead
       0757  _initSSpiSclk
       075A  xspi.c:xRWByte
       077F  xspi.c:xReadWrite
       078F  _xRead
       0797  _xWrite
       07A2  _initXSpi
       07B1  _initXilinxPins
       07C0  _isFpgaReady
       07C4  _enableFpga
       07C6  _disableFpga
       07C8  _getEqCD
       07E0  _setCdEqEn
       07F3  _assertRstEqCdSr
       0808  _clearRstEqCdSr
       081D  _assertSetEqCdSr
       0829  _clearSetEqCdSr
       0835  exaudio.c:setGrpOneOutput
       0856  exaudio.c:setGrpOneInput
       0877  exaudio.c:setGrpTwoOutput
       0898  exaudio.c:setGrpTwoInput
       08B9  _setAudGrpInOut
       08CD  _initExAes
       08D4  _getRxModeLocked
       08EC  _getRxSdModeLocked
       0904  _getRxHdModeLocked
       091C  _getRx3gModeLocked
       0934  _getRxM
       094C  _getRx3gbLock
       0964  _getRxScan
       097C  _isRxTLock
       0994  _getRxTFormat
       09A8  _getRxTRate
       09C0  _getRxVpid1
       09D0  _getRxVpid2
       09E0  _getRxVpid3
       09F0  _getRxVpid4
       0A00  _isRxVpidValid
       0A14  _setRxReset
       0A27  _clearRxReset
       0A3A  _setTxReset
       0A46  _clearTxReset
       0A52  _setTxInsertLn
       0A5E  _clearTxInsertLn
       0A6A  _setTxInsertEdh
       0A76  _clearTxInsertEdh
       0A82  _setTxInsertVpid
       0A8E  _clearTxInsertVpid
       0A9A  _setTxOverwriteVpid
       0AA6  _clearTxOverwriteVpid
       0AB2  _setTxEnVpidLineF2
       0ABE  _clearTxEnVpidLineF2
       0ACA  _setTxInsertCrc
       0AD6  _clearTxInsertCrc
       0AE2  _setTxVpidByte1
       0AEA  _setTxVpidByte2
       0AF2  _setTxVpidByte3
       0AFA  _setTxVpidByte4
       0B02  _setTxVpidLnf1
       0B17  _setTxVpidLnf2
       0B2C  _getRxUserClkLock
       0B40  _getTxUserClkLock
       0B4C  _setRxGtpReset
       0B5F  _clearRxGtpReset
       0B72  _setTxGtpReset
       0B7E  _clearTxGtpReset
       0B8A  _getVidInfo
       0BEA  _selectInput
       0BFD  _setRxPllReset
       0C10  _clearRxPllReset
       0C23  _setVidFifoReset
       0C2F  _clearVidFifoReset
       0C3B  _setTxDcmReset
       0C47  _clearTxDcmReset
       0C53  _getVidStandard
       0C79  _getHdChannelActive
       0CD5  _setDmxGroupSelect
       0CFF  _setDemuxReset
       0D14  _clearDemuxReset
       0D29  _setSwapAes
       0D35  _clearSwapAes
       0D41  _getAudioDetect
       0D59  _setAesGenReset
       0D6E  _clearAesGenReset
       0D83  pop_xgset30FC
       0D8C  push_xgsetF0FC
       0D8E  push_xgset30FC
       0D90  push_xgset00FC
       0D92  push_xgset003C
       0D97  push_xgset300C
       0D9C  pop_xgset300C
       0DA1  push_xgsetF00C
       0DA8  pop_xgsetF00C
       0DAF  push_xgset303C
       0DB6  pop_xgset303C
       0DBD  push_xgsetF03C
       0DC6  pop_xgsetF03C
       0DCF  __text_end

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
                             bss   011E   0019 =     25. bytes (rel,con,ram)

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
       012B  _audio_select_SA
       012C  _audio_select1
       012D  _rxDataBuffer
       0137  __bss_end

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

