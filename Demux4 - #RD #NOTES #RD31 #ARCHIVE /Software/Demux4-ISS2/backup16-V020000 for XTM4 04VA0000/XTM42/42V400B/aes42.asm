
;************** aes mode  **************************
aesmode		;process push buttons for analog mode
;sourced=  aes source (active,0,0,term,hp,a2,a1,a0)
;disctl=bit 7 means mode display

	btfss sourced,7	;is it in aes mode
	return

	btfss flag0,0	;has there been a closure
	goto check_lock

	bcf flag0,0	;clear closure flag
	btfsc scan0,0
	goto aes1up 
	btfsc scan0,1
	goto aes1dn
	btfsc scan0,2
	goto aes1mode
	btfsc scan0,3
	goto aes1source
	return

;if in lock mode do not change source; lock,0=1 unlocked
check_lock
	btfss sourced,0
	return

	btfss read,6
	return
	bcf read,6
	
	bsf lock,7

	btfsc read,1	;check if is locked
	goto no_lock
	goto sig_lock

sig_lock
	btfsc lock,0	;check if already locked
	goto switch_state

	movlw 0x05
	movwf bcount
	movwf bcount1

	bcf lock,7

	return

switch_state
	
	decfsz bcount1,f
	return

	movlw 0x05
	movwf bcount1

	movwf bcount

	bcf lock,0
	bcf lock,7

	return

no_lock
	decfsz bcount,f
	return

	movlw 0x05
	movwf bcount
	movwf bcount1
	movlw b'00010000'
	xorwf sourced,f
	bsf lock,0
	
	movlw 1
	movwf polecount1
	movlw 5
	movwf polecount0
	return

aes1up	
;if in mode display toggle hp filter in and out
;otherwise change level
;
	bsf temp2,0

	;movlw 10
	movlw 15
	movwf peakdisplay2	
	bcf aes_peak,0
	
	movlw 20
	movwf lockflash1
	bcf lockflash2,0
	
	movlw 60	;inc level if not in modes
	subwf dlvl1,w	
	btfsc status,z
	return		;don't inc if at 0dbfs
	incf dlvl1,f
	return


aes1dn	
;if in mode display toggle term in and out
;otherwise change level
;
	bsf temp2,0

	;movlw 10
	movlw 15
	movwf peakdisplay2	
	bcf aes_peak,0
	
	movlw 20
	movwf lockflash1
	bcf lockflash2,0

	movlw 10	
	subwf dlvl1,w	
	btfsc status,z

	return			;don't dec if at -50
	decf dlvl1,f
	return

aes1source
;change display 
	bsf temp2,0

	;bsf txflags,0

	clrf uart0
	bcf disctl,0		;assume lock
	bcf disctl,6		;assume no peak
	bcf disctl,7
	;movlw 10
	movlw 15
	movwf peakdisplay2	
	bcf aes_peak,0
	
	movlw 20
	movwf lockflash1
	bcf lockflash2,0

	bcf sourced,7	;goto aes
	bsf sourcea,7
	bcf sources1,7
	
	bsf sources1,5
	
;Ali-Add Start
   btfsc comout,0
   goto sdiaselected
   goto sdiaselectedend

sdiaselected
   bcf sdi_input_sel,0
   movf sources2a,w
   movwf sources2

   ;movf slvl1a,w
   ;movwf slvl1

;   movf sources1a,w
;   movwf sources1

    bcf sources1,0
    bcf sources1,1
    bcf sources1,2

    btfsc sources2,0
    movlw 0
    btfsc sources2,1
    movlw 1
    btfsc sources2,2
    movlw 2
    btfsc sources2,3
    movlw 3
    btfsc sources2,4
    movlw 4
    btfsc sources2,5
    movlw 5
    btfsc sources2,6
    movlw 6
    btfsc sources2,7
    movlw 7

    iorwf sources1

sdiaselectedend
;Ali-Add End

	btfsc comout,0		;check if sdi available
	bsf sources1,7		;yes, goto sdi
	btfsc comout,0		;check if sdi available
	;bcf sourceset1,7	;yes, goto sdi
	bcf sourcea,7
	btfsc comout,0
	bsf sources1,4
	bcf sourceset1,0	;goto peak in settings mode
	bcf sourceset1,1
	bsf sourceset1,2
	
	bcf lock,0
	movlw 0x03
	movwf bcount
	movlw 0x07
	movwf bcount1

	bcf flag0,7	;to increase response
	return

aes1mode
;cycle sources d0,d1
	bsf temp2,0

	bcf disctl,6
	bcf disctl,7

	;movlw 10
	movlw 15
	movwf peakdisplay2	
	bcf aes_peak,0

	movlw 20
	movwf lockflash1
	bcf lockflash2,0

	movf sourced,w
	movwf temp0
	movlw 1
	xorwf temp0,f
	btfsc temp0,0
	bsf sourced,0
	btfss temp0,0
	bcf sourced,0
	return

;************* update display registers ********************************************

aesdis		
	btfss sourced,7		;is it in aes mode
	return

;test for lock
;display alternates between 'no lock' and status
	btfsc temp2,0		;if button was pressed do not display peak
	goto display1

	btfsc disctl,7
	goto aes_dispeak
	btfsc disctl,6
	goto aes_dispeak
	goto display1

aes_dispeak
	decfsz peakdisplay1,f
	goto aes_dispeak1
	decfsz peakdisplay2,f
	goto aes_dispeak1
	;movlw 10
	movlw 15
	movwf peakdisplay2	
	movlw 1
	xorwf aes_peak,f

aes_dispeak1
	btfsc aes_peak,0
	goto peak_display_aes
	
display1
	bcf temp2,0		;clear button press
	bcf hold,7		;allow for peak data to be updated
	
	btfss disctl,0
	goto aesdis0

	decfsz lockflash0,f
	goto aesdis1
	decfsz lockflash1,f
	goto aesdis1
	movlw 20
	movwf lockflash1
	movlw 1
	xorwf lockflash2,f

aesdis1	btfsc lockflash2,0
	goto dis_nolock
	

aesdis0				;aes lock
	MOVLW CHARd		;digital mode
	movwf dis0	

	MOVLW CHAR0		;aes mode source 0 = jack 1=xlr
	btfsc sourced,0		;test source j or x?
	MOVLW CHAR1		;xlr
	movwf dis1	

	movlw charblank
	movwf dis2

	movlw charblank
	movwf dis3

	movlw charblank
	btfsc sourced,3		;is the filter in
	movlw charfl		;yes
	movwf dis7

;get level set characters

	bsf	PCLATH,0
	bcf	PCLATH,1	;PCLATH = DXX
	bsf	PCLATH,2
	bsf	PCLATH,3
	bcf	PCLATH,4
	movf dlvl1,w
	call table1
	movwf dis5
	movwf msblvl
	bcf dis5,7
	bcf dis5,6
	movf dlvl1,w
	call table2
	MOVWF dis6

;	movlw charplus
	MOVWF dis4
	movlw charminus
	btfss msblvl,7
	MOVWF dis4
	movlw charblank
	btfsc msblvl,6
	MOVWF dis4

	bCf	PCLATH,0
	bCf	PCLATH,1	;PCLATH = 0XX
	bCf	PCLATH,2
	bCf	PCLATH,3
	bcf	PCLATH,4
	return

dis_nolock
	movlw charblank
	movwf dis0
	movlw charn
	movwf dis1
	movlw charo
	movwf dis2
	movlw charblank
	movwf dis3
	movlw charl
	movwf dis4
	movlw charo
	movwf dis5
	movlw charc
	movwf dis6
	movlw chark
	movwf dis7
	return

peak_display_aes
	movlw charp		;blank if in mode set
	movwf dis0
	movlw chare
	movwf dis1
	movlw chara
	movwf dis2
	movlw chark
	movwf dis3
	movlw charblank
	movwf dis4
	movlw charblank		;term low
	movwf dis5
	btfsc disctl,7
	movlw charr
	btfsc disctl,6
	movlw charl
	btfsc disctl,5
	movlw charl
	movwf dis6
	movlw charblank
	btfsc disctl,5
	movlw charr
	movwf dis7
	
	bsf hold,7		;data is being processed
	return
