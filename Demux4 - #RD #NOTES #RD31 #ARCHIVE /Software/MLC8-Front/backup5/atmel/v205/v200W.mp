NOTE: AVR Code addresses are word addresses
All other addresses (including ones in FLASH) are byte addresses

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                        func_lit   008C   022E =    558. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       008C  __func_lit_start
       02BA  __func_lit_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                           idata   02BA   00E7 =    231. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       02BA  __idata_start
       03A1  __idata_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            text   03A2   6888 =  26760. bytes (rel,con,rom)

       Addr  Global Symbol
      -----  --------------------------------
       01D1  __start
       01D1  __text_start
       01F3  _exit
       01F4  _initialization
       020C  _port_init
       0226  _uart0_init
       023E  _uart0_rx_isr
       0275  _UART0_disable
       0277  _UART0_enable
       0279  _uart1_init
       028B  _SWITCH_ENCODER1
       029A  _TRANSLATE_ENCODER1
       02DE  _SHAFT_ENCODER1
       02F0  _SWITCH_ENCODER2
       02FF  _TRANSLATE_ENCODER2
       0345  _SHAFT_ENCODER2
       0357  _SWITCH_ENCODER3
       0366  _TRANSLATE_ENCODER3
       03AD  _SHAFT_ENCODER3
       03BF  _SWITCH_ENCODER4
       03CE  _TRANSLATE_ENCODER4
       0415  _SHAFT_ENCODER4
       0427  _SWITCH_ENCODER5
       0436  _TRANSLATE_ENCODER5
       047D  _SHAFT_ENCODER5
       048F  _SWITCH_ENCODER6
       049E  _TRANSLATE_ENCODER6
       04E5  _SHAFT_ENCODER6
       04F7  _SWITCH_ENCODER7
       0506  _TRANSLATE_ENCODER7
       054D  _SHAFT_ENCODER7
       055F  _SWITCH_ENCODER8
       056E  _TRANSLATE_ENCODER8
       05B5  _SHAFT_ENCODER8
       05C7  _SWITCH_ENCODER9
       05D6  _TRANSLATE_ENCODER9
       062B  _SHAFT_ENCODER9
       063D  _MASTER_VOLUME
       0695  _GAIN_CONTROL_1
       06F2  _GAIN_CONTROL_2
       074F  _GAIN_CONTROL_3
       07AC  _GAIN_CONTROL_4
       0809  _GAIN_CONTROL_5
       0866  _GAIN_CONTROL_6
       08C3  _GAIN_CONTROL_7
       0920  _GAIN_CONTROL_8
       097D  _DATA_initialization
       0A55  _LEDS_OFF
       0A56  _CONVERT_DIAL_INFORMATION
       0AB2  _MSB_LED
       0AF8  _DIM_LED_BAR_DOT
       0BC5  _DIM_LED_BAR
       0C5E  _ALTERA_RESET
       0C68  _ALTERA_write
       0F1F  _write_data
       0F30  _write_data_long
       0F55  _write_data_int
       0F68  _UART0_setup
       107E  _UART0_transmit_counter
       1456  _UART0_receive
       146A  _UART0_transmit
       1473  _UART0_RX_RESET
       147A  _UART0_receive_buffer
       14A4  _UART0_translate
       18F5  _SAVE_PRESET1
       197A  _SAVE_PRESET2
       19FF  _SAVE_PRESET3
       1A7C  _SAVE_PRESET4
       1AF9  _RECALL_PRESET1
       1BA0  _RECALL_PRESET2
       1C47  _RECALL_PRESET3
       1CE7  _RECALL_PRESET4
       1D87  _LED_CHECK
       1EBC  _FLASH_LEDS
       1EE0  _UART0_com_check
       1F4B  _PROCESS_PUSHBUTTONS
       1F53  _READ_SWITCHES
       1F5A  _TRANSLATE_SWITCHES
       1FE4  _DEBOUNCE_PUSHBUTTONS
       1FF8  _RESET_SOURCE
       2064  _RESET_MODE
       207F  _TRANSLATE_PUSHBUTTONS
       2315  _INVERT_DATA
       2321  _UART1_transmit_counter
       236E  _UART1_receive
       238D  _UART1_transmit
       2394  _UART1_RX_RESET
       23A3  _UART1_translate
       243A  _UART1_com_check
       2452  _main
       251C  _wait_ms
       2530  _wait_us
       2545  _watchdog_init
       2549  _EEPROM_initialization
       254D  _SAVE_DATA
       255F  _READ_ENCODER1
       2561  _DEBOUNCE_ENCODER1
       2578  _READ_SHAFT_ENCODER1
       257A  _TRANSLATE_SHAFT_ENCODER1
       259E  _PROCESS_SHAFT_ENCODER1
       271F  _READ_ENCODER2
       2721  _DEBOUNCE_ENCODER2
       2738  _READ_SHAFT_ENCODER2
       273B  _TRANSLATE_SHAFT_ENCODER2
       2765  _PROCESS_SHAFT_ENCODER2
       28E6  _READ_ENCODER3
       28E8  _DEBOUNCE_ENCODER3
       28FF  _READ_SHAFT_ENCODER3
       2901  _TRANSLATE_SHAFT_ENCODER3
       2925  _PROCESS_SHAFT_ENCODER3
       2AA6  _READ_ENCODER4
       2AA8  _DEBOUNCE_ENCODER4
       2ABF  _READ_SHAFT_ENCODER4
       2AC1  _TRANSLATE_SHAFT_ENCODER4
       2AEA  _PROCESS_SHAFT_ENCODER4
       2C6B  _READ_ENCODER5
       2C6D  _DEBOUNCE_ENCODER5
       2C84  _READ_SHAFT_ENCODER5
       2C87  _TRANSLATE_SHAFT_ENCODER5
       2CAB  _PROCESS_SHAFT_ENCODER5
       2E2C  _READ_ENCODER6
       2E2E  _DEBOUNCE_ENCODER6
       2E45  _READ_SHAFT_ENCODER6
       2E47  _TRANSLATE_SHAFT_ENCODER6
       2E6B  _PROCESS_SHAFT_ENCODER6
       2FEC  _READ_ENCODER7
       2FEE  _DEBOUNCE_ENCODER7
       3005  _READ_SHAFT_ENCODER7
       3007  _TRANSLATE_SHAFT_ENCODER7
       302F  _PROCESS_SHAFT_ENCODER7
       31B0  _READ_ENCODER8
       31B2  _DEBOUNCE_ENCODER8
       31C9  _READ_SHAFT_ENCODER8
       31CB  _TRANSLATE_SHAFT_ENCODER8
       31F7  _PROCESS_SHAFT_ENCODER8
       3378  _READ_ENCODER9
       337B  _DEBOUNCE_ENCODER9
       3392  _READ_SHAFT_ENCODER9
       3394  _TRANSLATE_SHAFT_ENCODER9
       33BD  _PROCESS_SHAFT_ENCODER9
       353E  xspi.c:wait
       3546  xspi.c:xRWByte
       3568  xspi.c:xReadWrite
       3578  _xRead
       3580  _xWrite
       358B  _initXSpi
       3599  push_arg4
       359B  push_arg2
       359E  asr16
       35A5  mod8u
       35A7  div8u
       35A8  xdiv8u
       35BD  push_xgset300C
       35C2  pop_xgset300C
       35C7  push_xgsetF00C
       35CE  pop_xgsetF00C
       35D5  push_xgsetF03C
       35DE  pop_xgsetF03C
       35E7  lsl32
       35F3  lsr32
       35FF  _EEPROMread
       3606  _EEPROMwrite
       3615  __text_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                            data   0100   00E7 =    231. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       0100  _transmit_counter0
       0100  __data_start
       0102  _transmit_counter1
       0104  _start_timer
       0105  _start_com_timer
       0106  _data_available1
       0107  _uart_byte1
       0108  _sdi_carrier_lock
       0109  _sdi_audio_lock
       010A  _sdi_check
       010B  _sdi_check_counter
       010C  _sdi_data_out1
       010D  _sdi_data_out2
       010E  _HD_SD
       010F  _data_available0
       0110  _uart_byte0
       0111  _uart_byte0_next
       0112  _uart_received_dollar
       0113  _information_refresh
       0114  _uart_rx_index0
       0115  _uart_tx_index0
       0116  _uart_received0
       0117  _rx_index_temp0
       0118  _tx_send_data0
       0119  _rx_index0
       011A  _uart_sort_data0
       011B  _uart_new_data_sorted0
       011C  _uart_received_POUND0
       011D  _uart_received_DOLLAR0
       011E  _translate_index0
       011F  _POUND_index
       0120  _DOLLAR_index
       0121  _gain1
       0122  _gain2
       0123  _gain3
       0124  _gain4
       0125  _gain5
       0126  _gain6
       0127  _gain7
       0128  _gain8
       0129  _pgain1
       012A  _pgain2
       012B  _pgain3
       012C  _pgain4
       012D  _pgain5
       012E  _pgain6
       012F  _pgain7
       0130  _pgain8
       0131  _pvolume
       0132  _new_gain1_data
       0133  _new_gain2_data
       0134  _new_gain3_data
       0135  _new_gain4_data
       0136  _new_gain5_data
       0137  _new_gain6_data
       0138  _new_gain7_data
       0139  _new_gain8_data
       013A  _new_volume_data
       013B  _new_preset_data
       013C  _new_mode_data
       013D  _new_source_data
       013E  _gain1_take
       013F  _gain2_take
       0140  _gain3_take
       0141  _gain4_take
       0142  _gain5_take
       0143  _gain6_take
       0144  _gain7_take
       0145  _gain8_take
       0146  _volume_take
       0147  _preset_take
       0148  _mode_take
       0149  _source_take
       014A  _group_take
       014B  _response0
       014C  _read_information
       014D  _send_information
       014E  _gain1_hundreds
       014F  _gain1_tens
       0150  _gain1_ones
       0151  _gain2_hundreds
       0152  _gain2_tens
       0153  _gain2_ones
       0154  _gain3_hundreds
       0155  _gain3_tens
       0156  _gain3_ones
       0157  _gain4_hundreds
       0158  _gain4_tens
       0159  _gain4_ones
       015A  _gain5_hundreds
       015B  _gain5_tens
       015C  _gain5_ones
       015D  _gain6_hundreds
       015E  _gain6_tens
       015F  _gain6_ones
       0160  _gain7_hundreds
       0161  _gain7_tens
       0162  _gain7_ones
       0163  _gain8_hundreds
       0164  _gain8_tens
       0165  _gain8_ones
       0166  _gain1_hundreds1
       0167  _gain1_tens1
       0168  _gain1_ones1
       0169  _gain2_hundreds1
       016A  _gain2_tens1
       016B  _gain2_ones1
       016C  _gain3_hundreds1
       016D  _gain3_tens1
       016E  _gain3_ones1
       016F  _gain4_hundreds1
       0170  _gain4_tens1
       0171  _gain4_ones1
       0172  _gain5_hundreds1
       0173  _gain5_tens1
       0174  _gain5_ones1
       0175  _gain6_hundreds1
       0176  _gain6_tens1
       0177  _gain6_ones1
       0178  _gain7_hundreds1
       0179  _gain7_tens1
       017A  _gain7_ones1
       017B  _gain8_hundreds1
       017C  _gain8_tens1
       017D  _gain8_ones1
       017E  _communication_mode
       017F  _preset
       0180  _preset0
       0181  _new_data
       0182  _new_data1
       0183  _preset_pb1
       0184  _level
       0185  _audio
       0186  _volume
       0187  _mute_level
       0188  _volume_hundreds
       0189  _volume_tens
       018A  _volume_ones
       018B  _volume_hundreds1
       018C  _volume_tens1
       018D  _volume_ones1
       018E  _master_mute
       018F  _ch1_mute
       0190  _ch2_mute
       0191  _ch3_mute
       0192  _ch4_mute
       0193  _ch5_mute
       0194  _ch6_mute
       0195  _ch7_mute
       0196  _ch8_mute
       0197  _pgain1_monitor
       0198  _pgain2_monitor
       0199  _pgain3_monitor
       019A  _pgain4_monitor
       019B  _pgain5_monitor
       019C  _pgain6_monitor
       019D  _pgain7_monitor
       019E  _pgain8_monitor
       019F  _pvolume_monitor
       01A0  _update_gain1
       01A1  _update_gain2
       01A2  _update_gain3
       01A3  _update_gain4
       01A4  _update_gain5
       01A5  _update_gain6
       01A6  _update_gain7
       01A7  _update_gain8
       01A8  _update_volume
       01A9  _update
       01AA  _pmode_select
       01AB  _mode_select
       01AC  _group_select
       01AD  _pgroup_select
       01AE  _mode_temp
       01AF  _source_select
       01B0  _psource_select
       01B1  _source_mode
       01B2  _source_press
       01B3  _activity_counter
       01B5  _receptions
       01B6  _rx_constant
       01B7  _pb
       01B8  _input_refresh
       01B9  _preset_press
       01BA  _gain_lock
       01BB  _flash_count
       01BD  _led_flash_status
       01BE  _loss_of_com
       01BF  _knob_activity
       01C0  _sdi34_enabled
       01C1  _mute_rotations
       01C2  _mute1_rotations
       01C3  _mute2_rotations
       01C4  _mute3_rotations
       01C5  _mute4_rotations
       01C6  _mute5_rotations
       01C7  _mute6_rotations
       01C8  _mute7_rotations
       01C9  _mute8_rotations
       01CA  _knob_count
       01CB  _dim_enabled
       01CC  _encoder_state1
       01CD  _encoder_state1_hold_up
       01CE  _encoder_state1_hold_down
       01CF  _encoder_state2
       01D0  _encoder_state2_hold_up
       01D1  _encoder_state2_hold_down
       01D2  _encoder_state3
       01D3  _encoder_state3_hold_up
       01D4  _encoder_state3_hold_down
       01D5  _encoder_state4
       01D6  _encoder_state4_hold_up
       01D7  _encoder_state4_hold_down
       01D8  _encoder_state5
       01D9  _encoder_state5_hold_up
       01DA  _encoder_state5_hold_down
       01DB  _encoder_state6
       01DC  _encoder_state6_hold_up
       01DD  _encoder_state6_hold_down
       01DE  _encoder_state7
       01DF  _encoder_state7_hold_up
       01E0  _encoder_state7_hold_down
       01E1  _encoder_state8
       01E2  _encoder_state8_hold_up
       01E3  _encoder_state8_hold_down
       01E4  _encoder_state9
       01E5  _encoder_state9_hold_up
       01E6  _encoder_state9_hold_down
       01E7  __data_end

Area                               Addr   Size   Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                             bss   01E7   01D6 =    470. bytes (rel,con,ram)

       Addr  Global Symbol
      -----  --------------------------------
       01E7  __bss_start
       01E7  _dial_information
       021D  _preset_counter1
       021F  _preset_counter
       0221  _pb_counter
       0222  _pb_release
       0223  _pushbuttons
       0224  _source_select1
       0225  _mode_hold
       0226  _refresh
       0227  _communication_monitor_counter
       0229  _communication_refresh
       022A  _group_hold
       022B  _source_hold
       022C  _mode_select1
       022D  _preset1
       022E  _pb_temp2
       022F  _switch_preset
       0230  _pb_temp
       0231  _ALTERA18
       0232  _ALTERA17
       0233  _ALTERA16
       0234  _ALTERA15
       0235  _ALTERA14
       0236  _ALTERA13
       0237  _ALTERA12
       0238  _ALTERA11
       0239  _ALTERA10
       023A  _ALTERA9
       023B  _ALTERA8
       023C  _ALTERA7
       023D  _ALTERA6
       023E  _ALTERA5
       023F  _ALTERA4
       0240  _ALTERA3
       0241  _ALTERA2
       0242  _ALTERA1
       0243  _rx_buffer
       0273  _uart_rx_data0
       0274  _uart_tx_data0
       0275  _uart_rx_buffer0
       0375  _sdi_data_in
       0376  _uart_received1
       0377  _uart_tx_data1
       0378  _com_counter1
       037A  _com_counter0
       037C  _test2
       037D  _test1
       037E  _switch1_counter
       037F  _release1
       0380  _encoder_action1
       0381  _shaft_encoder1
       0382  _encoder1_data
       0383  _switch1
       0385  _switch2_counter
       0386  _release2
       0387  _encoder_action2
       0388  _shaft_encoder2
       0389  _encoder2_data
       038A  _switch2
       038C  _switch3_counter
       038D  _release3
       038E  _encoder_action3
       038F  _shaft_encoder3
       0390  _encoder3_data
       0391  _switch3
       0393  _switch4_counter
       0394  _release4
       0395  _encoder_action4
       0396  _shaft_encoder4
       0397  _encoder4_data
       0398  _switch4
       039A  _switch5_counter
       039B  _release5
       039C  _encoder_action5
       039D  _shaft_encoder5
       039E  _encoder5_data
       039F  _switch5
       03A1  _switch6_counter
       03A2  _release6
       03A3  _encoder_action6
       03A4  _shaft_encoder6
       03A5  _encoder6_data
       03A6  _switch6
       03A8  _switch7_counter
       03A9  _release7
       03AA  _encoder_action7
       03AB  _shaft_encoder7
       03AC  _encoder7_data
       03AD  _switch7
       03AF  _switch8_counter
       03B0  _release8
       03B1  _encoder_action8
       03B2  _shaft_encoder8
       03B3  _encoder8_data
       03B4  _switch8
       03B6  _switch9_counter
       03B7  _release9
       03B8  _encoder_action9
       03B9  _shaft_encoder9
       03BA  _encoder9_data
       03BB  _switch9
       03BD  __bss_end

Area                               Start  End    Decimal Bytes (Attributes)
--------------------------------   ----   ----   ------- ----- ------------
                          vector   0000   004C =     76. bytes (abs,ovr,rom)

Files Linked      [ module(s) ]

C:\iccv715avr\lib\crtatmega.o	[ crtatmega.s ]
v200w.o	[ v200w.c ]
common.o	[ common.c ]
encoder1.o	[ encoder1.c ]
encoder2.o	[ encoder2.c ]
encoder3.o	[ encoder3.c ]
encoder4.o	[ encoder4.c ]
encoder5.o	[ encoder5.c ]
encoder6.o	[ encoder6.c ]
encoder7.o	[ encoder7.c ]
encoder8.o	[ encoder8.c ]
encoder9.o	[ encoder9.c ]
xspi.o	[ xspi.c ]
<library>	[ asave.s, asr16.s, div8u.s, gpushx.s, gpushz.s, gpushb.s, lsl32.s, lsr32.s, eepromr.s, eepromw.s ]

User Global Definitions

ram_end = 0x10ff
hwstk_size = 0x1e

User Base Address Definitions

func_lit = 0x8c
data = 0x100
eeprom:0.4096
bootloader:0x1F800.0x20000

