
;************** analog mode  **************************
analogmode		;process push buttons for analog mode
;sourcea=  analog source (active,0,0,term,hp,a2,a1,a0)
;disctl=bit 7 means mode display

	btfss sourcea,7	;is it in analog mode
	return

	btfss flag0,0	;has there been a closure
	return
	
	bcf read,6	;data has been read

	bcf flag0,0	;clear closure flag
	btfsc scan0,0
	goto anl1up 
	btfsc scan0,1
	goto anl1dn
	btfsc scan0,2
	goto anl1mode
	btfsc scan0,3
	goto anl1source
	return

anl1up	
;if in mode display toggle hp filter in and out
;otherwise change level
;
	bsf temp2,0

	bcf disctl,6
	bcf disctl,7
	
	;movlw 10
	movlw 15
	movwf peakdisplay2	
	bcf analog_peak,0
		
	movlw 90	;inc level if not in modes
	subwf alvl1,w	
	btfsc status,z
	return		;don't inc if at +30
	incf alvl1,f
	return


anl1dn	
;if in mode display toggle term in and out
;otherwise change level
;
	bsf temp2,0

	bcf disctl,6
	bcf disctl,7
	;movlw 10
	movlw 15
	movwf peakdisplay2	
	bcf analog_peak,0
	
	movf alvl1,w		;dec level if not in modes
	btfsc status,z
	return			;don't inc if at 0
	decf alvl1,f
	return

anl1source 
;change display 
	bsf temp2,0

	clrf uart0
	bcf disctl,0		;assume lock
	bcf disctl,7		;assume no peak
	bcf disctl,6
	
	;movlw 10
	movlw 15
	movwf peakdisplay2	
	bcf analog_peak,0
	bcf aes_peak,0
	bcf sdi_peak,0

	movlw 20
	movwf lockflash1
	bcf lockflash2,0
	
	;bcf sourcea,0
	bcf sourcea,7	;exit analog mode	
	bsf sourced,7	;goto aes
	;bcf sourced,0
	;bcf sourced,1
	;bcf sourced,2
	bcf sources1,7
	bcf sources1,4
	return

anl1mode
;cycle soureces a0,a1,d0,d1
	bsf temp2,0

	bcf disctl,6
	bcf disctl,7
	;movlw 10
	movlw 15
	movwf peakdisplay2	
	bcf analog_peak,0
	
	movf sourcea,w
	movwf temp0
	movlw 1
	xorwf temp0,f
	btfsc temp0,0
	bsf sourcea,0
	btfss temp0,0
	bcf sourcea,0
	return


;************* update display registers ********************************************

analogdis		
	btfsc hold,6		;wait source button released
	return

	btfss sourcea,7		;is it in analog mode
	return

	btfsc temp2,0		;if button was pressed do not display peak
	goto display
	
	btfsc disctl,7
	goto analog_dispeak
	btfsc disctl,6
	goto analog_dispeak
	goto display

analog_dispeak
	decfsz peakdisplay1,f
	goto analog_dispeak1
	decfsz peakdisplay2,f
	goto analog_dispeak1
	;movlw 10
	movlw 15
	movwf peakdisplay2	
	movlw 1
	xorwf analog_peak,f

analog_dispeak1
	btfsc analog_peak,0
	goto peak_display_analog
	
display
	bcf temp2,0
	
	MOVLW CHARA		;analog mode
	movwf dis0	

	MOVLW CHAR0		;analog mode source 0 = jack 1=xlr
	btfsc sourcea,0		;test source j or x?
	MOVLW CHAR1		;xlr
	movwf dis1	

	movlw charblank
	btfsc sourcea,4		;is the term on
	movlw charzl		;yes
	movwf dis2

	movlw charblank
	movwf dis3

	movlw charblank
	btfsc sourcea,3		;is the filter in
	movlw charfl		;yes
	movwf dis7

;get level set characters

	bsf	PCLATH,0
	bcf	PCLATH,1	;PCLATH = DXX
	bsf	PCLATH,2
	bsf	PCLATH,3
	bcf	PCLATH,4
	movf alvl1,w
	call table1
	movwf dis5
	movwf msblvl
	bcf dis5,7
	bcf dis5,6
	movf alvl1,w
	call table2
	MOVWF dis6

	movlw charplus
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
	
	bcf hold,7		;allow for peak data to be updated
	return

peak_display_analog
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

