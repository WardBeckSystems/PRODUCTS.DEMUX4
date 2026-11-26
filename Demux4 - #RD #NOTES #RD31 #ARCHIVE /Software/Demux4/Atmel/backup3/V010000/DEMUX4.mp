NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   008C   0014 =     20. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       008C  __idata_start
       00A0  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   00A0   1852 =   6226. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       0050  __text_start
       0050  __start
       0072  _exit
       0073  _initPorts
       008A  _wait
       0092  _initWatchDog
       0096  _initLeds
       009D  _setSdiLed
       00A3  _setGr1Led
       00A9  _setGr2Led
       00AF  _initTestPins
       00B4  _setTestPin
       00B8  _clearTestPin
       00BE  _initUartControlPin
       00C1  _initUart0
       00D7  _processUart
       00F7  _uart0_rx_isr
       014C  _setAudioGroups
       0176  _setInputVideo
       017B  _processLockStatus
       0196  _debounceCableCd
       01AC  _debounceTxClock
       01C2  _debounceRxLock
       01D8  _main
       0281  si5324.c:si5324Reset
       02A8  _readC1bStat
       02BB  si5324.c:si5324SetBW
       02D7  si5324.c:si5324SetClockSelector
       02EA  si5324.c:si5324SetOutLevel
       02FD  si5324.c:si5324SetManualClock
       0310  si5324.c:si5324SetInBuf
       0324  si5324.c:si5324SelectInput
       0337  si5324.c:si5324EnOuts
       034A  si5324.c:si5324Ical
       035D  si5324.c:si5324SetC1B
       0371  si5324.c:si5324SetN1HS
       038E  si5324.c:si5324SetNC1LS
       03B1  si5324.c:si5324SetNC2LS
       03D4  si5324.c:si5324SetN2HS
       03F1  si5324.c:si5324SetN2LS
       0414  si5324.c:si5324SetN31
       0437  _si5324SetupPll
       04B0  _si5324GetLockStatus
       04BD  si5324.c:si5324SetLockT
       04D5  si5324.c:si5324SetFastLock
       04E8  _initSi5324
       0501  _si5335Reset
       051F  _si5335SetFsPlan
       0532  _si5335SetAudioClock
       0545  _si5335SetRxRefClk2
       0558  _si5335SetRxRefClk1
       056B  _initSi5335
       0575  sspi.c:sspiSelect
       057D  sspi.c:sspiWriteByte
       058D  sspi.c:sspiReadByte
       059B  _sspiWrite
       05AF  _sspiRead
       05C4  _initSSpiSclk
       05C7  xspi.c:xRWByte
       05EC  xspi.c:xReadWrite
       05FC  _xRead
       0604  _xWrite
       060F  _initXSpi
       0617  _initXilinxPins
       0626  _isFpgaReady
       062A  _enableFpga
       062C  _disableFpga
       062E  _getEqCD
       0646  _setCdEqEn
       0655  exaudio.c:setGrpOneOutput
       0676  exaudio.c:setGrpOneInput
       0697  exaudio.c:setGrpTwoOutput
       06B8  exaudio.c:setGrpTwoInput
       06D9  _setAudGrpInOut
       06ED  _initExAes
       06F4  _getRxModeLocked
       070C  _getRxSdModeLocked
       0724  _getRxHdModeLocked
       073C  _getRx3gModeLocked
       0754  _getRxM
       076C  _getRx3gbLock
       0784  _getRxScan
       079C  _isRxTLock
       07B4  _getRxTFormat
       07C8  _getRxTRate
       07E0  _getRxVpid1
       07F0  _getRxVpid2
       0800  _getRxVpid3
       0810  _getRxVpid4
       0820  _isRxVpidValid
       0834  _setRxReset
       0847  _clearRxReset
       085A  _setTxReset
       0866  _clearTxReset
       0872  _setTxInsertLn
       087E  _clearTxInsertLn
       088A  _setTxInsertEdh
       0896  _clearTxInsertEdh
       08A2  _setTxInsertVpid
       08AE  _clearTxInsertVpid
       08BA  _setTxOverwriteVpid
       08C6  _clearTxOverwriteVpid
       08D2  _setTxEnVpidLineF2
       08DE  _clearTxEnVpidLineF2
       08EA  _setTxInsertCrc
       08F6  _clearTxInsertCrc
       0902  _setTxVpidByte1
       090A  _setTxVpidByte2
       0912  _setTxVpidByte3
       091A  _setTxVpidByte4
       0922  _setTxVpidLnf1
       0937  _setTxVpidLnf2
       094C  _getRxUserClkLock
       0960  _getTxUserClkLock
       096C  _setRxGtpReset
       097F  _clearRxGtpReset
       0992  _setTxGtpReset
       099E  _clearTxGtpReset
       09AA  _getVidInfo
       0A0A  _selectInput
       0A1D  _setRxPllReset
       0A30  _clearRxPllReset
       0A43  _setVidFifoReset
       0A4F  _clearVidFifoReset
       0A5B  _setTxDcmReset
       0A67  _clearTxDcmReset
       0A73  _getVidStandard
       0A9E  _getHdChannelActive
       0AFA  _setHdGroupSelect
       0BB3  _setHdDemuxReset
       0BE5  _clearHdDemuxReset
       0C17  _setSwapAes
       0C23  _clearSwapAes
       0C2F  push_arg4
       0C31  push_arg2
       0C34  pop_xgset30FC
       0C3D  pop_xgsetF0FC
       0C48  push_xgsetF0FC
       0C4A  push_xgset30FC
       0C4C  push_xgset00FC
       0C4E  push_xgset003C
       0C53  push_xgset300C
       0C58  pop_xgset300C
       0C5D  push_xgsetF00C
       0C64  pop_xgsetF00C
       0C6B  push_xgset303C
       0C72  pop_xgset303C
       0C79  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0014 =     20. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  __data_start
       0100  _fpgaTimer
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
       0114  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0114   0011 =     17. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0114  __bss_start
       0114  _vidInfo
       0119  _input_select1
       011A  _audio_select1
       011B  _rxDataBuffer
       0125  __bss_end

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
<library>	[ asave.s, gpop4.s, gpop5.s, gpush.s, gpushx.s, gpushz.s, gpusha.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x8c
data = 0x100
eeprom:0.4096
bootloader:0x1F800.0x20000

