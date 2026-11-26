#include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
#include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.
#include <eeprom.h>		//The EEPROM read and write functions

#define SWITCH4_DEBOUNCE   	  	255
#define ENCODER_COUNTER	   	    20
#define FINE_THRESHOLD	   	    10
#define ENCODER_MAX		   	    254

#define UP				   	    1
#define DOWN			   	    2

unsigned int switch4;	  	  		// these hold the status of the encoder switches
unsigned char encoder4_data;	// these hold the status of all encoder I/O
unsigned char shaft_encoder4;  // these hold the status of the encoder shaft
signed char encoder_action4; // these hold the appropriate action as a result of the shaft encoder
unsigned char encoder_state4 = 0; // these hold the state machine status of the shaft encoder
unsigned char release4, switch4_counter;
unsigned char encoder_state4_hold_up = 13, encoder_state4_hold_down = 30;
extern unsigned char ch4_mute;
extern unsigned char mute4_rotations;

#define NO							0
#define YES							1

/*****************************************************************/
unsigned char READ_ENCODER4(void)
{
	 unsigned char i;
	 
	 /* Read Portc pins */

	 i = PINA;
	 
	 return i;
}	 
/**************************************************************/
void DEBOUNCE_ENCODER4(void)
{
 if (release4 == 1){
 	if (switch4_counter < SWITCH4_DEBOUNCE)
	   ++switch4_counter;
	else{
		switch4_counter = 0;
		release4 = 0;
		switch4 = 0;
		}
	}
}
/****************************************************************/
unsigned char READ_SHAFT_ENCODER4(void)
{
	 unsigned char i;
	 
	 /* Read Portf pins */

	 i = PIND;
	 
	 return i;
}	
/**************************************************************/
void TRANSLATE_SHAFT_ENCODER4(unsigned char encoder4)
{
	 switch ((encoder4 & 0xC0) >> 6){
	 	case 0:
	 		 shaft_encoder4 = 0;	   // encoder4 switch is pressed
			 break;
	 	case 1:
	 		 shaft_encoder4 = 2;
			 break;
	 	case 2:
	 		 shaft_encoder4 = 1;
			 break;
	 	default:
	 		 shaft_encoder4 = 3;
		}	
}
/***************************************************************/
void PROCESS_SHAFT_ENCODER4(unsigned char shaft)
{
	// i is the state machine status 
	 
	 switch (encoder_state4+shaft){
	 case 0:
	 	  encoder_state4 = 0;
		  break;
	 case 1:
	 	  encoder_state4 = 20;
		  break;
	 case 2: 
	 	  //encoder_state4 = 8;
		  //encoder_action4 = 1;
		  
		  if (ch4_mute == YES){
		  	 if ((encoder_state4+shaft) == encoder_state4_hold_up){
			 	mute4_rotations--;
				if (mute4_rotations == 0)
				   encoder_action4 = 1;
				}
			 }
		  else{
		  	  encoder_state4_hold_up = 2;
			  encoder_action4 = 1;
			  }
		  
		  encoder_state4 = 8;
		  break;
	 case 3:
	 	  encoder_state4 = 0;
		  break;


	 case 4:
	 	  //encoder_action4 = 1;
		  //encoder_state4 = 0;
		  
		  if (ch4_mute == YES){
		  	 if ((encoder_state4+shaft) == encoder_state4_hold_up){
			 	mute4_rotations--;
				if (mute4_rotations == 0)
				   encoder_action4 = 1;
				}
			 }
		  else{
		  	  encoder_state4_hold_up = 4;
			  encoder_action4 = 1;
			  }
		  
		  encoder_state4 = 0;
		  break;
	 case 5:
	 	  encoder_state4 = 4;
		  break;
	 case 6:
	 	  encoder_state4 = 4;
		  break;
	 case 7:
	 	  encoder_state4 = 28;
		  break;


	 case 8:
	 	  encoder_state4 = 16;
		  break;
	 case 9:
	 	  encoder_state4 = 8;
		  break;
	 case 10:
	 	  encoder_state4 = 8;
		  break;
	 case 11:
	 	  //encoder_action4 = 1;
		  //encoder_state4 = 12;
		  
		  if (ch4_mute == YES){
		  	 if ((encoder_state4+shaft) == encoder_state4_hold_up){
			 	mute4_rotations--;
				if (mute4_rotations == 0)
				   encoder_action4 = 1;
				}
			 }
		  else{
		  	  encoder_state4_hold_up = 11;
			  encoder_action4 = 1;
			  }
		  
		  encoder_state4 = 12;
		  break;


	 case 12:
	 	  encoder_state4 = 12;
		  break;
	 case 13:
	 	  //encoder_action4 = 1;
		  //encoder_state4 = 4;
		  
		  if (ch4_mute == YES){
		  	 if ((encoder_state4+shaft) == encoder_state4_hold_up){
			 	mute4_rotations--;
				if (mute4_rotations == 0)
				   encoder_action4 = 1;
				}
			 }
		  else{
		  	  encoder_state4_hold_up = 13;
			  encoder_action4 = 1;
			  }
		  
		  encoder_state4 = 4;
		  break;
	 case 14:
	 	  encoder_state4 = 24;
		  break;
	 case 15:
	 	  encoder_state4 = 12;
		  break;


	 case 16:
	 	  encoder_state4 = 16;
		  break;
	 case 17:
	 	  //encoder_state4 = 20;
		  //encoder_action4 = 2;
		  
		  if (ch4_mute == YES){
		  	 if ((encoder_state4+shaft) == encoder_state4_hold_down){
			 	mute4_rotations--;
				if (mute4_rotations == 0)
				   encoder_action4 = 2;
				}
			 }
		  else{
		  	  encoder_state4_hold_down = 17;
			  encoder_action4 = 2;
			  }
		  
		  encoder_state4 = 20;
		  break;
	 case 18:
	 	  encoder_state4 = 8;
		  break;
	 case 19:
	 	  encoder_state4 = 16;
		  break;


	 case 20:
	 	  encoder_state4 = 0;
		  break;
	 case 21:
	 	  encoder_state4 = 20;
		  break;
	 case 22:
	 	  encoder_state4 = 20;
		  break;
	 case 23:
	 	  //encoder_action4 = 2;
		  //encoder_state4 = 28;
		  
		  if (ch4_mute == YES){
		  	 if ((encoder_state4+shaft) == encoder_state4_hold_down){
			 	mute4_rotations--;
				if (mute4_rotations == 0)
				   encoder_action4 = 2;
				}
			 }
		  else{
		  	  encoder_state4_hold_down = 23;
			  encoder_action4 = 2;
			  }
		  
		  encoder_state4 = 28;
		  break;


	 case 24:
	 	  //encoder_action4 = 2;
		  //encoder_state4 = 16;
		  
		  if (ch4_mute == YES){
		  	 if ((encoder_state4+shaft) == encoder_state4_hold_down){
			 	mute4_rotations--;
				if (mute4_rotations == 0)
				   encoder_action4 = 2;
				}
			 }
		  else{
		  	  encoder_state4_hold_down = 24;
			  encoder_action4 = 2;
			  }
		  
		  encoder_state4 = 16;
		  break;
	 case 25:
	 	  encoder_state4 = 24;
		  break;
	 case 26:
	 	  encoder_state4 = 24;
		  break;
	 case 27:
	 	  encoder_state4 = 12;
		  break;


	 case 28:
	 	  encoder_state4 = 28;
		  break;
	 case 29:
	 	  encoder_state4 = 4;
		  break;
	 case 30:
	 	  //encoder_action4 = 2;
		  //encoder_state4 = 24;
		  
		  if (ch4_mute == YES){
		  	 if ((encoder_state4+shaft) == encoder_state4_hold_down){
			 	mute4_rotations--;
				if (mute4_rotations == 0)
				   encoder_action4 = 2;
				}
			 }
		  else{
		  	  encoder_state4_hold_down = 30;
			  encoder_action4 = 2;
			  }
		  
		  encoder_state4 = 24;
		  break;
	 default:
	 	  encoder_state4 = 28;
	}
}
