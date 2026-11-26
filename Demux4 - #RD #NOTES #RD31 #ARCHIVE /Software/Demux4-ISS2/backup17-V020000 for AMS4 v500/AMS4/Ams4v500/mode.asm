;***********************************************************************************
analog_mode
		btfss 	mode,0
		return

		btfsc	mute_flag,0
		goto	mute_analog
analog_lock
		movlw	charA
		movwf	dis2
		movlw	char1
		btfsc	sourcea,1
		movlw	char2
		btfsc	sourcea,2
		movlw	char3
		btfsc	sourcea,3
		movlw	char4
		movwf	dis1
		movlw	charblank
		movwf	dis3
		movwf	dis0
		
		movlw	b'10000000'
		andwf	ee_data,f

		bcf	ee_data,5
		bcf	ee_data,6	;5,6 = 00 for analog mode
		btfsc	sourcea,0
		bsf	ee_data,0	;store port 1
		btfsc	sourcea,1
		bsf	ee_data,1	;store port 2
		btfsc	sourcea,2
		bsf	ee_data,2	;store port 3
		btfsc	sourcea,3
		bsf	ee_data,3	;store port 4		
		return

mute_analog
		decfsz	lockflash10,f
		return
		decfsz	lockflash11,f
		return

		movlw	lock_num
		movwf	lockflash11
		clrf	lockflash10
		movlw	1
		xorwf	analog_dis,f

		btfss	analog_dis,0
		goto	analog_lock

		movlw	charM
		movwf	dis3
		movlw	charU
		movwf	dis2
		movlw	charT
		movwf	dis1
		movlw	charE
		movwf	dis0
		return

;*****************************************************************************
aes_mode
		btfss	mode,1
		return

		btfsc	mute_flag,0
		goto	mute_aes
		btfss	disctl,0	;test for aes lock
		goto 	aes_lock
aes_nolock
		btfsc	disctl,3
		call	digital_mute

		decfsz	lockflash1,f
		return
		decfsz	lockflash3,f
		return
		
		movlw	lock_num
		movwf	lockflash3
		clrf 	lockflash1
		movlw	1
		xorwf	aes_dis,f

		btfss	aes_dis,0
		goto	aes_lock

		movlw	charN
		movwf	dis2
		movlw	charL
		movwf	dis1
		movlw	charblank
		movwf	dis3
		movwf	dis0
		return
mute_aes
		decfsz	lockflash6,f
		return
		decfsz	lockflash7,f
		return

		movlw	lock_num
		movwf	lockflash7
		clrf	lockflash6

		movlw	1
		xorwf	aes_dis,f
		
		btfss	aes_dis,0
		goto	aes_lock

		movlw	charM
		movwf	dis3
		movlw	charU
		movwf	dis2
		movlw	charT
		movwf	dis1
		movlw	charE
		movwf	dis0
		return

aes_lock
		btfsc	mute_flag,0
		call	digital_mute

		btfsc	mute_flag,0
		goto	display_aes

		btfss	disctl,3
		call	digital_norm

display_aes
		movlw	charD
		movwf	dis2
		movlw	char1
		btfsc	sourced,1
		movlw	char2
		btfsc	sourced,2
		movlw	char3
		btfsc	sourced,3
		movlw	char4
		movwf	dis1
		movlw	charblank
		movwf	dis3
		movwf	dis0
		
		movlw	b'10000000'
		andwf	ee_data,f

		bcf	ee_data,6
		bsf	ee_data,5	;5,6 = 01 for digital mode
		btfsc	sourced,0
		bsf	ee_data,0	;store port 1
		btfsc	sourced,1
		bsf	ee_data,1	;store port 2
		btfsc	sourced,2
		bsf	ee_data,2	;store port 3
		btfsc	sourced,3
		bsf	ee_data,3	;store port 4		
		return

;************************************************************************
sdi_mode
		btfss	mode,2
		return

		btfsc	mute_flag,0
		goto	mute_sdi
		btfsc	disctl,1	;test for carrier lock
		goto	sdi_nolock
		btfsc	disctl,0	;test for aes lock
		goto	sdi_noaudio
		goto	sdi_lock
sdi_nolock
		btfsc	disctl,3
		call	digital_mute

		decfsz	lockflash0,f
		return
		decfsz	lockflash2,f
		return

		movlw	lock_num
		movwf	lockflash2
		clrf	lockflash0
		movlw	1
		xorwf	sdi_dis,f

		btfss	sdi_dis,0
		goto	sdi_lock

		movlw	charN
		movwf	dis2
		movlw	charL
		movwf	dis1
		movlw	charblank
		movwf	dis3
		movwf	dis0
		return

sdi_noaudio
		btfsc	disctl,3
		call	digital_mute

		decfsz	lockflash5,f
		return
		decfsz	lockflash4,f
		return

		movlw	lock_num
		movwf	lockflash4
		clrf	lockflash5
		movlw	1
		xorwf	sdi_dis,f

		btfss	sdi_dis,0
		goto	sdi_lock

		movlw	chars
		movwf	dis3
;Ali-Rem		movlw	chard
;Ali-Add Start
		btfsc sdiab,0
		movlw charB
		btfss sdiab,0
		movlw charA
;Ali-Add End
		movwf	dis2
		movlw	charblank
		movwf	dis1
		movwf	dis0
		return

mute_sdi
		decfsz	lockflash8,f
		return
		decfsz	lockflash9,f
		return

		movlw	lock_num
		movwf	lockflash9
		clrf	lockflash8
		movlw	1
		xorwf	sdi_dis,f

		btfss	sdi_dis,0
		goto	sdi_lock

		movlw	charm
		movwf	dis3
		movlw	charu
		movwf	dis2
		movlw	chart
		movwf	dis1
		movlw	chare
		movwf	dis0
		return

sdi_lock
		btfsc	mute_flag,0
		call	digital_mute

		btfsc	mute_flag,0
		goto	display_sdi

		btfss	disctl,3
		call	digital_norm
display_sdi
		movlw	charS
		movwf	dis3
;Ali-Rem		movlw	charD
;Ali-Add Start
		btfsc sdiab,0
		movlw charB
		btfss sdiab,0
		movlw charA
;Ali-Add End
		movwf 	dis2
		movlw	char1
		btfsc	sources,1
		movlw	char2
		btfsc	sources,2
		movlw	char3
		btfsc	sources,3
		movlw	char4
		btfsc	sources,4
		movlw	char5
		btfsc	sources,5
		movlw	char6
		btfsc	sources,6
		movlw	char7
		btfsc	sources,7
		movlw	char8
		movwf	dis1
		movlw	charblank
		movwf	dis0

		movlw	b'10000000'
		andwf	ee_data,f

		bcf	ee_data,5
		bsf	ee_data,6	;5,6 = 10 for sdi mode
		btfsc	sources,0
		bsf	ee_data,0	;store port 1
		btfsc	sources,1
		bsf	ee_data,1	;store port 2
		btfsc	sources,2
		bsf	ee_data,2	;store port 3
		btfsc	sources,3
		bsf	ee_data,3	;store port 4		
		
		btfsc	sources,4
		bsf	ee_data,0	;store port 5
		btfsc	sources,5
		bsf	ee_data,1	;store port 6
		btfsc	sources,6
		bsf	ee_data,2	;store port 7
		btfsc	sources,7
		bsf	ee_data,3	;store port 8		
		
		btfsc	sources,4
		bsf	ee_data,4	;store *2 for second group of 4
		btfsc	sources,5
		bsf	ee_data,4	;store *2 for second group of 4
		btfsc	sources,6
		bsf	ee_data,4	;store *2 for second group of 4
		btfsc	sources,7
		bsf	ee_data,4	;store *2 for second group of 4
		return
;*****************************************************
digital_mute
		bsf	PORTA,xptaes
		return

digital_norm
		bcf	PORTA,xptaes
		return

