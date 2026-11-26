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
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\V010000\demux4.c
	.dbfunc e initPorts _initPorts fV
	.even
_initPorts::
	.dbline -1
	.dbline 56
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
; /******************************************************/
; 
; /**
;  * Initialize all Ports
;  */
; void initPorts(void)
; {
	.dbline 61
;    // all ports are tri-stated on bootup (DDRx = 0, PORTx = 0)
; 
;    // {ALTERA11|ALTERA10|ALTERA9|ALTERA8|-|-|-|-}
;    // {   I    |    I   |   I   |   I   |I|I|I|I}
;    PORTA = 0x00;
	clr R2
	out 0x1b,R2
	.dbline 62
;    DDRA  = 0x00;
	out 0x1a,R2
	.dbline 66
;    
;    // {DIP8|DIP7|DIP6|DIP5|DIP4|DIP3|DIP2|DIP1}
;    // { I  | I  | I  | I  | I  | I  | I  | I  }
;    PORTB = 0x00;
	out 0x18,R2
	.dbline 67
;    DDRB  = 0x00;
	out 0x17,R2
	.dbline 71
;    
;    // {ALTERA7|ALTERA6|ALTERA5|ALTERA4|ALTERA3|ALTERA2|ALTERA1|ALTERA0}
;    // {   I   |   I   |   I   |   I   |   I   |   I   |   I   |   I   }
;    PORTC = 0x00;
	out 0x15,R2
	.dbline 72
;    DDRC  = BIT4;
	ldi R24,16
	out 0x14,R24
	.dbline 76
;    
;    // {-|-|-|CONF_CSO_B|CONF_DIN|CONF_MOSI|CONF_CCLK|FPGA_PROG_B}
;    // {I|I|I|    I     |    I   |    I    |    I    |     O     }
;    PORTD = 0x00;
	out 0x12,R2
	.dbline 77
;    DDRD  = BIT0;
	ldi R24,1
	out 0x11,R24
	.dbline 81
;    
;    // {SDI_LED|GR1_LED|GR2_LED|-|U7_TX_EN|-|-|-}
;    // {   O   |   O   |   O   |I|    O   |I|I|I}
;    PORTE = 0x00;
	out 0x3,R2
	.dbline 82
;    DDRE  = (BIT7|BIT6|BIT5|BIT3);
	ldi R24,232
	out 0x2,R24
	.dbline 86
;    
;    // {-|-|-|-|-|-|-|-}
;    // {I|I|I|I|I|I|I|I}
;    PORTF = 0x00;
	sts 98,R2
	.dbline 87
;    DDRF  = 0x00;
	sts 97,R2
	.dbline 91
;    
;    // {CONF_INIT_B|CONF_DONE|-|-|-}
;    // {     I     |    I    |I|I|I}
;    PORTG = 0x00;
	sts 101,R2
	.dbline 92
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
	.dbline 99
; }
; 
; /**
;  * wait for some time
;  */
; void wait(uint16 delay)
; {
	xjmp L4
L3:
	.dbline 101
;    while(delay)
;    {
	.dbline 102
;       WDR();
	wdr
	.dbline 103
; 	  delay--;
	subi R16,1
	sbci R17,0
	.dbline 104
;    }
L4:
	.dbline 100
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
	.dbline 111
; }
; 
; /**
;  * Initializing WatchDog
;  */
; void initWatchDog(void)
; {
	.dbline 112
;    WDR(); 
	wdr
	.dbline 113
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
	.dbline 120
; }
; 
; /**
;  * Initializing LEDs
;  */
; void initLeds(void)
; {
	.dbline 121
;     SDI_LED_PORT &= ~SDI_LED_BIT;
	cbi 0x3,7
	.dbline 122
; 	SDI_LED_DDR |= SDI_LED_BIT;
	sbi 0x2,7
	.dbline 124
; 	
; 	GR1_LED_PORT &= ~GR1_LED_BIT;
	cbi 0x3,6
	.dbline 125
; 	GR1_LED_DDR |= GR1_LED_BIT;
	sbi 0x2,6
	.dbline 127
; 	
; 	GR2_LED_PORT &= ~GR2_LED_BIT;
	cbi 0x3,5
	.dbline 128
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
	.dbline 135
; }
; 
; /**
;  * Turn SDI LED On or Off
;  */
; void setSdiLed(uint8 on)
; {
	.dbline 136
;    if (on)
	tst R16
	breq L9
X1:
	.dbline 137
;       SDI_LED_PORT |= SDI_LED_BIT;
	sbi 0x3,7
	xjmp L10
L9:
	.dbline 139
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
	.dbline 146
; } 
;  
; /**
;  * Turn GR1 LED On or Off
;  */
; void setGr1Led(uint8 on)
; {
	.dbline 147
;    if (on)
	tst R16
	breq L12
X2:
	.dbline 148
;       GR1_LED_PORT |= GR1_LED_BIT;
	sbi 0x3,6
	xjmp L13
L12:
	.dbline 150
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
	.dbline 157
; } 
;  
; /**
;  * Turn GR2 LED On or Off
;  */
; void setGr2Led(uint8 on)
; {
	.dbline 158
;    if (on)
	tst R16
	breq L15
X3:
	.dbline 159
;       GR2_LED_PORT |= GR2_LED_BIT;
	sbi 0x3,5
	xjmp L16
L15:
	.dbline 161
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
	.dbline 166
; } 
; 
; //Temporary Test Pins Start
; void initTestPins(void)
; {
	.dbline 167
;    TEST_PORT = 0x00;
	clr R2
	out 0x18,R2
	.dbline 168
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
	.dbline 172
; }
; 
; void setTestPin(uint8 tp)
; {
	.dbline 173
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
	.dbline 177
; }
; 
; void clearTestPin(uint8 tp)
; {
	.dbline 178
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
	.dbline 186
; }
; //Temporary Test Pins End
; 
; /**
;  * Initializing UART Control Pins
;  */
; void initUartControlPin(void)
; {
	.dbline 187
;    UART_TX_RX_PORT &= ~UART_TX_RX_BIT;
	cbi 0x3,3
	.dbline 188
;    UART_TX_RX_DDR  &= ~UART_TX_RX_BIT;
	cbi 0x2,3
	.dbline -2
L20:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e initUart0 _initUart0 fV
	.even
_initUart0::
	.dbline -1
	.dbline 199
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
	.dbline 201
;    //make sure Rx and Tx are disabled before setting up
;    UCSR0B &= ~(BIT4|BIT3); 
	in R24,0xa
	andi R24,231
	out 0xa,R24
	.dbline 204
;    //UCSR0B = 
;    // Double mode Disabled, Multi Processor Mode Disabled
;    UCSR0A &= ~(BIT1|BIT0);
	in R24,0xb
	andi R24,252
	out 0xb,R24
	.dbline 207
; 
;    // Asynchronous, No Parity, 1 Stop Bit, 8bit Data
;    UCSR0C |= (BIT2|BIT1);
	lds R24,149
	ori R24,6
	sts 149,R24
	.dbline 210
;    
;    // 9600 Baud -> UBRR = (4.9152MHz/(16 * 9600Hz)) - 1 = 31
;    UBRR0H &= ~(BIT3|BIT2|BIT1|BIT0);
	lds R24,144
	andi R24,240
	sts 144,R24
	.dbline 211
;    UBRR0L = 31;
	ldi R24,31
	out 0x9,R24
	.dbline 215
;    
;    //Rx Interrupt Enabled, Tx Interrupt Enabled, Rx Enable, Tx Enable
; //   rmwReg |= (BIT7|BIT6|BIT4|BIT3);
;    UCSR0B |= (BIT7|BIT4|BIT3);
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
	.dbline 220
; }
; 
;   
; void processUart(void)
; {
	.dbline 221
;    uint8 *proc_pntr = &rxDataBuffer[0];
	ldi R16,<_rxDataBuffer
	ldi R17,>_rxDataBuffer
	xjmp L24
L23:
	.dbline 224
; 
;    while (proc_pntr != &rxDataBuffer[sizeof(rxDataBuffer) + 1])
;    {
	.dbline 225
;       if (*proc_pntr == 0x88)
	movw R30,R16
	ldd R24,z+0
	cpi R24,136
	brne L27
X4:
	.dbline 226
;          UDR0 = 0xE0;  		   //demux is present, power up test 
	ldi R24,224
	out 0xc,R24
	xjmp L28
L27:
	.dbline 227
; 	  else if ((*proc_pntr & 0x80) != 0)
	movw R30,R16
	ldd R2,z+0
	sbrs R2,7
	rjmp L29
X5:
	.dbline 228
; 	  {
	.dbline 229
; 		 audio_select1 = (*proc_pntr & (BIT2 | BIT1));
	ldd R24,z+0
	andi R24,6
	sts _audio_select1,R24
	.dbline 230
; 		 input_select1 = (*proc_pntr & BIT0);
	ldd R24,z+0
	andi R24,1
	sts _input_select1,R24
	.dbline 231
; 	  }
L29:
L28:
	.dbline 233
; 				 
; 	  *proc_pntr++ = 0;
	clr R2
	movw R30,R16
	st Z+,R2
	movw R16,R30
	.dbline 234
;    }
L24:
	.dbline 223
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
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\V010000\demux4.c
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
	.dbline 239
; }
; 
; #pragma interrupt_handler uart0_rx_isr:19
; void uart0_rx_isr(void)
; {
	.dbline 240
;    *rxDataPointer++ = UDR0;
	in R2,0xc
	lds R30,_rxDataPointer
	lds R31,_rxDataPointer+1
	st Z+,R2
	sts _rxDataPointer+1,R31
	sts _rxDataPointer,R30
	.dbline 242
;    
;    if (rxDataPointer == &rxDataBuffer[sizeof(rxDataBuffer + 1)])
	ldi R24,<_rxDataBuffer+2
	ldi R25,>_rxDataBuffer+2
	cp R30,R24
	cpc R31,R25
	brne L32
X7:
	.dbline 243
;    {
	.dbline 244
;       rxDataPointer = &rxDataBuffer[0];
	ldi R24,<_rxDataBuffer
	ldi R25,>_rxDataBuffer
	sts _rxDataPointer+1,R25
	sts _rxDataPointer,R24
	.dbline 245
; 	  processUart();
	xcall _processUart
	.dbline 246
;    }
L32:
	.dbline 248
;    
;    if ((UCSR0A & 0x20) != 0)
	sbis 0xb,5
	rjmp L36
X8:
	.dbline 249
;    {
	.dbline 250
; 	  if (vidStandard == UNLOCKED) 
	lds R2,_vidStandard
	tst R2
	brne L38
X9:
	.dbline 251
; 	  {
	.dbline 252
; 	     UDR0 = 0x72;
	ldi R24,114
	out 0xc,R24
	.dbline 253
; 	  }
	xjmp L39
L38:
	.dbline 254
;       else if (vidStandard == LOCK_SD)  //SD
	lds R24,_vidStandard
	cpi R24,1
	brne L40
X10:
	.dbline 255
; 	  {
	.dbline 256
; 	     UDR0 = 0x70;
	ldi R24,112
	out 0xc,R24
	.dbline 257
; 	  }
	xjmp L41
L40:
	.dbline 259
; 	  else  //HD
; 	  {
	.dbline 260
;          UDR0 = 0x30;
	ldi R24,48
	out 0xc,R24
	.dbline 261
;       }
L41:
L39:
	.dbline 262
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
	.dbfunc e setAudioGroups _setAudioGroups fV
	.even
_setAudioGroups::
	sbiw R28,1
	.dbline -1
	.dbline 266
; }
; 
; void setAudioGroups(void)
; {
	.dbline 267
;    group1 = audio_select1 >> 1;
	lds R2,_audio_select1
	lsr R2
	sts _group1,R2
	.dbline 268
;    group2 = group1 + 1;
	mov R24,R2
	subi R24,255    ; addi 1
	sts _group2,R24
	.dbline 270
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
	.dbline 271
;    {
	.dbline 272
;       setHdGroupSelect(RX1, AUDIO_GROUP1, group1);
	lds R2,_group1
	std y+0,R2
	ldi R18,1
	clr R16
	xcall _setHdGroupSelect
	.dbline 273
; 	  setHdGroupSelect(RX1, AUDIO_GROUP2, group2);
	lds R2,_group2
	std y+0,R2
	ldi R18,2
	clr R16
	xcall _setHdGroupSelect
	.dbline 280
; 
; //	  setHdDemuxReset(input, AUDIO_GROUP1);
; //	  setHdDemuxReset(input, AUDIO_GROUP2);
; //	  wait(10);
; //	  clearHdDemuxReset(input, AUDIO_GROUP1);
; //	  clearHdDemuxReset(input, AUDIO_GROUP2);
;    }
L43:
	.dbline 282
;    
;    pGroup1 = group1;
	lds R2,_group1
	sts _pGroup1,R2
	.dbline 283
;    pGroup2 = group2;
	lds R2,_group2
	sts _pGroup2,R2
	.dbline -2
L42:
	.dbline 0 ; func end
	adiw R28,1
	ret
	.dbend
	.dbfunc e setInputVideo _setInputVideo fV
	.even
_setInputVideo::
	.dbline -1
	.dbline 287
; }
; 
; void setInputVideo(void)
; {
	.dbline 288
;    input = input_select1;
	lds R2,_input_select1
	sts _input,R2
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
	.dbline 302
; }
; 
; /*
; #pragma interrupt_handler uart0_tx_isr:21
; void uart0_tx_isr(void)
; {
; }
; */
; 
; /**
;  *
;  */
; void processLockStatus(uint8 standard)
; {
	.dbline 303
;    if ((standard != UNLOCKED) && (pStandard == UNLOCKED))
	tst R10
	breq L48
X13:
	lds R2,_pStandard
	tst R2
	brne L48
X14:
	.dbline 304
;    {
	.dbline 305
;   	  initSi5324(1);
	ldi R16,1
	xcall _initSi5324
	.dbline 306
; 	  si5324SetupPll(1, standard);
	mov R18,R10
	ldi R16,1
	xcall _si5324SetupPll
	.dbline 307
; 	  iCal = YES;
	ldi R24,1
	sts _iCal,R24
	.dbline 308
;       txClock = UNLOCKED;
	clr R2
	sts _txClock,R2
	.dbline 309
; 	  txClockCounter = 0;
	sts _txClockCounter,R2
	.dbline 310
;    }
L48:
	.dbline 312
; 
;    pStandard = standard;
	sts _pStandard,R10
	.dbline -2
L47:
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
	.dbline 319
; }
; 
; /**
;  *
;  */
; uint8 debounceCableCd(uint8 cd)
; {
	.dbline 320
;    uint8  temp = UNLOCKED;
	clr R20
	.dbline 322
;    
;    if (cd == UNLOCKED)
	tst R16
	brne L51
X15:
	.dbline 323
;    {
	.dbline 324
;       cableCounter = 0;
	clr R2
	sts _cableCounter,R2
	.dbline 325
; 	  temp = UNLOCKED;
	.dbline 326
;    }
	xjmp L52
L51:
	.dbline 327
;    else if (cableCounter == CABLE_DEBOUNCE_VAL)
	lds R24,_cableCounter
	cpi R24,10
	brne L53
X16:
	.dbline 328
;    {
	.dbline 329
;       temp = LOCKED;
	ldi R20,1
	.dbline 330
;    }	
	xjmp L54
L53:
	.dbline 332
;    else
;    { 	
	.dbline 333
;       cableCounter++;
	lds R24,_cableCounter
	subi R24,255    ; addi 1
	sts _cableCounter,R24
	.dbline 334
;    }
L54:
L52:
	.dbline 336
;    
;    return temp;
	mov R16,R20
	.dbline -2
L50:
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
	.dbline 343
; }
; 
; /**
;  *
;  */
; uint8 debounceTxClock(uint8 clk)
; {
	.dbline 344
;    uint8  temp = UNLOCKED;
	clr R20
	.dbline 346
;    
;    if (clk == UNLOCKED)
	tst R16
	brne L56
X17:
	.dbline 347
;    {
	.dbline 348
;       txClockCounter = 0;
	clr R2
	sts _txClockCounter,R2
	.dbline 349
; 	  temp = UNLOCKED;
	.dbline 350
;    }
	xjmp L57
L56:
	.dbline 351
;    else if (txClockCounter == CLOCK_DEBOUNCE_VAL)
	lds R24,_txClockCounter
	cpi R24,10
	brne L58
X18:
	.dbline 352
;    {
	.dbline 353
;       temp = LOCKED;
	ldi R20,1
	.dbline 354
;    }	
	xjmp L59
L58:
	.dbline 356
;    else
;    { 	
	.dbline 357
;       txClockCounter++;
	lds R24,_txClockCounter
	subi R24,255    ; addi 1
	sts _txClockCounter,R24
	.dbline 358
;    }
L59:
L57:
	.dbline 360
;    
;    return temp;
	mov R16,R20
	.dbline -2
L55:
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
	.dbline 367
; }
; 
; /**
;  *
;  */
; uint8 debounceRxLock(uint8 lock)
; {
	.dbline 368
;    uint8  temp = UNLOCKED;
	clr R10
	.dbline 370
;    
;    if (lock == UNLOCKED)
	tst R16
	brne L61
X19:
	.dbline 371
;    {
	.dbline 372
;       rxLockCounter = 0;
	clr R2
	sts _rxLockCounter,R2
	.dbline 373
; 	  temp = UNLOCKED;
	.dbline 374
;    }
	xjmp L62
L61:
	.dbline 375
;    else if (rxLockCounter == SDI_DEBOUNCE_VAL)
	lds R24,_rxLockCounter
	cpi R24,50
	brne L63
X20:
	.dbline 376
;    {
	.dbline 377
;       temp = lock;
	mov R10,R16
	.dbline 378
;    }	
	xjmp L64
L63:
	.dbline 380
;    else
;    { 	
	.dbline 381
;       rxLockCounter++;
	lds R24,_rxLockCounter
	subi R24,255    ; addi 1
	sts _rxLockCounter,R24
	.dbline 382
;    }
L64:
L62:
	.dbline 384
;    
;    return temp;
	mov R16,R10
	.dbline -2
L60:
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
	.dbline 390
; }
; 
; //#define TEST
; 
; void main(void)
; {
	.dbline 391
;    CLI(); //disable all interrupts
	cli
	.dbline 393
; 
;    initWatchDog();
	xcall _initWatchDog
	.dbline 394
;    initPorts();
	xcall _initPorts
	.dbline 395
;    initLeds();
	xcall _initLeds
	.dbline 396
;    initUartControlPin();
	xcall _initUartControlPin
	.dbline 397
;    initUart0();
	xcall _initUart0
	.dbline 398
;    initSSpiSclk();
	xcall _initSSpiSclk
	.dbline 400
; 
;    SEI(); //re-enable interrupts
	sei
	xjmp L67
L66:
	.dbline 404
; 
;    //Wait for FPGA to configure
;    while (!isFpgaReady())
;    {
	.dbline 406
; //      fpgaTimer++;
; 	  WDR();
	wdr
	.dbline 407
;    }
L67:
	.dbline 403
	xcall _isFpgaReady
	tst R16
	breq L66
X21:
	.dbline 409
; 
;    NOP();
	nop
	.dbline 411
;    
;    if (isFpgaReady())
	xcall _isFpgaReady
	tst R16
	brne X30
	xjmp L72
X30:
X22:
	.dbline 412
;    {
	.dbline 413
;       initXilinxPins();
	xcall _initXilinxPins
	.dbline 415
; 	  
; 	  enableFpga();
	xcall _enableFpga
	.dbline 416
; 	  wait(10);
	ldi R16,10
	ldi R17,0
	xcall _wait
	.dbline 417
; 	  disableFpga();
	xcall _disableFpga
	.dbline 418
; 	  wait(10);
	ldi R16,10
	ldi R17,0
	xcall _wait
	.dbline 419
; 	  enableFpga();
	xcall _enableFpga
	.dbline 420
; 	  wait(10);
	ldi R16,10
	ldi R17,0
	xcall _wait
	.dbline 422
;    
;       initXSpi();
	xcall _initXSpi
	.dbline 423
; 	  initSi5335();
	xcall _initSi5335
	.dbline 424
;    	  initSi5324(1);
	ldi R16,1
	xcall _initSi5324
	.dbline 425
;    	  initExAes();
	xcall _initExAes
	.dbline 426
;    }
	xjmp L72
L71:
	.dbline 429
;    
;    while(1)
;    {
	.dbline 430
; 	  WDR();
	wdr
	.dbline 434
; 	  
; #ifndef TEST
; 	  
; 	  cableCd = getEqCD(input);
	lds R16,_input
	xcall _getEqCD
	mov R10,R16
	sts _cableCd,R10
	.dbline 436
; 
; 	  if (input != pInput)
	lds R2,_pInput
	lds R3,_input
	cp R3,R2
	breq L74
X23:
	.dbline 437
; 	  	 cableCd = UNLOCKED;
	clr R2
	sts _cableCd,R2
L74:
	.dbline 438
; 	  pInput = input;	 	  
	lds R2,_input
	sts _pInput,R2
	.dbline 440
; 
; 	  cableCd = debounceCableCd(cableCd);
	lds R16,_cableCd
	xcall _debounceCableCd
	mov R10,R16
	sts _cableCd,R10
	.dbline 442
; 	  
; 	  if (cableCd == UNLOCKED)
	tst R16
	brne L76
X24:
	.dbline 443
; 	  {
	.dbline 444
; 	     setTxGtpReset();           //Reset GTP
	xcall _setTxGtpReset
	.dbline 445
;   		 setVidFifoReset();			//RESET TX FIFO
	xcall _setVidFifoReset
	.dbline 446
; 	  	 setHdDemuxReset(RX1, 1);	//RESET DEMUX CORES
	ldi R18,1
	clr R16
	xcall _setHdDemuxReset
	.dbline 447
; 	  	 setHdDemuxReset(RX1, 2);	//RESET AES CORES
	ldi R18,2
	clr R16
	xcall _setHdDemuxReset
	.dbline 448
; 	  }	  
L76:
	.dbline 449
; 	  vidStandard = getVidStandard(input, cableCd);
	lds R18,_cableCd
	lds R16,_input
	xcall _getVidStandard
	mov R10,R16
	sts _vidStandard,R10
	.dbline 450
; 	  vidStandard = debounceRxLock(vidStandard);
	xcall _debounceRxLock
	mov R10,R16
	sts _vidStandard,R10
	.dbline 452
; 
; 	  if (vidStandard != UNLOCKED)
	tst R16
	breq L78
X25:
	.dbline 453
; 	  {
	.dbline 454
; 	  	 clearHdDemuxReset(RX1, 1);		//DEMUX CORES
	ldi R18,1
	clr R16
	xcall _clearHdDemuxReset
	.dbline 455
; 	  	 clearHdDemuxReset(RX1, 2);		//AES CORES
	ldi R18,2
	clr R16
	xcall _clearHdDemuxReset
	.dbline 456
; 	  }	  
L78:
	.dbline 458
; 
; 	  selectInput(input);
	lds R16,_input
	xcall _selectInput
	.dbline 460
; 
; 	  setAudioGroups();
	xcall _setAudioGroups
	.dbline 462
; 
; 	  setInputVideo();
	xcall _setInputVideo
	.dbline 464
; 	  
; 	  processLockStatus(vidStandard);
	lds R16,_vidStandard
	xcall _processLockStatus
	.dbline 465
; 	  if (iCal == YES)
	lds R24,_iCal
	cpi R24,1
	brne L80
X26:
	.dbline 466
; 	  {
	.dbline 467
; 	     txClock = si5324GetLockStatus();
	xcall _si5324GetLockStatus
	mov R10,R16
	sts _txClock,R10
	.dbline 468
; 		 txClock = debounceTxClock(txClock);
	xcall _debounceTxClock
	mov R10,R16
	sts _txClock,R10
	.dbline 470
;  		 
; 		 if (txClock == LOCKED)
	cpi R16,1
	brne L82
X27:
	.dbline 471
; 		 {
	.dbline 472
; 		    iCal = NO;
	clr R2
	sts _iCal,R2
	.dbline 474
; 	  		
; 	  		clearTxGtpReset();
	xcall _clearTxGtpReset
	.dbline 475
; 	  		wait(100);
	ldi R16,100
	ldi R17,0
	xcall _wait
	.dbline 477
; 
; 	  		clearVidFifoReset();
	xcall _clearVidFifoReset
	.dbline 478
; 	  		wait(10);
	ldi R16,10
	ldi R17,0
	xcall _wait
	.dbline 480
; 			
; 	  		setTxReset();
	xcall _setTxReset
	.dbline 481
; 	  		wait(10);
	ldi R16,10
	ldi R17,0
	xcall _wait
	.dbline 482
; 	  		clearTxReset();
	xcall _clearTxReset
	.dbline 483
; 	  		NOP();
	nop
	.dbline 492
;   			//setHdGroupSelect(input, AUDIO_GROUP1, group1);
;    			//setHdGroupSelect(input, AUDIO_GROUP2, group2);
; 
; 			//setHdDemuxReset(input, AUDIO_GROUP1);
; 			//setHdDemuxReset(input, AUDIO_GROUP2);
; 			//wait(10);
; 			//clearHdDemuxReset(input, AUDIO_GROUP1);
; 			//clearHdDemuxReset(input, AUDIO_GROUP2);
; 	     }
L82:
	.dbline 493
; 	  }  	  
L80:
	.dbline 495
; 	  
; 	  if (vidStandard == UNLOCKED)
	lds R2,_vidStandard
	tst R2
	brne L84
X28:
	.dbline 496
; 	  	 setSdiLed(OFF);
	clr R16
	xcall _setSdiLed
	xjmp L85
L84:
	.dbline 498
; 	  else
; 	     setSdiLed(ON);
	ldi R16,1
	xcall _setSdiLed
L85:
	.dbline 502
; 
; #endif
;       
;       NOP();
	nop
	.dbline 751
; #ifdef TEST
; 	  	  cableCd = getEqCD(input);
; 	  selectInput(input);
; 
; 	  for (test2 = 0; test2 < 0x2D; test2++)
; 	  {
; 	     test1 = xRead(test2);
; 		 WDR();
; 	  }
; 
; 	  getVidInfo(input, cableCd, &vidInfo);
; 	  NOP();
; 
; 	  /*while (vidInfo.rate == 0x05)
; 	  		getVidInfo(input, cableCd, &vidInfo);
; 	  NOP();*/
; 
; 	  for (test2 = 0; test2 < 144; test2++)
; 	  {
; 	     if (test2 == 12)
; 		    test2 = 19;
; 	     if (test2 == 26)
; 		    test2 = 31;
; 	     if (test2 == 37)
; 		    test2 = 40;
; 	     if (test2 == 49)
; 		    test2 = 55;
; 	     if (test2 == 56)
; 		    test2 = 128;
; 	     if (test2 == 133)
; 		    test2 = 134;
; 	     if (test2 == 140)
; 		    test2 = 142;
; 		  
; 		 test1 = sspiRead(SI5324_1, test2);
; 		 WDR();
; 	  }
; 
; 	  vidStandard = getVidStandard(input, cableCd);
; 	  NOP();
; 	  
; 	  si5324SetupPll(1, vidStandard);
; 	  NOP();
; 
; 	  while (sspiRead(SI5324_1, 0x82) & BIT0)
; 	     WDR();
; 	  NOP();
; 
; 	  test1 = sspiRead(SI5324_1, 0x82);
; 	  NOP();
; 	  
; 	  si5324SetupPll(1, vidStandard);
; 	  NOP();
; 
; 	  while (sspiRead(SI5324_1, 0x82) & BIT0)
; 	     WDR();
; 	  NOP();
; 
; 	  test1 = sspiRead(SI5324_1, 0x82);
; 	  NOP();
; 
; 	  setTxGtpReset();
; 	  wait(100);
; 	  clearTxGtpReset();
; 	  wait(1000);
; 	  NOP();
; 
; 	  setVidFifoReset();
; 	  wait(100);		
; 	  clearVidFifoReset();
; 	  wait(1000);
; 	  NOP();
; 	  
; 	  /*for (test2 = 0; test2 < 144; test2++)
; 	  {
; 	     if (test2 == 12)
; 		    test2 = 19;
; 	     if (test2 == 26)
; 		    test2 = 31;
; 	     if (test2 == 37)
; 		    test2 = 40;
; 	     if (test2 == 49)
; 		    test2 = 55;
; 	     if (test2 == 56)
; 		    test2 = 128;
; 	     if (test2 == 133)
; 		    test2 = 134;
; 	     if (test2 == 140)
; 		    test2 = 142;
; 		  
; 		 test1 = sspiRead(SI5324_1, test2);
; 		 WDR();
; 	  }*/
; 
; 	  
; 	  setTxReset();
; 	  wait(10);
; 	  clearTxReset();
; 	  NOP();
; 	  
;       txClock = si5324GetLockStatus();
; 	  NOP();
; 	  
; 	  setHdGroupSelect(RX1, AUDIO_GROUP1, 0x00);
; 
; 	  setHdDemuxReset(RX1, 0);
;       wait(10);
; 	  clearHdDemuxReset(RX1, 0);
;       NOP();
; 
; 	  setHdDemuxReset(RX1, 1);
;       wait(10);
; 	  clearHdDemuxReset(RX1, 1);
;       NOP();
; 
; 	  setSwapAes();
; 	  NOP();
; 	  clearSwapAes();
; 	  NOP();
; 
; 	  setHdGroupSelect(RX1, AUDIO_GROUP1, 0x01);
; 
; 	  setHdDemuxReset(RX1, 0);
;       wait(10);
; 	  clearHdDemuxReset(RX1, 0);
;       NOP();
; 
; 	  setSwapAes();
; 	  NOP();
; 	  clearSwapAes();
; 	  NOP();
; 
; 	  setHdGroupSelect(RX1, AUDIO_GROUP1, 0x02);
; 
; 	  setHdDemuxReset(RX1, 0);
;       wait(10);
; 	  clearHdDemuxReset(RX1, 0);
;       NOP();
; 
; 	  setSwapAes();
; 	  NOP();
; 	  clearSwapAes();
; 	  NOP();
; 
; 	  setHdGroupSelect(RX1, AUDIO_GROUP1, 0x03);
; 
; 	  setHdDemuxReset(RX1, 0);
;       wait(10);
; 	  clearHdDemuxReset(RX1, 0);
;       NOP();
; 
; 	  setSwapAes();
; 	  NOP();
; 	  clearSwapAes();
; 	  NOP();
; 	  for (test2 = 0; test2 < 0x2D; test2++)
; 	  {
; 	     test1 = xRead(test2);
; 		 WDR();
; 	  }
; 	  
; /*	  si5335SetRxRefClk1(DISABLE);
; 	  //disableFpga();
; 	  setRxGtpReset(RX1);
; 	  wait(10);
; 	  clearRxReset(RX1);
;       NOP();
; 
;   	  si5335SetRxRefClk1(ENABLE);
; 
; 	  NOP();
; 	  disableFpga();
; 	  
; 	  setRxPllReset(RX1);
; 	  wait(100);
; 	  clearRxPllReset(RX1);
; 	  NOP();
; 	  
; 	  si5335SetRxRefClk1(ENABLE);
; 	  NOP();
; 	        
; 	  setRxGtpReset(RX1);
; 	  wait(10);
; 	  clearRxReset(RX1);
;       NOP();
; 	  
; 	  setRxPllReset(RX1);
; 	  wait(100);
; 	  clearRxPllReset(RX1);
; 	  NOP();
; 
; 	  
; 	  setHdDemuxReset(input, 1);
;       wait(10);
; 	  clearHdDemuxReset(input, 1);
;       NOP();
; 
; 	  si5324SetupPll(1, vidInfo.standard);
; 	  wait(1000);
; 	  wait(1000);
; 	  wait(1000);
; 	  wait(1000);
; 	  wait(1000);
; 	  wait(1000);
; 	  wait(1000);
; 	  wait(1000);
; 	  wait(1000);
; 	  wait(1000);
; 	  wait(1000);
; 	  wait(1000);
; 	  wait(1000);
; 	  wait(1000);
; 	  wait(1000);
;       NOP();
; 	  
; 	  setTxGtpReset();
; 	  wait(1000);
; 	  wait(1000);
; 	  wait(1000);
; 	  wait(1000);
; 	  wait(1000);
; 	  wait(1000);
; 	  wait(1000);
; 	  wait(1000);
; 	  clearTxGtpReset();
; 	  wait(1000);
; 	  wait(1000);
; 	  wait(1000);
; 	  wait(1000);
; 	  wait(1000);
; 	  wait(1000);
; 	  wait(1000);
; 	  wait(1000);
; 	  wait(1000);
; 	  
; 	  for (test2 = 0; test2 < 186; test2++)
; 	  {
; 	     test1 = sspiRead(SI5324_1, test2);
; 		 NOP();
; 		 WDR();
; 	  }
; 	  
; 	  for (test2 = 0; test2 < 0x2D; test2++)
; 	  {
; 	     test1 = xRead(test2);
; 		 WDR();
; 	  } */
; #endif	  
;    }
L72:
	.dbline 428
	xjmp L71
X29:
	.dbline -2
L65:
	.dbline 0 ; func end
	ret
	.dbend
	.area bss(ram, con, rel)
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\V010000\demux4.c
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
