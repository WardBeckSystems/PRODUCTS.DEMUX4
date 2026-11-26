CC = iccavr
CFLAGS =  -IC:\icc\include\ -e -DATMEGA  -l -v -g -Wa-IC:\icc\include -Mavr_enhanced 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -LC:\icc\lib\ -g -ucrtatmega.o -bfunc_lit:0x8c.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:1.4096 -fihx_coff -bbootloader:0x1F800.0x20000 -S2
FILES = v200w.o common.o SIEMENS8-3.o control.o mode5.o 

mode5:	$(FILES)
	$(CC) -o mode5 $(LFLAGS) @mode5.lk   -lstudio -lcatmega
v200w.o: C:/icc/include/iom128v.h C:/icc/include/macros.h C:/icc/include/eeprom.h
v200w.o:	H:\AMS8\AMS82\Software\Atmel\Ams8e-5\v200w\mode5\v200w.c
	$(CC) -c $(CFLAGS) H:\AMS8\AMS82\Software\Atmel\Ams8e-5\v200w\mode5\v200w.c
common.o: C:/icc/include/iom128v.h C:/icc/include/macros.h C:/icc/include/eeprom.h
common.o:	H:\AMS8\AMS82\Software\Atmel\Ams8e-5\v200w\mode5\common.c
	$(CC) -c $(CFLAGS) H:\AMS8\AMS82\Software\Atmel\Ams8e-5\v200w\mode5\common.c
SIEMENS8-3.o: C:/icc/include/iom128v.h C:/icc/include/macros.h C:/icc/include/eeprom.h
SIEMENS8-3.o:	H:\AMS8\AMS82\Software\Atmel\Ams8e-5\v200w\mode5\SIEMENS8-3.c
	$(CC) -c $(CFLAGS) H:\AMS8\AMS82\Software\Atmel\Ams8e-5\v200w\mode5\SIEMENS8-3.c
control.o: C:/icc/include/iom128v.h C:/icc/include/macros.h C:/icc/include/eeprom.h
control.o:	H:\AMS8\AMS82\Software\Atmel\Ams8e-5\v200w\mode5\control.c
	$(CC) -c $(CFLAGS) H:\AMS8\AMS82\Software\Atmel\Ams8e-5\v200w\mode5\control.c
mode5.o: C:/icc/include/iom128v.h C:/icc/include/macros.h C:/icc/include/eeprom.h
mode5.o:	H:\AMS8\AMS82\Software\Atmel\Ams8e-5\v200w\mode5\mode5.c
	$(CC) -c $(CFLAGS) H:\AMS8\AMS82\Software\Atmel\Ams8e-5\v200w\mode5\mode5.c
