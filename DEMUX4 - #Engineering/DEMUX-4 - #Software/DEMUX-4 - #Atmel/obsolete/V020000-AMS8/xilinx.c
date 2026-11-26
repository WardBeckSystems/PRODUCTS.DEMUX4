#include "xilinx.h"

/**
 * initialize pins for controlling fpga
 */
void initXilinxPins(void)
{
   XILINX_RESET_PORT &= ~XILINX_RESET_BIT;
   XILINX_RESET_DDR  |=  XILINX_RESET_BIT;
   
   NOP();
   
   XILINX_READY_PORT &= ~XILINX_READY_BIT;
   XILINX_READY_DDR  &= ~XILINX_READY_BIT;
   
   NOP();
}

/**
 * Check if fpga is Configured
 */
uint8 isFpgaReady(void)
{
   return (XILINX_READY_PIN & XILINX_READY_BIT); 
}

/**
 *  take the fpga out of reset
 */
void enableFpga(void)
{
   XILINX_RESET_PORT &= ~XILINX_RESET_BIT;
}

/**
 *  put the fpga in reset
 */
void disableFpga(void)
{
   XILINX_RESET_PORT |= XILINX_RESET_BIT;
}
