NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   008C   0027 =     39. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       008C  __idata_start
       00B3  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   00B4   0FC6 =   4038. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       005A  __start
       005A  __text_start
       007C  _exit
       007D  _main
       010C  _initDevices
       0112  _portInit
       012E  _watchDogInit
       0132  _uart0Init
       013F  _alteraReset
       0151  _uart0Receive
       0163  _uart0RxReset
       0166  _processUart
       01EB  _uart0TransmitCounter
       021C  _uart0Transmit
       0225  _readGs1560Status
       0237  _processSdiLockStatus
       024F  _processHdSdControl
       0261  _translateInput
       0277  _debounceInput
       0294  _processAudioInformation
       02DE  _alteraWrite
       0319  _writeData
       032A  _alteraRead
       037C  _readData
       038C  _readData1
       039C  _readData2
       03AC  _audio1Detect
       03CE  _alignmentCheck
       03D8  _translateError2
       03F4  _invertData
       0400  _debounceError2
       041D  _processAlignmentCheck
       0459  _compareAudio1Audio2
       0478  _compareAudio3Audio4
       0497  _sampleCount
       04A0  _sampleCompare
       04B5  _translateError3
       04D1  _debounceError3
       04EE  _processSample12Compare
       052F  _translateError4
       054B  _debounceError4
       0568  _processSample34Compare
       05A9  _compareAudio5Audio6
       05C8  _translateError2_3
       05E4  _debounceError2_3
       0601  _processSample56Compare
       0642  _compareAudio7Audio8
       0661  _translateError2_4
       067D  _debounceError2_4
       069A  _processSample78Compare
       06DB  _processGroupCompare1
       06ED  _processHdSdCompare
       0703  _translateResetVector
       0735  _processGroupCompare2
       0747  _translateResetVector1
       0779  _uart0_init
       0786  _uart0_rx_isr
       07F2  _process_uart
       0814  pop_xgset30FC
       081D  push_xgsetF0FC
       081F  push_xgset30FC
       0821  push_xgset00FC
       0823  push_xgset003C
       0828  push_xgset303C
       082F  pop_xgset303C
       0836  lsl16
       083D  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   0027 =     39. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  __data_start
       0100  _uartReceived0
       0101  _uartByte1
       0102  _dataAvailable0
       0103  _init
       0104  _cd
       0105  _groupSel
       0106  _sd_hd
       0107  _rcByp
       0108  _smpte
       0109  _lock60
       010A  _audioInformation
       010B  _audio1
       010C  _audio2
       010D  _audio3
       010E  _audio4
       010F  _error2
       0110  _reset2
       0111  _errorCheck3
       0112  _reset3
       0113  _error3
       0114  _errorCheck4
       0115  _reset4
       0116  _error4
       0117  _errorCheck2_3
       0118  _reset2_3
       0119  _error2_3
       011A  _errorCheck2_4
       011B  _reset2_4
       011C  _error2_4
       011D  _previousGroupSel1
       011E  _error5
       011F  _error6
       0120  _error2_6
       0121  _resetEnable
       0122  _previousGroupSel2
       0123  _error2_5
       0124  _resetEnable1
       0125  _uart0Pntr
       0127  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   0127   004C =     76. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0127  _uart0Rx
       0127  __bss_start
       0131  _resetCounter1
       0132  _resetCounter
       0133  _previousSdHd
       0134  _error2_4Counter
       0136  _release2_4
       0137  _switch2_4Counter
       0139  _switch2_4
       013A  _error2_3Counter
       013C  _release2_3
       013D  _switch2_3Counter
       013F  _switch2_3
       0140  _error4Counter
       0142  _release4
       0143  _switch4Counter
       0145  _switch4
       0146  _error3Counter
       0148  _release3
       0149  _switch3Counter
       014B  _switch3
       014C  _error2Counter
       014E  _release2
       014F  _switch2Counter
       0151  _switch2
       0152  _altera18
       0153  _altera17
       0154  _altera16
       0155  _altera15
       0156  _altera14
       0157  _altera13
       0158  _altera12
       0159  _altera11
       015A  _altera10
       015B  _altera9
       015C  _altera8
       015D  _altera7
       015E  _altera6
       015F  _altera5
       0160  _altera4
       0161  _altera3
       0162  _altera2
       0163  _altera1
       0164  _resetVector1
       0165  _resetVector
       0166  _switch1Counter
       0168  _switch1
       0169  _release1
       016A  _transmitCounter0
       016B  _groupSelCounter
       016C  _audioSelect2
       016D  _audioSelect1
       016E  _pGroupSel
       016F  _uartTxData0
       0170  _uart0TxData
       0171  _uartRxData1
       0172  _uartRxData0
       0173  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   004C =     76. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv7avr\lib\crtatmega.o	[ crtatmega.s ]
demux3_v400.o	[ demux3_v400.c ]
<library>	[ gpop4.s, gpush.s, gpusha.s, lsl16.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x8c
data = 0x100
eeprom:0.4096
bootloader:0x1F800.0x20000

