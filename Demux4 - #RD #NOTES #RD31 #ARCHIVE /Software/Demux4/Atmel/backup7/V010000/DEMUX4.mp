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
                            text   00A8   1A32 =   6706. bytes (rel,con,rom)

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
       040C  si5324.c:si5324SetClockSelector
       041F  si5324.c:si5324SetOutLevel
       0432  si5324.c:si5324SetManualClock
       0445  si5324.c:si5324SetInBuf
       0459  si5324.c:si5324SelectInput
       046C  si5324.c:si5324EnOuts
       047F  si5324.c:si5324Ical
       0492  si5324.c:si5324SetC1B
       04A6  si5324.c:si5324SetN1HS
       04C3  si5324.c:si5324SetNC1LS
       04E6  si5324.c:si5324SetNC2LS
       0509  si5324.c:si5324SetN2HS
       0526  si5324.c:si5324SetN2LS
       0549  si5324.c:si5324SetN31
       056C  _si5324SetupPll
       05E5  _si5324GetLockStatus
       05F2  si5324.c:si5324SetLockT
       060A  si5324.c:si5324SetFastLock
       061D  _initSi5324
       0636  _si5335Reset
       0654  _si5335SetFsPlan
       0667  _si5335SetAudioClock
       067A  _si5335SetRxRefClk2
       068D  _si5335SetRxRefClk1
       06A0  _initSi5335
       06AA  sspi.c:sspiSelect
       06B2  sspi.c:sspiWriteByte
       06C2  sspi.c:sspiReadByte
       06D0  _sspiWrite
       06E4  _sspiRead
       06F9  _initSSpiSclk
       06FC  xspi.c:xRWByte
       0721  xspi.c:xReadWrite
       0731  _xRead
       0739  _xWrite
       0744  _initXSpi
       0753  _initXilinxPins
       0762  _isFpgaReady
       0766  _enableFpga
       0768  _disableFpga
       076A  _getEqCD
       0782  _setCdEqEn
       0791  _assertRstEqCdSr
       07A6  _clearRstEqCdSr
       07BB  _assertSetEqCdSr
       07C7  _clearSetEqCdSr
       07D3  exaudio.c:setGrpOneOutput
       07F4  exaudio.c:setGrpOneInput
       0815  exaudio.c:setGrpTwoOutput
       0836  exaudio.c:setGrpTwoInput
       0857  _setAudGrpInOut
       086B  _initExAes
       0872  _getRxModeLocked
       088A  _getRxSdModeLocked
       08A2  _getRxHdModeLocked
       08BA  _getRx3gModeLocked
       08D2  _getRxM
       08EA  _getRx3gbLock
       0902  _getRxScan
       091A  _isRxTLock
       0932  _getRxTFormat
       0946  _getRxTRate
       095E  _getRxVpid1
       096E  _getRxVpid2
       097E  _getRxVpid3
       098E  _getRxVpid4
       099E  _isRxVpidValid
       09B2  _setRxReset
       09C5  _clearRxReset
       09D8  _setTxReset
       09E4  _clearTxReset
       09F0  _setTxInsertLn
       09FC  _clearTxInsertLn
       0A08  _setTxInsertEdh
       0A14  _clearTxInsertEdh
       0A20  _setTxInsertVpid
       0A2C  _clearTxInsertVpid
       0A38  _setTxOverwriteVpid
       0A44  _clearTxOverwriteVpid
       0A50  _setTxEnVpidLineF2
       0A5C  _clearTxEnVpidLineF2
       0A68  _setTxInsertCrc
       0A74  _clearTxInsertCrc
       0A80  _setTxVpidByte1
       0A88  _setTxVpidByte2
       0A90  _setTxVpidByte3
       0A98  _setTxVpidByte4
       0AA0  _setTxVpidLnf1
       0AB5  _setTxVpidLnf2
       0ACA  _getRxUserClkLock
       0ADE  _getTxUserClkLock
       0AEA  _setRxGtpReset
       0AFD  _clearRxGtpReset
       0B10  _setTxGtpReset
       0B1C  _clearTxGtpReset
       0B28  _getVidInfo
       0B88  _selectInput
       0B9B  _setRxPllReset
       0BAE  _clearRxPllReset
       0BC1  _setVidFifoReset
       0BCD  _clearVidFifoReset
       0BD9  _setTxDcmReset
       0BE5  _clearTxDcmReset
       0BF1  _getVidStandard
       0C17  _getHdChannelActive
       0C73  _setDmxGroupSelect
       0C9D  _setDemuxReset
       0CB2  _clearDemuxReset
       0CC7  _setSwapAes
       0CD3  _clearSwapAes
       0CDF  _getAudioDetect
       0CF7  _setAesGenReset
       0D0C  _clearAesGenReset
       0D21  pop_xgset30FC
       0D2A  push_xgsetF0FC
       0D2C  push_xgset30FC
       0D2E  push_xgset00FC
       0D30  push_xgset003C
       0D35  push_xgset300C
       0D3A  pop_xgset300C
       0D3F  push_xgsetF00C
       0D46  pop_xgsetF00C
       0D4D  push_xgset303C
       0D54  pop_xgset303C
       0D5B  push_xgsetF03C
       0D64  pop_xgsetF03C
       0D6D  __text_end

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

