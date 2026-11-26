	.module demux4.c
	.area text(rom, con, rel)
	.dbfile C:\DOCUME~1\Ali\Desktop\V020000-AMS8\demux4.c
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\Ali\Desktop\V020000-AMS8\demux4.c
_test1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\Ali\Desktop\V020000-AMS8\demux4.c
	.dbsym e test1 _test1 c
_test2::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\Ali\Desktop\V020000-AMS8\demux4.c
	.dbsym e test2 _test2 c
_iCal::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\Ali\Desktop\V020000-AMS8\demux4.c
	.dbsym e iCal _iCal c
_input::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\Ali\Desktop\V020000-AMS8\demux4.c
	.dbsym e input _input c
_pInput::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\Ali\Desktop\V020000-AMS8\demux4.c
	.dbsym e pInput _pInput c
_group1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\Ali\Desktop\V020000-AMS8\demux4.c
	.dbsym e group1 _group1 c
_group2::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\Ali\Desktop\V020000-AMS8\demux4.c
	.dbsym e group2 _group2 c
_pGroup1::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\Ali\Desktop\V020000-AMS8\demux4.c
	.dbsym e pGroup1 _pGroup1 c
_pGroup2::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\Ali\Desktop\V020000-AMS8\demux4.c
	.dbsym e pGroup2 _pGroup2 c
_cableCd::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\Ali\Desktop\V020000-AMS8\demux4.c
	.dbsym e cableCd _cableCd c
_cableCounter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\Ali\Desktop\V020000-AMS8\demux4.c
	.dbsym e cableCounter _cableCounter i
_rxDataPointer::
	.blkw 1
	.area idata
	.word _rxDataBuffer
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\Ali\Desktop\V020000-AMS8\demux4.c
	.dbsym e rxDataPointer _rxDataPointer pc
_vidStandard::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\Ali\Desktop\V020000-AMS8\demux4.c
	.dbsym e vidStandard _vidStandard c
_pStandard::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\Ali\Desktop\V020000-AMS8\demux4.c
	.dbsym e pStandard _pStandard c
_txClock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\Ali\Desktop\V020000-AMS8\demux4.c
	.dbsym e txClock _txClock c
_txClockCounter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\Ali\Desktop\V020000-AMS8\demux4.c
	.dbsym e txClockCounter _txClockCounter i
_rxLockCounter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\Ali\Desktop\V020000-AMS8\demux4.c
	.dbsym e rxLockCounter _rxLockCounter i
_uart_byte1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\Ali\Desktop\V020000-AMS8\demux4.c
	.dbsym e uart_byte1 _uart_byte1 c
_pSwapAud::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\Ali\Desktop\V020000-AMS8\demux4.c
	.dbsym e pSwapAud _pSwapAud c
_audio1DetectCounter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\Ali\Desktop\V020000-AMS8\demux4.c
	.dbsym e audio1DetectCounter _audio1DetectCounter i
_audio2DetectCounter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\Ali\Desktop\V020000-AMS8\demux4.c
	.dbsym e audio2DetectCounter _audio2DetectCounter i
_unlock_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\Ali\Desktop\V020000-AMS8\demux4.c
	.dbsym e unlock_counter _unlock_counter i
_lock3gb::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\DOCUME~1\Ali\Desktop\V020000-AMS8\demux4.c
	.dbsym e lock3gb _lock3gb c
	.area text(rom, con, rel)
	.dbfile C:\DOCUME~1\Ali\Desktop\V020000-AMS8\demux4.c
	.dbfunc e initPorts _initPorts fV
	.even
_initPorts::
	.dbline -1
	.dbline 78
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
; //Failure Test-Rem uint8 input = RX1;
; uint8 input = RX2; //Failure Test-Add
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
; uint16 unlock_counter = 0; //Failure Test-Add
; uint8  lock3gb = NO; //Failure Test-Add
; /******************************************************/
; 
; /**
;  * Initialize all Ports
;  */
; void initPorts(void)
; {
	.dbline 83
;    // all ports are tri-stated on bootup (DDRx = 0, PORTx = 0)
; 
;    // {ALTERA11|ALTERA10|ALTERA9|ALTERA8|-|-|-|-}
;    // {   I    |    I   |   I   |   I   |I|I|I|I}
;    PORTA = 0x00;
	clr R2
	out 0x1b,R2
	.dbline 84
;    DDRA  = 0x00;
	out 0x1a,R2
	.dbline 88
;    
;    // {DIP8|DIP7|DIP6|DIP5|DIP4|DIP3|DIP2|DIP1}
;    // { I  | I  | I  | I  | I  | I  | I  | I  }
;    PORTB = 0x00;
	out 0x18,R2
	.dbline 89
;    DDRB  = 0x00;
	out 0x17,R2
	.dbline 93
;    
;    // {ALTERA7|ALTERA6|ALTERA5|ALTERA4|ALTERA3|ALTERA2|ALTERA1|ALTERA0}
;    // {   I   |   I   |   I   |   I   |   I   |   I   |   I   |   I   }
;    PORTC = 0x00;
	out 0x15,R2
	.dbline 94
;    DDRC  = BIT4;
	ldi R24,16
	out 0x14,R24
	.dbline 98
;    
;    // {-|-|-|CONF_CSO_B|CONF_DIN|CONF_MOSI|CONF_CCLK|FPGA_PROG_B}
;    // {I|I|I|    I     |    I   |    I    |    I    |     O     }
;    PORTD = 0x00;
	out 0x12,R2
	.dbline 99
;    DDRD  = BIT0;
	ldi R24,1
	out 0x11,R24
	.dbline 103
;    
;    // {SDI_LED|GR1_LED|GR2_LED|-|U7_TX_EN|-|-|-}
;    // {   O   |   O   |   O   |I|    O   |I|I|I}
;    PORTE = 0x00;
	out 0x3,R2
	.dbline 104
;    DDRE  = (BIT7|BIT6|BIT5|BIT3);
	ldi R24,232
	out 0x2,R24
	.dbline 108
;    
;    // {-|-|-|-|-|-|-|-}
;    // {I|I|I|I|I|I|I|I}
;    PORTF = 0x00;
	sts 98,R2
	.dbline 109
;    DDRF  = 0x00;
	sts 97,R2
	.dbline 113
;    
;    // {CONF_INIT_B|CONF_DONE|-|-|-}
;    // {     I     |    I    |I|I|I}
;    PORTG = 0x00;
	sts 101,R2
	.dbline 114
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
	.dbline 121
; }
; 
; /**
;  * wait for some time
;  */
; void wait(uint16 delay)
; {
	xjmp L4
L3:
	.dbline 123
;    while(delay)
;    {
	.dbline 124
;       WDR();
	wdr
	.dbline 125
; 	  delay--;
	subi R16,1
	sbci R17,0
	.dbline 126
;    }
L4:
	.dbline 122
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
	.dbline 133
; }
; 
; /**
;  * Initializing WatchDog
;  */
; void initWatchDog(void)
; {
	.dbline 134
;    WDR(); 
	wdr
	.dbline 135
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
	.dbline 142
; }
; 
; /**
;  * Initializing LEDs
;  */
; void initLeds(void)
; {
	.dbline 143
;     SDI_LED_PORT &= ~SDI_LED_BIT;
	cbi 0x3,7
	.dbline 144
; 	SDI_LED_DDR |= SDI_LED_BIT;
	sbi 0x2,7
	.dbline 146
; 	
; 	GR1_LED_PORT &= ~GR1_LED_BIT;
	cbi 0x3,6
	.dbline 147
; 	GR1_LED_DDR |= GR1_LED_BIT;
	sbi 0x2,6
	.dbline 149
; 	
; 	GR2_LED_PORT &= ~GR2_LED_BIT;
	cbi 0x3,5
	.dbline 150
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
	.dbline 157
; }
; 
; /**
;  * Turn SDI LED On or Off
;  */
; void setSdiLed(uint8 on)
; {
	.dbline 158
;    if (on)
	tst R16
	breq L9
X1:
	.dbline 159
;       SDI_LED_PORT |= SDI_LED_BIT;
	sbi 0x3,7
	xjmp L10
L9:
	.dbline 161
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
	.dbline 168
; } 
;  
; /**
;  * Turn GR1 LED On or Off
;  */
; void setGr1Led(uint8 on)
; {
	.dbline 169
;    if (on)
	tst R16
	breq L12
X2:
	.dbline 170
;       GR1_LED_PORT |= GR1_LED_BIT;
	sbi 0x3,6
	xjmp L13
L12:
	.dbline 172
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
	.dbline 179
; } 
;  
; /**
;  * Turn GR2 LED On or Off
;  */
; void setGr2Led(uint8 on)
; {
	.dbline 180
;    if (on)
	tst R16
	breq L15
X3:
	.dbline 181
;       GR2_LED_PORT |= GR2_LED_BIT;
	sbi 0x3,5
	xjmp L16
L15:
	.dbline 183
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
	.dbline 188
; } 
; 
; //Temporary Test Pins Start
; void initTestPins(void)
; {
	.dbline 189
;    TEST_PORT = 0x00;
	clr R2
	out 0x18,R2
	.dbline 190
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
	.dbline 194
; }
; 
; void setTestPin(uint8 tp)
; {
	.dbline 195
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
	.dbline 199
; }
; 
; void clearTestPin(uint8 tp)
; {
	.dbline 200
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
	.dbline 208
; }
; //Temporary Test Pins End
; 
; /**
;  * Initializing UART Control Pins
;  */
; void initUartControlPin(void)
; {
	.dbline 209
;    UART_TX_RX_PORT &= ~UART_TX_RX_BIT;
	cbi 0x3,3
	.dbline 210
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
	.dbline 221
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
	.dbline 223
;    //make sure Rx and Tx are disabled before setting up
;    UCSR0B &= ~(BIT4|BIT3); 
	in R24,0xa
	andi R24,231
	out 0xa,R24
	.dbline 226
;    //UCSR0B = 
;    // Double mode Disabled, Multi Processor Mode Disabled
;    UCSR0A &= ~(BIT1|BIT0);
	in R24,0xb
	andi R24,252
	out 0xb,R24
	.dbline 229
; 
;    // Asynchronous, No Parity, 1 Stop Bit, 8bit Data
;    UCSR0C |= (BIT2|BIT1);
	lds R24,149
	ori R24,6
	sts 149,R24
	.dbline 232
;    
;    // 9600 Baud -> UBRR = (4.9152MHz/(16 * 9600Hz)) - 1 = 31
;    UBRR0H &= ~(BIT3|BIT2|BIT1|BIT0);
	lds R24,144
	andi R24,240
	sts 144,R24
	.dbline 233
;    UBRR0L = 31;
	ldi R24,31
	out 0x9,R24
	.dbline 238
;    
;    //Rx Interrupt Enabled, Tx Interrupt Enabled, Rx Enable, Tx Enable
; //   rmwReg |= (BIT7|BIT6|BIT4|BIT3);
; //XTM4-Rem   
; UCSR0B |= (BIT7|BIT4|BIT3);
	in R24,0xa
	ori R24,152
	out 0xa,R24
	.dbline -2
L21:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e processUart _processUart fV
;      proc_pntr -> R16,R17
	.even
_processUart::
	.dbline -1
	.dbline 244
; //   UCSR0B |= (BIT7|BIT6|BIT4|BIT3); //XTM4-Add
; }
; 
; //* XTM4-Rem Start  
; void processUart(void)
; {
	.dbline 245
;    uint8 *proc_pntr = &rxDataBuffer[0];
	ldi R16,<_rxDataBuffer
	ldi R17,>_rxDataBuffer
	xjmp L24
L23:
	.dbline 248
; 
;    while (proc_pntr != &rxDataBuffer[sizeof(rxDataBuffer) + 1])
;    {
	.dbline 249
;       if (*proc_pntr == 0x88)
	movw R30,R16
	ldd R24,z+0
	cpi R24,136
	brne L27
X4:
	.dbline 250
;          UDR0 = 0xE0;  		   //demux is present, power up test 
	ldi R24,224
	out 0xc,R24
	xjmp L28
L27:
	.dbline 251
; 	  else if ((*proc_pntr & 0x80) != 0)
	movw R30,R16
	ldd R2,z+0
	sbrs R2,7
	rjmp L29
X5:
	.dbline 252
; 	  {
	.dbline 253
; 		 audio_select1 = (*proc_pntr & (BIT2 | BIT1));
	ldd R24,z+0
	andi R24,6
	sts _audio_select1,R24
	.dbline 254
; 		 input_select1 = (*proc_pntr & BIT0);
	ldd R24,z+0
	andi R24,1
	sts _input_select1,R24
	.dbline 255
; 	  }
L29:
L28:
	.dbline 257
; 				 
; 	  *proc_pntr++ = 0;
	clr R2
	movw R30,R16
	st Z+,R2
	movw R16,R30
	.dbline 258
;    }
L24:
	.dbline 247
	ldi R24,<_rxDataBuffer+11
	ldi R25,>_rxDataBuffer+11
	cp R16,R24
	cpc R17,R25
	brne L23
X6:
	.dbline -2
L22:
	.dbline 0 ; func end
	ret
	.dbsym r proc_pntr 16 pc
	.dbend
	.area vector(rom, abs)
	.org 72
	jmp _uart0_rx_isr
	.area text(rom, con, rel)
	.dbfile C:\DOCUME~1\Ali\Desktop\V020000-AMS8\demux4.c
	.dbfunc e uart0_rx_isr _uart0_rx_isr fV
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
	.dbline -1
	.dbline 265
; }
; // XTM4-Rem End */
; 
; //* XTM4-Rem Start
; #pragma interrupt_handler uart0_rx_isr:19
; void uart0_rx_isr(void)
; {
	.dbline 266
;    *rxDataPointer++ = UDR0;
	in R2,0xc
	lds R30,_rxDataPointer
	lds R31,_rxDataPointer+1
	st Z+,R2
	sts _rxDataPointer+1,R31
	sts _rxDataPointer,R30
	.dbline 268
;    
;    if (rxDataPointer == &rxDataBuffer[sizeof(rxDataBuffer + 1)])
	ldi R24,<_rxDataBuffer+2
	ldi R25,>_rxDataBuffer+2
	cp R30,R24
	cpc R31,R25
	brne L32
X7:
	.dbline 269
;    {
	.dbline 270
;       rxDataPointer = &rxDataBuffer[0];
	ldi R24,<_rxDataBuffer
	ldi R25,>_rxDataBuffer
	sts _rxDataPointer+1,R25
	sts _rxDataPointer,R24
	.dbline 271
; 	  processUart();
	xcall _processUart
	.dbline 272
;    }
L32:
	.dbline 274
;    
;    if ((UCSR0A & 0x20) != 0)
	sbis 0xb,5
	rjmp L36
X8:
	.dbline 275
;    {
	.dbline 276
; 	  if (vidStandard == UNLOCKED) 
	lds R2,_vidStandard
	tst R2
	brne L38
X9:
	.dbline 277
; 	  {
	.dbline 278
; 	     UDR0 = 0x72;
	ldi R24,114
	out 0xc,R24
	.dbline 279
; 	  }
	xjmp L39
L38:
	.dbline 280
;       else if (vidStandard == LOCK_SD)  //SD
	lds R24,_vidStandard
	cpi R24,1
	brne L40
X10:
	.dbline 281
; 	  {
	.dbline 282
; 	     UDR0 = 0x70;
	ldi R24,112
	out 0xc,R24
	.dbline 283
; 	  }
	xjmp L41
L40:
	.dbline 285
; 	  else  //HD
; 	  {
	.dbline 286
;          UDR0 = 0x30;
	ldi R24,48
	out 0xc,R24
	.dbline 287
;       }
L41:
L39:
	.dbline 288
;    }
L36:
	.dbline -2
L31:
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
	.dbline 435
; }
; // XTM4-Rem End */
; 
; /*/XTM4-Add Start
; 
; void uart0RxReset(void)
; {
;    UCSR0B &= ~BIT4;
;    NOP();
;    UCSR0B |= BIT4;   
; }
; 
; void uart0Transmit(uint8 data)
; {
;    if ((UCSR0A & 0x20) != 0)
;    {	  	
;       UDR0 = data;
;    }
; }
; 
; void processUart(void)
; {
;    if (uart_byte1 == NO)
;    {
;       if ((uart_rx_data0 & BIT7) != 0)
; 	  {
; 	     uart_rx_data1 = uart_rx_data0;
; 	     uart_byte1 = YES;
; 	  }
;    }
;    else if ((uart_rx_data0 & BIT7) == 0)
;    {
;       uart_byte1 = NO;
; 	  uart_rx_data0 = uart_rx_data1;
; 	  
; 	  if (uart_rx_data0 == 0xFF)
; 	  {
; 	     NOP();
; 	  }
; 	  else if (uart_rx_data0 == 0xE8) //is demux present?
; 	  {
; 	     uart0_tx_data = 0xE0;
; 		 TCNT0 = 30;
;          TCCR0 |= 0x07;
; 	  }
; 	  else if ((uart_rx_data0 & 0xE0) == 0xE0)
; 	  {
; 		 audio_select1 = (uart_rx_data0 & (BIT2 | BIT1));
; 		 audio_swap1 = uart_rx_data0 & BIT0;
; 		 input_select1 = uart_rx_data0 & BIT4;
; 		 
; 		 if (vidStandard == UNLOCKED)
; 		    uart0_tx_data = 0x02;
;          else
; 		    uart0_tx_data = 0x00;
; 
; //AMS4-Add Start
; 		 if (vidStandard != UNLOCKED)
; 		 {
; 		    if (gr1Audio == UNLOCKED)
; 			{
; 			   uart0_tx_data |= BIT2;
; 			   uart0_tx_data |= BIT3;
; 			   uart0_tx_data |= BIT4;
; 			   uart0_tx_data |= BIT5;
; 			}
; 		 }
; //AMS4-Add End
;          TCCR0 |= 0x07;
; 	  }
;    }
;    else
;    {
;       uart_rx_data0 = 0;
; 	  uart_rx_data1 = 0;
; 	  uart_byte1 = NO; 
;    }
; }
; 
; uint8 uart0Receive(void)
; {
;    uint8 dummy;
;    uint8 i;
;    
;    if ((UCSR0A & 0x80) != 0)
;    {
;       if ((UCSR0A & 0x1C) == 0) //check for parity, framing and buffer errors
;       {
;          i = UDR0;
;       }
;       else
;       {
;          dummy = UDR0;
; 	     uart0RxReset();   
;          i = 0xFF;
;       }
;    }
;    
;    return i;	  
; }
; 
; 
; #pragma interrupt_handler uart0_rx_isr:19
; void uart0_rx_isr(void)
; {
;    uint8 dummy;
;    
;    if ((UCSR0A & 0x1C) == 0) //check for parity, framing and buffer errors
;    {
;       uart_rx_data0 = UDR0;
; 	  processUart();
;    }
;    else
;    {
;       dummy = UDR0;
; 	  uart0RxReset();   
;    }
; }
; 
; 
; #pragma interrupt_handler uart0_tx_isr:21
; void uart0_tx_isr(void)
; {
;    UART_U7_RX_EN;
; }
; 
; 
; void initTimer0(void)
; {
;    TCCR0 = 0x00;
;    TCNT0 = 0x00;
;    OCR0  = 34;
;    TIMSK |= BIT1;
; }
; 
; #pragma interrupt_handler timer0_ocm_isr:16
; void timer0_ocm_isr(void)
; {
;    TCCR0 = 0x00;
;    TCNT0 = 0x00;
;    UART_U7_TX_EN;
;    uart0Transmit(uart0_tx_data);
; }
; //XTM4-Add End */
; 
; void getAudioGroups(void)
; {
	.dbline 436
;    group1 = audio_select1 >> 1;
	lds R2,_audio_select1
	lsr R2
	sts _group1,R2
	.dbline 437
;    group2 = group1 + 1;
	mov R24,R2
	subi R24,255    ; addi 1
	sts _group2,R24
	.dbline 439
;    
;    if ((pGroup1 != group1) || (pGroup2 != group2))
	lds R3,_pGroup1
	cp R3,R2
	brne L45
X11:
	lds R3,_pGroup2
	cp R3,R24
	breq L43
X12:
L45:
	.dbline 440
;    {
	.dbline 441
;       setDmxGroupSelect(AUDIO_GROUP1, group1);
	lds R18,_group1
	ldi R16,1
	xcall _setDmxGroupSelect
	.dbline 442
; 	  setDmxGroupSelect(AUDIO_GROUP2, group2);
	lds R18,_group2
	ldi R16,2
	xcall _setDmxGroupSelect
	.dbline 443
;    }
L43:
	.dbline 445
;    
;    pGroup1 = group1;
	lds R2,_group1
	sts _pGroup1,R2
	.dbline 446
;    pGroup2 = group2;
	lds R2,_group2
	sts _pGroup2,R2
	.dbline -2
L42:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e getSelectedInput _getSelectedInput fV
	.even
_getSelectedInput::
	.dbline -1
	.dbline 464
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
	.dbline 467
; //XTM4-Rem   
; //swap RX1 with RX2 input = input_select1;
;    if (input_select1) //swap RX1 with RX2
	lds R2,_input_select1
	tst R2
	breq L47
X13:
	.dbline 468
;       input = RX1;
	clr R2
	sts _input,R2
	xjmp L48
L47:
	.dbline 470
;    else 
;       input = RX2;
	ldi R24,1
	sts _input,R24
L48:
	.dbline -2
L46:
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
	.dbline 478
; //   input = input_select1 >> 4; //XTM4-Add
; }
; 
; /**
;  *
;  */
; void processLockStatus(uint8 standard)
; {
	.dbline 479
;    if ((standard != UNLOCKED) && (pStandard == UNLOCKED))
	tst R10
	breq L50
X14:
	lds R2,_pStandard
	tst R2
	brne L50
X15:
	.dbline 480
;    {
	.dbline 481
;   	  initSi5324(1);
	ldi R16,1
	xcall _initSi5324
	.dbline 482
; 	  si5324SetupPll(1, standard);
	mov R18,R10
	ldi R16,1
	xcall _si5324SetupPll
	.dbline 483
; 	  iCal = YES;
	ldi R24,1
	sts _iCal,R24
	.dbline 484
;       txClock = UNLOCKED;
	clr R2
	sts _txClock,R2
	.dbline 485
; 	  txClockCounter = 0;
	clr R3
	sts _txClockCounter+1,R3
	sts _txClockCounter,R2
	.dbline 486
;    }
L50:
	.dbline 488
; 
;    pStandard = standard;
	sts _pStandard,R10
	.dbline -2
L49:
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
	.dbline 495
; }
; 
; /**
;  *
;  */
; uint8 debounceCableCd(uint8 cd)
; {
	.dbline 496
;    uint8  temp = UNLOCKED;
	clr R20
	.dbline 498
;    
;    if (cd == UNLOCKED)
	tst R16
	brne L53
X16:
	.dbline 499
;    {
	.dbline 500
;       cableCounter = 0;
	clr R2
	clr R3
	sts _cableCounter+1,R3
	sts _cableCounter,R2
	.dbline 501
; 	  temp = UNLOCKED;
	.dbline 502
;    }
	xjmp L54
L53:
	.dbline 503
;    else if (cd == LOCKED)
	cpi R16,1
	brne L55
X17:
	.dbline 504
;    {
	.dbline 505
;       if (cableCounter < CABLE_DEBOUNCE_VAL)
	lds R24,_cableCounter
	lds R25,_cableCounter+1
	cpi R24,15
	ldi R30,0
	cpc R25,R30
	brsh L57
X18:
	.dbline 506
;       {
	.dbline 507
;          cableCounter++;
	adiw R24,1
	sts _cableCounter+1,R25
	sts _cableCounter,R24
	.dbline 508
;       }	
	xjmp L58
L57:
	.dbline 510
;       else
;       { 	
	.dbline 511
;          temp = LOCKED;
	ldi R20,1
	.dbline 512
;       }
L58:
	.dbline 513
;    }
L55:
L54:
	.dbline 515
;       
;    return temp;
	mov R16,R20
	.dbline -2
L52:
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
	.dbline 522
; }
; 
; /**
;  *
;  */
; uint8 debounceTxClock(uint8 clk)
; {
	.dbline 523
;    uint8  temp = UNLOCKED;
	clr R20
	.dbline 525
;    
;    if (clk == UNLOCKED)
	tst R16
	brne L60
X19:
	.dbline 526
;    {
	.dbline 527
;       txClockCounter = 0;
	clr R2
	clr R3
	sts _txClockCounter+1,R3
	sts _txClockCounter,R2
	.dbline 528
; 	  temp = UNLOCKED;
	.dbline 529
;    }
	xjmp L61
L60:
	.dbline 530
;    else if (clk == LOCKED)
	cpi R16,1
	brne L62
X20:
	.dbline 531
;    {
	.dbline 532
;       if (txClockCounter < CLOCK_DEBOUNCE_VAL)
	lds R24,_txClockCounter
	lds R25,_txClockCounter+1
	cpi R24,10
	ldi R30,0
	cpc R25,R30
	brsh L64
X21:
	.dbline 533
;       {
	.dbline 534
;          txClockCounter++;
	adiw R24,1
	sts _txClockCounter+1,R25
	sts _txClockCounter,R24
	.dbline 535
;       }	
	xjmp L65
L64:
	.dbline 537
;       else
;       { 	
	.dbline 538
;          temp = LOCKED;
	ldi R20,1
	.dbline 539
;       }
L65:
	.dbline 540
;    }
L62:
L61:
	.dbline 542
;    
;    return temp;
	mov R16,R20
	.dbline -2
L59:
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
	.dbline 549
; }
; 
; /**
;  *
;  */
; uint8 debounceVidStandard(uint8 lock)
; {
	.dbline 550
;    uint8  temp = UNLOCKED;
	clr R10
	.dbline 552
;    
;    if (lock == UNLOCKED)
	tst R16
	brne L67
X22:
	.dbline 553
;    {
	.dbline 554
;       rxLockCounter = 0;
	clr R2
	clr R3
	sts _rxLockCounter+1,R3
	sts _rxLockCounter,R2
	.dbline 555
; 	  temp = UNLOCKED;
	.dbline 556
;    }
	xjmp L68
L67:
	.dbline 557
;    else if (lock != UNLOCKED)
	tst R16
	breq L69
X23:
	.dbline 558
;    {
	.dbline 559
;       if (rxLockCounter < SDI_DEBOUNCE_VAL)
	lds R24,_rxLockCounter
	lds R25,_rxLockCounter+1
	cpi R24,30
	ldi R30,0
	cpc R25,R30
	brsh L71
X24:
	.dbline 560
;       {
	.dbline 561
;          rxLockCounter++;
	adiw R24,1
	sts _rxLockCounter+1,R25
	sts _rxLockCounter,R24
	.dbline 562
;       }	
	xjmp L72
L71:
	.dbline 564
;       else
;       { 	
	.dbline 565
;          temp = lock;
	mov R10,R16
	.dbline 566
;       }
L72:
	.dbline 567
;    }
L69:
L68:
	.dbline 569
;     
;    return temp;
	mov R16,R10
	.dbline -2
L66:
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
	.dbline 576
; }
; 
; /**
;  *
;  */
; uint8 debounceAudio1Detect(uint8 aud)
; {
	.dbline 577
;    uint8  temp = UNLOCKED;
	clr R20
	.dbline 579
;    
;    if (aud == UNLOCKED)
	tst R16
	brne L74
X25:
	.dbline 580
;    {
	.dbline 581
;       audio1DetectCounter = 0;
	clr R2
	clr R3
	sts _audio1DetectCounter+1,R3
	sts _audio1DetectCounter,R2
	.dbline 582
; 	  temp = UNLOCKED;
	.dbline 583
;    }
	xjmp L75
L74:
	.dbline 584
;    else if (aud == LOCKED)
	cpi R16,1
	brne L76
X26:
	.dbline 585
;    {
	.dbline 586
;       if (audio1DetectCounter < AUDIO_DEBOUNCE_VAL)
	lds R24,_audio1DetectCounter
	lds R25,_audio1DetectCounter+1
	cpi R24,10
	ldi R30,0
	cpc R25,R30
	brsh L78
X27:
	.dbline 587
;       {
	.dbline 588
;          audio1DetectCounter++;
	adiw R24,1
	sts _audio1DetectCounter+1,R25
	sts _audio1DetectCounter,R24
	.dbline 589
;       }	
	xjmp L79
L78:
	.dbline 591
;       else
;       { 	
	.dbline 592
;          temp = LOCKED;
	ldi R20,1
	.dbline 593
;       }
L79:
	.dbline 594
;    }   
L76:
L75:
	.dbline 596
;    
;    return temp;
	mov R16,R20
	.dbline -2
L73:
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
	.dbline 603
; }
; 
; /**
;  *
;  */
; uint8 debounceAudio2Detect(uint8 aud)
; {
	.dbline 604
;    uint8  temp = UNLOCKED;
	clr R20
	.dbline 606
;    
;    if (aud == UNLOCKED)
	tst R16
	brne L81
X28:
	.dbline 607
;    {
	.dbline 608
;       audio2DetectCounter = 0;
	clr R2
	clr R3
	sts _audio2DetectCounter+1,R3
	sts _audio2DetectCounter,R2
	.dbline 609
; 	  temp = UNLOCKED;
	.dbline 610
;    }
	xjmp L82
L81:
	.dbline 611
;    else if (aud == LOCKED)
	cpi R16,1
	brne L83
X29:
	.dbline 612
;    {
	.dbline 613
;       if (audio2DetectCounter < AUDIO_DEBOUNCE_VAL)
	lds R24,_audio2DetectCounter
	lds R25,_audio2DetectCounter+1
	cpi R24,10
	ldi R30,0
	cpc R25,R30
	brsh L85
X30:
	.dbline 614
;       {
	.dbline 615
;          audio2DetectCounter++;
	adiw R24,1
	sts _audio2DetectCounter+1,R25
	sts _audio2DetectCounter,R24
	.dbline 616
;       }	
	xjmp L86
L85:
	.dbline 618
;       else
;       { 	
	.dbline 619
;          temp = LOCKED;
	ldi R20,1
	.dbline 620
;       }
L86:
	.dbline 621
;    }   
L83:
L82:
	.dbline 623
;    
;    return temp;
	mov R16,R20
	.dbline -2
L80:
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
	.dbline 627
; }
; 
; void main(void)
; {
	.dbline 628
;    CLI(); 	   		   		   					   	  //disable all interrupts
	cli
	.dbline 630
; 
;    initWatchDog();									  //initialize peripherals
	xcall _initWatchDog
	.dbline 631
;    initPorts();										  
	xcall _initPorts
	.dbline 632
;    initLeds();
	xcall _initLeds
	.dbline 633
;    initUartControlPin();
	xcall _initUartControlPin
	.dbline 635
; //   initTimer0(); //XTM4-Add
;    initUart0();
	xcall _initUart0
	.dbline 636
;    initXilinxPins();								  
	xcall _initXilinxPins
	.dbline 638
; 
;    SEI(); 		  		   							  //re-enable interrupts
	sei
	.dbline 641
; 
; //Failure Test-Add Start
;    enableFpga();
	xcall _enableFpga
	.dbline 642
;    wait(1000);
	ldi R16,1000
	ldi R17,3
	xcall _wait
	.dbline 643
;    disableFpga();
	xcall _disableFpga
	.dbline 644
;    wait(10000);
	ldi R16,10000
	ldi R17,39
	xcall _wait
	.dbline 645
;    enableFpga();
	xcall _enableFpga
	.dbline 646
;    wait(5000);
	ldi R16,5000
	ldi R17,19
	xcall _wait
	xjmp L89
L88:
	.dbline 659
; //Failure Test-Add Start
; 
; //#define DEBUG_MODE
;    
; #ifdef DEBUG_MODE
;    CLI();
;    enableFpga();
;    disableFpga();
;    enableFpga();
; #endif
; 
;    while (!isFpgaReady())							  //Wait for FPGA to configure
;       WDR();
	wdr
L89:
	.dbline 658
	xcall _isFpgaReady
	tst R16
	breq L88
X31:
	.dbline 661
; 
;    if (isFpgaReady())								  //when FPGA is configured
	xcall _isFpgaReady
	tst R16
	brne X49
	xjmp L94
X49:
X32:
	.dbline 662
;    {
	.dbline 663
;       initXSpi();									  //init spi interface
	xcall _initXSpi
	.dbline 664
;    	  initSSpiSclk();								  //init spi clock for Si5324
	xcall _initSSpiSclk
	.dbline 665
; 	  initSi5335();									  //init Si5335
	xcall _initSi5335
	.dbline 666
;    	  initSi5324(1);								  //init Si5324
	ldi R16,1
	xcall _initSi5324
	.dbline 667
;    	  initExAes();									  //init external aes
	xcall _initExAes
	.dbline 668
;    }
	xjmp L94
L93:
	.dbline 817
; 
; #ifdef DEBUG_MODE
;    while(1)
;    {
;       NOP();										  
;    	  WDR();
;    
;    	  //setCdEqEn(ON);
; 
;    	  // make sure it is not reset
;   	  assertRstEqCdSr(RX1);
;    	  NOP();										  
;    	  clearRstEqCdSr(RX1);
;    	  NOP();										  
;    	  WDR();
; 
;    	  // bring it to reset
;    	  assertSetEqCdSr(); 						  //set sr latch so tx parts go in reset even if new input is locked
;    	  NOP();
;    	  clearSetEqCdSr();  						  
;    	  NOP();
;    	  WDR();
; 
;    	  // take it out of reset
;    	  assertRstEqCdSr(RX1);
;    	  NOP();										  
;    	  clearRstEqCdSr(RX1);
;    	  NOP();										  
;    	  WDR();
; 
;    	  for (test1 = 0; test1 < 0x2E; test1++)
;    	  {
;          WDR();
;       	 test2 = xRead(test1);
; 	  	 NOP();
;       }
; 
;       cableCd = getEqCD(input);  	  	              //get cable lock status 
;    	  NOP();
;    	  WDR();
; 
;       vidStandard = getVidStandard(input);	          //get sdi deserializer lock status   
;    	  NOP();
;    	  WDR();
; 
;       processLockStatus(vidStandard);				  //if locked after a nolock, calibrate clocks
;    	  NOP();
;    	  WDR();
; 
;       txClock = si5324GetLockStatus();			  //get calibation lock status
;    	  NOP();
;    	  WDR();
; 
;       for (test1 = 0; test1 < 143; test1++)
;       {
;          WDR();
; 	  
; 	     if (test1 == 12)
; 	        test1 = 19;
; 	  
; 	  	 if (test1 == 26)
; 	     	test1 = 31;
; 
; 	     if (test1 == 37)
; 	        test1 = 40;
; 
; 	     if (test1 == 49)
; 	        test1 = 55;
; 
;   	     if (test1 == 56)
; 	        test1 = 128;
; 
; 	     if (test1 == 133)
; 	        test1 = 134;
; 
; 	     if (test1 == 140)
; 	        test1 = 142;
; 
;          test2 = sspiRead(SI5324_1, test1);
; 	     NOP();
;       }
; 
;    	  setTxDcmReset(); 						  //clear dcm reset sr latch
;    	  NOP();			 
;    	  clearTxDcmReset();
;    	  NOP();			 
;    	  WDR();
; 			
;    	  setTxGtpReset();  						  //clear gtp reset sr latch
;    	  NOP();			 
;    	  clearTxGtpReset();
;    	  NOP();			 
;    	  WDR();
; 
;    	  setVidFifoReset();						  //clear vidfifo reset sr latch
;    	  NOP();			 
;    	  clearVidFifoReset();
;    	  NOP();			 
;    	  WDR();
; 			
;    	  setTxReset(); 	  						  //clear tx reset sr latch
;    	  NOP();			 
;    	  clearTxReset();
;    	  NOP();			 
;    	  WDR();
; 
;    	  for (test1 = 0; test1 < 0x2E; test1++)
;       {
;          WDR();
;          test2 = xRead(test1);
; 	  	 NOP();
;       }
; 
;       NOP();
; 
;       for (test1 = 0; test1 < 143; test1++)
;       {
;          WDR();
; 	  
; 	     if (test1 == 12)
; 	        test1 = 19;
; 	  
; 	  	 if (test1 == 26)
; 	     	test1 = 31;
; 
; 	     if (test1 == 37)
; 	        test1 = 40;
; 
; 	     if (test1 == 49)
; 	        test1 = 55;
; 
;   	     if (test1 == 56)
; 	        test1 = 128;
; 
; 	     if (test1 == 133)
; 	        test1 = 134;
; 
; 	     if (test1 == 140)
; 	        test1 = 142;
; 
;          test2 = sspiRead(SI5324_1, test1);
; 	     NOP();
;       }
;    }	  
; #endif
; 
; #ifndef DEBUG_MODE
;    while(1)		  	   	 	   	  				  	  //main loop
;    {
	.dbline 818
; 	  WDR();
	wdr
	.dbline 820
; 	  
; 	  cableCd = getEqCD(input);  	  	              //get cable lock status 
	lds R16,_input
	xcall _getEqCD
	mov R10,R16
	sts _cableCd,R10
	.dbline 822
; 	  
; 	  if (input != pInput)					          //check if input has changed	  
	lds R2,_pInput
	lds R3,_input
	cp R3,R2
	breq L96
X33:
	.dbline 823
; 	  {
	.dbline 824
; 	  	 cableCd = UNLOCKED;				          //assume cable unlocked even if its locked
	clr R2
	sts _cableCd,R2
	.dbline 825
; 	  	 selectInput(input);				          //select input in FPGA
	mov R16,R3
	xcall _selectInput
	.dbline 826
; 		 assertSetEqCdSr(); 						  //set sr latch so tx parts go in reset even if new input is locked
	xcall _assertSetEqCdSr
	.dbline 827
; 		 NOP();										  
	nop
	.dbline 828
; 		 clearSetEqCdSr();  						  
	xcall _clearSetEqCdSr
	.dbline 829
; 		 setupSi5335(input);
	lds R16,_input
	xcall _setupSi5335
	.dbline 830
; 	  }
L96:
	.dbline 831
; 	  pInput = input;						          //save current input for next round	 	  
	lds R2,_input
	sts _pInput,R2
	.dbline 833
; 
; 	  cableCd = debounceCableCd(cableCd);             //debounce cable lock status
	lds R16,_cableCd
	xcall _debounceCableCd
	mov R10,R16
	sts _cableCd,R10
	.dbline 835
; 	  
; 	  if (cableCd == UNLOCKED)						  //if a no lock has been read, clear sr latch
	tst R16
	brne L98
X34:
	.dbline 836
; 	  {
	.dbline 837
; 	     assertRstEqCdSr(RX1);
	clr R16
	xcall _assertRstEqCdSr
	.dbline 838
; 	     clearRstEqCdSr(RX1);
	clr R16
	xcall _clearRstEqCdSr
	.dbline 839
; 	  }
L98:
	.dbline 841
; 
;       vidStandard = getVidStandard(input);	          //get sdi deserializer lock status   
	lds R16,_input
	xcall _getVidStandard
	mov R10,R16
	sts _vidStandard,R10
	.dbline 843
; 
; 	  if (cableCd == UNLOCKED)				          //if cable is unlocked  
	lds R2,_cableCd
	tst R2
	brne L100
X35:
	.dbline 844
; 	     vidStandard = UNLOCKED;			          //don't trust sdi status, assume unlocked
	clr R2
	sts _vidStandard,R2
L100:
	.dbline 846
; 
; 	  if (vidStandard == LOCK_3GB)					  //disable 3G level B for now
	lds R24,_vidStandard
	cpi R24,4
	brne L102
X36:
	.dbline 847
; 	  {	 			  	 					//Failure Test-Add		  			
	.dbline 848
; 	     vidStandard = UNLOCKED;
	clr R2
	sts _vidStandard,R2
	.dbline 849
; 		 lock3gb = YES;						//Failure Test-Add
	ldi R24,1
	sts _lock3gb,R24
	.dbline 850
; 	  }	 		   							//Failure Test-Add
	xjmp L103
L102:
	.dbline 852
; 	  else									//Failure Test-Add
; 	     lock3gb = NO;						//Failure Test-Add
	clr R2
	sts _lock3gb,R2
L103:
	.dbline 854
; 	  	 
; 	  vidStandard = debounceVidStandard(vidStandard); //debounce sdi lock status
	lds R16,_vidStandard
	xcall _debounceVidStandard
	mov R10,R16
	sts _vidStandard,R10
	.dbline 857
; 
; //Failure Test-Add Start	  
; 	  if ((vidStandard == UNLOCKED) && (cableCd == LOCKED) && (lock3gb == NO))
	tst R16
	brne L104
X37:
	lds R24,_cableCd
	cpi R24,1
	brne L104
X38:
	lds R2,_lock3gb
	tst R2
	brne L104
X39:
	.dbline 858
; 	  {
	.dbline 859
; 	     unlock_counter++;
	lds R24,_unlock_counter
	lds R25,_unlock_counter+1
	adiw R24,1
	sts _unlock_counter+1,R25
	sts _unlock_counter,R24
	.dbline 860
; 	  }
L104:
	.dbline 862
; 	  	  
; 	  if (unlock_counter > 1000)
	ldi R24,1000
	ldi R25,3
	lds R2,_unlock_counter
	lds R3,_unlock_counter+1
	cp R24,R2
	cpc R25,R3
	brsh L106
X40:
	.dbline 863
; 	  {
	.dbline 864
; 	     unlock_counter = 0;
	clr R2
	clr R3
	sts _unlock_counter+1,R3
	sts _unlock_counter,R2
L108:
	.dbline 865
; 		 while(1);    //get a watchdog reset
L109:
	.dbline 865
	xjmp L108
L106:
	.dbline 869
; 	  }	 	  
; //Failure Test-Add End	  
; 
; 	  if (vidStandard == UNLOCKED)					  // if sdi is unlocked
	lds R2,_vidStandard
	tst R2
	brne L111
X41:
	.dbline 870
; 	  {
	.dbline 871
; 	  	 setDemuxReset(1);	    					  //reset demux core
	ldi R16,1
	xcall _setDemuxReset
	.dbline 872
; 	  	 setAesGenReset(1);							  //reset aes core
	ldi R16,1
	xcall _setAesGenReset
	.dbline 873
; 	  	 setAesGenReset(2);							  //reset aes core
	ldi R16,2
	xcall _setAesGenReset
	.dbline 874
; 		 iCal = NO;	 								  //disable ical
	clr R2
	sts _iCal,R2
	.dbline 875
; 	  	 setSdiLed(OFF);							  //turn off sdi led
	clr R16
	xcall _setSdiLed
	.dbline 879
; 
; //    	 setGr1Led(OFF); //Test-Add
; //	     setGr2Led(OFF); //Test-Add
; 	  }	  
	xjmp L112
L111:
	.dbline 881
; 	  else											  //if sdi is locked
; 	  {
	.dbline 882
; 	  	 if (vidStandard != LOCK_SD)				  //if format is not SD
	lds R24,_vidStandard
	cpi R24,1
	breq L113
X42:
	.dbline 883
; 		    clearDemuxReset(1);						  //demux core out of reset
	ldi R16,1
	xcall _clearDemuxReset
L113:
	.dbline 885
; 
; 	     setSdiLed(ON);								  //turn on sdi led
	ldi R16,1
	xcall _setSdiLed
	.dbline 886
;       }
L112:
	.dbline 888
; 
; 	  processLockStatus(vidStandard);				  //if locked after a nolock, calibrate clocks
	lds R16,_vidStandard
	xcall _processLockStatus
	.dbline 890
;       
; 	  if (iCal == YES)								  //if a calibration has started after acquiring lock
	lds R24,_iCal
	cpi R24,1
	brne L115
X43:
	.dbline 891
; 	  {
	.dbline 892
; 	     txClock = si5324GetLockStatus();			  //get calibation lock status
	xcall _si5324GetLockStatus
	mov R10,R16
	sts _txClock,R10
	.dbline 893
; 		 txClock = debounceTxClock(txClock);		  //debounce calibration lock status
	xcall _debounceTxClock
	mov R10,R16
	sts _txClock,R10
	.dbline 895
;  		 
; 		 if (txClock == LOCKED)						  //if calibration was successful
	cpi R16,1
	brne L117
X44:
	.dbline 896
; 		 {
	.dbline 897
; 		    iCal = NO;								  //disable calibration
	clr R2
	sts _iCal,R2
	.dbline 899
; 	  		
; 		    setTxDcmReset(); 						  //clear dcm reset sr latch
	xcall _setTxDcmReset
	.dbline 900
; 			NOP();			 
	nop
	.dbline 901
; 		 	clearTxDcmReset();
	xcall _clearTxDcmReset
	.dbline 902
; 			wait(100);
	ldi R16,100
	ldi R17,0
	xcall _wait
	.dbline 904
; 			
; 	     	setTxGtpReset();  						  //clear gtp reset sr latch
	xcall _setTxGtpReset
	.dbline 905
; 			NOP();			 
	nop
	.dbline 906
; 			clearTxGtpReset();
	xcall _clearTxGtpReset
	.dbline 907
; 	  		wait(100);
	ldi R16,100
	ldi R17,0
	xcall _wait
	.dbline 909
; 
;  		    setVidFifoReset();						  //clear vidfifo reset sr latch
	xcall _setVidFifoReset
	.dbline 910
; 			NOP();			  
	nop
	.dbline 911
; 	  		clearVidFifoReset();
	xcall _clearVidFifoReset
	.dbline 912
; 	  		wait(10);
	ldi R16,10
	ldi R17,0
	xcall _wait
	.dbline 914
; 			
; 	  	    setTxReset(); 	  						  //clear tx reset sr latch
	xcall _setTxReset
	.dbline 915
; 			NOP();			 									
	nop
	.dbline 916
; 	  		clearTxReset();
	xcall _clearTxReset
	.dbline 918
; 
; 	  	    if (vidStandard == LOCK_SD)				  //if format is SD
	lds R24,_vidStandard
	cpi R24,1
	brne L119
X45:
	.dbline 919
; 		       clearDemuxReset(1);					  //demux core out of reset
	ldi R16,1
	xcall _clearDemuxReset
L119:
	.dbline 923
; 
; //	     	setGr1Led(ON); //Test-Add
; //	     	setGr2Led(ON); //Test-Add
; 	     }
L117:
	.dbline 924
; 	  }  	  
L115:
	.dbline 926
; 	  
; 	  gr1Audio = getAudioDetect(1);					  //get first group audio detect
	ldi R16,1
	xcall _getAudioDetect
	mov R10,R16
	sts _gr1Audio,R10
	.dbline 927
; 	  gr2Audio = getAudioDetect(2);					  //get second group audio detect
	ldi R16,2
	xcall _getAudioDetect
	mov R10,R16
	sts _gr2Audio,R10
	.dbline 928
; 	  gr1Audio = debounceAudio1Detect(gr1Audio);	  //debounce first group audio detect
	lds R16,_gr1Audio
	xcall _debounceAudio1Detect
	mov R10,R16
	sts _gr1Audio,R10
	.dbline 929
; 	  gr2Audio = debounceAudio2Detect(gr2Audio);	  //debounce second group audio detect
	lds R16,_gr2Audio
	xcall _debounceAudio2Detect
	mov R10,R16
	sts _gr2Audio,R10
	.dbline 931
; 
; 	  if (gr1Audio == LOCKED)						  //if first group audio detected
	lds R24,_gr1Audio
	cpi R24,1
	brne L121
X46:
	.dbline 932
; 	  {
	.dbline 933
; 	     clearAesGenReset(1);						  //take aes generators out of reset
	ldi R16,1
	xcall _clearAesGenReset
	.dbline 934
; 		 setGr1Led(ON);	  
	ldi R16,1
	xcall _setGr1Led
	.dbline 935
; 	  }
	xjmp L122
L121:
	.dbline 937
; 	  else 											  //otherwise
; 	  {
	.dbline 938
; 	     setAesGenReset(1);							  //keep aes generators in reset			 
	ldi R16,1
	xcall _setAesGenReset
	.dbline 939
; 		 setGr1Led(OFF);	  
	clr R16
	xcall _setGr1Led
	.dbline 940
; 	  }
L122:
	.dbline 942
; 
; 	  if (gr2Audio == LOCKED)						  //if second group audio is detected
	lds R24,_gr2Audio
	cpi R24,1
	brne L123
X47:
	.dbline 943
; 	  {
	.dbline 944
; 	     clearAesGenReset(2);						  //take aes generators out of reset
	ldi R16,2
	xcall _clearAesGenReset
	.dbline 945
; 		 setGr2Led(ON);
	ldi R16,1
	xcall _setGr2Led
	.dbline 946
; 	  }	  
	xjmp L124
L123:
	.dbline 948
; 	  else											  //otherwise
; 	  {
	.dbline 949
; 	     setAesGenReset(2);							  //keep aes generators in reset
	ldi R16,2
	xcall _setAesGenReset
	.dbline 950
; 		 setGr2Led(OFF);
	clr R16
	xcall _setGr2Led
	.dbline 951
; 	  }
L124:
	.dbline 952
; 	  getAudioGroups();					  	   		  //get audio groups selected from uart
	xcall _getAudioGroups
	.dbline 953
; 	  getSelectedInput();							  //get input selected from uart
	xcall _getSelectedInput
	.dbline 954
;    }
L94:
	.dbline 816
	xjmp L93
X48:
	.dbline -2
L87:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile C:\DOCUME~1\Ali\Desktop\V020000-AMS8\demux4.c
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
; }
