CC = iccavr
CFLAGS =  -e -D__ICC_VERSION="7.15" -DATMEGA -DATMega128  -l -g -MLongJump -MEnhanced -MHasMul -Wf-use_elpm 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -g -e:0x20000 -ucrtatmega.o -bfunc_lit:0x8c.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:0.4096 -fihx_coff -bbootloader:0x1F800.0x20000 -S2
FILES = demux4.o si5324.o si5335.o sspi.o xspi.o xilinx.o cable.o exaudio.o serdes.o demuxer.o 

DEMUX4:	$(FILES)
	$(CC) -o DEMUX4 $(LFLAGS) @DEMUX4.lk   -lstudio -lcatm128
demux4.o: C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h C:\DOCUME~1\Ali\Desktop\V020000-AMS8\common.h C:\DOCUME~1\Ali\Desktop\V020000-AMS8\si5324.h C:\DOCUME~1\Ali\Desktop\V020000-AMS8\xspi.h C:\DOCUME~1\Ali\Desktop\V020000-AMS8\sspi.h C:\DOCUME~1\Ali\Desktop\V020000-AMS8\si5335.h C:\DOCUME~1\Ali\Desktop\V020000-AMS8\xilinx.h C:\DOCUME~1\Ali\Desktop\V020000-AMS8\cable.h C:\DOCUME~1\Ali\Desktop\V020000-AMS8\exaudio.h C:\DOCUME~1\Ali\Desktop\V020000-AMS8\serdes.h C:\DOCUME~1\Ali\Desktop\V020000-AMS8\demuxer.h
demux4.o:	C:\DOCUME~1\Ali\Desktop\V020000-AMS8\demux4.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\Ali\Desktop\V020000-AMS8\demux4.c
si5324.o: C:\DOCUME~1\Ali\Desktop\V020000-AMS8\si5324.h C:\DOCUME~1\Ali\Desktop\V020000-AMS8\common.h C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h C:\DOCUME~1\Ali\Desktop\V020000-AMS8\xspi.h C:\DOCUME~1\Ali\Desktop\V020000-AMS8\sspi.h
si5324.o:	C:\DOCUME~1\Ali\Desktop\V020000-AMS8\si5324.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\Ali\Desktop\V020000-AMS8\si5324.c
si5335.o: C:\DOCUME~1\Ali\Desktop\V020000-AMS8\si5335.h C:\DOCUME~1\Ali\Desktop\V020000-AMS8\common.h C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h C:\DOCUME~1\Ali\Desktop\V020000-AMS8\xspi.h
si5335.o:	C:\DOCUME~1\Ali\Desktop\V020000-AMS8\si5335.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\Ali\Desktop\V020000-AMS8\si5335.c
sspi.o: C:\DOCUME~1\Ali\Desktop\V020000-AMS8\sspi.h C:\DOCUME~1\Ali\Desktop\V020000-AMS8\common.h C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h C:\DOCUME~1\Ali\Desktop\V020000-AMS8\xspi.h
sspi.o:	C:\DOCUME~1\Ali\Desktop\V020000-AMS8\sspi.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\Ali\Desktop\V020000-AMS8\sspi.c
xspi.o: C:\DOCUME~1\Ali\Desktop\V020000-AMS8\xspi.h C:\DOCUME~1\Ali\Desktop\V020000-AMS8\common.h C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h
xspi.o:	C:\DOCUME~1\Ali\Desktop\V020000-AMS8\xspi.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\Ali\Desktop\V020000-AMS8\xspi.c
xilinx.o: C:\DOCUME~1\Ali\Desktop\V020000-AMS8\xilinx.h C:\DOCUME~1\Ali\Desktop\V020000-AMS8\common.h C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h
xilinx.o:	C:\DOCUME~1\Ali\Desktop\V020000-AMS8\xilinx.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\Ali\Desktop\V020000-AMS8\xilinx.c
cable.o: C:\DOCUME~1\Ali\Desktop\V020000-AMS8\cable.h C:\DOCUME~1\Ali\Desktop\V020000-AMS8\common.h C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h C:\DOCUME~1\Ali\Desktop\V020000-AMS8\xspi.h
cable.o:	C:\DOCUME~1\Ali\Desktop\V020000-AMS8\cable.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\Ali\Desktop\V020000-AMS8\cable.c
exaudio.o: C:\DOCUME~1\Ali\Desktop\V020000-AMS8\exaudio.h C:\DOCUME~1\Ali\Desktop\V020000-AMS8\common.h C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h C:\DOCUME~1\Ali\Desktop\V020000-AMS8\xspi.h
exaudio.o:	C:\DOCUME~1\Ali\Desktop\V020000-AMS8\exaudio.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\Ali\Desktop\V020000-AMS8\exaudio.c
serdes.o: C:\DOCUME~1\Ali\Desktop\V020000-AMS8\serdes.h C:\DOCUME~1\Ali\Desktop\V020000-AMS8\common.h C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h C:\DOCUME~1\Ali\Desktop\V020000-AMS8\xspi.h
serdes.o:	C:\DOCUME~1\Ali\Desktop\V020000-AMS8\serdes.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\Ali\Desktop\V020000-AMS8\serdes.c
demuxer.o: C:\DOCUME~1\Ali\Desktop\V020000-AMS8\demuxer.h C:\DOCUME~1\Ali\Desktop\V020000-AMS8\common.h C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h C:\DOCUME~1\Ali\Desktop\V020000-AMS8\xspi.h
demuxer.o:	C:\DOCUME~1\Ali\Desktop\V020000-AMS8\demuxer.c
	$(CC) -c $(CFLAGS) C:\DOCUME~1\Ali\Desktop\V020000-AMS8\demuxer.c
