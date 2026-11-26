;************** sdi mode  **************************
sdimode		;process push buttons for sdi mode
;sources2=  sdi source (s7,s6,s5,s4,s3,s2,s1,s0)
;disctl=bit 7 means mode display

	btfss sources1,7
	return
	
	btfsc sources1,5 ;make it is not communicating with sdi board
	return

	btfss flag0,0	;has there been a closure
	return

	bcf flag0,0	;clear closure flag
	btfsc scan0,0
	goto sdi_up 
	btfsc scan0,1
	goto sdi_dn
	btfsc scan0,2
	goto sdi_mode
	btfsc scan0,3
	goto sdi_source
	return

sdi_up	
;if in mode display toggle hp filter in and out
;otherwise change level
	bsf temp2,0

	;movlw 10
	movlw 15
	movwf peakdisplay2	
	bcf sdi_peak,0

	movlw 20
	movwf lockflash3
	bcf lockflash2,1

	movlw 20
	movwf lockflash1
	bcf lockflash2,0
	bcf lockflash2,2

	bcf flag0,7

	movlw 60	;inc level if not in modes
	subwf slvl1,w	
	btfsc status,z
	return		;don't inc if at 0dbfs
	incf slvl1,f
	return


sdi_dn	
;if in mode display toggle term in and out
;otherwise change level
;
	bsf temp2,0

	;movlw 10
	movlw 15
	movwf peakdisplay2	
	bcf sdi_peak,0

	movlw 20
	movwf lockflash3
	bcf lockflash2,1

	movlw 20
	movwf lockflash1
	bcf lockflash2,0
	bcf lockflash2,2

	bcf flag0,7

	movlw 10	
	subwf slvl1,w	
	btfsc status,z
	return			;don't dec if at -50
	decf slvl1,f
	return

sdi_mode 
;change display 
	bsf temp2,0

	;movlw 10
	movlw 15
	movwf peakdisplay2	
	bcf sdi_peak,0

	bsf sources1,5

	bcf flag0,7

	movlw 20
	movwf lockflash3
	bcf lockflash2,1
	
	movlw 20
	movwf lockflash1
	bcf lockflash2,0
	bcf lockflash2,2

	btfsc sources2,7	;cycle to sd1 after sd7
	goto sDI0
	bcf status,0
	rlf sources2,f
	incf sources1,f
	return

sDI0	
	clrf sources2
	bsf sources2,0
	bcf sources1,0
	bcf sources1,1
	bcf sources1,2
	return
	
sdi_source
;cycle sources a0,a1,d0,d1
	bsf temp2,0

	movlw 20
	movwf lockflash3
	bcf lockflash2,1

	movlw 20
	movwf lockflash1
	bcf lockflash2,0
	bcf lockflash2,2

;assuming lock
	clrf uart0
	bcf disctl,0		;assume lock
	bcf disctl,6		;assume no peak
	bcf disctl,7
	
	;movlw 10
	movlw 15
	movwf peakdisplay2	
	bcf sdi_peak,0
	bcf analog_peak,0

	movlw 60
	movwf lockflash3
	movlw 60
	movwf lockflash1

	bsf txflags,0

	bcf flag0,7
	bsf flag0,6	;transmit twice

;Ali-Add Start
    btfss sdi_input_sel,0
    goto selsecsdi 

    movf sources2,w
    movwf sources2b

    ;movf slvl1,w
    ;movwf slvl1b
;    movf sources1,w
;    movwf sources1b
;Ali-Add End
	
    bcf sources1,4	;turn off sdi source
	bsf sources1,5	;communicate with sdi board first

	bcf sourced,7	;enter dmode
	;bcf sourcea,0	;source a0
	;bcf sourcea,1	;
	;bcf sourcea,2	;
	;bsf sourceset1,7
	return

;Ali-Add Start
selsecsdi
    bsf sdi_input_sel,0

    movf sources2,w
    movwf sources2a

    ;movf slvl1,w
    ;movwf slvl1a
;    movf sources1,w
;    movwf sources1a

    movf sources2b,w
    movwf sources2

;    movf slvl1b,w
;    movwf slvl1
;    movf sources1b,w
;    movwf sources1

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

    return
;Ali-Add End
	
;************* update display registers ********************************************

sdidis		
	btfss sources1,4
	return
	
	btfss sources1,7
	return

;test for lock
;display alternates between 'no lock' and status
	btfsc temp2,0
	goto display2

	btfsc disctl,7
	goto sdi_dispeak
	btfsc disctl,6
	goto sdi_dispeak
	goto display2

sdi_dispeak
	decfsz peakdisplay1,f
	goto sdi_dispeak1
	decfsz peakdisplay2,f
	goto sdi_dispeak1
	;movlw 10
	movlw 15
	movwf peakdisplay2	
	movlw 1
	xorwf sdi_peak,f

sdi_dispeak1
	btfsc sdi_peak,0
	goto peak_display_sdi

display2
	bcf temp2,0
	bcf hold,7		;allow for peak data to be updated
	
	btfsc disctl,1
	goto sdidis3
	btfsc disctl,2
	goto sdidis2
	goto sdidis0

sdidis3
	decfsz lockflash4,f
	goto sdidis1
	decfsz lockflash3,f
	goto sdidis1
	movlw 20
	movwf lockflash3
	movlw 4
	xorwf lockflash2,f
	
	bcf lockflash2,1
	return

sdidis2
	decfsz lockflash0,f
	goto sdidis1
	decfsz lockflash1,f
	goto sdidis1
	movlw 20
	movwf lockflash1
	movlw 2
	xorwf lockflash2,f
	
	bcf lockflash2,2

sdidis1	
	btfsc lockflash2,2
	goto no_sdi
	btfsc lockflash2,1
	goto no_audio
	
sdidis0				;sdi lock
	MOVLW CHARs		;digital mode
	movwf dis0	

;Ali-Rem	movlw chard
;Ali-Add Start
	btfss sdi_input_sel,0
	movlw chara 
    btfsc sdi_input_sel,0
    movlw charb
;Ali-Add End	
	movwf dis1

	btfsc sources2,0
	MOVLW CHAR1		;aes mode source 0 = jack 1=xlr
	btfsc sources2,1	;test source j or x?
	MOVLW CHAR2		;xlr
	btfsc sources2,2
	movlw char3
	btfsc sources2,3
	movlw char4
	btfsc sources2,4
	movlw char5
	btfsc sources2,5
	movlw char6
	btfsc sources2,6
	movlw char7
	btfsc sources2,7
	movlw char8
	movwf dis2	
	
	movlw charblank
	movwf dis3

	movlw charblank
	btfsc sources1,3	;is the filter in
	movlw charfl		;yes
	movwf dis7

;get level set characters

	bsf	PCLATH,0
	bcf	PCLATH,1	;PCLATH = DXX
	bsf	PCLATH,2
	bsf	PCLATH,3
	bcf	PCLATH,4
	movf slvl1,w
	call table1
	movwf dis5
	movwf msblvl
	bcf dis5,7
	bcf dis5,6
	movf slvl1,w
	call table2
	MOVWF dis6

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

sdis_nolock
	btfsc disctl,1
	goto no_sdi
	btfsc disctl,2
	goto no_audio
	return		;should never get here

no_sdi
	movlw charn
	movwf dis0
	movlw charo
	movwf dis1
	movlw charblank
	movwf dis2
	movlw chars
	movwf dis3
	movlw chard
	movwf dis4
	movlw chari
	movwf dis5
	movlw charblank
	movwf dis6
	movlw charblank
	movwf dis7
	return

no_audio
	movlw charn
	movwf dis0
	movlw charo
	movwf dis1
	movlw charblank
	movwf dis2
	movlw chara
	movwf dis3
	movlw charu
	movwf dis4
	movlw chard
	movwf dis5
	movlw chari
	movwf dis6
	movlw charo
	movwf dis7
	return

peak_display_sdi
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


