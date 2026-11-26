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
#include "demuxer.h"

#define CABLE_DEBOUNCE_VAL	10
#define SDI_DEBOUNCE_VAL	50
#define CLOCK_DEBOUNCE_VAL	10
#define AUDIO_DEBOUNCE_VAL	10

/******************************************************/
uint16 fpgaTimer = 0; //Just a counter to give FPGA some time to configure

uint8 test1 = 0;
uint8 test2 = 0;

uint8 iCal = NO;
uint8 input = RX1;
uint8 pInput = RX1;

uint8 group1 = 0;
uint8 group2 = 1;
uint8 pGroup1 = 0xFF;
uint8 pGroup2 = 0xFF;

uint8 cableCd = UNLOCKED;
uint8 cableCounter = 0; 

uint8 rxDataBuffer[10];
uint8 *rxDataPointer = &rxDataBuffer[0];
uint8 audio_select1;
uint8 input_select1;

uint8 vidStandard = UNLOCKED;
uint8 pStandard = UNLOCKED;

uint8 txClock = UNLOCKED;
uint8 txClockCounter = 0;

uint8 rxLockCounter = 0;
VidInfo vidInfo;

//XTM4-Add Start
uint8 uart_rx_data0;
uint8 uart_rx_data1;
uint8 uart_byte1 = NO;
uint8 uart0_tx_data;

uint8 audio_swap1;
uint8 swapAud;
uint8 pSwapAud = 0xFF;
//XTM4-Add End

//AMS4-Add Start
uint8 gr1Audio;
//AMS4-Add End

uint8 audioDetectCounter = 0;
/******************************************************/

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
   DDRC  = BIT4;
   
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
void initWatchDog(void)
{
   WDR(); 
   WDTCR = 0x0B; //120ms time-out
}

/**
 * Initializing LEDs
 */
void initLeds(void)
{
    SDI_LED_PORT &= ~SDI_LED_BIT;
	SDI_LED_DDR |= SDI_LED_BIT;
	
	GR1_LED_PORT &= ~GR1_LED_BIT;
	GR1_LED_DDR |= GR1_LED_BIT;
	
	GR2_LED_PORT &= ~GR2_LED_BIT;
	GR2_LED_DDR |= GR2_LED_BIT;
}

/**
 * Turn SDI LED On or Off
 */
void setSdiLed(uint8 on)
{
   if (on)
      SDI_LED_PORT |= SDI_LED_BIT;
   else
      SDI_LED_PORT &= ~SDI_LED_BIT;
} 
 
/**
 * Turn GR1 LED On or Off
 */
void setGr1Led(uint8 on)
{
   if (on)
      GR1_LED_PORT |= GR1_LED_BIT;
   else
      GR1_LED_PORT &= ~GR1_LED_BIT;
} 
 
/**
 * Turn GR2 LED On or Off
 */
void setGr2Led(uint8 on)
{
   if (on)
      GR2_LED_PORT |= GR2_LED_BIT;
   else
      GR2_LED_PORT &= ~GR2_LED_BIT;
} 

//Temporary Test Pins Start
void initTestPins(void)
{
   TEST_PORT = 0x00;
   TEST_DDR  = 0xFF;
}

void setTestPin(uint8 tp)
{
   TEST_PORT |= tp;
}

void clearTestPin(uint8 tp)
{
   TEST_PORT &= ~tp;
}
//Temporary Test Pins End

/**
 * Initializing UART Control Pins
 */
void initUartControlPin(void)
{
   UART_TX_RX_PORT &= ~UART_TX_RX_BIT;
   UART_TX_RX_DDR  |= UART_TX_RX_BIT;
}

/**
 * Initializing UART0
 * 9600 Baud
 * No Parity
 * 8 Bits
 * Transmit End and Receive End Interrupt
 */
void initUart0(void)
{
   //make sure Rx and Tx are disabled before setting up
   UCSR0B &= ~(BIT4|BIT3); 
   //UCSR0B = 
   // Double mode Disabled, Multi Processor Mode Disabled
   UCSR0A &= ~(BIT1|BIT0);

   // Asynchronous, No Parity, 1 Stop Bit, 8bit Data
   UCSR0C |= (BIT2|BIT1);
   
   // 9600 Baud -> UBRR = (4.9152MHz/(16 * 9600Hz)) - 1 = 31
   UBRR0H &= ~(BIT3|BIT2|BIT1|BIT0);
   UBRR0L = 31;
   
   //Rx Interrupt Enabled, Tx Interrupt Enabled, Rx Enable, Tx Enable
//   rmwReg |= (BIT7|BIT6|BIT4|BIT3);
//XTM4-Rem   UCSR0B |= (BIT7|BIT4|BIT3);
   UCSR0B |= (BIT7|BIT6|BIT4|BIT3); //XTM4-Add
}

/* XTM4-Rem Start  
void processUart(void)
{
   uint8 *proc_pntr = &rxDataBuffer[0];

   while (proc_pntr != &rxDataBuffer[sizeof(rxDataBuffer) + 1])
   {
      if (*proc_pntr == 0x88)
         UDR0 = 0xE0;  		   //demux is present, power up test 
	  else if ((*proc_pntr & 0x80) != 0)
	  {
		 audio_select1 = (*proc_pntr & (BIT2 | BIT1));
		 input_select1 = (*proc_pntr & BIT0);
	  }
				 
	  *proc_pntr++ = 0;
   }
}
// XTM4-Rem End */

/* XTM4-Rem Start
#pragma interrupt_handler uart0_rx_isr:19
void uart0_rx_isr(void)
{
   *rxDataPointer++ = UDR0;
   
   if (rxDataPointer == &rxDataBuffer[sizeof(rxDataBuffer + 1)])
   {
      rxDataPointer = &rxDataBuffer[0];
	  processUart();
   }
   
   if ((UCSR0A & 0x20) != 0)
   {
	  if (vidStandard == UNLOCKED) 
	  {
	     UDR0 = 0x72;
	  }
      else if (vidStandard == LOCK_SD)  //SD
	  {
	     UDR0 = 0x70;
	  }
	  else  //HD
	  {
         UDR0 = 0x30;
      }
   }
}
// XTM4-Rem End */

//XTM4-Add Start

void uart0RxReset(void)
{
   UCSR0B &= ~BIT4;
   NOP();
   UCSR0B |= BIT4;   
}

void uart0Transmit(uint8 data)
{
   if ((UCSR0A & 0x20) != 0)
   {	  	
      UDR0 = data;
   }
}

void processUart(void)
{
   if (uart_byte1 == NO)
   {
      if ((uart_rx_data0 & BIT7) != 0)
	  {
	     uart_rx_data1 = uart_rx_data0;
	     uart_byte1 = YES;
	  }
   }
   else if ((uart_rx_data0 & BIT7) == 0)
   {
      uart_byte1 = NO;
	  uart_rx_data0 = uart_rx_data1;
	  
	  if (uart_rx_data0 == 0xFF)
	  {
	     NOP();
	  }
	  else if (uart_rx_data0 == 0xE8) //is demux present?
	  {
	     uart0_tx_data = 0xE0;
		 TCNT0 = 30;
         TCCR0 |= 0x07;
	  }
	  else if ((uart_rx_data0 & 0xE0) == 0xE0)
	  {
		 audio_select1 = (uart_rx_data0 & (BIT2 | BIT1));
		 audio_swap1 = uart_rx_data0 & BIT0;
		 input_select1 = uart_rx_data0 & BIT4;
		 
		 if (vidStandard == UNLOCKED)
		    uart0_tx_data = 0x02;
         else
		    uart0_tx_data = 0x00;

//AMS4-Add Start
		 if (vidStandard != UNLOCKED)
		 {
		    if (gr1Audio == UNLOCKED)
			{
			   uart0_tx_data |= BIT2;
			   uart0_tx_data |= BIT3;
			   uart0_tx_data |= BIT4;
			   uart0_tx_data |= BIT5;
			}
		 }
//AMS4-Add End
         TCCR0 |= 0x07;
	  }
   }
   else
   {
      uart_rx_data0 = 0;
	  uart_rx_data1 = 0;
	  uart_byte1 = NO; 
   }
}

uint8 uart0Receive(void)
{
   uint8 dummy;
   uint8 i;
   
   if ((UCSR0A & 0x80) != 0)
   {
      if ((UCSR0A & 0x1C) == 0) //check for parity, framing and buffer errors
      {
         i = UDR0;
      }
      else
      {
         dummy = UDR0;
	     uart0RxReset();   
         i = 0xFF;
      }
   }
   
   return i;	  
}


#pragma interrupt_handler uart0_rx_isr:19
void uart0_rx_isr(void)
{
   uint8 dummy;
   
   if ((UCSR0A & 0x1C) == 0) //check for parity, framing and buffer errors
   {
      uart_rx_data0 = UDR0;
	  processUart();
   }
   else
   {
      dummy = UDR0;
	  uart0RxReset();   
   }
}


#pragma interrupt_handler uart0_tx_isr:21
void uart0_tx_isr(void)
{
   UART_U7_RX_EN;
}


void initTimer0(void)
{
   TCCR0 = 0x00;
   TCNT0 = 0x00;
   OCR0  = 34;
   TIMSK |= BIT1;
}

#pragma interrupt_handler timer0_ocm_isr:16
void timer0_ocm_isr(void)
{
   TCCR0 = 0x00;
   TCNT0 = 0x00;
   UART_U7_TX_EN;
   uart0Transmit(uart0_tx_data);
}
//XTM4-Add End

void setAudioGroups(void)
{
   group1 = audio_select1 >> 1;
   group2 = group1 + 1;
   
   if ((pGroup1 != group1) || (pGroup2 != group2))
   {
      setHdGroupSelect(RX1, AUDIO_GROUP1, group1);
	  setHdGroupSelect(RX1, AUDIO_GROUP2, group2);
   }
   
   pGroup1 = group1;
   pGroup2 = group2;

//XTM4-Add Start
/*   swapAud = audio_swap1;
   
   if (swapAud != pSwapAud)
   {
      if (swapAud)
	     setSwapAes();
      else
	     clearSwapAes();
   }
   
   pSwapAud = swapAud;*/
//XTM4-Add End
}

void setInputVideo(void)
{
//XTM4-Rem   input = input_select1;
      input = input_select1 >> 4; //XTM4-Add
}

/**
 *
 */
void processLockStatus(uint8 standard)
{
   if ((standard != UNLOCKED) && (pStandard == UNLOCKED))
   {
  	  initSi5324(1);
	  si5324SetupPll(1, standard);
	  iCal = YES;
      txClock = UNLOCKED;
	  txClockCounter = 0;
   }

   pStandard = standard;
}

/**
 *
 */
uint8 debounceCableCd(uint8 cd)
{
   uint8  temp = UNLOCKED;
   
   if (cd == UNLOCKED)
   {
      cableCounter = 0;
	  temp = UNLOCKED;
   }
   else if (cableCounter == CABLE_DEBOUNCE_VAL)
   {
      temp = LOCKED;
   }	
   else
   { 	
      cableCounter++;
   }
   
   return temp;
}

/**
 *
 */
uint8 debounceTxClock(uint8 clk)
{
   uint8  temp = UNLOCKED;
   
   if (clk == UNLOCKED)
   {
      txClockCounter = 0;
	  temp = UNLOCKED;
   }
   else if (txClockCounter == CLOCK_DEBOUNCE_VAL)
   {
      temp = LOCKED;
   }	
   else
   { 	
      txClockCounter++;
   }
   
   return temp;
}

/**
 *
 */
uint8 debounceRxLock(uint8 lock)
{
   uint8  temp = UNLOCKED;
   
   if (lock == UNLOCKED)
   {
      rxLockCounter = 0;
	  temp = UNLOCKED;
   }
   else if (rxLockCounter == SDI_DEBOUNCE_VAL)
   {
      temp = lock;
   }	
   else
   { 	
      rxLockCounter++;
   }
   
   return temp;
}

/**
 *
 */
uint8 debounceAudioDetect(uint8 aud)
{
   uint8  temp = UNLOCKED;
   
   if (aud == UNLOCKED)
   {
      audioDetectCounter = 0;
	  temp = UNLOCKED;
   }
   else if (audioDetectCounter == AUDIO_DEBOUNCE_VAL)
   {
      temp = LOCKED;
   }	
   else
   { 	
      audioDetectCounter++;
   }
   
   return temp;
}

//#define TEST

void main(void)
{
   CLI(); //disable all interrupts

   initWatchDog();
   initPorts();
   initLeds();
   initUartControlPin();
   initTimer0(); //XTM4-Add
   initUart0();
   initSSpiSclk();

   SEI(); //re-enable interrupts

   //Wait for FPGA to configure
   while (!isFpgaReady())
   {
//      fpgaTimer++;
	  WDR();
   }

   NOP();
   
   if (isFpgaReady())
   {
      initXilinxPins();
	  
	  enableFpga();
	  wait(10);
	  disableFpga();
	  wait(10);
	  enableFpga();
	  wait(10);
   
      initXSpi();
	  initSi5335();
   	  initSi5324(1);
   	  initExAes();
   }

   while(1)
   {
	  WDR();
	  
	  cableCd = getEqCD(input);

	  if (input != pInput)
	  	 cableCd = UNLOCKED;
	  pInput = input;	 	  

	  cableCd = debounceCableCd(cableCd);
	  
	  if (cableCd == UNLOCKED)
	  {
	     setTxGtpReset();           //Reset GTP
  		 setVidFifoReset();			//RESET TX FIFO
	  	 setHdDemuxReset(RX1, 1);	//RESET DEMUX CORES
	  	 setHdDemuxReset(RX1, 2);	//RESET AES CORES
	  }	  
	  vidStandard = getVidStandard(input, cableCd);
	  vidStandard = debounceRxLock(vidStandard);


	  if (vidStandard != UNLOCKED)
	  	 clearHdDemuxReset(RX1, 1);		//DEMUX CORES

      gr1Audio = getAudioDetect(1);
	  gr1Audio = debounceAudioDetect(gr1Audio);

	  if (gr1Audio == LOCKED)
	     clearHdDemuxReset(RX1, 2);		//AES CORES
	  
	  selectInput(input);

	  setAudioGroups();

	  setInputVideo();
	  
	  processLockStatus(vidStandard);
	  if (iCal == YES)
	  {
	     txClock = si5324GetLockStatus();
		 txClock = debounceTxClock(txClock);
 		 
		 if (txClock == LOCKED)
		 {
		    iCal = NO;
	  		
			clearTxGtpReset();
	  		wait(100);

	  		clearVidFifoReset();
	  		wait(10);
			
	  		setTxReset();
	  		wait(10);
	  		clearTxReset();
	     }
	  }  	  
	  
	  if (vidStandard == UNLOCKED)
	  	 setSdiLed(OFF);
	  else
	     setSdiLed(ON);
   }
}
