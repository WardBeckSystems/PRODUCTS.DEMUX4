CC = iccavr
CFLAGS =  -IC:\icc\include\ -e -D__ICC_VERSION="7.15" -DATMEGA -DATMega128  -l -g -Wa-IC:\icc\include -MLongJump -MEnhanced -MHasMul -Wf-use_elpm 
ASFLAGS = $(CFLAGS)  -Wa-g
LFLAGS =  -LC:\icc\lib\ -g -e:0x20000 -ucrtatmega.o -bfunc_lit:0x8c.0x20000 -dram_end:0x10ff -bdata:0x100.0x10ff -dhwstk_size:30 -beeprom:0.4096 -fihx_coff -bbootloader:0x1F800.0x20000 -S2
FILES = common.o v100w.o AESAudio.o altspi.o 

V100W:	$(FILES)
	$(CC) -o V100W $(LFLAGS) @V100W.lk   -lstudio -lcatm128
common.o: C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h C:\iccv715avr\include\eeprom.h
common.o:	C:\Ali\Projects\MLC8\mianboard\v050000\common.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\MLC8\mianboard\v050000\common.c
v100w.o: C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h C:\iccv715avr\include\eeprom.h C:\Ali\Projects\MLC8\mianboard\v050000\common.h C:\Ali\Projects\MLC8\mianboard\v050000\altspi.h C:\Ali\Projects\MLC8\mianboard\v050000\AESAudio.h
v100w.o:	C:\Ali\Projects\MLC8\mianboard\v050000\v100w.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\MLC8\mianboard\v050000\v100w.c
AESAudio.o: C:\Ali\Projects\MLC8\mianboard\v050000\AESAudio.h C:\iccv715avr\include\iom128v.h C:\Ali\Projects\MLC8\mianboard\v050000\common.h C:\Ali\Projects\MLC8\mianboard\v050000\altspi.h C:\iccv715avr\include\macros.h
AESAudio.o:	C:\Ali\Projects\MLC8\mianboard\v050000\AESAudio.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\MLC8\mianboard\v050000\AESAudio.c
altspi.o: C:\Ali\Projects\MLC8\mianboard\v050000\altspi.h C:\iccv715avr\include\iom128v.h C:\iccv715avr\include\macros.h C:\Ali\Projects\MLC8\mianboard\v050000\common.h
altspi.o:	C:\Ali\Projects\MLC8\mianboard\v050000\altspi.c
	$(CC) -c $(CFLAGS) C:\Ali\Projects\MLC8\mianboard\v050000\altspi.c
