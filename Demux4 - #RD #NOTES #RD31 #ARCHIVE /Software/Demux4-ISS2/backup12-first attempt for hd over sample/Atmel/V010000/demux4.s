	.module demux4.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\DEMUX4\Software\Atmel\V010000\demux4.c
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\DEMUX4\Software\Atmel\V010000\demux4.c
_test1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\DEMUX4\Software\Atmel\V010000\demux4.c
	.dbsym e test1 _test1 c
_test2::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\DEMUX4\Software\Atmel\V010000\demux4.c
	.dbsym e test2 _test2 c
_iCal::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\DEMUX4\Software\Atmel\V010000\demux4.c
	.dbsym e iCal _iCal c
_input::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\DEMUX4\Software\Atmel\V010000\demux4.c
	.dbsym e input _input c
_pInput::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\DEMUX4\Software\Atmel\V010000\demux4.c
	.dbsym e pInput _pInput c
_group1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\DEMUX4\Software\Atmel\V010000\demux4.c
	.dbsym e group1 _group1 c
_group2::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\DEMUX4\Software\Atmel\V010000\demux4.c
	.dbsym e group2 _group2 c
_pGroup1::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\DEMUX4\Software\Atmel\V010000\demux4.c
	.dbsym e pGroup1 _pGroup1 c
_pGroup2::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\DEMUX4\Software\Atmel\V010000\demux4.c
	.dbsym e pGroup2 _pGroup2 c
_cableCd::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\DEMUX4\Software\Atmel\V010000\demux4.c
	.dbsym e cableCd _cableCd c
_cableCounter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\DEMUX4\Software\Atmel\V010000\demux4.c
	.dbsym e cableCounter _cableCounter i
_rxDataPointer::
	.blkw 1
	.area idata
	.word _rxDataBuffer
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\DEMUX4\Software\Atmel\V010000\demux4.c
	.dbsym e rxDataPointer _rxDataPointer pc
_vidStandard::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\DEMUX4\Software\Atmel\V010000\demux4.c
	.dbsym e vidStandard _vidStandard c
_pStandard::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\DEMUX4\Software\Atmel\V010000\demux4.c
	.dbsym e pStandard _pStandard c
_txClock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\DEMUX4\Software\Atmel\V010000\demux4.c
	.dbsym e txClock _txClock c
_txClockCounter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\DEMUX4\Software\Atmel\V010000\demux4.c
	.dbsym e txClockCounter _txClockCounter i
_rxLockCounter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\DEMUX4\Software\Atmel\V010000\demux4.c
	.dbsym e rxLockCounter _rxLockCounter i
_uart_byte1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\DEMUX4\Software\Atmel\V010000\demux4.c
	.dbsym e uart_byte1 _uart_byte1 c
_pSwapAud::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\DEMUX4\Software\Atmel\V010000\demux4.c
	.dbsym e pSwapAud _pSwapAud c
_audio1DetectCounter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\DEMUX4\Software\Atmel\V010000\demux4.c
	.dbsym e audio1DetectCounter _audio1DetectCounter i
_audio2DetectCounter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\DEMUX4\Software\Atmel\V010000\demux4.c
	.dbsym e audio2DetectCounter _audio2DetectCounter i
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\DEMUX4\Software\Atmel\V010000\demux4.c
	.dbfunc e initPorts _initPorts fV
	.even
_initPorts::
	.dbline -1
	.dbline 75
; #include <iom128v.h>
; #include <macros.h>
; 
; #include "common.h"
; #include "si5324.h"
; #include "si5335.h"
; #include "sspi.h"
; #include "xspi.h"
; #include "xilinx.h"
; #include "cable.h"
; #include "exaudio.h"
; #include "serdes.h"
; #include "demuxer.h"
; 
; #define CABLE_DEBOUNCE_VAL	15
; #define SDI_DEBOUNCE_VAL	30
; #define CLOCK_DEBOUNCE_VAL	10
; #define AUDIO_DEBOUNCE_VAL	10
; 
; /******************************************************/
; uint8 test1 = 0;
; uint8 test2 = 0;
; 
; uint8 iCal = NO;
; uint8 input = RX1;
; uint8 pInput = 0xFF;
; 
; uint8 group1 = 0;
; uint8 group2 = 1;
; uint8 pGroup1 = 0xFF;
; uint8 pGroup2 = 0xFF;
; 
; uint8 cableCd = UNLOCKED;
; uint16 cableCounter = 0; 
; 
; uint8 rxDataBuffer[10];
; uint8 *rxDataPointer = &rxDataBuffer[0];
; uint8 audio_select1;
; uint8 input_select1;
; 
; uint8 vidStandard = UNLOCKED;
; uint8 pStandard = UNLOCKED;
; 
; uint8 txClock = UNLOCKED;
; uint16 txClockCounter = 0;
; 
; uint16 rxLockCounter = 0;
; VidInfo vidInfo;
; 
; //XTM4-Add Start
; uint8 uart_rx_data0;
; uint8 uart_rx_data1;
; uint8 uart_byte1 = NO;
; uint8 uart0_tx_data;
; 
; uint8 audio_swap1;
; uint8 swapAud;
; uint8 pSwapAud = 0xFF;
; //XTM4-Add End
; 
; //AMS4-Add Start
; uint8 gr1Audio;
; uint8 gr2Audio;
; //AMS4-Add End
; 
; uint16 audio1DetectCounter = 0;
; uint16 audio2DetectCounter = 0;
; 
; /******************************************************/
; 
; /**
;  * Initialize all Ports
;  */
; void initPorts(void)
; {
	.dbline 80
;    // all ports are tri-stated on bootup (DDRx = 0, PORTx = 0)
; 
;    // {ALTERA11|ALTERA10|ALTERA9|ALTERA8|-|-|-|-}
;    // {   I    |    I   |   I   |   I   |I|I|I|I}
;    PORTA = 0x00;
	clr R2
	out 0x1b,R2
	.dbline 81
;    DDRA  = 0x00;
	out 0x1a,R2
	.dbline 85
;    
;    // {DIP8|DIP7|DIP6|DIP5|DIP4|DIP3|DIP2|DIP1}
;    // { I  | I  | I  | I  | I  | I  | I  | I  }
;    PORTB = 0x00;
	out 0x18,R2
	.dbline 86
;    DDRB  = 0x00;
	out 0x17,R2
	.dbline 90
;    
;    // {ALTERA7|ALTERA6|ALTERA5|ALTERA4|ALTERA3|ALTERA2|ALTERA1|ALTERA0}
;    // {   I   |   I   |   I   |   I   |   I   |   I   |   I   |   I   }
;    PORTC = 0x00;
	out 0x15,R2
	.dbline 91
;    DDRC  = BIT4;
	ldi R24,16
	out 0x14,R24
	.dbline 95
;    
;    // {-|-|-|CONF_CSO_B|CONF_DIN|CONF_MOSI|CONF_CCLK|FPGA_PROG_B}
;    // {I|I|I|    I     |    I   |    I    |    I    |     O     }
;    PORTD = 0x00;
	out 0x12,R2
	.dbline 96
;    DDRD  = BIT0;
	ldi R24,1
	out 0x11,R24
	.dbline 100
;    
;    // {SDI_LED|GR1_LED|GR2_LED|-|U7_TX_EN|-|-|-}
;    // {   O   |   O   |   O   |I|    O   |I|I|I}
;    PORTE = 0x00;
	out 0x3,R2
	.dbline 101
;    DDRE  = (BIT7|BIT6|BIT5|BIT3);
	ldi R24,232
	out 0x2,R24
	.dbline 105
;    
;    // {-|-|-|-|-|-|-|-}
;    // {I|I|I|I|I|I|I|I}
;    PORTF = 0x00;
	sts 98,R2
	.dbline 106
;    DDRF  = 0x00;
	sts 97,R2
	.dbline 110
;    
;    // {CONF_INIT_B|CONF_DONE|-|-|-}
;    // {     I     |    I    |I|I|I}
;    PORTG = 0x00;
	sts 101,R2
	.dbline 111
;    DDRG = 0x00;
	sts 100,R2
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e wait _wait fV
;          delay -> R16,R17
	.even
_wait::
	.dbline -1
	.dbline 118
; }
; 
; /**
;  * wait for some time
;  */
; void wait(uint16 delay)
; {
	xjmp L4
L3:
	.dbline 120
;    while(delay)
;    {
	.dbline 121
;       WDR();
	wdr
	.dbline 122
; 	  delay--;
	subi R16,1
	sbci R17,0
	.dbline 123
;    }
L4:
	.dbline 119
	cpi R16,0
	cpc R16,R17
	brne L3
X0:
	.dbline -2
L2:
	.dbline 0 ; func end
	ret
	.dbsym r delay 16 i
	.dbend
	.dbfunc e initWatchDog _initWatchDog fV
	.even
_initWatchDog::
	.dbline -1
	.dbline 130
; }
; 
; /**
;  * Initializing WatchDog
;  */
; void initWatchDog(void)
; {
	.dbline 131
;    WDR(); 
	wdr
	.dbline 132
;    WDTCR = 0x0B; //120ms time-out
	ldi R24,11
	out 0x21,R24
	.dbline -2
L6:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e initLeds _initLeds fV
	.even
_initLeds::
	.dbline -1
	.dbline 139
; }
; 
; /**
;  * Initializing LEDs
;  */
; void initLeds(void)
; {
	.dbline 140
;     SDI_LED_PORT &= ~SDI_LED_BIT;
	cbi 0x3,7
	.dbline 141
; 	SDI_LED_DDR |= SDI_LED_BIT;
	sbi 0x2,7
	.dbline 143
; 	
; 	GR1_LED_PORT &= ~GR1_LED_BIT;
	cbi 0x3,6
	.dbline 144
; 	GR1_LED_DDR |= GR1_LED_BIT;
	sbi 0x2,6
	.dbline 146
; 	
; 	GR2_LED_PORT &= ~GR2_LED_BIT;
	cbi 0x3,5
	.dbline 147
; 	GR2_LED_DDR |= GR2_LED_BIT;
	sbi 0x2,5
	.dbline -2
L7:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setSdiLed _setSdiLed fV
;             on -> R16
	.even
_setSdiLed::
	.dbline -1
	.dbline 154
; }
; 
; /**
;  * Turn SDI LED On or Off
;  */
; void setSdiLed(uint8 on)
; {
	.dbline 155
;    if (on)
	tst R16
	breq L9
X1:
	.dbline 156
;       SDI_LED_PORT |= SDI_LED_BIT;
	sbi 0x3,7
	xjmp L10
L9:
	.dbline 158
;    else
;       SDI_LED_PORT &= ~SDI_LED_BIT;
	cbi 0x3,7
L10:
	.dbline -2
L8:
	.dbline 0 ; func end
	ret
	.dbsym r on 16 c
	.dbend
	.dbfunc e setGr1Led _setGr1Led fV
;             on -> R16
	.even
_setGr1Led::
	.dbline -1
	.dbline 165
; } 
;  
; /**
;  * Turn GR1 LED On or Off
;  */
; void setGr1Led(uint8 on)
; {
	.dbline 166
;    if (on)
	tst R16
	breq L12
X2:
	.dbline 167
;       GR1_LED_PORT |= GR1_LED_BIT;
	sbi 0x3,6
	xjmp L13
L12:
	.dbline 169
;    else
;       GR1_LED_PORT &= ~GR1_LED_BIT;
	cbi 0x3,6
L13:
	.dbline -2
L11:
	.dbline 0 ; func end
	ret
	.dbsym r on 16 c
	.dbend
	.dbfunc e setGr2Led _setGr2Led fV
;             on -> R16
	.even
_setGr2Led::
	.dbline -1
	.dbline 176
; } 
;  
; /**
;  * Turn GR2 LED On or Off
;  */
; void setGr2Led(uint8 on)
; {
	.dbline 177
;    if (on)
	tst R16
	breq L15
X3:
	.dbline 178
;       GR2_LED_PORT |= GR2_LED_BIT;
	sbi 0x3,5
	xjmp L16
L15:
	.dbline 180
;    else
;       GR2_LED_PORT &= ~GR2_LED_BIT;
	cbi 0x3,5
L16:
	.dbline -2
L14:
	.dbline 0 ; func end
	ret
	.dbsym r on 16 c
	.dbend
	.dbfunc e initTestPins _initTestPins fV
	.even
_initTestPins::
	.dbline -1
	.dbline 185
; } 
; 
; //Temporary Test Pins Start
; void initTestPins(void)
; {
	.dbline 186
;    TEST_PORT = 0x00;
	clr R2
	out 0x18,R2
	.dbline 187
;    TEST_DDR  = 0xFF;
	ldi R24,255
	out 0x17,R24
	.dbline -2
L17:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e setTestPin _setTestPin fV
;             tp -> R16
	.even
_setTestPin::
	.dbline -1
	.dbline 191
; }
; 
; void setTestPin(uint8 tp)
; {
	.dbline 192
;    TEST_PORT |= tp;
	in R2,0x18
	or R2,R16
	out 0x18,R2
	.dbline -2
L18:
	.dbline 0 ; func end
	ret
	.dbsym r tp 16 c
	.dbend
	.dbfunc e clearTestPin _clearTestPin fV
;             tp -> R16
	.even
_clearTestPin::
	.dbline -1
	.dbline 196
; }
; 
; void clearTestPin(uint8 tp)
; {
	.dbline 197
;    TEST_PORT &= ~tp;
	mov R2,R16
	com R2
	in R3,0x18
	and R3,R2
	out 0x18,R3
	.dbline -2
L19:
	.dbline 0 ; func end
	ret
	.dbsym r tp 16 c
	.dbend
	.dbfunc e initUartControlPin _initUartControlPin fV
	.even
_initUartControlPin::
	.dbline -1
	.dbline 205
; }
; //Temporary Test Pins End
; 
; /**
;  * Initializing UART Control Pins
;  */
; void initUartControlPin(void)
; {
	.dbline 206
;    UART_TX_RX_PORT &= ~UART_TX_RX_BIT;
	cbi 0x3,3
	.dbline 207
;    UART_TX_RX_DDR  |= UART_TX_RX_BIT;
	sbi 0x2,3
	.dbline -2
L20:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e initUart0 _initUart0 fV
	.even
_initUart0::
	.dbline -1
	.dbline 218
; }
; 
; /**
;  * Initializing UART0
;  * 9600 Baud
;  * No Parity
;  * 8 Bits
;  * Transmit End and Receive End Interrupt
;  */
; void initUart0(void)
; {
	.dbline 220
;    //make sure Rx and Tx are disabled before setting up
;    UCSR0B &= ~(BIT4|BIT3); 
	in R24,0xa
	andi R24,231
	out 0xa,R24
	.dbline 223
;    //UCSR0B = 
;    // Double mode Disabled, Multi Processor Mode Disabled
;    UCSR0A &= ~(BIT1|BIT0);
	in R24,0xb
	andi R24,252
	out 0xb,R24
	.dbline 226
; 
;    // Asynchronous, No Parity, 1 Stop Bit, 8bit Data
;    UCSR0C |= (BIT2|BIT1);
	lds R24,149
	ori R24,6
	sts 149,R24
	.dbline 229
;    
;    // 9600 Baud -> UBRR = (4.9152MHz/(16 * 9600Hz)) - 1 = 31
;    UBRR0H &= ~(BIT3|BIT2|BIT1|BIT0);
	lds R24,144
	andi R24,240
	sts 144,R24
	.dbline 230
;    UBRR0L = 31;
	ldi R24,31
	out 0x9,R24
	.dbline 235
;    
;    //Rx Interrupt Enabled, Tx Interrupt Enabled, Rx Enable, Tx Enable
; //   rmwReg |= (BIT7|BIT6|BIT4|BIT3);
; //XTM4-Rem   UCSR0B |= (BIT7|BIT4|BIT3);
;    UCSR0B |= (BIT7|BIT6|BIT4|BIT3); //XTM4-Add
	in R24,0xa
	ori R24,216
	out 0xa,R24
	.dbline -2
L21:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e uart0RxReset _uart0RxReset fV
	.even
_uart0RxReset::
	.dbline -1
	.dbline 291
; }
; 
; /* XTM4-Rem Start  
; void processUart(void)
; {
;    uint8 *proc_pntr = &rxDataBuffer[0];
; 
;    while (proc_pntr != &rxDataBuffer[sizeof(rxDataBuffer) + 1])
;    {
;       if (*proc_pntr == 0x88)
;          UDR0 = 0xE0;  		   //demux is present, power up test 
; 	  else if ((*proc_pntr & 0x80) != 0)
; 	  {
; 		 audio_select1 = (*proc_pntr & (BIT2 | BIT1));
; 		 input_select1 = (*proc_pntr & BIT0);
; 	  }
; 				 
; 	  *proc_pntr++ = 0;
;    }
; }
; // XTM4-Rem End */
; 
; /* XTM4-Rem Start
; #pragma interrupt_handler uart0_rx_isr:19
; void uart0_rx_isr(void)
; {
;    *rxDataPointer++ = UDR0;
;    
;    if (rxDataPointer == &rxDataBuffer[sizeof(rxDataBuffer + 1)])
;    {
;       rxDataPointer = &rxDataBuffer[0];
; 	  processUart();
;    }
;    
;    if ((UCSR0A & 0x20) != 0)
;    {
; 	  if (vidStandard == UNLOCKED) 
; 	  {
; 	     UDR0 = 0x72;
; 	  }
;       else if (vidStandard == LOCK_SD)  //SD
; 	  {
; 	     UDR0 = 0x70;
; 	  }
; 	  else  //HD
; 	  {
;          UDR0 = 0x30;
;       }
;    }
; }
; // XTM4-Rem End */
; 
; //XTM4-Add Start
; 
; void uart0RxReset(void)
; {
	.dbline 292
;    UCSR0B &= ~BIT4;
	cbi 0xa,4
	.dbline 293
;    NOP();
	nop
	.dbline 294
;    UCSR0B |= BIT4;   
	sbi 0xa,4
	.dbline -2
L22:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e uart0Transmit _uart0Transmit fV
;           data -> R16
	.even
_uart0Transmit::
	.dbline -1
	.dbline 298
; }
; 
; void uart0Transmit(uint8 data)
; {
	.dbline 299
;    if ((UCSR0A & 0x20) != 0)
	sbis 0xb,5
	rjmp L24
X4:
	.dbline 300
;    {	  	
	.dbline 301
;       UDR0 = data;
	out 0xc,R16
	.dbline 302
;    }
L24:
	.dbline -2
L23:
	.dbline 0 ; func end
	ret
	.dbsym r data 16 c
	.dbend
	.dbfunc e processUart _processUart fV
	.even
_processUart::
	.dbline -1
	.dbline 306
; }
; 
; void processUart(void)
; {
	.dbline 307
;    if (uart_byte1 == NO)
	lds R2,_uart_byte1
	tst R2
	brne L27
X5:
	.dbline 308
;    {
	.dbline 309
;       if ((uart_rx_data0 & BIT7) != 0)
	lds R2,_uart_rx_data0
	sbrs R2,7
	rjmp L28
X6:
	.dbline 310
; 	  {
	.dbline 311
; 	     uart_rx_data1 = uart_rx_data0;
	sts _uart_rx_data1,R2
	.dbline 312
; 	     uart_byte1 = YES;
	ldi R24,1
	sts _uart_byte1,R24
	.dbline 313
; 	  }
	.dbline 314
;    }
	xjmp L28
L27:
	.dbline 315
;    else if ((uart_rx_data0 & BIT7) == 0)
	lds R2,_uart_rx_data0
	sbrc R2,7
	rjmp L31
X7:
	.dbline 316
;    {
	.dbline 317
;       uart_byte1 = NO;
	clr R2
	sts _uart_byte1,R2
	.dbline 318
; 	  uart_rx_data0 = uart_rx_data1;
	lds R2,_uart_rx_data1
	sts _uart_rx_data0,R2
	.dbline 320
; 	  
; 	  if (uart_rx_data0 == 0xFF)
	mov R24,R2
	cpi R24,255
	brne L33
X8:
	.dbline 321
; 	  {
	.dbline 322
; 	     NOP();
	nop
	.dbline 323
; 	  }
	xjmp L32
L33:
	.dbline 324
; 	  else if (uart_rx_data0 == 0xE8) //is demux present?
	lds R24,_uart_rx_data0
	cpi R24,232
	brne L35
X9:
	.dbline 325
; 	  {
	.dbline 326
; 	     uart0_tx_data = 0xE0;
	ldi R24,224
	sts _uart0_tx_data,R24
	.dbline 327
; 		 TCNT0 = 30;
	ldi R24,30
	out 0x32,R24
	.dbline 328
;          TCCR0 |= 0x07;
	in R24,0x33
	ori R24,7
	out 0x33,R24
	.dbline 329
; 	  }
	xjmp L32
L35:
	.dbline 330
; 	  else if ((uart_rx_data0 & 0xE0) == 0xE0)
	lds R24,_uart_rx_data0
	andi R24,224
	cpi R24,224
	brne L32
X10:
	.dbline 331
; 	  {
	.dbline 332
; 		 audio_select1 = (uart_rx_data0 & (BIT2 | BIT1));
	lds R24,_uart_rx_data0
	andi R24,6
	sts _audio_select1,R24
	.dbline 333
; 		 audio_swap1 = uart_rx_data0 & BIT0;
	lds R24,_uart_rx_data0
	andi R24,1
	sts _audio_swap1,R24
	.dbline 334
; 		 input_select1 = uart_rx_data0 & BIT4;
	lds R24,_uart_rx_data0
	andi R24,16
	sts _input_select1,R24
	.dbline 336
; 		 
; 		 if (vidStandard == UNLOCKED)
	lds R2,_vidStandard
	tst R2
	brne L39
X11:
	.dbline 337
; 		    uart0_tx_data = 0x02;
	ldi R24,2
	sts _uart0_tx_data,R24
	xjmp L40
L39:
	.dbline 339
;          else
; 		    uart0_tx_data = 0x00;
	clr R2
	sts _uart0_tx_data,R2
L40:
	.dbline 342
; 
; //AMS4-Add Start
; 		 if (vidStandard != UNLOCKED)
	lds R2,_vidStandard
	tst R2
	breq L41
X12:
	.dbline 343
; 		 {
	.dbline 344
; 		    if (gr1Audio == UNLOCKED)
	lds R2,_gr1Audio
	tst R2
	brne L43
X13:
	.dbline 345
; 			{
	.dbline 346
; 			   uart0_tx_data |= BIT2;
	lds R24,_uart0_tx_data
	ori R24,4
	sts _uart0_tx_data,R24
	.dbline 347
; 			   uart0_tx_data |= BIT3;
	ori R24,8
	sts _uart0_tx_data,R24
	.dbline 348
; 			   uart0_tx_data |= BIT4;
	ori R24,16
	sts _uart0_tx_data,R24
	.dbline 349
; 			   uart0_tx_data |= BIT5;
	ori R24,32
	sts _uart0_tx_data,R24
	.dbline 350
; 			}
L43:
	.dbline 351
; 		 }
L41:
	.dbline 353
; //AMS4-Add End
;          TCCR0 |= 0x07;
	in R24,0x33
	ori R24,7
	out 0x33,R24
	.dbline 354
; 	  }
	.dbline 355
;    }
	xjmp L32
L31:
	.dbline 357
;    else
;    {
	.dbline 358
;       uart_rx_data0 = 0;
	clr R2
	sts _uart_rx_data0,R2
	.dbline 359
; 	  uart_rx_data1 = 0;
	sts _uart_rx_data1,R2
	.dbline 360
; 	  uart_byte1 = NO; 
	sts _uart_byte1,R2
	.dbline 361
;    }
L32:
L28:
	.dbline -2
L26:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e uart0Receive _uart0Receive fc
;          dummy -> R10
;              i -> R20
	.even
_uart0Receive::
	st -y,R10
	st -y,R20
	.dbline -1
	.dbline 365
; }
; 
; uint8 uart0Receive(void)
; {
	.dbline 369
;    uint8 dummy;
;    uint8 i;
;    
;    if ((UCSR0A & 0x80) != 0)
	sbis 0xb,7
	rjmp L46
X14:
	.dbline 370
;    {
	.dbline 371
;       if ((UCSR0A & 0x1C) == 0) //check for parity, framing and buffer errors
	in R24,0xb
	andi R24,28
	brne L48
X15:
	.dbline 372
;       {
	.dbline 373
;          i = UDR0;
	in R20,0xc
	.dbline 374
;       }
	xjmp L49
L48:
	.dbline 376
;       else
;       {
	.dbline 377
;          dummy = UDR0;
	in R10,0xc
	.dbline 378
; 	     uart0RxReset();   
	xcall _uart0RxReset
	.dbline 379
;          i = 0xFF;
	ldi R20,255
	.dbline 380
;       }
L49:
	.dbline 381
;    }
L46:
	.dbline 383
;    
;    return i;	  
	mov R16,R20
	.dbline -2
L45:
	.dbline 0 ; func end
	ld R20,y+
	ld R10,y+
	ret
	.dbsym r dummy 10 c
	.dbsym r i 20 c
	.dbend
	.area vector(rom, abs)
	.org 72
	jmp _uart0_rx_isr
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\DEMUX4\Software\Atmel\V010000\demux4.c
	.dbfunc e uart0_rx_isr _uart0_rx_isr fV
;          dummy -> R10
	.even
_uart0_rx_isr::
	st -y,R0
	st -y,R1
	st -y,R2
	st -y,R3
	st -y,R4
	st -y,R5
	st -y,R6
	st -y,R7
	st -y,R8
	st -y,R9
	st -y,R16
	st -y,R17
	st -y,R18
	st -y,R19
	st -y,R24
	st -y,R25
	st -y,R26
	st -y,R27
	st -y,R30
	st -y,R31
	in R0,0x3f
	st -y,R0
	st -y,R10
	.dbline -1
	.dbline 389
; }
; 
; 
; #pragma interrupt_handler uart0_rx_isr:19
; void uart0_rx_isr(void)
; {
	.dbline 392
;    uint8 dummy;
;    
;    if ((UCSR0A & 0x1C) == 0) //check for parity, framing and buffer errors
	in R24,0xb
	andi R24,28
	brne L51
X16:
	.dbline 393
;    {
	.dbline 394
;       uart_rx_data0 = UDR0;
	in R2,0xc
	sts _uart_rx_data0,R2
	.dbline 395
; 	  processUart();
	xcall _processUart
	.dbline 396
;    }
	xjmp L52
L51:
	.dbline 398
;    else
;    {
	.dbline 399
;       dummy = UDR0;
	in R10,0xc
	.dbline 400
; 	  uart0RxReset();   
	xcall _uart0RxReset
	.dbline 401
;    }
L52:
	.dbline -2
L50:
	.dbline 0 ; func end
	ld R10,y+
	ld R0,y+
	out 0x3f,R0
	ld R31,y+
	ld R30,y+
	ld R27,y+
	ld R26,y+
	ld R25,y+
	ld R24,y+
	ld R19,y+
	ld R18,y+
	ld R17,y+
	ld R16,y+
	ld R9,y+
	ld R8,y+
	ld R7,y+
	ld R6,y+
	ld R5,y+
	ld R4,y+
	ld R3,y+
	ld R2,y+
	ld R1,y+
	ld R0,y+
	reti
	.dbsym r dummy 10 c
	.dbend
	.area vector(rom, abs)
	.org 80
	jmp _uart0_tx_isr
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\DEMUX4\Software\Atmel\V010000\demux4.c
	.dbfunc e uart0_tx_isr _uart0_tx_isr fV
	.even
_uart0_tx_isr::
	st -y,R0
	in R0,0x3f
	st -y,R0
	.dbline -1
	.dbline 407
; }
; 
; 
; #pragma interrupt_handler uart0_tx_isr:21
; void uart0_tx_isr(void)
; {
	.dbline 408
;    UART_U7_RX_EN;
	cbi 0x3,3
	.dbline -2
L53:
	.dbline 0 ; func end
	ld R0,y+
	out 0x3f,R0
	ld R0,y+
	reti
	.dbend
	.dbfunc e initTimer0 _initTimer0 fV
	.even
_initTimer0::
	.dbline -1
	.dbline 413
; }
; 
; 
; void initTimer0(void)
; {
	.dbline 414
;    TCCR0 = 0x00;
	clr R2
	out 0x33,R2
	.dbline 415
;    TCNT0 = 0x00;
	out 0x32,R2
	.dbline 416
;    OCR0  = 34;
	ldi R24,34
	out 0x31,R24
	.dbline 417
;    TIMSK |= BIT1;
	in R24,0x37
	ori R24,2
	out 0x37,R24
	.dbline -2
L54:
	.dbline 0 ; func end
	ret
	.dbend
	.area vector(rom, abs)
	.org 60
	jmp _timer0_ocm_isr
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\DEMUX4\Software\Atmel\V010000\demux4.c
	.dbfunc e timer0_ocm_isr _timer0_ocm_isr fV
	.even
_timer0_ocm_isr::
	st -y,R0
	st -y,R1
	st -y,R2
	st -y,R3
	st -y,R4
	st -y,R5
	st -y,R6
	st -y,R7
	st -y,R8
	st -y,R9
	st -y,R16
	st -y,R17
	st -y,R18
	st -y,R19
	st -y,R24
	st -y,R25
	st -y,R26
	st -y,R27
	st -y,R30
	st -y,R31
	in R0,0x3f
	st -y,R0
	.dbline -1
	.dbline 422
; }
; 
; #pragma interrupt_handler timer0_ocm_isr:16
; void timer0_ocm_isr(void)
; {
	.dbline 423
;    TCCR0 = 0x00;
	clr R2
	out 0x33,R2
	.dbline 424
;    TCNT0 = 0x00;
	out 0x32,R2
	.dbline 425
;    UART_U7_TX_EN;
	sbi 0x3,3
	.dbline 426
;    uart0Transmit(uart0_tx_data);
	lds R16,_uart0_tx_data
	xcall _uart0Transmit
	.dbline -2
L55:
	.dbline 0 ; func end
	ld R0,y+
	out 0x3f,R0
	ld R31,y+
	ld R30,y+
	ld R27,y+
	ld R26,y+
	ld R25,y+
	ld R24,y+
	ld R19,y+
	ld R18,y+
	ld R17,y+
	ld R16,y+
	ld R9,y+
	ld R8,y+
	ld R7,y+
	ld R6,y+
	ld R5,y+
	ld R4,y+
	ld R3,y+
	ld R2,y+
	ld R1,y+
	ld R0,y+
	reti
	.dbend
	.dbfunc e getAudioGroups _getAudioGroups fV
	.even
_getAudioGroups::
	.dbline -1
	.dbline 431
; }
; //XTM4-Add End
; 
; void getAudioGroups(void)
; {
	.dbline 432
;    group1 = audio_select1 >> 1;
	lds R2,_audio_select1
	lsr R2
	sts _group1,R2
	.dbline 433
;    group2 = group1 + 1;
	mov R24,R2
	subi R24,255    ; addi 1
	sts _group2,R24
	.dbline 435
;    
;    if ((pGroup1 != group1) || (pGroup2 != group2))
	lds R3,_pGroup1
	cp R3,R2
	brne L59
X17:
	lds R3,_pGroup2
	cp R3,R24
	breq L57
X18:
L59:
	.dbline 436
;    {
	.dbline 437
;       setDmxGroupSelect(AUDIO_GROUP1, group1);
	lds R18,_group1
	ldi R16,1
	xcall _setDmxGroupSelect
	.dbline 438
; 	  setDmxGroupSelect(AUDIO_GROUP2, group2);
	lds R18,_group2
	ldi R16,2
	xcall _setDmxGroupSelect
	.dbline 439
;    }
L57:
	.dbline 441
;    
;    pGroup1 = group1;
	lds R2,_group1
	sts _pGroup1,R2
	.dbline 442
;    pGroup2 = group2;
	lds R2,_group2
	sts _pGroup2,R2
	.dbline -2
L56:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getSelectedInput _getSelectedInput fV
	.even
_getSelectedInput::
	.dbline -1
	.dbline 460
; 
; //XTM4-Add Start
; /*   swapAud = audio_swap1;
;    
;    if (swapAud != pSwapAud)
;    {
;       if (swapAud)
; 	     setSwapAes();
;       else
; 	     clearSwapAes();
;    }
;    
;    pSwapAud = swapAud;*/
; //XTM4-Add End
; }
; 
; void getSelectedInput(void)
; {
	.dbline 462
; //XTM4-Rem   input = input_select1;
;    input = input_select1 >> 4; //XTM4-Add
	lds R24,_input_select1
	swap R24
	andi R24,#0x0F
	sts _input,R24
	.dbline -2
L60:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e processLockStatus _processLockStatus fV
;       standard -> R10
	.even
_processLockStatus::
	st -y,R10
	mov R10,R16
	.dbline -1
	.dbline 469
; }
; 
; /**
;  *
;  */
; void processLockStatus(uint8 standard)
; {
	.dbline 470
;    if ((standard != UNLOCKED) && (pStandard == UNLOCKED))
	tst R10
	breq L62
X19:
	lds R2,_pStandard
	tst R2
	brne L62
X20:
	.dbline 471
;    {
	.dbline 472
;   	  initSi5324(1);
	ldi R16,1
	xcall _initSi5324
	.dbline 473
; 	  si5324SetupPll(1, standard);
	mov R18,R10
	ldi R16,1
	xcall _si5324SetupPll
	.dbline 475
; //	  si5324Bypass(YES);      
; 	  iCal = YES;
	ldi R24,1
	sts _iCal,R24
	.dbline 476
;       txClock = UNLOCKED;
	clr R2
	sts _txClock,R2
	.dbline 477
; 	  txClockCounter = 0;
	clr R3
	sts _txClockCounter+1,R3
	sts _txClockCounter,R2
	.dbline 478
;    }
L62:
	.dbline 480
; 
;    pStandard = standard;
	sts _pStandard,R10
	.dbline -2
L61:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r standard 10 c
	.dbend
	.dbfunc e debounceCableCd _debounceCableCd fc
;           temp -> R20
;             cd -> R16
	.even
_debounceCableCd::
	st -y,R20
	.dbline -1
	.dbline 487
; }
; 
; /**
;  *
;  */
; uint8 debounceCableCd(uint8 cd)
; {
	.dbline 488
;    uint8  temp = UNLOCKED;
	clr R20
	.dbline 490
;    
;    if (cd == UNLOCKED)
	tst R16
	brne L65
X21:
	.dbline 491
;    {
	.dbline 492
;       cableCounter = 0;
	clr R2
	clr R3
	sts _cableCounter+1,R3
	sts _cableCounter,R2
	.dbline 493
; 	  temp = UNLOCKED;
	.dbline 494
;    }
	xjmp L66
L65:
	.dbline 495
;    else if (cd == LOCKED)
	cpi R16,1
	brne L67
X22:
	.dbline 496
;    {
	.dbline 497
;       if (cableCounter < CABLE_DEBOUNCE_VAL)
	lds R24,_cableCounter
	lds R25,_cableCounter+1
	cpi R24,15
	ldi R30,0
	cpc R25,R30
	brsh L69
X23:
	.dbline 498
;       {
	.dbline 499
;          cableCounter++;
	adiw R24,1
	sts _cableCounter+1,R25
	sts _cableCounter,R24
	.dbline 500
;       }	
	xjmp L70
L69:
	.dbline 502
;       else
;       { 	
	.dbline 503
;          temp = LOCKED;
	ldi R20,1
	.dbline 504
;       }
L70:
	.dbline 505
;    }
L67:
L66:
	.dbline 507
;       
;    return temp;
	mov R16,R20
	.dbline -2
L64:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r temp 20 c
	.dbsym r cd 16 c
	.dbend
	.dbfunc e debounceTxClock _debounceTxClock fc
;           temp -> R20
;            clk -> R16
	.even
_debounceTxClock::
	st -y,R20
	.dbline -1
	.dbline 514
; }
; 
; /**
;  *
;  */
; uint8 debounceTxClock(uint8 clk)
; {
	.dbline 515
;    uint8  temp = UNLOCKED;
	clr R20
	.dbline 517
;    
;    if (clk == UNLOCKED)
	tst R16
	brne L72
X24:
	.dbline 518
;    {
	.dbline 519
;       txClockCounter = 0;
	clr R2
	clr R3
	sts _txClockCounter+1,R3
	sts _txClockCounter,R2
	.dbline 520
; 	  temp = UNLOCKED;
	.dbline 521
;    }
	xjmp L73
L72:
	.dbline 522
;    else if (clk == LOCKED)
	cpi R16,1
	brne L74
X25:
	.dbline 523
;    {
	.dbline 524
;       if (txClockCounter < CLOCK_DEBOUNCE_VAL)
	lds R24,_txClockCounter
	lds R25,_txClockCounter+1
	cpi R24,10
	ldi R30,0
	cpc R25,R30
	brsh L76
X26:
	.dbline 525
;       {
	.dbline 526
;          txClockCounter++;
	adiw R24,1
	sts _txClockCounter+1,R25
	sts _txClockCounter,R24
	.dbline 527
;       }	
	xjmp L77
L76:
	.dbline 529
;       else
;       { 	
	.dbline 530
;          temp = LOCKED;
	ldi R20,1
	.dbline 531
;       }
L77:
	.dbline 532
;    }
L74:
L73:
	.dbline 534
;    
;    return temp;
	mov R16,R20
	.dbline -2
L71:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r temp 20 c
	.dbsym r clk 16 c
	.dbend
	.dbfunc e debounceVidStandard _debounceVidStandard fc
;           temp -> R10
;           lock -> R16
	.even
_debounceVidStandard::
	st -y,R10
	.dbline -1
	.dbline 541
; }
; 
; /**
;  *
;  */
; uint8 debounceVidStandard(uint8 lock)
; {
	.dbline 542
;    uint8  temp = UNLOCKED;
	clr R10
	.dbline 544
;    
;    if (lock == UNLOCKED)
	tst R16
	brne L79
X27:
	.dbline 545
;    {
	.dbline 546
;       rxLockCounter = 0;
	clr R2
	clr R3
	sts _rxLockCounter+1,R3
	sts _rxLockCounter,R2
	.dbline 547
; 	  temp = UNLOCKED;
	.dbline 548
;    }
	xjmp L80
L79:
	.dbline 549
;    else if (lock != UNLOCKED)
	tst R16
	breq L81
X28:
	.dbline 550
;    {
	.dbline 551
;       if (rxLockCounter < SDI_DEBOUNCE_VAL)
	lds R24,_rxLockCounter
	lds R25,_rxLockCounter+1
	cpi R24,30
	ldi R30,0
	cpc R25,R30
	brsh L83
X29:
	.dbline 552
;       {
	.dbline 553
;          rxLockCounter++;
	adiw R24,1
	sts _rxLockCounter+1,R25
	sts _rxLockCounter,R24
	.dbline 554
;       }	
	xjmp L84
L83:
	.dbline 556
;       else
;       { 	
	.dbline 557
;          temp = lock;
	mov R10,R16
	.dbline 558
;       }
L84:
	.dbline 559
;    }
L81:
L80:
	.dbline 561
;     
;    return temp;
	mov R16,R10
	.dbline -2
L78:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r temp 10 c
	.dbsym r lock 16 c
	.dbend
	.dbfunc e debounceAudio1Detect _debounceAudio1Detect fc
;           temp -> R20
;            aud -> R16
	.even
_debounceAudio1Detect::
	st -y,R20
	.dbline -1
	.dbline 568
; }
; 
; /**
;  *
;  */
; uint8 debounceAudio1Detect(uint8 aud)
; {
	.dbline 569
;    uint8  temp = UNLOCKED;
	clr R20
	.dbline 571
;    
;    if (aud == UNLOCKED)
	tst R16
	brne L86
X30:
	.dbline 572
;    {
	.dbline 573
;       audio1DetectCounter = 0;
	clr R2
	clr R3
	sts _audio1DetectCounter+1,R3
	sts _audio1DetectCounter,R2
	.dbline 574
; 	  temp = UNLOCKED;
	.dbline 575
;    }
	xjmp L87
L86:
	.dbline 576
;    else if (aud == LOCKED)
	cpi R16,1
	brne L88
X31:
	.dbline 577
;    {
	.dbline 578
;       if (audio1DetectCounter < AUDIO_DEBOUNCE_VAL)
	lds R24,_audio1DetectCounter
	lds R25,_audio1DetectCounter+1
	cpi R24,10
	ldi R30,0
	cpc R25,R30
	brsh L90
X32:
	.dbline 579
;       {
	.dbline 580
;          audio1DetectCounter++;
	adiw R24,1
	sts _audio1DetectCounter+1,R25
	sts _audio1DetectCounter,R24
	.dbline 581
;       }	
	xjmp L91
L90:
	.dbline 583
;       else
;       { 	
	.dbline 584
;          temp = LOCKED;
	ldi R20,1
	.dbline 585
;       }
L91:
	.dbline 586
;    }   
L88:
L87:
	.dbline 588
;    
;    return temp;
	mov R16,R20
	.dbline -2
L85:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r temp 20 c
	.dbsym r aud 16 c
	.dbend
	.dbfunc e debounceAudio2Detect _debounceAudio2Detect fc
;           temp -> R20
;            aud -> R16
	.even
_debounceAudio2Detect::
	st -y,R20
	.dbline -1
	.dbline 595
; }
; 
; /**
;  *
;  */
; uint8 debounceAudio2Detect(uint8 aud)
; {
	.dbline 596
;    uint8  temp = UNLOCKED;
	clr R20
	.dbline 598
;    
;    if (aud == UNLOCKED)
	tst R16
	brne L93
X33:
	.dbline 599
;    {
	.dbline 600
;       audio2DetectCounter = 0;
	clr R2
	clr R3
	sts _audio2DetectCounter+1,R3
	sts _audio2DetectCounter,R2
	.dbline 601
; 	  temp = UNLOCKED;
	.dbline 602
;    }
	xjmp L94
L93:
	.dbline 603
;    else if (aud == LOCKED)
	cpi R16,1
	brne L95
X34:
	.dbline 604
;    {
	.dbline 605
;       if (audio2DetectCounter < AUDIO_DEBOUNCE_VAL)
	lds R24,_audio2DetectCounter
	lds R25,_audio2DetectCounter+1
	cpi R24,10
	ldi R30,0
	cpc R25,R30
	brsh L97
X35:
	.dbline 606
;       {
	.dbline 607
;          audio2DetectCounter++;
	adiw R24,1
	sts _audio2DetectCounter+1,R25
	sts _audio2DetectCounter,R24
	.dbline 608
;       }	
	xjmp L98
L97:
	.dbline 610
;       else
;       { 	
	.dbline 611
;          temp = LOCKED;
	ldi R20,1
	.dbline 612
;       }
L98:
	.dbline 613
;    }   
L95:
L94:
	.dbline 615
;    
;    return temp;
	mov R16,R20
	.dbline -2
L92:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r temp 20 c
	.dbsym r aud 16 c
	.dbend
	.dbfunc e main _main fV
	.even
_main::
	.dbline -1
	.dbline 619
; }
; 
; void main(void)
; {
	.dbline 620
;    CLI(); 	   		   		   					   	  //disable all interrupts
	cli
	.dbline 622
; 
;    initWatchDog();									  //initialize peripherals
	xcall _initWatchDog
	.dbline 623
;    initPorts();										  
	xcall _initPorts
	.dbline 624
;    initLeds();
	xcall _initLeds
	.dbline 625
;    initUartControlPin();
	xcall _initUartControlPin
	.dbline 626
;    initTimer0(); //XTM4-Add
	xcall _initTimer0
	.dbline 627
;    initUart0();
	xcall _initUart0
	.dbline 628
;    initXilinxPins();								  
	xcall _initXilinxPins
	.dbline 630
; 
;    SEI(); 		  		   							  //re-enable interrupts
	sei
	.dbline 635
; 
; #define DEBUG_MODE
;    
; #ifdef DEBUG_MODE
;    CLI();
	cli
	.dbline 636
;    enableFpga();
	xcall _enableFpga
	.dbline 637
;    disableFpga();
	xcall _disableFpga
	.dbline 638
;    enableFpga();
	xcall _enableFpga
	xjmp L101
L100:
	.dbline 642
; #endif
; 
;    while (!isFpgaReady())							  //Wait for FPGA to configure
;       WDR();
	wdr
L101:
	.dbline 641
	xcall _isFpgaReady
	tst R16
	breq L100
X36:
	.dbline 644
; 
;    if (isFpgaReady())								  //when FPGA is configured
	xcall _isFpgaReady
	tst R16
	brne X60
	xjmp L106
X60:
X37:
	.dbline 645
;    {
	.dbline 646
;       initXSpi();									  //init spi interface
	xcall _initXSpi
	.dbline 647
;    	  initSSpiSclk();								  //init spi clock for Si5324
	xcall _initSSpiSclk
	.dbline 648
; 	  initSi5335();									  //init Si5335
	xcall _initSi5335
	.dbline 649
;    	  initSi5324(1);								  //init Si5324
	ldi R16,1
	xcall _initSi5324
	.dbline 650
;    	  initExAes();									  //init external aes
	xcall _initExAes
	.dbline 651
;    }
	xjmp L106
L105:
	.dbline 655
; 
; #ifdef DEBUG_MODE
;    while(1)
;    {
	.dbline 656
;       NOP();										  
	nop
	.dbline 657
;    	  WDR();
	wdr
	.dbline 662
;    
;    	  //setCdEqEn(ON);
; 
;    	  // make sure it is not reset
;   	  assertRstEqCdSr(RX1);
	clr R16
	xcall _assertRstEqCdSr
	.dbline 663
;    	  NOP();										  
	nop
	.dbline 664
;    	  clearRstEqCdSr(RX1);
	clr R16
	xcall _clearRstEqCdSr
	.dbline 665
;    	  NOP();										  
	nop
	.dbline 666
;    	  WDR();
	wdr
	.dbline 669
; 
;    	  // bring it to reset
;    	  assertSetEqCdSr(); 						  //set sr latch so tx parts go in reset even if new input is locked
	xcall _assertSetEqCdSr
	.dbline 670
;    	  NOP();
	nop
	.dbline 671
;    	  clearSetEqCdSr();  						  
	xcall _clearSetEqCdSr
	.dbline 672
;    	  NOP();
	nop
	.dbline 673
;    	  WDR();
	wdr
	.dbline 676
; 
;    	  // take it out of reset
;    	  assertRstEqCdSr(RX1);
	clr R16
	xcall _assertRstEqCdSr
	.dbline 677
;    	  NOP();										  
	nop
	.dbline 678
;    	  clearRstEqCdSr(RX1);
	clr R16
	xcall _clearRstEqCdSr
	.dbline 679
;    	  NOP();										  
	nop
	.dbline 680
;    	  WDR();
	wdr
	.dbline 682
; 
;    	  for (test1 = 0; test1 < 0x2E; test1++)
	clr R2
	sts _test1,R2
	xjmp L111
L108:
	.dbline 683
;    	  {
	.dbline 684
;          WDR();
	wdr
	.dbline 685
;       	 test2 = xRead(test1);
	lds R16,_test1
	xcall _xRead
	mov R10,R16
	sts _test2,R10
	.dbline 686
; 	  	 NOP();
	nop
	.dbline 687
;       }
L109:
	.dbline 682
	lds R24,_test1
	subi R24,255    ; addi 1
	sts _test1,R24
L111:
	.dbline 682
	lds R24,_test1
	cpi R24,46
	brlo L108
X38:
	.dbline 689
; 
;       cableCd = getEqCD(input);  	  	              //get cable lock status 
	lds R16,_input
	xcall _getEqCD
	mov R10,R16
	sts _cableCd,R10
	.dbline 690
;    	  NOP();
	nop
	.dbline 691
;    	  WDR();
	wdr
	.dbline 693
; 
;       vidStandard = getVidStandard(input);	          //get sdi deserializer lock status   
	lds R16,_input
	xcall _getVidStandard
	mov R10,R16
	sts _vidStandard,R10
	.dbline 694
;    	  NOP();
	nop
	.dbline 695
;    	  WDR();
	wdr
	.dbline 697
; 
;       processLockStatus(vidStandard);				  //if locked after a nolock, calibrate clocks
	xcall _processLockStatus
	.dbline 698
;    	  NOP();
	nop
	.dbline 699
;    	  WDR();
	wdr
	.dbline 701
; 
;       txClock = si5324GetLockStatus();			  //get calibation lock status
	xcall _si5324GetLockStatus
	mov R10,R16
	sts _txClock,R10
	.dbline 702
;    	  NOP();
	nop
	.dbline 703
;    	  WDR();
	wdr
	.dbline 705
; 
;       for (test1 = 0; test1 < 143; test1++)
	clr R2
	sts _test1,R2
	xjmp L115
L112:
	.dbline 706
;       {
	.dbline 707
;          WDR();
	wdr
	.dbline 709
; 	  
; 	     if (test1 == 12)
	lds R24,_test1
	cpi R24,12
	brne L116
X39:
	.dbline 710
; 	        test1 = 19;
	ldi R24,19
	sts _test1,R24
L116:
	.dbline 712
; 	  
; 	  	 if (test1 == 26)
	lds R24,_test1
	cpi R24,26
	brne L118
X40:
	.dbline 713
; 	     	test1 = 31;
	ldi R24,31
	sts _test1,R24
L118:
	.dbline 715
; 
; 	     if (test1 == 37)
	lds R24,_test1
	cpi R24,37
	brne L120
X41:
	.dbline 716
; 	        test1 = 40;
	ldi R24,40
	sts _test1,R24
L120:
	.dbline 718
; 
; 	     if (test1 == 49)
	lds R24,_test1
	cpi R24,49
	brne L122
X42:
	.dbline 719
; 	        test1 = 55;
	ldi R24,55
	sts _test1,R24
L122:
	.dbline 721
; 
;   	     if (test1 == 56)
	lds R24,_test1
	cpi R24,56
	brne L124
X43:
	.dbline 722
; 	        test1 = 128;
	ldi R24,128
	sts _test1,R24
L124:
	.dbline 724
; 
; 	     if (test1 == 133)
	lds R24,_test1
	cpi R24,133
	brne L126
X44:
	.dbline 725
; 	        test1 = 134;
	ldi R24,134
	sts _test1,R24
L126:
	.dbline 727
; 
; 	     if (test1 == 140)
	lds R24,_test1
	cpi R24,140
	brne L128
X45:
	.dbline 728
; 	        test1 = 142;
	ldi R24,142
	sts _test1,R24
L128:
	.dbline 730
; 
;          test2 = sspiRead(SI5324_1, test1);
	lds R18,_test1
	ldi R16,1
	xcall _sspiRead
	mov R10,R16
	sts _test2,R10
	.dbline 731
; 	     NOP();
	nop
	.dbline 732
;       }
L113:
	.dbline 705
	lds R24,_test1
	subi R24,255    ; addi 1
	sts _test1,R24
L115:
	.dbline 705
	lds R24,_test1
	cpi R24,143
	brsh X61
	xjmp L112
X61:
X46:
	.dbline 734
; 
;    	  setTxDcmReset(); 						  //clear dcm reset sr latch
	xcall _setTxDcmReset
	.dbline 735
;    	  NOP();			 
	nop
	.dbline 736
;    	  clearTxDcmReset();
	xcall _clearTxDcmReset
	.dbline 737
;    	  NOP();			 
	nop
	.dbline 738
;    	  WDR();
	wdr
	.dbline 740
; 			
;    	  setTxGtpReset();  						  //clear gtp reset sr latch
	xcall _setTxGtpReset
	.dbline 741
;    	  NOP();			 
	nop
	.dbline 742
;    	  clearTxGtpReset();
	xcall _clearTxGtpReset
	.dbline 743
;    	  NOP();			 
	nop
	.dbline 744
;    	  WDR();
	wdr
	.dbline 746
; 
;    	  setVidFifoReset();						  //clear vidfifo reset sr latch
	xcall _setVidFifoReset
	.dbline 747
;    	  NOP();			 
	nop
	.dbline 748
;    	  clearVidFifoReset();
	xcall _clearVidFifoReset
	.dbline 749
;    	  NOP();			 
	nop
	.dbline 750
;    	  WDR();
	wdr
	.dbline 752
; 			
;    	  setTxReset(); 	  						  //clear tx reset sr latch
	xcall _setTxReset
	.dbline 753
;    	  NOP();			 
	nop
	.dbline 754
;    	  clearTxReset();
	xcall _clearTxReset
	.dbline 755
;    	  NOP();			 
	nop
	.dbline 756
;    	  WDR();
	wdr
	xjmp L131
L130:
	.dbline 759
; 
; 	  while (txClock == 0)
; 	  {
	.dbline 760
;          txClock = si5324GetLockStatus();			  //get calibation lock status
	xcall _si5324GetLockStatus
	mov R10,R16
	sts _txClock,R10
	.dbline 761
;    	     NOP();
	nop
	.dbline 762
;    	     WDR();
	wdr
	.dbline 763
;       }
L131:
	.dbline 758
	lds R2,_txClock
	tst R2
	breq L130
X47:
	.dbline 765
; 	  
; 	  NOP();
	nop
	.dbline 767
; 	  
; 	  si5324ClearLolFlag();
	xcall _si5324ClearLolFlag
	.dbline 768
; 	  si5324ClearFos1Flag();
	xcall _si5324ClearFos1Flag
	.dbline 769
; 	  si5324ClearLos1Flag();
	xcall _si5324ClearLos1Flag
	.dbline 770
; 	  si5324ClearLosxFlag();
	xcall _si5324ClearLosxFlag
	.dbline 772
; 
;    	  for (test1 = 0; test1 < 0x2E; test1++)
	clr R2
	sts _test1,R2
	xjmp L136
L133:
	.dbline 773
;       {
	.dbline 774
;          WDR();
	wdr
	.dbline 775
;          test2 = xRead(test1);
	lds R16,_test1
	xcall _xRead
	mov R10,R16
	sts _test2,R10
	.dbline 776
; 	  	 NOP();
	nop
	.dbline 777
;       }
L134:
	.dbline 772
	lds R24,_test1
	subi R24,255    ; addi 1
	sts _test1,R24
L136:
	.dbline 772
	lds R24,_test1
	cpi R24,46
	brlo L133
X48:
	.dbline 779
; 
;       NOP();
	nop
	.dbline 781
; 
;       for (test1 = 0; test1 < 143; test1++)
	clr R2
	sts _test1,R2
	xjmp L140
L137:
	.dbline 782
;       {
	.dbline 783
;          WDR();
	wdr
	.dbline 785
; 	  
; 	     if (test1 == 12)
	lds R24,_test1
	cpi R24,12
	brne L141
X49:
	.dbline 786
; 	        test1 = 19;
	ldi R24,19
	sts _test1,R24
L141:
	.dbline 788
; 	  
; 	  	 if (test1 == 26)
	lds R24,_test1
	cpi R24,26
	brne L143
X50:
	.dbline 789
; 	     	test1 = 31;
	ldi R24,31
	sts _test1,R24
L143:
	.dbline 791
; 
; 	     if (test1 == 37)
	lds R24,_test1
	cpi R24,37
	brne L145
X51:
	.dbline 792
; 	        test1 = 40;
	ldi R24,40
	sts _test1,R24
L145:
	.dbline 794
; 
; 	     if (test1 == 49)
	lds R24,_test1
	cpi R24,49
	brne L147
X52:
	.dbline 795
; 	        test1 = 55;
	ldi R24,55
	sts _test1,R24
L147:
	.dbline 797
; 
;   	     if (test1 == 56)
	lds R24,_test1
	cpi R24,56
	brne L149
X53:
	.dbline 798
; 	        test1 = 128;
	ldi R24,128
	sts _test1,R24
L149:
	.dbline 800
; 
; 	     if (test1 == 133)
	lds R24,_test1
	cpi R24,133
	brne L151
X54:
	.dbline 801
; 	        test1 = 134;
	ldi R24,134
	sts _test1,R24
L151:
	.dbline 803
; 
; 	     if (test1 == 140)
	lds R24,_test1
	cpi R24,140
	brne L153
X55:
	.dbline 804
; 	        test1 = 142;
	ldi R24,142
	sts _test1,R24
L153:
	.dbline 806
; 
;          test2 = sspiRead(SI5324_1, test1);
	lds R18,_test1
	ldi R16,1
	xcall _sspiRead
	mov R10,R16
	sts _test2,R10
	.dbline 807
; 	     NOP();
	nop
	.dbline 808
;       }
L138:
	.dbline 781
	lds R24,_test1
	subi R24,255    ; addi 1
	sts _test1,R24
L140:
	.dbline 781
	lds R24,_test1
	cpi R24,143
	brsh X62
	xjmp L137
X62:
X56:
	.dbline 830
; 
; /*	  test1 = si5324GetLosxFlag();
; 	  NOP();
; 	  while (test1 == 1)
; 	  {
; 	     test1 = si5324GetLosxFlag();
;    	     NOP();
;    	     WDR();
; 	  }
; 	  NOP();*/
; 
; /*      test1 = si5324GetLos1Flag();
; 	  NOP();
; 	  while (test1 == 1)
; 	  {
; 	     test1 = si5324GetLos1Flag();
;    	     NOP();
;    	     WDR();
; 	  }
; 	  NOP();*/
; 	  
; 	  test1 = si5324GetLolFlag();
	xcall _si5324GetLolFlag
	mov R10,R16
	sts _test1,R10
	.dbline 831
; 	  NOP();
	nop
	xjmp L156
L155:
	.dbline 833
; 	  while (test1 == 1)
; 	  {
	.dbline 834
; 	     test1 = si5324GetLolFlag();
	xcall _si5324GetLolFlag
	mov R10,R16
	sts _test1,R10
	.dbline 835
;    	     NOP();
	nop
	.dbline 836
;    	     WDR();
	wdr
	.dbline 837
; 	  }
L156:
	.dbline 832
	lds R24,_test1
	cpi R24,1
	breq L155
X57:
	.dbline 838
; 	  NOP();
	nop
	.dbline 840
; 
; 	  test1 = si5324GetFos1Flag();
	xcall _si5324GetFos1Flag
	mov R10,R16
	sts _test1,R10
	.dbline 841
; 	  NOP();
	nop
	xjmp L159
L158:
	.dbline 843
; 	  while (test1 == 1)
; 	  {
	.dbline 844
; 	     test1 = si5324GetFos1Flag();
	xcall _si5324GetFos1Flag
	mov R10,R16
	sts _test1,R10
	.dbline 845
;    	     NOP();
	nop
	.dbline 846
;    	     WDR();
	wdr
	.dbline 847
; 	  }
L159:
	.dbline 842
	lds R24,_test1
	cpi R24,1
	breq L158
X58:
	.dbline 848
; 	  NOP();
	nop
	.dbline 849
;    }	  
L106:
	.dbline 654
	xjmp L105
X59:
	.dbline -2
L99:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile C:\Ali\Projects\DEMUX4\Software\Atmel\V010000\demux4.c
_gr2Audio::
	.blkb 1
	.dbsym e gr2Audio _gr2Audio c
_gr1Audio::
	.blkb 1
	.dbsym e gr1Audio _gr1Audio c
_swapAud::
	.blkb 1
	.dbsym e swapAud _swapAud c
_audio_swap1::
	.blkb 1
	.dbsym e audio_swap1 _audio_swap1 c
_uart0_tx_data::
	.blkb 1
	.dbsym e uart0_tx_data _uart0_tx_data c
_uart_rx_data1::
	.blkb 1
	.dbsym e uart_rx_data1 _uart_rx_data1 c
_uart_rx_data0::
	.blkb 1
	.dbsym e uart_rx_data0 _uart_rx_data0 c
_vidInfo::
	.blkb 5
	.dbstruct 0 5 _VidInfo
	.dbfield 0 standard c
	.dbfield 1 format c
	.dbfield 2 mValue c
	.dbfield 3 scan c
	.dbfield 4 rate c
	.dbend
	.dbsym e vidInfo _vidInfo S[_VidInfo]
_input_select1::
	.blkb 1
	.dbsym e input_select1 _input_select1 c
_audio_select1::
	.blkb 1
	.dbsym e audio_select1 _audio_select1 c
_rxDataBuffer::
	.blkb 10
	.dbsym e rxDataBuffer _rxDataBuffer A[10:10]c
; #endif
; 
; #ifndef DEBUG_MODE
;    while(1)		  	   	 	   	  				  	  //main loop
;    {
; 	  WDR();
; 	  
; 	  cableCd = getEqCD(input);  	  	              //get cable lock status 
; 	  
; 	  if (input != pInput)					          //check if input has changed	  
; 	  {
; 	  	 cableCd = UNLOCKED;				          //assume cable unlocked even if its locked
; 	  	 selectInput(input);				          //select input in FPGA
; 		 assertSetEqCdSr(); 						  //set sr latch so tx parts go in reset even if new input is locked
; 		 NOP();										  
; 		 clearSetEqCdSr();  						  
; 	  }
; 	  pInput = input;						          //save current input for next round	 	  
; 
; 	  cableCd = debounceCableCd(cableCd);             //debounce cable lock status
; 	  
; 	  if (cableCd == UNLOCKED)						  //if a no lock has been read, clear sr latch
; 	  {
; 	     assertRstEqCdSr(RX1);
; 	     clearRstEqCdSr(RX1);
; 	  }
; 
;       vidStandard = getVidStandard(input);	          //get sdi deserializer lock status   
; 
; 	  if (cableCd == UNLOCKED)				          //if cable is unlocked  
; 	     vidStandard = UNLOCKED;			          //don't trust sdi status, assume unlocked
; 
; 	  if (vidStandard == LOCK_3GB)					  //disable 3G level B for now
; 	     vidStandard = UNLOCKED;
; 	  	 
; 	  vidStandard = debounceVidStandard(vidStandard); //debounce sdi lock status
; 
; 	  if (vidStandard == UNLOCKED)					  // if sdi is unlocked
; 	  {
; 	  	 setDemuxReset(1);	    					  //reset demux core
; 	  	 setAesGenReset(1);							  //reset aes core
; 	  	 setAesGenReset(2);							  //reset aes core
; 		 iCal = NO;	 								  //disable ical
; 	  	 setSdiLed(OFF);							  //turn off sdi led
; 
;     	 setGr1Led(OFF); //Test-Add
; 	     setGr2Led(OFF); //Test-Add
; 	  }	  
; 	  else											  //if sdi is locked
; 	  {
; 	  	 if (vidStandard != LOCK_SD)				  //if format is not SD
; 		    clearDemuxReset(1);						  //demux core out of reset
; 
; 	     setSdiLed(ON);								  //turn on sdi led
;       }
; 
; 	  processLockStatus(vidStandard);				  //if locked after a nolock, calibrate clocks
;       
; 	  if (iCal == YES)								  //if a calibration has started after acquiring lock
; 	  {
; 	     txClock = si5324GetLockStatus();			  //get calibation lock status
; 		 txClock = debounceTxClock(txClock);		  //debounce calibration lock status
;  		 
; 		 if (txClock == LOCKED)						  //if calibration was successful
; 		 {
; 		    iCal = NO;								  //disable calibration
; 	  		
; 		    setTxDcmReset(); 						  //clear dcm reset sr latch
; 			NOP();			 
; 		 	clearTxDcmReset();
; 			wait(100);
; 			
; 	     	setTxGtpReset();  						  //clear gtp reset sr latch
; 			NOP();			 
; 			clearTxGtpReset();
; 	  		wait(100);
; 
;  		    setVidFifoReset();						  //clear vidfifo reset sr latch
; 			NOP();			  
; 	  		clearVidFifoReset();
; 	  		wait(10);
; 			
; 	  	    setTxReset(); 	  						  //clear tx reset sr latch
; 			NOP();			 									
; 	  		clearTxReset();
; 
; 	  	    if (vidStandard == LOCK_SD)				  //if format is SD
; 		       clearDemuxReset(1);					  //demux core out of reset
; 
; 	     	setGr1Led(ON); //Test-Add
; 	     	setGr2Led(ON); //Test-Add
; 	     }
; 	  }  	  
; 	  
; 	  gr1Audio = getAudioDetect(1);					  //get first group audio detect
; 	  gr2Audio = getAudioDetect(2);					  //get second group audio detect
; 	  gr1Audio = debounceAudio1Detect(gr1Audio);	  //debounce first group audio detect
; 	  gr2Audio = debounceAudio2Detect(gr2Audio);	  //debounce second group audio detect
; 
; 	  if (gr1Audio == LOCKED)						  //if first group audio detected
; 	     clearAesGenReset(1);						  //take aes generators out of reset
; 	  else 											  //otherwise
; 	     setAesGenReset(1);							  //keep aes generators in reset			 
; 	  
; 	  if (gr2Audio == LOCKED)						  //if second group audio is detected
; 	     clearAesGenReset(2);						  //take aes generators out of reset
; 	  else											  //otherwise
; 	     setAesGenReset(2);							  //keep aes generators in reset
; 
; 	  getAudioGroups();					  	   		  //get audio groups selected from uart
; 	  getSelectedInput();							  //get input selected from uart
;    }
; #endif
; }
