	.module uart.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\AMS8-5\v2200\uart.c
	.dbfunc e UART0_setup _UART0_setup fV
	.even
_UART0_setup::
	.dbline -1
	.dbline 9
; #include "common.h"
; 
; extern void wait_ms(int time);
; extern void SIEMENS8_lcd_display(char *data1);
; 
; /* 			This section is for the UART					 */
; /*************************************************************/
; void UART0_setup(void)
; {
	.dbline 10
;  if (communication_refresh == YES){
	lds R24,_communication_refresh
	cpi R24,1
	breq X12
	xjmp L2
X12:
X0:
	.dbline 10
	.dbline 11
;  	communication_refresh = NO;
	clr R2
	sts _communication_refresh,R2
	.dbline 12
; 	data_available0 = YES; 	 	 	// transmit data with UART when buffer is empty
	ldi R24,1
	sts _data_available0,R24
	.dbline 13
; 	if (communication_mode == VOLUME_SCREEN){
	lds R24,_communication_mode
	cpi R24,10
	brne L4
X1:
	.dbline 13
	.dbline 14
; 	   uart_byte0_next = VOLUME_COM;	   
	ldi R24,1
	sts _uart_byte0_next,R24
	.dbline 15
; 	   }	   
	xjmp L5
L4:
	.dbline 16
; 	else if (communication_mode == INFORMATION_SCREEN){
	lds R2,_communication_mode
	tst R2
	brne L6
X2:
	.dbline 16
	.dbline 17
; 	   switch (display){
	lds R16,_display
	clr R17
	cpi R16,0
	cpc R16,R17
	breq L11
X3:
	cpi R16,1
	ldi R30,0
	cpc R17,R30
	breq L12
X4:
	cpi R16,0
	ldi R30,0
	cpc R17,R30
	brlt L8
X5:
L14:
	cpi R16,11
	ldi R30,0
	cpc R17,R30
	breq L13
X6:
	xjmp L8
L11:
	.dbline 19
;          case CONFIGURATION:
;  		   uart_byte0_next = GENERAL_COM;	
	clr R2
	sts _uart_byte0_next,R2
	.dbline 20
; 		   break;
	xjmp L7
L12:
	.dbline 22
;  		 case DIALNORM:
; 		   command3 = 0x30 + dialnorm_pgm;	
	lds R24,_dialnorm_pgm
	subi R24,208    ; addi 48
	sts _command3,R24
	.dbline 23
; 		   uart_byte0_next = GENERAL_COM;	
	clr R2
	sts _uart_byte0_next,R2
	.dbline 24
; 		   break; 		
	xjmp L7
L13:
	.dbline 26
;  		 case MIXLEVEL:
;  		   command3 = 0x30 + mixlevel_pgm;	
	lds R24,_mixlevel_pgm
	subi R24,208    ; addi 48
	sts _command3,R24
	.dbline 27
; 		   uart_byte0_next = GENERAL_COM;	
	clr R2
	sts _uart_byte0_next,R2
	.dbline 28
; 		   break; 
	xjmp L7
L8:
	.dbline 30
;  		 default: 	   
;  		   uart_byte0_next = GENERAL_COM;	
	clr R2
	sts _uart_byte0_next,R2
	.dbline 31
; 		   }
	.dbline 32
; 		 }
	xjmp L7
L6:
	.dbline 33
; 	else if (communication_mode == SOURCE_SCREEN){
	lds R24,_communication_mode
	cpi R24,1
	brne L15
X7:
	.dbline 33
	.dbline 34
; 		 uart_byte0_next = GENERAL_COM;
	clr R2
	sts _uart_byte0_next,R2
	.dbline 35
;          }
	xjmp L16
L15:
	.dbline 36
; 	else if (communication_mode == FAVOURITE_SCREEN){
	lds R24,_communication_mode
	cpi R24,255
	brne L17
X8:
	.dbline 36
	.dbline 37
; 		 uart_byte0_next = FAVOURITE_COM;
	ldi R24,2
	sts _uart_byte0_next,R24
	.dbline 38
; 		 }
	xjmp L18
L17:
	.dbline 39
; 	else if (communication_mode == LEFT_MIX_SCREEN){
	lds R24,_communication_mode
	cpi R24,11
	brne L19
X9:
	.dbline 39
	.dbline 40
; 		 uart_byte0_next = LEFT_MIX_COM;
	ldi R24,3
	sts _uart_byte0_next,R24
	.dbline 41
; 		 }
	xjmp L20
L19:
	.dbline 42
; 	else if (communication_mode == RIGHT_MIX_SCREEN){
	lds R24,_communication_mode
	cpi R24,12
	brne L21
X10:
	.dbline 42
	.dbline 43
; 		 uart_byte0_next = RIGHT_MIX_COM;
	ldi R24,4
	sts _uart_byte0_next,R24
	.dbline 44
; 		 }
	xjmp L22
L21:
	.dbline 45
; 	else if (communication_mode == SETUP_SCREEN){
	lds R24,_communication_mode
	cpi R24,101
	brne L23
X11:
	.dbline 45
	.dbline 46
; 		 uart_byte0_next = SETUP_COM;
	ldi R24,5
	sts _uart_byte0_next,R24
	.dbline 47
; 		 }
	xjmp L24
L23:
	.dbline 48
; 	else{
	.dbline 49
; 		 uart_byte0_next = GENERAL_COM;
	clr R2
	sts _uart_byte0_next,R2
	.dbline 50
; 		 }
L24:
L22:
L20:
L18:
L16:
L7:
L5:
	.dbline 51
; 	}
L2:
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART0_transmit_counter _UART0_transmit_counter fV
	.even
_UART0_transmit_counter::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 55
; }
; /***************************************************************/
; void UART0_transmit_counter(void)
; {
	.dbline 56
;  if (data_available0 == YES){
	lds R24,_data_available0
	cpi R24,1
	breq X194
	xjmp L26
X194:
X13:
	.dbline 56
	.dbline 57
;  	if (transmit_counter0 != Transmit_Counter)
	lds R24,_transmit_counter0
	lds R25,_transmit_counter0+1
	cpi R24,25
	ldi R30,0
	cpc R25,R30
	breq L28
X14:
	.dbline 58
; 	   transmit_counter0++;
	adiw R24,1
	sts _transmit_counter0+1,R25
	sts _transmit_counter0,R24
	xjmp L29
L28:
	.dbline 59
; 	else{
	.dbline 60
; 	   transmit_counter0 = 0;	   //start the transmit counter
	clr R2
	clr R3
	sts _transmit_counter0+1,R3
	sts _transmit_counter0,R2
	.dbline 62
; 	   //uart_received0 = 0;		   //reset uart received flag
; 	   switch(uart_byte0){
	lds R20,_uart_byte0
	clr R21
	cpi R20,1
	ldi R30,0
	cpc R21,R30
	breq L33
X15:
	cpi R20,3
	ldi R30,0
	cpc R21,R30
	brne X195
	xjmp L162
X195:
X16:
	cpi R20,4
	ldi R30,0
	cpc R21,R30
	brne X196
	xjmp L189
X196:
X17:
	cpi R20,5
	ldi R30,0
	cpc R21,R30
	brne X197
	xjmp L115
X197:
X18:
	xjmp L30
L33:
	.dbline 64
; 	   	  case VOLUME_COM:		  	// F command transmission
; 			 if (mode != MODE4){
	lds R24,_mode
	cpi R24,4
	brne X198
	xjmp L34
X198:
X19:
	.dbline 64
	.dbline 65
; 			   if (uart_tx_data0 == 0){
	lds R2,_uart_tx_data0
	tst R2
	brne L36
X20:
	.dbline 65
	.dbline 66
; 			   	  volume_ones1 = volume_ones;
	lds R2,_volume_ones
	sts _volume_ones1,R2
	.dbline 67
; 	   			  volume_tens1 = volume_tens;
	lds R2,_volume_tens
	sts _volume_tens1,R2
	.dbline 68
; 	   			  volume_hundreds1 = volume_hundreds;
	lds R2,_volume_hundreds
	sts _volume_hundreds1,R2
	.dbline 69
; 	   		  	  UART0_transmit(POUND);
	ldi R16,35
	xcall _UART0_transmit
	.dbline 70
; 				  }
	xjmp L31
L36:
	.dbline 71
; 			   else if (uart_tx_data0 == 1){
	lds R24,_uart_tx_data0
	cpi R24,1
	brne L38
X21:
	.dbline 71
	.dbline 72
; 			   	  UART0_transmit(chF);
	ldi R16,70
	xcall _UART0_transmit
	.dbline 73
; 				  }
	xjmp L31
L38:
	.dbline 74
; 			   else if (uart_tx_data0 == 2){
	lds R24,_uart_tx_data0
	cpi R24,2
	brne L40
X22:
	.dbline 74
	.dbline 75
; 			   	  if (mute == YES)
	lds R24,_mute
	cpi R24,1
	brne L42
X23:
	.dbline 76
; 				  	 UART0_transmit(chF);
	ldi R16,70
	xcall _UART0_transmit
	xjmp L31
L42:
	.dbline 78
; 				  else
; 				  	  UART0_transmit(volume_hundreds1);
	lds R16,_volume_hundreds1
	xcall _UART0_transmit
	.dbline 79
; 				  }
	xjmp L31
L40:
	.dbline 80
; 			   else if (uart_tx_data0 == 3){
	lds R24,_uart_tx_data0
	cpi R24,3
	brne L44
X24:
	.dbline 80
	.dbline 81
; 			   	  if (mute == YES)
	lds R24,_mute
	cpi R24,1
	brne L46
X25:
	.dbline 82
; 				  	 UART0_transmit(chF);
	ldi R16,70
	xcall _UART0_transmit
	xjmp L31
L46:
	.dbline 84
; 				  else
; 				  	  UART0_transmit(volume_tens1);
	lds R16,_volume_tens1
	xcall _UART0_transmit
	.dbline 85
; 				  }
	xjmp L31
L44:
	.dbline 86
; 			   else if (uart_tx_data0 == 4){
	lds R24,_uart_tx_data0
	cpi R24,4
	brne L48
X26:
	.dbline 86
	.dbline 87
; 			   	  if (mute == YES)
	lds R24,_mute
	cpi R24,1
	brne L50
X27:
	.dbline 88
; 				  	 UART0_transmit(chF);
	ldi R16,70
	xcall _UART0_transmit
	xjmp L31
L50:
	.dbline 90
; 				  else
; 				  	  UART0_transmit(volume_ones1);
	lds R16,_volume_ones1
	xcall _UART0_transmit
	.dbline 91
; 				  }
	xjmp L31
L48:
	.dbline 92
; 			   else if (uart_tx_data0 == 5){
	lds R24,_uart_tx_data0
	cpi R24,5
	brne L52
X28:
	.dbline 92
	.dbline 93
; 			   	  UART0_transmit(chE);
	ldi R16,69
	xcall _UART0_transmit
	.dbline 94
; 				  }
	xjmp L31
L52:
	.dbline 95
; 			   else if (uart_tx_data0 == 6){
	lds R24,_uart_tx_data0
	cpi R24,6
	brne L54
X29:
	.dbline 95
	.dbline 96
; 			   	  if (source == ASSIGNS)
	lds R2,_source
	tst R2
	brne L56
X30:
	.dbline 97
; 				   { 		 			 	  	 		 //Ali-Add
	.dbline 98
; 				    if (assign_source > 5)				 //Ali-Add
	ldi R24,5
	lds R2,_assign_source
	cp R24,R2
	brsh L58
X31:
	.dbline 99
; 				  	 UART0_transmit(assign_source-2); 	 //Ali-Add
	mov R16,R2
	subi R16,2
	xcall _UART0_transmit
	xjmp L31
L58:
	.dbline 101
; 				    else 								 //Ali-Add
; 				  	 UART0_transmit(assign_source);
	lds R16,_assign_source
	xcall _UART0_transmit
	.dbline 102
; 				   } 							   		 //Ali-Add
	xjmp L31
L56:
	.dbline 104
; 				  else
; 				   { 		 			 	  	 		 //Ali-Add
	.dbline 105
; 				    if (source > 5)				 		 //Ali-Add
	ldi R24,5
	lds R2,_source
	cp R24,R2
	brsh L60
X32:
	.dbline 106
; 				  	 UART0_transmit(source-2); 	 		 //Ali-Add
	mov R16,R2
	subi R16,2
	xcall _UART0_transmit
	xjmp L31
L60:
	.dbline 108
; 				    else 								 //Ali-Add
; 					 UART0_transmit(source);
	lds R16,_source
	xcall _UART0_transmit
	.dbline 109
; 				   } 							   		 //Ali-Add
	.dbline 110
; 				  }
	xjmp L31
L54:
	.dbline 111
; 			   else if (uart_tx_data0 == 7){
	lds R24,_uart_tx_data0
	cpi R24,7
	breq X199
	xjmp L62
X199:
X33:
	.dbline 111
	.dbline 112
; 			   	  if (source == ASSIGNS)
	lds R2,_source
	tst R2
	brne L64
X34:
	.dbline 113
; 				  	 UART0_transmit(assign_input);
	lds R16,_assign_input
	xcall _UART0_transmit
	xjmp L31
L64:
	.dbline 115
; 				  //else if ((mode == MODE2) && (source > AES110))
; 				  else if ((mode == MODE2) && (source > ANALOG))
	lds R24,_mode
	cpi R24,2
	brne L66
X35:
	ldi R24,3
	lds R2,_source
	cp R24,R2
	brsh L66
X36:
	.dbline 116
; 				  	 UART0_transmit(s_input_number);
	lds R16,_s_input_number
	xcall _UART0_transmit
	xjmp L31
L66:
	.dbline 118
; //Ali-Rem				  else if ((mode == MODE5) && ((source == SET1_SDI12) || (source == SET1_SDI34) || (source == SET2_SDI12) || (source == SET2_SDI34) || (source == SET3_SDI12) || (source == SET3_SDI34)))
; 				  else if ((mode == MODE5) && ((source == SET1_SDI12) || (source == SET1_SDI34) || (source == SET1_SDI56) || (source == SET1_SDI78) || (source == SET2_SDI12) || (source == SET2_SDI34) || (source == SET2_SDI56) || (source == SET2_SDI78) || (source == SET3_SDI12) || (source == SET3_SDI34) || (source == SET3_SDI56) || (source == SET3_SDI78))) //Ali-Add
	lds R24,_mode
	cpi R24,5
	brne L68
X37:
	lds R2,_source
	mov R24,R2
	cpi R24,13
	breq L80
X38:
	cpi R24,14
	breq L80
X39:
	cpi R24,15
	breq L80
X40:
	cpi R24,16
	breq L80
X41:
	cpi R24,20
	breq L80
X42:
	cpi R24,21
	breq L80
X43:
	cpi R24,22
	breq L80
X44:
	cpi R24,23
	breq L80
X45:
	cpi R24,27
	breq L80
X46:
	cpi R24,28
	breq L80
X47:
	cpi R24,29
	breq L80
X48:
	cpi R24,30
	brne L68
X49:
L80:
	.dbline 119
; 				  	 UART0_transmit(s_input_number);
	lds R16,_s_input_number
	xcall _UART0_transmit
	xjmp L31
L68:
	.dbline 121
; 				  else 
; 				  	 UART0_transmit(input_number);
	lds R16,_input_number
	xcall _UART0_transmit
	.dbline 122
; 				  }
	xjmp L31
L62:
	.dbline 123
; 			   else if (uart_tx_data0 == 8){
	lds R24,_uart_tx_data0
	cpi R24,8
	brne L81
X50:
	.dbline 123
	.dbline 124
; 			   	  UART0_transmit(DOLLAR);
	ldi R16,36
	xcall _UART0_transmit
	.dbline 125
; 				  }
	xjmp L31
L81:
	.dbline 126
; 			   else{
	.dbline 127
; 			   	  uart_tx_data0 = 0;
	clr R2
	sts _uart_tx_data0,R2
	.dbline 128
; 				  uart_byte0 = uart_byte0_next;
	lds R2,_uart_byte0_next
	sts _uart_byte0,R2
	.dbline 129
; 				  }
	.dbline 130
; 				}
	xjmp L31
L34:
	.dbline 131
; 			 else{
	.dbline 132
; 			    if (uart_tx_data0 == 0){
	lds R2,_uart_tx_data0
	tst R2
	brne L83
X51:
	.dbline 132
	.dbline 133
; 			   	  volume_ones1 = volume_ones;
	lds R2,_volume_ones
	sts _volume_ones1,R2
	.dbline 134
; 	   			  volume_tens1 = volume_tens;
	lds R2,_volume_tens
	sts _volume_tens1,R2
	.dbline 135
; 	   			  volume_hundreds1 = volume_hundreds;
	lds R2,_volume_hundreds
	sts _volume_hundreds1,R2
	.dbline 137
; 	   		  	  
; 				  ext_volume_ones1 = ext_volume_ones;
	lds R2,_ext_volume_ones
	sts _ext_volume_ones1,R2
	.dbline 138
; 	   			  ext_volume_tens1 = ext_volume_tens;
	lds R2,_ext_volume_tens
	sts _ext_volume_tens1,R2
	.dbline 139
; 	   			  ext_volume_hundreds1 = ext_volume_hundreds;
	lds R2,_ext_volume_hundreds
	sts _ext_volume_hundreds1,R2
	.dbline 140
; 	   		  	  UART0_transmit(POUND);
	ldi R16,35
	xcall _UART0_transmit
	.dbline 141
; 				  }
	xjmp L31
L83:
	.dbline 142
; 			   else if (uart_tx_data0 == 1){
	lds R24,_uart_tx_data0
	cpi R24,1
	brne L85
X52:
	.dbline 142
	.dbline 143
; 			   	  UART0_transmit(chF);
	ldi R16,70
	xcall _UART0_transmit
	.dbline 144
; 				  }
	xjmp L31
L85:
	.dbline 145
; 			   else if (uart_tx_data0 == 2){
	lds R24,_uart_tx_data0
	cpi R24,2
	brne L87
X53:
	.dbline 145
	.dbline 146
; 			   	  UART0_transmit(volume_hundreds1);
	lds R16,_volume_hundreds1
	xcall _UART0_transmit
	.dbline 147
; 				  }
	xjmp L31
L87:
	.dbline 148
; 			   else if (uart_tx_data0 == 3){
	lds R24,_uart_tx_data0
	cpi R24,3
	brne L89
X54:
	.dbline 148
	.dbline 149
; 			   	  UART0_transmit(volume_tens1);
	lds R16,_volume_tens1
	xcall _UART0_transmit
	.dbline 150
; 				  }
	xjmp L31
L89:
	.dbline 151
; 			   else if (uart_tx_data0 == 4){
	lds R24,_uart_tx_data0
	cpi R24,4
	brne L91
X55:
	.dbline 151
	.dbline 152
; 			   	  UART0_transmit(volume_ones1);
	lds R16,_volume_ones1
	xcall _UART0_transmit
	.dbline 153
; 				  }
	xjmp L31
L91:
	.dbline 154
; 			   else if (uart_tx_data0 == 5){
	lds R24,_uart_tx_data0
	cpi R24,5
	brne L93
X56:
	.dbline 154
	.dbline 155
; 			   	  UART0_transmit(ext_volume_hundreds1);
	lds R16,_ext_volume_hundreds1
	xcall _UART0_transmit
	.dbline 156
; 				  }
	xjmp L31
L93:
	.dbline 157
; 			   else if (uart_tx_data0 == 6){
	lds R24,_uart_tx_data0
	cpi R24,6
	brne L95
X57:
	.dbline 157
	.dbline 158
; 			   	  UART0_transmit(ext_volume_tens1);
	lds R16,_ext_volume_tens1
	xcall _UART0_transmit
	.dbline 159
; 				  }
	xjmp L31
L95:
	.dbline 160
; 			   else if (uart_tx_data0 == 7){
	lds R24,_uart_tx_data0
	cpi R24,7
	brne L97
X58:
	.dbline 160
	.dbline 161
; 			   	  UART0_transmit(ext_volume_ones1);
	lds R16,_ext_volume_ones1
	xcall _UART0_transmit
	.dbline 162
; 				  }
	xjmp L31
L97:
	.dbline 163
; 			   else if (uart_tx_data0 == 8){
	lds R24,_uart_tx_data0
	cpi R24,8
	brne L99
X59:
	.dbline 163
	.dbline 164
; 			   	  UART0_transmit(chE);
	ldi R16,69
	xcall _UART0_transmit
	.dbline 165
; 				  }
	xjmp L31
L99:
	.dbline 166
; 			   else if (uart_tx_data0 == 9){
	lds R24,_uart_tx_data0
	cpi R24,9
	brne L101
X60:
	.dbline 166
	.dbline 167
; 			   	  if (source == ASSIGNS)
	lds R2,_source
	tst R2
	brne L103
X61:
	.dbline 168
; 				   { 		 			 	  	 		 //Ali-Add
	.dbline 169
; 				    if (assign_source > 5)				 //Ali-Add
	ldi R24,5
	lds R2,_assign_source
	cp R24,R2
	brsh L105
X62:
	.dbline 170
; 				  	 UART0_transmit(assign_source-2); 	 //Ali-Add
	mov R16,R2
	subi R16,2
	xcall _UART0_transmit
	xjmp L31
L105:
	.dbline 172
; 				    else 								 //Ali-Add
; 				  	 UART0_transmit(assign_source);
	lds R16,_assign_source
	xcall _UART0_transmit
	.dbline 173
; 				   } 							   		 //Ali-Add
	xjmp L31
L103:
	.dbline 175
; 				  else
; 				   { 		 			 	  	 		 //Ali-Add
	.dbline 176
; 				    if (source > 5)				 		 //Ali-Add
	ldi R24,5
	lds R2,_source
	cp R24,R2
	brsh L107
X63:
	.dbline 177
; 				  	 UART0_transmit(source-2); 	 		 //Ali-Add
	mov R16,R2
	subi R16,2
	xcall _UART0_transmit
	xjmp L31
L107:
	.dbline 179
; 				    else 								 //Ali-Add
; 					 UART0_transmit(source);
	lds R16,_source
	xcall _UART0_transmit
	.dbline 180
; 				   } 							   		 //Ali-Add
	.dbline 181
; 				  }
	xjmp L31
L101:
	.dbline 182
; 			   else if (uart_tx_data0 == 10){
	lds R24,_uart_tx_data0
	cpi R24,10
	brne L109
X64:
	.dbline 182
	.dbline 183
; 			   	  if (source == ASSIGNS)
	lds R2,_source
	tst R2
	brne L111
X65:
	.dbline 184
; 				  	 UART0_transmit(assign_input);
	lds R16,_assign_input
	xcall _UART0_transmit
	xjmp L31
L111:
	.dbline 186
; 				  else 
; 				  	 UART0_transmit(input_number);
	lds R16,_input_number
	xcall _UART0_transmit
	.dbline 187
; 				  }
	xjmp L31
L109:
	.dbline 188
; 			   else if (uart_tx_data0 == 11){
	lds R24,_uart_tx_data0
	cpi R24,11
	brne L113
X66:
	.dbline 188
	.dbline 189
; 			   	  UART0_transmit(DOLLAR);
	ldi R16,36
	xcall _UART0_transmit
	.dbline 190
; 				  }
	xjmp L31
L113:
	.dbline 191
; 			   else{
	.dbline 192
; 			   	  uart_tx_data0 = 0;
	clr R2
	sts _uart_tx_data0,R2
	.dbline 193
; 				  uart_byte0 = uart_byte0_next;
	lds R2,_uart_byte0_next
	sts _uart_byte0,R2
	.dbline 194
; 				  }
	.dbline 195
; 				}   
	.dbline 196
; 			   break;
	xjmp L31
L115:
	.dbline 264
; /*		   case 2:	 		   // G command transmission
; 		  	   if (uart_tx_data0 == 0){
; 			   	  UART0_transmit(POUND);
; 				  }
; 			   else if (uart_tx_data0 == 1){
; 			   	  UART0_transmit(chG);
; 				  }
; 			   else if (uart_tx_data0 == 2){
; 			   	  UART0_transmit(preset);
; 				  }
; 			   else if (uart_tx_data0 == 3){
; 			   	  UART0_transmit(preset_selector);
; 				  }
; 			   else if (uart_tx_data0 == 4){
; 			   	  UART0_transmit(DOLLAR);
; 				  }
; 			   else{
; 			   	  uart_tx_data0 = 0;
; 				  uart_byte0 = uart_byte0_next;
; 				  }
; 			   break;*/
; /*		   case FAVOURITE_COM:	 		   
; 		  	   if (uart_tx_data0 == 0){
; 			   	  UART0_transmit(POUND);
; 				  }
; 			   else if (uart_tx_data0 == 1){
; 			   	  UART0_transmit(chK);
; 				  }
; 			   else if (uart_tx_data0 == 2){
; 			   	  UART0_transmit(DialNormEnabled);
; 				  }
; 			   else if (uart_tx_data0 == 3){
; 			   	  UART0_transmit(MixLevelEnabled);
; 				  }
; 			   else if (uart_tx_data0 == 4){
; 			   	  UART0_transmit(DataRateEnabled);
; 				  }
; 			   else if (uart_tx_data0 == 5){
; 			   	  UART0_transmit(FrameRateEnabled);
; 				  }
; 			   else if (uart_tx_data0 == 6){
; 			   	  UART0_transmit(DOLLAR);
; 				  }
; 			   else{
; 			   	  uart_tx_data0 = 0;
; 				  uart_byte0 = uart_byte0_next;
; 				  }
; 			   break;*/
; 		  /* case 8:	 		   // G command transmission
; 		  	   if (uart_tx_data0 == 0){
; 			   	  UART0_transmit(POUND);
; 				  }
; 			   else if (uart_tx_data0 == 1){
; 			   	  UART0_transmit(chI);
; 				  }
; 			   else if (uart_tx_data0 == 2){
; 			   	  UART0_transmit(reference + 0x30);
; 				  }
; 			   else if (uart_tx_data0 == 3){
; 			   	  UART0_transmit(DOLLAR);
; 				  }
; 			   else{
; 			   	  uart_tx_data0 = 0;
; 				  uart_byte0 = uart_byte0_next;
; 				  }
; 			   break;*/
; 		   case SETUP_COM:	 		   // setup command transmission
; 		  	   if (uart_tx_data0 == 0){
	lds R2,_uart_tx_data0
	tst R2
	brne L116
X67:
	.dbline 264
	.dbline 265
; 			   	  UART0_transmit(POUND);
	ldi R16,35
	xcall _UART0_transmit
	.dbline 266
; 				  }
	xjmp L31
L116:
	.dbline 267
; 			   else if (uart_tx_data0 == 1){
	lds R24,_uart_tx_data0
	cpi R24,1
	brne L118
X68:
	.dbline 267
	.dbline 268
; 			   	  UART0_transmit(chL);
	ldi R16,76
	xcall _UART0_transmit
	.dbline 269
; 				  }
	xjmp L31
L118:
	.dbline 270
; 			   else if (uart_tx_data0 == 2){
	lds R24,_uart_tx_data0
	cpi R24,2
	brne L120
X69:
	.dbline 270
	.dbline 271
; 			   	  UART0_transmit(dim_hundreds);
	lds R16,_dim_hundreds
	xcall _UART0_transmit
	.dbline 272
; 				  }
	xjmp L31
L120:
	.dbline 273
; 			   else if (uart_tx_data0 == 3){
	lds R24,_uart_tx_data0
	cpi R24,3
	brne L122
X70:
	.dbline 273
	.dbline 274
; 			   	  UART0_transmit(dim_tens);
	lds R16,_dim_tens
	xcall _UART0_transmit
	.dbline 275
; 				  }
	xjmp L31
L122:
	.dbline 276
; 			   else if (uart_tx_data0 == 4){
	lds R24,_uart_tx_data0
	cpi R24,4
	brne L124
X71:
	.dbline 276
	.dbline 277
; 			   	  UART0_transmit(dim_ones);
	lds R16,_dim_ones
	xcall _UART0_transmit
	.dbline 278
; 				  }
	xjmp L31
L124:
	.dbline 279
; 			   else if (uart_tx_data0 == 5){
	lds R24,_uart_tx_data0
	cpi R24,5
	brne L126
X72:
	.dbline 279
	.dbline 280
; 			   	  UART0_transmit(chM);
	ldi R16,77
	xcall _UART0_transmit
	.dbline 281
; 				  }
	xjmp L31
L126:
	.dbline 282
; 			   else if (uart_tx_data0 == 6){
	lds R24,_uart_tx_data0
	cpi R24,6
	brne L128
X73:
	.dbline 282
	.dbline 283
; 			   	  UART0_transmit(setup_screen_mode);
	lds R16,_setup_screen_mode
	xcall _UART0_transmit
	.dbline 284
; 				  }
	xjmp L31
L128:
	.dbline 285
; 			   else if (uart_tx_data0 == 7){
	lds R24,_uart_tx_data0
	cpi R24,7
	brne L130
X74:
	.dbline 285
	.dbline 286
; 			   	  UART0_transmit(chO);
	ldi R16,79
	xcall _UART0_transmit
	.dbline 287
; 				  }
	xjmp L31
L130:
	.dbline 288
; 			   else if (uart_tx_data0 == 8){
	lds R24,_uart_tx_data0
	cpi R24,8
	brne L132
X75:
	.dbline 288
	.dbline 289
; 			   	  UART0_transmit(output);
	lds R16,_output
	xcall _UART0_transmit
	.dbline 290
; 				  }
	xjmp L31
L132:
	.dbline 291
; 			   else if (uart_tx_data0 == 9){
	lds R24,_uart_tx_data0
	cpi R24,9
	brne L134
X76:
	.dbline 291
	.dbline 292
; 			   	  UART0_transmit(chI);
	ldi R16,73
	xcall _UART0_transmit
	.dbline 293
; 				  }
	xjmp L31
L134:
	.dbline 294
; 			   else if (uart_tx_data0 == 10){
	lds R24,_uart_tx_data0
	cpi R24,10
	brne L136
X77:
	.dbline 294
	.dbline 295
; 			   	  UART0_transmit(reference + 0x30);
	lds R16,_reference
	subi R16,208    ; addi 48
	xcall _UART0_transmit
	.dbline 296
; 				  }
	xjmp L31
L136:
	.dbline 297
; 			   else if (uart_tx_data0 == 11){
	lds R24,_uart_tx_data0
	cpi R24,11
	brne L138
X78:
	.dbline 297
	.dbline 298
; 			   	  UART0_transmit(chS);
	ldi R16,83
	xcall _UART0_transmit
	.dbline 299
; 				  }
	xjmp L31
L138:
	.dbline 300
; 			   else if (uart_tx_data0 == 12){
	lds R24,_uart_tx_data0
	cpi R24,12
	brne L140
X79:
	.dbline 300
	.dbline 301
; 			   	  UART0_transmit(speaker);
	lds R16,_speaker
	xcall _UART0_transmit
	.dbline 302
; 				  }
	xjmp L31
L140:
	.dbline 303
; 			   else if (uart_tx_data0 == 13){
	lds R24,_uart_tx_data0
	cpi R24,13
	brne L142
X80:
	.dbline 303
	.dbline 304
; 			   	  UART0_transmit(chN);
	ldi R16,78
	xcall _UART0_transmit
	.dbline 305
; 				  }
	xjmp L31
L142:
	.dbline 306
; 			   else if (uart_tx_data0 == 14){
	lds R24,_uart_tx_data0
	cpi R24,14
	brne L144
X81:
	.dbline 306
	.dbline 307
; 			   	  UART0_transmit(monitor_output);
	lds R16,_monitor_output
	xcall _UART0_transmit
	.dbline 308
; 				  }
	xjmp L31
L144:
	.dbline 309
; 			   else if (uart_tx_data0 == 15){
	lds R24,_uart_tx_data0
	cpi R24,15
	brne L146
X82:
	.dbline 309
	.dbline 310
; 			   	  UART0_transmit(chY);
	ldi R16,89
	xcall _UART0_transmit
	.dbline 311
; 				  }
	xjmp L31
L146:
	.dbline 312
; 			   else if (uart_tx_data0 == 16){
	lds R24,_uart_tx_data0
	cpi R24,16
	brne L148
X83:
	.dbline 312
	.dbline 313
; 			   	  UART0_transmit(cal_tens);
	lds R16,_cal_tens
	xcall _UART0_transmit
	.dbline 314
; 				  }
	xjmp L31
L148:
	.dbline 315
; 			   else if (uart_tx_data0 == 17){
	lds R24,_uart_tx_data0
	cpi R24,17
	brne L150
X84:
	.dbline 315
	.dbline 316
; 			   	  UART0_transmit(cal_ones);
	lds R16,_cal_ones
	xcall _UART0_transmit
	.dbline 317
; 				  }
	xjmp L31
L150:
	.dbline 318
; 			   else if (uart_tx_data0 == 18){
	lds R24,_uart_tx_data0
	cpi R24,18
	brne L152
X85:
	.dbline 318
	.dbline 319
; 			   	  UART0_transmit(chQ);
	ldi R16,81
	xcall _UART0_transmit
	.dbline 320
; 				  }
	xjmp L31
L152:
	.dbline 321
; 			   else if (uart_tx_data0 == 19){
	lds R24,_uart_tx_data0
	cpi R24,19
	brne L154
X86:
	.dbline 321
	.dbline 322
; 			   	  UART0_transmit(dialnorm_settings);
	lds R16,_dialnorm_settings
	xcall _UART0_transmit
	.dbline 323
; 				  }
	xjmp L31
L154:
	.dbline 324
; 			   else if (uart_tx_data0 == 20){
	lds R24,_uart_tx_data0
	cpi R24,20
	brne L156
X87:
	.dbline 324
	.dbline 325
; 			      UART0_transmit(chZ);
	ldi R16,90
	xcall _UART0_transmit
	.dbline 326
; 				  }
	xjmp L31
L156:
	.dbline 327
; 			   else if (uart_tx_data0 == 21){
	lds R24,_uart_tx_data0
	cpi R24,21
	brne L158
X88:
	.dbline 327
	.dbline 328
; 			      UART0_transmit(output4_settings);
	lds R16,_output4_settings
	xcall _UART0_transmit
	.dbline 329
; 				  }
	xjmp L31
L158:
	.dbline 330
; 			   else if (uart_tx_data0 == 22){
	lds R24,_uart_tx_data0
	cpi R24,22
	brne L160
X89:
	.dbline 330
	.dbline 331
; 			   	  UART0_transmit(DOLLAR);
	ldi R16,36
	xcall _UART0_transmit
	.dbline 332
; 				  }
	xjmp L31
L160:
	.dbline 333
; 			   else{
	.dbline 334
; 			   	  uart_tx_data0 = 0;
	clr R2
	sts _uart_tx_data0,R2
	.dbline 335
; 				  uart_byte0 = uart_byte0_next;
	lds R2,_uart_byte0_next
	sts _uart_byte0,R2
	.dbline 336
; 				  }
	.dbline 337
; 			   break;
	xjmp L31
L162:
	.dbline 339
; 		   case LEFT_MIX_COM:   // J command transmissions
; 		  	   if (uart_tx_data0 == 0){
	lds R2,_uart_tx_data0
	tst R2
	brne L163
X90:
	.dbline 339
	.dbline 340
; 			   	  UART0_transmit(POUND);
	ldi R16,35
	xcall _UART0_transmit
	.dbline 341
; 				  }
	xjmp L31
L163:
	.dbline 342
; 			   else if (uart_tx_data0 == 1){
	lds R24,_uart_tx_data0
	cpi R24,1
	brne L165
X91:
	.dbline 342
	.dbline 343
; 			   	  UART0_transmit(chJ);
	ldi R16,74
	xcall _UART0_transmit
	.dbline 344
; 				  }
	xjmp L31
L165:
	.dbline 345
; 			   else if (uart_tx_data0 == 2){
	lds R24,_uart_tx_data0
	cpi R24,2
	brne L167
X92:
	.dbline 345
	.dbline 346
; 			   	  UART0_transmit(preset_index);
	lds R16,_preset_index
	xcall _UART0_transmit
	.dbline 347
; 				  }
	xjmp L31
L167:
	.dbline 348
; 			   else if (uart_tx_data0 == 3){
	lds R24,_uart_tx_data0
	cpi R24,3
	brne L169
X93:
	.dbline 348
	.dbline 349
; 			   	  UART0_transmit(command1);	  // channel L information
	lds R16,_command1
	xcall _UART0_transmit
	.dbline 350
; 				  }
	xjmp L31
L169:
	.dbline 351
; 			   else if (uart_tx_data0 == 4){
	lds R24,_uart_tx_data0
	cpi R24,4
	brne L171
X94:
	.dbline 351
	.dbline 352
; 			   	  UART0_transmit(commandL1);   // channel 1 gain information
	lds R16,_commandL1
	xcall _UART0_transmit
	.dbline 353
; 				  }
	xjmp L31
L171:
	.dbline 354
; 			   else if (uart_tx_data0 == 5){
	lds R24,_uart_tx_data0
	cpi R24,5
	brne L173
X95:
	.dbline 354
	.dbline 355
; 			   	  UART0_transmit(commandL2);	  // channel 2 gain information
	lds R16,_commandL2
	xcall _UART0_transmit
	.dbline 356
; 				  }
	xjmp L31
L173:
	.dbline 357
; 			   else if (uart_tx_data0 == 6){
	lds R24,_uart_tx_data0
	cpi R24,6
	brne L175
X96:
	.dbline 357
	.dbline 358
; 			   	  UART0_transmit(commandL3);	  // channel 3 gain information
	lds R16,_commandL3
	xcall _UART0_transmit
	.dbline 359
; 				  }
	xjmp L31
L175:
	.dbline 360
; 			   else if (uart_tx_data0 == 7){
	lds R24,_uart_tx_data0
	cpi R24,7
	brne L177
X97:
	.dbline 360
	.dbline 361
; 			   	  UART0_transmit(commandL4);	  // channel 4 gain information
	lds R16,_commandL4
	xcall _UART0_transmit
	.dbline 362
; 				  }
	xjmp L31
L177:
	.dbline 363
; 			   else if (uart_tx_data0 == 8){
	lds R24,_uart_tx_data0
	cpi R24,8
	brne L179
X98:
	.dbline 363
	.dbline 364
; 			   	  UART0_transmit(commandL5);	  // channel 5 gain information
	lds R16,_commandL5
	xcall _UART0_transmit
	.dbline 365
; 				  }
	xjmp L31
L179:
	.dbline 366
; 			   else if (uart_tx_data0 == 9){
	lds R24,_uart_tx_data0
	cpi R24,9
	brne L181
X99:
	.dbline 366
	.dbline 367
; 			   	  UART0_transmit(commandL6);	  // channel 6 gain information
	lds R16,_commandL6
	xcall _UART0_transmit
	.dbline 368
; 				  }
	xjmp L31
L181:
	.dbline 369
; 			   else if (uart_tx_data0 == 10){
	lds R24,_uart_tx_data0
	cpi R24,10
	brne L183
X100:
	.dbline 369
	.dbline 370
; 			   	  UART0_transmit(commandL7);      // channel 7 gain information
	lds R16,_commandL7
	xcall _UART0_transmit
	.dbline 371
; 				  }
	xjmp L31
L183:
	.dbline 372
; 			   else if (uart_tx_data0 == 11){
	lds R24,_uart_tx_data0
	cpi R24,11
	brne L185
X101:
	.dbline 372
	.dbline 373
; 			   	  UART0_transmit(commandL8);      // channel 8 gain information
	lds R16,_commandL8
	xcall _UART0_transmit
	.dbline 374
; 				  }
	xjmp L31
L185:
	.dbline 375
; 			   else if (uart_tx_data0 == 12){
	lds R24,_uart_tx_data0
	cpi R24,12
	brne L187
X102:
	.dbline 375
	.dbline 376
; 			   	  UART0_transmit(DOLLAR);
	ldi R16,36
	xcall _UART0_transmit
	.dbline 377
; 				  }
	xjmp L31
L187:
	.dbline 378
; 			   else{
	.dbline 379
; 			   	  uart_tx_data0 = 0;
	clr R2
	sts _uart_tx_data0,R2
	.dbline 380
; 				  uart_byte0 = uart_byte0_next;
	lds R2,_uart_byte0_next
	sts _uart_byte0,R2
	.dbline 381
; 				  }
	.dbline 382
; 			   break;	
	xjmp L31
L189:
	.dbline 385
; 		   
; 		   case RIGHT_MIX_COM:   // H command transmissions
; 		  	   if (uart_tx_data0 == 0){
	lds R2,_uart_tx_data0
	tst R2
	brne L190
X103:
	.dbline 385
	.dbline 386
; 			   	  UART0_transmit(POUND);
	ldi R16,35
	xcall _UART0_transmit
	.dbline 387
; 				  }
	xjmp L31
L190:
	.dbline 388
; 			   else if (uart_tx_data0 == 1){
	lds R24,_uart_tx_data0
	cpi R24,1
	brne L192
X104:
	.dbline 388
	.dbline 389
; 			   	  UART0_transmit(chH);
	ldi R16,72
	xcall _UART0_transmit
	.dbline 390
; 				  }
	xjmp L31
L192:
	.dbline 391
; 			   else if (uart_tx_data0 == 2){
	lds R24,_uart_tx_data0
	cpi R24,2
	brne L194
X105:
	.dbline 391
	.dbline 392
; 			   	  UART0_transmit(preset_index);
	lds R16,_preset_index
	xcall _UART0_transmit
	.dbline 393
; 				  }
	xjmp L31
L194:
	.dbline 394
; 			   else if (uart_tx_data0 == 3){
	lds R24,_uart_tx_data0
	cpi R24,3
	brne L196
X106:
	.dbline 394
	.dbline 395
; 			   	  UART0_transmit(command2);	  // channel R information
	lds R16,_command2
	xcall _UART0_transmit
	.dbline 396
; 				  }
	xjmp L31
L196:
	.dbline 397
; 			   else if (uart_tx_data0 == 4){
	lds R24,_uart_tx_data0
	cpi R24,4
	brne L198
X107:
	.dbline 397
	.dbline 398
; 			   	  UART0_transmit(commandR1);   // channel 1 gain information
	lds R16,_commandR1
	xcall _UART0_transmit
	.dbline 399
; 				  }
	xjmp L31
L198:
	.dbline 400
; 			   else if (uart_tx_data0 == 5){
	lds R24,_uart_tx_data0
	cpi R24,5
	brne L200
X108:
	.dbline 400
	.dbline 401
; 			   	  UART0_transmit(commandR2);	  // channel 2 gain information
	lds R16,_commandR2
	xcall _UART0_transmit
	.dbline 402
; 				  }
	xjmp L31
L200:
	.dbline 403
; 			   else if (uart_tx_data0 == 6){
	lds R24,_uart_tx_data0
	cpi R24,6
	brne L202
X109:
	.dbline 403
	.dbline 404
; 			   	  UART0_transmit(commandR3);	  // channel 3 gain information
	lds R16,_commandR3
	xcall _UART0_transmit
	.dbline 405
; 				  }
	xjmp L31
L202:
	.dbline 406
; 			   else if (uart_tx_data0 == 7){
	lds R24,_uart_tx_data0
	cpi R24,7
	brne L204
X110:
	.dbline 406
	.dbline 407
; 			   	  UART0_transmit(commandR4);	  // channel 4 gain information
	lds R16,_commandR4
	xcall _UART0_transmit
	.dbline 408
; 				  }
	xjmp L31
L204:
	.dbline 409
; 			   else if (uart_tx_data0 == 8){
	lds R24,_uart_tx_data0
	cpi R24,8
	brne L206
X111:
	.dbline 409
	.dbline 410
; 			   	  UART0_transmit(commandR5);	  // channel 5 gain information
	lds R16,_commandR5
	xcall _UART0_transmit
	.dbline 411
; 				  }
	xjmp L31
L206:
	.dbline 412
; 			   else if (uart_tx_data0 == 9){
	lds R24,_uart_tx_data0
	cpi R24,9
	brne L208
X112:
	.dbline 412
	.dbline 413
; 			   	  UART0_transmit(commandR6);	  // channel 6 gain information
	lds R16,_commandR6
	xcall _UART0_transmit
	.dbline 414
; 				  }
	xjmp L31
L208:
	.dbline 415
; 			   else if (uart_tx_data0 == 10){
	lds R24,_uart_tx_data0
	cpi R24,10
	brne L210
X113:
	.dbline 415
	.dbline 416
; 			   	  UART0_transmit(commandR7);  // channel 7 gain information
	lds R16,_commandR7
	xcall _UART0_transmit
	.dbline 417
; 				  }
	xjmp L31
L210:
	.dbline 418
; 			   else if (uart_tx_data0 == 11){
	lds R24,_uart_tx_data0
	cpi R24,11
	brne L212
X114:
	.dbline 418
	.dbline 419
; 			   	  UART0_transmit(commandR8);  // channel 8 gain information
	lds R16,_commandR8
	xcall _UART0_transmit
	.dbline 420
; 				  }
	xjmp L31
L212:
	.dbline 421
; 			   else if (uart_tx_data0 == 12){
	lds R24,_uart_tx_data0
	cpi R24,12
	brne L214
X115:
	.dbline 421
	.dbline 422
; 			   	  UART0_transmit(DOLLAR);
	ldi R16,36
	xcall _UART0_transmit
	.dbline 423
; 				  }
	xjmp L31
L214:
	.dbline 424
; 			   else{
	.dbline 425
; 			   	  uart_tx_data0 = 0;
	clr R2
	sts _uart_tx_data0,R2
	.dbline 426
; 				  uart_byte0 = uart_byte0_next;
	lds R2,_uart_byte0_next
	sts _uart_byte0,R2
	.dbline 427
; 				  }
	.dbline 428
; 			   break;	   
	xjmp L31
L30:
	.dbline 430
; 		   default:			 // GENERAL COM
; 		   	  if (mode != MODE4){ 
	lds R24,_mode
	cpi R24,4
	brne X200
	xjmp L216
X200:
X116:
	.dbline 430
	.dbline 432
; 			   // A, B, E and then F command transmissions
; 		  	   if (uart_tx_data0 == 0){
	lds R2,_uart_tx_data0
	tst R2
	brne L218
X117:
	.dbline 432
	.dbline 433
; 			   	  volume_ones1 = volume_ones;
	lds R2,_volume_ones
	sts _volume_ones1,R2
	.dbline 434
; 	   			  volume_tens1 = volume_tens;
	lds R2,_volume_tens
	sts _volume_tens1,R2
	.dbline 435
; 	   			  volume_hundreds1 = volume_hundreds;
	lds R2,_volume_hundreds
	sts _volume_hundreds1,R2
	.dbline 436
; 	   		  	  UART0_transmit(POUND);
	ldi R16,35
	xcall _UART0_transmit
	.dbline 437
; 				  }
	xjmp L217
L218:
	.dbline 438
; 			   else if (uart_tx_data0 == 1){
	lds R24,_uart_tx_data0
	cpi R24,1
	brne L220
X118:
	.dbline 438
	.dbline 439
; 			   	  UART0_transmit(chA);
	ldi R16,65
	xcall _UART0_transmit
	.dbline 440
; 				  }
	xjmp L217
L220:
	.dbline 441
; 			   else if (uart_tx_data0 == 2){
	lds R24,_uart_tx_data0
	cpi R24,2
	brne L222
X119:
	.dbline 441
	.dbline 442
; 			   	  UART0_transmit(chB);
	ldi R16,66
	xcall _UART0_transmit
	.dbline 443
; 				  }
	xjmp L217
L222:
	.dbline 444
; 			   else if (uart_tx_data0 == 3){
	lds R24,_uart_tx_data0
	cpi R24,3
	brne L224
X120:
	.dbline 444
	.dbline 445
; 			   	  UART0_transmit(chC);
	ldi R16,67
	xcall _UART0_transmit
	.dbline 446
; 				  }
	xjmp L217
L224:
	.dbline 447
; 			   else if (uart_tx_data0 == 4){
	lds R24,_uart_tx_data0
	cpi R24,4
	brne L226
X121:
	.dbline 447
	.dbline 448
; 			   	  UART0_transmit(command3);	  // program number
	lds R16,_command3
	xcall _UART0_transmit
	.dbline 449
; 				  }
	xjmp L217
L226:
	.dbline 450
; 			   else if (uart_tx_data0 == 5){
	lds R24,_uart_tx_data0
	cpi R24,5
	brne L228
X122:
	.dbline 450
	.dbline 451
; 			   	  UART0_transmit(chE);
	ldi R16,69
	xcall _UART0_transmit
	.dbline 452
; 				  }
	xjmp L217
L228:
	.dbline 453
; 			   else if (uart_tx_data0 == 6){
	lds R24,_uart_tx_data0
	cpi R24,6
	brne L230
X123:
	.dbline 453
	.dbline 454
; 			   	  if (source == ASSIGNS)
	lds R2,_source
	tst R2
	brne L232
X124:
	.dbline 455
; 				   { 		 			 	  	 		 //Ali-Add
	.dbline 456
; 				    if (assign_source > 5)				 //Ali-Add
	ldi R24,5
	lds R2,_assign_source
	cp R24,R2
	brsh L234
X125:
	.dbline 457
; 				  	 UART0_transmit(assign_source-2); 	 //Ali-Add
	mov R16,R2
	subi R16,2
	xcall _UART0_transmit
	xjmp L217
L234:
	.dbline 459
; 				    else 								 //Ali-Add
; 				  	 UART0_transmit(assign_source);
	lds R16,_assign_source
	xcall _UART0_transmit
	.dbline 460
; 				   } 							   		 //Ali-Add
	xjmp L217
L232:
	.dbline 462
; 				  else
; 				   { 		 			 	  	 		 //Ali-Add
	.dbline 463
; 				    if (source > 5)				 		 //Ali-Add
	ldi R24,5
	lds R2,_source
	cp R24,R2
	brsh L236
X126:
	.dbline 464
; 				  	 UART0_transmit(source-2); 	 		 //Ali-Add
	mov R16,R2
	subi R16,2
	xcall _UART0_transmit
	xjmp L217
L236:
	.dbline 466
; 				    else 								 //Ali-Add
; 					 UART0_transmit(source);
	lds R16,_source
	xcall _UART0_transmit
	.dbline 467
; 				   } 							   		 //Ali-Add
	.dbline 468
; 				  }
	xjmp L217
L230:
	.dbline 469
; 			   else if (uart_tx_data0 == 7){
	lds R24,_uart_tx_data0
	cpi R24,7
	breq X201
	xjmp L238
X201:
X127:
	.dbline 469
	.dbline 470
; 			   	  if (source == ASSIGNS)
	lds R2,_source
	tst R2
	brne L240
X128:
	.dbline 471
; 				  	 UART0_transmit(assign_input);
	lds R16,_assign_input
	xcall _UART0_transmit
	xjmp L217
L240:
	.dbline 473
; 				  //else if ((mode == MODE2) && (source > AES110))
; 				  else if ((mode == MODE2) && (source > ANALOG))
	lds R24,_mode
	cpi R24,2
	brne L242
X129:
	ldi R24,3
	lds R2,_source
	cp R24,R2
	brsh L242
X130:
	.dbline 474
; 				  	 UART0_transmit(s_input_number);
	lds R16,_s_input_number
	xcall _UART0_transmit
	xjmp L217
L242:
	.dbline 476
; //Ali-Rem				  else if ((mode == MODE5) && ((source == SET1_SDI12) || (source == SET1_SDI34) || (source == SET2_SDI12) || (source == SET2_SDI34) || (source == SET3_SDI12) || (source == SET3_SDI34)))
; 				  else if ((mode == MODE5) && ((source == SET1_SDI12) || (source == SET1_SDI34) || (source == SET1_SDI56) || (source == SET1_SDI78) || (source == SET2_SDI12) || (source == SET2_SDI34) || (source == SET2_SDI56) || (source == SET2_SDI78) || (source == SET3_SDI12) || (source == SET3_SDI34) || (source == SET3_SDI56) || (source == SET3_SDI78))) //Ali-Add
	lds R24,_mode
	cpi R24,5
	brne L244
X131:
	lds R2,_source
	mov R24,R2
	cpi R24,13
	breq L256
X132:
	cpi R24,14
	breq L256
X133:
	cpi R24,15
	breq L256
X134:
	cpi R24,16
	breq L256
X135:
	cpi R24,20
	breq L256
X136:
	cpi R24,21
	breq L256
X137:
	cpi R24,22
	breq L256
X138:
	cpi R24,23
	breq L256
X139:
	cpi R24,27
	breq L256
X140:
	cpi R24,28
	breq L256
X141:
	cpi R24,29
	breq L256
X142:
	cpi R24,30
	brne L244
X143:
L256:
	.dbline 477
; 				  	 UART0_transmit(s_input_number);
	lds R16,_s_input_number
	xcall _UART0_transmit
	xjmp L217
L244:
	.dbline 479
; 				  else 
; 				  	 UART0_transmit(input_number);
	lds R16,_input_number
	xcall _UART0_transmit
	.dbline 480
; 				  }
	xjmp L217
L238:
	.dbline 481
; 			   else if (uart_tx_data0 == 8){
	lds R24,_uart_tx_data0
	cpi R24,8
	brne L257
X144:
	.dbline 481
	.dbline 482
; 			   	  UART0_transmit(chF);
	ldi R16,70
	xcall _UART0_transmit
	.dbline 483
; 				  }
	xjmp L217
L257:
	.dbline 484
; 			   else if (uart_tx_data0 == 9){
	lds R24,_uart_tx_data0
	cpi R24,9
	brne L259
X145:
	.dbline 484
	.dbline 485
; 			   	  if (mute == YES)
	lds R24,_mute
	cpi R24,1
	brne L261
X146:
	.dbline 486
; 				  	 UART0_transmit(chF);
	ldi R16,70
	xcall _UART0_transmit
	xjmp L217
L261:
	.dbline 488
; 				  else
; 				  	  UART0_transmit(volume_hundreds1);
	lds R16,_volume_hundreds1
	xcall _UART0_transmit
	.dbline 489
; 				  }
	xjmp L217
L259:
	.dbline 490
; 			   else if (uart_tx_data0 == 10){
	lds R24,_uart_tx_data0
	cpi R24,10
	brne L263
X147:
	.dbline 490
	.dbline 491
; 			   	  if (mute == YES)
	lds R24,_mute
	cpi R24,1
	brne L265
X148:
	.dbline 492
; 				  	 UART0_transmit(chF);
	ldi R16,70
	xcall _UART0_transmit
	xjmp L217
L265:
	.dbline 494
; 				  else
; 				  	  UART0_transmit(volume_tens1);
	lds R16,_volume_tens1
	xcall _UART0_transmit
	.dbline 495
; 				  }
	xjmp L217
L263:
	.dbline 496
; 			   else if (uart_tx_data0 == 11){
	lds R24,_uart_tx_data0
	cpi R24,11
	brne L267
X149:
	.dbline 496
	.dbline 497
; 			   	  if (mute == YES)
	lds R24,_mute
	cpi R24,1
	brne L269
X150:
	.dbline 498
; 				  	 UART0_transmit(chF);
	ldi R16,70
	xcall _UART0_transmit
	xjmp L217
L269:
	.dbline 500
; 				  else
; 				  	  UART0_transmit(volume_ones1);
	lds R16,_volume_ones1
	xcall _UART0_transmit
	.dbline 501
; 				  }
	xjmp L217
L267:
	.dbline 502
; 			   else if (uart_tx_data0 == 12){
	lds R24,_uart_tx_data0
	cpi R24,12
	brne L271
X151:
	.dbline 502
	.dbline 503
; 			   	  UART0_transmit(chG);
	ldi R16,71
	xcall _UART0_transmit
	.dbline 504
; 				  }
	xjmp L217
L271:
	.dbline 505
; 			   else if (uart_tx_data0 == 13){
	lds R24,_uart_tx_data0
	cpi R24,13
	brne L273
X152:
	.dbline 505
	.dbline 506
; 			   	  UART0_transmit(preset);
	lds R16,_preset
	xcall _UART0_transmit
	.dbline 507
; 				  }
	xjmp L217
L273:
	.dbline 509
; 				  
; 			   else if (uart_tx_data0 == 14){
	lds R24,_uart_tx_data0
	cpi R24,14
	brne L275
X153:
	.dbline 509
	.dbline 510
; 			   	  UART0_transmit(preset_selector);
	lds R16,_preset_selector
	xcall _UART0_transmit
	.dbline 511
; 				  }
	xjmp L217
L275:
	.dbline 512
; 			   else if (uart_tx_data0 == 15){
	lds R24,_uart_tx_data0
	cpi R24,15
	brne L277
X154:
	.dbline 512
	.dbline 513
; 			   	  UART0_transmit(chP);
	ldi R16,80
	xcall _UART0_transmit
	.dbline 514
; 				  }
	xjmp L217
L277:
	.dbline 515
; 			   else if (uart_tx_data0 == 16){
	lds R24,_uart_tx_data0
	cpi R24,16
	brne L279
X155:
	.dbline 515
	.dbline 516
; 			   	  if ((mode == MODE5) && (mode5_setup == SET3))
	lds R24,_mode
	cpi R24,5
	brne L281
X156:
	lds R24,_mode5_setup
	cpi R24,3
	brne L281
X157:
	.dbline 517
; 				  	 UART0_transmit(NO);  	 // prologic disable is NO
	clr R16
	xcall _UART0_transmit
L281:
	.dbline 518
;   				  if (format == PCM)
	lds R24,_format
	cpi R24,1
	brne L283
X158:
	.dbline 519
; 				  	 UART0_transmit(prologic);
	lds R16,_prologic
	xcall _UART0_transmit
	xjmp L217
L283:
	.dbline 521
; 				  else
; 				  	 UART0_transmit(YES);	  // prologic is only used in PCM audio inputs
	ldi R16,1
	xcall _UART0_transmit
	.dbline 522
; 				  }
	xjmp L217
L279:
	.dbline 523
; 			   else if (uart_tx_data0 == 17){
	lds R24,_uart_tx_data0
	cpi R24,17
	brne L285
X159:
	.dbline 523
	.dbline 524
; 			   	  UART0_transmit(chV);
	ldi R16,86
	xcall _UART0_transmit
	.dbline 525
; 				  }
	xjmp L217
L285:
	.dbline 526
; 			   else if (uart_tx_data0 == 18){
	lds R24,_uart_tx_data0
	cpi R24,18
	brne L287
X160:
	.dbline 526
	.dbline 527
; 			   	  UART0_transmit(voiceover);	
	lds R16,_voiceover
	xcall _UART0_transmit
	.dbline 528
; 				  }
	xjmp L217
L287:
	.dbline 529
; 			   else if (uart_tx_data0 == 19){
	lds R24,_uart_tx_data0
	cpi R24,19
	brne L289
X161:
	.dbline 529
	.dbline 530
; 			   	  UART0_transmit(chX);
	ldi R16,88
	xcall _UART0_transmit
	.dbline 531
; 				  }
	xjmp L217
L289:
	.dbline 532
; 			   else if (uart_tx_data0 == 20){
	lds R24,_uart_tx_data0
	cpi R24,20
	brne L291
X162:
	.dbline 532
	.dbline 533
; 			   	  UART0_transmit(extended_bitstream_request);
	lds R16,_extended_bitstream_request
	xcall _UART0_transmit
	.dbline 534
; 				  }
	xjmp L217
L291:
	.dbline 535
; 			   else if (uart_tx_data0 == 21){
	lds R24,_uart_tx_data0
	cpi R24,21
	brne L293
X163:
	.dbline 535
	.dbline 536
; 			   	  UART0_transmit(DOLLAR);
	ldi R16,36
	xcall _UART0_transmit
	.dbline 537
; 				  }
	xjmp L217
L293:
	.dbline 538
; 			   else{
	.dbline 539
; 			   	  uart_tx_data0 = 0;
	clr R2
	sts _uart_tx_data0,R2
	.dbline 540
; 				  uart_byte0 = uart_byte0_next;
	lds R2,_uart_byte0_next
	sts _uart_byte0,R2
	.dbline 541
; 				  }
	.dbline 542
; 				}
	xjmp L217
L216:
	.dbline 543
; 			 else{
	.dbline 545
; 			   // A, B, E and then F command transmissions
; 		  	   if (uart_tx_data0 == 0){
	lds R2,_uart_tx_data0
	tst R2
	brne L295
X164:
	.dbline 545
	.dbline 546
; 			   	  volume_ones1 = volume_ones;
	lds R2,_volume_ones
	sts _volume_ones1,R2
	.dbline 547
; 	   			  volume_tens1 = volume_tens;
	lds R2,_volume_tens
	sts _volume_tens1,R2
	.dbline 548
; 	   			  volume_hundreds1 = volume_hundreds;
	lds R2,_volume_hundreds
	sts _volume_hundreds1,R2
	.dbline 549
; 	   		  	  ext_volume_ones1 = ext_volume_ones;
	lds R2,_ext_volume_ones
	sts _ext_volume_ones1,R2
	.dbline 550
; 	   			  ext_volume_tens1 = ext_volume_tens;
	lds R2,_ext_volume_tens
	sts _ext_volume_tens1,R2
	.dbline 551
; 	   			  ext_volume_hundreds1 = ext_volume_hundreds;
	lds R2,_ext_volume_hundreds
	sts _ext_volume_hundreds1,R2
	.dbline 553
; 	   		  	  
; 				  UART0_transmit(POUND);
	ldi R16,35
	xcall _UART0_transmit
	.dbline 554
; 				  }
	xjmp L296
L295:
	.dbline 555
; 			   else if (uart_tx_data0 == 1){
	lds R24,_uart_tx_data0
	cpi R24,1
	brne L297
X165:
	.dbline 555
	.dbline 556
; 			   	  UART0_transmit(chA);
	ldi R16,65
	xcall _UART0_transmit
	.dbline 557
; 				  }
	xjmp L298
L297:
	.dbline 558
; 			   else if (uart_tx_data0 == 2){
	lds R24,_uart_tx_data0
	cpi R24,2
	brne L299
X166:
	.dbline 558
	.dbline 559
; 			   	  UART0_transmit(chB);
	ldi R16,66
	xcall _UART0_transmit
	.dbline 560
; 				  }
	xjmp L300
L299:
	.dbline 561
; 			   else if (uart_tx_data0 == 3){
	lds R24,_uart_tx_data0
	cpi R24,3
	brne L301
X167:
	.dbline 561
	.dbline 562
; 			   	  UART0_transmit(chC);
	ldi R16,67
	xcall _UART0_transmit
	.dbline 563
; 				  }
	xjmp L302
L301:
	.dbline 564
; 			   else if (uart_tx_data0 == 4){
	lds R24,_uart_tx_data0
	cpi R24,4
	brne L303
X168:
	.dbline 564
	.dbline 565
; 			   	  UART0_transmit(command3);	  // program number
	lds R16,_command3
	xcall _UART0_transmit
	.dbline 566
; 				  }
	xjmp L304
L303:
	.dbline 567
; 			   else if (uart_tx_data0 == 5){
	lds R24,_uart_tx_data0
	cpi R24,5
	brne L305
X169:
	.dbline 567
	.dbline 568
; 			   	  UART0_transmit(chE);
	ldi R16,69
	xcall _UART0_transmit
	.dbline 569
; 				  }
	xjmp L306
L305:
	.dbline 570
; 			   else if (uart_tx_data0 == 6){
	lds R24,_uart_tx_data0
	cpi R24,6
	brne L307
X170:
	.dbline 570
	.dbline 571
; 			   	  if (source == ASSIGNS)
	lds R2,_source
	tst R2
	brne L309
X171:
	.dbline 572
; 				   { 		 			 	  	 		 //Ali-Add
	.dbline 573
; 				    if (assign_source > 5)				 //Ali-Add
	ldi R24,5
	lds R2,_assign_source
	cp R24,R2
	brsh L311
X172:
	.dbline 574
; 				  	 UART0_transmit(assign_source-2); 	 //Ali-Add
	mov R16,R2
	subi R16,2
	xcall _UART0_transmit
	xjmp L308
L311:
	.dbline 576
; 				    else 								 //Ali-Add
; 				  	 UART0_transmit(assign_source);
	lds R16,_assign_source
	xcall _UART0_transmit
	.dbline 577
; 				   } 							   		 //Ali-Add
	xjmp L308
L309:
	.dbline 579
; 				  else
; 				   { 		 			 	  	 		 //Ali-Add
	.dbline 580
; 				    if (source > 5)				 		 //Ali-Add
	ldi R24,5
	lds R2,_source
	cp R24,R2
	brsh L313
X173:
	.dbline 581
; 				  	 UART0_transmit(source-2); 	 		 //Ali-Add
	mov R16,R2
	subi R16,2
	xcall _UART0_transmit
	xjmp L308
L313:
	.dbline 583
; 				    else 								 //Ali-Add
; 					 UART0_transmit(source);
	lds R16,_source
	xcall _UART0_transmit
	.dbline 584
; 				   } 							   		 //Ali-Add
	.dbline 585
; 				  }
	xjmp L308
L307:
	.dbline 586
; 			   else if (uart_tx_data0 == 7){
	lds R24,_uart_tx_data0
	cpi R24,7
	brne L315
X174:
	.dbline 586
	.dbline 587
; 			   	  if (source == ASSIGNS)
	lds R2,_source
	tst R2
	brne L317
X175:
	.dbline 588
; 				  	 UART0_transmit(assign_input);
	lds R16,_assign_input
	xcall _UART0_transmit
	xjmp L316
L317:
	.dbline 590
; 				  else 
; 				  	 UART0_transmit(input_number);
	lds R16,_input_number
	xcall _UART0_transmit
	.dbline 591
; 				  }
	xjmp L316
L315:
	.dbline 592
; 			   else if (uart_tx_data0 == 8){
	lds R24,_uart_tx_data0
	cpi R24,8
	brne L319
X176:
	.dbline 592
	.dbline 593
; 			   	  UART0_transmit(chF);
	ldi R16,70
	xcall _UART0_transmit
	.dbline 594
; 				  }
	xjmp L320
L319:
	.dbline 595
; 			   else if (uart_tx_data0 == 9){
	lds R24,_uart_tx_data0
	cpi R24,9
	brne L321
X177:
	.dbline 595
	.dbline 596
; 			   	  UART0_transmit(volume_hundreds1);
	lds R16,_volume_hundreds1
	xcall _UART0_transmit
	.dbline 597
; 				  }
	xjmp L322
L321:
	.dbline 598
; 			   else if (uart_tx_data0 == 10){
	lds R24,_uart_tx_data0
	cpi R24,10
	brne L323
X178:
	.dbline 598
	.dbline 599
; 			   	  UART0_transmit(volume_tens1);
	lds R16,_volume_tens1
	xcall _UART0_transmit
	.dbline 600
; 				  }
	xjmp L324
L323:
	.dbline 601
; 			   else if (uart_tx_data0 == 11){
	lds R24,_uart_tx_data0
	cpi R24,11
	brne L325
X179:
	.dbline 601
	.dbline 602
; 			   	  UART0_transmit(volume_ones1);
	lds R16,_volume_ones1
	xcall _UART0_transmit
	.dbline 603
; 				  }
	xjmp L326
L325:
	.dbline 604
; 			   else if (uart_tx_data0 == 12){
	lds R24,_uart_tx_data0
	cpi R24,12
	brne L327
X180:
	.dbline 604
	.dbline 605
; 			   	  UART0_transmit(ext_volume_hundreds1);
	lds R16,_ext_volume_hundreds1
	xcall _UART0_transmit
	.dbline 606
; 				  }
	xjmp L328
L327:
	.dbline 607
; 			   else if (uart_tx_data0 == 13){
	lds R24,_uart_tx_data0
	cpi R24,13
	brne L329
X181:
	.dbline 607
	.dbline 608
; 			   	  UART0_transmit(ext_volume_tens1);
	lds R16,_ext_volume_tens1
	xcall _UART0_transmit
	.dbline 609
; 				  }
	xjmp L330
L329:
	.dbline 610
; 			   else if (uart_tx_data0 == 14){
	lds R24,_uart_tx_data0
	cpi R24,14
	brne L331
X182:
	.dbline 610
	.dbline 611
; 			   	  UART0_transmit(ext_volume_ones1);
	lds R16,_ext_volume_ones1
	xcall _UART0_transmit
	.dbline 612
; 				  }
	xjmp L332
L331:
	.dbline 613
; 			   else if (uart_tx_data0 == 15){
	lds R24,_uart_tx_data0
	cpi R24,15
	brne L333
X183:
	.dbline 613
	.dbline 614
; 			   	  UART0_transmit(chG);
	ldi R16,71
	xcall _UART0_transmit
	.dbline 615
; 				  }
	xjmp L334
L333:
	.dbline 616
; 			   else if (uart_tx_data0 == 16){
	lds R24,_uart_tx_data0
	cpi R24,16
	brne L335
X184:
	.dbline 616
	.dbline 617
; 			   	  UART0_transmit(preset);
	lds R16,_preset
	xcall _UART0_transmit
	.dbline 618
; 				  }
	xjmp L336
L335:
	.dbline 620
; 				  
; 			   else if (uart_tx_data0 == 17){
	lds R24,_uart_tx_data0
	cpi R24,17
	brne L337
X185:
	.dbline 620
	.dbline 621
; 			   	  UART0_transmit(preset_selector);
	lds R16,_preset_selector
	xcall _UART0_transmit
	.dbline 622
; 				  }
	xjmp L338
L337:
	.dbline 623
; 			   else if (uart_tx_data0 == 18){
	lds R24,_uart_tx_data0
	cpi R24,18
	brne L339
X186:
	.dbline 623
	.dbline 624
; 			   	  UART0_transmit(chP);
	ldi R16,80
	xcall _UART0_transmit
	.dbline 625
; 				  }
	xjmp L340
L339:
	.dbline 626
; 			   else if (uart_tx_data0 == 19){
	lds R24,_uart_tx_data0
	cpi R24,19
	brne L341
X187:
	.dbline 626
	.dbline 627
; 			   	  if ((mode == MODE5) && (mode5_setup == SET3))
	lds R24,_mode
	cpi R24,5
	brne L343
X188:
	lds R24,_mode5_setup
	cpi R24,3
	brne L343
X189:
	.dbline 628
; 				  	 UART0_transmit(NO);  	 // prologic disable is NO
	clr R16
	xcall _UART0_transmit
	xjmp L342
L343:
	.dbline 629
; 				  else if (format == PCM)
	lds R24,_format
	cpi R24,1
	brne L345
X190:
	.dbline 630
; 				  	 UART0_transmit(prologic);
	lds R16,_prologic
	xcall _UART0_transmit
	xjmp L342
L345:
	.dbline 632
; 				  else
; 				  	 UART0_transmit(YES);	  // prologic is only used in PCM audio inputs
	ldi R16,1
	xcall _UART0_transmit
	.dbline 633
; 				  }
	xjmp L342
L341:
	.dbline 634
; 			   else if (uart_tx_data0 == 20){
	lds R24,_uart_tx_data0
	cpi R24,20
	brne L347
X191:
	.dbline 634
	.dbline 635
; 			   	  UART0_transmit(chX);
	ldi R16,88
	xcall _UART0_transmit
	.dbline 636
; 				  }
	xjmp L348
L347:
	.dbline 637
; 			   else if (uart_tx_data0 == 21){
	lds R24,_uart_tx_data0
	cpi R24,21
	brne L349
X192:
	.dbline 637
	.dbline 638
; 			   	  UART0_transmit(extended_bitstream_request);
	lds R16,_extended_bitstream_request
	xcall _UART0_transmit
	.dbline 639
; 				  }
	xjmp L350
L349:
	.dbline 640
; 			   else if (uart_tx_data0 == 22){
	lds R24,_uart_tx_data0
	cpi R24,22
	brne L351
X193:
	.dbline 640
	.dbline 641
; 			   	  UART0_transmit(DOLLAR);
	ldi R16,36
	xcall _UART0_transmit
	.dbline 642
; 				  }
	xjmp L352
L351:
	.dbline 643
; 			   else{
	.dbline 644
; 			   	  uart_tx_data0 = 0;
	clr R2
	sts _uart_tx_data0,R2
	.dbline 645
; 				  uart_byte0 = uart_byte0_next;
	lds R2,_uart_byte0_next
	sts _uart_byte0,R2
	.dbline 646
; 				  }
L352:
L350:
L348:
L342:
L340:
L338:
L336:
L334:
L332:
L330:
L328:
L326:
L324:
L322:
L320:
L316:
L308:
L306:
L304:
L302:
L300:
L298:
L296:
	.dbline 647
; 				}
L217:
	.dbline 648
; 			}
L31:
	.dbline 649
; 	   }
L29:
	.dbline 650
; 	}
L26:
	.dbline -2
L25:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbend
	.dbfunc e UART0_receive _UART0_receive fc
;          dummy -> R12
;              i -> R10
	.even
_UART0_receive::
	st -y,R10
	st -y,R12
	.dbline -1
	.dbline 654
; }
; /****************************************************************/
; unsigned char UART0_receive(void)
; {
	.dbline 659
;  unsigned char i;
;  unsigned char dummy;
;  
; 	/* wait for data to be recieved */
; 	if ((UCSR0A & 0x80) != 0){	//RXC0 is bit 7
	sbis 0xb,7
	rjmp L354
X202:
	.dbline 659
	.dbline 661
; 		/* get and return received data from buffer */
; 		if ((UCSR0A & 0x1C) == 0){ //Checking for Parity, Framing and Buffer Errors
	in R24,0xb
	andi R24,28
	brne L356
X203:
	.dbline 661
	.dbline 662
; 		   i = UDR0;
	in R10,0xc
	.dbline 663
; 		   uart_received0++;
	lds R24,_uart_received0
	subi R24,255    ; addi 1
	sts _uart_received0,R24
	.dbline 664
; 		   }
	xjmp L357
L356:
	.dbline 665
; 		else{
	.dbline 666
; 			dummy = UDR0;
	in R12,0xc
	.dbline 668
; 			//SIEMENS8_lcd_display(error);
; 			UART0_RX_RESET();			//restart UART0 receiver
	xcall _UART0_RX_RESET
	.dbline 669
; 			}
L357:
	.dbline 670
; 	}
L354:
	.dbline 671
;  return i;
	mov R16,R10
	.dbline -2
L353:
	.dbline 0 ; func end
	ld R12,y+
	ld R10,y+
	ret
	.dbsym r dummy 12 c
	.dbsym r i 10 c
	.dbend
	.dbfunc e UART0_transmit _UART0_transmit fV
;           data -> R16
	.even
_UART0_transmit::
	.dbline -1
	.dbline 675
; }
; /****************************************************************/
; void UART0_transmit(unsigned char data)
; {
	.dbline 676
;  if ((UCSR0A & 0x20) != 0){	  // UDRE0 is bit 5, buffer is empty?
	sbis 0xb,5
	rjmp L359
X204:
	.dbline 676
	.dbline 677
; 	UDR0 = data;
	out 0xc,R16
	.dbline 678
; 	uart_tx_data0++;
	lds R24,_uart_tx_data0
	subi R24,255    ; addi 1
	sts _uart_tx_data0,R24
	.dbline 680
; 	//com_counter0 = 0;
; 	}
L359:
	.dbline -2
L358:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 c
	.dbend
	.dbfunc e UART0_RX_RESET _UART0_RX_RESET fV
	.even
_UART0_RX_RESET::
	.dbline -1
	.dbline 684
; }
; /****************************************************************/
; void UART0_RX_RESET(void)
; {
	.dbline 685
;  UCSR0B &= ~0x10;			//disable RXEN
	cbi 0xa,4
	.dbline 686
;  wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 687
;  UCSR0B |= 0x10;			//enable RXEN
	sbi 0xa,4
	.dbline -2
L361:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART0_receive_buffer _UART0_receive_buffer fV
;           data -> R16
	.even
_UART0_receive_buffer::
	.dbline -1
	.dbline 691
; }		
; /*************************************************************/
; void UART0_receive_buffer(unsigned char data)
; {
	.dbline 692
;  if (uart_received0 != 0){
	lds R2,_uart_received0
	tst R2
	breq L363
X205:
	.dbline 692
	.dbline 693
;  	uart_received0--;
	mov R24,R2
	subi R24,1
	sts _uart_received0,R24
	.dbline 694
; 	uart_new_data_sorted0++;
	lds R24,_uart_new_data_sorted0
	subi R24,255    ; addi 1
	sts _uart_new_data_sorted0,R24
	.dbline 695
;  	if (uart_rx_index0 == UART_RECEIVE_BUFFER){
	lds R24,_uart_rx_index0
	cpi R24,64
	brne L365
X206:
	.dbline 695
	.dbline 696
;  	   uart_rx_index0 = 0;
	clr R2
	sts _uart_rx_index0,R2
	.dbline 697
; 	   uart_rx_buffer0[uart_rx_index0] = data;
	ldi R24,<_uart_rx_buffer0
	ldi R25,>_uart_rx_buffer0
	mov R30,R2
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R16
	.dbline 698
; 	   }
	xjmp L366
L365:
	.dbline 699
;  	else{
	.dbline 700
;  	   uart_rx_index0++;
	lds R24,_uart_rx_index0
	subi R24,255    ; addi 1
	sts _uart_rx_index0,R24
	.dbline 701
; 	   uart_rx_buffer0[uart_rx_index0] = data;
	ldi R24,<_uart_rx_buffer0
	ldi R25,>_uart_rx_buffer0
	lds R30,_uart_rx_index0
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R16
	.dbline 702
; 	   }
L366:
	.dbline 703
; 	}
L363:
	.dbline -2
L362:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 c
	.dbend
	.dbfunc e UART0_translate _UART0_translate fV
;         index2 -> R10
;              i -> R20
;    data_buffer -> R16,R17
	.even
_UART0_translate::
	st -y,R10
	st -y,R20
	.dbline -1
	.dbline 708
; }
; 
; /*************************************************************/
; void UART0_translate(unsigned char *data_buffer)
; {
	.dbline 709
;  unsigned char index2=0;
	clr R10
	.dbline 710
;  unsigned char i = 0;
	clr R20
	.dbline 713
;    
;  
;   if ((uart_new_data_sorted0 != 0) && (uart_sort_data0 == NO)){
	lds R2,_uart_new_data_sorted0
	tst R2
	brne X281
	xjmp L368
X281:
X207:
	lds R2,_uart_sort_data0
	tst R2
	breq X282
	xjmp L368
X282:
X208:
	.dbline 713
	.dbline 714
;  	com_counter0 = 0;
	clr R2
	clr R3
	sts _com_counter0+1,R3
	sts _com_counter0,R2
	.dbline 715
; 	uart_new_data_sorted0--;
	lds R24,_uart_new_data_sorted0
	subi R24,1
	sts _uart_new_data_sorted0,R24
	.dbline 716
; 	if ((uart_received_POUND0 == NO) && (*(data_buffer + translate_index0) == POUND)){
	lds R2,_uart_received_POUND0
	tst R2
	brne L370
X209:
	lds R30,_translate_index0
	clr R31
	add R30,R16
	adc R31,R17
	ldd R24,z+0
	cpi R24,35
	brne L370
X210:
	.dbline 716
	.dbline 718
; 		 	//POUND_index = data_buffer + translate_index0;	   // hold index for sorting purposes
; 			uart_received_POUND0 = YES;
	ldi R24,1
	sts _uart_received_POUND0,R24
	.dbline 719
; 			rx_index_temp0 = 0;
	clr R2
	sts _rx_index_temp0,R2
	.dbline 720
; 			if (translate_index0 == UART_RECEIVE_BUFFER)
	lds R24,_translate_index0
	cpi R24,64
	brne L372
X211:
	.dbline 721
; 			   translate_index0 = 0;
	sts _translate_index0,R2
	xjmp L369
L372:
	.dbline 723
; 			else
; 			   translate_index0++;
	lds R24,_translate_index0
	subi R24,255    ; addi 1
	sts _translate_index0,R24
	.dbline 724
; 			}
	xjmp L369
L370:
	.dbline 725
; 	else if ((uart_received_DOLLAR0 == NO) && (uart_received_POUND0 == YES)){
	lds R2,_uart_received_DOLLAR0
	tst R2
	breq X283
	xjmp L374
X283:
X212:
	lds R24,_uart_received_POUND0
	cpi R24,1
	breq X284
	xjmp L374
X284:
X213:
	.dbline 725
	.dbline 726
; 	   if (*(data_buffer + translate_index0) == DOLLAR){
	lds R30,_translate_index0
	clr R31
	add R30,R16
	adc R31,R17
	ldd R24,z+0
	cpi R24,36
	brne L376
X214:
	.dbline 726
	.dbline 728
; 		 	//DOLLAR_index = data_buffer + translate_index0;	   // hold index for sorting purposes
; 			uart_received_DOLLAR0 = YES;
	ldi R24,1
	sts _uart_received_DOLLAR0,R24
	.dbline 729
; 			uart_sort_data0 = YES;		 					   // dollar has been received sort data
	sts _uart_sort_data0,R24
	.dbline 730
; 			if (translate_index0 == UART_RECEIVE_BUFFER)
	lds R24,_translate_index0
	cpi R24,64
	brne L378
X215:
	.dbline 731
; 			   translate_index0 = 0;
	clr R2
	sts _translate_index0,R2
	xjmp L369
L378:
	.dbline 733
; 			else
; 			   translate_index0++;
	lds R24,_translate_index0
	subi R24,255    ; addi 1
	sts _translate_index0,R24
	.dbline 734
; 			}
	xjmp L369
L376:
	.dbline 735
; 		else{
	.dbline 736
; 			rx_buffer[rx_index_temp0] = *(data_buffer + translate_index0);
	lds R30,_translate_index0
	clr R31
	add R30,R16
	adc R31,R17
	ldd R2,z+0
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	lds R30,_rx_index_temp0
	clr R31
	add R30,R24
	adc R31,R25
	std z+0,R2
	.dbline 737
; 			rx_index_temp0++;
	lds R24,_rx_index_temp0
	subi R24,255    ; addi 1
	sts _rx_index_temp0,R24
	.dbline 738
; 			if (translate_index0 == UART_RECEIVE_BUFFER)
	lds R24,_translate_index0
	cpi R24,64
	brne L380
X216:
	.dbline 739
; 			   translate_index0 = 0;
	clr R2
	sts _translate_index0,R2
	xjmp L369
L380:
	.dbline 741
; 			else
; 			   translate_index0++;
	lds R24,_translate_index0
	subi R24,255    ; addi 1
	sts _translate_index0,R24
	.dbline 742
; 			}
	.dbline 743
;     	}
	xjmp L369
L374:
	.dbline 745
; 	
; 	else{
	.dbline 746
; 		 if (translate_index0 == UART_RECEIVE_BUFFER)
	lds R24,_translate_index0
	cpi R24,64
	brne L382
X217:
	.dbline 747
; 	   	 	translate_index0 = 0;
	clr R2
	sts _translate_index0,R2
	xjmp L369
L382:
	.dbline 749
; 		else
; 	   		translate_index0++;
	lds R24,_translate_index0
	subi R24,255    ; addi 1
	sts _translate_index0,R24
	.dbline 750
; 		}
	.dbline 751
; 	}
	xjmp L369
L368:
	.dbline 753
; 	
; 	else{
	.dbline 754
; 	  if ((uart_received_POUND0 == YES) && (uart_received_DOLLAR0 == YES)){
	lds R24,_uart_received_POUND0
	cpi R24,1
	breq X285
	xjmp L384
X285:
X218:
	lds R24,_uart_received_DOLLAR0
	cpi R24,1
	breq X286
	xjmp L384
X286:
X219:
	.dbline 754
	.dbline 755
; 	   uart_received_POUND0 = NO;
	clr R2
	sts _uart_received_POUND0,R2
	.dbline 756
; 	   uart_received_DOLLAR0 = NO;
	sts _uart_received_DOLLAR0,R2
	.dbline 757
; 	   uart_sort_data0 = NO;
	sts _uart_sort_data0,R2
	.dbline 758
; 	   if ((rx_buffer[0] == chA) && (rx_buffer[2] == chB) && (rx_buffer[4] == chC) && (rx_buffer[7] == chD) && (rx_buffer[9] == chR) && (rx_buffer[11] == chT)){  
	lds R24,_rx_buffer
	cpi R24,65
	breq X287
	xjmp L386
X287:
X220:
	lds R24,_rx_buffer+2
	cpi R24,66
	breq X288
	xjmp L386
X288:
X221:
	lds R24,_rx_buffer+4
	cpi R24,67
	breq X289
	xjmp L386
X289:
X222:
	lds R24,_rx_buffer+7
	cpi R24,68
	breq X290
	xjmp L386
X290:
X223:
	lds R24,_rx_buffer+9
	cpi R24,82
	breq X291
	xjmp L386
X291:
X224:
	lds R24,_rx_buffer+11
	cpi R24,84
	breq X292
	xjmp L386
X292:
X225:
	.dbline 758
	.dbline 759
; 		   	  format1 = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _format1,R2
	.dbline 760
; 			  configuration1 = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _configuration1,R2
	.dbline 761
; 			  dialnorm1 = rx_buffer[6];
	lds R2,_rx_buffer+6
	sts _dialnorm1,R2
	.dbline 762
; 			  mixlevel1 = rx_buffer[8];
	lds R2,_rx_buffer+8
	sts _mixlevel1,R2
	.dbline 763
; 			  frame_rate1 = rx_buffer[10];
	lds R2,_rx_buffer+10
	sts _frame_rate1,R2
	.dbline 764
; 			  data_rate1 = rx_buffer[12];
	lds R2,_rx_buffer+12
	sts _data_rate1,R2
	.dbline 765
; 			  mode_select1 = rx_buffer[17];
	lds R2,_rx_buffer+17
	sts _mode_select1,R2
	.dbline 766
; 			  if (rx_buffer[13] == chX){
	lds R24,_rx_buffer+13
	cpi R24,88
	breq X293
	xjmp L400
X293:
X226:
	.dbline 766
	.dbline 767
; 			  	 extended_bitstream_request_rec = rx_buffer[14];
	lds R2,_rx_buffer+14
	sts _extended_bitstream_request_rec,R2
	.dbline 768
; 				 if (extended_bitstream_request_rec == chA)
	mov R24,R2
	cpi R24,65
	brne L404
X227:
	.dbline 769
; 				 	dolbybitstream1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _dolbybitstream1,R2
L404:
	.dbline 770
; 				 if (extended_bitstream_request_rec == chB)
	lds R24,_extended_bitstream_request_rec
	cpi R24,66
	brne L407
X228:
	.dbline 771
; 				 	dolbysurround1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _dolbysurround1,R2
L407:
	.dbline 772
;                  if (extended_bitstream_request_rec == chC)
	lds R24,_extended_bitstream_request_rec
	cpi R24,67
	brne L410
X229:
	.dbline 773
; 				 	centermix1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _centermix1,R2
L410:
	.dbline 774
; 				 if (extended_bitstream_request_rec == chD)
	lds R24,_extended_bitstream_request_rec
	cpi R24,68
	brne L413
X230:
	.dbline 775
; 				 	surroundmix1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _surroundmix1,R2
L413:
	.dbline 776
; 				 if (extended_bitstream_request_rec == chE)
	lds R24,_extended_bitstream_request_rec
	cpi R24,69
	brne L416
X231:
	.dbline 777
; 				 	rfovermodulation1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _rfovermodulation1,R2
L416:
	.dbline 782
; 				 //if (extended_bitstream_request_rec == chF)
; 				 //	begingain1 = rx_buffer[15];
; 				 //if (extended_bitstream_request_rec == chG)
; 				 //	endgain1 = rx_buffer[15];
; 				 if (extended_bitstream_request_rec == chH)
	lds R24,_extended_bitstream_request_rec
	cpi R24,72
	brne L419
X232:
	.dbline 783
; 				 	roomtype1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _roomtype1,R2
L419:
	.dbline 784
; 				 if (extended_bitstream_request_rec == chI)
	lds R24,_extended_bitstream_request_rec
	cpi R24,73
	brne L422
X233:
	.dbline 785
; 				 	samplerate1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _samplerate1,R2
L422:
	.dbline 786
; 				 if (extended_bitstream_request_rec == chJ)
	lds R24,_extended_bitstream_request_rec
	cpi R24,74
	brne L425
X234:
	.dbline 787
; 				 	bitdepth1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _bitdepth1,R2
L425:
	.dbline 788
; 				 if (extended_bitstream_request_rec == chK)
	lds R24,_extended_bitstream_request_rec
	cpi R24,75
	brne L428
X235:
	.dbline 789
; 				 	ltrtsurround1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _ltrtsurround1,R2
L428:
	.dbline 790
;                  if (extended_bitstream_request_rec == chL)
	lds R24,_extended_bitstream_request_rec
	cpi R24,76
	brne L431
X236:
	.dbline 791
; 				 	ltrtcenter1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _ltrtcenter1,R2
L431:
	.dbline 792
; 				 if (extended_bitstream_request_rec == chM)
	lds R24,_extended_bitstream_request_rec
	cpi R24,77
	brne L434
X237:
	.dbline 793
; 				 	stereodownmix1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _stereodownmix1,R2
L434:
	.dbline 794
; 				 if (extended_bitstream_request_rec == chN)
	lds R24,_extended_bitstream_request_rec
	cpi R24,78
	brne L437
X238:
	.dbline 795
; 				 	lorocenter1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _lorocenter1,R2
L437:
	.dbline 796
; 				 if (extended_bitstream_request_rec == chO)
	lds R24,_extended_bitstream_request_rec
	cpi R24,79
	brne L440
X239:
	.dbline 797
; 				 	lorosurround1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _lorosurround1,R2
L440:
	.dbline 798
; 				 if (extended_bitstream_request_rec == chP)
	lds R24,_extended_bitstream_request_rec
	cpi R24,80
	brne L443
X240:
	.dbline 799
; 				 	dolbysurroundex1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _dolbysurroundex1,R2
L443:
	.dbline 800
; 				 if (extended_bitstream_request_rec == chQ)
	lds R24,_extended_bitstream_request_rec
	cpi R24,81
	brne L446
X241:
	.dbline 801
; 				 	dolbyheadphone1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _dolbyheadphone1,R2
L446:
	.dbline 802
; 				 if (extended_bitstream_request_rec == chR)
	lds R24,_extended_bitstream_request_rec
	cpi R24,82
	brne L449
X242:
	.dbline 803
; 				 	adconverter1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _adconverter1,R2
L449:
	.dbline 804
; 				 if (extended_bitstream_request_rec == chS)
	lds R24,_extended_bitstream_request_rec
	cpi R24,83
	brne L452
X243:
	.dbline 805
; 				 	dynamicrange1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _dynamicrange1,R2
L452:
	.dbline 806
; 				 if (extended_bitstream_request_rec == chT)
	lds R24,_extended_bitstream_request_rec
	cpi R24,84
	brne L455
X244:
	.dbline 807
; 				 	compression1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _compression1,R2
L455:
	.dbline 808
; 				 if (extended_bitstream_request_rec == chU)
	lds R24,_extended_bitstream_request_rec
	cpi R24,85
	brne L458
X245:
	.dbline 809
; 				 	originalbitstream1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _originalbitstream1,R2
L458:
	.dbline 810
;                  if (extended_bitstream_request_rec == chV)
	lds R24,_extended_bitstream_request_rec
	cpi R24,86
	brne L461
X246:
	.dbline 811
; 				 	copyright1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _copyright1,R2
L461:
	.dbline 812
; 				 if (extended_bitstream_request_rec == chW)
	lds R24,_extended_bitstream_request_rec
	cpi R24,87
	brne L464
X247:
	.dbline 813
; 				 	dchighpass1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _dchighpass1,R2
L464:
	.dbline 814
; 				 if (extended_bitstream_request_rec == chX)
	lds R24,_extended_bitstream_request_rec
	cpi R24,88
	brne L467
X248:
	.dbline 815
; 				 	bandwidthlowpass1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _bandwidthlowpass1,R2
L467:
	.dbline 816
; 				 if (extended_bitstream_request_rec == chY)
	lds R24,_extended_bitstream_request_rec
	cpi R24,89
	brne L470
X249:
	.dbline 817
; 				 	lfelowpass1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _lfelowpass1,R2
L470:
	.dbline 818
; 				 if (extended_bitstream_request_rec == chZ)
	lds R24,_extended_bitstream_request_rec
	cpi R24,90
	brne L473
X250:
	.dbline 819
; 				 	surround3dbattn1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _surround3dbattn1,R2
L473:
	.dbline 820
; 				 if (extended_bitstream_request_rec == chF)
	lds R24,_extended_bitstream_request_rec
	cpi R24,70
	brne L476
X251:
	.dbline 821
; 				 	surround90phase1 = rx_buffer[15];
	lds R2,_rx_buffer+15
	sts _surround90phase1,R2
L476:
	.dbline 824
; 				 			
; 				 //refresh = YES;
; 				 }
L400:
	.dbline 825
; 			  if (mode_select1 != mode){
	lds R2,_mode
	lds R3,_mode_select1
	cp R3,R2
	breq L479
X252:
	.dbline 825
	.dbline 826
; 			  	 uart_byte0 = SETUP_COM;
	ldi R24,5
	sts _uart_byte0,R24
	.dbline 827
; 				 }
L479:
	.dbline 828
; 			  if (format1 != format){
	lds R2,_format
	lds R3,_format1
	cp R3,R2
	breq L481
X253:
	.dbline 828
	.dbline 829
; 			  	 format = format1;
	mov R2,R3
	sts _format,R2
	.dbline 830
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 831
; 				 }
L481:
	.dbline 832
; 			  if ((command3 == rx_buffer[5]) && (dialnorm1 != dialnorm)){ // command3 is the program number
	lds R2,_rx_buffer+5
	lds R3,_command3
	cp R3,R2
	brne L483
X254:
	lds R2,_dialnorm
	lds R3,_dialnorm1
	cp R3,R2
	breq L483
X255:
	.dbline 832
	.dbline 833
; 			  	 dialnorm = dialnorm1;
	mov R2,R3
	sts _dialnorm,R2
	.dbline 834
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 835
; 			  	 }
L483:
	.dbline 836
; 			  if (configuration1 != configuration){
	lds R2,_configuration
	lds R3,_configuration1
	cp R3,R2
	breq L486
X256:
	.dbline 836
	.dbline 837
; 			  	 configuration = configuration1;
	mov R2,R3
	sts _configuration,R2
	.dbline 838
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 839
; 			  	 }
L486:
	.dbline 840
; 			  if (mixlevel1 != mixlevel){
	lds R2,_mixlevel
	lds R3,_mixlevel1
	cp R3,R2
	breq L488
X257:
	.dbline 840
	.dbline 841
; 			  	 mixlevel = mixlevel1;
	mov R2,R3
	sts _mixlevel,R2
	.dbline 842
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 843
; 			  	 }
L488:
	.dbline 844
; 			  if (frame_rate1 != frame_rate){
	lds R2,_frame_rate
	lds R3,_frame_rate1
	cp R3,R2
	breq L490
X258:
	.dbline 844
	.dbline 845
; 			  	 frame_rate = frame_rate1;
	mov R2,R3
	sts _frame_rate,R2
	.dbline 846
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 847
; 			  	 }
L490:
	.dbline 848
; 			  if (data_rate1 != data_rate){
	lds R2,_data_rate
	lds R3,_data_rate1
	cp R3,R2
	breq L492
X259:
	.dbline 848
	.dbline 849
; 			  	 data_rate = data_rate1;
	mov R2,R3
	sts _data_rate,R2
	.dbline 850
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 851
; 			  	 }
L492:
	.dbline 852
; 			  if (dolbybitstream1 != dolbybitstream){
	lds R2,_dolbybitstream
	lds R3,_dolbybitstream1
	cp R3,R2
	breq L494
X260:
	.dbline 852
	.dbline 853
; 			  	 dolbybitstream = dolbybitstream1;
	mov R2,R3
	sts _dolbybitstream,R2
	.dbline 854
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 855
; 				 }
L494:
	.dbline 856
; 			  if (dolbysurround1 != dolbysurround){
	lds R2,_dolbysurround
	lds R3,_dolbysurround1
	cp R3,R2
	breq L496
X261:
	.dbline 856
	.dbline 857
; 			  	 dolbysurround = dolbysurround1;
	mov R2,R3
	sts _dolbysurround,R2
	.dbline 858
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 859
; 				 }
L496:
	.dbline 860
; 			  if (centermix1 != centermix){
	lds R2,_centermix
	lds R3,_centermix1
	cp R3,R2
	breq L498
X262:
	.dbline 860
	.dbline 861
; 			  	 centermix = centermix1;
	mov R2,R3
	sts _centermix,R2
	.dbline 862
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 863
; 				 }
L498:
	.dbline 864
; 			  if (surroundmix1 != surroundmix){
	lds R2,_surroundmix
	lds R3,_surroundmix1
	cp R3,R2
	breq L500
X263:
	.dbline 864
	.dbline 865
; 			  	 surroundmix = surroundmix1;
	mov R2,R3
	sts _surroundmix,R2
	.dbline 866
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 867
; 				 }
L500:
	.dbline 868
; 			  if (rfovermodulation1 != rfovermodulation){
	lds R2,_rfovermodulation
	lds R3,_rfovermodulation1
	cp R3,R2
	breq L502
X264:
	.dbline 868
	.dbline 869
; 			  	 rfovermodulation = rfovermodulation1;
	mov R2,R3
	sts _rfovermodulation,R2
	.dbline 870
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 871
; 				 }
L502:
	.dbline 872
; 			  if (begingain1 != begingain){
	lds R2,_begingain
	lds R3,_begingain1
	cp R3,R2
	breq L504
X265:
	.dbline 872
	.dbline 873
; 			  	 begingain = begingain1;
	mov R2,R3
	sts _begingain,R2
	.dbline 874
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 875
; 				 }
L504:
	.dbline 876
; 			  if (endgain1 != endgain){
	lds R2,_endgain
	lds R3,_endgain1
	cp R3,R2
	breq L506
X266:
	.dbline 876
	.dbline 877
; 			  	 endgain = endgain1;
	mov R2,R3
	sts _endgain,R2
	.dbline 878
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 879
; 				 }
L506:
	.dbline 880
; 			  if (roomtype1 != roomtype){
	lds R2,_roomtype
	lds R3,_roomtype1
	cp R3,R2
	breq L508
X267:
	.dbline 880
	.dbline 881
; 			  	 roomtype = roomtype1;
	mov R2,R3
	sts _roomtype,R2
	.dbline 882
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 883
; 				 }
L508:
	.dbline 884
;               if (samplerate1 != samplerate){
	lds R2,_samplerate
	lds R3,_samplerate1
	cp R3,R2
	breq L510
X268:
	.dbline 884
	.dbline 885
; 			  	 samplerate = samplerate1;
	mov R2,R3
	sts _samplerate,R2
	.dbline 886
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 887
; 				 }
L510:
	.dbline 889
; 			  
; 			  if (bitdepth1 != bitdepth){
	lds R2,_bitdepth
	lds R3,_bitdepth1
	cp R3,R2
	breq L512
X269:
	.dbline 889
	.dbline 890
; 			  	 bitdepth = bitdepth1;
	mov R2,R3
	sts _bitdepth,R2
	.dbline 891
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 892
; 				 }	 	
L512:
	.dbline 894
; 			  
; 			  if (copyright1 != copyright){
	lds R2,_copyright
	lds R3,_copyright1
	cp R3,R2
	breq L514
X270:
	.dbline 894
	.dbline 895
; 			  	 copyright = copyright1;
	mov R2,R3
	sts _copyright,R2
	.dbline 896
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 897
; 				 }
L514:
	.dbline 899
; 				
; 			  if (originalbitstream1 != originalbitstream){
	lds R2,_originalbitstream
	lds R3,_originalbitstream1
	cp R3,R2
	breq L519
X271:
	.dbline 899
	.dbline 900
; 			  	 originalbitstream = originalbitstream1;
	mov R2,R3
	sts _originalbitstream,R2
	.dbline 901
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 902
; 				 }
	xjmp L519
L518:
	.dbline 904
; 				 	 			 
; 			  while (i < RX_BUFFER){
	.dbline 905
; 			 	   rx_buffer[i] = 0;
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 906
; 				   i++;
	inc R20
	.dbline 907
; 				   }
L519:
	.dbline 904
	cpi R20,19
	brlo L518
X272:
	.dbline 908
; 			  }
	xjmp L385
L386:
	.dbline 910
; 	   
; 	   else if ((rx_buffer[0] == chA) && (rx_buffer[2] == chB) && (rx_buffer[4] == chI)){  
	lds R24,_rx_buffer
	cpi R24,65
	breq X294
	xjmp L521
X294:
X273:
	lds R24,_rx_buffer+2
	cpi R24,66
	brne L521
X274:
	lds R24,_rx_buffer+4
	cpi R24,73
	brne L521
X275:
	.dbline 910
	.dbline 911
; 		   	  format1 = rx_buffer[1];
	lds R2,_rx_buffer+1
	sts _format1,R2
	.dbline 912
; 			  configuration1 = rx_buffer[3];
	lds R2,_rx_buffer+3
	sts _configuration1,R2
	.dbline 913
; 			  reference_lock = rx_buffer[5] - 0x30;
	lds R24,_rx_buffer+5
	subi R24,48
	sts _reference_lock,R24
	.dbline 914
; 			  if (format1 != format){
	lds R2,_format
	lds R3,_format1
	cp R3,R2
	breq L528
X276:
	.dbline 914
	.dbline 915
; 			  	 format = format1;
	mov R2,R3
	sts _format,R2
	.dbline 916
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 917
; 				 }
L528:
	.dbline 918
; 			  if (configuration1 != configuration){
	lds R2,_configuration
	lds R3,_configuration1
	cp R3,R2
	breq L533
X277:
	.dbline 918
	.dbline 919
; 			  	 configuration = configuration1;
	mov R2,R3
	sts _configuration,R2
	.dbline 920
; 				 refresh = YES;
	ldi R24,1
	sts _refresh,R24
	.dbline 921
; 			  	 }
	xjmp L533
L532:
	.dbline 923
; 			  
; 			  while (i < RX_BUFFER){
	.dbline 924
; 			 	   rx_buffer[i] = 0;
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 925
; 				   i++;
	inc R20
	.dbline 926
; 				   }
L533:
	.dbline 923
	cpi R20,19
	brlo L532
X278:
	.dbline 927
; 			  }
	xjmp L385
L521:
	.dbline 947
; 			  
; 	   /*else if ((rx_buffer[0] == chA) && (rx_buffer[2] == chB) && (rx_buffer[4] == chC)){  
; 		   	  format1 = rx_buffer[1];
; 			  configuration1 = rx_buffer[3];
; 			  dialnorm1 = rx_buffer[6];
; 			  if (format1 != format){
; 			  	 format = format1;
; 				 refresh = YES;
; 				 }
; 			  if ((command3 == rx_buffer[5]) && (dialnorm1 != dialnorm)){ // command3 is the program number
; 			  	 dialnorm = dialnorm1;
; 				 refresh = YES;
; 			  	 }
; 			  if (configuration1 != configuration){
; 			  	 configuration = configuration1;
; 				 refresh = YES;
; 			  	 }
; 			  }*/
; 	    
; 		else{
	.dbline 948
; 			 uart_received_POUND0 = NO;
	clr R2
	sts _uart_received_POUND0,R2
	.dbline 949
; 	   		 uart_received_DOLLAR0 = NO;
	sts _uart_received_DOLLAR0,R2
	.dbline 950
; 	   		 uart_sort_data0 = NO;
	sts _uart_sort_data0,R2
	.dbline 951
; 			 rx_index_temp0 = 0;
	sts _rx_index_temp0,R2
	xjmp L536
L535:
	.dbline 952
; 	    	 while (i < RX_BUFFER){
	.dbline 953
; 			 	   rx_buffer[i] = 0;
	ldi R24,<_rx_buffer
	ldi R25,>_rx_buffer
	mov R30,R20
	clr R31
	add R30,R24
	adc R31,R25
	clr R2
	std z+0,R2
	.dbline 954
; 				   i++;
	inc R20
	.dbline 955
; 				   }
L536:
	.dbline 952
	cpi R20,19
	brlo L535
X279:
	.dbline 956
; 			 }
	.dbline 957
; 		}
	xjmp L385
L384:
	.dbline 959
; 		
; 	  else if (uart_received_POUND0 != YES){
	lds R24,_uart_received_POUND0
	cpi R24,1
	breq L538
X280:
	.dbline 959
	.dbline 960
; 	   uart_received_POUND0 = NO;
	clr R2
	sts _uart_received_POUND0,R2
	.dbline 961
; 	   uart_received_DOLLAR0 = NO;
	sts _uart_received_DOLLAR0,R2
	.dbline 962
; 	   uart_sort_data0 = NO;
	sts _uart_sort_data0,R2
	.dbline 963
; 	   rx_index_temp0 = 0;
	sts _rx_index_temp0,R2
	.dbline 964
; 	   }
L538:
L385:
	.dbline 965
; 	}
L369:
	.dbline -2
L367:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r index2 10 c
	.dbsym r i 20 c
	.dbsym r data_buffer 16 pc
	.dbend
	.dbfunc e UART0_com_check _UART0_com_check fV
	.even
_UART0_com_check::
	.dbline -1
	.dbline 969
; }
; /***************************************************************/
; void UART0_com_check(void)
; {
	.dbline 970
;  	if (com_counter0 != Communication_Counter)
	lds R24,_com_counter0
	lds R25,_com_counter0+1
	cpi R24,112
	ldi R30,23
	cpc R25,R30
	breq L541
X295:
	.dbline 971
; 	   com_counter0++;
	adiw R24,1
	sts _com_counter0+1,R25
	sts _com_counter0,R24
	xjmp L542
L541:
	.dbline 972
; 	else{
	.dbline 973
; 	   com_counter0 = 0;	   //start the com counter
	clr R2
	clr R3
	sts _com_counter0+1,R3
	sts _com_counter0,R2
	.dbline 974
; 	   information_refresh = YES;
	ldi R24,1
	sts _information_refresh,R24
	.dbline 977
; 	   //uart_tx_data0 = 0;
; 	   //uart_received_DOLLAR0 = YES;
; 	   SIEMENS8_lcd_display(no_com0);
	ldi R16,<_no_com0
	ldi R17,>_no_com0
	xcall _SIEMENS8_lcd_display
	.dbline 978
; 	   }
L542:
	.dbline -2
L540:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART1_transmit_counter _UART1_transmit_counter fV
	.even
_UART1_transmit_counter::
	.dbline -1
	.dbline 983
; } 
; 
; /***************************************************************/
; void UART1_transmit_counter(void)
; {
	.dbline 984
;  if (data_available1 == YES){
	lds R24,_data_available1
	cpi R24,1
	breq X305
	xjmp L544
X305:
X296:
	.dbline 984
	.dbline 985
;  	if (transmit_counter1 != Transmit_Counter)
	lds R24,_transmit_counter1
	lds R25,_transmit_counter1+1
	cpi R24,25
	ldi R30,0
	cpc R25,R30
	breq L546
X297:
	.dbline 986
; 	   transmit_counter1++;
	adiw R24,1
	sts _transmit_counter1+1,R25
	sts _transmit_counter1,R24
	xjmp L547
L546:
	.dbline 987
; 	else{
	.dbline 988
; 	   transmit_counter1 = 0;	   //start the transmit counter
	clr R2
	clr R3
	sts _transmit_counter1+1,R3
	sts _transmit_counter1,R2
	.dbline 989
; 	   com_counter1 = 0;
	sts _com_counter1+1,R3
	sts _com_counter1,R2
	.dbline 990
; 	   if (uart_byte1 == 0){
	lds R2,_uart_byte1
	tst R2
	brne L548
X298:
	.dbline 990
	.dbline 992
; 	   	  //PORTD |= 0x10; 	   	   // turn on transmit mode
; 	   	  UART1_transmit(sdi_data_out1);
	lds R16,_sdi_data_out1
	xcall _UART1_transmit
	.dbline 993
; 		  uart_byte1 = 1;
	ldi R24,1
	sts _uart_byte1,R24
	.dbline 994
; 		  }
	xjmp L549
L548:
	.dbline 996
; 	   
; 	   else if (uart_byte1 == 1){
	lds R24,_uart_byte1
	cpi R24,1
	brne L550
X299:
	.dbline 996
	.dbline 997
; 	   	  if (sdi_check == 0)
	lds R2,_sdi_check
	tst R2
	brne L552
X300:
	.dbline 998
; 		  	 UART1_transmit(SDI_BOARD_AVAILABLE);
	ldi R16,8
	xcall _UART1_transmit
	xjmp L553
L552:
	.dbline 1000
; 		  else
; 		  	 UART1_transmit(sdi_data_out2);
	lds R16,_sdi_data_out2
	xcall _UART1_transmit
L553:
	.dbline 1007
; 		  
; 		  //while ((UCSR1A & 0x20) == 0)	  // UDRE0 is bit 5, buffer is empty?
; 		  //		;
; 		  
; 		  //wait_ms(15);
; 		  //PORTD &= ~0x10; 	   	   // turn off transmit mode
; 	      uart_byte1 = 0;
	clr R2
	sts _uart_byte1,R2
	.dbline 1008
; 		  data_available1 = NO;
	sts _data_available1,R2
	.dbline 1010
; 		  
; 		  if (sdi_check == 0){
	lds R2,_sdi_check
	tst R2
	brne L554
X301:
	.dbline 1010
	.dbline 1011
; 		  	 sdi_check_counter++;
	lds R24,_sdi_check_counter
	subi R24,255    ; addi 1
	sts _sdi_check_counter,R24
	.dbline 1012
; 		  	 if (sdi_check_counter == 10){
	cpi R24,10
	brne L556
X302:
	.dbline 1012
	.dbline 1013
; 			 	sdi_check = 1;
	ldi R24,1
	sts _sdi_check,R24
	.dbline 1014
; 				if (analog_available == YES)
	lds R24,_analog_available
	cpi R24,1
	brne L558
X303:
	.dbline 1015
; 				   audio_source_max = ANALOG;
	ldi R24,3
	sts _audio_source_max,R24
	xjmp L559
L558:
	.dbline 1017
; 				else
; 					audio_source_max = AES110;
	ldi R24,2
	sts _audio_source_max,R24
L559:
	.dbline 1018
; 				uart_byte1 = 3;
	ldi R24,3
	sts _uart_byte1,R24
	.dbline 1019
; 				sdi_available = NO;
	clr R2
	sts _sdi_available,R2
	.dbline 1020
; 				if (source > AES110)
	ldi R24,2
	lds R2,_source
	cp R24,R2
	brsh L560
X304:
	.dbline 1021
; 				   source = AES75;
	ldi R24,1
	sts _source,R24
L560:
	.dbline 1022
; 				}	
L556:
	.dbline 1023
; 		  	 }
L554:
	.dbline 1024
; 		  }
L550:
L549:
	.dbline 1026
; 
; 		}
L547:
	.dbline 1027
; 	}
L544:
	.dbline -2
L543:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART1_receive _UART1_receive fc
;          dummy -> R12
;              i -> R10
	.even
_UART1_receive::
	st -y,R10
	st -y,R12
	.dbline -1
	.dbline 1031
; }
; /****************************************************************/
; unsigned char UART1_receive(void)
; {
	.dbline 1036
;  unsigned char i;
;  unsigned char dummy;
;  
; 	/* wait for data to be recieved */
; 	if ((UCSR1A & 0x80) != 0){	//RXC0 is bit 7
	lds R2,155
	sbrs R2,7
	rjmp L563
X306:
	.dbline 1036
	.dbline 1038
; 		/* get and return received data from buffer */
; 		if ((UCSR1A & 0x1C) == 0){ //Checking for Parity, Framing and Buffer Errors
	lds R24,155
	andi R24,28
	brne L565
X307:
	.dbline 1038
	.dbline 1039
; 		   i = UDR1;
	lds R10,156
	.dbline 1040
; 		   uart_received1++;
	lds R24,_uart_received1
	subi R24,255    ; addi 1
	sts _uart_received1,R24
	.dbline 1042
; 		   //SIEMENS8_lcd_display(com_good);
; 		   com_counter1 = 0;
	clr R2
	clr R3
	sts _com_counter1+1,R3
	sts _com_counter1,R2
	.dbline 1043
; 		   }
	xjmp L566
L565:
	.dbline 1044
; 		else{
	.dbline 1045
; 			dummy = UDR1;
	lds R12,156
	.dbline 1047
; 			//SIEMENS8_lcd_display(error);
; 			UART1_RX_RESET();			//restart UART0 receiver
	xcall _UART1_RX_RESET
	.dbline 1048
; 			}
L566:
	.dbline 1049
; 	}
L563:
	.dbline 1050
;  return i;
	mov R16,R10
	.dbline -2
L562:
	.dbline 0 ; func end
	ld R12,y+
	ld R10,y+
	ret
	.dbsym r dummy 12 c
	.dbsym r i 10 c
	.dbend
	.dbfunc e UART1_transmit _UART1_transmit fV
;           data -> R16
	.even
_UART1_transmit::
	.dbline -1
	.dbline 1054
; }
; /****************************************************************/
; void UART1_transmit(unsigned char data)
; {
	.dbline 1055
;  if ((UCSR1A & 0x20) != 0){	  // UDRE0 is bit 5, buffer is empty?
	lds R2,155
	sbrs R2,5
	rjmp L568
X308:
	.dbline 1055
	.dbline 1056
; 	UDR1 = data;
	sts 156,R16
	.dbline 1058
; 	//uart_tx_data1++;
; 	}
L568:
	.dbline -2
L567:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 c
	.dbend
	.dbfunc e UART1_RX_RESET _UART1_RX_RESET fV
	.even
_UART1_RX_RESET::
	.dbline -1
	.dbline 1062
; }
; /****************************************************************/
; void UART1_RX_RESET(void)
; {
	.dbline 1063
;  UCSR1B &= ~0x10;			//disable RXEN
	lds R24,154
	andi R24,239
	sts 154,R24
	.dbline 1064
;  wait_ms(500);
	ldi R16,500
	ldi R17,1
	xcall _wait_ms
	.dbline 1065
;  UCSR1B |= 0x10;			//enable RXEN
	lds R24,154
	ori R24,16
	sts 154,R24
	.dbline -2
L570:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e UART1_translate _UART1_translate fV
;          data1 -> R16
	.even
_UART1_translate::
	st -y,R20
	.dbline -1
	.dbline 1069
; }		
; /*************************************************************/
; void UART1_translate(unsigned char data1)
; {
	.dbline 1070
;  if ((data_available1 == NO) && (sdi_check == 0)){
	lds R2,_data_available1
	tst R2
	brne L572
X309:
	lds R2,_sdi_check
	tst R2
	brne L572
X310:
	.dbline 1070
	.dbline 1071
;   	if (uart_received1 != 0){
	lds R2,_uart_received1
	tst R2
	brne X509
	xjmp L573
X509:
X311:
	.dbline 1071
	.dbline 1072
;  	   data_available1 = YES;
	ldi R24,1
	sts _data_available1,R24
	.dbline 1073
; 	   uart_received1 = 0;
	clr R2
	sts _uart_received1,R2
	.dbline 1075
; 
;    	   if ((data1 & 0xE0) != 0){
	mov R24,R16
	andi R24,224
	brne X510
	xjmp L573
X510:
X312:
	.dbline 1075
	.dbline 1076
; 		 sdi_check = 1;	 // sdi board is available
	ldi R24,1
	sts _sdi_check,R24
	.dbline 1078
; //Ali-Rem  		 audio_source_max = SDI34;
;  		 audio_source_max = SDI78; //Ali-Add
	ldi R24,7
	sts _audio_source_max,R24
	.dbline 1079
; 		 sdi_available = YES;
	ldi R24,1
	sts _sdi_available,R24
	.dbline 1080
; 		 }
	.dbline 1081
; 	   }
	.dbline 1082
;     }
	xjmp L573
L572:
	.dbline 1084
;  
;   else if (uart_received1 != 0){
	lds R2,_uart_received1
	tst R2
	brne X511
	xjmp L578
X511:
X313:
	.dbline 1084
	.dbline 1085
;       data_available1 = YES;
	ldi R24,1
	sts _data_available1,R24
	.dbline 1086
; 	  uart_received1 = 0;
	clr R2
	sts _uart_received1,R2
	.dbline 1088
; 	  
; 	  if ((data1 & BIT6) == 0){
	sbrc R16,6
	rjmp L580
X314:
	.dbline 1088
	.dbline 1089
; 	   	 if (HD_SD == SD)
	lds R24,_HD_SD
	cpi R24,1
	brne L582
X315:
	.dbline 1090
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
L582:
	.dbline 1091
; 		 HD_SD = HD;
	clr R2
	sts _HD_SD,R2
	.dbline 1092
; 		 }
	xjmp L581
L580:
	.dbline 1093
; 	  else{
	.dbline 1094
; 	   	 if (HD_SD == HD)
	lds R2,_HD_SD
	tst R2
	brne L584
X316:
	.dbline 1095
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
L584:
	.dbline 1096
; 		 HD_SD = SD;
	ldi R24,1
	sts _HD_SD,R24
	.dbline 1097
; 		 }
L581:
	.dbline 1099
; 	   
; 	  if ((data1 & SDI_CARRIER_MASK) == 0){
	sbrc R16,1
	rjmp L586
X317:
	.dbline 1099
	.dbline 1100
; 	   	 if (sdi_carrier_lock == NO)
	lds R2,_sdi_carrier_lock
	tst R2
	brne L588
X318:
	.dbline 1101
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
L588:
	.dbline 1102
; 		 sdi_carrier_lock = YES;
	ldi R24,1
	sts _sdi_carrier_lock,R24
	.dbline 1103
; 		 }
	xjmp L587
L586:
	.dbline 1104
; 	  else{
	.dbline 1105
; 	   	 if (sdi_carrier_lock == YES)
	lds R24,_sdi_carrier_lock
	cpi R24,1
	brne L590
X319:
	.dbline 1106
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
L590:
	.dbline 1107
; 		 sdi_carrier_lock = NO;
	clr R2
	sts _sdi_carrier_lock,R2
	.dbline 1108
; 		 }
L587:
	.dbline 1110
; 	   
; 	  if ((data1 & SDI_AUDIO_MASK) == 0){
	sbrc R16,0
	rjmp L592
X320:
	.dbline 1110
	.dbline 1111
; 	  	 if (sdi_audio_lock == NO)
	lds R2,_sdi_audio_lock
	tst R2
	brne L594
X321:
	.dbline 1112
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
L594:
	.dbline 1113
; 	   	 sdi_audio_lock = YES;
	ldi R24,1
	sts _sdi_audio_lock,R24
	.dbline 1114
; 		 }
	xjmp L579
L592:
	.dbline 1115
; 	  else{
	.dbline 1116
; 	   	 if (sdi_audio_lock == YES)
	lds R24,_sdi_audio_lock
	cpi R24,1
	brne L596
X322:
	.dbline 1117
; 		 	refresh = YES;
	ldi R24,1
	sts _refresh,R24
L596:
	.dbline 1118
; 		 sdi_audio_lock = NO;
	clr R2
	sts _sdi_audio_lock,R2
	.dbline 1119
; 	   	 }
	.dbline 1120
;    	  }
	xjmp L579
L578:
	.dbline 1122
; 
;  else{
	.dbline 1123
;  	sdi_data_out2 = 0x70; 
	ldi R24,112
	sts _sdi_data_out2,R24
	.dbline 1124
; 	if (sdi_check != 0){
	lds R2,_sdi_check
	tst R2
	brne X512
	xjmp L598
X512:
X323:
	.dbline 1124
	.dbline 1125
;        if (mode == MODE2){
	lds R24,_mode
	cpi R24,2
	breq X513
	xjmp L600
X513:
X324:
	.dbline 1125
	.dbline 1126
; 	      if ((source == SDI12) && (input_number == NO1))
	lds R24,_source
	cpi R24,4
	brne L602
X325:
	lds R24,_input_number
	cpi R24,49
	brne L602
X326:
	.dbline 1127
; 	   	  	 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L599
L602:
	.dbline 1128
; 	      else if ((source == SDI12) && (input_number == NO2))
	lds R24,_source
	cpi R24,4
	brne L604
X327:
	lds R24,_input_number
	cpi R24,50
	brne L604
X328:
	.dbline 1129
; 	   	  	 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L599
L604:
	.dbline 1130
; 	   	  else if ((source == SDI12) && (input_number == NO3))
	lds R24,_source
	cpi R24,4
	brne L606
X329:
	lds R24,_input_number
	cpi R24,51
	brne L606
X330:
	.dbline 1132
; 	   	  	 //sdi_data_out1 = 0xF0 | SDI_SOURCE3;
; 	   	  	 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L599
L606:
	.dbline 1134
; 			 
; 	   	  else if ((source == SDI12) && (input_number == NO4))
	lds R24,_source
	cpi R24,4
	brne L608
X331:
	lds R24,_input_number
	cpi R24,52
	brne L608
X332:
	.dbline 1136
; 	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE3;
; 	   	  	 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L599
L608:
	.dbline 1139
; 			 
; 	   
; 	   	  else if ((source == SDI34) && (input_number == NO1))
	lds R24,_source
	cpi R24,5
	brne L610
X333:
	lds R24,_input_number
	cpi R24,49
	brne L610
X334:
	.dbline 1140
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L599
L610:
	.dbline 1141
; 	   	  else if ((source == SDI34) && (input_number == NO2))
	lds R24,_source
	cpi R24,5
	brne L612
X335:
	lds R24,_input_number
	cpi R24,50
	brne L612
X336:
	.dbline 1142
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L599
L612:
	.dbline 1143
; 	   	  else if ((source == SDI34) && (input_number == NO3))
	lds R24,_source
	cpi R24,5
	brne L614
X337:
	lds R24,_input_number
	cpi R24,51
	brne L614
X338:
	.dbline 1145
; 	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE7;
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L599
L614:
	.dbline 1147
; 			 
; 	   	  else if ((source == SDI34) && (input_number == NO4))
	lds R24,_source
	cpi R24,5
	brne L616
X339:
	lds R24,_input_number
	cpi R24,52
	brne L616
X340:
	.dbline 1149
; 	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE7;
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L599
L616:
	.dbline 1151
; //Ali-Add Start			 
; 	   	  else if ((source == SDI56) && (input_number == NO1))
	lds R24,_source
	cpi R24,6
	brne L618
X341:
	lds R24,_input_number
	cpi R24,49
	brne L618
X342:
	.dbline 1152
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L599
L618:
	.dbline 1153
; 	   	  else if ((source == SDI56) && (input_number == NO2))
	lds R24,_source
	cpi R24,6
	brne L620
X343:
	lds R24,_input_number
	cpi R24,50
	brne L620
X344:
	.dbline 1154
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L599
L620:
	.dbline 1155
; 	   	  else if ((source == SDI56) && (input_number == NO3))
	lds R24,_source
	cpi R24,6
	brne L622
X345:
	lds R24,_input_number
	cpi R24,51
	brne L622
X346:
	.dbline 1156
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L599
L622:
	.dbline 1157
; 	   	  else if ((source == SDI56) && (input_number == NO4))
	lds R24,_source
	cpi R24,6
	brne L624
X347:
	lds R24,_input_number
	cpi R24,52
	brne L624
X348:
	.dbline 1158
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L599
L624:
	.dbline 1160
; 
; 	   	  else if ((source == SDI78) && (input_number == NO1))
	lds R24,_source
	cpi R24,7
	brne L626
X349:
	lds R24,_input_number
	cpi R24,49
	brne L626
X350:
	.dbline 1161
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	xjmp L599
L626:
	.dbline 1162
; 	   	  else if ((source == SDI78) && (input_number == NO2))
	lds R24,_source
	cpi R24,7
	brne L628
X351:
	lds R24,_input_number
	cpi R24,50
	brne L628
X352:
	.dbline 1163
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	xjmp L599
L628:
	.dbline 1164
; 	   	  else if ((source == SDI78) && (input_number == NO3))
	lds R24,_source
	cpi R24,7
	brne L630
X353:
	lds R24,_input_number
	cpi R24,51
	brne L630
X354:
	.dbline 1165
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	xjmp L599
L630:
	.dbline 1166
; 	   	  else if ((source == SDI78) && (input_number == NO4))
	lds R24,_source
	cpi R24,7
	breq X514
	xjmp L599
X514:
X355:
	lds R24,_input_number
	cpi R24,52
	breq X515
	xjmp L599
X515:
X356:
	.dbline 1167
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	.dbline 1169
; //Ali-Add End */			 
; 		  }
	xjmp L599
L600:
	.dbline 1171
; 		  
; 	   else if ((mode == MODE1) && (source == ASSIGNS)){
	lds R24,_mode
	cpi R24,1
	breq X516
	xjmp L634
X516:
X357:
	lds R2,_source
	tst R2
	breq X517
	xjmp L634
X517:
X358:
	.dbline 1171
	.dbline 1172
; 	   	  if ((assign_source == SDI12) && (assign_input == NO1))
	lds R24,_assign_source
	cpi R24,4
	brne L636
X359:
	lds R24,_assign_input
	cpi R24,49
	brne L636
X360:
	.dbline 1173
; 	   	  	 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L599
L636:
	.dbline 1174
; 	      else if ((assign_source == SDI12) && (assign_input == NO2))
	lds R24,_assign_source
	cpi R24,4
	brne L638
X361:
	lds R24,_assign_input
	cpi R24,50
	brne L638
X362:
	.dbline 1175
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L599
L638:
	.dbline 1176
; 	   	  else if ((assign_source == SDI12) && (assign_input == NO3))
	lds R24,_assign_source
	cpi R24,4
	brne L640
X363:
	lds R24,_assign_input
	cpi R24,51
	brne L640
X364:
	.dbline 1177
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L599
L640:
	.dbline 1178
; 	   	  else if ((assign_source == SDI12) && (assign_input == NO4))
	lds R24,_assign_source
	cpi R24,4
	brne L642
X365:
	lds R24,_assign_input
	cpi R24,52
	brne L642
X366:
	.dbline 1179
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L599
L642:
	.dbline 1181
; 	   
; 	   	  else if ((assign_source == SDI34) && (assign_input == NO1))
	lds R24,_assign_source
	cpi R24,5
	brne L644
X367:
	lds R24,_assign_input
	cpi R24,49
	brne L644
X368:
	.dbline 1182
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L599
L644:
	.dbline 1183
; 	   	  else if ((assign_source == SDI34) && (assign_input == NO2))
	lds R24,_assign_source
	cpi R24,5
	brne L646
X369:
	lds R24,_assign_input
	cpi R24,50
	brne L646
X370:
	.dbline 1184
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L599
L646:
	.dbline 1185
; 	   	  else if ((assign_source == SDI34) && (assign_input == NO3))
	lds R24,_assign_source
	cpi R24,5
	brne L648
X371:
	lds R24,_assign_input
	cpi R24,51
	brne L648
X372:
	.dbline 1186
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L599
L648:
	.dbline 1187
; 	   	  else if ((assign_source == SDI34) && (assign_input == NO4))
	lds R24,_assign_source
	cpi R24,5
	brne L650
X373:
	lds R24,_assign_input
	cpi R24,52
	brne L650
X374:
	.dbline 1188
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L599
L650:
	.dbline 1190
; //Ali-Add Start
; 	   	  else if ((assign_source == SDI56) && (assign_input == NO1))
	lds R24,_assign_source
	cpi R24,6
	brne L652
X375:
	lds R24,_assign_input
	cpi R24,49
	brne L652
X376:
	.dbline 1191
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L599
L652:
	.dbline 1192
; 	   	  else if ((assign_source == SDI56) && (assign_input == NO2))
	lds R24,_assign_source
	cpi R24,6
	brne L654
X377:
	lds R24,_assign_input
	cpi R24,50
	brne L654
X378:
	.dbline 1193
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L599
L654:
	.dbline 1194
; 	   	  else if ((assign_source == SDI56) && (assign_input == NO3))
	lds R24,_assign_source
	cpi R24,6
	brne L656
X379:
	lds R24,_assign_input
	cpi R24,51
	brne L656
X380:
	.dbline 1195
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L599
L656:
	.dbline 1196
; 	   	  else if ((assign_source == SDI56) && (assign_input == NO4))
	lds R24,_assign_source
	cpi R24,6
	brne L658
X381:
	lds R24,_assign_input
	cpi R24,52
	brne L658
X382:
	.dbline 1197
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L599
L658:
	.dbline 1199
; 
; 	   	  else if ((assign_source == SDI78) && (assign_input == NO1))
	lds R24,_assign_source
	cpi R24,7
	brne L660
X383:
	lds R24,_assign_input
	cpi R24,49
	brne L660
X384:
	.dbline 1200
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	xjmp L599
L660:
	.dbline 1201
; 	   	  else if ((assign_source == SDI78) && (assign_input == NO2))
	lds R24,_assign_source
	cpi R24,7
	brne L662
X385:
	lds R24,_assign_input
	cpi R24,50
	brne L662
X386:
	.dbline 1202
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	xjmp L599
L662:
	.dbline 1203
; 	   	  else if ((assign_source == SDI78) && (assign_input == NO3))
	lds R24,_assign_source
	cpi R24,7
	brne L664
X387:
	lds R24,_assign_input
	cpi R24,51
	brne L664
X388:
	.dbline 1204
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	xjmp L599
L664:
	.dbline 1205
; 	   	  else if ((assign_source == SDI78) && (assign_input == NO4))
	lds R24,_assign_source
	cpi R24,7
	breq X518
	xjmp L599
X518:
X389:
	lds R24,_assign_input
	cpi R24,52
	breq X519
	xjmp L599
X519:
X390:
	.dbline 1206
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	.dbline 1208
; //Ali-Add End */			 
; 		  }
	xjmp L599
L634:
	.dbline 1211
; 		  
; //Ali-Rem	   else if ((mode == MODE5) && ((source == SET1_SDI12) || (source == SET1_SDI34))){
; 	   else if ((mode == MODE5) && ((source == SET1_SDI12) || (source == SET1_SDI34) || (source == SET1_SDI56) || (source == SET1_SDI78))){ //Ali-Add
	lds R24,_mode
	cpi R24,5
	breq X520
	xjmp L668
X520:
X391:
	lds R2,_source
	mov R24,R2
	cpi R24,13
	breq L672
X392:
	cpi R24,14
	breq L672
X393:
	cpi R24,15
	breq L672
X394:
	cpi R24,16
	breq X521
	xjmp L668
X521:
X395:
L672:
	.dbline 1211
	.dbline 1212
; 	      if ((source == SET1_SDI12) && (input_number == NO1))
	lds R24,_source
	cpi R24,13
	brne L673
X396:
	lds R24,_input_number
	cpi R24,49
	brne L673
X397:
	.dbline 1213
; 	   	  	 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L599
L673:
	.dbline 1214
; 	      else if ((source == SET1_SDI12) && (input_number == NO2))
	lds R24,_source
	cpi R24,13
	brne L675
X398:
	lds R24,_input_number
	cpi R24,50
	brne L675
X399:
	.dbline 1215
; 	   	  	 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L599
L675:
	.dbline 1216
; 	   	  else if ((source == SET1_SDI12) && (input_number == NO3))
	lds R24,_source
	cpi R24,13
	brne L677
X400:
	lds R24,_input_number
	cpi R24,51
	brne L677
X401:
	.dbline 1218
; 	   	  	 //sdi_data_out1 = 0xF0 | SDI_SOURCE3;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L599
L677:
	.dbline 1220
; 			 
; 	   	  else if ((source == SET1_SDI12) && (input_number == NO4))
	lds R24,_source
	cpi R24,13
	brne L679
X402:
	lds R24,_input_number
	cpi R24,52
	brne L679
X403:
	.dbline 1222
; 	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE3;
; 	   		 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L599
L679:
	.dbline 1224
; 			 
; 	   	  else if ((source == SET1_SDI34) && (input_number == NO1))
	lds R24,_source
	cpi R24,14
	brne L681
X404:
	lds R24,_input_number
	cpi R24,49
	brne L681
X405:
	.dbline 1225
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L599
L681:
	.dbline 1226
; 	   	  else if ((source == SET1_SDI34) && (input_number == NO2))
	lds R24,_source
	cpi R24,14
	brne L683
X406:
	lds R24,_input_number
	cpi R24,50
	brne L683
X407:
	.dbline 1227
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L599
L683:
	.dbline 1228
; 	   	  else if ((source == SET1_SDI34) && (input_number == NO3))
	lds R24,_source
	cpi R24,14
	brne L685
X408:
	lds R24,_input_number
	cpi R24,51
	brne L685
X409:
	.dbline 1230
; 	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE7;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L599
L685:
	.dbline 1231
; 	   	  else if ((source == SET1_SDI34) && (input_number == NO4))
	lds R24,_source
	cpi R24,14
	brne L687
X410:
	lds R24,_input_number
	cpi R24,52
	brne L687
X411:
	.dbline 1233
; 	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE7;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L599
L687:
	.dbline 1235
; //Ali-Add Start			 
; 	   	  else if ((source == SET1_SDI56) && (input_number == NO1))
	lds R24,_source
	cpi R24,15
	brne L689
X412:
	lds R24,_input_number
	cpi R24,49
	brne L689
X413:
	.dbline 1236
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L599
L689:
	.dbline 1237
; 	   	  else if ((source == SET1_SDI56) && (input_number == NO2))
	lds R24,_source
	cpi R24,15
	brne L691
X414:
	lds R24,_input_number
	cpi R24,50
	brne L691
X415:
	.dbline 1238
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L599
L691:
	.dbline 1239
; 	   	  else if ((source == SET1_SDI56) && (input_number == NO3))
	lds R24,_source
	cpi R24,15
	brne L693
X416:
	lds R24,_input_number
	cpi R24,51
	brne L693
X417:
	.dbline 1240
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L599
L693:
	.dbline 1241
; 	   	  else if ((source == SET1_SDI56) && (input_number == NO4))
	lds R24,_source
	cpi R24,15
	brne L695
X418:
	lds R24,_input_number
	cpi R24,52
	brne L695
X419:
	.dbline 1242
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L599
L695:
	.dbline 1244
; 
; 	   	  else if ((source == SET1_SDI78) && (input_number == NO1))
	lds R24,_source
	cpi R24,16
	brne L697
X420:
	lds R24,_input_number
	cpi R24,49
	brne L697
X421:
	.dbline 1245
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	xjmp L599
L697:
	.dbline 1246
; 	   	  else if ((source == SET1_SDI78) && (input_number == NO2))
	lds R24,_source
	cpi R24,16
	brne L699
X422:
	lds R24,_input_number
	cpi R24,50
	brne L699
X423:
	.dbline 1247
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	xjmp L599
L699:
	.dbline 1248
; 	   	  else if ((source == SET1_SDI78) && (input_number == NO3))
	lds R24,_source
	cpi R24,16
	brne L701
X424:
	lds R24,_input_number
	cpi R24,51
	brne L701
X425:
	.dbline 1249
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	xjmp L599
L701:
	.dbline 1250
; 	   	  else if ((source == SET1_SDI78) && (input_number == NO4))
	lds R24,_source
	cpi R24,16
	breq X522
	xjmp L599
X522:
X426:
	lds R24,_input_number
	cpi R24,52
	breq X523
	xjmp L599
X523:
X427:
	.dbline 1251
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	.dbline 1253
; //Ali-Add End */
; 		  }
	xjmp L599
L668:
	.dbline 1254
; 	   else if (mode == MODE5){
	lds R24,_mode
	cpi R24,5
	breq X524
	xjmp L705
X524:
X428:
	.dbline 1254
	.dbline 1255
; 	   	  if (((source == SET2_SDI12) || (source == SET3_SDI12)) && (input_number == NO1))
	lds R2,_source
	mov R24,R2
	cpi R24,20
	breq L709
X429:
	cpi R24,27
	brne L707
X430:
L709:
	lds R24,_input_number
	cpi R24,49
	brne L707
X431:
	.dbline 1256
; 	   	  	 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L599
L707:
	.dbline 1257
; 	      else if (((source == SET2_SDI12) || (source == SET3_SDI12)) && (input_number == NO2))
	lds R20,_source
	cpi R20,20
	breq L712
X432:
	cpi R20,27
	brne L710
X433:
L712:
	lds R24,_input_number
	cpi R24,50
	brne L710
X434:
	.dbline 1259
; 	   	  	 //sdi_data_out1 = 0xF0 | SDI_SOURCE2;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L599
L710:
	.dbline 1260
; 	   	  else if (((source == SET2_SDI12) || (source == SET3_SDI12)) && (input_number == NO3))
	lds R20,_source
	cpi R20,20
	breq L715
X435:
	cpi R20,27
	brne L713
X436:
L715:
	lds R24,_input_number
	cpi R24,51
	brne L713
X437:
	.dbline 1262
; 	   	  	 //sdi_data_out1 = 0xF0 | SDI_SOURCE3;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L599
L713:
	.dbline 1263
; 	   	  else if (((source == SET2_SDI12) || (source == SET3_SDI12)) && (input_number == NO4))
	lds R20,_source
	cpi R20,20
	breq L718
X438:
	cpi R20,27
	brne L716
X439:
L718:
	lds R24,_input_number
	cpi R24,52
	brne L716
X440:
	.dbline 1265
; 	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE4;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L599
L716:
	.dbline 1267
; 	   
; 	   	  else if (((source == SET2_SDI34) || (source == SET3_SDI34)) && (input_number == NO1))
	lds R20,_source
	cpi R20,21
	breq L721
X441:
	cpi R20,28
	brne L719
X442:
L721:
	lds R24,_input_number
	cpi R24,49
	brne L719
X443:
	.dbline 1268
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L599
L719:
	.dbline 1269
; 	   	  else if (((source == SET2_SDI34) || (source == SET3_SDI34)) && (input_number == NO2))
	lds R20,_source
	cpi R20,21
	breq L724
X444:
	cpi R20,28
	brne L722
X445:
L724:
	lds R24,_input_number
	cpi R24,50
	brne L722
X446:
	.dbline 1271
; 	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE6;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L599
L722:
	.dbline 1272
; 	   	  else if (((source == SET2_SDI34) || (source == SET3_SDI34)) && (input_number == NO3))
	lds R20,_source
	cpi R20,21
	breq L727
X447:
	cpi R20,28
	brne L725
X448:
L727:
	lds R24,_input_number
	cpi R24,51
	brne L725
X449:
	.dbline 1274
; 	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE7;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L599
L725:
	.dbline 1275
; 	   	  else if (((source == SET2_SDI34) || (source == SET3_SDI34)) && (input_number == NO4))
	lds R20,_source
	cpi R20,21
	breq L730
X450:
	cpi R20,28
	brne L728
X451:
L730:
	lds R24,_input_number
	cpi R24,52
	brne L728
X452:
	.dbline 1277
; 	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE8;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L599
L728:
	.dbline 1279
; //Ali-Add Start
; 	   	  else if (((source == SET2_SDI56) || (source == SET3_SDI56)) && (input_number == NO1))
	lds R20,_source
	cpi R20,22
	breq L733
X453:
	cpi R20,29
	brne L731
X454:
L733:
	lds R24,_input_number
	cpi R24,49
	brne L731
X455:
	.dbline 1280
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L599
L731:
	.dbline 1281
; 	   	  else if (((source == SET2_SDI56) || (source == SET3_SDI56)) && (input_number == NO2))
	lds R20,_source
	cpi R20,22
	breq L736
X456:
	cpi R20,29
	brne L734
X457:
L736:
	lds R24,_input_number
	cpi R24,50
	brne L734
X458:
	.dbline 1282
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L599
L734:
	.dbline 1283
; 	   	  else if (((source == SET2_SDI56) || (source == SET3_SDI56)) && (input_number == NO3))
	lds R20,_source
	cpi R20,22
	breq L739
X459:
	cpi R20,29
	brne L737
X460:
L739:
	lds R24,_input_number
	cpi R24,51
	brne L737
X461:
	.dbline 1284
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L599
L737:
	.dbline 1285
; 	   	  else if (((source == SET2_SDI56) || (source == SET3_SDI56)) && (input_number == NO4))
	lds R20,_source
	cpi R20,22
	breq L742
X462:
	cpi R20,29
	brne L740
X463:
L742:
	lds R24,_input_number
	cpi R24,52
	brne L740
X464:
	.dbline 1286
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L599
L740:
	.dbline 1288
; 
; 	   	  else if (((source == SET2_SDI78) || (source == SET3_SDI78)) && (input_number == NO1))
	lds R20,_source
	cpi R20,23
	breq L745
X465:
	cpi R20,30
	brne L743
X466:
L745:
	lds R24,_input_number
	cpi R24,49
	brne L743
X467:
	.dbline 1289
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	xjmp L599
L743:
	.dbline 1290
; 	   	  else if (((source == SET2_SDI78) || (source == SET3_SDI78)) && (input_number == NO2))
	lds R20,_source
	cpi R20,23
	breq L748
X468:
	cpi R20,30
	brne L746
X469:
L748:
	lds R24,_input_number
	cpi R24,50
	brne L746
X470:
	.dbline 1291
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	xjmp L599
L746:
	.dbline 1292
; 	   	  else if (((source == SET2_SDI78) || (source == SET3_SDI78)) && (input_number == NO3))
	lds R20,_source
	cpi R20,23
	breq L751
X471:
	cpi R20,30
	brne L749
X472:
L751:
	lds R24,_input_number
	cpi R24,51
	brne L749
X473:
	.dbline 1293
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	xjmp L599
L749:
	.dbline 1294
; 	   	  else if (((source == SET2_SDI78) || (source == SET3_SDI78)) && (input_number == NO4))
	lds R20,_source
	cpi R20,23
	breq L754
X474:
	cpi R20,30
	breq X525
	xjmp L599
X525:
X475:
L754:
	lds R24,_input_number
	cpi R24,52
	breq X526
	xjmp L599
X526:
X476:
	.dbline 1295
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	.dbline 1297
; //Ali-Add End */
; 		  }
	xjmp L599
L705:
	.dbline 1298
; 	   else{
	.dbline 1299
; 	   	  if ((source == SDI12) && (input_number == NO1))
	lds R24,_source
	cpi R24,4
	brne L755
X477:
	lds R24,_input_number
	cpi R24,49
	brne L755
X478:
	.dbline 1300
; 	   	  	 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L599
L755:
	.dbline 1301
; 	      else if ((source == SDI12) && (input_number == NO2))
	lds R24,_source
	cpi R24,4
	brne L757
X479:
	lds R24,_input_number
	cpi R24,50
	brne L757
X480:
	.dbline 1303
; 	   	  	 //sdi_data_out1 = 0xF0 | SDI_SOURCE2;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L599
L757:
	.dbline 1304
; 	   	  else if ((source == SDI12) && (input_number == NO3))
	lds R24,_source
	cpi R24,4
	brne L759
X481:
	lds R24,_input_number
	cpi R24,51
	brne L759
X482:
	.dbline 1306
; 	   	  	 //sdi_data_out1 = 0xF0 | SDI_SOURCE3;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L599
L759:
	.dbline 1307
; 	   	  else if ((source == SDI12) && (input_number == NO4))
	lds R24,_source
	cpi R24,4
	brne L761
X483:
	lds R24,_input_number
	cpi R24,52
	brne L761
X484:
	.dbline 1309
; 	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE4;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	ldi R24,240
	sts _sdi_data_out1,R24
	xjmp L599
L761:
	.dbline 1311
; 	   
; 	   	  else if ((source == SDI34) && (input_number == NO1))
	lds R24,_source
	cpi R24,5
	brne L763
X485:
	lds R24,_input_number
	cpi R24,49
	brne L763
X486:
	.dbline 1312
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L599
L763:
	.dbline 1313
; 	   	  else if ((source == SDI34) && (input_number == NO2))
	lds R24,_source
	cpi R24,5
	brne L765
X487:
	lds R24,_input_number
	cpi R24,50
	brne L765
X488:
	.dbline 1315
; 	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE6;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L599
L765:
	.dbline 1316
; 	   	  else if ((source == SDI34) && (input_number == NO3))
	lds R24,_source
	cpi R24,5
	brne L767
X489:
	lds R24,_input_number
	cpi R24,51
	brne L767
X490:
	.dbline 1318
; 	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE7;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L599
L767:
	.dbline 1319
; 	   	  else if ((source == SDI34) && (input_number == NO4))
	lds R24,_source
	cpi R24,5
	brne L769
X491:
	lds R24,_input_number
	cpi R24,52
	brne L769
X492:
	.dbline 1321
; 	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE8;
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	ldi R24,244
	sts _sdi_data_out1,R24
	xjmp L599
L769:
	.dbline 1323
; //Ali-Add Start
; 	   	  else if ((source == SDI56) && (input_number == NO1))
	lds R24,_source
	cpi R24,6
	brne L771
X493:
	lds R24,_input_number
	cpi R24,49
	brne L771
X494:
	.dbline 1324
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L599
L771:
	.dbline 1325
; 	   	  else if ((source == SDI56) && (input_number == NO2))
	lds R24,_source
	cpi R24,6
	brne L773
X495:
	lds R24,_input_number
	cpi R24,50
	brne L773
X496:
	.dbline 1326
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L599
L773:
	.dbline 1327
; 	   	  else if ((source == SDI56) && (input_number == NO3))
	lds R24,_source
	cpi R24,6
	brne L775
X497:
	lds R24,_input_number
	cpi R24,51
	brne L775
X498:
	.dbline 1328
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L599
L775:
	.dbline 1329
; 	   	  else if ((source == SDI56) && (input_number == NO4))
	lds R24,_source
	cpi R24,6
	brne L777
X499:
	lds R24,_input_number
	cpi R24,52
	brne L777
X500:
	.dbline 1330
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	ldi R24,241
	sts _sdi_data_out1,R24
	xjmp L599
L777:
	.dbline 1332
; 
; 	   	  else if ((source == SDI78) && (input_number == NO1))
	lds R24,_source
	cpi R24,7
	brne L779
X501:
	lds R24,_input_number
	cpi R24,49
	brne L779
X502:
	.dbline 1333
; 	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	xjmp L599
L779:
	.dbline 1334
; 	   	  else if ((source == SDI78) && (input_number == NO2))
	lds R24,_source
	cpi R24,7
	brne L781
X503:
	lds R24,_input_number
	cpi R24,50
	brne L781
X504:
	.dbline 1335
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	xjmp L599
L781:
	.dbline 1336
; 	   	  else if ((source == SDI78) && (input_number == NO3))
	lds R24,_source
	cpi R24,7
	brne L783
X505:
	lds R24,_input_number
	cpi R24,51
	brne L783
X506:
	.dbline 1337
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	xjmp L599
L783:
	.dbline 1338
; 	   	  else if ((source == SDI78) && (input_number == NO4))
	lds R24,_source
	cpi R24,7
	brne L599
X507:
	lds R24,_input_number
	cpi R24,52
	brne L599
X508:
	.dbline 1339
; 			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	ldi R24,245
	sts _sdi_data_out1,R24
	.dbline 1341
; //Ali-Add End */
; 		  }
	.dbline 1342
; 	}
	xjmp L599
L598:
	.dbline 1344
; 	else
; 	   sdi_data_out1 = 0xE0 | SDI_BOARD_AVAILABLE;
	ldi R24,232
	sts _sdi_data_out1,R24
L599:
	.dbline 1345
; 	}
L579:
L573:
	.dbline -2
L571:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r data1 16 c
	.dbend
	.dbfunc e UART1_com_check _UART1_com_check fV
	.even
_UART1_com_check::
	.dbline -1
	.dbline 1349
; }
; /***************************************************************/
; void UART1_com_check(void)
; {
	.dbline 1350
;  	if (com_counter1 != Communication_Counter)
	lds R24,_com_counter1
	lds R25,_com_counter1+1
	cpi R24,112
	ldi R30,23
	cpc R25,R30
	breq L788
X527:
	.dbline 1351
; 	   com_counter1++;
	adiw R24,1
	sts _com_counter1+1,R25
	sts _com_counter1,R24
	xjmp L789
L788:
	.dbline 1352
; 	else{
	.dbline 1353
; 	   com_counter1 = 0;	   //start the com counter
	clr R2
	clr R3
	sts _com_counter1+1,R3
	sts _com_counter1,R2
	.dbline 1354
; 	   data_available1 = YES;
	ldi R24,1
	sts _data_available1,R24
	.dbline 1356
; 	   //SIEMENS8_lcd_display(no_com0);
; 	   }
L789:
	.dbline -2
L787:
	.dbline 0 ; func end
	ret
	.dbend
; } 
