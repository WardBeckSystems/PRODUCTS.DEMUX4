CC = iccavr
CFLAGS =  -IC:\icc\include\ -e -DATMEGA  -l -v -g -Wa-IC:\icc\include -Mavr_enhanced 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -LC:\icc\lib\ -g -ucrtatmega.o -bfunc_lit:0x8c.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:1.4096 -fihx_coff -bbootloader:0x1F800.0x20000 -S2
FILES = demux_200-ams4.o 

v200-ams4:	$(FILES)
	$(CC) -o v200-ams4 $(LFLAGS) @v200-ams4.lk   -lstudio -lcatmega
demux_200-ams4.o: C:/icc/include/iom128v.h C:/icc/include/macros.h
demux_200-ams4.o:	H:\DEMUX\Demux-3\software\atmel\v200-ams4\demux_200-ams4.c
	$(CC) -c $(CFLAGS) H:\DEMUX\Demux-3\software\atmel\v200-ams4\demux_200-ams4.c
