CC = iccavr
CFLAGS =  -IC:\icc\include\ -IH:\Engineering\RD\RD60-AMS81AUsingAMS81-iss5PCB\ams82\vcurrent -e -D__ICC_VERSION="7.15" -DATMEGA -DATMega128  -l -g -Wa-IC:\icc\include -MLongJump -MEnhanced -MHasMul -Wf-use_elpm 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -LC:\icc\lib\ -g -e:0x20000 -ucrtatmega.o -bfunc_lit:0x8c.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:0.4096 -fihx_coff -bbootloader:0x1F800.0x20000 -S2
FILES = v200w.o common.o SIEMENS8-3.o control.o AMS82.o mode5.o uart.o settings.o 

V200:	$(FILES)
	$(CC) -o V200 $(LFLAGS) @V200.lk   -lstudio -lcatm128
v200w.o: C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h C:\iccv715avr\include\eeprom.h C:\Ali\Projects\AMS82\Front\V030001\AMS82.h C:\Ali\Projects\AMS82\Front\V030001\settings.h
v200w.o:	C:\Ali\Projects\AMS82\Front\V030001\v200w.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\AMS82\Front\V030001\v200w.c
common.o: C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h C:\iccv715avr\include\eeprom.h
common.o:	C:\Ali\Projects\AMS82\Front\V030001\common.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\AMS82\Front\V030001\common.c
SIEMENS8-3.o: C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h C:\iccv715avr\include\eeprom.h
SIEMENS8-3.o:	C:\Ali\Projects\AMS82\Front\V030001\SIEMENS8-3.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\AMS82\Front\V030001\SIEMENS8-3.c
control.o: C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h C:\iccv715avr\include\eeprom.h
control.o:	C:\Ali\Projects\AMS82\Front\V030001\control.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\AMS82\Front\V030001\control.c
AMS82.o: C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h C:\iccv715avr\include\eeprom.h C:\Ali\Projects\AMS82\Front\V030001\AMS82.h C:\Ali\Projects\AMS82\Front\V030001\settings.h
AMS82.o:	C:\Ali\Projects\AMS82\Front\V030001\AMS82.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\AMS82\Front\V030001\AMS82.c
mode5.o: C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h C:\iccv715avr\include\eeprom.h
mode5.o:	C:\Ali\Projects\AMS82\Front\V030001\mode5.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\AMS82\Front\V030001\mode5.c
uart.o: C:\iccv715avr\include\iom128v.h C:\Ali\Projects\AMS82\Front\V030001\AMS82.h C:\Ali\Projects\AMS82\Front\V030001\settings.h
uart.o:	C:\Ali\Projects\AMS82\Front\V030001\uart.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\AMS82\Front\V030001\uart.c
settings.o: C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h C:\iccv715avr\include\eeprom.h C:\Ali\Projects\AMS82\Front\V030001\AMS82.h C:\Ali\Projects\AMS82\Front\V030001\settings.h
settings.o:	C:\Ali\Projects\AMS82\Front\V030001\settings.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\AMS82\Front\V030001\settings.c
