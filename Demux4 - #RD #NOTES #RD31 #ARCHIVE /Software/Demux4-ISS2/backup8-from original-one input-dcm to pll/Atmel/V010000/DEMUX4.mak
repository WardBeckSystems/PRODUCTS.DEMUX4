CC = iccavr
CFLAGS =  -e -D__ICC_VERSION="7.15" -DATMEGA -DATMega128  -l -g -MLongJump -MEnhanced -MHasMul -Wf-use_elpm 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -g -e:0x20000 -ucrtatmega.o -bfunc_lit:0x8c.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:0.4096 -fihx_coff -bbootloader:0x1F800.0x20000 -S2
FILES = demux4.o si5324.o si5335.o sspi.o xspi.o xilinx.o cable.o exaudio.o serdes.o demuxer.o 

DEMUX4:	$(FILES)
	$(CC) -o DEMUX4 $(LFLAGS) @DEMUX4.lk   -lstudio -lcatm128
demux4.o: C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\common.h C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\si5324.h C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\xspi.h C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\sspi.h C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\si5335.h C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\xilinx.h C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\cable.h C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\exaudio.h C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\serdes.h C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\demuxer.h
demux4.o:	C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\demux4.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\demux4.c
si5324.o: C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\si5324.h C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\xspi.h C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\sspi.h
si5324.o:	C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\si5324.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\si5324.c
si5335.o: C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\si5335.h C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\xspi.h
si5335.o:	C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\si5335.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\si5335.c
sspi.o: C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\sspi.h C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\xspi.h
sspi.o:	C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\sspi.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\sspi.c
xspi.o: C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\xspi.h C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h
xspi.o:	C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\xspi.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\xspi.c
xilinx.o: C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\xilinx.h C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h
xilinx.o:	C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\xilinx.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\xilinx.c
cable.o: C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\cable.h C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\xspi.h
cable.o:	C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\cable.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\cable.c
exaudio.o: C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\exaudio.h C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\xspi.h
exaudio.o:	C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\exaudio.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\exaudio.c
serdes.o: C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\serdes.h C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\xspi.h
serdes.o:	C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\serdes.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\serdes.c
demuxer.o: C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\demuxer.h C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\xspi.h
demuxer.o:	C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\demuxer.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\demuxer.c
