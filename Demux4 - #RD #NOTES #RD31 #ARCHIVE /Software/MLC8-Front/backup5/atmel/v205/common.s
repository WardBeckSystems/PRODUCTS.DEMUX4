	.module common.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\MLC8\Software\atmel\v205\common.c
	.dbfunc e wait_ms _wait_ms fV
;              i -> R20,R21
;           time -> R16,R17
	.even
_wait_ms::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 37
; #include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
; #include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.
; #include <eeprom.h>		//The EEPROM read and write functions
; 
; #define UP				   	    1
; #define DOWN			   	    2
; 
; #define AES75						1
; #define AES110						2
; #define ANALOG						3
; #define SDI12						4
; #define SDI34						5
; //Ali-Add Start
; #define SDI56						6
; #define SDI78						7
; //Ali-Add End
; #define ASSIGNS						0
; #define INTERNAL					0
; #define NO							0
; #define YES							1
; #define SOURCE_SCREEN				1
; 
; extern unsigned char source;
; extern unsigned char aes75_enabled, aes110_enabled, analog_enabled, sdi12_enabled, sdi34_enabled;
; extern unsigned char inputs_enabled;
; extern unsigned char screen_display;
; extern unsigned char audio_source;
; extern unsigned char refresh;
; extern unsigned char screen;
; extern unsigned char audio_source_max, audio_source_min;
; extern unsigned char analog_available;
; 
; /****************************************************************/
; /*	This section for initialization and useful subroutines  	*/
; /****************************************************************/
; void wait_ms(int time)
; {
	xjmp L3
L2:
	.dbline 40
; 	int i;
; 	
; 	while(time){
	.dbline 41
; 	 		  for(i=0;i<100;i++)
	clr R20
	clr R21
L5:
	.dbline 42
; 			  	  WDR();		  // this loop equals one ms
	wdr
L6:
	.dbline 41
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 41
	cpi R20,100
	ldi R30,0
	cpc R21,R30
	brlt L5
X0:
	.dbline 44
; 	 		  
; 			  --time;
	subi R16,1
	sbci R17,0
	.dbline 45
; 			  }
L3:
	.dbline 40
	cpi R16,0
	cpc R16,R17
	brne L2
X1:
	.dbline -2
L1:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r i 20 I
	.dbsym r time 16 I
	.dbend
	.dbfunc e wait_us _wait_us fV
;              i -> R20,R21
;           time -> R16,R17
	.even
_wait_us::
	st -y,R20
	st -y,R21
	.dbline -1
	.dbline 50
; 			  
; }	 
; /*************************************************************/
; void wait_us(int time)
; {
	xjmp L11
L10:
	.dbline 53
; 	int i;
; 	
; 	while(time){
	.dbline 54
; 	 		  for(i=0;i<=1;i++)
	clr R20
	clr R21
L13:
	.dbline 55
; 			  	  WDR();		  // this loop equals one us
	wdr
L14:
	.dbline 54
	subi R20,255  ; offset = 1
	sbci R21,255
	.dbline 54
	ldi R24,1
	ldi R25,0
	cp R24,R20
	cpc R25,R21
	brge L13
X2:
	.dbline 57
; 	 		  
; 			  --time;
	subi R16,1
	sbci R17,0
	.dbline 58
; 			  }
L11:
	.dbline 53
	cpi R16,0
	cpc R16,R17
	brne L10
X3:
	.dbline -2
L9:
	.dbline 0 ; func end
	ld R21,y+
	ld R20,y+
	ret
	.dbsym r i 20 I
	.dbsym r time 16 I
	.dbend
	.dbfunc e watchdog_init _watchdog_init fV
	.even
_watchdog_init::
	.dbline -1
	.dbline 66
; 			  
; }	 		
; /****************************************************************/
; //Watchdog initialisation
; // prescale: 16K cycles
; 
; void watchdog_init(void)
; {
	.dbline 67
;  	 WDR(); 				//this prevents a timeout on enabling
	wdr
	.dbline 68
;  	 WDTCR = 0x08; 			//WATCHDOG ENABLED - dont forget to issue WDRs
	ldi R24,8
	out 0x21,R24
	.dbline -2
L17:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e EEPROM_initialization _EEPROM_initialization fV
	.even
_EEPROM_initialization::
	.dbline -1
	.dbline 74
; }
; /***************************************************************/
; /*	This is the section for the EEPROM subroutines			   */
; /***************************************************************/
; void EEPROM_initialization(void)
; {
	.dbline 76
;  // Reset the EEPROM control and data registers
;  EEDR = 0;
	clr R2
	out 0x1d,R2
	.dbline 77
;  EECR = 0;
	out 0x1c,R2
	.dbline -2
L18:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e SAVE_DATA _SAVE_DATA fV
;          data1 -> R10
;       address1 -> R12
	.even
_SAVE_DATA::
	st -y,R10
	st -y,R12
	mov R10,R18
	mov R12,R16
	.dbline -1
	.dbline 81
; }
; /*************************************************************/
; void SAVE_DATA(unsigned char address1, unsigned char data1)
; {
	xjmp L21
L20:
	.dbline 83
;  while (EEPROMwrite(address1, data1))
; 	WDR();
	wdr
L21:
	.dbline 82
	mov R18,R10
	mov R16,R12
	clr R17
	xcall _EEPROMwrite
	cpi R16,0
	cpc R16,R17
	brne L20
X4:
	.dbline 84
;  WDR();
	wdr
	.dbline -2
L19:
	.dbline 0 ; func end
	ld R12,y+
	ld R10,y+
	ret
	.dbsym r data1 10 c
	.dbsym r address1 12 c
	.dbend
;  
; }
