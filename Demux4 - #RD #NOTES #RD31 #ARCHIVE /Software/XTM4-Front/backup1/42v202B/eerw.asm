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
