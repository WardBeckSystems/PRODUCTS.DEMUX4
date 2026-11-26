CC = iccavr
CFLAGS =  -IC:\icc\include\ -e -D__ICC_VERSION="7.15" -DATMEGA -DATMega128  -l -g -Wa-IC:\icc\include -MLongJump -MEnhanced -MHasMul -Wf-use_elpm 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -LC:\icc\lib\ -g -e:0x20000 -ucrtatmega.o -bfunc_lit:0x8c.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:0.4096 -fihx_coff -bbootloader:0x1F800.0x20000 -S2
FILES = v200w.o common.o encoder1.o encoder2.o encoder3.o encoder4.o encoder5.o encoder6.o encoder7.o encoder8.o encoder9.o xspi.o 

V200W:	$(FILES)
	$(CC) -o V200W $(LFLAGS) @V200W.lk   -lstudio -lcatm128
v200w.o: C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h C:\iccv715avr\include\eeprom.h C:\Ali\Projects\MLC8\Software\atmel\v205\xspi.h C:\Ali\Projects\MLC8\Software\atmel\v205\common.h
v200w.o:	C:\Ali\Projects\MLC8\Software\atmel\v205\v200w.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\MLC8\Software\atmel\v205\v200w.c
common.o: C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h C:\iccv715avr\include\eeprom.h
common.o:	C:\Ali\Projects\MLC8\Software\atmel\v205\common.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\MLC8\Software\atmel\v205\common.c
encoder1.o: C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h C:\iccv715avr\include\eeprom.h
encoder1.o:	C:\Ali\Projects\MLC8\Software\atmel\v205\encoder1.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\MLC8\Software\atmel\v205\encoder1.c
encoder2.o: C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h C:\iccv715avr\include\eeprom.h
encoder2.o:	C:\Ali\Projects\MLC8\Software\atmel\v205\encoder2.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\MLC8\Software\atmel\v205\encoder2.c
encoder3.o: C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h C:\iccv715avr\include\eeprom.h
encoder3.o:	C:\Ali\Projects\MLC8\Software\atmel\v205\encoder3.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\MLC8\Software\atmel\v205\encoder3.c
encoder4.o: C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h C:\iccv715avr\include\eeprom.h
encoder4.o:	C:\Ali\Projects\MLC8\Software\atmel\v205\encoder4.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\MLC8\Software\atmel\v205\encoder4.c
encoder5.o: C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h C:\iccv715avr\include\eeprom.h
encoder5.o:	C:\Ali\Projects\MLC8\Software\atmel\v205\encoder5.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\MLC8\Software\atmel\v205\encoder5.c
encoder6.o: C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h C:\iccv715avr\include\eeprom.h
encoder6.o:	C:\Ali\Projects\MLC8\Software\atmel\v205\encoder6.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\MLC8\Software\atmel\v205\encoder6.c
encoder7.o: C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h C:\iccv715avr\include\eeprom.h
encoder7.o:	C:\Ali\Projects\MLC8\Software\atmel\v205\encoder7.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\MLC8\Software\atmel\v205\encoder7.c
encoder8.o: C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h C:\iccv715avr\include\eeprom.h
encoder8.o:	C:\Ali\Projects\MLC8\Software\atmel\v205\encoder8.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\MLC8\Software\atmel\v205\encoder8.c
encoder9.o: C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h C:\iccv715avr\include\eeprom.h
encoder9.o:	C:\Ali\Projects\MLC8\Software\atmel\v205\encoder9.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\MLC8\Software\atmel\v205\encoder9.c
xspi.o: C:\Ali\Projects\MLC8\Software\atmel\v205\xspi.h C:\Ali\Projects\MLC8\Software\atmel\v205\common.h C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h
xspi.o:	C:\Ali\Projects\MLC8\Software\atmel\v205\xspi.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\MLC8\Software\atmel\v205\xspi.c
