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

write		macro
		bcf porte,2	;DISPLAY write pulse
		nop
		bsf porte,2
		ENDM

address0	macro
		bcf porte,1	;a1 = 0 set for char ram digit0
		bcf porte,0	;a0 = 0
		ENDM

address1	macro
		bsf porte,1	;a1 = 0 set for char ram digit1
		bcf porte,0	;a0 = 1
		ENDM

address2	macro
		bcf porte,1	;a1 = 1 set for char ram digit2
		bsf porte,0	;a0 = 0
		ENDM

address3	macro
		bsf porte,1	;a1 = 1 set for char ram digit3
		bsf porte,0	;a0 = 1
		ENDM

BINIT		EQU 	0X4F
;bounce_num	equ	0x05
bounce_num	equ	0x0A
xpt1		equ	0x02
xpt2		equ	0x03
xpt3		equ	0x04
xpt4		equ	0x05
xptaes		equ	0x02
lock_num	equ	0x07
;lock_num1	equ	0x06
;lock_num2	equ	0x07
lock_num1	equ	10		;aes lock xpt
lock_num2	equ	4		;aes unlock xpt

;EEPROM	CONSTANTS
eepgd		equ	0x07
wren		equ	0x02
wr		equ	0x01
rd		equ	0x00

;DISPLAY CONSTANTS
charS		equ	b'11010011'
charD		equ	b'11000100'
charA		equ	b'11000001'
charB		equ b'11000010' ;Ali-Add
charE		equ	b'11000101'
charN		equ	b'11001110'
charL		equ	b'11001100'
charG		equ	b'11000111'
charI		equ	b'11001001'
charblank	equ	b'10100000'
charm		equ	b'11001101'
charu		equ	b'11010101'
chart		equ	b'11010100'
charv		equ	b'11010110'

char0		equ	b'10110000'
char1		equ	b'10110001'
char2		equ	b'10110010'
char3		equ	b'10110011'
char4		equ	b'10110100'
char5		equ	b'10110101'
char6		equ	b'10110110'
char7		equ	b'10110111'
char8		equ	b'10111000'

;cs8415 registers
cs8415reg1def	equ	b'00000000'
cs8415reg1mute	equ	b'00100000'

cs8415reg2off	equ	b'01000111'

cs8415reg2def	equ	b'01000000'
cs8415reg2s1	equ	b'01000001'
cs8415reg2s2	equ	b'01000010'
cs8415reg2s3	equ	b'01000011'
cs8415reg2s4	equ	b'01000100'
;cs8415reg2mute 	equ	b'01000101'
cs8415reg2s5	equ	b'01000101'
cs8415reg2s6	equ	b'01000110'
cs8415reg2mute	equ	b'01000000'

cs8415reg4def	equ	b'01000001'
cs8415reg4stop	equ	b'00000001'

cs8415reg6def	equ	b'10000000'
;cs8415reg17def	equ	b'00010000'
cs8415reg17def	equ	b'00011111'

		org	0
reset		call 	init
		goto	program

		org	20h
DELAY1		RES 	1	;TEMP REG FOR DELAY ROUTINES
DELAY2		RES 	1	;TEMP REG FOR DELAY ROUTINES
input		res	1
bounce_reg	res	1
bounce_count	res	1
input_flag	res	1
bounce_flag	res	1
mute_flag	res	1
dis0		res	1
dis1		res	1
dis2		res	1
dis3		res	1
mode		res	1
sourced		res	1
sources		res	1
sourcea		res	1
cs8415_16	res	1
cs8415reg1	res	1
cs8415reg2	res 	1
cs8415reg3	res	1
cs8415reg4	res 	1
cs8415reg6	res 	1
cs8415reg9	res	1
cs8415reg17	res 	1
temp0		res	1
temp1		res	1
temp2		res	1
temp4		res	1
txflags		res	1
polecount0	res	1
polecount1	res	1
polecount2	res 	1
tx0		res	1
tx1		res	1
uart0		res	1
uart2		res	1
comout2		res	1
comout3		res	1
lockflash0	res	1
lockflash1	res	1
lockflash2	res 	1
lockflash3	res 	1
lockflash4	res	1
lockflash5	res	1
lockflash6	res	1
lockflash7	res	1
lockflash8	res	1
lockflash9	res	1
lockflash10	res	1
lockflash11	res	1
lock_counter	res 	1
lock_counter1	res	1
lock_counter2	res	1
lock_counter3	res	1
window_counter	res	1
window_counter1	res	1
disctl		res	1
sdi_dis		res	1
aes_dis		res	1
analog_dis	res	1
lock		res	1
rem2		res	1
rem3		res	1
rem4		res	1
bcount		res	1
bcount1		res	1
bcount2		res	1
bcount3		res 	1
eeaddress	res	1
setup1		res	1
press_flag	res	1
temp		res	1
comout		res	1
count		res	1
read		res	1
ee_data		res	1	;aes75/110,x,x,*2,xpt4,xpt3,xpt2,xpt1
				;		x x
				;		0 0	analog
				;		0 1	digital
				;		1 0	sdi
				;		1 1	reserved
;Ali-Add	Start		
sdiab         res  1  
sourcesa   res   1
sourcesb   res   1
;Ali-Add End				
		ORG 	4H		
		RETFIE
;***********************************************
;************** INIT  ******************************
INIT
		bank0

		MOVLW 	B'11110111'	;rd,wr,a3,a2,a2,a1,a0
		MOVWF	PORTA

		MOVLW 	B'11111111'	;
		MOVWF 	PORTB

		MOVLW 	B'11111111'	;bi-directional data bus d7 ... d0
		MOVWF 	PORTC

		MOVLW	B'01111111'	;
		MOVWF 	PORTd

		MOVLW 	B'11111111'	;
		MOVWF 	PORTe

		BANK1
	
		MOVLW 	b'11010001'	;
		MOVWF 	TRISA
	
		MOVLW 	B'11001001'	;
		MOVWF 	TRISB
			
	 	BsF 	OPTION_REG,7	;ENABLE PORT B WEAK PULL-UPS
		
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
		bsf 	adcon0,7	;a/d clock=fosc/32
		bcf 	adcon0,6
		bcf 	adcon0,5	;analog input is ra0	
		bcf 	adcon0,4
		bcf 	adcon0,3
		bcf 	adcon0,2	;a 1 starts conversion,a 0 indicates conversion complete
		bsf 	adcon0,0	;turn a/d converter on

            
;***************** uart setup *****************************
		bank1
		movlw	b'00100000'
		movwf 	txsta
		movlw	7
		movwf	spbrg		;set 9600 baud
		bank0
		movlw	b'10010000'
		movwf	rcsta
		bcf	portc,1
		bcf	rcsta,4
		bsf	rcsta,4
;***********************************************************
	
		;bcf	PORTC,xpt1
		bsf 	PORTC,xpt1
		bSf	PORTC,xpt2
		bsf	PORTC,xpt3
		bSf	PORTC,xpt4
		bsf	porta,xptaes
		bsf	PORTA,1		;TURN OFF 110
		bcf	portc,0		;turn on 75
		bcf	PORTa,5		;TURN OFF MUTE TALLEY
		
		clrf	intcon
		clrf	input_flag
		clrf	mute_flag

		bsf	input_flag,7
		
		clrf	uart2
		clrf	comout
		movlw	10
		movwf	count
		movlw	100
		movwf	window_counter1
		clrf	press_flag
		clrf	lockflash0
		clrf	lockflash1
		clrf	lockflash5
		clrf	lockflash6
		clrf	lockflash8
		clrf	lockflash10
		movlw	lock_num1
		movwf	lock_counter1
		clrf	lock_counter
		movlw	lock_num2
		movwf	lock_counter3
		clrf	lock_counter2
		clrf	window_counter
		clrf	read
		movlw	5
		movwf	delay1
		movlw	lock_num
		movwf	lockflash2
		movwf	lockflash3
		movwf	lockflash4
		movwf	lockflash7
		movwf	lockflash9
		movwf	lockflash11
		clrf 	disctl
		bsf	disctl,3
		clrf	aes_dis
		clrf	sdi_dis
		clrf	analog_dis
		movlw 	250
		movwf 	comout3
		clrf 	comout2
		clrf 	uart0
		clrf 	tx0
		clrf 	tx1
		clrf	temp4
		movlw 	10
		movwf 	polecount1
		clrf	polecount0
		clrf 	txflags
		clrf	dis0
		clrf	dis1
		clrf	dis2
		clrf	dis3
		clrf	lock
		clrf 	rem2
		movlw 	128
		movwf 	rem3
		movlw 	75
		movwf 	rem4
		movlw	50
		movwf	polecount2
		movlw	0x05
		movwf 	bcount3
		movwf	bcount2

;Ali-Add Start  
            clrf sdiab 
		clrf sourcesa
		clrf sourcesb
;Ali-Add End
;read eeprom here
eecheck
		movlw 	10
		movwf 	eeaddress
		call 	eer		;read first time detect 'aaaa'	
		movf 	setup1,w
		xorlw 	0xaa
		btfss 	status,z
		goto 	nomatch
		movf 	setup1,w
		xorlw 	0xaa
		btfss 	status,z
		goto 	nomatch
;aaaa matched, read status
		movlw 	0
		movwf 	eeaddress
		call 	eer		;read analog	
		movf 	setup1,w
		movwf 	ee_data

;Ali-Add Start
		movlw 	1
		movwf 	eeaddress
		call 	eer		;read analog	
		movf 	setup1,w
		movwf 	sdiab
;Ali-Add End
		bsf	input_flag,2
		bsf	input_flag,1

nomatch		bsf 	txflags,0	;tx send data

		clrf 	sources
		clrf 	sourcea
		clrf 	sourced
		clrf	mode
;Ali-Add Start
		clrf sourcesa
		clrf sourcesb
		bsf sourcesa,0
		bsf sourcesb,0
;Ali-Add End
		bsf	sources,0	;default analog mode source 1
		bsf	sourcea,0
		bsf	sourced,0
		bsf	mode,0

		bcf	portd,7		;blank display
		
		movlw	cs8415reg1def	
		movwf	cs8415reg1
		movlw	cs8415reg2def	
		movwf	cs8415reg2
		movlw	cs8415reg4def	
		movwf	cs8415reg4
		movlw	cs8415reg6def	
		movwf	cs8415reg6
		movlw	cs8415reg17def	
		movwf	cs8415reg17
		return
