CC = iccavr
CFLAGS =  -e -D__ICC_VERSION="7.15" -DATMEGA -DATMega128  -l -g -MLongJump -MEnhanced -MHasMul -Wf-use_elpm 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -g -e:0x20000 -ucrtatmega.o -bfunc_lit:0x8c.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:0.4096 -fihx_coff -bbootloader:0x1F800.0x20000 -S2
FILES = demux4.o si5324.o si5335.o sspi.o xspi.o xilinx.o cable.o exaudio.o serdes.o demuxer.o 

DEMUX4:	$(FILES)
	$(CC) -o DEMUX4 $(LFLAGS) @DEMUX4.lk   -lstudio -lcatm128
demux4.o: C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\common.h C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\si5324.h C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\xspi.h C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\sspi.h C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\si5335.h C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\xilinx.h C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\cable.h C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\exaudio.h C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\serdes.h C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\demuxer.h
demux4.o:	C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\demux4.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\demux4.c
si5324.o: C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\si5324.h C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\common.h C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\xspi.h C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\sspi.h
si5324.o:	C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\si5324.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\si5324.c
si5335.o: C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\si5335.h C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\common.h C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\xspi.h
si5335.o:	C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\si5335.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\si5335.c
sspi.o: C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\sspi.h C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\common.h C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\xspi.h
sspi.o:	C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\sspi.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\sspi.c
xspi.o: C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\xspi.h C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\common.h C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h
xspi.o:	C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\xspi.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\xspi.c
xilinx.o: C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\xilinx.h C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\common.h C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h
xilinx.o:	C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\xilinx.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\xilinx.c
cable.o: C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\cable.h C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\common.h C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\xspi.h
cable.o:	C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\cable.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\cable.c
exaudio.o: C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\exaudio.h C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\common.h C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\xspi.h
exaudio.o:	C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\exaudio.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\exaudio.c
serdes.o: C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\serdes.h C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\common.h C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\xspi.h
serdes.o:	C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\serdes.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\serdes.c
demuxer.o: C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\demuxer.h C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\common.h C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\xspi.h
demuxer.o:	C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\demuxer.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\Demux4\atmel\sa\V020400-StandAlone\demuxer.c
