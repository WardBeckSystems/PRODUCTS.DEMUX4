	.module demux4.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\V010000\demux4.c
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\V010000\demux4.c
_fpgaTimer::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\V010000\demux4.c
	.dbsym e fpgaTimer _fpgaTimer i
_test1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\V010000\demux4.c
	.dbsym e test1 _test1 c
_test2::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\V010000\demux4.c
	.dbsym e test2 _test2 c
_iCal::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\V010000\demux4.c
	.dbsym e iCal _iCal c
_input::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\V010000\demux4.c
	.dbsym e input _input c
_pInput::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\V010000\demux4.c
	.dbsym e pInput _pInput c
_group1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\V010000\demux4.c
	.dbsym e group1 _group1 c
_group2::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\V010000\demux4.c
	.dbsym e group2 _group2 c
_pGroup1::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\V010000\demux4.c
	.dbsym e pGroup1 _pGroup1 c
_pGroup2::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\V010000\demux4.c
	.dbsym e pGroup2 _pGroup2 c
_cableCd::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\V010000\demux4.c
	.dbsym e cableCd _cableCd c
_cableCounter::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\V010000\demux4.c
	.dbsym e cableCounter _cableCounter c
_rxDataPointer::
	.blkw 1
	.area idata
	.word _rxDataBuffer
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\V010000\demux4.c
	.dbsym e rxDataPointer _rxDataPointer pc
_vidStandard::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\V010000\demux4.c
	.dbsym e vidStandard _vidStandard c
_pStandard::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\V010000\demux4.c
	.dbsym e pStandard _pStandard c
_txClock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\V010000\demux4.c
	.dbsym e txClock _txClock c
_txClockCounter::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\V010000\demux4.c
	.dbsym e txClockCounter _txClockCounter c
_rxLockCounter::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\V010000\demux4.c
	.dbsym e rxLockCounter _rxLockCounter c
_uart_byte1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\V010000\demux4.c
	.dbsym e uart_byte1 _uart_byte1 c
_pSwapAud::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\V010000\demux4.c
	.dbsym e pSwapAud _pSwapAud c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\V010000\demux4.c
	.dbfunc e initPorts _initPorts fV
	.even
_initPorts::
	.dbline -1
	.dbline 68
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
; #define CABLE_DEBOUNCE_VAL	10
; #define SDI_DEBOUNCE_VAL	50
; #define CLOCK_DEBOUNCE_VAL	10
; 
; /******************************************************/
; uint16 fpgaTimer = 0; //Just a counter to give FPGA some time to configure
; 
; uint8 test1 = 0;
; uint8 test2 = 0;
; 
; uint8 iCal = NO;
; uint8 input = RX1;
; uint8 pInput = RX1;
; 
; uint8 group1 = 0;
; uint8 group2 = 1;
; uint8 pGroup1 = 0xFF;
; uint8 pGroup2 = 0xFF;
; 
; uint8 cableCd = UNLOCKED;
; uint8 cableCounter = 0; 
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
; uint8 txClockCounter = 0;
; 
; uint8 rxLockCounter = 0;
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
; /******************************************************/
; 
; /**
;  * Initialize all Ports
;  */
; void initPorts(void)
; {
	.dbline 73
;    // all ports are tri-stated on bootup (DDRx = 0, PORTx = 0)
; 
;    // {ALTERA11|ALTERA10|ALTERA9|ALTERA8|-|-|-|-}
;    // {   I    |    I   |   I   |   I   |I|I|I|I}
;    PORTA = 0x00;
	clr R2
	out 0x1b,R2
	.dbline 74
;    DDRA  = 0x00;
	out 0x1a,R2
	.dbline 78
;    
;    // {DIP8|DIP7|DIP6|DIP5|DIP4|DIP3|DIP2|DIP1}
;    // { I  | I  | I  | I  | I  | I  | I  | I  }
;    PORTB = 0x00;
	out 0x18,R2
	.dbline 79
;    DDRB  = 0x00;
	out 0x17,R2
	.dbline 83
;    
;    // {ALTERA7|ALTERA6|ALTERA5|ALTERA4|ALTERA3|ALTERA2|ALTERA1|ALTERA0}
;    // {   I   |   I   |   I   |   I   |   I   |   I   |   I   |   I   }
;    PORTC = 0x00;
	out 0x15,R2
	.dbline 84
;    DDRC  = BIT4;
	ldi R24,16
	out 0x14,R24
	.dbline 88
;    
;    // {-|-|-|CONF_CSO_B|CONF_DIN|CONF_MOSI|CONF_CCLK|FPGA_PROG_B}
;    // {I|I|I|    I     |    I   |    I    |    I    |     O     }
;    PORTD = 0x00;
	out 0x12,R2
	.dbline 89
;    DDRD  = BIT0;
	ldi R24,1
	out 0x11,R24
	.dbline 93
;    
;    // {SDI_LED|GR1_LED|GR2_LED|-|U7_TX_EN|-|-|-}
;    // {   O   |   O   |   O   |I|    O   |I|I|I}
;    PORTE = 0x00;
	out 0x3,R2
	.dbline 94
;    DDRE  = (BIT7|BIT6|BIT5|BIT3);
	ldi R24,232
	out 0x2,R24
	.dbline 98
;    
;    // {-|-|-|-|-|-|-|-}
;    // {I|I|I|I|I|I|I|I}
;    PORTF = 0x00;
	sts 98,R2
	.dbline 99
;    DDRF  = 0x00;
	sts 97,R2
	.dbline 103
;    
;    // {CONF_INIT_B|CONF_DONE|-|-|-}
;    // {     I     |    I    |I|I|I}
;    PORTG = 0x00;
	sts 101,R2
	.dbline 104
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
	.dbline 111
; }
; 
; /**
;  * wait for some time
;  */
; void wait(uint16 delay)
; {
	xjmp L4
L3:
	.dbline 113
;    while(delay)
;    {
	.dbline 114
;       WDR();
	wdr
	.dbline 115
; 	  delay--;
	subi R16,1
	sbci R17,0
	.dbline 116
;    }
L4:
	.dbline 112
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
	.dbline 123
; }
; 
; /**
;  * Initializing WatchDog
;  */
; void initWatchDog(void)
; {
	.dbline 124
;    WDR(); 
	wdr
	.dbline 125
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
	.dbline 132
; }
; 
; /**
;  * Initializing LEDs
;  */
; void initLeds(void)
; {
	.dbline 133
;     SDI_LED_PORT &= ~SDI_LED_BIT;
	cbi 0x3,7
	.dbline 134
; 	SDI_LED_DDR |= SDI_LED_BIT;
	sbi 0x2,7
	.dbline 136
; 	
; 	GR1_LED_PORT &= ~GR1_LED_BIT;
	cbi 0x3,6
	.dbline 137
; 	GR1_LED_DDR |= GR1_LED_BIT;
	sbi 0x2,6
	.dbline 139
; 	
; 	GR2_LED_PORT &= ~GR2_LED_BIT;
	cbi 0x3,5
	.dbline 140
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
	.dbline 147
; }
; 
; /**
;  * Turn SDI LED On or Off
;  */
; void setSdiLed(uint8 on)
; {
	.dbline 148
;    if (on)
	tst R16
	breq L9
X1:
	.dbline 149
;       SDI_LED_PORT |= SDI_LED_BIT;
	sbi 0x3,7
	xjmp L10
L9:
	.dbline 151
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
	.dbline 158
; } 
;  
; /**
;  * Turn GR1 LED On or Off
;  */
; void setGr1Led(uint8 on)
; {
	.dbline 159
;    if (on)
	tst R16
	breq L12
X2:
	.dbline 160
;       GR1_LED_PORT |= GR1_LED_BIT;
	sbi 0x3,6
	xjmp L13
L12:
	.dbline 162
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
	.dbline 169
; } 
;  
; /**
;  * Turn GR2 LED On or Off
;  */
; void setGr2Led(uint8 on)
; {
	.dbline 170
;    if (on)
	tst R16
	breq L15
X3:
	.dbline 171
;       GR2_LED_PORT |= GR2_LED_BIT;
	sbi 0x3,5
	xjmp L16
L15:
	.dbline 173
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
	.dbline 178
; } 
; 
; //Temporary Test Pins Start
; void initTestPins(void)
; {
	.dbline 179
;    TEST_PORT = 0x00;
	clr R2
	out 0x18,R2
	.dbline 180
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
	.dbline 184
; }
; 
; void setTestPin(uint8 tp)
; {
	.dbline 185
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
	.dbline 189
; }
; 
; void clearTestPin(uint8 tp)
; {
	.dbline 190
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
	.dbline 198
; }
; //Temporary Test Pins End
; 
; /**
;  * Initializing UART Control Pins
;  */
; void initUartControlPin(void)
; {
	.dbline 199
;    UART_TX_RX_PORT &= ~UART_TX_RX_BIT;
	cbi 0x3,3
	.dbline 200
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
	.dbline 211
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
	.dbline 213
;    //make sure Rx and Tx are disabled before setting up
;    UCSR0B &= ~(BIT4|BIT3); 
	in R24,0xa
	andi R24,231
	out 0xa,R24
	.dbline 216
;    //UCSR0B = 
;    // Double mode Disabled, Multi Processor Mode Disabled
;    UCSR0A &= ~(BIT1|BIT0);
	in R24,0xb
	andi R24,252
	out 0xb,R24
	.dbline 219
; 
;    // Asynchronous, No Parity, 1 Stop Bit, 8bit Data
;    UCSR0C |= (BIT2|BIT1);
	lds R24,149
	ori R24,6
	sts 149,R24
	.dbline 222
;    
;    // 9600 Baud -> UBRR = (4.9152MHz/(16 * 9600Hz)) - 1 = 31
;    UBRR0H &= ~(BIT3|BIT2|BIT1|BIT0);
	lds R24,144
	andi R24,240
	sts 144,R24
	.dbline 223
;    UBRR0L = 31;
	ldi R24,31
	out 0x9,R24
	.dbline 228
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
	.dbline 284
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
	.dbline 285
;    UCSR0B &= ~BIT4;
	cbi 0xa,4
	.dbline 286
;    NOP();
	nop
	.dbline 287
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
	.dbline 291
; }
; 
; void uart0Transmit(uint8 data)
; {
	.dbline 292
;    if ((UCSR0A & 0x20) != 0)
	sbis 0xb,5
	rjmp L24
X4:
	.dbline 293
;    {	  	
	.dbline 294
;       UDR0 = data;
	out 0xc,R16
	.dbline 295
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
	.dbline 299
; }
; 
; void processUart(void)
; {
	.dbline 300
;    if (uart_byte1 == NO)
	lds R2,_uart_byte1
	tst R2
	brne L27
X5:
	.dbline 301
;    {
	.dbline 302
;       if ((uart_rx_data0 & BIT7) != 0)
	lds R2,_uart_rx_data0
	sbrs R2,7
	rjmp L28
X6:
	.dbline 303
; 	  {
	.dbline 304
; 	     uart_rx_data1 = uart_rx_data0;
	sts _uart_rx_data1,R2
	.dbline 305
; 	     uart_byte1 = YES;
	ldi R24,1
	sts _uart_byte1,R24
	.dbline 306
; 	  }
	.dbline 307
;    }
	xjmp L28
L27:
	.dbline 308
;    else if ((uart_rx_data0 & BIT7) == 0)
	lds R2,_uart_rx_data0
	sbrc R2,7
	rjmp L31
X7:
	.dbline 309
;    {
	.dbline 310
;       uart_byte1 = NO;
	clr R2
	sts _uart_byte1,R2
	.dbline 311
; 	  uart_rx_data0 = uart_rx_data1;
	lds R2,_uart_rx_data1
	sts _uart_rx_data0,R2
	.dbline 313
; 	  
; 	  if (uart_rx_data0 == 0xFF)
	mov R24,R2
	cpi R24,255
	brne L33
X8:
	.dbline 314
; 	  {
	.dbline 315
; 	     NOP();
	nop
	.dbline 316
; 	  }
	xjmp L32
L33:
	.dbline 317
; 	  else if (uart_rx_data0 == 0xE8) //is demux present?
	lds R24,_uart_rx_data0
	cpi R24,232
	brne L35
X9:
	.dbline 318
; 	  {
	.dbline 319
; 	     uart0_tx_data = 0xE0;
	ldi R24,224
	sts _uart0_tx_data,R24
	.dbline 320
; 		 TCNT0 = 30;
	ldi R24,30
	out 0x32,R24
	.dbline 321
;          TCCR0 |= 0x07;
	in R24,0x33
	ori R24,7
	out 0x33,R24
	.dbline 322
; 	  }
	xjmp L32
L35:
	.dbline 323
; 	  else if ((uart_rx_data0 & 0xE0) == 0xE0)
	lds R24,_uart_rx_data0
	andi R24,224
	cpi R24,224
	brne L32
X10:
	.dbline 324
; 	  {
	.dbline 325
; 		 audio_select1 = (uart_rx_data0 & (BIT2 | BIT1));
	lds R24,_uart_rx_data0
	andi R24,6
	sts _audio_select1,R24
	.dbline 326
; 		 audio_swap1 = uart_rx_data0 & BIT0;
	lds R24,_uart_rx_data0
	andi R24,1
	sts _audio_swap1,R24
	.dbline 327
; 		 input_select1 = uart_rx_data0 & BIT4;
	lds R24,_uart_rx_data0
	andi R24,16
	sts _input_select1,R24
	.dbline 329
; 		 
; 		 if (vidStandard == UNLOCKED)
	lds R2,_vidStandard
	tst R2
	brne L39
X11:
	.dbline 330
; 		    uart0_tx_data = 0x02;
	ldi R24,2
	sts _uart0_tx_data,R24
	xjmp L40
L39:
	.dbline 332
;          else
; 		    uart0_tx_data = 0x00;
	clr R2
	sts _uart0_tx_data,R2
L40:
	.dbline 333
;          TCCR0 |= 0x07;
	in R24,0x33
	ori R24,7
	out 0x33,R24
	.dbline 334
; 	  }
	.dbline 335
;    }
	xjmp L32
L31:
	.dbline 337
;    else
;    {
	.dbline 338
;       uart_rx_data0 = 0;
	clr R2
	sts _uart_rx_data0,R2
	.dbline 339
; 	  uart_rx_data1 = 0;
	sts _uart_rx_data1,R2
	.dbline 340
; 	  uart_byte1 = NO; 
	sts _uart_byte1,R2
	.dbline 341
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
	.dbline 345
; }
; 
; uint8 uart0Receive(void)
; {
	.dbline 349
;    uint8 dummy;
;    uint8 i;
;    
;    if ((UCSR0A & 0x80) != 0)
	sbis 0xb,7
	rjmp L42
X12:
	.dbline 350
;    {
	.dbline 351
;       if ((UCSR0A & 0x1C) == 0) //check for parity, framing and buffer errors
	in R24,0xb
	andi R24,28
	brne L44
X13:
	.dbline 352
;       {
	.dbline 353
;          i = UDR0;
	in R20,0xc
	.dbline 354
;       }
	xjmp L45
L44:
	.dbline 356
;       else
;       {
	.dbline 357
;          dummy = UDR0;
	in R10,0xc
	.dbline 358
; 	     uart0RxReset();   
	xcall _uart0RxReset
	.dbline 359
;          i = 0xFF;
	ldi R20,255
	.dbline 360
;       }
L45:
	.dbline 361
;    }
L42:
	.dbline 363
;    
;    return i;	  
	mov R16,R20
	.dbline -2
L41:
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
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\V010000\demux4.c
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
	.dbline 369
; }
; 
; 
; #pragma interrupt_handler uart0_rx_isr:19
; void uart0_rx_isr(void)
; {
	.dbline 372
;    uint8 dummy;
;    
;    if ((UCSR0A & 0x1C) == 0) //check for parity, framing and buffer errors
	in R24,0xb
	andi R24,28
	brne L47
X14:
	.dbline 373
;    {
	.dbline 374
;       uart_rx_data0 = UDR0;
	in R2,0xc
	sts _uart_rx_data0,R2
	.dbline 375
; 	  processUart();
	xcall _processUart
	.dbline 376
;    }
	xjmp L48
L47:
	.dbline 378
;    else
;    {
	.dbline 379
;       dummy = UDR0;
	in R10,0xc
	.dbline 380
; 	  uart0RxReset();   
	xcall _uart0RxReset
	.dbline 381
;    }
L48:
	.dbline -2
L46:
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
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\V010000\demux4.c
	.dbfunc e uart0_tx_isr _uart0_tx_isr fV
	.even
_uart0_tx_isr::
	st -y,R0
	in R0,0x3f
	st -y,R0
	.dbline -1
	.dbline 387
; }
; 
; 
; #pragma interrupt_handler uart0_tx_isr:21
; void uart0_tx_isr(void)
; {
	.dbline 388
;    UART_U7_RX_EN;
	cbi 0x3,3
	.dbline -2
L49:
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
	.dbline 393
; }
; 
; 
; void initTimer0(void)
; {
	.dbline 394
;    TCCR0 = 0x00;
	clr R2
	out 0x33,R2
	.dbline 395
;    TCNT0 = 0x00;
	out 0x32,R2
	.dbline 396
;    OCR0  = 34;
	ldi R24,34
	out 0x31,R24
	.dbline 397
;    TIMSK |= BIT1;
	in R24,0x37
	ori R24,2
	out 0x37,R24
	.dbline -2
L50:
	.dbline 0 ; func end
	ret
	.dbend
	.area vector(rom, abs)
	.org 60
	jmp _timer0_ocm_isr
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\V010000\demux4.c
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
	.dbline 402
; }
; 
; #pragma interrupt_handler timer0_ocm_isr:16
; void timer0_ocm_isr(void)
; {
	.dbline 403
;    TCCR0 = 0x00;
	clr R2
	out 0x33,R2
	.dbline 404
;    TCNT0 = 0x00;
	out 0x32,R2
	.dbline 405
;    UART_U7_TX_EN;
	sbi 0x3,3
	.dbline 406
;    uart0Transmit(uart0_tx_data);
	lds R16,_uart0_tx_data
	xcall _uart0Transmit
	.dbline -2
L51:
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
	.dbfunc e setAudioGroups _setAudioGroups fV
	.even
_setAudioGroups::
	sbiw R28,1
	.dbline -1
	.dbline 411
; }
; //XTM4-Add End
; 
; void setAudioGroups(void)
; {
	.dbline 412
;    group1 = audio_select1 >> 1;
	lds R2,_audio_select1
	lsr R2
	sts _group1,R2
	.dbline 413
;    group2 = group1 + 1;
	mov R24,R2
	subi R24,255    ; addi 1
	sts _group2,R24
	.dbline 415
;    
;    if ((pGroup1 != group1) || (pGroup2 != group2))
	lds R3,_pGroup1
	cp R3,R2
	brne L55
X15:
	lds R3,_pGroup2
	cp R3,R24
	breq L53
X16:
L55:
	.dbline 416
;    {
	.dbline 417
;       setHdGroupSelect(RX1, AUDIO_GROUP1, group1);
	lds R2,_group1
	std y+0,R2
	ldi R18,1
	clr R16
	xcall _setHdGroupSelect
	.dbline 418
; 	  setHdGroupSelect(RX1, AUDIO_GROUP2, group2);
	lds R2,_group2
	std y+0,R2
	ldi R18,2
	clr R16
	xcall _setHdGroupSelect
	.dbline 419
;    }
L53:
	.dbline 421
;    
;    pGroup1 = group1;
	lds R2,_group1
	sts _pGroup1,R2
	.dbline 422
;    pGroup2 = group2;
	lds R2,_group2
	sts _pGroup2,R2
	.dbline -2
L52:
	.dbline 0 ; func end
	adiw R28,1
	ret
	.dbend
	.dbfunc e setInputVideo _setInputVideo fV
	.even
_setInputVideo::
	.dbline -1
	.dbline 440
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
; void setInputVideo(void)
; {
	.dbline 442
; //XTM4-Rem   input = input_select1;
;       input = input_select1 >> 4; //XTM4-Add
	lds R24,_input_select1
	swap R24
	andi R24,#0x0F
	sts _input,R24
	.dbline -2
L56:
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
	.dbline 450
;    //input = RX2; //Test-Add
; }
; 
; /**
;  *
;  */
; void processLockStatus(uint8 standard)
; {
	.dbline 451
;    if ((standard != UNLOCKED) && (pStandard == UNLOCKED))
	tst R10
	breq L58
X17:
	lds R2,_pStandard
	tst R2
	brne L58
X18:
	.dbline 452
;    {
	.dbline 453
;   	  initSi5324(1);
	ldi R16,1
	xcall _initSi5324
	.dbline 454
; 	  si5324SetupPll(1, standard);
	mov R18,R10
	ldi R16,1
	xcall _si5324SetupPll
	.dbline 455
; 	  iCal = YES;
	ldi R24,1
	sts _iCal,R24
	.dbline 456
;       txClock = UNLOCKED;
	clr R2
	sts _txClock,R2
	.dbline 457
; 	  txClockCounter = 0;
	sts _txClockCounter,R2
	.dbline 458
;    }
L58:
	.dbline 460
; 
;    pStandard = standard;
	sts _pStandard,R10
	.dbline -2
L57:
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
	.dbline 467
; }
; 
; /**
;  *
;  */
; uint8 debounceCableCd(uint8 cd)
; {
	.dbline 468
;    uint8  temp = UNLOCKED;
	clr R20
	.dbline 470
;    
;    if (cd == UNLOCKED)
	tst R16
	brne L61
X19:
	.dbline 471
;    {
	.dbline 472
;       cableCounter = 0;
	clr R2
	sts _cableCounter,R2
	.dbline 473
; 	  temp = UNLOCKED;
	.dbline 474
;    }
	xjmp L62
L61:
	.dbline 475
;    else if (cableCounter == CABLE_DEBOUNCE_VAL)
	lds R24,_cableCounter
	cpi R24,10
	brne L63
X20:
	.dbline 476
;    {
	.dbline 477
;       temp = LOCKED;
	ldi R20,1
	.dbline 478
;    }	
	xjmp L64
L63:
	.dbline 480
;    else
;    { 	
	.dbline 481
;       cableCounter++;
	lds R24,_cableCounter
	subi R24,255    ; addi 1
	sts _cableCounter,R24
	.dbline 482
;    }
L64:
L62:
	.dbline 484
;    
;    return temp;
	mov R16,R20
	.dbline -2
L60:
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
	.dbline 491
; }
; 
; /**
;  *
;  */
; uint8 debounceTxClock(uint8 clk)
; {
	.dbline 492
;    uint8  temp = UNLOCKED;
	clr R20
	.dbline 494
;    
;    if (clk == UNLOCKED)
	tst R16
	brne L66
X21:
	.dbline 495
;    {
	.dbline 496
;       txClockCounter = 0;
	clr R2
	sts _txClockCounter,R2
	.dbline 497
; 	  temp = UNLOCKED;
	.dbline 498
;    }
	xjmp L67
L66:
	.dbline 499
;    else if (txClockCounter == CLOCK_DEBOUNCE_VAL)
	lds R24,_txClockCounter
	cpi R24,10
	brne L68
X22:
	.dbline 500
;    {
	.dbline 501
;       temp = LOCKED;
	ldi R20,1
	.dbline 502
;    }	
	xjmp L69
L68:
	.dbline 504
;    else
;    { 	
	.dbline 505
;       txClockCounter++;
	lds R24,_txClockCounter
	subi R24,255    ; addi 1
	sts _txClockCounter,R24
	.dbline 506
;    }
L69:
L67:
	.dbline 508
;    
;    return temp;
	mov R16,R20
	.dbline -2
L65:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r temp 20 c
	.dbsym r clk 16 c
	.dbend
	.dbfunc e debounceRxLock _debounceRxLock fc
;           temp -> R10
;           lock -> R16
	.even
_debounceRxLock::
	st -y,R10
	.dbline -1
	.dbline 515
; }
; 
; /**
;  *
;  */
; uint8 debounceRxLock(uint8 lock)
; {
	.dbline 516
;    uint8  temp = UNLOCKED;
	clr R10
	.dbline 518
;    
;    if (lock == UNLOCKED)
	tst R16
	brne L71
X23:
	.dbline 519
;    {
	.dbline 520
;       rxLockCounter = 0;
	clr R2
	sts _rxLockCounter,R2
	.dbline 521
; 	  temp = UNLOCKED;
	.dbline 522
;    }
	xjmp L72
L71:
	.dbline 523
;    else if (rxLockCounter == SDI_DEBOUNCE_VAL)
	lds R24,_rxLockCounter
	cpi R24,50
	brne L73
X24:
	.dbline 524
;    {
	.dbline 525
;       temp = lock;
	mov R10,R16
	.dbline 526
;    }	
	xjmp L74
L73:
	.dbline 528
;    else
;    { 	
	.dbline 529
;       rxLockCounter++;
	lds R24,_rxLockCounter
	subi R24,255    ; addi 1
	sts _rxLockCounter,R24
	.dbline 530
;    }
L74:
L72:
	.dbline 532
;    
;    return temp;
	mov R16,R10
	.dbline -2
L70:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbsym r temp 10 c
	.dbsym r lock 16 c
	.dbend
	.dbfunc e main _main fV
	.even
_main::
	.dbline -1
	.dbline 538
; }
; 
; //#define TEST
; 
; void main(void)
; {
	.dbline 539
;    CLI(); //disable all interrupts
	cli
	.dbline 541
; 
;    initWatchDog();
	xcall _initWatchDog
	.dbline 542
;    initPorts();
	xcall _initPorts
	.dbline 543
;    initLeds();
	xcall _initLeds
	.dbline 544
;    initUartControlPin();
	xcall _initUartControlPin
	.dbline 545
;    initTimer0(); //XTM4-Add
	xcall _initTimer0
	.dbline 546
;    initUart0();
	xcall _initUart0
	.dbline 547
;    initSSpiSclk();
	xcall _initSSpiSclk
	.dbline 549
; 
;    SEI(); //re-enable interrupts
	sei
	xjmp L77
L76:
	.dbline 553
; 
;    //Wait for FPGA to configure
;    while (!isFpgaReady())
;    {
	.dbline 555
; //      fpgaTimer++;
; 	  WDR();
	wdr
	.dbline 556
;    }
L77:
	.dbline 552
	xcall _isFpgaReady
	tst R16
	breq L76
X25:
	.dbline 558
; 
;    NOP();
	nop
	.dbline 560
;    
;    if (isFpgaReady())
	xcall _isFpgaReady
	tst R16
	brne X34
	xjmp L82
X34:
X26:
	.dbline 561
;    {
	.dbline 562
;       initXilinxPins();
	xcall _initXilinxPins
	.dbline 564
; 	  
; 	  enableFpga();
	xcall _enableFpga
	.dbline 565
; 	  wait(10);
	ldi R16,10
	ldi R17,0
	xcall _wait
	.dbline 566
; 	  disableFpga();
	xcall _disableFpga
	.dbline 567
; 	  wait(10);
	ldi R16,10
	ldi R17,0
	xcall _wait
	.dbline 568
; 	  enableFpga();
	xcall _enableFpga
	.dbline 569
; 	  wait(10);
	ldi R16,10
	ldi R17,0
	xcall _wait
	.dbline 571
;    
;       initXSpi();
	xcall _initXSpi
	.dbline 572
; 	  initSi5335();
	xcall _initSi5335
	.dbline 573
;    	  initSi5324(1);
	ldi R16,1
	xcall _initSi5324
	.dbline 574
;    	  initExAes();
	xcall _initExAes
	.dbline 575
;    }
	xjmp L82
L81:
	.dbline 578
; 
;    while(1)
;    {
	.dbline 579
; 	  WDR();
	wdr
	.dbline 581
; 	  
; 	  cableCd = getEqCD(input);
	lds R16,_input
	xcall _getEqCD
	mov R10,R16
	sts _cableCd,R10
	.dbline 583
; 
; 	  if (input != pInput)
	lds R2,_pInput
	lds R3,_input
	cp R3,R2
	breq L84
X27:
	.dbline 584
; 	  	 cableCd = UNLOCKED;
	clr R2
	sts _cableCd,R2
L84:
	.dbline 585
; 	  pInput = input;	 	  
	lds R2,_input
	sts _pInput,R2
	.dbline 587
; 
; 	  cableCd = debounceCableCd(cableCd);
	lds R16,_cableCd
	xcall _debounceCableCd
	mov R10,R16
	sts _cableCd,R10
	.dbline 589
; 	  
; 	  if (cableCd == UNLOCKED)
	tst R16
	brne L86
X28:
	.dbline 590
; 	  {
	.dbline 591
; 	     setTxGtpReset();           //Reset GTP
	xcall _setTxGtpReset
	.dbline 592
;   		 setVidFifoReset();			//RESET TX FIFO
	xcall _setVidFifoReset
	.dbline 593
; 	  	 setHdDemuxReset(RX1, 1);	//RESET DEMUX CORES
	ldi R18,1
	clr R16
	xcall _setHdDemuxReset
	.dbline 594
; 	  	 setHdDemuxReset(RX1, 2);	//RESET AES CORES
	ldi R18,2
	clr R16
	xcall _setHdDemuxReset
	.dbline 595
; 	  }	  
L86:
	.dbline 596
; 	  vidStandard = getVidStandard(input, cableCd);
	lds R18,_cableCd
	lds R16,_input
	xcall _getVidStandard
	mov R10,R16
	sts _vidStandard,R10
	.dbline 597
; 	  vidStandard = debounceRxLock(vidStandard);
	xcall _debounceRxLock
	mov R10,R16
	sts _vidStandard,R10
	.dbline 599
; 
; 	  if (vidStandard != UNLOCKED)
	tst R16
	breq L88
X29:
	.dbline 600
; 	  {
	.dbline 601
; 	  	 clearHdDemuxReset(RX1, 1);		//DEMUX CORES
	ldi R18,1
	clr R16
	xcall _clearHdDemuxReset
	.dbline 602
; 	  	 clearHdDemuxReset(RX1, 2);		//AES CORES
	ldi R18,2
	clr R16
	xcall _clearHdDemuxReset
	.dbline 603
; 	  }	  
L88:
	.dbline 605
; 
; 	  selectInput(input);
	lds R16,_input
	xcall _selectInput
	.dbline 607
; 
; 	  setAudioGroups();
	xcall _setAudioGroups
	.dbline 609
; 
; 	  setInputVideo();
	xcall _setInputVideo
	.dbline 611
; 	  
; 	  processLockStatus(vidStandard);
	lds R16,_vidStandard
	xcall _processLockStatus
	.dbline 612
; 	  if (iCal == YES)
	lds R24,_iCal
	cpi R24,1
	brne L90
X30:
	.dbline 613
; 	  {
	.dbline 614
; 	     txClock = si5324GetLockStatus();
	xcall _si5324GetLockStatus
	mov R10,R16
	sts _txClock,R10
	.dbline 615
; 		 txClock = debounceTxClock(txClock);
	xcall _debounceTxClock
	mov R10,R16
	sts _txClock,R10
	.dbline 617
;  		 
; 		 if (txClock == LOCKED)
	cpi R16,1
	brne L92
X31:
	.dbline 618
; 		 {
	.dbline 619
; 		    iCal = NO;
	clr R2
	sts _iCal,R2
	.dbline 621
; 	  		
; 	  		clearTxGtpReset();
	xcall _clearTxGtpReset
	.dbline 622
; 	  		wait(100);
	ldi R16,100
	ldi R17,0
	xcall _wait
	.dbline 624
; 
; 	  		clearVidFifoReset();
	xcall _clearVidFifoReset
	.dbline 625
; 	  		wait(10);
	ldi R16,10
	ldi R17,0
	xcall _wait
	.dbline 627
; 			
; 	  		setTxReset();
	xcall _setTxReset
	.dbline 628
; 	  		wait(10);
	ldi R16,10
	ldi R17,0
	xcall _wait
	.dbline 629
; 	  		clearTxReset();
	xcall _clearTxReset
	.dbline 630
; 	     }
L92:
	.dbline 631
; 	  }  	  
L90:
	.dbline 633
; 	  
; 	  if (vidStandard == UNLOCKED)
	lds R2,_vidStandard
	tst R2
	brne L94
X32:
	.dbline 634
; 	  	 setSdiLed(OFF);
	clr R16
	xcall _setSdiLed
	xjmp L95
L94:
	.dbline 636
; 	  else
; 	     setSdiLed(ON);
	ldi R16,1
	xcall _setSdiLed
L95:
	.dbline 637
;    }
L82:
	.dbline 577
	xjmp L81
X33:
	.dbline -2
L75:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\V010000\demux4.c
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
; }
