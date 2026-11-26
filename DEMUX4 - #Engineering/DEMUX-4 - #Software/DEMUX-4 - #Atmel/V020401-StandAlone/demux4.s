	.module demux4.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\demux4.c
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\demux4.c
_test1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\demux4.c
	.dbsym e test1 _test1 c
_test2::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\demux4.c
	.dbsym e test2 _test2 c
_iCal::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\demux4.c
	.dbsym e iCal _iCal c
_input::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\demux4.c
	.dbsym e input _input c
_pInput::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\demux4.c
	.dbsym e pInput _pInput c
_group1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\demux4.c
	.dbsym e group1 _group1 c
_group2::
	.blkb 1
	.area idata
	.byte 1
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\demux4.c
	.dbsym e group2 _group2 c
_pGroup1::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\demux4.c
	.dbsym e pGroup1 _pGroup1 c
_pGroup2::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\demux4.c
	.dbsym e pGroup2 _pGroup2 c
_pair1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\demux4.c
	.dbsym e pair1 _pair1 c
_pair2::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\demux4.c
	.dbsym e pair2 _pair2 c
_pPair1::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\demux4.c
	.dbsym e pPair1 _pPair1 c
_pPair2::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\demux4.c
	.dbsym e pPair2 _pPair2 c
_cableCd::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\demux4.c
	.dbsym e cableCd _cableCd c
_cableCounter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\demux4.c
	.dbsym e cableCounter _cableCounter i
_rxDataPointer::
	.blkw 1
	.area idata
	.word _rxDataBuffer
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\demux4.c
	.dbsym e rxDataPointer _rxDataPointer pc
_vidStandard::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\demux4.c
	.dbsym e vidStandard _vidStandard c
_pStandard::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\demux4.c
	.dbsym e pStandard _pStandard c
_txClock::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\demux4.c
	.dbsym e txClock _txClock c
_txClockCounter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\demux4.c
	.dbsym e txClockCounter _txClockCounter i
_rxLockCounter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\demux4.c
	.dbsym e rxLockCounter _rxLockCounter i
_uart_byte1::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\demux4.c
	.dbsym e uart_byte1 _uart_byte1 c
_pSwapAud::
	.blkb 1
	.area idata
	.byte 255
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\demux4.c
	.dbsym e pSwapAud _pSwapAud c
_audio1DetectCounter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\demux4.c
	.dbsym e audio1DetectCounter _audio1DetectCounter i
_audio2DetectCounter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\demux4.c
	.dbsym e audio2DetectCounter _audio2DetectCounter i
_unlock_counter::
	.blkb 2
	.area idata
	.word 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\demux4.c
	.dbsym e unlock_counter _unlock_counter i
_lock3gb::
	.blkb 1
	.area idata
	.byte 0
	.area data(ram, con, rel)
	.dbfile C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\demux4.c
	.dbsym e lock3gb _lock3gb c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\demux4.c
	.dbfunc e initPorts _initPorts fV
	.even
_initPorts::
	.dbline -1
	.dbline 85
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
; //SA-Add Start
; uint8 pair1 = 0;
; uint8 pair2 = 0;
; uint8 pPair1 = 0xFF;
; uint8 pPair2 = 0xFF;
; //SA-Add End
; 
; uint8 cableCd = UNLOCKED;
; uint16 cableCounter = 0; 
; 
; uint8 rxDataBuffer[10];
; uint8 *rxDataPointer = &rxDataBuffer[0];
; uint8 audio_select1;
; uint8 audio_select_SA; //SA-Add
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
	.dbline 90
;    // all ports are tri-stated on bootup (DDRx = 0, PORTx = 0)
; 
;    // {ALTERA11|ALTERA10|ALTERA9|ALTERA8|-|-|-|-}
;    // {   I    |    I   |   I   |   I   |I|I|I|I}
;    PORTA = 0x00;
	clr R2
	out 0x1b,R2
	.dbline 91
;    DDRA  = 0x00;
	out 0x1a,R2
	.dbline 96
;    
;    // {DIP8|DIP7|DIP6|DIP5|DIP4|DIP3|DIP2|DIP1}
;    // { I  | I  | I  | I  | I  | I  | I  | I  }
; //SA-Rem   PORTB = 0x00;
;    PORTB = 0xFF; //SA-Add
	ldi R24,255
	out 0x18,R24
	.dbline 97
;    DDRB  = 0x00;
	out 0x17,R2
	.dbline 101
;    
;    // {ALTERA7|ALTERA6|ALTERA5|ALTERA4|ALTERA3|ALTERA2|ALTERA1|ALTERA0}
;    // {   I   |   I   |   I   |   I   |   I   |   I   |   I   |   I   }
;    PORTC = 0x00;
	out 0x15,R2
	.dbline 102
;    DDRC  = BIT4;
	ldi R24,16
	out 0x14,R24
	.dbline 106
;    
;    // {-|-|-|CONF_CSO_B|CONF_DIN|CONF_MOSI|CONF_CCLK|FPGA_PROG_B}
;    // {I|I|I|    I     |    I   |    I    |    I    |     O     }
;    PORTD = 0x00;
	out 0x12,R2
	.dbline 107
;    DDRD  = BIT0;
	ldi R24,1
	out 0x11,R24
	.dbline 111
;    
;    // {SDI_LED|GR1_LED|GR2_LED|-|U7_TX_EN|-|-|-}
;    // {   O   |   O   |   O   |I|    O   |I|I|I}
;    PORTE = 0x00;
	out 0x3,R2
	.dbline 112
;    DDRE  = (BIT7|BIT6|BIT5|BIT3);
	ldi R24,232
	out 0x2,R24
	.dbline 116
;    
;    // {-|-|-|-|-|-|-|-}
;    // {I|I|I|I|I|I|I|I}
;    PORTF = 0x00;
	sts 98,R2
	.dbline 117
;    DDRF  = 0x00;
	sts 97,R2
	.dbline 121
;    
;    // {CONF_INIT_B|CONF_DONE|-|-|-}
;    // {     I     |    I    |I|I|I}
;    PORTG = 0x00;
	sts 101,R2
	.dbline 122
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
	.dbline 129
; }
; 
; /**
;  * wait for some time
;  */
; void wait(uint16 delay)
; {
	xjmp L4
L3:
	.dbline 131
;    while(delay)
;    {
	.dbline 132
;       WDR();
	wdr
	.dbline 133
; 	  delay--;
	subi R16,1
	sbci R17,0
	.dbline 134
;    }
L4:
	.dbline 130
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
	.dbline 141
; }
; 
; /**
;  * Initializing WatchDog
;  */
; void initWatchDog(void)
; {
	.dbline 142
;    WDR(); 
	wdr
	.dbline 143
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
	.dbline 150
; }
; 
; /**
;  * Initializing LEDs
;  */
; void initLeds(void)
; {
	.dbline 151
;     SDI_LED_PORT &= ~SDI_LED_BIT;
	cbi 0x3,7
	.dbline 152
; 	SDI_LED_DDR |= SDI_LED_BIT;
	sbi 0x2,7
	.dbline 154
; 	
; 	GR1_LED_PORT &= ~GR1_LED_BIT;
	cbi 0x3,6
	.dbline 155
; 	GR1_LED_DDR |= GR1_LED_BIT;
	sbi 0x2,6
	.dbline 157
; 	
; 	GR2_LED_PORT &= ~GR2_LED_BIT;
	cbi 0x3,5
	.dbline 158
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
	.dbline 165
; }
; 
; /**
;  * Turn SDI LED On or Off
;  */
; void setSdiLed(uint8 on)
; {
	.dbline 166
;    if (on)
	tst R16
	breq L9
X1:
	.dbline 167
;       SDI_LED_PORT |= SDI_LED_BIT;
	sbi 0x3,7
	xjmp L10
L9:
	.dbline 169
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
	.dbline 176
; } 
;  
; /**
;  * Turn GR1 LED On or Off
;  */
; void setGr1Led(uint8 on)
; {
	.dbline 177
;    if (on)
	tst R16
	breq L12
X2:
	.dbline 178
;       GR1_LED_PORT |= GR1_LED_BIT;
	sbi 0x3,6
	xjmp L13
L12:
	.dbline 180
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
	.dbline 187
; } 
;  
; /**
;  * Turn GR2 LED On or Off
;  */
; void setGr2Led(uint8 on)
; {
	.dbline 188
;    if (on)
	tst R16
	breq L15
X3:
	.dbline 189
;       GR2_LED_PORT |= GR2_LED_BIT;
	sbi 0x3,5
	xjmp L16
L15:
	.dbline 191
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
	.dbline 196
; } 
; 
; //Temporary Test Pins Start
; void initTestPins(void)
; {
	.dbline 197
;    TEST_PORT = 0x00;
	clr R2
	out 0x18,R2
	.dbline 198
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
	.dbline 202
; }
; 
; void setTestPin(uint8 tp)
; {
	.dbline 203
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
	.dbline 207
; }
; 
; void clearTestPin(uint8 tp)
; {
	.dbline 208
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
	.dbline 216
; }
; //Temporary Test Pins End
; 
; /**
;  * Initializing UART Control Pins
;  */
; void initUartControlPin(void)
; {
	.dbline 217
;    UART_TX_RX_PORT &= ~UART_TX_RX_BIT;
	cbi 0x3,3
	.dbline 218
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
	.dbline 229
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
	.dbline 231
;    //make sure Rx and Tx are disabled before setting up
;    UCSR0B &= ~(BIT4|BIT3); 
	in R24,0xa
	andi R24,231
	out 0xa,R24
	.dbline 234
;    //UCSR0B = 
;    // Double mode Disabled, Multi Processor Mode Disabled
;    UCSR0A &= ~(BIT1|BIT0);
	in R24,0xb
	andi R24,252
	out 0xb,R24
	.dbline 237
; 
;    // Asynchronous, No Parity, 1 Stop Bit, 8bit Data
;    UCSR0C |= (BIT2|BIT1);
	lds R24,149
	ori R24,6
	sts 149,R24
	.dbline 240
;    
;    // 9600 Baud -> UBRR = (4.9152MHz/(16 * 9600Hz)) - 1 = 31
;    UBRR0H &= ~(BIT3|BIT2|BIT1|BIT0);
	lds R24,144
	andi R24,240
	sts 144,R24
	.dbline 241
;    UBRR0L = 31;
	ldi R24,31
	out 0x9,R24
	.dbline 246
;    
;    //Rx Interrupt Enabled, Tx Interrupt Enabled, Rx Enable, Tx Enable
; //   rmwReg |= (BIT7|BIT6|BIT4|BIT3);
; //XTM4-Rem UCSR0B |= (BIT7|BIT4|BIT3);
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
	.dbline 302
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
	.dbline 303
;    UCSR0B &= ~BIT4;
	cbi 0xa,4
	.dbline 304
;    NOP();
	nop
	.dbline 305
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
	.dbline 309
; }
; 
; void uart0Transmit(uint8 data)
; {
	.dbline 310
;    if ((UCSR0A & 0x20) != 0)
	sbis 0xb,5
	rjmp L24
X4:
	.dbline 311
;    {	  	
	.dbline 312
;       UDR0 = data;
	out 0xc,R16
	.dbline 313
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
	.dbline 317
; }
; 
; void processUart(void)
; {
	.dbline 318
;    if (uart_byte1 == NO)
	lds R2,_uart_byte1
	tst R2
	brne L27
X5:
	.dbline 319
;    {
	.dbline 320
;       if ((uart_rx_data0 & BIT7) != 0)
	lds R2,_uart_rx_data0
	sbrs R2,7
	rjmp L28
X6:
	.dbline 321
; 	  {
	.dbline 322
; 	     uart_rx_data1 = uart_rx_data0;
	sts _uart_rx_data1,R2
	.dbline 323
; 	     uart_byte1 = YES;
	ldi R24,1
	sts _uart_byte1,R24
	.dbline 324
; 	  }
	.dbline 325
;    }
	xjmp L28
L27:
	.dbline 326
;    else if ((uart_rx_data0 & BIT7) == 0)
	lds R2,_uart_rx_data0
	sbrc R2,7
	rjmp L31
X7:
	.dbline 327
;    {
	.dbline 328
;       uart_byte1 = NO;
	clr R2
	sts _uart_byte1,R2
	.dbline 329
; 	  uart_rx_data0 = uart_rx_data1;
	lds R2,_uart_rx_data1
	sts _uart_rx_data0,R2
	.dbline 331
; 	  
; 	  if (uart_rx_data0 == 0xFF)
	mov R24,R2
	cpi R24,255
	brne L33
X8:
	.dbline 332
; 	  {
	.dbline 333
; 	     NOP();
	nop
	.dbline 334
; 	  }
	xjmp L32
L33:
	.dbline 335
; 	  else if (uart_rx_data0 == 0xE8) //is demux present?
	lds R24,_uart_rx_data0
	cpi R24,232
	brne L35
X9:
	.dbline 336
; 	  {
	.dbline 337
; 	     uart0_tx_data = 0xE0;
	ldi R24,224
	sts _uart0_tx_data,R24
	.dbline 338
; 		 TCNT0 = 30;
	ldi R24,30
	out 0x32,R24
	.dbline 339
;          TCCR0 |= 0x07;
	in R24,0x33
	ori R24,7
	out 0x33,R24
	.dbline 340
; 	  }
	xjmp L32
L35:
	.dbline 341
; 	  else if ((uart_rx_data0 & 0xE0) == 0xE0)
	lds R24,_uart_rx_data0
	andi R24,224
	cpi R24,224
	brne L32
X10:
	.dbline 342
; 	  {
	.dbline 343
; 		 audio_select1 = (uart_rx_data0 & (BIT2 | BIT1));
	lds R24,_uart_rx_data0
	andi R24,6
	sts _audio_select1,R24
	.dbline 344
; 		 audio_swap1 = uart_rx_data0 & BIT0;
	lds R24,_uart_rx_data0
	andi R24,1
	sts _audio_swap1,R24
	.dbline 345
; 		 input_select1 = uart_rx_data0 & BIT4;
	lds R24,_uart_rx_data0
	andi R24,16
	sts _input_select1,R24
	.dbline 347
; 		 
; 		 if (vidStandard == UNLOCKED)
	lds R2,_vidStandard
	tst R2
	brne L39
X11:
	.dbline 348
; 		    uart0_tx_data = 0x02;
	ldi R24,2
	sts _uart0_tx_data,R24
	xjmp L40
L39:
	.dbline 350
;          else
; 		    uart0_tx_data = 0x00;
	clr R2
	sts _uart0_tx_data,R2
L40:
	.dbline 353
; 
; //AMS4-Add Start
; 		 if (vidStandard != UNLOCKED)
	lds R2,_vidStandard
	tst R2
	breq L41
X12:
	.dbline 354
; 		 {
	.dbline 355
; 		    if (gr1Audio == UNLOCKED)
	lds R2,_gr1Audio
	tst R2
	brne L43
X13:
	.dbline 356
; 			{
	.dbline 357
; 			   uart0_tx_data |= BIT2;
	lds R24,_uart0_tx_data
	ori R24,4
	sts _uart0_tx_data,R24
	.dbline 358
; 			   uart0_tx_data |= BIT3;
	ori R24,8
	sts _uart0_tx_data,R24
	.dbline 359
; 			   uart0_tx_data |= BIT4;
	ori R24,16
	sts _uart0_tx_data,R24
	.dbline 360
; 			   uart0_tx_data |= BIT5;
	ori R24,32
	sts _uart0_tx_data,R24
	.dbline 361
; 			}
L43:
	.dbline 362
; 		 }
L41:
	.dbline 364
; //AMS4-Add End */
;          TCCR0 |= 0x07;
	in R24,0x33
	ori R24,7
	out 0x33,R24
	.dbline 365
; 	  }
	.dbline 366
;    }
	xjmp L32
L31:
	.dbline 368
;    else
;    {
	.dbline 369
;       uart_rx_data0 = 0;
	clr R2
	sts _uart_rx_data0,R2
	.dbline 370
; 	  uart_rx_data1 = 0;
	sts _uart_rx_data1,R2
	.dbline 371
; 	  uart_byte1 = NO; 
	sts _uart_byte1,R2
	.dbline 372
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
	.dbline 376
; }
; 
; uint8 uart0Receive(void)
; {
	.dbline 380
;    uint8 dummy;
;    uint8 i;
;    
;    if ((UCSR0A & 0x80) != 0)
	sbis 0xb,7
	rjmp L46
X14:
	.dbline 381
;    {
	.dbline 382
;       if ((UCSR0A & 0x1C) == 0) //check for parity, framing and buffer errors
	in R24,0xb
	andi R24,28
	brne L48
X15:
	.dbline 383
;       {
	.dbline 384
;          i = UDR0;
	in R20,0xc
	.dbline 385
;       }
	xjmp L49
L48:
	.dbline 387
;       else
;       {
	.dbline 388
;          dummy = UDR0;
	in R10,0xc
	.dbline 389
; 	     uart0RxReset();   
	xcall _uart0RxReset
	.dbline 390
;          i = 0xFF;
	ldi R20,255
	.dbline 391
;       }
L49:
	.dbline 392
;    }
L46:
	.dbline 394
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
	.dbfile C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\demux4.c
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
	.dbline 400
; }
; 
; 
; #pragma interrupt_handler uart0_rx_isr:19
; void uart0_rx_isr(void)
; {
	.dbline 403
;    uint8 dummy;
;    
;    if ((UCSR0A & 0x1C) == 0) //check for parity, framing and buffer errors
	in R24,0xb
	andi R24,28
	brne L51
X16:
	.dbline 404
;    {
	.dbline 405
;       uart_rx_data0 = UDR0;
	in R2,0xc
	sts _uart_rx_data0,R2
	.dbline 406
; 	  processUart();
	xcall _processUart
	.dbline 407
;    }
	xjmp L52
L51:
	.dbline 409
;    else
;    {
	.dbline 410
;       dummy = UDR0;
	in R10,0xc
	.dbline 411
; 	  uart0RxReset();   
	xcall _uart0RxReset
	.dbline 412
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
	.dbfile C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\demux4.c
	.dbfunc e uart0_tx_isr _uart0_tx_isr fV
	.even
_uart0_tx_isr::
	st -y,R0
	in R0,0x3f
	st -y,R0
	.dbline -1
	.dbline 418
; }
; 
; 
; #pragma interrupt_handler uart0_tx_isr:21
; void uart0_tx_isr(void)
; {
	.dbline 419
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
	.dbline 424
; }
; 
; 
; void initTimer0(void)
; {
	.dbline 425
;    TCCR0 = 0x00;
	clr R2
	out 0x33,R2
	.dbline 426
;    TCNT0 = 0x00;
	out 0x32,R2
	.dbline 427
;    OCR0  = 34;
	ldi R24,34
	out 0x31,R24
	.dbline 428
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
	.dbfile C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\demux4.c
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
	.dbline 433
; }
; 
; #pragma interrupt_handler timer0_ocm_isr:16
; void timer0_ocm_isr(void)
; {
	.dbline 434
;    TCCR0 = 0x00;
	clr R2
	out 0x33,R2
	.dbline 435
;    TCNT0 = 0x00;
	out 0x32,R2
	.dbline 436
;    UART_U7_TX_EN;
	sbi 0x3,3
	.dbline 437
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
	.dbfunc e getSaGrpSel _getSaGrpSel fc
;         grpSel -> R20
;             gr -> R16
	.even
_getSaGrpSel::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 443
; }
; //XTM4-Add End */
; 
; //SA-Add Start
; uint8 getSaGrpSel(uint8 gr)
; {
	.dbline 444
;    uint8 grpSel = 0;
	clr R20
	.dbline 446
;    
;    if (gr == 1)
	cpi R16,1
	brne L57
X17:
	.dbline 447
;    {
	.dbline 448
;       if (!(PINB & BIT2))
	sbic 0x16,2
	rjmp L59
X18:
	.dbline 449
; 	     grpSel += 1;
	inc R20
L59:
	.dbline 450
;       if (!(PINB & BIT1))
	sbic 0x16,1
	rjmp L58
X19:
	.dbline 451
; 	     grpSel += 2;
	subi R20,254    ; addi 2
	.dbline 452
;    }
	xjmp L58
L57:
	.dbline 453
;    else if (gr == 2)
	cpi R16,2
	brne L63
X20:
	.dbline 454
;    {
	.dbline 455
;       if (!(PINB & BIT5))
	sbic 0x16,5
	rjmp L65
X21:
	.dbline 456
; 	     grpSel += 1;
	inc R20
L65:
	.dbline 457
;       if (!(PINB & BIT4))
	sbic 0x16,4
	rjmp L67
X22:
	.dbline 458
; 	     grpSel += 2;
	subi R20,254    ; addi 2
L67:
	.dbline 459
;    }
L63:
L58:
	.dbline 461
; 
;    return grpSel;
	mov R16,R20
	.dbline -2
L56:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r grpSel 20 c
	.dbsym r gr 16 c
	.dbend
	.dbfunc e getSaPrSel _getSaPrSel fc
;          prSel -> R20
;             gr -> R16
	.even
_getSaPrSel::
	st -y,R20
	.dbline -1
	.dbline 465
; }
; 
; uint8 getSaPrSel(uint8 gr)
; {
	.dbline 466
;    uint8 prSel = 0;
	clr R20
	.dbline 468
;    
;    if (gr == 1)
	cpi R16,1
	brne L70
X23:
	.dbline 469
;    {
	.dbline 470
;       if (!(PINB & BIT3))
	sbic 0x16,3
	rjmp L71
X24:
	.dbline 471
; 	     prSel = 1;
	ldi R20,1
	.dbline 472
;    }		 
	xjmp L71
L70:
	.dbline 473
;    else if (gr == 2)
	cpi R16,2
	brne L74
X25:
	.dbline 474
;    {
	.dbline 475
;       if (!(PINB & BIT6))
	sbic 0x16,6
	rjmp L76
X26:
	.dbline 476
; 	     prSel = 1;
	ldi R20,1
L76:
	.dbline 477
;    }
L74:
L71:
	.dbline 479
; 
;    return prSel;
	mov R16,R20
	.dbline -2
L69:
	.dbline 0 ; func end
	ld R20,y+
	ret
	.dbsym r prSel 20 c
	.dbsym r gr 16 c
	.dbend
	.dbfunc e getAudioGroups _getAudioGroups fV
	.even
_getAudioGroups::
	st -y,R10
	.dbline -1
	.dbline 484
; }
; //SA-Add End
; 
; void getAudioGroups(void)
; {
	.dbline 488
; //SA-Rem   group1 = audio_select1 >> 1;
; //SA-Rem   group2 = group1 + 1;
; 
;    group1 = getSaGrpSel(1); //SA-Add
	ldi R16,1
	xcall _getSaGrpSel
	sts _group1,R16
	.dbline 489
;    group2 = getSaGrpSel(2); //SA-Add
	ldi R16,2
	xcall _getSaGrpSel
	sts _group2,R16
	.dbline 491
;    
;    if ((pGroup1 != group1) || (pGroup2 != group2))
	lds R2,_group1
	lds R3,_pGroup1
	cp R3,R2
	brne L81
X27:
	lds R3,_pGroup2
	cp R3,R16
	breq L79
X28:
L81:
	.dbline 492
;    {
	.dbline 493
;       setDmxGroupSelect(AUDIO_GROUP1, group1);
	lds R18,_group1
	ldi R16,1
	xcall _setDmxGroupSelect
	.dbline 494
; 	  setDmxGroupSelect(AUDIO_GROUP2, group2);
	lds R18,_group2
	ldi R16,2
	xcall _setDmxGroupSelect
	.dbline 495
;    }
L79:
	.dbline 497
;    
;    pGroup1 = group1;
	lds R2,_group1
	sts _pGroup1,R2
	.dbline 498
;    pGroup2 = group2;
	lds R2,_group2
	sts _pGroup2,R2
	.dbline 501
; 
; //SA-Add Start
;    pair1 = getSaPrSel(1); 
	ldi R16,1
	xcall _getSaPrSel
	mov R10,R16
	sts _pair1,R10
	.dbline 502
;    pair2 = getSaPrSel(2); 
	ldi R16,2
	xcall _getSaPrSel
	mov R10,R16
	sts _pair2,R10
	.dbline 504
;    
;    if ((pPair1 != pair1) || (pPair2 != pair2))
	lds R2,_pair1
	lds R3,_pPair1
	cp R3,R2
	brne L84
X29:
	lds R3,_pPair2
	cp R3,R16
	breq L82
X30:
L84:
	.dbline 505
;    {
	.dbline 506
;       if (pair1)
	lds R2,_pair1
	tst R2
	breq L85
X31:
	.dbline 507
; 	     setSwapAes();
	xcall _setSwapAes
	xjmp L86
L85:
	.dbline 509
; 	  else
; 	     clearSwapAes();
	xcall _clearSwapAes
L86:
	.dbline 511
; 	     
;       if (pair2)
	lds R2,_pair2
	tst R2
	breq L87
X32:
	.dbline 512
; 	     setSwapAes2();
	xcall _setSwapAes2
	xjmp L88
L87:
	.dbline 514
; 	  else
; 	     clearSwapAes2();
	xcall _clearSwapAes2
L88:
	.dbline 515
;    }
L82:
	.dbline 517
;    
;    pPair1 = pair1;
	lds R2,_pair1
	sts _pPair1,R2
	.dbline 518
;    pPair2 = pair2;
	lds R2,_pair2
	sts _pPair2,R2
	.dbline -2
L78:
	.dbline 0 ; func end
	ld R10,y+
	ret
	.dbend
	.dbfunc e getSelectedInput _getSelectedInput fV
	.even
_getSelectedInput::
	.dbline -1
	.dbline 537
; //SA-Add End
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
	.dbline 547
; /*SA-Rem Start
; //XTM4-Rem   
; //swap RX1 with RX2 input = input_select1;
;    if (input_select1) //swap RX1 with RX2
;       input = RX1;
;    else 
;       input = RX2;
; //   input = input_select1 >> 4; //XTM4-Add
; //SA-rem End */
;    input = PINB & BIT0; //SA-Add
	in R24,0x16
	andi R24,1
	sts _input,R24
	.dbline -2
L89:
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
	.dbline 554
; }
; 
; /**
;  *
;  */
; void processLockStatus(uint8 standard)
; {
	.dbline 555
;    if ((standard != UNLOCKED) && (pStandard == UNLOCKED))
	tst R10
	breq L91
X33:
	lds R2,_pStandard
	tst R2
	brne L91
X34:
	.dbline 556
;    {
	.dbline 557
;   	  initSi5324(1);
	ldi R16,1
	xcall _initSi5324
	.dbline 558
; 	  si5324SetupPll(1, standard);
	mov R18,R10
	ldi R16,1
	xcall _si5324SetupPll
	.dbline 559
; 	  iCal = YES;
	ldi R24,1
	sts _iCal,R24
	.dbline 560
;       txClock = UNLOCKED;
	clr R2
	sts _txClock,R2
	.dbline 561
; 	  txClockCounter = 0;
	clr R3
	sts _txClockCounter+1,R3
	sts _txClockCounter,R2
	.dbline 562
;    }
L91:
	.dbline 564
; 
;    pStandard = standard;
	sts _pStandard,R10
	.dbline -2
L90:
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
	.dbline 571
; }
; 
; /**
;  *
;  */
; uint8 debounceCableCd(uint8 cd)
; {
	.dbline 572
;    uint8  temp = UNLOCKED;
	clr R20
	.dbline 574
;    
;    if (cd == UNLOCKED)
	tst R16
	brne L94
X35:
	.dbline 575
;    {
	.dbline 576
;       cableCounter = 0;
	clr R2
	clr R3
	sts _cableCounter+1,R3
	sts _cableCounter,R2
	.dbline 577
; 	  temp = UNLOCKED;
	.dbline 578
;    }
	xjmp L95
L94:
	.dbline 579
;    else if (cd == LOCKED)
	cpi R16,1
	brne L96
X36:
	.dbline 580
;    {
	.dbline 581
;       if (cableCounter < CABLE_DEBOUNCE_VAL)
	lds R24,_cableCounter
	lds R25,_cableCounter+1
	cpi R24,15
	ldi R30,0
	cpc R25,R30
	brsh L98
X37:
	.dbline 582
;       {
	.dbline 583
;          cableCounter++;
	adiw R24,1
	sts _cableCounter+1,R25
	sts _cableCounter,R24
	.dbline 584
;       }	
	xjmp L99
L98:
	.dbline 586
;       else
;       { 	
	.dbline 587
;          temp = LOCKED;
	ldi R20,1
	.dbline 588
;       }
L99:
	.dbline 589
;    }
L96:
L95:
	.dbline 591
;       
;    return temp;
	mov R16,R20
	.dbline -2
L93:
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
	.dbline 598
; }
; 
; /**
;  *
;  */
; uint8 debounceTxClock(uint8 clk)
; {
	.dbline 599
;    uint8  temp = UNLOCKED;
	clr R20
	.dbline 601
;    
;    if (clk == UNLOCKED)
	tst R16
	brne L101
X38:
	.dbline 602
;    {
	.dbline 603
;       txClockCounter = 0;
	clr R2
	clr R3
	sts _txClockCounter+1,R3
	sts _txClockCounter,R2
	.dbline 604
; 	  temp = UNLOCKED;
	.dbline 605
;    }
	xjmp L102
L101:
	.dbline 606
;    else if (clk == LOCKED)
	cpi R16,1
	brne L103
X39:
	.dbline 607
;    {
	.dbline 608
;       if (txClockCounter < CLOCK_DEBOUNCE_VAL)
	lds R24,_txClockCounter
	lds R25,_txClockCounter+1
	cpi R24,10
	ldi R30,0
	cpc R25,R30
	brsh L105
X40:
	.dbline 609
;       {
	.dbline 610
;          txClockCounter++;
	adiw R24,1
	sts _txClockCounter+1,R25
	sts _txClockCounter,R24
	.dbline 611
;       }	
	xjmp L106
L105:
	.dbline 613
;       else
;       { 	
	.dbline 614
;          temp = LOCKED;
	ldi R20,1
	.dbline 615
;       }
L106:
	.dbline 616
;    }
L103:
L102:
	.dbline 618
;    
;    return temp;
	mov R16,R20
	.dbline -2
L100:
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
	.dbline 625
; }
; 
; /**
;  *
;  */
; uint8 debounceVidStandard(uint8 lock)
; {
	.dbline 626
;    uint8  temp = UNLOCKED;
	clr R10
	.dbline 628
;    
;    if (lock == UNLOCKED)
	tst R16
	brne L108
X41:
	.dbline 629
;    {
	.dbline 630
;       rxLockCounter = 0;
	clr R2
	clr R3
	sts _rxLockCounter+1,R3
	sts _rxLockCounter,R2
	.dbline 631
; 	  temp = UNLOCKED;
	.dbline 632
;    }
	xjmp L109
L108:
	.dbline 633
;    else if (lock != UNLOCKED)
	tst R16
	breq L110
X42:
	.dbline 634
;    {
	.dbline 635
;       if (rxLockCounter < SDI_DEBOUNCE_VAL)
	lds R24,_rxLockCounter
	lds R25,_rxLockCounter+1
	cpi R24,30
	ldi R30,0
	cpc R25,R30
	brsh L112
X43:
	.dbline 636
;       {
	.dbline 637
;          rxLockCounter++;
	adiw R24,1
	sts _rxLockCounter+1,R25
	sts _rxLockCounter,R24
	.dbline 638
;       }	
	xjmp L113
L112:
	.dbline 640
;       else
;       { 	
	.dbline 641
;          temp = lock;
	mov R10,R16
	.dbline 642
;       }
L113:
	.dbline 643
;    }
L110:
L109:
	.dbline 645
;     
;    return temp;
	mov R16,R10
	.dbline -2
L107:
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
	.dbline 652
; }
; 
; /**
;  *
;  */
; uint8 debounceAudio1Detect(uint8 aud)
; {
	.dbline 653
;    uint8  temp = UNLOCKED;
	clr R20
	.dbline 655
;    
;    if (aud == UNLOCKED)
	tst R16
	brne L115
X44:
	.dbline 656
;    {
	.dbline 657
;       audio1DetectCounter = 0;
	clr R2
	clr R3
	sts _audio1DetectCounter+1,R3
	sts _audio1DetectCounter,R2
	.dbline 658
; 	  temp = UNLOCKED;
	.dbline 659
;    }
	xjmp L116
L115:
	.dbline 660
;    else if (aud == LOCKED)
	cpi R16,1
	brne L117
X45:
	.dbline 661
;    {
	.dbline 662
;       if (audio1DetectCounter < AUDIO_DEBOUNCE_VAL)
	lds R24,_audio1DetectCounter
	lds R25,_audio1DetectCounter+1
	cpi R24,10
	ldi R30,0
	cpc R25,R30
	brsh L119
X46:
	.dbline 663
;       {
	.dbline 664
;          audio1DetectCounter++;
	adiw R24,1
	sts _audio1DetectCounter+1,R25
	sts _audio1DetectCounter,R24
	.dbline 665
;       }	
	xjmp L120
L119:
	.dbline 667
;       else
;       { 	
	.dbline 668
;          temp = LOCKED;
	ldi R20,1
	.dbline 669
;       }
L120:
	.dbline 670
;    }   
L117:
L116:
	.dbline 672
;    
;    return temp;
	mov R16,R20
	.dbline -2
L114:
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
	.dbline 679
; }
; 
; /**
;  *
;  */
; uint8 debounceAudio2Detect(uint8 aud)
; {
	.dbline 680
;    uint8  temp = UNLOCKED;
	clr R20
	.dbline 682
;    
;    if (aud == UNLOCKED)
	tst R16
	brne L122
X47:
	.dbline 683
;    {
	.dbline 684
;       audio2DetectCounter = 0;
	clr R2
	clr R3
	sts _audio2DetectCounter+1,R3
	sts _audio2DetectCounter,R2
	.dbline 685
; 	  temp = UNLOCKED;
	.dbline 686
;    }
	xjmp L123
L122:
	.dbline 687
;    else if (aud == LOCKED)
	cpi R16,1
	brne L124
X48:
	.dbline 688
;    {
	.dbline 689
;       if (audio2DetectCounter < AUDIO_DEBOUNCE_VAL)
	lds R24,_audio2DetectCounter
	lds R25,_audio2DetectCounter+1
	cpi R24,10
	ldi R30,0
	cpc R25,R30
	brsh L126
X49:
	.dbline 690
;       {
	.dbline 691
;          audio2DetectCounter++;
	adiw R24,1
	sts _audio2DetectCounter+1,R25
	sts _audio2DetectCounter,R24
	.dbline 692
;       }	
	xjmp L127
L126:
	.dbline 694
;       else
;       { 	
	.dbline 695
;          temp = LOCKED;
	ldi R20,1
	.dbline 696
;       }
L127:
	.dbline 697
;    }   
L124:
L123:
	.dbline 699
;    
;    return temp;
	mov R16,R20
	.dbline -2
L121:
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
	.dbline 703
; }
; 
; void main(void)
; {
	.dbline 704
;    CLI(); 	   		   		   					   	  //disable all interrupts
	cli
	.dbline 706
; 
;    initWatchDog();									  //initialize peripherals
	xcall _initWatchDog
	.dbline 707
;    initPorts();										  
	xcall _initPorts
	.dbline 708
;    initLeds();
	xcall _initLeds
	.dbline 709
;    initUartControlPin();
	xcall _initUartControlPin
	.dbline 710
;    initTimer0(); //XTM4-Add
	xcall _initTimer0
	.dbline 711
;    initUart0();
	xcall _initUart0
	.dbline 712
;    initXilinxPins();								  
	xcall _initXilinxPins
	.dbline 714
; 
;    SEI(); 		  		   							  //re-enable interrupts
	sei
	.dbline 717
; 
; //Failure Test-Add Start
;    enableFpga();
	xcall _enableFpga
	.dbline 718
;    wait(1000);
	ldi R16,1000
	ldi R17,3
	xcall _wait
	.dbline 719
;    disableFpga();
	xcall _disableFpga
	.dbline 720
;    wait(10000);
	ldi R16,10000
	ldi R17,39
	xcall _wait
	.dbline 721
;    enableFpga();
	xcall _enableFpga
	.dbline 722
;    wait(5000);
	ldi R16,5000
	ldi R17,19
	xcall _wait
	xjmp L130
L129:
	.dbline 735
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
L130:
	.dbline 734
	xcall _isFpgaReady
	tst R16
	breq L129
X50:
	.dbline 737
; 
;    if (isFpgaReady())								  //when FPGA is configured
	xcall _isFpgaReady
	tst R16
	brne X68
	xjmp L135
X68:
X51:
	.dbline 738
;    {
	.dbline 739
;       initXSpi();									  //init spi interface
	xcall _initXSpi
	.dbline 740
;    	  initSSpiSclk();								  //init spi clock for Si5324
	xcall _initSSpiSclk
	.dbline 741
; 	  initSi5335();									  //init Si5335
	xcall _initSi5335
	.dbline 742
;    	  initSi5324(1);								  //init Si5324
	ldi R16,1
	xcall _initSi5324
	.dbline 743
;    	  initExAes();									  //init external aes
	xcall _initExAes
	.dbline 744
;    }
	xjmp L135
L134:
	.dbline 893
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
	.dbline 894
; 	  WDR();
	wdr
	.dbline 896
; 	  
; 	  cableCd = getEqCD(input);  	  	              //get cable lock status 
	lds R16,_input
	xcall _getEqCD
	mov R10,R16
	sts _cableCd,R10
	.dbline 898
; 	  
; 	  if (input != pInput)					          //check if input has changed	  
	lds R2,_pInput
	lds R3,_input
	cp R3,R2
	breq L137
X52:
	.dbline 899
; 	  {
	.dbline 900
; 	  	 cableCd = UNLOCKED;				          //assume cable unlocked even if its locked
	clr R2
	sts _cableCd,R2
	.dbline 901
; 	  	 selectInput(input);				          //select input in FPGA
	mov R16,R3
	xcall _selectInput
	.dbline 902
; 		 assertSetEqCdSr(); 						  //set sr latch so tx parts go in reset even if new input is locked
	xcall _assertSetEqCdSr
	.dbline 903
; 		 NOP();										  
	nop
	.dbline 904
; 		 clearSetEqCdSr();  						  
	xcall _clearSetEqCdSr
	.dbline 905
; 		 setupSi5335(input);
	lds R16,_input
	xcall _setupSi5335
	.dbline 906
; 	  }
L137:
	.dbline 907
; 	  pInput = input;						          //save current input for next round	 	  
	lds R2,_input
	sts _pInput,R2
	.dbline 909
; 
; 	  cableCd = debounceCableCd(cableCd);             //debounce cable lock status
	lds R16,_cableCd
	xcall _debounceCableCd
	mov R10,R16
	sts _cableCd,R10
	.dbline 911
; 	  
; 	  if (cableCd == UNLOCKED)						  //if a no lock has been read, clear sr latch
	tst R16
	brne L139
X53:
	.dbline 912
; 	  {
	.dbline 913
; 	     assertRstEqCdSr(RX1);
	clr R16
	xcall _assertRstEqCdSr
	.dbline 914
; 	     clearRstEqCdSr(RX1);
	clr R16
	xcall _clearRstEqCdSr
	.dbline 915
; 	  }
L139:
	.dbline 917
; 
;       vidStandard = getVidStandard(input);	          //get sdi deserializer lock status   
	lds R16,_input
	xcall _getVidStandard
	mov R10,R16
	sts _vidStandard,R10
	.dbline 919
; 
; 	  if (cableCd == UNLOCKED)				          //if cable is unlocked  
	lds R2,_cableCd
	tst R2
	brne L141
X54:
	.dbline 920
; 	  {	 			  	 					//Failure Test-Add		  			
	.dbline 921
; 	     vidStandard = UNLOCKED;			          //don't trust sdi status, assume unlocked
	clr R2
	sts _vidStandard,R2
	.dbline 922
; 		 lock3gb = YES;						//Failure Test-Add
	ldi R24,1
	sts _lock3gb,R24
	.dbline 923
; 	  }	 		   							//Failure Test-Add
	xjmp L142
L141:
	.dbline 925
; 	  else									//Failure Test-Add
; 	     lock3gb = NO;						//Failure Test-Add
	clr R2
	sts _lock3gb,R2
L142:
	.dbline 927
; 
; 	  if (vidStandard == LOCK_3GB)					  //disable 3G level B for now
	lds R24,_vidStandard
	cpi R24,4
	brne L143
X55:
	.dbline 928
; 	     vidStandard = UNLOCKED;
	clr R2
	sts _vidStandard,R2
L143:
	.dbline 930
; 	  	 
; 	  vidStandard = debounceVidStandard(vidStandard); //debounce sdi lock status
	lds R16,_vidStandard
	xcall _debounceVidStandard
	mov R10,R16
	sts _vidStandard,R10
	.dbline 934
; 
; 
; //Failure Test-Add Start	  
; 	  if ((vidStandard == UNLOCKED) && (cableCd == LOCKED) && (lock3gb == NO))
	tst R16
	brne L145
X56:
	lds R24,_cableCd
	cpi R24,1
	brne L145
X57:
	lds R2,_lock3gb
	tst R2
	brne L145
X58:
	.dbline 935
; 	  {
	.dbline 936
; 	     unlock_counter++;
	lds R24,_unlock_counter
	lds R25,_unlock_counter+1
	adiw R24,1
	sts _unlock_counter+1,R25
	sts _unlock_counter,R24
	.dbline 937
; 	  }
L145:
	.dbline 939
; 	  	  
; 	  if (unlock_counter > 1000)
	ldi R24,1000
	ldi R25,3
	lds R2,_unlock_counter
	lds R3,_unlock_counter+1
	cp R24,R2
	cpc R25,R3
	brsh L147
X59:
	.dbline 940
; 	  {
	.dbline 941
; 	     unlock_counter = 0;
	clr R2
	clr R3
	sts _unlock_counter+1,R3
	sts _unlock_counter,R2
L149:
	.dbline 942
; 		 while(1);    //get a watchdog reset
L150:
	.dbline 942
	xjmp L149
L147:
	.dbline 946
; 	  }	 	  
; //Failure Test-Add End	  
; 
; 	  if (vidStandard == UNLOCKED)					  // if sdi is unlocked
	lds R2,_vidStandard
	tst R2
	brne L152
X60:
	.dbline 947
; 	  {
	.dbline 948
; 	  	 setDemuxReset(1);	    					  //reset demux core
	ldi R16,1
	xcall _setDemuxReset
	.dbline 949
; 	  	 setAesGenReset(1);							  //reset aes core
	ldi R16,1
	xcall _setAesGenReset
	.dbline 950
; 	  	 setAesGenReset(2);							  //reset aes core
	ldi R16,2
	xcall _setAesGenReset
	.dbline 951
; 		 iCal = NO;	 								  //disable ical
	clr R2
	sts _iCal,R2
	.dbline 952
; 	  	 setSdiLed(OFF);							  //turn off sdi led
	clr R16
	xcall _setSdiLed
	.dbline 956
; 
; //    	 setGr1Led(OFF); //Test-Add
; //	     setGr2Led(OFF); //Test-Add
; 	  }	  
	xjmp L153
L152:
	.dbline 958
; 	  else											  //if sdi is locked
; 	  {
	.dbline 959
; 	  	 if (vidStandard != LOCK_SD)				  //if format is not SD
	lds R24,_vidStandard
	cpi R24,1
	breq L154
X61:
	.dbline 960
; 		    clearDemuxReset(1);						  //demux core out of reset
	ldi R16,1
	xcall _clearDemuxReset
L154:
	.dbline 962
; 
; 	     setSdiLed(ON);								  //turn on sdi led
	ldi R16,1
	xcall _setSdiLed
	.dbline 963
;       }
L153:
	.dbline 965
; 
; 	  processLockStatus(vidStandard);				  //if locked after a nolock, calibrate clocks
	lds R16,_vidStandard
	xcall _processLockStatus
	.dbline 967
;       
; 	  if (iCal == YES)								  //if a calibration has started after acquiring lock
	lds R24,_iCal
	cpi R24,1
	brne L156
X62:
	.dbline 968
; 	  {
	.dbline 969
; 	     txClock = si5324GetLockStatus();			  //get calibation lock status
	xcall _si5324GetLockStatus
	mov R10,R16
	sts _txClock,R10
	.dbline 970
; 		 txClock = debounceTxClock(txClock);		  //debounce calibration lock status
	xcall _debounceTxClock
	mov R10,R16
	sts _txClock,R10
	.dbline 972
;  		 
; 		 if (txClock == LOCKED)						  //if calibration was successful
	cpi R16,1
	brne L158
X63:
	.dbline 973
; 		 {
	.dbline 974
; 		    iCal = NO;								  //disable calibration
	clr R2
	sts _iCal,R2
	.dbline 976
; 	  		
; 		    setTxDcmReset(); 						  //clear dcm reset sr latch
	xcall _setTxDcmReset
	.dbline 977
; 			NOP();			 
	nop
	.dbline 978
; 		 	clearTxDcmReset();
	xcall _clearTxDcmReset
	.dbline 979
; 			wait(100);
	ldi R16,100
	ldi R17,0
	xcall _wait
	.dbline 981
; 			
; 	     	setTxGtpReset();  						  //clear gtp reset sr latch
	xcall _setTxGtpReset
	.dbline 982
; 			NOP();			 
	nop
	.dbline 983
; 			clearTxGtpReset();
	xcall _clearTxGtpReset
	.dbline 984
; 	  		wait(100);
	ldi R16,100
	ldi R17,0
	xcall _wait
	.dbline 986
; 
;  		    setVidFifoReset();						  //clear vidfifo reset sr latch
	xcall _setVidFifoReset
	.dbline 987
; 			NOP();			  
	nop
	.dbline 988
; 	  		clearVidFifoReset();
	xcall _clearVidFifoReset
	.dbline 989
; 	  		wait(10);
	ldi R16,10
	ldi R17,0
	xcall _wait
	.dbline 991
; 			
; 	  	    setTxReset(); 	  						  //clear tx reset sr latch
	xcall _setTxReset
	.dbline 992
; 			NOP();			 									
	nop
	.dbline 993
; 	  		clearTxReset();
	xcall _clearTxReset
	.dbline 995
; 
; 	  	    if (vidStandard == LOCK_SD)				  //if format is SD
	lds R24,_vidStandard
	cpi R24,1
	brne L160
X64:
	.dbline 996
; 		       clearDemuxReset(1);					  //demux core out of reset
	ldi R16,1
	xcall _clearDemuxReset
L160:
	.dbline 1000
; 
; //	     	setGr1Led(ON); //Test-Add
; //	     	setGr2Led(ON); //Test-Add
; 	     }
L158:
	.dbline 1001
; 	  }  	  
L156:
	.dbline 1003
; 	  
; 	  gr1Audio = getAudioDetect(1);					  //get first group audio detect
	ldi R16,1
	xcall _getAudioDetect
	mov R10,R16
	sts _gr1Audio,R10
	.dbline 1004
; 	  gr2Audio = getAudioDetect(2);					  //get second group audio detect
	ldi R16,2
	xcall _getAudioDetect
	mov R10,R16
	sts _gr2Audio,R10
	.dbline 1005
; 	  gr1Audio = debounceAudio1Detect(gr1Audio);	  //debounce first group audio detect
	lds R16,_gr1Audio
	xcall _debounceAudio1Detect
	mov R10,R16
	sts _gr1Audio,R10
	.dbline 1006
; 	  gr2Audio = debounceAudio2Detect(gr2Audio);	  //debounce second group audio detect
	lds R16,_gr2Audio
	xcall _debounceAudio2Detect
	mov R10,R16
	sts _gr2Audio,R10
	.dbline 1008
; 
; 	  if (gr1Audio == LOCKED)						  //if first group audio detected
	lds R24,_gr1Audio
	cpi R24,1
	brne L162
X65:
	.dbline 1009
; 	  {
	.dbline 1010
; 	     clearAesGenReset(1);						  //take aes generators out of reset
	ldi R16,1
	xcall _clearAesGenReset
	.dbline 1011
; 		 setGr1Led(ON);	  
	ldi R16,1
	xcall _setGr1Led
	.dbline 1012
; 	  }
	xjmp L163
L162:
	.dbline 1014
; 	  else 											  //otherwise
; 	  {
	.dbline 1015
; 	     setAesGenReset(1);							  //keep aes generators in reset			 
	ldi R16,1
	xcall _setAesGenReset
	.dbline 1016
; 		 setGr1Led(OFF);	  
	clr R16
	xcall _setGr1Led
	.dbline 1017
; 	  }
L163:
	.dbline 1019
; 
; 	  if (gr2Audio == LOCKED)						  //if second group audio is detected
	lds R24,_gr2Audio
	cpi R24,1
	brne L164
X66:
	.dbline 1020
; 	  {
	.dbline 1021
; 	     clearAesGenReset(2);						  //take aes generators out of reset
	ldi R16,2
	xcall _clearAesGenReset
	.dbline 1022
; 		 setGr2Led(ON);
	ldi R16,1
	xcall _setGr2Led
	.dbline 1023
; 	  }	  
	xjmp L165
L164:
	.dbline 1025
; 	  else											  //otherwise
; 	  {
	.dbline 1026
; 	     setAesGenReset(2);							  //keep aes generators in reset
	ldi R16,2
	xcall _setAesGenReset
	.dbline 1027
; 		 setGr2Led(OFF);
	clr R16
	xcall _setGr2Led
	.dbline 1028
; 	  }
L165:
	.dbline 1029
; 	  getAudioGroups();					  	   		  //get audio groups selected from uart
	xcall _getAudioGroups
	.dbline 1030
; 	  getSelectedInput();							  //get input selected from uart
	xcall _getSelectedInput
	.dbline 1031
;    }
L135:
	.dbline 892
	xjmp L134
X67:
	.dbline -2
L128:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\demux4.c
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
_audio_select_SA::
	.blkb 1
	.dbsym e audio_select_SA _audio_select_SA c
_audio_select1::
	.blkb 1
	.dbsym e audio_select1 _audio_select1 c
_rxDataBuffer::
	.blkb 10
	.dbsym e rxDataBuffer _rxDataBuffer A[10:10]c
; #endif
; }
