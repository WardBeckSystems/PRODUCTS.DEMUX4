CC = iccavr
CFLAGS =  -e -D__ICC_VERSION="7.15" -DATMEGA -DATMega128  -l -g -MLongJump -MEnhanced -MHasMul -Wf-use_elpm 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -g -e:0x20000 -ucrtatmega.o -bfunc_lit:0x8c.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:0.4096 -fihx_coff -bbootloader:0x1F800.0x20000 -S2
FILES = demux3_v400.o 

V400_NEW:	$(FILES)
	$(CC) -o V400_NEW $(LFLAGS) @V400_NEW.lk   -lstudio -lcatm128
demux3_v400.o: C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h H:\Engineering\RD\RD31-Demux4\Software\Atmel\demux3\v400_new\common.h H:\Engineering\RD\RD31-Demux4\Software\Atmel\demux3\v400_new\pin_def.h
demux3_v400.o:	H:\Engineering\RD\RD31-Demux4\Software\Atmel\demux3\v400_new\demux3_v400.c
	$(CC) -c $(CFLAGS) H:\Engineering\RD\RD31-Demux4\Software\Atmel\demux3\v400_new\demux3_v400.c
