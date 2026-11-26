	.module xilinx.c
	.area text(rom, con, rel)
	.dbfile C:\Ali\Projects\RD31-Demux4\Software\Atmel\V010000\xilinx.c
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
;    XILINX_RESET_PORT |= XILINX_RESET_BIT;
	sbi 0x15,0
	.dbline 9
;    XILINX_RESET_DDR |= XILINX_RESET_BIT;
	sbi 0x14,0
	.dbline 11
;    
;    XILINX_READY_PORT |= XILINX_READY_BIT;
	lds R24,101
	ori R24,8
	sts 101,R24
	.dbline 12
;    XILINX_READY_DDR |= XILINX_READY_BIT;
	lds R24,100
	ori R24,8
	sts 100,R24
	.dbline -2
L1:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e isFPGAReady _isFPGAReady fc
	.even
_isFPGAReady::
	.dbline -1
	.dbline 19
; }
; 
; /**
;  * Check if fpga is Configured
;  */
; uint8 isFPGAReady(void)
; {
	.dbline 20
;    return (XILINX_READY_PIN & XILINX_READY_BIT); 
	lds R16,99
	andi R16,8
	.dbline -2
L2:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e enableFPGA _enableFPGA fV
	.even
_enableFPGA::
	.dbline -1
	.dbline 27
; }
; 
; /**
;  *  take the fpga out of reset
;  */
; void enableFPGA(void)
; {
	.dbline 28
;    XILINX_RESET_PORT |= XILINX_RESET_BIT;
	sbi 0x15,0
	.dbline -2
L3:
	.dbline 0 ; func end
	ret
	.dbend
	.dbfunc e disableFPGA _disableFPGA fV
	.even
_disableFPGA::
	.dbline -1
	.dbline 35
; }
; 
; /**
;  *  put the fpga in reset
;  */
; void disableFPGA(void)
; {
	.dbline 36
;    XILINX_RESET_PORT &= ~XILINX_RESET_BIT;
	cbi 0x15,0
	.dbline -2
L4:
	.dbline 0 ; func end
	ret
	.dbend
; }
