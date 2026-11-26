	ERRORLEVEL -302, -306

;******************************************************
;XTM42 VERSION 2.00
;OCTOBER 2, 2001
;
;This software is used with the XTM41 and DEMUX modules
;to create the XTM4 monitoring system.  This module is
;the user interface, as it allows to select the type of
;audio to monitor and relays feedback to user as the 
;state of the signal being monitored.  The software is
;the master controller using the uart.  
;
;To be used with the new XTM41 board.
;
;XTM42 VERSION 2.01B
;JANUARY 15, 2002
;
;This software does not have SETUP MENU at startup.
;The B version has no peak detection.
;
;XTM42 VERSION 2.02B
;MAY 16, 2002
;
;This software has a more robust communication protocol.
;******************************************************

	
	#INCLUDE "P16f874.INC"
	;#INCLUDE "P16F74.INC"
	#INCLUDE "INIT42.ASM"
	#INCLUDE "analog42.ASM"
	#INCLUDE "aes42.ASM"
	#INCLUDE "eerw.ASM"
	#INCLUDE "sdi42.asm"
	#INCLUDE "set42.asm"

;**************  MAIN  **************************************************

program	
	clrwdt

	clrf temp0
pdelay1	decfsz temp0,f
	goto pdelay1

program1
	clrwdt
	call send
	bank0
	
	call recieve
	btfss comout,1		;finished check for sdi
	goto program1
	goto program3

program2
	clrwdt
	call send1
	bank0
	
	call recieve1
	btfss com,1		;finished check for sdi
	goto program2

program3
	clrwdt
	call send11
	bank0
	
	call recieve11
	btfss com1,1		;finished check for peak
	goto program3
	;goto program1
	
window
	call opening_window

main	
	clrwdt
	btfss read,0
	call setup
	
	call scan		;READ AND DEBOUNCE PUSH BUTTONS.
	call auto		;auto inc/dec routine for up/dn buttons
	
	call analogmode		;process pb's for analog mode
	call analogdis		;update display registers for analog mode
	
	call aesmode		;process pb's for aes mode
	call aesdis		;update display registers for aes mode

	call sdimode
	call sdidis

	call settingsmode
	call settingsdis

	bsf	PCLATH,0
	bsf	PCLATH,1	;PCLATH = FXX
	bsf	PCLATH,2
	bsf	PCLATH,3
	bcf	PCLATH,4

	call remember
	call refresh

	bCf	PCLATH,0
	bCf	PCLATH,1	;PCLATH = 0XX
	bCf	PCLATH,2
	bCf	PCLATH,3
	bcf	PCLATH,4

	call communication_control

	clrwdt
	call pole		;if in digital mode pole for lock status
	call scanuart		;
	call loss_of_com
	call processuart	
	call settxdata		;set transmit data registers and flags
	call txuart		;transmit status to mother board must call after processing.
	bank0			;ensure bank0 after txuart

	clrwdt
	bsf	PCLATH,0
	bsf	PCLATH,1	;PCLATH = FXX
	bsf	PCLATH,2
	bsf	PCLATH,3
	bcf	PCLATH,4
	
	call phase
	call aes_control
	call sdi_control
	
	bCf	PCLATH,0
	bCf	PCLATH,1	;PCLATH = 0XX
	bCf	PCLATH,2
	bCf	PCLATH,3
	bcf	PCLATH,4

	call eewrite
	goto main

;************ send data to sdi **********************************************
;comout,5 - sent 00000000
;comout,4 - wait for response
;comout,3 - sent 11100000
;comout,2 - send data 11100000
;comout,1 - sdi check complete
;comout,0 - data recieved correctly from sdi

send
	btfsc comout,2		;test busy flag, is a transmision in progress
	return	

	bank1
	btfss txsta,1		;is tsr empty
	return
	bank0	
	
	btfsc comout,3		;has tx0 been set 	
	goto txuart_2
	bsf portc,5		;enable tx
	movlw b'11101000'
	movwf txreg		;send tx0
	bsf comout,3
	return

txuart_2
	btfsc comout,5
	goto txuart_1
	movlw b'01010101'
	movwf txreg
	bsf comout,5
	return
txuart_1
	bank1
	btfss txsta,1		;is tsr empty
	return
	bank0	

	bcf portc,5
	bsf comout,2		;transmision complete
	bsf comout,4		;wait for response
	bcf comout,3
	bcf comout,5
	
	decfsz count,f
	return	
	
	bsf comout,1
	movlw 10
	movwf count
	return

;************ recieve data from sdi *****************************************
recieve
	btfss 	comout,4
	return
	
	btfsc	rcsta,2		;framing error
	goto 	restart4
	btfsc	rcsta,1		;overrun error
	goto 	restart3
		
	
	btfsc 	PIR1,5		;is RX buffer full
	goto	scanu
	
	incfsz 	comout2,f	;increment timer
	return
	incfsz 	comout3,f	;increment timer
	return
	
	movlw	100
	movwf 	comout3
	clrf	comout2
	bcf 	comout,2
	
	bcf 	comout,4
	return

scanu	
	movf	rcreg,w		;yes, read received data
	andlw	b'11100000'
	movwf 	uart2
	movlw	b'11100000'
	subwf	uart2,w
	btfsc	status,z
	bsf	comout,0	;data correct from sdi
	btfsc	comout,0
	bsf 	comout,1	;sdi check complete
	movlw 	100
	movwf 	comout3
	clrf	comout2
	clrf	uart2
	return

restart3
	movf 	rcreg,w		;clear buffer
	movf 	rcreg,w
	bcf	rcsta,4		
	nop
	nop
	bsf	rcsta,4
	return

restart4	
	movf	rcreg,w
	return

;************ send data to sdi **********************************************
;comout,5 - sent 00000000
;comout,4 - wait for response
;comout,3 - sent 11100000
;comout,2 - send data 11100000
;comout,1 - sdi check complete
;comout,0 - data recieved correctly from sdi

send1
	btfsc com,2		;test busy flag, is a transmision in progress
	return	

	bank1
	btfss txsta,1		;is tsr empty
	return
	bank0	
	
	btfsc com,3		;has tx0 been set 	
	goto txuart_21
	bsf portc,5		;enable tx
	movlw b'11100000'
	movwf txreg		;send tx0
	bsf com,3
	return

txuart_21
	btfsc com,5
	goto txuart_11
	movlw b'01010101'
	movwf txreg
	bsf com,5
	return
txuart_11
	bank1
	btfss txsta,1		;is tsr empty
	return
	bank0	

	bcf portc,5
	bsf com,2		;transmision complete
	bsf com,4		;wait for response
	bcf com,3
	bcf com,5
	
	decfsz count,f
	return	
	
	bsf com,1
	movlw 10
	movwf count
	return

;************ recieve data from sdi *****************************************
recieve1
	btfss 	com,4
	return
	
	btfsc	rcsta,2		;framing error
	goto 	restart41
	btfsc	rcsta,1		;overrun error
	goto 	restart31
		
	
	btfsc 	PIR1,5		;is RX buffer full
	goto	scanu1
	
	incfsz 	comout2,f	;increment timer
	return
	incfsz 	comout3,f	;increment timer
	return
	
	movlw	200
	movwf 	comout3
	clrf	comout2
	bcf 	com,2
	
	bcf 	com,4
	return

scanu1	
	movf	rcreg,w		;yes, read received data
	bsf	com,0	;data correct from sdi
	btfsc	com,0
	bsf 	com,1	;sdi check complete
	movlw 	200
	movwf 	comout3
	clrf	comout2
	clrf	uart2
	return

restart31
	movf 	rcreg,w		;clear buffer
	movf 	rcreg,w
	bcf	rcsta,4		
	nop
	nop
	bsf	rcsta,4
	return

restart41	
	movf	rcreg,w
	return

;************ send data to sdi **********************************************
;comout,5 - sent 00000000
;comout,4 - wait for response
;comout,3 - sent 11100000
;comout,2 - send data 11100000
;comout,1 - sdi check complete
;comout,0 - data recieved correctly from sdi

send11
	btfsc com1,2		;test busy flag, is a transmision in progress
	return	

	bank1
	btfss txsta,1		;is tsr empty
	return
	bank0	
	
	btfsc com1,3		;has tx0 been set 	
	goto txuart_211
	bsf portc,5		;enable tx
	;movlw b'11100000'
	movf sourcea,w
	movwf txreg		;send tx0
	bsf txreg,7
	bsf com1,3
	return

txuart_211
	btfsc com1,5
	goto txuart_111
	;movlw b'01010101'
	movf plvl1,w
	movwf temp0
	bcf temp0,7
	bsf temp0,6
	bsf temp0,5
	movf temp0,w
	movwf txreg
	bsf com1,5
	return

txuart_111
	bank1
	btfss txsta,1		;is tsr empty
	return
	bank0	

	bcf portc,5
	bsf com1,2		;transmision complete
	bsf com1,4		;wait for response
	bcf com1,3
	bcf com1,5
	
	decfsz count,f
	return	
	
	bsf com1,1
	movlw 10
	movwf count
	return

;************ recieve data from sdi *****************************************
recieve11
	btfss 	com1,4
	return
	
	btfsc	rcsta,2		;framing error
	goto 	restart411
	btfsc	rcsta,1		;overrun error
	goto 	restart311
		
	
	btfsc 	PIR1,5		;is RX buffer full
	goto	scanu11
	
	incfsz 	comout2,f	;increment timer
	return
	incfsz 	comout3,f	;increment timer
	return
	
	movlw	200
	movwf 	comout3
	clrf	comout2
	bcf 	com1,2
	
	bcf 	com1,4
	return

scanu11	
	movf	rcreg,w		;yes, read received data
	andlw	b'00111100'
	sublw	b'00111100'
	btfsc	status,z
	bsf	com1,0	;data correct from sdi
	btfsc	com1,0
	bsf 	com1,1	;sdi check complete
	movlw 	200
	movwf 	comout3
	clrf	comout2
	clrf	uart2
	return

restart311
	movf 	rcreg,w		;clear buffer
	movf 	rcreg,w
	bcf	rcsta,4		
	nop
	nop
	bsf	rcsta,4
	return

restart411	
	movf	rcreg,w
	return

;***********************************************
opening_window
display_version
		clrwdt

;Ali-Rem		movlw	charblank
;Ali-Rem		movwf	dis0
;Ali-Rem		movlw	charblank
;Ali-Rem		movwf	dis1
;Ali-Rem		movlw	charv
;Ali-Rem		movwf	dis2
;Ali-Rem		movlw	char2
;Ali-Rem		movwf	dis3
;Ali-Rem		movlw	char0
;Ali-Rem		movwf	dis4
;Ali-Rem		movlw	char2
;Ali-Rem		movwf	dis5
;Ali-Rem		movlw	charblank
;Ali-Rem		movwf	dis6
;Ali-Rem		movlw	charblank
;Ali-Rem		movwf	dis7

;Ali-Add Start
		movlw	char0
		movwf	dis0
		movlw	char4
		movwf	dis1
		movlw	charv
		movwf	dis2
		movlw	chara
		movwf	dis3
		movlw	char0
		movwf	dis4
		movlw	char0
		movwf	dis5
		movlw	char0
		movwf	dis6
		movlw	char0
		movwf	dis7
;Ali-Add End
		bsf	PCLATH,0
		bsf	PCLATH,1	;PCLATH = FXX
		bsf	PCLATH,2
		bsf	PCLATH,3
		bcf	PCLATH,4
		
		call	refresh
		
		bcf	PCLATH,0
		bcf	PCLATH,1	;PCLATH = FXX
		bcf	PCLATH,2
		bcf	PCLATH,3
		bcf	PCLATH,4

		decfsz	window_counter,f
		goto	display_version
		decfsz	window_counter1,f
		goto	display_version
		
		clrf window_counter
		movlw 100
		movwf window_counter1
		
		return

;**************   setup  ****************************************************
setup
		bsf read,0		;do setup only once
		clrwdt

		btfsc sourceset1,7	;if stored data is setup mode, then default to analog upon startup
		bsf sourcea,7

		bsf sourceset1,2	;goto peak mode first
		bcf sourceset1,1
		bcf sourceset1,0

check_sdi
		btfss sources1,7
		goto store
		btfss comout,0		;if was previously stored sdi mode
		bsf sourcea,7		;but no sdi available go to analog
		btfss comout,0
		bcf sources1,7
		goto store

store
		return

;**************   SCAN and DEBOUNCE  **************************
;READ AND DEBOUNCE PUSH BUTTONSPUSH BUTTONS
;UP=PORTC,3
;DOWN=PORTC,2
;MODE=PORTC,1
;SOURCE=PORTC,0

autotime	equ 254		;0 to 255 where 0 is slowest
autoenter	equ 245

scan	clrf scan0
		btfss portb,7	;test dn button
		bsf scan0,0
		btfss portb,6	;test up button
		bsf scan0,1
		btfss portb,1	;test mode button
		bsf scan0,2
		btfss portb,0	;test source button
		bsf scan0,3
		btfss portb,0	;test source button
		bsf hold,6

debounce	btfsc flag0,1	;
		goto wait1	;waiting for pb release


closure		movf scan0,w	
		subwf pscan0,w
		btfss STATUS,Z	;is scan0=previous scan0
		goto resbnc	;no
				;must be equal
		movf scan0,w	
		btfsc status,z	;if zero, no closures so return
		return
	
		incf bounce,f	; Increment debounce counter.
		btfss bounce,6
		return
		bsf flag0,0	;indicate push button pressed
		bsf flag0,1	;wait for release flag
		
		bcf press_flag,2
		clrf rem2
		movlw 75
		movwf rem4

		bsf txflags,0
	
		movlw autoenter		;auto repeat enter time
		movwf auto1

resbnc		clrf bounce
		movf scan0,w
		movwf pscan0
		return
wait1 				;wait for push button release and count down for auto inc
		movf scan0,w
		btfss status,z
		clrf bounce
	 
		incf bounce,f	;Increment debounce counter.
		btfss bounce,7	;CHANGE TO BOUNCE,5 FOR QUICKER RESPONSE WAS BOUNCE,7
		return
		bcf flag0,2	;auto inc flag
		bcf flag0,1	;clear wait for release flag
		
		bcf hold,6

		bsf press_flag,2

		clrf bounce
		return

;*******************  auto inc/dec for up and down *****************
auto	btfss flag0,1	;should be in wait mode to enter
	return
	btfss flag0,2	;has time out for auto enter occurred
	goto autoinc
	incfsz auto2,f
	return
	incfsz auto1,f
	return
	bsf flag0,2		;set auto flag
	movlw autotime		;auto repeat count time
	movwf auto1
autoinc
	incfsz auto2,f
	return
	incfsz auto1,f
	return
	bcf scan0,3	;auto is only for up and down
	bcf scan0,2
	bsf flag0,0	;indicate closure
	bsf txflags,0
	movlw autotime	
	movwf auto1	;auto repeat count time
	return

;************** display setup ***********************
;set display control word

display_set
	BSF PORTA,5	;FL INPUT IS HIGH	
	bcf portb,4	;display chip enable
	bsf portc,4	;a4 = 1
	bcf portc,3	;a3 = 0
	movlw 0x00
	movwf portd	;control word data
	write
	bsf portb,4	;display chip enable	
	return


;**************** communication control *****************************
;this is used to avoid data collisions on the data bus
;without this subroutine data would be transmitted without
;the slave boards be ready to accept the data causing framing and
;overrun errors

communication_control
	btfss txflags,0
	return

	decfsz polecount2,f
	return

	movlw 150
	movwf polecount2

	bsf txflags,6		;set flag for transmission
	return
;**************** pole *****************************
;if in aes mode pole for lock
pole
	btfsc txflags,3		;test busy flag, is a transmision in progress
	return	

	btfsc txflags,4		;has response been rec'd?
	return			;no,wait

	decfsz polecount0,f
	return

	decfsz polecount1,f
	return

	movlw 5
	movwf polecount1

	btfsc disctl,0
	bsf read,1
	btfss disctl,0
	bcf read,1
	
	bsf txflags,0		;set flag for transmission
	return
;**************** scanuart ****************
;
scanuart	btfsc 	txflags,4
		goto 	check		;is a reception expected
		return

check		btfsc	rcsta,2		;framing error
		goto 	restart2
		btfsc	rcsta,1		;overrun error
		goto 	restart
		btfss 	PIR1,5		;is RX buffer full
		return

scanuart0	movf	rcreg,w		;yes, read received data
		movwf 	uart0
		bcf	txflags,4
		
		bsf 	read,6		;data recieved
		bsf	read,7

		movlw 	230
		movwf 	comout3
		clrf 	comout2
		return

restart		movf 	rcreg,w		;clear buffer
		movf 	rcreg,w
		bcf	rcsta,4		
		nop
		nop
		bsf	rcsta,4
		return

restart2	
		movf	rcreg,w
		return

;***************** loss of communications ********************
;if no reply in allotted time then re_transmit

loss_of_com
	btfss 	txflags,4	;has response been rec'd?
	return			;yes,transmit
	
	incfsz 	comout2,f
	return
	incfsz 	comout3,f
	return

	movlw	230
	movwf 	comout3
	clrf	comout2
	bsf	txflags,7
	return

;**************process lock status from scanu *****************
;use disctl,0 to indicate aes lock in digital mode
;use disctl,1 to indicate carrier lock in sdi mode

processuart
	btfss sources1,7
	goto check_aes_lock

	btfss read,7
	return
	bcf read,7

	movf uart0,w
	andlw b'00111100'
	xorlw b'00111100'
	btfsc status,z
	goto check_sdi_8420_lock
	
		;communication from the sdi board
check_sdi_lock			
	bcf disctl,1
	btfsc uart0,1		;is it in carrier lock
	bsf disctl,1

	bcf disctl,4
	btfsc uart0,0		;if it is in audio lock
	bsf disctl,4
	
	bcf disctl,2
	movlw b'00011000'
	andwf disctl,w
	btfss status,z
	bsf disctl,2

	btfss uart0,1		;is it in carrier lock
	bcf lockflash2,2

	btfss disctl,2
	bcf lockflash2,1 	;if it in audio lock
	
	btfsc disctl,1		;if lost carrier lock
	bcf lockflash2,1	;carrier overrides audio lock
	return

		;communication from the main board for sdi 
check_sdi_8420_lock
	bcf disctl,3
	btfsc uart0,0		;check if 8420 is audio lock
	bsf disctl,3
	return

		;communication form the main board for analog and aes
check_aes_lock
	btfss read,7
	return
	bcf read,7

	movf uart0,w
	andlw b'00111100'
	xorlw b'00111100'
	btfss status,z
	return

	bcf disctl,0
	btfsc uart0,0	;is it in lock
	bsf disctl,0
	
	btfsc disctl,0
	bsf read,1
	btfss disctl,0
	bcf read,1
	
	return
;****************  settxdata  ***********************************
;this routin interrogates status and initiates transmission
;transmision is activated by a push button closure or a pole time out
;txflags,0=1 indicates time to setup transmission
	
settxdata
	btfsc txflags,7		;system crash in scanuart or initial transmission
	goto re_transmit

	btfsc txflags,3		;is there a transmission in progress?
	return			;yes,wait
	
	btfsc txflags,4		;has response been rec'd?
	return			;no,wait

	btfss txflags,6
	return
	
;set up transmision
re_transmit
	movlw 5
	movwf polecount1
	
	movf plvl1,w
	movwf temp0
	bsf temp0,6
	bsf temp0,5		;this is used in protocol for peak value
	movf temp0,w
	btfsc sources1,7
	movf slvl1,w
	btfsc sourcea,7
	movf alvl1,w		;assume analog mode
	btfsc sourced,7		;is it in aes mode
	movf dlvl1,w		;yes
	movwf tx1		;level byte

	btfsc txflags,7
	bsf sources1,5		;if re-transmit talk to sdi board first
	
	movf sources1,w		;MUST BE CHANGED AFTER to sdi mode
	btfsc sourcea,7
	movf sourcea,w		;assume analog mode
	btfsc sourced,7		;is it in aes mode
	movf sourced,w		;yes
	btfsc sourceset1,7
	movf sourceset1,w
	movwf tx0		;level byte

	bsf tx0,7		;set address bit
	bcf tx1,7

	btfsc sources1,7	;do not send filter bit information to demux board
	goto mask_filter_bit	

mask_complete
	movlw b'00001110'
	movwf txflags		;set transmit flag
	return

mask_filter_bit
	btfss sources1,5
	goto mask_complete

	bcf tx0,3		;mask filter bit to demux board
;Ali-Add Start
    btfsc sdi_input_sel,0
    bsf tx0,4
    btfss sdi_input_sel,0
    bcf tx0,4     
;Ali-Add End
	goto mask_complete


;****************  transmit uart *****************************
;this routine transmits a 2 byte protocol stored in tx0 and tx1
;
;tx0=(framing bit=1,a1,a0,term,hp,s2,s1,s0)
;a1,a0=00=analog mode 01=digital aes mode 10=sdi mode 11=spare
;hp=0=high pass filter off 1=on
;term=0=hiz for analog mode 1=600r/0=xlr for aes 1=bnc
;s2,s1,s0=0,0,0=front jacks for analog and aes/1=rear panel
;
;tx1=(framing bit=0,l6,l5,l4,l3,l2,l1,l0)
;level-0-90 for analog/0-60 for aes
;
;txflags(x,x,x,wait,busy,tx1,tx0,set)
;busy=transmision not complete
;clear busy flag in when transmission complete
;set 'wait' for scanu when t


txuart
	btfss txflags,3		;test busy flag, is a transmision in progress
	return	

	bank1
	btfss txsta,1		;is tsr empty
	return
	bank0	
	
	btfss txflags,1		;has tx0 been set 	
	goto txuart1		;yes
	bsf portc,5		;enable tx
	movf tx0,w
	movwf txreg		;send tx0
	bcf txflags,1	
	return
txuart1
	btfss txflags,2		;has tx1 been set 
	goto txuart2		;yes
	
	bank1
	btfss txsta,1		;is tsr empty
	return
	bank0	
	
	movf tx1,w
	movwf txreg		;send tx1
	bcf txflags,2	
	return
txuart2
	bank1
	btfss txsta,1		;is tsr empty
	return
	bank0

	bcf txflags,3		;transmision complete
	bcf portc,5		;disable tx
	bsf txflags,4		;wait for response
	clrf rxtimeout
	return
	
;***************************************************************************
eewrite
;write to eeprom now
	btfss press_flag,2	;checking if user released select switch for x seconds
	return

	incfsz rem2,f
	return
	incfsz rem4,f
	return

	bcf press_flag,2	;data written to eeprom
	
	movlw 250
	movwf rem3
remember5	
	clrwdt
	incfsz rem3,f		
	goto remember5

;save analog mode
	movlw 0
	movwf eeaddress
	movf sourcea,w
	movwf setup1
	call eew

	movlw 1
	movwf eeaddress
	movf alvl1,w
	movwf setup1
	call eew

;save aes mode
	movlw 2
	movwf eeaddress
	movf sourced,w
	movwf setup1
	call eew

	movlw 3
	movwf eeaddress
	movf dlvl1,w
	movwf setup1
	call eew

;save sdi mode
	movlw 4
	movwf eeaddress
	movf sources2,w		;STORE CURRENT SDI SOURCE
	movwf setup1
	call eew

	movlw 5
	movwf eeaddress
	movf slvl1,w		;STORE CURRENT SDI LEVEL
	movwf setup1
	call eew
		
	movlw 6
	movwf eeaddress
	movf sources1,w		;STORE CURRENT SDI CONTROL DATA
	movwf setup1
	call eew

	movlw 7
	movwf eeaddress
	movf sourceset1,w	;STORE CURRENT settings DATA
	movwf setup1
	call eew

	movlw 8
	movwf eeaddress
	movf plvl1,w
	movwf setup1
	call eew

;Ali-Add Start
	movlw 9
	movwf eeaddress
	movf sdi_input_sel,w
	movwf setup1
	call eew

	movlw 10
	movwf eeaddress
	movf sources2a,w
	movwf setup1
	call eew

	movlw 11
	movwf eeaddress
	movf sources2b,w
	movwf setup1
	call eew

	movlw 12
	movwf eeaddress
	movf slvl1a,w
	movwf setup1
	call eew

	movlw 13
	movwf eeaddress
	movf slvl1b,w
	movwf setup1
	call eew
;Ali-Add End

;save first time detect

	movlw 35
	movwf eeaddress
	movlw 0xaa
	movwf setup1
	call eew

	clrf rem2
	movlw 75
	movwf rem4
	return

	org 0xa00
;*************** pole_control ***********************************
sdi_control
	btfss sources1,7 ;in sdi mode
	return

	btfss read,6	;data recieved in sdi mode
	return
	
	bcf read,6	;pole has been changed
	
	btfsc flag0,6
	goto transmit
		
	movlw b'00100000' ;change address
	xorwf sources1,f

	btfss sources1,4
	goto sdi_to_ana
	
transmit
	movlw 1
	movwf polecount1

	movlw 10
	movwf polecount0
	
	bsf flag0,7
	bcf flag0,6
	return

sdi_to_ana
	bsf sourcea,7
	bcf sources1,7

	movlw 1
	movwf polecount1
	movlw 50
	movwf polecount0
	bsf flag0,7
	return

;*************** pole_control ***********************************
aes_control
	btfss sourced,7 ;in sdi mode
	return

	btfss sourced,0
	goto jack_control

	btfss read,6	;data recieved in sdi mode
	return
	
	btfss lock,7
	return
	
	movlw 1
	movwf polecount1
	movlw 50
	movwf polecount0

	return

jack_control
	bcf read,6
	return

;**********  phase meter ********************
;adcon0,2 -a '1' starts conversion and a '0' indicates conversion complete

phase
	btfsc 	adcon0,2	;is conversion complete
	return			;no
	bank0
	movf	ADRESH,W
	bank0
	movwf phasemeter
	rrf  phasemeter,f
	rrf  phasemeter,f
	rrf  phasemeter,f
	rrf  phasemeter,f
	rrf  phasemeter,f
	movf  phasemeter,w
	movwf porte
	bsf adcon0,2	;start conversion
	return

;**************   refresh   **************************
;REFRESH DISPLAY.
;WRITE REGISTERS DIS0-DIS7 TO DISPLAY.
refresh
	bcf portb,4	;display chip enable
	bsf portc,4	;a4 = 1 set for char ram
	bSf portc,3	;a3 = 1

	address0	;MACRO ADDRESS SET
	movf dis0,w
	movwf portd
	write		;MACRO WRITE PULSE
	address1
	movf dis1,w
	movwf portd
	write	
	address2
	movf dis2,w
	movwf portd
	write
	address3
	movf dis3,w
	movwf portd
	write
	address4
	movf dis4,w
	movwf portd
	write
	address5
	movf dis5,w
	movwf portd
	write
	address6
	movf dis6,w
	movwf portd
	write
	address7
	movf dis7,w
	movwf portd
	write
	bsf portb,4	;display chip enable	
	return

;**************  remember  **************************************************
;hold,0	- finished mode change
;hold,1	- finished setup mode

remember
		btfsc sourceset1,7	;in setup mode
		goto stage_2		;check whether to leave setup mode

		btfsc portb,0		;test source button
		goto remember0
		incfsz remm0,f
		return
		incfsz remm1,f
		return

		movlw charblank
		movwf dis0
		movlw chars
		movwf dis1
		movlw chare
		movwf dis2
		movlw chart
		movwf dis3
		movlw charu
		movwf dis4
		movlw charp
		movwf dis5
		movlw charblank
		movwf dis6
		movlw charblank
		movwf dis7
		call refresh

remember3	clrwdt
		btfss portb,0		;test source button
		goto remember3

;operator has released source button
;enter mode change here
stage_1
		btfsc hold,0		;checking if previous stage has been stored
		goto stage_2
		
		bsf sourceset1,7
		bcf sourceset1,6
		bcf sourceset1,5

		bcf sourceset1,2
		bcf sourceset1,0
		bsf sourceset1,1	;goto filter mode first

		btfsc sourced,7
		bsf sourceset1,5	;if sdi is available monitor sdi while in settings mode
		btfsc sources1,7
		bsf sourceset1,6	;else monitor aes mode
		
		clrf temp2
		btfsc sourcea,7
		bsf temp2,1
		btfsc sourced,7
		bsf temp2,2
		btfsc sources1,7
		bsf temp2,3
		
		bcf sourcea,7
		bcf sourced,7
		bcf sources1,7
		
		bsf hold,0
		return
;finished mode remember
stage_2
		btfss hold,1
		return

		bcf sourceset1,7

		btfsc temp2,1
		bsf sourcea,7
		btfsc temp2,2
		bsf sourced,7
		btfsc temp2,3
		bsf sources1,7
		bsf sources1,5
		
		bcf hold,1		
		bcf hold,0		;allow for stage 1 next time in
		
remember0
		clrf remm0
		movlw 210
		movwf remm1
		return

;***************** table for level setting display **************
;table 1 +/- is msb for character 0=-,1=+


	ORG 0xd00
TABLE1	bsf	PCLATH,0
	bcf	PCLATH,1	;PCLATH = DXX
	bsf	PCLATH,2
	bsf	PCLATH,3
	bcf	PCLATH,4
	addwf	PCL,F
	retlw	0x36		;-60
	retlw	0x35
	retlw	0x35
	retlw	0x35
	retlw	0x35
	retlw	0x35
	retlw	0x35
	retlw	0x35
	retlw	0x35
	retlw	0x35
	retlw	0x35
	retlw	0x34
	retlw	0x34
	retlw	0x34
	retlw	0x34
	retlw	0x34
	retlw	0x34
	retlw	0x34
	retlw	0x34
	retlw	0x34
	retlw	0x34
	retlw	0x33
	retlw	0x33
	retlw	0x33
	retlw	0x33
	retlw	0x33
	retlw	0x33
	retlw	0x33
	retlw	0x33
	retlw	0x33
	retlw	0x33
	retlw	0x32
	retlw	0x32
	retlw	0x32
	retlw	0x32
	retlw	0x32
	retlw	0x32
	retlw	0x32
	retlw	0x32
	retlw	0x32
	retlw	0x32
	retlw	0x31
	retlw	0x31
	retlw	0x31
	retlw	0x31
	retlw	0x31		;-15
	retlw	0x31		;-14
	retlw	0x31
	retlw	0x31
	retlw	0x31
	retlw	0x31
	retlw	0x39
	retlw	0x38
	retlw	0x37
	retlw	0x36
	retlw	0x35
	retlw	0x34
	retlw	0x33
	retlw	0x32
	retlw	0x31		;-1
	retlw	0x70		;00 bit 6 indicates zero for no plus sign
	retlw	0xb1		;+1
	retlw	0xb2
	retlw	0xb3		;bit 7 indicates one for plus sign
	retlw	0xb4
	retlw	0xb5
	retlw	0xb6
	retlw	0xb7
	retlw	0xb8
	retlw	0xb9
	retlw	0xb1
	retlw	0xb1
	retlw	0xb1
	retlw	0xb1
	retlw	0xb1		;+14
	retlw	0xb1		;+15
	retlw	0xb1
	retlw	0xb1
	retlw	0xb1
	retlw	0xb1
	retlw	0xb2
	retlw	0xb2
	retlw	0xb2
	retlw	0xb2
	retlw	0xb2
	retlw	0xb2
	retlw	0xb2
	retlw	0xb2
	retlw	0xb2
	retlw	0xb2
	retlw	0xb3		;+30


TABLE2	bsf	PCLATH,0
	bcf	PCLATH,1	;PCLATH = FXX
	bsf	PCLATH,2
	bsf	PCLATH,3
	bcf	PCLATH,4
	addwf	PCL,F
	retlw	0x30		;-60
	retlw	0x39
	retlw	0x38
	retlw	0x37
	retlw	0x36
	retlw	0x35
	retlw	0x34
	retlw	0x33
	retlw	0x32
	retlw	0x31
	retlw	0x30
	retlw	0x39
	retlw	0x38
	retlw	0x37
	retlw	0x36
	retlw	0x35
	retlw	0x34
	retlw	0x33
	retlw	0x32
	retlw	0x31
	retlw	0x30
	retlw	0x39
	retlw	0x38
	retlw	0x37
	retlw	0x36
	retlw	0x35
	retlw	0x34
	retlw	0x33
	retlw	0x32
	retlw	0x31
	retlw	0x30
	retlw	0x39
	retlw	0x38
	retlw	0x37
	retlw	0x36
	retlw	0x35
	retlw	0x34
	retlw	0x33
	retlw	0x32
	retlw	0x31
	retlw	0x30
	retlw	0x39
	retlw	0x38
	retlw	0x37
	retlw	0x36
	retlw	0x35
	retlw	0x34
	retlw	0x33
	retlw	0x32
	retlw	0x31
	retlw	0x30
	retlw	0x20
	retlw	0x20
	retlw	0x20
	retlw	0x20
	retlw	0x20
	retlw	0x20
	retlw	0x20
	retlw	0x20
	retlw	0x20		;-1
	retlw	0x20		;00
	retlw	0x20		;+1
	retlw	0x20
	retlw	0x20
	retlw	0x20
	retlw	0x20
	retlw	0x20
	retlw	0x20
	retlw	0x20
	retlw	0x20
	retlw	0x30
	retlw	0x31
	retlw	0x32
	retlw	0x33
	retlw	0x34
	retlw	0x35
	retlw	0x36
	retlw	0x37
	retlw	0x38
	retlw	0x39
	retlw	0x30
	retlw	0x31
	retlw	0x32
	retlw	0x33
	retlw	0x34
	retlw	0x35
	retlw	0x36
	retlw	0x37
	retlw	0x38
	retlw	0x39
	retlw	0x30		;+30

	END

