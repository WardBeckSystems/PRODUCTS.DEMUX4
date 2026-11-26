
;************ CPU CONTROL MACROS **********

BANK0		MACRO
		BCF STATUS,5
    		BCF STATUS,6
		ENDM

BANK1		MACRO
		BSF STATUS,5
		BCF STATUS,6
		ENDM

BANK2		MACRO
		BCF STATUS,5
		BSF STATUS,6
		ENDM

BANK3		MACRO
		BSF STATUS,5
		BSF STATUS,6
		ENDM

write	macro
	bcf portb,5	;DISPLAY write pulse
	nop
	bsf portb,5
	ENDM


address0	macro
		bcf portc,2	;a2 = 0 set for char ram digit0
		bcf portc,1	;a1 = 0
		bcf portc,0	;a0 = 0
		ENDM
address1	macro
		bcf portc,2	;a2 = 0 set for char ram digit1
		bcf portc,1	;a1 = 0
		bsf portc,0	;a0 = 1
		ENDM
address2	macro
		bcf portc,2	;a2 = 0 set for char ram digit2
		bsf portc,1	;a1 = 1
		bcf portc,0	;a0 = 0
		ENDM
address3	macro
		bcf portc,2	;a2 = 0 set for char ram digit3
		bsf portc,1	;a1 = 1
		bsf portc,0	;a0 = 1
		ENDM
address4	macro
		bsf portc,2	;a2 = 1 set for char ram digit4
		bcf portc,1	;a1 = 0
		bcf portc,0	;a0 = 0
		ENDM
address5	macro
		bsf portc,2	;a2 = 1 set for char ram digit5
		bcf portc,1	;a1 = 0
		bsf portc,0	;a0 = 1
		ENDM
address6	macro
		bsf portc,2	;a2 = 1 set for char ram digit6
		bsf portc,1	;a1 = 1
		bcf portc,0	;a0 = 0
		ENDM
address7	macro
		bsf portc,2	;a2 = 1 set for char ram digit0
		bsf portc,1	;a1 = 1
		bsf portc,0	;a0 = 1
		ENDM
BINIT	EQU 0X4F
;************ PROGRAM CONSTANTS ***********

Z	EQU 2		;ZER0 FLAG IN STATUS REG                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       
;DISPLAY CHARACTERS
CHARA	EQU 0X41
CHARB	EQU 0X42
CHARBL	EQU 0X62
CHARC	EQU 0X43
CHARD	EQU 0X44
CHARE	EQU 0X45
CHARF	EQU 0X46
CHARFl	EQU 0X66
CHARG	EQU 0X47
CHARH	EQU 0X48
CHARI	EQU 0X49
CHARJ	EQU 0X4A
CHARK	EQU 0X4B
CHARL	EQU 0X4C
CHARM	EQU 0X4D
CHARN	EQU 0X4E
CHARO	EQU 0X4F
CHARP	EQU 0X50
CHARQ	EQU 0X51
CHARR	EQU 0X52
CHARS	EQU 0X53
CHART	EQU 0X54
CHARU	EQU 0X55
CHARV	EQU 0X56
CHARW	EQU 0X57
CHARX	EQU 0X58
CHARXL	EQU 0X78
CHARY	EQU 0X59
CHARZ	EQU 0X5A
CHARZl	EQU 0X7A
CHAR0	EQU 0X30
CHAR1	EQU 0X31
CHAR2	EQU 0X32
CHAR3	EQU 0X33
CHAR4	EQU 0X34
CHAR5	EQU 0X35
CHAR6	EQU 0X36
CHAR7	EQU 0X37
CHAR8	EQU 0X38
CHAR9	EQU 0X39

CHARBLANK	EQU 0X20
CHARPLUS	EQU 0X2B
CHARMINUS	EQU 0X2D
CHARcolon	EQU 0X3a

;EEPROM	CONSTANTS
eepgd		equ	0x07
wren		equ	0x02
wr		equ	0x01
rd		equ	0x00
;*************  BANK0  RAM *****************
	ORG 20H 	;BANK0 MEMORY 

scan0	res 1	;
pscan0	res 1	;previous scan
bounce	res 1	;debounce counter
flag0	res 1	;debounce routine flags

tx_count res 1
tx_count1 res 1
tx_count2 res 1

dis0	res 1	;ms digit
dis1	res 1	;
dis2	res 1	;
dis3	res 1	;
dis4	res 1	;
dis5	res 1	;
dis6	res 1	;
dis7	res 1	;ls digit
disctl	res 1	;display flags (mode,x,x,x,x,x,x,x)
;disflash res 1

peakdisplay1	res 1
peakdisplay2	res 1
aes_peak	res 1
sdi_peak	res 1
analog_peak	res 1

uart0		res 1		;uart temp files,rx(0,0,0,term,hp,a2,a1,a0)
uart1		res 1
uart2		res 1
uartflags	res 1
tx0		res 1		;uart tx address byte
tx1		res 1		;uart tx status byte
tx2		res 1		;tx faggs
txflags		res 1

sourcea	res 1		;  analog source (active,0,0,term,hp,a2,a1,a0)
sourced	res 1		;  aes source (active,0,0,term,hp,a2,a1,a0)
sources1	res 1		;  sdi source (active,0,0,0,hp,a2,a1,a0)
sources2	res 1
sourceset1	res 1
sourceset2	res 1
an_mode	res 1
dig_mode	res 1
READ	res 1
bcount	res 1
bcount1	res 1
press_flag 	res 1
lock	res 1
match	res 1
count	res 1
hold	res 1

alvl1	res 1		;analog level front jack
;alvl2	res 1		;analog level rear panel
dlvl1	res 1		;aes level front jack
;dlvl2	res 1		;aes level rear panel 110
slvl1	res 1
;slvl2	res 1
plvl1	res 1
msblvl	res 1
lsblvl	res 1
auto1	res 1
auto2	res 1
DISDEL  RES 1		;DELAY
phasemeter res 1
rxtimeout res 1
SOURCEANL  res 1

lockflash0 res 1
lockflash1 res 1
lockflash2 res 1
lockflash3 res 1
lockflash4 res 1

window_counter	res	1
window_counter1	res	1

polecount0	res 1	
polecount1	res 1
polecount2	res 1

rem0	res 1
rem1	res 1
rem2	res 1	
rem3	res 1
rem4	res 1
remm0	res 1
remm1	res 1

setup1	res 1	
setup2	res 1
eeaddress	res 1
;multisend0	res 1
;multisend1	res 1

comout		res 1
comout2		res 1
comout3		res 1
com		res 1
com1		res 1

temp0		res 1
temp1		res 1
temp2		res 1

 ;Ali-Add Start
sdi_input_sel   res 1
sources2a      res 1
sources2b      res 1
slvl1a		   res 1
slvl1b         res 1
;Ali-Add End

;********************  BANK 1 FILE REISTERS************


;    160 THROUGH 256 ARE GENERAL PURPOSE REGISTERS



;***************  RESET  ****************************
	ORG 0
RESET   GOTO INIT


;*************	INTERRUPTS  *************************

	ORG 4H
	RETFIE
;******  TABLE LOOKUP ****************************

;************** INIT  *******************************************************************************
INIT	
	bank0

	MOVLW 	B'100001'	;rd,wr,a3,a2,a2,a1,a0
	MOVWF	PORTA

	MOVLW 	B'00000000'	;
	MOVWF 	PORTB

	MOVLW 	B'00000000'	;bi-directional data bus d7 ... d0
	MOVWF 	PORTC

	MOVLW	B'11111111'	;
	MOVWF 	PORTd

	MOVLW 	B'000'		;
	MOVWF 	PORTe

	BANK1
	
	MOVLW 	b'11100001'	;
	MOVWF 	TRISA
	
	MOVLW 	B'11000011'	;
	MOVWF 	TRISB
			
	BcF 	OPTION_REG,7	;ENABLE PORT B WEAK PULL-UPS
	
	MOVLW 	B'10000000'	;
	MOVWF 	TRISC
	
	MOVLW 	b'00000000'	;
	MOVWF 	TRISD

	MOVLW 	b'11100000'	;E2=AUD1 LED,E1=AUD2 LED,E0=ERROR LED
	MOVWF 	TRISE

	;BSF 	ADCON1,7	;RIGHT-JUSTIFIED FIRST 6 ZEROES
	BcF 	ADCON1,7	;LEFT-JUSTIFIED LAST 6 ZEROES
	BSF 	ADCON1,PCFG3	;porta/e is digital i/o
	BSF 	ADCON1,PCFG2
	BSF 	ADCON1,PCFG1
	BCF 	ADCON1,PCFG0

	BANK0

	bsf porta,2	;display reset high
	bCf portb,4	;display chip enable	
	BCF PORTA,2	;RESET DISPLAY
	CLRF DIS0
RESDEL	INCFSZ DIS0,1
	GOTO RESDEL
	bsf porta,2	;display reset high
	bsf portb,4	;display chip enable	
	call display_set
	MOVLW CHARA
	movwf dis0
	MOVLW CHARN
	movwf dis1
	MOVLW CHARG
	movwf dis2
	MOVLW CHAR1
	movwf dis3
	MOVLW CHARBLANK
	movwf dis4
	MOVLW CHARPLUS
	movwf dis5
	MOVLW CHAR4
	movwf dis6
	MOVLW CHARBLANK
	movwf dis7
	clrf disctl
	clrf sourced
	clrf sources1
	;clrf sources2
	movlw 1
	movwf sources2
	;movwf an_mode
	;movwf dig_mode
	
	clrf peakdisplay1
	movlw 15
	movwf peakdisplay2	
	clrf aes_peak
	clrf sdi_peak
	clrf analog_peak

	clrf match

	clrf sourcea 
	clrf sourceset1
	clrf sourceset2
	bcf sourceset1,7	;settings mode on power up
	bsf sourceset1,2
	bsf sourced,5	;set address of aes 01 bits 6,5
	bsf sources1,6	;set address of sdi 10 bits 6,5
	bsf sourcea,7
	bsf sources1,5
;	movlw 5
	movlw 10
	movwf count

	clrf flag0
	clrf temp2

	bcf flag0,7
	MOVLW 64	;power up to +4
	MOVWF alvl1
	MOVLW 40	;power up to -20
	MOVWF dlvl1
	movwf slvl1
	movlw 19	;power up to 4 db peak detection
	movwf plvl1
	clrf tx2	;test
	clrf intcon	;disable all intterrupts
	clrf txflags
	clrf rem2
	clrf scan0
	clrf pscan0
	clrf bounce
	clrf auto2
	clrf auto1
	clrf uart0
	clrf uart1
	clrf uart2
	clrf uartflags
	clrf tx0
	clrf tx1
	clrf polecount1
	clrf polecount0
	clrf rxtimeout
	clrf phasemeter
	clrf lockflash0
	clrf lockflash1
	clrf lockflash2
	clrf lockflash3
	clrf comout
	clrf comout2
	clrf com
	clrf com1
	clrf read
	clrf press_flag
	clrf window_counter
	movlw 100
	movwf window_counter1
	;movlw 0x03
	movlw 0x05
	;movlw 0x07
	movwf bcount
	movlw 0x07
	movwf bcount1
	movlw 100
	movwf comout3
	movwf tx_count
	movwf tx_count1
	movwf tx_count2
	movlw 20
	movwf lockflash3
	
	movwf lockflash1

	movlw 10
	;movlw 5
	movwf polecount1
	movlw 255
	movwf polecount2
	clrf rem2
	movlw 75
	movwf rem4
	movlw 250
	movwf rem3
	clrf remm0
	movlw 210
	movwf remm1
	clrf lock
	clrf hold

    ;clrf sdi_input_sel ;Ali-Add

;------------setup uart ----------
	bank1	
	movlw b'00100000'
	movwf txsta
	movlw 7		;9600 baud
	movwf spbrg
	bank0
	movlw b'10010000'
	movwf rcsta
	BCF PORTc,5	;RS485 IN RX MODE

;-----------SETUP TIMER2 -------

	movlw b'00000001'
	MOVWF SOURCEANL

;-----------a/d converter setup ----------

	bsf adcon0,7	;a/d clock=fosc/32
	bcf adcon0,6
	bcf adcon0,5	;analog input is ra0	
	bcf adcon0,4
	bcf adcon0,3
	bcf adcon0,2	;a 1 starts conversion,a 0 indicates conversion complete
	bsf adcon0,0	;turn a/d converter on

	clrf rem0
	movlw 128
	movwf rem1
	
	;goto nomatch

;read eeprom here
	movlw 35
	movwf eeaddress
	call eer	;read first time detect 'aaaa'	
	movf setup1,w
	xorlw 0xaa
	btfss status,z
	goto nomatch
	movf setup1,w
	xorlw 0xaa
	btfss status,z
	goto nomatch

;aaaa matched, read status
	bsf match,0

	movlw 0
	movwf eeaddress
	call eer	;read analog	
	movf setup1,w
	movwf sourcea

	movlw 1
	movwf eeaddress
	call eer	;read analog	
	movf setup1,w
	movwf alvl1
	
	movlw 2
	movwf eeaddress
	call eer	;read analog	
	movf setup1,w
	movwf sourced
	
	movlw 3
	movwf eeaddress
	call eer	;read analog	
	movf setup1,w
	movwf dlvl1

	movlw 4
	movwf eeaddress
	call eer
	movf setup1,w
	movwf sources2		;STORE CURRENT SDI SOURCE

	movlw 5
	movwf eeaddress
	call eer	;read analog	
	movf setup1,w
	movwf slvl1		;STORE CURRENT SDI LEVEL
		
	movlw 6
	movwf eeaddress
	call eer
	movf setup1,w
	movwf sources1		;STORE CURRENT SDI CONTROL DATA

	movlw 7
	movwf eeaddress
	call eer
	movf setup1,w
	movwf sourceset1		;STORE CURRENT SDI CONTROL DATA

	movlw 8
	movwf eeaddress
	call eer	;read analog	
	movf setup1,w
	movwf plvl1

;Ali-Add Start
	movlw 9
	movwf eeaddress
	call eer	;read analog	
	movf setup1,w
	movwf sdi_input_sel

	movlw 10
	movwf eeaddress
	call eer
	movf setup1,w
	movwf sources2a

	movlw 11
	movwf eeaddress
	call eer
	movf setup1,w
	movwf sources2b

	movlw 12
	movwf eeaddress
	call eer
	movf setup1,w
	movwf slvl1a

	movlw 13
	movwf eeaddress
	call eer
	movf setup1,w
	movwf slvl1b
;Ali-Add End
nomatch	

	bsf txflags,0	;tx send data
	
	bsf porta,3
	
	btfss match,0
	bsf sourcea,7

	goto program


