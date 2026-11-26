	.module xilinx.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\DEMUX4\Software\BAE619~1\Atmel\V010000\xilinx.c
	.dbfunc e initXilinxPins _initXilinxPins fV
	.even
_initXilinxPins::
	.dbline -1
	.dbline 7
; #include "xilinx.h"
; 
; /**
;  * initialize pins for controlling fpga
;  */
; void initXilinxPins(void)
; {
	.dbline 8
;    XILINX_RESET_PORT &= ~XILINX_RESET_BIT;
	cbi 0x12,0
	.dbline 9
;    XILINX_RESET_DDR  |=  XILINX_RESET_BIT;
	sbi 0x11,0
	.dbline 11
;    
;    NOP();
	nop
	.dbline 13
;    
;    XILINX_READY_PORT &= ~XILINX_READY_BIT;
	lds R24,101
	andi R24,247
	sts 101,R24
	.dbline 14
;    XILINX_READY_DDR  &= ~XILINX_READY_BIT;
	lds R24,100
	andi R24,247
	sts 100,R24
	.dbline 16
;    
;    NOP();
	nop
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e isFpgaReady _isFpgaReady fc
	.even
_isFpgaReady::
	.dbline -1
	.dbline 23
; }
; 
; /**
;  * Check if fpga is Configured
;  */
; uint8 isFpgaReady(void)
; {
	.dbline 24
;    return (XILINX_READY_PIN & XILINX_READY_BIT); 
	lds R16,99
	andi R16,8
	.dbline -2
L2:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e enableFpga _enableFpga fV
	.even
_enableFpga::
	.dbline -1
	.dbline 31
; }
; 
; /**
;  *  take the fpga out of reset
;  */
; void enableFpga(void)
; {
	.dbline 32
;    XILINX_RESET_PORT &= ~XILINX_RESET_BIT;
	cbi 0x12,0
	.dbline -2
L3:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e disableFpga _disableFpga fV
	.even
_disableFpga::
	.dbline -1
	.dbline 39
; }
; 
; /**
;  *  put the fpga in reset
;  */
; void disableFpga(void)
; {
	.dbline 40
;    XILINX_RESET_PORT |= XILINX_RESET_BIT;
	sbi 0x12,0
	.dbline -2
L4:
	.dbline 0 ; func end
	ret
	.dbend
; }
