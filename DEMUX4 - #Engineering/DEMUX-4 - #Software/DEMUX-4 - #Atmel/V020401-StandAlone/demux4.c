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

#define CABLE_DEBOUNCE_VAL	15
#define SDI_DEBOUNCE_VAL	30
#define CLOCK_DEBOUNCE_VAL	10
#define AUDIO_DEBOUNCE_VAL	10

/******************************************************/
uint8 test1 = 0;
uint8 test2 = 0;

uint8 iCal = NO;
uint8 input = RX1;
uint8 pInput = 0xFF;

uint8 group1 = 0;
uint8 group2 = 1;
uint8 pGroup1 = 0xFF;
uint8 pGroup2 = 0xFF;

//SA-Add Start
uint8 pair1 = 0;
uint8 pair2 = 0;
uint8 pPair1 = 0xFF;
uint8 pPair2 = 0xFF;
//SA-Add End

uint8 cableCd = UNLOCKED;
uint16 cableCounter = 0; 

uint8 rxDataBuffer[10];
uint8 *rxDataPointer = &rxDataBuffer[0];
uint8 audio_select1;
uint8 audio_select_SA; //SA-Add
uint8 input_select1;

uint8 vidStandard = UNLOCKED;
uint8 pStandard = UNLOCKED;

uint8 txClock = UNLOCKED;
uint16 txClockCounter = 0;

uint16 rxLockCounter = 0;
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
uint8 gr2Audio;
//AMS4-Add End

uint16 audio1DetectCounter = 0;
uint16 audio2DetectCounter = 0;

uint16 unlock_counter = 0; //Failure Test-Add
uint8  lock3gb = NO; //Failure Test-Add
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
//SA-Rem   PORTB = 0x00;
   PORTB = 0xFF; //SA-Add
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
//XTM4-Rem UCSR0B |= (BIT7|BIT4|BIT3);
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
//AMS4-Add End */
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
//XTM4-Add End */

//SA-Add Start
uint8 getSaGrpSel(uint8 gr)
{
   uint8 grpSel = 0;
   
   if (gr == 1)
   {
      if (!(PINB & BIT2))
	     grpSel += 1;
      if (!(PINB & BIT1))
	     grpSel += 2;
   }
   else if (gr == 2)
   {
      if (!(PINB & BIT5))
	     grpSel += 1;
      if (!(PINB & BIT4))
	     grpSel += 2;
   }

   return grpSel;
}

uint8 getSaPrSel(uint8 gr)
{
   uint8 prSel = 0;
   
   if (gr == 1)
   {
      if (!(PINB & BIT3))
	     prSel = 1;
   }		 
   else if (gr == 2)
   {
      if (!(PINB & BIT6))
	     prSel = 1;
   }

   return prSel;
}
//SA-Add End

void getAudioGroups(void)
{
//SA-Rem   group1 = audio_select1 >> 1;
//SA-Rem   group2 = group1 + 1;

   group1 = getSaGrpSel(1); //SA-Add
   group2 = getSaGrpSel(2); //SA-Add
   
   if ((pGroup1 != group1) || (pGroup2 != group2))
   {
      setDmxGroupSelect(AUDIO_GROUP1, group1);
	  setDmxGroupSelect(AUDIO_GROUP2, group2);
   }
   
   pGroup1 = group1;
   pGroup2 = group2;

//SA-Add Start
   pair1 = getSaPrSel(1); 
   pair2 = getSaPrSel(2); 
   
   if ((pPair1 != pair1) || (pPair2 != pair2))
   {
      if (pair1)
	     setSwapAes();
	  else
	     clearSwapAes();
	     
      if (pair2)
	     setSwapAes2();
	  else
	     clearSwapAes2();
   }
   
   pPair1 = pair1;
   pPair2 = pair2;
//SA-Add End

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

void getSelectedInput(void)
{
/*SA-Rem Start
//XTM4-Rem   
//swap RX1 with RX2 input = input_select1;
   if (input_select1) //swap RX1 with RX2
      input = RX1;
   else 
      input = RX2;
//   input = input_select1 >> 4; //XTM4-Add
//SA-rem End */
   input = PINB & BIT0; //SA-Add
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
   else if (cd == LOCKED)
   {
      if (cableCounter < CABLE_DEBOUNCE_VAL)
      {
         cableCounter++;
      }	
      else
      { 	
         temp = LOCKED;
      }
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
   else if (clk == LOCKED)
   {
      if (txClockCounter < CLOCK_DEBOUNCE_VAL)
      {
         txClockCounter++;
      }	
      else
      { 	
         temp = LOCKED;
      }
   }
   
   return temp;
}

/**
 *
 */
uint8 debounceVidStandard(uint8 lock)
{
   uint8  temp = UNLOCKED;
   
   if (lock == UNLOCKED)
   {
      rxLockCounter = 0;
	  temp = UNLOCKED;
   }
   else if (lock != UNLOCKED)
   {
      if (rxLockCounter < SDI_DEBOUNCE_VAL)
      {
         rxLockCounter++;
      }	
      else
      { 	
         temp = lock;
      }
   }
    
   return temp;
}

/**
 *
 */
uint8 debounceAudio1Detect(uint8 aud)
{
   uint8  temp = UNLOCKED;
   
   if (aud == UNLOCKED)
   {
      audio1DetectCounter = 0;
	  temp = UNLOCKED;
   }
   else if (aud == LOCKED)
   {
      if (audio1DetectCounter < AUDIO_DEBOUNCE_VAL)
      {
         audio1DetectCounter++;
      }	
      else
      { 	
         temp = LOCKED;
      }
   }   
   
   return temp;
}

/**
 *
 */
uint8 debounceAudio2Detect(uint8 aud)
{
   uint8  temp = UNLOCKED;
   
   if (aud == UNLOCKED)
   {
      audio2DetectCounter = 0;
	  temp = UNLOCKED;
   }
   else if (aud == LOCKED)
   {
      if (audio2DetectCounter < AUDIO_DEBOUNCE_VAL)
      {
         audio2DetectCounter++;
      }	
      else
      { 	
         temp = LOCKED;
      }
   }   
   
   return temp;
}

void main(void)
{
   CLI(); 	   		   		   					   	  //disable all interrupts

   initWatchDog();									  //initialize peripherals
   initPorts();										  
   initLeds();
   initUartControlPin();
   initTimer0(); //XTM4-Add
   initUart0();
   initXilinxPins();								  

   SEI(); 		  		   							  //re-enable interrupts

//Failure Test-Add Start
   enableFpga();
   wait(1000);
   disableFpga();
   wait(10000);
   enableFpga();
   wait(5000);
//Failure Test-Add Start

//#define DEBUG_MODE
   
#ifdef DEBUG_MODE
   CLI();
   enableFpga();
   disableFpga();
   enableFpga();
#endif

   while (!isFpgaReady())							  //Wait for FPGA to configure
      WDR();

   if (isFpgaReady())								  //when FPGA is configured
   {
      initXSpi();									  //init spi interface
   	  initSSpiSclk();								  //init spi clock for Si5324
	  initSi5335();									  //init Si5335
   	  initSi5324(1);								  //init Si5324
   	  initExAes();									  //init external aes
   }

#ifdef DEBUG_MODE
   while(1)
   {
      NOP();										  
   	  WDR();
   
   	  //setCdEqEn(ON);

   	  // make sure it is not reset
  	  assertRstEqCdSr(RX1);
   	  NOP();										  
   	  clearRstEqCdSr(RX1);
   	  NOP();										  
   	  WDR();

   	  // bring it to reset
   	  assertSetEqCdSr(); 						  //set sr latch so tx parts go in reset even if new input is locked
   	  NOP();
   	  clearSetEqCdSr();  						  
   	  NOP();
   	  WDR();

   	  // take it out of reset
   	  assertRstEqCdSr(RX1);
   	  NOP();										  
   	  clearRstEqCdSr(RX1);
   	  NOP();										  
   	  WDR();

   	  for (test1 = 0; test1 < 0x2E; test1++)
   	  {
         WDR();
      	 test2 = xRead(test1);
	  	 NOP();
      }

      cableCd = getEqCD(input);  	  	              //get cable lock status 
   	  NOP();
   	  WDR();

      vidStandard = getVidStandard(input);	          //get sdi deserializer lock status   
   	  NOP();
   	  WDR();

      processLockStatus(vidStandard);				  //if locked after a nolock, calibrate clocks
   	  NOP();
   	  WDR();

      txClock = si5324GetLockStatus();			  //get calibation lock status
   	  NOP();
   	  WDR();

      for (test1 = 0; test1 < 143; test1++)
      {
         WDR();
	  
	     if (test1 == 12)
	        test1 = 19;
	  
	  	 if (test1 == 26)
	     	test1 = 31;

	     if (test1 == 37)
	        test1 = 40;

	     if (test1 == 49)
	        test1 = 55;

  	     if (test1 == 56)
	        test1 = 128;

	     if (test1 == 133)
	        test1 = 134;

	     if (test1 == 140)
	        test1 = 142;

         test2 = sspiRead(SI5324_1, test1);
	     NOP();
      }

   	  setTxDcmReset(); 						  //clear dcm reset sr latch
   	  NOP();			 
   	  clearTxDcmReset();
   	  NOP();			 
   	  WDR();
			
   	  setTxGtpReset();  						  //clear gtp reset sr latch
   	  NOP();			 
   	  clearTxGtpReset();
   	  NOP();			 
   	  WDR();

   	  setVidFifoReset();						  //clear vidfifo reset sr latch
   	  NOP();			 
   	  clearVidFifoReset();
   	  NOP();			 
   	  WDR();
			
   	  setTxReset(); 	  						  //clear tx reset sr latch
   	  NOP();			 
   	  clearTxReset();
   	  NOP();			 
   	  WDR();

   	  for (test1 = 0; test1 < 0x2E; test1++)
      {
         WDR();
         test2 = xRead(test1);
	  	 NOP();
      }

      NOP();

      for (test1 = 0; test1 < 143; test1++)
      {
         WDR();
	  
	     if (test1 == 12)
	        test1 = 19;
	  
	  	 if (test1 == 26)
	     	test1 = 31;

	     if (test1 == 37)
	        test1 = 40;

	     if (test1 == 49)
	        test1 = 55;

  	     if (test1 == 56)
	        test1 = 128;

	     if (test1 == 133)
	        test1 = 134;

	     if (test1 == 140)
	        test1 = 142;

         test2 = sspiRead(SI5324_1, test1);
	     NOP();
      }
   }	  
#endif

#ifndef DEBUG_MODE
   while(1)		  	   	 	   	  				  	  //main loop
   {
	  WDR();
	  
	  cableCd = getEqCD(input);  	  	              //get cable lock status 
	  
	  if (input != pInput)					          //check if input has changed	  
	  {
	  	 cableCd = UNLOCKED;				          //assume cable unlocked even if its locked
	  	 selectInput(input);				          //select input in FPGA
		 assertSetEqCdSr(); 						  //set sr latch so tx parts go in reset even if new input is locked
		 NOP();										  
		 clearSetEqCdSr();  						  
		 setupSi5335(input);
	  }
	  pInput = input;						          //save current input for next round	 	  

	  cableCd = debounceCableCd(cableCd);             //debounce cable lock status
	  
	  if (cableCd == UNLOCKED)						  //if a no lock has been read, clear sr latch
	  {
	     assertRstEqCdSr(RX1);
	     clearRstEqCdSr(RX1);
	  }

      vidStandard = getVidStandard(input);	          //get sdi deserializer lock status   

	  if (cableCd == UNLOCKED)				          //if cable is unlocked  
	  {	 			  	 					//Failure Test-Add		  			
	     vidStandard = UNLOCKED;			          //don't trust sdi status, assume unlocked
		 lock3gb = YES;						//Failure Test-Add
	  }	 		   							//Failure Test-Add
	  else									//Failure Test-Add
	     lock3gb = NO;						//Failure Test-Add

	  if (vidStandard == LOCK_3GB)					  //disable 3G level B for now
	     vidStandard = UNLOCKED;
	  	 
	  vidStandard = debounceVidStandard(vidStandard); //debounce sdi lock status


//Failure Test-Add Start	  
	  if ((vidStandard == UNLOCKED) && (cableCd == LOCKED) && (lock3gb == NO))
	  {
	     unlock_counter++;
	  }
	  	  
	  if (unlock_counter > 1000)
	  {
	     unlock_counter = 0;
		 while(1);    //get a watchdog reset
	  }	 	  
//Failure Test-Add End	  

	  if (vidStandard == UNLOCKED)					  // if sdi is unlocked
	  {
	  	 setDemuxReset(1);	    					  //reset demux core
	  	 setAesGenReset(1);							  //reset aes core
	  	 setAesGenReset(2);							  //reset aes core
		 iCal = NO;	 								  //disable ical
	  	 setSdiLed(OFF);							  //turn off sdi led

//    	 setGr1Led(OFF); //Test-Add
//	     setGr2Led(OFF); //Test-Add
	  }	  
	  else											  //if sdi is locked
	  {
	  	 if (vidStandard != LOCK_SD)				  //if format is not SD
		    clearDemuxReset(1);						  //demux core out of reset

	     setSdiLed(ON);								  //turn on sdi led
      }

	  processLockStatus(vidStandard);				  //if locked after a nolock, calibrate clocks
      
	  if (iCal == YES)								  //if a calibration has started after acquiring lock
	  {
	     txClock = si5324GetLockStatus();			  //get calibation lock status
		 txClock = debounceTxClock(txClock);		  //debounce calibration lock status
 		 
		 if (txClock == LOCKED)						  //if calibration was successful
		 {
		    iCal = NO;								  //disable calibration
	  		
		    setTxDcmReset(); 						  //clear dcm reset sr latch
			NOP();			 
		 	clearTxDcmReset();
			wait(100);
			
	     	setTxGtpReset();  						  //clear gtp reset sr latch
			NOP();			 
			clearTxGtpReset();
	  		wait(100);

 		    setVidFifoReset();						  //clear vidfifo reset sr latch
			NOP();			  
	  		clearVidFifoReset();
	  		wait(10);
			
	  	    setTxReset(); 	  						  //clear tx reset sr latch
			NOP();			 									
	  		clearTxReset();

	  	    if (vidStandard == LOCK_SD)				  //if format is SD
		       clearDemuxReset(1);					  //demux core out of reset

//	     	setGr1Led(ON); //Test-Add
//	     	setGr2Led(ON); //Test-Add
	     }
	  }  	  
	  
	  gr1Audio = getAudioDetect(1);					  //get first group audio detect
	  gr2Audio = getAudioDetect(2);					  //get second group audio detect
	  gr1Audio = debounceAudio1Detect(gr1Audio);	  //debounce first group audio detect
	  gr2Audio = debounceAudio2Detect(gr2Audio);	  //debounce second group audio detect

	  if (gr1Audio == LOCKED)						  //if first group audio detected
	  {
	     clearAesGenReset(1);						  //take aes generators out of reset
		 setGr1Led(ON);	  
	  }
	  else 											  //otherwise
	  {
	     setAesGenReset(1);							  //keep aes generators in reset			 
		 setGr1Led(OFF);	  
	  }

	  if (gr2Audio == LOCKED)						  //if second group audio is detected
	  {
	     clearAesGenReset(2);						  //take aes generators out of reset
		 setGr2Led(ON);
	  }	  
	  else											  //otherwise
	  {
	     setAesGenReset(2);							  //keep aes generators in reset
		 setGr2Led(OFF);
	  }
	  getAudioGroups();					  	   		  //get audio groups selected from uart
	  getSelectedInput();							  //get input selected from uart
   }
#endif
}
