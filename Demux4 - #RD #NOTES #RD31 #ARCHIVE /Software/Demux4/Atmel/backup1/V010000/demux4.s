	.module demux4.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\V010000\demux4.c
	.dbfunc e initPorts _initPorts fV
	.even
_initPorts::
	.dbline -1
	.dbline 18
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
; 
; /**
;  * Initialize all Ports
;  */
; void initPorts(void)
; {
	.dbline 23
;    // all ports are tri-stated on bootup (DDRx = 0, PORTx = 0)
; 
;    // {ALTERA11|ALTERA10|ALTERA9|ALTERA8|-|-|-|-}
;    // {   I    |    I   |   I   |   I   |I|I|I|I}
;    PORTA = 0x00;
	clr R2
	out 0x1b,R2
	.dbline 24
;    DDRA  = 0x00;
	out 0x1a,R2
	.dbline 28
;    
;    // {DIP8|DIP7|DIP6|DIP5|DIP4|DIP3|DIP2|DIP1}
;    // { I  | I  | I  | I  | I  | I  | I  | I  }
;    PORTB = 0x00;
	out 0x18,R2
	.dbline 29
;    DDRB  = 0x00;
	out 0x17,R2
	.dbline 33
;    
;    // {ALTERA7|ALTERA6|ALTERA5|ALTERA4|ALTERA3|ALTERA2|ALTERA1|ALTERA0}
;    // {   I   |   I   |   I   |   I   |   I   |   I   |   I   |   I   }
;    PORTC = 0x00;
	out 0x15,R2
	.dbline 34
;    DDRC  = 0x00;
	out 0x14,R2
	.dbline 38
;    
;    // {-|-|-|CONF_CSO_B|CONF_DIN|CONF_MOSI|CONF_CCLK|FPGA_PROG_B}
;    // {I|I|I|    I     |    I   |    I    |    I    |     O     }
;    PORTD = 0x00;
	out 0x12,R2
	.dbline 39
;    DDRD  = BIT0;
	ldi R24,1
	out 0x11,R24
	.dbline 43
;    
;    // {SDI_LED|GR1_LED|GR2_LED|-|U7_TX_EN|-|-|-}
;    // {   O   |   O   |   O   |I|    O   |I|I|I}
;    PORTE = 0x00;
	out 0x3,R2
	.dbline 44
;    DDRE  = (BIT7|BIT6|BIT5|BIT3);
	ldi R24,232
	out 0x2,R24
	.dbline 48
;    
;    // {-|-|-|-|-|-|-|-}
;    // {I|I|I|I|I|I|I|I}
;    PORTF = 0x00;
	sts 98,R2
	.dbline 49
;    DDRF  = 0x00;
	sts 97,R2
	.dbline 53
;    
;    // {CONF_INIT_B|CONF_DONE|-|-|-}
;    // {     I     |    I    |I|I|I}
;    PORTG = 0x00;
	sts 101,R2
	.dbline 54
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
	.dbline 61
; }
; 
; /**
;  * wait for some time
;  */
; void wait(uint16 delay)
; {
	xjmp L4
L3:
	.dbline 63
;    while(delay)
;    {
	.dbline 64
;       WDR();
	wdr
	.dbline 65
; 	  delay--;
	subi R16,1
	sbci R17,0
	.dbline 66
;    }
L4:
	.dbline 62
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
	.dbfunc e watchDogInit _watchDogInit fV
	.even
_watchDogInit::
	.dbline -1
	.dbline 73
; }
; 
; /**
;  * Initializing WatchDog
;  */
; void watchDogInit(void)
; {
	.dbline 74
;    WDR(); 
	wdr
	.dbline 75
;    WDTCR = 0x0B; //120ms time-out
	ldi R24,11
	out 0x21,R24
	.dbline -2
L6:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e initDevices _initDevices fV
	.even
_initDevices::
	.dbline -1
	.dbline 82
; }
; 
; /**
;  * Initializing all peripherals
;  */
; void initDevices(void)
; {
	.dbline 83
;    CLI(); //disable all interrupts
	cli
	.dbline 85
; 
;    initPorts();
	xcall _initPorts
	.dbline 86
;    initXilinxPins();
	xcall _initXilinxPins
	.dbline 87
;    xInitSpi();
	xcall _xInitSpi
	.dbline 88
;    watchDogInit();
	xcall _watchDogInit
	.dbline 90
;    //uart0Init();
;    initSi5335();
	xcall _initSi5335
	.dbline 91
;    initSi5324(1);
	ldi R16,1
	xcall _initSi5324
	.dbline 93
; 
;    SEI(); //re-enable interrupts
	sei
	.dbline -2
L7:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e main _main fV
	.even
_main::
	.dbline -1
	.dbline 98
; }
; 
; 
; void main(void)
; {
	.dbline -2
L8:
	.dbline 0 ; func end
	ret
	.dbend
; 
; }
