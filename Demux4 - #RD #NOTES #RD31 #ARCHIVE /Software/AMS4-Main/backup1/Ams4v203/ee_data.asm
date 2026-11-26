;******************************************************************
;eeprom read
eer
		movf	eeaddress,w	;write address to read from
		bank2
		movwf	eeadr
		bank3
		bcf	eecon1,eepgd	;point to data memory
		bsf	eecon1,rd	;start read operation
		bank2
		movf	eedata,w	
		bank0
		movwf	setup1		;setup1 = eedata
		return

;******************************************************************
;eeprom write
eew
		bank3
wait		btfsc	eecon1,wr	;wait for write to finish
		goto	wait
		
		bank0
		movf	eeaddress,w	;address to write to
		bank2
		movwf 	eeadr
		bank0
		movf	setup1,w	;data to write
		bank2
		movwf	eedata
		bank3
		bcf	eecon1,eepgd	;point to data memory
		bsf	eecon1,wren	;enables writes
		movlw	0x55		;write 55h to eecon2
		movwf 	eecon2
		movlw	0xAA		;write AAh to eecon2
		movwf	eecon2
		bsf	eecon1,wr	;start write operation
		bcf	eecon1,wren	;disables writes
		bank0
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
remember5	clrwdt
		incfsz rem3,f		
		goto remember5

;save analog mode
		movlw 0
		movwf eeaddress
		movf ee_data,w
		movwf setup1
		call eew

;Ali-Add Start
		movlw 1
		movwf eeaddress
		movf sdiab,w
		movwf setup1
		call eew
;Ali-Add End

;save first time detect

		movlw 10
		movwf eeaddress
		movlw 0xaa
		movwf setup1
		call eew

		clrf rem2
		movlw 75
		movwf rem4
		return
;*****************************************************
;this subroutine translates the eeprom data 
translate
		btfss	input_flag,2
		return
		
		bcf	input_flag,2
		bsf	input_flag,1

		clrf	mode
		clrf	sources
		clrf	sourcea
		clrf	sourced
;Ali-Add Start
		clrf	sourcesa
		clrf	sourcesb
;Ali-Add End
		btfsc	ee_data,5
		goto	set_digital
		btfsc	ee_data,6
		goto	set_sdi
		goto	set_analog

set_digital
		bsf	mode,1		;digital mode
		btfsc	ee_data,0
		bsf	sourced,0	;set port 1
		btfsc	ee_data,1
		bsf	sourced,1	;set port 2
		btfsc	ee_data,2
		bsf	sourced,2	;set port 3
		btfsc	ee_data,3
		bsf	sourced,3	;set port 4
		bsf	sources,0	;set sdi port 1
		bsf	sourcea,0	;set analog port 1
;Ali-Add Start
		bsf	sourcesa,0	
		bsf	sourcesb,0	
;Ali-Add End
		return

set_sdi
		btfss	comout,0	;check if sdi board exists
		goto	set_analog

		bsf	sourced,0	;set digital port 1
		bsf 	sourcea,0	;set analog port 1
		bsf	mode,2		;sdi mode
		btfsc	ee_data,4	;check for second group
		goto 	second_group
		goto	first_group

second_group
		btfsc	ee_data,0
		bsf	sources,4	;set port 5
		btfsc	ee_data,1
		bsf	sources,5	;set port 6
		btfsc	ee_data,2
		bsf	sources,6	;set port 7
		btfsc	ee_data,3
		bsf	sources,7	;set port 8
;Ali-Add Start
		btfsc sdiab,0
		goto sdibselected
		
		btfsc	ee_data,0
		bsf	sourcesa,4	;set port 5
		btfsc	ee_data,1
		bsf	sourcesa,5	;set port 6
		btfsc	ee_data,2
		bsf	sourcesa,6	;set port 7
		btfsc	ee_data,3
		bsf	sourcesa,7	;set port 8
		bsf sourcesb,0
		goto sdibselectedend

sdibselected
		btfsc	ee_data,0
		bsf	sourcesb,4	;set port 5
		btfsc	ee_data,1
		bsf	sourcesb,5	;set port 6
		btfsc	ee_data,2
		bsf	sourcesb,6	;set port 7
		btfsc	ee_data,3
		bsf	sourcesb,7	;set port 8
		bsf sourcesa,0
sdibselectedend
;Ali-Add End
		return

first_group
		btfsc	ee_data,0
		bsf	sources,0	;set port 1
		btfsc	ee_data,1
		bsf	sources,1	;set port 2
		btfsc	ee_data,2
		bsf	sources,2	;set port 3
		btfsc	ee_data,3
		bsf	sources,3	;set port 4
;Ali-Add Start
		btfss sdiab,0
		goto sdiaselected

		btfsc	ee_data,0
		bsf	sourcesb,0	;set port 1
		btfsc	ee_data,1
		bsf	sourcesb,1	;set port 2
		btfsc	ee_data,2
		bsf	sourcesb,2	;set port 3
		btfsc	ee_data,3
		bsf	sourcesb,3	;set port 4
		bsf sourcesa,0
		goto sdiaselectedend

sdiaselected
		btfsc	ee_data,0
		bsf	sourcesa,0	;set port 1
		btfsc	ee_data,1
		bsf	sourcesa,1	;set port 2
		btfsc	ee_data,2
		bsf	sourcesa,2	;set port 3
		btfsc	ee_data,3
		bsf	sourcesa,3	;set port 4
		bsf sourcesb,0
sdiaselectedend
;Ali-Add End
		return

set_analog		
		bsf	mode,0		;analog mode
		btfsc	ee_data,0
		bsf	sourcea,0	;set port 1
		btfsc	ee_data,1
		bsf	sourcea,1	;set port 2
		btfsc	ee_data,2
		bsf	sourcea,2	;set port 3
		btfsc	ee_data,3
		bsf	sourcea,3	;set port 4
		bsf	sourced,0	;set digital port 1
		bsf	sources,0	;set sdi port 1
;Ali-Add Start
		bsf	sourcesa,0	;set sdi port 1
		bsf	sourcesb,0	;set sdi port 1
;Ali-Add End
		return
