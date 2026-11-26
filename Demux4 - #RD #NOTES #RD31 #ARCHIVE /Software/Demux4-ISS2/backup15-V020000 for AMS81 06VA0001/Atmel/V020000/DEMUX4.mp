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
                            text   00A8   195C =   6492. bytes (rel,con,rom)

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
       00DB  _processUart
       00FB  _uart0_rx_isr
       0150  _getAudioGroups
       0174  _getSelectedInput
       0180  _processLockStatus
       019E  _debounceCableCd
       01BD  _debounceTxClock
       01DC  _debounceVidStandard
       01FB  _debounceAudio1Detect
       021A  _debounceAudio2Detect
       0239  _main
       0330  si5324.c:si5324Reset
       0357  _readC1bStat
       036A  si5324.c:si5324SetBW
       0386  si5324.c:si5324SetClockSelector
       0399  si5324.c:si5324SetOutLevel
       03AD  si5324.c:si5324SetManualClock
       03C0  si5324.c:si5324SetInBuf
       03D4  si5324.c:si5324SelectInput
       03E8  si5324.c:si5324EnOuts
       03FC  si5324.c:si5324Ical
       040F  si5324.c:si5324SetC1B
       0423  si5324.c:si5324SetN1HS
       0440  si5324.c:si5324SetNC1LS
       0463  si5324.c:si5324SetNC2LS
       0486  si5324.c:si5324SetN2HS
       04A3  si5324.c:si5324SetN2LS
       04C6  si5324.c:si5324SetN31
       04E9  _si5324SetupPll
       0562  _si5324GetLockStatus
       056F  si5324.c:si5324SetLockT
       0587  si5324.c:si5324SetFastLock
       059A  _initSi5324
       05B3  _si5335Reset
       05D1  _si5335SetFsPlan
       05E4  _si5335SetAudioClock
       05F7  _si5335SetRxRefClk2
       060A  _si5335SetRxRefClk1
       061D  _initSi5335
       0627  _setupSi5335
       063B  sspi.c:sspiSelect
       0643  sspi.c:sspiWriteByte
       0653  sspi.c:sspiReadByte
       0661  _sspiWrite
       0675  _sspiRead
       068A  _initSSpiSclk
       068D  xspi.c:xRWByte
       06B2  xspi.c:xReadWrite
       06C2  _xRead
       06CA  _xWrite
       06D5  _initXSpi
       06E4  _initXilinxPins
       06F3  _isFpgaReady
       06F7  _enableFpga
       06F9  _disableFpga
       06FB  _getEqCD
       0713  _setCdEqEn
       0726  _assertRstEqCdSr
       073B  _clearRstEqCdSr
       0750  _assertSetEqCdSr
       075C  _clearSetEqCdSr
       0768  exaudio.c:setGrpOneOutput
       0789  exaudio.c:setGrpOneInput
       07AA  exaudio.c:setGrpTwoOutput
       07CB  exaudio.c:setGrpTwoInput
       07EC  _setAudGrpInOut
       0800  _initExAes
       0807  _getRxModeLocked
       081F  _getRxSdModeLocked
       0837  _getRxHdModeLocked
       084F  _getRx3gModeLocked
       0867  _getRxM
       087F  _getRx3gbLock
       0897  _getRxScan
       08AF  _isRxTLock
       08C7  _getRxTFormat
       08DB  _getRxTRate
       08F3  _getRxVpid1
       0903  _getRxVpid2
       0913  _getRxVpid3
       0923  _getRxVpid4
       0933  _isRxVpidValid
       0947  _setRxReset
       095A  _clearRxReset
       096D  _setTxReset
       0979  _clearTxReset
       0985  _setTxInsertLn
       0991  _clearTxInsertLn
       099D  _setTxInsertEdh
       09A9  _clearTxInsertEdh
       09B5  _setTxInsertVpid
       09C1  _clearTxInsertVpid
       09CD  _setTxOverwriteVpid
       09D9  _clearTxOverwriteVpid
       09E5  _setTxEnVpidLineF2
       09F1  _clearTxEnVpidLineF2
       09FD  _setTxInsertCrc
       0A09  _clearTxInsertCrc
       0A15  _setTxVpidByte1
       0A1D  _setTxVpidByte2
       0A25  _setTxVpidByte3
       0A2D  _setTxVpidByte4
       0A35  _setTxVpidLnf1
       0A4A  _setTxVpidLnf2
       0A5F  _getRxUserClkLock
       0A73  _getTxUserClkLock
       0A7F  _setRxGtpReset
       0A92  _clearRxGtpReset
       0AA5  _setTxGtpReset
       0AB1  _clearTxGtpReset
       0ABD  _getVidInfo
       0B1D  _selectInput
       0B30  _setRxPllReset
       0B43  _clearRxPllReset
       0B56  _setVidFifoReset
       0B62  _clearVidFifoReset
       0B6E  _setTxDcmReset
       0B7A  _clearTxDcmReset
       0B86  _getVidStandard
       0BAC  _getHdChannelActive
       0C08  _setDmxGroupSelect
       0C32  _setDemuxReset
       0C47  _clearDemuxReset
       0C5C  _setSwapAes
       0C68  _clearSwapAes
       0C74  _getAudioDetect
       0C8C  _setAesGenReset
       0CA1  _clearAesGenReset
       0CB6  pop_xgset30FC
       0CBF  push_xgsetF0FC
       0CC1  push_xgset30FC
       0CC3  push_xgset00FC
       0CC5  push_xgset003C
       0CCA  push_xgset300C
       0CCF  pop_xgset300C
       0CD4  push_xgsetF00C
       0CDB  pop_xgsetF00C
       0CE2  push_xgset303C
       0CE9  pop_xgset303C
       0CF0  push_xgsetF03C
       0CF9  pop_xgsetF03C
       0D02  __text_end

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
                          vector   0000   004C =     76. bytes (abs,ovr,rom)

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

