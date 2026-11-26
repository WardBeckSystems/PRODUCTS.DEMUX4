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
   UART_TX_RX_DDR  &= ~UART_TX_RX_BIT;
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
   UCSR0B |= (BIT7|BIT4|BIT3);
}

  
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

void setAudioGroups(void)
{
   group1 = audio_select1 >> 1;
   group2 = group1 + 1;
   
   if ((pGroup1 != group1) || (pGroup2 != group2))
   {
      setHdGroupSelect(RX1, AUDIO_GROUP1, group1);
	  setHdGroupSelect(RX1, AUDIO_GROUP2, group2);

//	  setHdDemuxReset(input, AUDIO_GROUP1);
//	  setHdDemuxReset(input, AUDIO_GROUP2);
//	  wait(10);
//	  clearHdDemuxReset(input, AUDIO_GROUP1);
//	  clearHdDemuxReset(input, AUDIO_GROUP2);
   }
   
   pGroup1 = group1;
   pGroup2 = group2;
}

void setInputVideo(void)
{
   input = input_select1;
}

/*
#pragma interrupt_handler uart0_tx_isr:21
void uart0_tx_isr(void)
{
}
*/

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

//#define TEST

void main(void)
{
   CLI(); //disable all interrupts

   initWatchDog();
   initPorts();
   initLeds();
   initUartControlPin();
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
	  
#ifndef TEST
	  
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
	  {
	  	 clearHdDemuxReset(RX1, 1);		//DEMUX CORES
	  	 clearHdDemuxReset(RX1, 2);		//AES CORES
	  }	  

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
	  		NOP();
  			//setHdGroupSelect(input, AUDIO_GROUP1, group1);
   			//setHdGroupSelect(input, AUDIO_GROUP2, group2);

			//setHdDemuxReset(input, AUDIO_GROUP1);
			//setHdDemuxReset(input, AUDIO_GROUP2);
			//wait(10);
			//clearHdDemuxReset(input, AUDIO_GROUP1);
			//clearHdDemuxReset(input, AUDIO_GROUP2);
	     }
	  }  	  
	  
	  if (vidStandard == UNLOCKED)
	  	 setSdiLed(OFF);
	  else
	     setSdiLed(ON);

#endif
      
      NOP();
#ifdef TEST
	  	  cableCd = getEqCD(input);
	  selectInput(input);

	  for (test2 = 0; test2 < 0x2D; test2++)
	  {
	     test1 = xRead(test2);
		 WDR();
	  }

	  getVidInfo(input, cableCd, &vidInfo);
	  NOP();

	  /*while (vidInfo.rate == 0x05)
	  		getVidInfo(input, cableCd, &vidInfo);
	  NOP();*/

	  for (test2 = 0; test2 < 144; test2++)
	  {
	     if (test2 == 12)
		    test2 = 19;
	     if (test2 == 26)
		    test2 = 31;
	     if (test2 == 37)
		    test2 = 40;
	     if (test2 == 49)
		    test2 = 55;
	     if (test2 == 56)
		    test2 = 128;
	     if (test2 == 133)
		    test2 = 134;
	     if (test2 == 140)
		    test2 = 142;
		  
		 test1 = sspiRead(SI5324_1, test2);
		 WDR();
	  }

	  vidStandard = getVidStandard(input, cableCd);
	  NOP();
	  
	  si5324SetupPll(1, vidStandard);
	  NOP();

	  while (sspiRead(SI5324_1, 0x82) & BIT0)
	     WDR();
	  NOP();

	  test1 = sspiRead(SI5324_1, 0x82);
	  NOP();
	  
	  si5324SetupPll(1, vidStandard);
	  NOP();

	  while (sspiRead(SI5324_1, 0x82) & BIT0)
	     WDR();
	  NOP();

	  test1 = sspiRead(SI5324_1, 0x82);
	  NOP();

	  setTxGtpReset();
	  wait(100);
	  clearTxGtpReset();
	  wait(1000);
	  NOP();

	  setVidFifoReset();
	  wait(100);		
	  clearVidFifoReset();
	  wait(1000);
	  NOP();
	  
	  /*for (test2 = 0; test2 < 144; test2++)
	  {
	     if (test2 == 12)
		    test2 = 19;
	     if (test2 == 26)
		    test2 = 31;
	     if (test2 == 37)
		    test2 = 40;
	     if (test2 == 49)
		    test2 = 55;
	     if (test2 == 56)
		    test2 = 128;
	     if (test2 == 133)
		    test2 = 134;
	     if (test2 == 140)
		    test2 = 142;
		  
		 test1 = sspiRead(SI5324_1, test2);
		 WDR();
	  }*/

	  
	  setTxReset();
	  wait(10);
	  clearTxReset();
	  NOP();
	  
      txClock = si5324GetLockStatus();
	  NOP();
	  
	  setHdGroupSelect(RX1, AUDIO_GROUP1, 0x00);

	  setHdDemuxReset(RX1, 0);
      wait(10);
	  clearHdDemuxReset(RX1, 0);
      NOP();

	  setHdDemuxReset(RX1, 1);
      wait(10);
	  clearHdDemuxReset(RX1, 1);
      NOP();

	  setSwapAes();
	  NOP();
	  clearSwapAes();
	  NOP();

	  setHdGroupSelect(RX1, AUDIO_GROUP1, 0x01);

	  setHdDemuxReset(RX1, 0);
      wait(10);
	  clearHdDemuxReset(RX1, 0);
      NOP();

	  setSwapAes();
	  NOP();
	  clearSwapAes();
	  NOP();

	  setHdGroupSelect(RX1, AUDIO_GROUP1, 0x02);

	  setHdDemuxReset(RX1, 0);
      wait(10);
	  clearHdDemuxReset(RX1, 0);
      NOP();

	  setSwapAes();
	  NOP();
	  clearSwapAes();
	  NOP();

	  setHdGroupSelect(RX1, AUDIO_GROUP1, 0x03);

	  setHdDemuxReset(RX1, 0);
      wait(10);
	  clearHdDemuxReset(RX1, 0);
      NOP();

	  setSwapAes();
	  NOP();
	  clearSwapAes();
	  NOP();
	  for (test2 = 0; test2 < 0x2D; test2++)
	  {
	     test1 = xRead(test2);
		 WDR();
	  }
	  
/*	  si5335SetRxRefClk1(DISABLE);
	  //disableFpga();
	  setRxGtpReset(RX1);
	  wait(10);
	  clearRxReset(RX1);
      NOP();

  	  si5335SetRxRefClk1(ENABLE);

	  NOP();
	  disableFpga();
	  
	  setRxPllReset(RX1);
	  wait(100);
	  clearRxPllReset(RX1);
	  NOP();
	  
	  si5335SetRxRefClk1(ENABLE);
	  NOP();
	        
	  setRxGtpReset(RX1);
	  wait(10);
	  clearRxReset(RX1);
      NOP();
	  
	  setRxPllReset(RX1);
	  wait(100);
	  clearRxPllReset(RX1);
	  NOP();

	  
	  setHdDemuxReset(input, 1);
      wait(10);
	  clearHdDemuxReset(input, 1);
      NOP();

	  si5324SetupPll(1, vidInfo.standard);
	  wait(1000);
	  wait(1000);
	  wait(1000);
	  wait(1000);
	  wait(1000);
	  wait(1000);
	  wait(1000);
	  wait(1000);
	  wait(1000);
	  wait(1000);
	  wait(1000);
	  wait(1000);
	  wait(1000);
	  wait(1000);
	  wait(1000);
      NOP();
	  
	  setTxGtpReset();
	  wait(1000);
	  wait(1000);
	  wait(1000);
	  wait(1000);
	  wait(1000);
	  wait(1000);
	  wait(1000);
	  wait(1000);
	  clearTxGtpReset();
	  wait(1000);
	  wait(1000);
	  wait(1000);
	  wait(1000);
	  wait(1000);
	  wait(1000);
	  wait(1000);
	  wait(1000);
	  wait(1000);
	  
	  for (test2 = 0; test2 < 186; test2++)
	  {
	     test1 = sspiRead(SI5324_1, test2);
		 NOP();
		 WDR();
	  }
	  
	  for (test2 = 0; test2 < 0x2D; test2++)
	  {
	     test1 = xRead(test2);
		 WDR();
	  } */
#endif	  
   }
}
