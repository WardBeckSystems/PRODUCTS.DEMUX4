#include <iom128v.h>
#include <macros.h>
/*******************************/

#define YES						   1
#define NO						   0

#define BIT7					   0x80
#define BIT6					   0x40
#define BIT5					   0x20
#define BIT4					   0x10
#define BIT3					   0x08
#define BIT2					   0x04
#define BIT1					   0x02
#define BIT0					   0x01

#define GROUP1				 	   0
#define GROUP_CONSTANT			   3

#define SD						   0x80
#define HD						   0

#define TRANSMIT_COUNTER		   7

#define SWITCH1_DEBOUNCE		   255

#define NO_LOCK					   0
#define LOCK					   1

#define AUDIO_MASK	  			   0x80

#define COUNT_MASK				   0x7F
#define COUNT_DIFFERENCE_MAX	   2

#define ALIGNED_DATA			   0xA0
#define ALIGNMENT_MASK			   0xF0
#define ERROR2_DEBOUNCE			   255
#define ERROR2_MASK				   0x01
#define ERROR3_DEBOUNCE			   500
#define ERROR3_MASK				   0x01
#define ERROR4_DEBOUNCE			   500
#define ERROR4_MASK				   0x01

#define STROBE_WRITE_LOW     	 PORTC &= ~BIT7	 	  
#define STROBE_WRITE_HIGH   	 PORTC |= BIT7		 
#define ALTERA_CLOCK_LOW    	 PORTC &= ~BIT5	 	  
#define ALTERA_CLOCK_HIGH   	 PORTC |= BIT5		 
#define ALTERA_DATA_WRITE_LOW	 PORTB &= ~BIT1
#define ALTERA_DATA_WRITE_HIGH   PORTB |= BIT1
#define STROBE_READ_LOW     	 PORTC &= ~BIT6	 	  
#define STROBE_READ_HIGH    	 PORTC |= BIT6		 
#define DATA_READ				 PINC & BIT1
#define DATA_READ1				 PINB & BIT3
#define DATA_READ2				 PINB & BIT4

/*******************************/

/*******************************
 **  Function Prototypes
 *******************************/
void initDevices(void);
void portInit(void);
void watchDogInit(void);
void uart0Init(void);

void alteraReset(unsigned int delay);

unsigned char uart0Receive(void);
void uart0RxReset(void);
void processUart(void);
void uart0TransmitCounter(void);
void uart0Transmit(unsigned char data);

void readGs1560Status(void);
void processSdiLockStatus(void);
void processHdSdControl(void);

void translateInput(unsigned char data);
void debounceInput(void);

void processAudioInformation(void);

void alteraRead(void);
void alteraWrite(void);
void writeData(unsigned char dataOut);
unsigned char readData(void);
unsigned char readData1(void);
unsigned char readData2(void);

unsigned char invertData(unsigned char data);

unsigned char sampleCount(unsigned char data1, unsigned char data2);
unsigned char sampleCompare(unsigned char condition, unsigned char data1, unsigned char data2);

unsigned char audio1Detect(unsigned char data1, unsigned char data2, unsigned char format);

unsigned char alignmentCheck(unsigned char data);
void translateError2(unsigned char data);
void debounceError2(void);
void processAlignmentCheck(void);

unsigned char compareAudio1Audio2(void);
void translateError3(unsigned char data);
void debounceError3(void);
void processSample12Compare(void);

unsigned char compareAudio3Audio4(void);
void translateError4(unsigned char data);
void debounceError4(void);
void processSample34Compare(void);

unsigned char compareAudio5Audio6(void);
void translateError2_3(unsigned char data);
void debounceError2_3(void);
void processSample56Compare(void);

unsigned char compareAudio7Audio8(void);
void translateError2_4(unsigned char data);
void debounceError2_4(void);
void processSample78Compare(void);

void processGroupCompare1(void);
void processHdSdCompare(void);
unsigned char translateResetVector(unsigned char err1, unsigned char err2, unsigned char err3, unsigned char err4, unsigned char err5, unsigned char err6);
void processGroupCompare2(void);
unsigned char translateResetVector1(unsigned char err1, unsigned char err2, unsigned char err3, unsigned char err4, unsigned char err5, unsigned char err6);

void uart0_init(void);
void process_uart(void);
/*******************************/

/*******************************
 **  Variables
 *******************************/
unsigned char uartRxData0;
unsigned char uartRxData1;
unsigned char uart0TxData;
unsigned char uartTxData0;
unsigned char uartReceived0 = 0;
unsigned char uartByte1 = NO;
unsigned char dataAvailable0 = NO;
unsigned char init = NO;
unsigned char pGroupSel;
unsigned char audioSelect1;
unsigned char audioSelect2;
unsigned char cd = 0;
unsigned char groupSel = GROUP1;
unsigned char groupSelCounter;
unsigned char sd_hd = 0;
unsigned char transmitCounter0;
unsigned char rcByp = 0;
unsigned char smpte = 0;
unsigned char lock60 = 0;
unsigned char release1;
unsigned char switch1;
unsigned int switch1Counter;
unsigned char audioInformation = 0;
unsigned char audio1 = 0;
unsigned char audio2 = 0;
unsigned char audio3 = 0;
unsigned char audio4 = 0;
unsigned char resetVector;
unsigned char resetVector1;
unsigned char altera1, altera2, altera3, altera4, altera5, altera6;
unsigned char altera7, altera8, altera9, altera10, altera11, altera12;
unsigned char altera13, altera14, altera15, altera16, altera17, altera18;
unsigned char error2 = 1;
unsigned char switch2;
unsigned int switch2Counter;
unsigned char release2;
unsigned char reset2 = 0;
unsigned int error2Counter;
unsigned char errorCheck3 = 1;
unsigned char switch3;
unsigned int switch3Counter;
unsigned char release3;
unsigned char reset3 = 0;
unsigned int error3Counter;
unsigned char error3 = 1;
unsigned char errorCheck4 = 1;
unsigned char switch4;
unsigned int switch4Counter;
unsigned char release4;
unsigned char reset4 = 0;
unsigned int error4Counter;
unsigned char error4 = 1;

unsigned char errorCheck2_3 = 1;
unsigned char switch2_3;
unsigned int switch2_3Counter;
unsigned char release2_3;
unsigned char reset2_3 = 0;
unsigned char error2_3 = 1;
unsigned int error2_3Counter;

unsigned char errorCheck2_4 = 1;
unsigned char switch2_4;
unsigned int switch2_4Counter;
unsigned char release2_4;
unsigned char reset2_4 = 0;
unsigned char error2_4 = 1;
unsigned int error2_4Counter;

unsigned char previousGroupSel1 = 0xFF;
unsigned char error5 = 1;

unsigned char previousSdHd;
unsigned char error6 = 1;
unsigned char error2_6 = 1;
unsigned char resetEnable = NO;
unsigned char resetCounter;

unsigned char previousGroupSel2 = 0xFF;
unsigned char error2_5 = 1;
unsigned char resetEnable1 = NO;
unsigned char resetCounter1;

unsigned char uart0Rx[10];
unsigned char *uart0Pntr = &uart0Rx[0];
/*******************************/

/**
 * Main Function
 */
void main(void)
{
   initDevices();
   alteraReset(1000);
   
   while(1)
   {
/*      loop:
  	     WDR();
   		 uartRxData0 = uart0Receive(); // check if the main board has asked for any data
		 processUart();
		 uart0TransmitCounter();
		 if (init == YES)
	   	    goto loop;*/
   
      WDR();
	  
 	  readGs1560Status();//read GS1560 status bits
	  processSdiLockStatus();//LOCK STATUS 
	  processHdSdControl();	//Is it SD(1) or HD(0) from GS1560    

	  // add CD debounce here
	  translateInput(cd);// read CD
	  debounceInput();// if the CD is locked for 255 good SDI

	  // Read group from PortA and relay information to ALTERA
	  processAudioInformation();// translate the audio information for the REST_VECTOR

	  // Write data to ALTERA
	  alteraWrite();  // write data to altera

	  // Read data from ALTERA
	  alteraRead();	   		 			   		 // read data from altera (6 bytes)

	  WDR();

	  //FOR PROCESSING THE FIRST GROUP OF AUDIO
	  //OR altera1,7 and altera2,7 for audio1 led
	  audio1 = audio1Detect(altera1, altera2, sd_hd);   // READ ALTERA1,7 OR ALTERA2,7 pin
      //no led needs to turn on or off!!

	  //OR altera3,7 and altera4,7 for audio2 led
	  audio2 = audio1Detect(altera3, altera4, sd_hd);	 // READ ALTERA3,7 OR ALTERA4,7 pin
      //no led needs to turn on or off!!

	  WDR();

	  // ALTERA Error Checking
	  error2 = alignmentCheck(altera6);			   // check if data from altera is aligned
	  translateError2(error2);				   	   // read ERROR2
	  debounceError2();					   	   	   // if the ERROR2 is ALIGNED for 255 good DATA
	  processAlignmentCheck();					   // if ERROR2 occurs than re-configure

	  errorCheck3 = compareAudio1Audio2();	   // check if audio1 and audio2 count are similar
	  translateError3(errorCheck3);			   // read ERROR3
	  debounceError3();					   	   	   // if the ERROR3 is DIFFERENCE IS GOOD for 255 good DATA
	  processSample12Compare();				   // if ERROR3 occurs than adjust RESET_VECTOR
		 
	  errorCheck4 = compareAudio3Audio4();	   // check if audio3 and audio4 count are similar
	  translateError4(errorCheck4);			   // read ERROR4
	  debounceError4();					   	   	   // if the ERROR4 is DIFFERENCE IS GOOD for 255 good DATA
	  processSample34Compare();				   // if ERROR4 occurs than adjust RESET_VECTOR

	  WDR();

	  /**********************************************************/
	  //FOR PROCESSING THE SECOND GROUP OF AUDIO
	  //OR altera1,7 and altera2,7 for audio3 led
	  audio3 = audio1Detect(altera7, altera8, sd_hd);   // READ ALTERA1,7 OR ALTERA2,7 pin
      //no led needs to turn on or off!!
	 
	  //OR altera3,7 and altera4,7 for audio4 led
	  audio4 = audio1Detect(altera9, altera10, sd_hd);	 // READ ALTERA3,7 OR ALTERA4,7 pin
      //no led needs to turn on or off!!

	  WDR();

	  errorCheck2_3 = compareAudio5Audio6();	   // check if audio1 and audio2 count are similar
	  translateError2_3(errorCheck2_3);			   // read ERROR3
	  debounceError2_3();					   	   	   // if the ERROR3 is DIFFERENCE IS GOOD for 255 good DATA
	  processSample56Compare();				   // if ERROR3 occurs than adjust RESET_VECTOR

	  errorCheck2_4 = compareAudio7Audio8();	   // check if audio3 and audio4 count are similar
	  translateError2_4(errorCheck2_4);			   // read ERROR4
	  debounceError2_4();					   	   	   // if the ERROR4 is DIFFERENCE IS GOOD for 255 good DATA
	  processSample78Compare();				   // if ERROR4 occurs than adjust RESET_VECTOR

	  //FOR PROCESSING THE FIRST GROUP OF AUDIO
	  processGroupCompare1();					   // check if group select has changed
	  processHdSdCompare();					   // check if HD or SD has changed
	  resetVector = translateResetVector(error3, error4, error2_3, error2_4, error5, error6); // bring error information to the RESET_VECTOR

	  //FOR PROCESSING THE SECOND GROUP OF AUDIO
	  processGroupCompare2();					   // check if group select has changed
	  processHdSdCompare();					   // check if HD or SD has changed
	  resetVector1 = translateResetVector1(error2_3, error2_3, error2_3, error2_3, error2_5, error2_6); // bring error information to the RESET_VECTOR
   }
}
/*******************************/

/**
 * Initializing all peripherals
 */
void initDevices(void)
{
   CLI(); //disable all interrupts
   portInit();
   watchDogInit();
//   uart0Init();
   uart0_init();
   SEI(); //re-enable interrupts
}
/*******************************/

/**
 * Initializing all the Ports
 */
void portInit(void)
{
   // ( --|--|--|--|LOCKED_LED|UNLOCKED_LED|--|--)
   // (  I| I| I| I|     O    |      O     | I| I)
   PORTA = 0;
   DDRA  = BIT3 | BIT2;

   // (ALTERA15|ALTERA14|ALTERA13| ALTERA12 | ALTERA11 |ALTERA10|  ALTERA9   |ALTERA8)
   // (  SD/HD |   --   |   --   |DATA_READ2|DATA_READ1|   --   | DATA_WRITE |  --   )
   // (    O   |    I   |    I   |     I    |     I    |    I   |      O     |   I   ) 
   PORTB = 0;
   DDRB  = BIT7 | BIT1;
 
   // (   ALTERA7  |  ALTERA6  |ALTERA5|ALTERA4|ALTERA3|ALTERA2| ALTERA1 |ALTERA0)
   // (STROBE_WRITE|STROBE_READ| CLOCK |   --  |   --  |   --  |DATA_READ|  --   )
   // (      O     |     O     |   O   |   I   |    I  |    I  |    I    |   I   )
   PORTC = BIT7 | BIT6 | BIT5; 	
   DDRC  = BIT7 | BIT6 | BIT5;
 
   // (SD/HD|CS_60|SDOUT_60|SDIN_60|SDCLK_60|LOCK_60|--|--)
   // (  I  |  O  |    I   |   I   |    I   |   I   | I| I)
   PORTD = BIT6;
   DDRD  = BIT6;

   // (/RC_BYP|--|--|CD/MUTE1|N_CONFIG|--|CPU_TX|CPU_RX)
   // (   I   | I| I|   I    |    I   | I|   I  |   I  )  
   PORTE = 0;
   DDRE  = 0;	

   // (--|--|--|--|U10_TX_EN|U8_TX_EN|--|--)
   // ( I| I| I| I|    O    |    O   | I| I)
   PORTF = BIT3;
   DDRF  = BIT3 | BIT2;

   // (20bit/10bit|SMPTE|ALTERA_RESET|--|--)
   // (     O     |  I  |     O      | I| I)
   PORTG = BIT4;
   DDRG  = BIT4 | BIT2;
}
/*******************************/

/**
 * Initializing WatchDog
 */
void watchDogInit(void)
{
   WDR(); 
   WDTCR = 0x09; //30ms time-out
}
/*******************************/

/**
 * Initializing UART0
 * desired baud rate: 9600
 * actual: baud rate: 9600 (0.0%)
 * char size: 8 bit
 * parity: Disabled
 */
void uart0Init(void)
{
   UCSR0B = 0x00; //disable while setting baud rate
   UCSR0A = 0x00;
   UCSR0C = 0x06;
   UBRR0L = 0x1F; //set baud rate lo 
   UBRR0H = 0x00; //set baud rate hi
   UCSR0B = 0x18;
}
/*******************************/

/**
 * Resetting Entire FPGA IC
 */
void alteraReset(unsigned int delay)
{
   PORTG |= BIT2;	   	 
 
   while (delay != 0)
   {
      WDR();
  	  delay--;
   }
 
   PORTG &= ~BIT2;
}
/*******************************/

/**
 * Waits until ONE byte is received from UART
 */
unsigned char uart0Receive(void)
{
   unsigned char i;
 
   /* wait for data to be recieved */
   if ((UCSR0A & 0x80) != 0)	//RXC0 is bit 7
   {
   /* get and return received data from buffer */
      if ((UCSR0A & 0x1C) == 0)//Checking for Parity, Framing and Buffer Errors
	  { 
	     i = UDR0;
		 uartReceived0++;
      }
	  else
	  {
	     i = UDR0;
		 uart0RxReset();			//restart UART0 receiver
		 i = 0xFF;
	  }
   }
   return i;
}
/*******************************/

/**
 * Resets UART0 Rx (is it necessary??)
 */
void uart0RxReset(void)
{
   UCSR0B &= ~0x10;						   //disable RXEN
   UCSR0B |= 0x10;					  	   //enable RXEN
}		
/*******************************/

/**
 * process uart buffer
 */
void processUart(void)
{
   if (uartReceived0 != 0)	// must have data received
   {
      uartReceived0--;
	  if (uartByte1 == NO) // has the first byte been received yet
	  {
	     if ((uartRxData0 & BIT7) != 0) // the first byte should be MSB = 1
		 {
	        uartRxData1 = uartRxData0;
		  	uartByte1 = YES;
		 }
	  }
      else if ((uartRxData0 & BIT7) == 0)
	  {
	     uartByte1 = NO;
   	   	 uartRxData0 = uartRxData1;
   
   	     if (uartRxData0 == 0xFF)
   	   	    NOP();
         else if (uartRxData0 == 0xE8)
		 {
   	  	    uart0TxData = 0xE0;  		   //demux is present, power up test 
		  	dataAvailable0 = YES;
		  	init = YES;
		 }		
         else if ((uartRxData0 & 0xE0) == 0xE0)
		 {
      	    dataAvailable0 = YES;
		  	pGroupSel = (uartRxData0 & (BIT2 | BIT1));
		  
		    audioSelect1 = pGroupSel;
		    audioSelect2 = audioSelect1 + 2;
		 	
		    // it should always be 1?
		    if ((uartTxData0 & BIT0) == 0)	  
		 	   pGroupSel |= BIT0;
		  
		    uart0TxData = 0;		 		  // reset tx data register

		    if (cd == NO)	  	 	  		   	  //CD IS NO LOCK
		 	   uart0TxData |= BIT1;
		    else
		  	   uart0TxData &= ~BIT1;
			  	
		    if (groupSel != pGroupSel)
			{
		 	   if (groupSelCounter != GROUP_CONSTANT)
		 	      groupSelCounter++;
		 	   else
			   {
		 	      groupSelCounter = 0;
			      groupSel = pGroupSel;
			   }
			}
		    else
		       groupSelCounter = 0;
		 }
	  }
	 
	  else
	  {
	     uartRxData0 = 0;
		 uartRxData1 = 0;
		 uartByte1 = NO;
	  }
   }
}
/*******************************/

void uart0TransmitCounter(void)
{
   if (dataAvailable0 == YES)
   {
      if (transmitCounter0 < TRANSMIT_COUNTER)
         transmitCounter0++;
      else
      {
         if (uartTxData0 == 0)
         {
            PORTF |= BIT2; 		 	   		  // TX MODE
          	uart0Transmit(uart0TxData);
          	transmitCounter0 = 0;	   		  //start the transmit counter
         }
         else if (uartTxData0 == 1)
         {
            if ((UCSR0A & 0x20) != 0)	  	  // UDRE0 is bit 5, buffer is empty?
            {
               PORTF &= ~BIT2; 		 		  // RX MODE
               dataAvailable0 = NO;
               uartTxData0 = 0;
               transmitCounter0 = 0;	   		  //start the transmit counter
          	   init = NO;		   	 			  //if initializing communication with main board
            }
         }
      }
   }
}
/*******************************/

/**
 * Transmit ONE byte out of UART0
 */
void uart0Transmit(unsigned char data)
{
   if ((UCSR0A & 0x20) != 0)	  	  	   		// UDRE0 is bit 5, buffer is empty?
   {
      UDR0 = data;
	  uartTxData0++;
   }
}
/*******************************/

/**
 * Read status pins of GS1560
 */
void readGs1560Status(void)
{
   rcByp = PINE & BIT7;		
   lock60 = PIND & BIT2;		
   smpte =  PING & BIT3;		
   sd_hd =  PIND & BIT7;
}
/*******************************/

/**
 * process lock status read from gs1560 and turn LEDs on/off
 */
void processSdiLockStatus(void)
{
   if ((rcByp != 0) && (lock60 != 0) && (smpte != 0))
   {
      PORTA |= BIT3;	 //the signal is valid yellow is on
	  PORTA &= ~BIT2;	 //red is off
	  cd = 1;
   }	 	  	 	   	  	  
   else
   {
      PORTA |= BIT2;	 //the signal is not valid red is on
	  PORTA &= ~BIT3;	 //yellow is off
	  cd = 0;
   }	 
}
/*******************************/

/**
 * set sd/hd flag for FPGA and set 10bit/20bit flag for deserializer
 */
void processHdSdControl(void)
{
   //Is it SD(1) or HD(0) from GS1560    
   if (sd_hd != HD)
   {
      PORTB |= BIT7;	//set ALTERA15 to select SD
	  PORTG &= ~BIT4;	//10 bit mode
   }
   else
   {
      PORTB &= ~BIT7;	    //clear ALTERA15 to select HD
	  PORTG |= BIT4;	    //20 bit mode
   }	
}
/*******************************/

/**
 * what is this doing??
 */
void translateInput(unsigned char data)
{
   if ((data) == 0)
   {
      if (release1 == 0 && switch1 == 0)
	     switch1 = 1;	   // CD is not present
   }
   else
   {
      if (switch1 == 1)	// CD is present
	     release1 = 1;
   }
}
/*******************************/

/**
 * Why is this necessary??
 */
void debounceInput(void)
{
   if (release1 == 1)
   {
      if (switch1Counter < SWITCH1_DEBOUNCE)
	     ++switch1Counter;
	  else
	  {
	     switch1Counter = 0;
		 release1 = 0;
		 switch1 = 0;
      }
   }
}
/*******************************/

/**
 * This information prepares the information about the audio for
 * the altera via the RESET_VECTOR. If the bit is a 1 that permits a reset.
 */ 
void processAudioInformation(void)
{
   audioInformation = 255;				//assume audio is available
 
   if (audio2 == NO_LOCK) 
      audioInformation &= ~BIT7;		//no audio available in AES2, turn audio off
   if (audio1 == NO_LOCK)
      audioInformation &= ~BIT6;		//no audio available in AES1, turn audio off
   if (audio4 == NO_LOCK) 
      audioInformation &= ~BIT5;		//no audio available in AES4, turn audio off
   if (audio3 == NO_LOCK)
      audioInformation &= ~BIT4;		//no audio available in AES3, turn audio off
   if (audio2 == NO_LOCK) 
      audioInformation &= ~BIT3;		//no audio available in AES2, turn audio off
   if (audio1 == NO_LOCK)
      audioInformation &= ~BIT2;		//no audio available in AES1, turn audio off
   if (audio4 == NO_LOCK) 
      audioInformation &= ~BIT1;		//no audio available in AES4, turn audio off
   if (audio3 == NO_LOCK)
      audioInformation &= ~BIT0;		//no audio available in AES3, turn audio off
}	
/*******************************/

/**
 * call this routine to write to the audio reciever
 */
void alteraWrite(void)
{
   unsigned char groupData, resetDataUpper, resetDataLower;
   unsigned int resetData;

   groupData = audioSelect1 | (audioSelect2 << 3) | (cd << 6);
 
   resetData = resetVector1;
   resetData = resetData << 5;
   resetData = resetData | resetVector;
 
   resetDataLower = resetData & 0x00FF;
   resetDataUpper = (resetData >> 8) & 0x00FF;

   writeData(0x87); //DOLBY_UPPER = 0x87
   writeData(0xFF); //DOLBY_LOWER = 0xFF
   writeData(resetDataUpper);
   writeData(resetDataLower);
   writeData(audioInformation);
   writeData(groupData);

   STROBE_WRITE_LOW;
   STROBE_WRITE_HIGH;
   STROBE_WRITE_LOW;
}

/**
 * call this routine to write data
 */  
void writeData(unsigned char dataOut)
{
   unsigned char i;
 
   ALTERA_CLOCK_LOW; 	  	  // have clock low
 
   for (i = 0;i < 8;i++) 	  			  //BIT COUNTER = 8
   {
      if ((dataOut & 0x80) == 0)
  	     ALTERA_DATA_WRITE_LOW;		   	      // send 0 for data
      else
  	     ALTERA_DATA_WRITE_HIGH;			  // send 1 for data
  
      dataOut = dataOut << 1;	 	  // left shift 1 place

      ALTERA_CLOCK_HIGH;
	  ALTERA_CLOCK_LOW;
   }
}
/*******************************/

/**
 * call this routine to reads the ALTERA data
 * 18 BYTES of data
 * ALTERA 1-6 are for the first group of audio
 
 * ALTERA 1-4 are audio sample counts
 * ALTERA 5 
 * ALTERA 6 is alignment check
 
 * ALTERA 7-12 are for the second group of audio
 
 * ALTERA 7-10 are audio sample counts
 * ALTERA 11 
 * ALTERA 12 is alignment check
 
 * ALTERA 13-18 aux
 
 * ALTERA 13 is the DIP SWITCH settings
 * ALTERA 14-16 
 * ALTERA 17 
 * ALTERA 18 is alignment check
 */
void alteraRead(void)
{
   STROBE_READ_LOW;
   STROBE_READ_HIGH;
   STROBE_READ_LOW;
 
   altera1 = readData();
   altera2 = readData();
   altera3 = readData();
   altera4 = readData();
   altera5 = readData();
   altera6 = readData();
 
   STROBE_READ_LOW;
   STROBE_READ_HIGH;
   STROBE_READ_LOW;
 
   altera7 = readData1();
   altera8 = readData1();
   altera9 = readData1();
   altera10 = readData1();
   altera11 = readData1();
   altera12 = readData1();
 
   STROBE_READ_LOW;
   STROBE_READ_HIGH;
   STROBE_READ_LOW;
 
   altera13 = readData2();
   altera14 = readData2();
   altera15 = readData2();
   altera16 = readData2();
   altera17 = readData2();
   altera18 = readData2();
 
}
/*******************************/

/**
 * call this routine to read data
 */  
unsigned char readData(void)
{
   unsigned char i,dataIn;

   ALTERA_CLOCK_LOW;		  	 // have clock low
   dataIn = 0;			  	 // reset the data register
 
   for (i = 0;i < 8;i++) 			 // BIT_COUNTER = 8 
   {
      ALTERA_CLOCK_HIGH; 		// CLOCK HIGH
   	  ALTERA_CLOCK_LOW;	 		// CLOCK LOW
  
      dataIn = dataIn << 1;	 // left shift 1 place
  
      if ((DATA_READ) == 0) 
  	     dataIn &= ~0x01;	  	 // read 0 for data
      else
  	     dataIn |= 0x01;	  	 // read 1 for data
   }
    
   return dataIn;
}
unsigned char readData1(void)
{
   unsigned char i,dataIn;

   ALTERA_CLOCK_LOW;		  	 // have clock low
   dataIn = 0;			  	 // reset the data register
 
   for (i = 0;i < 8;i++) 			 // BIT_COUNTER = 8 
   {
      ALTERA_CLOCK_HIGH; 		// CLOCK HIGH
   	  ALTERA_CLOCK_LOW;	 		// CLOCK LOW
  
      dataIn = dataIn << 1;	 // left shift 1 place
  
      if ((DATA_READ1) == 0) 
  	     dataIn &= ~0x01;	  	 // read 0 for data
      else
  	     dataIn |= 0x01;	  	 // read 1 for data
   }
    
   return dataIn;
}
unsigned char readData2(void)
{
   unsigned char i,dataIn;

   ALTERA_CLOCK_LOW;		  	 // have clock low
   dataIn = 0;			  	 // reset the data register
 
   for (i = 0;i < 8;i++) 			 // BIT_COUNTER = 8 
   {
      ALTERA_CLOCK_HIGH; 		// CLOCK HIGH
   	  ALTERA_CLOCK_LOW;	 		// CLOCK LOW
  
      dataIn = dataIn << 1;	 // left shift 1 place
  
      if ((DATA_READ2) == 0) 
  	     dataIn &= ~0x01;	  	 // read 0 for data
      else
  	     dataIn |= 0x01;	  	 // read 1 for data
   }
    
   return dataIn;
}
/*******************************/

/**
 * This information is to turn on the Audio1 led.
 * In one group demux mode - data1 = AES1 CHA, data2 = AES1 CHB.
 * In two group demux mode - data1 = AES1, data2 = AES2.
 * Audio1_MASK and Audio2_MASK are used to isolate the bits containing
 * the audio lock information.
 * if format is SD compare ALTERA1, ALTERA1.
 * if format is HD check PORTB,6 ALTERA14
 * e.g. AUDIO1 = Audio1_Detect(ALTERA1, ALTERA2, hd_sd);
 */
unsigned char audio1Detect(unsigned char data1, unsigned char data2, unsigned char format)
{
   unsigned char i;
 	 
   if (format == SD)
   {
      if ((((data1 & AUDIO_MASK) != 0) || ((data2 & AUDIO_MASK) != 0)) && (cd != 0))
 	     i = 1;		   	  // a valid AES signal is available
 	  else
         i = 0; 	 	   	  // audio1 is not present or invalid
   }
 
   else if (format == HD)
   {
      if (((altera14 & BIT7) != NO) && (cd != 0))
	     i = 1;		   // a valid AES signal is available
	  else
	     i = 0;		   // audio is not present or invalid
   }
   
   return i;
}
/*******************************/
  
/**
 * data = the current status of the REGISTER that contains the ALIGNMENT DATA
 * ALIGNMENT_MASK = allows to isolate the data to be compared with ALIGNMENT DATA
 * returns the 1 if data is correct, 0 if incorrect
 * e.g. ERROR=ALIGNMENT_CHECK(ALTERA1);
 */
unsigned char alignmentCheck(unsigned char data)
{
   unsigned char i = 1;
 
   if ((data & ALIGNMENT_MASK) != ALIGNED_DATA)
      i = 0; 	 				 // an error has occurred
	
   return i;
}
/*******************************/

/**
 *
 */
void translateError2(unsigned char data)
{
   data = invertData(data);  // invert data to debounce it errors
   data = ERROR2_MASK & data; // isolate error2,1
	 
   if ((data) == 0)
   {
      switch2 = 1;	   // ERROR is not present
      switch2Counter = 0; // reset counter
      release2 = 0;   // reset error status
   }
   else
   {
      if (switch2 == 1)	// ERROR is present
	     release2 = 1;
   }
}
/*******************************/

/**
 * Change 1 to 0 and 0 to 1 bit by bit
 */
unsigned char invertData(unsigned char data)
{
   unsigned char i;
 
   i = data ^ 0xFF;   //invert data
   return i;
}  
/*******************************/

/**
 *
 */
void debounceError2(void)
{
   if (release2 == 1)
   {
      if (switch2Counter < SWITCH1_DEBOUNCE)
	     ++switch2Counter;
	  else
	  {
	     switch2Counter = 0;
		 release2 = 0;
		 switch2 = 0;
	  }
   }
}
/*******************************/

/**
 * This routine debounces the ALIGNMENT CHECK reception 0xA0. If it
 * do not receive the correct data on numerous occasions 
 * thus becoming unstable than the altera is considered 
 * not to be functioning and must be re_configured.
 */
void processAlignmentCheck(void)
{
   if ((reset2 == 0) && (switch2 == 0))
   {
      reset2 = 1;			  	   	 //ALTERA HAS BEEN RESET
	  error2Counter = 0;			 //reset counter
   }
   else if ((reset2 == 1) && (switch2 == 0))
   {
      // if the altera never aligns re-configure
	  if (error2Counter == ERROR2_DEBOUNCE)
	     reset2 = 0;
	  else 
		 error2Counter++;  //increment counter
   }
   else if ((reset2 == 1) && (switch2 == 1))
   {
      // Do not hold altera in RESET with altera10
	  // if switch2 = 1, then 0xA0 has been received in ALTERA6 byte
	  reset2 = 0;			 //ALTERA HAS BEEN (RE-)ALIGNED
   }
}	
/*******************************/

/**
 * This routine is used to compare the sample count of CHA and CHB from
 * AES1.  If the difference between CHA and CHB are greater than the
 * COUNT_DIFFERENCE_MAX than send the information to the RESET_VECTOR.
 */
unsigned char compareAudio1Audio2(void)
{
   unsigned char i, result;
   unsigned char sampleCount1, sampleCount2;
 
   sampleCount1 = sampleCount(audio1, altera1);	//get the sample count for audio1
   sampleCount2 = sampleCount(audio1, altera2); //get the sample count for audio2
 
   // if the result is 0xFF than no audio detected, else the result is the difference
   result = sampleCompare(cd, sampleCount1, sampleCount2);
   if (result > COUNT_DIFFERENCE_MAX)
      i = 0;	  // if the result is greater than DIFFERENCE_MAX than error
   else
 	  i = 1;	  // NO ERROR
	
   return i;
}
/*******************************/

/**
 * This routine is used to compare the sample count of CHA and CHB from
 * AES2.  If the difference between CHA and CHB are greater than the
 * COUNT_DIFFERENCE_MAX than send the information to the RESET_VECTOR.
 */
unsigned char compareAudio3Audio4(void)
{
   unsigned char i, result;
   unsigned char sampleCount3, sampleCount4;
 
   sampleCount3 = sampleCount(audio2, altera3);	//get the sample count for audio3
   sampleCount4 = sampleCount(audio2, altera4); //get the sample count for audio4
 
   // if the result is 0xFF than no audio detected, else the result is the difference
   result = sampleCompare(cd, sampleCount3, sampleCount4);
   if (result > COUNT_DIFFERENCE_MAX)
      i = 0;	  // if the result is greater than DIFFERENCE_MAX than error
   else
 	  i = 1;	  // NO ERROR
	
   return i;
}
/*******************************/

/**
 * This routine isolates the data thats has the number of samples counted
 * data1 = audio lock information.
 * data2 = register that contains the audio samples information
 * COUNT_MASK = isolates the information with the audio samples
 * Only count the samples if audio is locked otherwise it is 0.
 * e.g. sample_count1 = SAMPLE_COUNT(AUDIO1, ALTERA1);
 */
unsigned char sampleCount(unsigned char data1, unsigned char data2)
{
   unsigned char i = 0;
 
   if (data1 != 0) 				// ONLY CHECK IF AUDIO IS DETECTED
   {
      i = data2 & COUNT_MASK;		// FIND THE SAMPLE COUNT - BIT 7 IS THE AUDIO DETECT
   }
	
   return i;
}
/*******************************/
 
/**
 * This routine compares the sample counts of audio1(CHA) and audio2(CHB).
 * If the condition register is not 0, than calculate the difference between
 * audio1 and audio2.  If condition = 1, than do calculation, otherwise the
 * result is 0.
 * e.g. result = SAMPLE_COMPARE(CD, sample_count1, sample_count2);
 */
unsigned char sampleCompare(unsigned char condition, unsigned char data1, unsigned char data2)
{
   signed char i;
 
   i = data1 - data2;			// compare the two numbers

   if (condition != 0)
   {
      if (i < 0)	
	     i = data2 - data1;
   }
   else if (condition == 0)
      i = 0;			//data in not applicable
   else
 	  i = 0xFF;
	 				
   return i;
}  
/*******************************/

/**
 *
 */
void translateError3(unsigned char data)
{
   data = invertData(data);  // invert data to debounce it errors
   data = ERROR3_MASK & data; // isolate error3,1
	 
   if ((data) == 0)
   {
      switch3 = 1;	   // ERROR is not present
	  switch3Counter = 0; // reset counter
	  release3 = 0;   // reset error status
   }
   else
   {
      if (switch3 == 1)	// ERROR is present
	     release3 = 1;
   }
}
/*******************************/

/**
 *
 */
void debounceError3(void)
{
   if (release3 == 1)
   {
      if (switch3Counter < SWITCH1_DEBOUNCE)
	     ++switch3Counter;
	  else
	  {
	     switch3Counter = 0;
		 release3 = 0;
		 switch3 = 0;
	  }
   }
}
/*******************************/

/**
 * This routine debounces the SAMPLE COUNT COMPARE. If the difference
 * remains too great for many reads than send the data to the RESET_VECTOR
 */
void processSample12Compare(void)
{
   if ((reset3 == 0) && (switch3 == 0))
   {
      // Hold altera in RESET with altera10
	  // switch3 = 0, then sample compare is difference is
	  // too large
	  reset3 = 1;			  	   	 //ALTERA HAS BEEN RESET
	  error3Counter = 0;			 //reset counter
	  error3 = 0;		  				 //ERROR HAS OCCURRED
   }
   else if ((reset3 == 1) && (switch3 == 0))
   {
      // if the difference is still too large reset again
	  if (error3Counter == ERROR3_DEBOUNCE)
	     reset3 = 0;
	  else 
	  	 error3Counter++;  //increment counter
   }
   else if ((reset3 == 1) && (switch3 == 1))
   {
      // Do not hold altera in RESET with altera10
	  // if switch3 = 1, and the difference is within tolerance
	  reset3 = 0;			//ALTERA is within tolerance
	  error3 = 1;			//ERROR HAS NOT OCCURRED
   }
}
/*******************************/

/**
 *
 */
void translateError4(unsigned char data)
{
   data = invertData(data);  // invert data to debounce it errors
   data = ERROR4_MASK & data; // isolate error3,1
	 
   if ((data) == 0)
   {
      switch4 = 1;	   // ERROR is not present
	  switch4Counter = 0; // reset counter
	  release4 = 0;   // reset error status
   }
   else
   {
      if (switch4 == 1)	// ERROR is present
	     release4 = 1;
   }
}
/*******************************/

/**
 *
 */
void debounceError4(void)
{
   if (release4 == 1)
   {
      if (switch4Counter < SWITCH1_DEBOUNCE)
	     ++switch4Counter;
	  else
	  {
	     switch4Counter = 0;
		 release4 = 0;
		 switch4 = 0;
	  }
   }
}
/*******************************/

/**
 * This routine debounces the SAMPLE COUNT COMPARE. If the difference
 * remains too great for many reads than send the data to the RESET_VECTOR
 */
void processSample34Compare(void)
{
   if ((reset4 == 0) && (switch4 == 0))
   {
      // Hold altera in RESET with altera10
	  // switch3 = 0, then sample compare is difference is
	  // too large
	  reset4 = 1;			  	   	 //ALTERA HAS BEEN RESET
 	  error4Counter = 0;			 //reset counter
  	  error4 = 0;		  				 // ERROR HAS OCCURRED
   }
   else if ((reset4 == 1) && (switch4 == 0))
   {
      // if the difference is still too large reset again
	  if (error4Counter == ERROR4_DEBOUNCE)
	     reset4 = 0;
	  else 
	 	 error4Counter++;  //increment counter
   }
   else if ((reset4 == 1) && (switch4 == 1))
   {
      // Do not hold altera in RESET with altera10
	  // if switch4 = 1, and the difference is within tolerance
	  reset4 = 0;			 //ALTERA is within tolerance
	  error4 = 1;			 // ERROR HAS NOT OCCURRED
   }
}		
/*******************************/

/**
 * This routine is used to compare the sample count of CHA and CHB from
 * AES1.  If the difference between CHA and CHB are greater than the
 * COUNT_DIFFERENCE_MAX than send the information to the RESET_VECTOR.
 */
unsigned char compareAudio5Audio6(void)
{
   unsigned char i, result;
   unsigned char sampleCount1, sampleCount2;
 
   sampleCount1 = sampleCount(audio3, altera7);	//get the sample count for audio1
   sampleCount2 = sampleCount(audio3, altera8); //get the sample count for audio2
 
   // if the result is 0xFF than no audio detected, else the result is the difference
   result = sampleCompare(cd, sampleCount1, sampleCount2);
   if (result > COUNT_DIFFERENCE_MAX)
      i = 0;	  // if the result is greater than DIFFERENCE_MAX than error
   else
 	  i = 1;	  // NO ERROR
	
   return i;
}
/*******************************/

/**
 *
 */
void translateError2_3(unsigned char data)
{
   data = invertData(data);  // invert data to debounce it errors
   data = ERROR3_MASK & data; // isolate error3,1
	 
   if ((data) == 0)
   {
      switch2_3 = 1;	   // ERROR is not present
	  switch2_3Counter = 0; // reset counter
	  release2_3 = 0;   // reset error status
   }
   else
   {
      if (switch2_3 == 1)	// ERROR is present
	     release2_3 = 1;
   }
}
/*******************************/

/**
 *
 */
void debounceError2_3(void)
{
   if (release2_3 == 1)
   {
      if (switch2_3Counter < SWITCH1_DEBOUNCE)
	     ++switch2_3Counter;
	  else
	  {
	     switch2_3Counter = 0;
		 release2_3 = 0;
		 switch2_3 = 0;
	  }
   }
}
/*******************************/

/**
 * This routine debounces the SAMPLE COUNT COMPARE. If the difference
 * remains too great for many reads than send the data to the RESET_VECTOR
 */
void processSample56Compare(void)
{
   if ((reset2_3 == 0) && (switch2_3 == 0))
   {
      // Hold altera in RESET with altera10
	  // switch3 = 0, then sample compare is difference is
	  // too large
 	  reset2_3 = 1;			  	   	 //ALTERA HAS BEEN RESET
	  error2_3Counter = 0;			 //reset counter
	  error2_3 = 0;		  				 //ERROR HAS OCCURRED
   }
   else if ((reset2_3 == 1) && (switch2_3 == 0))
   {
      // if the difference is still too large reset again
	  if (error2_3Counter == ERROR3_DEBOUNCE)
	     reset2_3 = 0;
	  else 
	 	 error2_3Counter++;  //increment counter
   }
   else if ((reset2_3 == 1) && (switch2_3 == 1))
   {
      // Do not hold altera in RESET with altera10
	  // if switch3 = 1, and the difference is within tolerance
	  reset2_3 = 0;			//ALTERA is within tolerance
	  error2_3 = 1;			//ERROR HAS NOT OCCURRED
   }
}
/*******************************/

/**
 * This routine is used to compare the sample count of CHA and CHB from
 * AES2.  If the difference between CHA and CHB are greater than the
 * COUNT_DIFFERENCE_MAX than send the information to the RESET_VECTOR.
 */
unsigned char compareAudio7Audio8(void)
{
   unsigned char i, result;
   unsigned char sampleCount3, sampleCount4;
 
   sampleCount3 = sampleCount(audio4, altera9);	//get the sample count for audio3
   sampleCount4 = sampleCount(audio4, altera10); //get the sample count for audio4
 
   // if the result is 0xFF than no audio detected, else the result is the difference
   result = sampleCompare(cd, sampleCount3, sampleCount4);
   if (result > COUNT_DIFFERENCE_MAX)
      i = 0;	  // if the result is greater than DIFFERENCE_MAX than error
   else
 	  i = 1;	  // NO ERROR
	
   return i;
}
/*******************************/

/**
 *
 */
void translateError2_4(unsigned char data)
{
   data = invertData(data);  // invert data to debounce it errors
   data = ERROR4_MASK & data; // isolate error3,1
	 
   if ((data) == 0)
   {
      switch2_4 = 1;	   // ERROR is not present
	  switch2_4Counter = 0; // reset counter
   	  release2_4 = 0;   // reset error status
   }
   else
   {
      if (switch2_4 == 1)	// ERROR is present
	     release2_4 = 1;
   }
}
/*******************************/

/**
 *
 */
void debounceError2_4(void)
{
   if (release2_4 == 1)
   {
      if (switch2_4Counter < SWITCH1_DEBOUNCE)
	     ++switch2_4Counter;
	  else
	  {
	     switch2_4Counter = 0;
		 release2_4 = 0;
		 switch2_4 = 0;
	  }
   }
}
/*******************************/

/**
 * This routine debounces the SAMPLE COUNT COMPARE. If the difference
 * remains too great for many reads than send the data to the RESET_VECTOR
 */
void processSample78Compare(void)
{
   if ((reset2_4 == 0) && (switch2_4 == 0))
   {
      // Hold altera in RESET with altera10
	  // switch3 = 0, then sample compare is difference is
	  // too large
 	  reset2_4 = 1;			  	   	 //ALTERA HAS BEEN RESET
	  error2_4Counter = 0;			 //reset counter
	  error2_4 = 0;		  				 // ERROR HAS OCCURRED
   }
   else if ((reset2_4 == 1) && (switch2_4 == 0))
   {
      // if the difference is still too large reset again
	  if (error2_4Counter == ERROR4_DEBOUNCE)
	     reset2_4 = 0;
	  else 
	 	 error2_4Counter++;  //increment counter
   }
   else if ((reset2_4 == 1) && (switch2_4 == 1))
   {
      // Do not hold altera in RESET with altera10
	  // if switch4 = 1, and the difference is within tolerance
	  reset2_4 = 0;			 //ALTERA is within tolerance
	  error2_4 = 1;			 // ERROR HAS NOT OCCURRED
   }
}		
/*******************************/

/**
 * This routine debounces the ALIGNMENT CHECK reception 0xA0. If it
 * do not receive the correct data on numerous occasions 
 * thus becoming unstable than the altera is considered 
 * not to be functioning and must be re_configured. 
 */
void processGroupCompare1(void)
{
   unsigned char temp;
	
   temp = ((audioSelect1 & (BIT2 | BIT1)) >> 1);
	
   if (temp != previousGroupSel1)
      error5 = 0;			  	   	 //ALTERA HAS BEEN RESET
   else
	  error5 = 1;			 		 //ALTERA HAS BEEN (RE-)ALIGNED

	previousGroupSel1 = temp;
			 
}
/*******************************/

/**
 * This routine debounces the ALIGNMENT CHECK reception 0xA0. If it
 * do not receive the correct data on numerous occasions 
 * thus becoming unstable than the altera is considered 
 * not to be functioning and must be re_configured.
 */
void processHdSdCompare(void)
{
   unsigned char temp;
	
   if (sd_hd != previousSdHd)
   {
      error6 = 0;			  	   	 //ALTERA HAS BEEN RESET
	  error2_6 = 0;
   }
   else
   {
      error6 = 1;			 		 //ALTERA HAS BEEN (RE-)ALIGNED
	  error2_6 = 1;
   }

   previousSdHd = sd_hd;
}	
/*******************************/

/**
 *
 */
unsigned char translateResetVector(unsigned char err1, unsigned char err2, unsigned char err3, unsigned char err4, unsigned char err5, unsigned char err6)
{
   unsigned char data;
 
   data = 0x0F;
 
   if (err1 == 0)				   //error has occurred if error1=0
      data &= ~BIT0;
   if (err2 == 0)				   //error has occurred if error2=0
      data &= ~BIT1;
   if (err3 == 0)				   //error has occurred if error3=0
	  data &= ~BIT2;
   if (err4 == 0)				   //error has occurred if error4=0
      data &= ~BIT3;

   if ((err5 == 0) || (err6 == 0) || (cd == 0))
   {
      data &= ~BIT4;
	  resetEnable = YES;
	  resetCounter = 255;
   }
   else if ((resetEnable == YES) && (resetCounter != 0))
   {
      resetCounter--;
   }
   else
   {
      data |= BIT4;
	  resetEnable = NO;
   }
	
   return data;
}
/*******************************/

/**
 *
 */
void processGroupCompare2(void)
{
   unsigned char temp1;
	
   temp1 = ((audioSelect1 & (BIT2 | BIT1)) >> 1);

   if (temp1 != previousGroupSel2)
      error2_5 = 0;			  	   	 //ALTERA HAS BEEN RESET
   else
	  error2_5 = 1;			 		 //ALTERA HAS BEEN (RE-)ALIGNED
	
   previousGroupSel2 = temp1;
}	
/*******************************/

/**
 *
 */
unsigned char translateResetVector1(unsigned char err1, unsigned char err2, unsigned char err3, unsigned char err4, unsigned char err5, unsigned char err6)
{
   unsigned char data;
 
   data = 0x0F;
 
   if (err1 == 0)				   //error has occurred if error1=0
      data &= ~BIT0;
   if (err2 == 0)				   //error has occurred if error2=0
	  data &= ~BIT1;
   if (err3 == 0)				   //error has occurred if error3=0
 	  data &= ~BIT2;
   if (err4 == 0)				   //error has occurred if error4=0
	  data &= ~BIT3;

   if ((err5 == 0) || (err6 == 0) || (cd == 0))
   {
      data &= ~BIT4;
	  resetEnable1 = YES;
	  resetCounter1 = 255;
   }
   else if ((resetEnable1 == YES) && (resetCounter1 != 0))
   {
      resetCounter1--;
   }
   else
   {
      data |= BIT4;
	  resetEnable1 = NO;
   }
	
   return data;
}
/*******************************/

//UART0 initialize
// desired baud rate: 9600
// actual: baud rate:9600 (0.0%)
// char size: 8 bit
// parity: Disabled
void uart0_init(void)
{
   UCSR0B = 0x00; //disable while setting baud rate
   UCSR0A = 0x00;
   UCSR0C = 0x06;
   UBRR0L = 0x1F; //set baud rate lo
   UBRR0H = 0x00; //set baud rate hi
   UCSR0B = 0x98;
}

#pragma interrupt_handler uart0_rx_isr:19
void uart0_rx_isr(void)
{
   unsigned char temp = 0;
 
   *uart0Pntr++=UDR0;
 
   if (uart0Pntr == &uart0Rx[sizeof(uart0Rx) + 1])
   {
      uart0Pntr = &uart0Rx[0];
	  process_uart();
   }
				
   if ((UCSR0A & 0x20) != 0)
   {
      if (sd_hd != 0)  //SD
	  {
	     temp = 0x70;
	   
	     if ((audio1 == NO) && (audio2 == NO) && (audio3 == NO) && (audio4 == NO))
	  	    temp |= BIT0;

	     if (cd == 0)
	   	    temp |= BIT1;
		  	  
	     UDR0 = temp;
      }
	  else  //HD
	  {
	     temp = 0x30;
	   	 
	     if (cd == 0)
	   	    temp |= BIT1;
		  	
	     UDR0 = temp;//respond all lock for now...
      }
   }					
 //uart has received a character in UDR
}
/**********************************************************************/
//process uart buffer
void process_uart(void)
{
   unsigned char *procPntr = &uart0Rx[0];

   while (procPntr != &uart0Rx[sizeof(uart0Rx) + 1])
   {
      if (*procPntr == 0x88)
   	     UDR0 = 0xE0;  		   //demux is present, power up test 
				
	  else if ((*procPntr & 0x80) != 0)
	  {
		 groupSel = (*procPntr & (BIT2 | BIT1 | BIT0));

		 audioSelect1 = groupSel & (BIT2 | BIT1);  // raw audio selector
		 audioSelect2 = audioSelect1 + 2;
      }
	  *procPntr++ = 0;
   }
}

