CC = iccavr
CFLAGS =  -e -D__ICC_VERSION="7.15" -DATMEGA -DATMega128  -l -g -MLongJump -MEnhanced -MHasMul -Wf-use_elpm 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -g -e:0x20000 -ucrtatmega.o -bfunc_lit:0x8c.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:0.4096 -fihx_coff -bbootloader:0x1F800.0x20000 -S2
FILES = demux4.o si5324.o si5335.o sspi.o xspi.o xilinx.o cable.o exaudio.o serdes.o demuxer.o 

DEMUX4:	$(FILES)
	$(CC) -o DEMUX4 $(LFLAGS) @DEMUX4.lk   -lstudio -lcatm128
demux4.o: C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\DOCUME~1\IRINAZ~1\Desktop\V020100-AMS4\common.h C:\DOCUME~1\IRINAZ~1\Desktop\V020100-AMS4\si5324.h C:\DOCUME~1\IRINAZ~1\Desktop\V020100-AMS4\xspi.h C:\DOCUME~1\IRINAZ~1\Desktop\V020100-AMS4\sspi.h C:\DOCUME~1\IRINAZ~1\Desktop\V020100-AMS4\si5335.h C:\DOCUME~1\IRINAZ~1\Desktop\V020100-AMS4\xilinx.h C:\DOCUME~1\IRINAZ~1\Desktop\V020100-AMS4\cable.h C:\DOCUME~1\IRINAZ~1\Desktop\V020100-AMS4\exaudio.h C:\DOCUME~1\IRINAZ~1\Desktop\V020100-AMS4\serdes.h C:\DOCUME~1\IRINAZ~1\Desktop\V020100-AMS4\demuxer.h
demux4.o:	C:\DOCUME~1\IRINAZ~1\Desktop\V020100-AMS4\demux4.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\IRINAZ~1\Desktop\V020100-AMS4\demux4.c
si5324.o: C:\DOCUME~1\IRINAZ~1\Desktop\V020100-AMS4\si5324.h C:\DOCUME~1\IRINAZ~1\Desktop\V020100-AMS4\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\DOCUME~1\IRINAZ~1\Desktop\V020100-AMS4\xspi.h C:\DOCUME~1\IRINAZ~1\Desktop\V020100-AMS4\sspi.h
si5324.o:	C:\DOCUME~1\IRINAZ~1\Desktop\V020100-AMS4\si5324.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\IRINAZ~1\Desktop\V020100-AMS4\si5324.c
si5335.o: C:\DOCUME~1\IRINAZ~1\Desktop\V020100-AMS4\si5335.h C:\DOCUME~1\IRINAZ~1\Desktop\V020100-AMS4\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\DOCUME~1\IRINAZ~1\Desktop\V020100-AMS4\xspi.h
si5335.o:	C:\DOCUME~1\IRINAZ~1\Desktop\V020100-AMS4\si5335.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\IRINAZ~1\Desktop\V020100-AMS4\si5335.c
sspi.o: C:\DOCUME~1\IRINAZ~1\Desktop\V020100-AMS4\sspi.h C:\DOCUME~1\IRINAZ~1\Desktop\V020100-AMS4\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\DOCUME~1\IRINAZ~1\Desktop\V020100-AMS4\xspi.h
sspi.o:	C:\DOCUME~1\IRINAZ~1\Desktop\V020100-AMS4\sspi.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\IRINAZ~1\Desktop\V020100-AMS4\sspi.c
xspi.o: C:\DOCUME~1\IRINAZ~1\Desktop\V020100-AMS4\xspi.h C:\DOCUME~1\IRINAZ~1\Desktop\V020100-AMS4\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h
xspi.o:	C:\DOCUME~1\IRINAZ~1\Desktop\V020100-AMS4\xspi.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\IRINAZ~1\Desktop\V020100-AMS4\xspi.c
xilinx.o: C:\DOCUME~1\IRINAZ~1\Desktop\V020100-AMS4\xilinx.h C:\DOCUME~1\IRINAZ~1\Desktop\V020100-AMS4\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h
xilinx.o:	C:\DOCUME~1\IRINAZ~1\Desktop\V020100-AMS4\xilinx.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\IRINAZ~1\Desktop\V020100-AMS4\xilinx.c
cable.o: C:\DOCUME~1\IRINAZ~1\Desktop\V020100-AMS4\cable.h C:\DOCUME~1\IRINAZ~1\Desktop\V020100-AMS4\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\DOCUME~1\IRINAZ~1\Desktop\V020100-AMS4\xspi.h
cable.o:	C:\DOCUME~1\IRINAZ~1\Desktop\V020100-AMS4\cable.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\IRINAZ~1\Desktop\V020100-AMS4\cable.c
exaudio.o: C:\DOCUME~1\IRINAZ~1\Desktop\V020100-AMS4\exaudio.h C:\DOCUME~1\IRINAZ~1\Desktop\V020100-AMS4\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\DOCUME~1\IRINAZ~1\Desktop\V020100-AMS4\xspi.h
exaudio.o:	C:\DOCUME~1\IRINAZ~1\Desktop\V020100-AMS4\exaudio.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\IRINAZ~1\Desktop\V020100-AMS4\exaudio.c
serdes.o: C:\DOCUME~1\IRINAZ~1\Desktop\V020100-AMS4\serdes.h C:\DOCUME~1\IRINAZ~1\Desktop\V020100-AMS4\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\DOCUME~1\IRINAZ~1\Desktop\V020100-AMS4\xspi.h
serdes.o:	C:\DOCUME~1\IRINAZ~1\Desktop\V020100-AMS4\serdes.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\IRINAZ~1\Desktop\V020100-AMS4\serdes.c
demuxer.o: C:\DOCUME~1\IRINAZ~1\Desktop\V020100-AMS4\demuxer.h C:\DOCUME~1\IRINAZ~1\Desktop\V020100-AMS4\common.h C:\iccv7avr\include\iom128v.h C:\iccv7avr\include\macros.h C:\DOCUME~1\IRINAZ~1\Desktop\V020100-AMS4\xspi.h
demuxer.o:	C:\DOCUME~1\IRINAZ~1\Desktop\V020100-AMS4\demuxer.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\IRINAZ~1\Desktop\V020100-AMS4\demuxer.c
