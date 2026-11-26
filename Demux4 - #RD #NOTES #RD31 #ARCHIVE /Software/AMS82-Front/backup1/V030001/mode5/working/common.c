#include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
#include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.
#include <eeprom.h>		//The EEPROM read and write functions

#define SWITCH1_DEBOUNCE   		255
#define SWITCH2_DEBOUNCE   	  	255
#define ENCODER_COUNTER	   	    20
#define FINE_THRESHOLD	   	    10
#define ENCODER_MAX		   	    254

#define UP				   	    1
#define DOWN			   	    2

unsigned int switch1, switch2;	  	  		// these hold the status of the encoder switches
unsigned char encoder1_data, encoder2_data;	// these hold the status of all encoder I/O
unsigned char shaft_encoder1, shaft_encoder2;  // these hold the status of the encoder shaft
signed char encoder_action1, encoder_action2; // these hold the appropriate action as a result of the shaft encoder
unsigned char encoder_state1 = 0; // these hold the state machine status of the shaft encoder
unsigned char encoder_state2 = 0, encoder_state2_large = 0, encoder_state2_fine = 0; // these hold the state machine status of the shaft encoder
unsigned char counter = ENCODER_MAX, LARGE_change = 0, FINE_change = UP;	   	  // holds the data pertaining to the encoder counter which allows variance volume changing
unsigned char FINE_counter = 0;		 //holds the data pertaining to how many volumes made in a time frame
unsigned char release1, switch1_counter;
unsigned char release2, switch2_counter;

void SHAFT_ENCODER1(void);
void SWITCH_ENCODER2(void);


/****************************************************************/
/*	This section for initialization and useful subroutines  	*/
/****************************************************************/
void wait_ms(int time)
{
	int i;
	
	while(time){
	 		  for(i=0;i<100;i++)
			  	  WDR();		  // this loop equals one ms
	 		  
			  --time;
			  }
			  
}	 
/*************************************************************/
void wait_us(int time)
{
	int i;
	
	while(time){
	 		  for(i=0;i<=1;i++)
			  	  WDR();		  // this loop equals one us
	 		  
			  --time;
			  }
			  
}	 		
/****************************************************************/
//Watchdog initialisation
// prescale: 16K cycles

void watchdog_init(void)
{
 	 WDR(); 				//this prevents a timeout on enabling
 	 WDTCR = 0x08; 			//WATCHDOG ENABLED - dont forget to issue WDRs
}
/***************************************************************/
/*	This is the section for the EEPROM subroutines			   */
/***************************************************************/
void EEPROM_initialization(void)
{
 // Reset the EEPROM control and data registers
 EEDR = 0;
 EECR = 0;
}
/*************************************************************/
void SAVE_DATA(unsigned char address1, unsigned char data1)
{
 while (EEPROMwrite(address1, data1))
	WDR();
}
/**************************************************************/
void SWITCH_ENCODER1(void)
{
 encoder1_data = READ_ENCODER1();		 //read the encoder pins
 TRANSLATE_ENCODER1(encoder1_data);		 //this routine translates the encoder data
 DEBOUNCE_ENCODER1();					 //this routine debounces the encoder button 1
}
/****************************************************************/
void SHAFT_ENCODER1(void)
{
 encoder1_data = READ_SHAFT_ENCODER1();		 //read the encoder pins
 TRANSLATE_SHAFT_ENCODER1(encoder1_data); //this routine translates the encoder data
 PROCESS_SHAFT_ENCODER1(shaft_encoder1); //this routine processes the shaft encoder data
}

/*****************************************************************/

unsigned char READ_ENCODER1(void)
{
	 unsigned char i;
	 
	 /* Read Portc pins */

	 i = PINE;
	 
	 return i;
}	 
/**************************************************************/
void DEBOUNCE_ENCODER1(void)
{
 if (release1 == 1){
 	if (switch1_counter < SWITCH1_DEBOUNCE)
	   ++switch1_counter;
	else{
		switch1_counter = 0;
		release1 = 0;
		switch1 = 0;
		}
	}
}
/****************************************************************/
unsigned char READ_SHAFT_ENCODER1(void)
{
	 unsigned char i;
	 
	 /* Read Portf pins */

	 i = PINF;
	 
	 return i;
}	
/**************************************************************/
void TRANSLATE_SHAFT_ENCODER1(unsigned char encoder1)
{
	 switch (encoder1 & 0x03){
	 	case 0:
	 		 shaft_encoder1 = 0;	   // encoder1 switch is pressed
			 break;
	 	case 2:
	 		 shaft_encoder1 = 2;
			 break;
	 	case 1:
	 		 shaft_encoder1 = 1;
			 break;
	 	default:
	 		 shaft_encoder1 = 3;
		}	
}
/***************************************************************/
void PROCESS_SHAFT_ENCODER1(unsigned char shaft)
{
	// i is the state machine status 
	 
	 switch (encoder_state1+shaft){
	 case 0:
	 	  encoder_state1 = 0;
		  break;
	 case 1:
	 	  encoder_state1 = 20;
		  break;
	 case 2: 
	 	  encoder_state1 = 8;
		  encoder_action1 = 1;
		  //SIEMENS8_lcd_display(line3);
	   	  break;
	 case 3:
	 	  encoder_state1 = 0;
		  break;


	 case 4:
	 	  encoder_state1 = 0;
		  break;
	 case 5:
	 	  encoder_state1 = 4;
		  break;
	 case 6:
	 	  encoder_state1 = 4;
		  break;
	 case 7:
	 	  encoder_state1 = 28;
		  break;


	 case 8:
	 	  encoder_state1 = 16;
		  break;
	 case 9:
	 	  encoder_state1 = 8;
		  break;
	 case 10:
	 	  encoder_state1 = 8;
		  break;
	 case 11:
	 	  encoder_state1 = 12;
		  break;


	 case 12:
	 	  encoder_state1 = 12;
		  break;
	 case 13:
	 	  encoder_state1 = 4;
		  break;
	 case 14:
	 	  encoder_state1 = 24;
		  break;
	 case 15:
	 	  encoder_state1 = 12;
		  break;


	 case 16:
	 	  encoder_state1 = 16;
		  break;
	 case 17:
	 	  encoder_state1 = 20;
		  encoder_action1 = 2;
		  //SIEMENS8_lcd_display(line1);
	   	  break;
	 case 18:
	 	  encoder_state1 = 8;
		  break;
	 case 19:
	 	  encoder_state1 = 16;
		  break;


	 case 20:
	 	  encoder_state1 = 0;
		  break;
	 case 21:
	 	  encoder_state1 = 20;
		  break;
	 case 22:
	 	  encoder_state1 = 20;
		  break;
	 case 23:
	 	  encoder_state1 = 28;
		  break;


	 case 24:
	 	  encoder_state1 = 16;
		  break;
	 case 25:
	 	  encoder_state1 = 24;
		  break;
	 case 26:
	 	  encoder_state1 = 24;
		  break;
	 case 27:
	 	  encoder_state1 = 12;
		  break;


	 case 28:
	 	  encoder_state1 = 28;
		  break;
	 case 29:
	 	  encoder_state1 = 4;
		  break;
	 case 30:
	 	  encoder_state1 = 24;
		  break;
	 default:
	 	  encoder_state1 = 28;
	}
}
/***** THIS IS THE END OF THE SHAFT ENCODER 1 SUBROUTINES ******/
void SWITCH_ENCODER2(void)
{
 encoder2_data = READ_ENCODER2();		 //read the encoder pins
 TRANSLATE_ENCODER2(encoder2_data);		 //this routine translates the encoder data
 DEBOUNCE_ENCODER2();					 //this routine debounces the encoder button 2
}

/****************************************************************/
unsigned char READ_ENCODER2(void)
{
	 unsigned char i;
	 
	  /* Read Porte pins */

	 i = PINE;
	 
	 return i;
}	
/**************************************************************/
void DEBOUNCE_ENCODER2(void)
{
 if (release2 == 1){
 	if (switch2_counter < SWITCH2_DEBOUNCE)
	   ++switch2_counter;
	else{
		switch2_counter = 0;
		release2 = 0;
		switch2 = 0;
		}
	}
}
/*****************************************************************/
void SHAFT_ENCODER2(void)
{
 encoder2_data = READ_SHAFT_ENCODER2();		 //read the encoder pins
 TRANSLATE_SHAFT_ENCODER2(encoder2_data); //this routine translates the encoder data
 PROCESS_SHAFT_ENCODER2(shaft_encoder2); //this routine processes the shaft encoder data
}
		
/*****************************************************************/
unsigned char READ_SHAFT_ENCODER2(void)
{
	 unsigned char i;
	 
	  /* Read Portd pins */

	 i = PIND;
	 
	 return i;
}	 	
/**************************************************************/
void TRANSLATE_SHAFT_ENCODER2(unsigned char encoder2)
{
	 switch (encoder2 & 0x03){
	 	case 0:
	 		 shaft_encoder2 = 0;	   // encoder2 switch is pressed
			 break;
	 	case 2:
	 		 shaft_encoder2 = 1;
			 break;
	 	case 1:
	 		 shaft_encoder2 = 2;
			 break;
	 	default:
	 		 shaft_encoder2 = 3;
		}	
}		

/***************************************************************/
void PROCESS_SHAFT_ENCODER2(unsigned char shaft)
{
  //if (screen == MIX_GAIN_SCREEN){
	// i is the state machine status 
	 
	 switch (encoder_state2+shaft){
	 case 0:
	 	  encoder_state2 = 0;
		  break;
	 case 1:
	 	  encoder_state2 = 20;
		  break;
	 case 2: 
	 	  encoder_state2 = 8;
		  encoder_action2 = 1;
		  //SIEMENS8_lcd_display(line3);
	   	  break;
	 case 3:
	 	  encoder_state2 = 0;
		  break;


	 case 4:
	 	  encoder_state2 = 0;
		  break;
	 case 5:
	 	  encoder_state2 = 4;
		  break;
	 case 6:
	 	  encoder_state2 = 4;
		  break;
	 case 7:
	 	  encoder_state2 = 28;
		  break;


	 case 8:
	 	  encoder_state2 = 16;
		  break;
	 case 9:
	 	  encoder_state2 = 8;
		  break;
	 case 10:
	 	  encoder_state2 = 8;
		  break;
	 case 11:
	 	  encoder_state2 = 12;
		  break;


	 case 12:
	 	  encoder_state2 = 12;
		  break;
	 case 13:
	 	  encoder_state2 = 4;
		  break;
	 case 14:
	 	  encoder_state2 = 24;
		  break;
	 case 15:
	 	  encoder_state2 = 12;
		  break;


	 case 16:
	 	  encoder_state2 = 16;
		  break;
	 case 17:
	 	  encoder_state2 = 20;
		  encoder_action2 = 2;
		  //SIEMENS8_lcd_display(line1);
	   	  break;
	 case 18:
	 	  encoder_state2 = 8;
		  break;
	 case 19:
	 	  encoder_state2 = 16;
		  break;


	 case 20:
	 	  encoder_state2 = 0;
		  break;
	 case 21:
	 	  encoder_state2 = 20;
		  break;
	 case 22:
	 	  encoder_state2 = 20;
		  break;
	 case 23:
	 	  encoder_state2 = 28;
		  break;


	 case 24:
	 	  encoder_state2 = 16;
		  break;
	 case 25:
	 	  encoder_state2 = 24;
		  break;
	 case 26:
	 	  encoder_state2 = 24;
		  break;
	 case 27:
	 	  encoder_state2 = 12;
		  break;


	 case 28:
	 	  encoder_state2 = 28;
		  break;
	 case 29:
	 	  encoder_state2 = 4;
		  break;
	 case 30:
	 	  encoder_state2 = 24;
		  break;
	 default:
	 	  encoder_state2 = 28;
	}
 encoder_state2_fine = encoder_state2;
 //}
}
/*** THIS IS THE END OF THE SHAFT ENCODER 2 SUBROUTINES ******/
