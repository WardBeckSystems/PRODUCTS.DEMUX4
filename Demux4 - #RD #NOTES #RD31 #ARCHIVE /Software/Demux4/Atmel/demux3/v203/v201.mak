CC = iccavr
CFLAGS =  -IC:\icc\include\ -e -D__ICC_VERSION="7.15" -DATMEGA -DATMega128  -l -g -Wa-IC:\icc\include -MLongJump -MEnhanced -MHasMul -Wf-use_elpm 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -LC:\icc\lib\ -g -e:0x20000 -ucrtatmega.o -bfunc_lit:0x8c.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:0.4096 -fihx_coff -bbootloader:0x1F800.0x20000 -S2
FILES = demux_201.o 

V201:	$(FILES)
	$(CC) -o V201 $(LFLAGS) @V201.lk   -lstudio -lcatm128
demux_201.o: C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h
demux_201.o:	H:\DEMUX\Demux-3\software\atmel\v203\demux_201.c
	$(CC) -c $(CFLAGS) H:\DEMUX\Demux-3\software\atmel\v203\demux_201.c
