
;************** settings mode  **************************
settingsmode		;process push buttons for analog mode
;sourcea=  analog source (active,0,0,term,hp,a2,a1,a0)
;disctl=bit 7 means mode display

	btfss sourceset1,7	;is it in analog mode
	return

	btfss flag0,0	;has there been a closure
	return

	bcf flag0,0	;clear closure flag
	btfsc scan0,0
	goto set1up 
	btfsc scan0,1
	goto set1dn
	btfsc scan0,2
	goto set1mode
	btfsc scan0,3
	goto set1source
	return

set1up	
;if in mode display toggle hp filter in and out
;otherwise change level
;
	btfsc sourceset1,0
	goto term_setup
	btfsc sourceset1,1
	goto filter_setup
	btfsc sourceset1,2
	goto peak_setup

term_setup
	bcf sourceset1,4	;Hi-impedance
	bcf sourcea,4
	return

filter_setup
	bsf sourceset1,3	;high-pass in
	bsf sourcea,3
	bsf sources1,3
	bsf sourced,3
	return

peak_setup
	;movlw 31	;inc level if not in modes
	movlw 29
	subwf plvl1,w	
	btfsc status,z
	return		;don't inc if at +30
	movlw 2
	addwf plvl1,f
	;incf plvl1,f
	return

set1dn	
;if in mode display toggle term in and out
;otherwise change level
;
	btfsc sourceset1,0
	goto term_setup2
	btfsc sourceset1,1
	goto filter_setup2
	btfsc sourceset1,2
	goto peak_setup2

term_setup2
	bsf sourceset1,4	;lo-impedance
	bsf sourcea,4
	return

filter_setup2
	bcf sourceset1,3	;high-pass out
	bcf sourcea,3
	bcf sources1,3
	bcf sourced,3
	return

peak_setup2
	movlw 1		;dec level if not in modes
	subwf plvl1,w	
	;movf plvl1,w
	btfsc status,z
	return			;don't inc if at 0
	;decf plvl1,f
	movlw 2
	subwf plvl1,f
	return

set1source 
;change display 
	bsf txflags,0

	clrf uart0
	bcf disctl,0		;assume lock
	bcf disctl,7		;assume no peak
	bcf disctl,6

	movlw 20
	movwf lockflash1
	bcf lockflash2,0
	
	;btfss read,7
	;goto initial_setup
	
	;bsf sourcea,7	;enter analog mode	
	;bcf sourced,7	;goto aes
	;bcf sourced,0
	;bcf sourced,1
	;bcf sourced,2
	;bcf sources1,7
	;bcf sources1,4
	;bcf sourceset1,7
	
	bsf hold,1		;leave setup mode
	return

;initial_setup
;	bsf read,7
;	bcf sourceset1,7
;	bsf sources1,5
;	
;	btfsc temp2,1
;	bsf sourcea,7
;	btfsc temp2,2
;	bsf sourced,7
;	btfsc temp2,3
;	bsf sources1,7
;	
;	movlw b'00001110'
;	andwf temp2,w
;	btfsc status,z
;	bsf sourcea,7
;	return

	;version 2.x B software does not have peak data

set1mode
	btfsc sourceset1,0	;check if term is set
	;goto peak
	goto filt
	btfsc sourceset1,1	;check if filter is set
	goto term
	btfsc sourceset1,2	;check if peak is set
	goto filt

peak
	movlw b'11111000'
	andwf sourceset1,f	;for settings mode
	bsf sourceset1,2	;for peak mode
	return

term
	movlw b'11111000'
	andwf sourceset1,f	;for settings mode
	bsf sourceset1,0	;for term mode
	return

filt
	movlw b'11111000'
	andwf sourceset1,f	;for settings mode
	bsf sourceset1,1	;for filter mode
	return

;************* update display registers ********************************************

settingsdis		
	btfss sourceset1,7	;is it in settings mode
	return

	btfsc sourceset1,2	;goto peak display
	goto peak_display
	btfsc sourceset1,1	;goto filter display
	goto filter_display
	btfsc sourceset1,0	;goto termination display
	goto term_display

peak_display
	MOVLW CHARp		
	movwf dis0	

	MOVLW CHARe		
	movwf dis1	

	movlw chara		
	movwf dis2

	movlw chark
	movwf dis3

	movlw charblank
	movwf dis4

;get level set characters

	bsf	PCLATH,0
	bcf	PCLATH,1	;PCLATH = DXX
	bsf	PCLATH,2
	bsf	PCLATH,3
	bcf	PCLATH,4
	movlw 45
	addwf plvl1,w
	call table1
	movwf dis6
	movwf msblvl
	bcf dis6,7
	bcf dis6,6
	movlw 45
	addwf plvl1,w
	call table2
	MOVWF dis7

	movlw charplus
	MOVWF dis5
	movlw charminus
	btfss msblvl,7
	MOVWF dis5
	movlw charblank
	btfsc msblvl,6
	MOVWF dis5

	bCf	PCLATH,0
	bCf	PCLATH,1	;PCLATH = 0XX
	bCf	PCLATH,2
	bCf	PCLATH,3
	bcf	PCLATH,4
	return

filter_display
;display modes if in display mode
	movlw charblank		;blank if in mode set
	movwf dis0
	movlw charh
	movwf dis1
	movlw charp
	movwf dis2
	movlw charblank
	movwf dis3
	movlw charblank
	movwf dis4
	movlw charo		;hp out
	btfsc SOURCESET1,3
	movlw chari		;hp in
	movwf dis5
	movlw charu
	btfsc sourceset1,3
	movlw charn
	movwf dis6
	movlw chart
	btfsc sourceset1,3
	movlw charblank
	movwf dis7
	return

term_display
	movlw charT		;blank if in mode set
	movwf dis0
	movlw charE
	movwf dis1
	movlw charR
	movwf dis2
	movlw charM
	movwf dis3
	movlw charblank
	movwf dis4
	movlw charL		;term low
	btfss sourceset1,4
	movlw charH		;term high
	movwf dis5
	movlw charZ
	movwf dis6
	movlw charblank
	movwf dis7
	return
