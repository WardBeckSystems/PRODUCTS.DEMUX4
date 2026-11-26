#include <iom128v.h>
#include <macros.h>

#include "common.h"
#include "si5324.h"
#include "si5335.h"
#include "sspi.h"
#include "xspi.h"
#include "xilinx.h"
#include "cable.h"
#include "exaudio.h"
#include "serdes.h"

/**
 * Initialize all Ports
 */
void initPorts(void)
{
   // all ports are tri-stated on bootup (DDRx = 0, PORTx = 0)

   // {ALTERA11|ALTERA10|ALTERA9|ALTERA8|-|-|-|-}
   // {   I    |    I   |   I   |   I   |I|I|I|I}
   PORTA = 0x00;
   DDRA  = 0x00;
   
   // {DIP8|DIP7|DIP6|DIP5|DIP4|DIP3|DIP2|DIP1}
   // { I  | I  | I  | I  | I  | I  | I  | I  }
   PORTB = 0x00;
   DDRB  = 0x00;
   
   // {ALTERA7|ALTERA6|ALTERA5|ALTERA4|ALTERA3|ALTERA2|ALTERA1|ALTERA0}
   // {   I   |   I   |   I   |   I   |   I   |   I   |   I   |   I   }
   PORTC = 0x00;
   DDRC  = 0x00;
   
   // {-|-|-|CONF_CSO_B|CONF_DIN|CONF_MOSI|CONF_CCLK|FPGA_PROG_B}
   // {I|I|I|    I     |    I   |    I    |    I    |     O     }
   PORTD = 0x00;
   DDRD  = BIT0;
   
   // {SDI_LED|GR1_LED|GR2_LED|-|U7_TX_EN|-|-|-}
   // {   O   |   O   |   O   |I|    O   |I|I|I}
   PORTE = 0x00;
   DDRE  = (BIT7|BIT6|BIT5|BIT3);
   
   // {-|-|-|-|-|-|-|-}
   // {I|I|I|I|I|I|I|I}
   PORTF = 0x00;
   DDRF  = 0x00;
   
   // {CONF_INIT_B|CONF_DONE|-|-|-}
   // {     I     |    I    |I|I|I}
   PORTG = 0x00;
   DDRG = 0x00;
}

/**
 * wait for some time
 */
void wait(uint16 delay)
{
   while(delay)
   {
      WDR();
	  delay--;
   }
}

/**
 * Initializing WatchDog
 */
void watchDogInit(void)
{
   WDR(); 
   WDTCR = 0x0B; //120ms time-out
}

/**
 * Initializing all peripherals
 */
void initDevices(void)
{
   CLI(); //disable all interrupts

   initPorts();
   initXilinxPins();
   xInitSpi();
   watchDogInit();
   //uart0Init();
   initSi5335();
   initSi5324(1);

   SEI(); //re-enable interrupts
}


void main(void)
{

}