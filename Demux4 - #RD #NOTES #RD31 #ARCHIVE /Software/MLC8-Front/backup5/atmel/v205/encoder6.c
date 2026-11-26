#include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
#include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.
#include <eeprom.h>		//The EEPROM read and write functions

#define SWITCH6_DEBOUNCE   	  	255
#define ENCODER_COUNTER	   	    20
#define FINE_THRESHOLD	   	    10
#define ENCODER_MAX		   	    254

#define UP				   	    1
#define DOWN			   	    2

unsigned int switch6;	  	  		// these hold the status of the encoder switches
unsigned char encoder6_data;	// these hold the status of all encoder I/O
unsigned char shaft_encoder6;  // these hold the status of the encoder shaft
signed char encoder_action6; // these hold the appropriate action as a result of the shaft encoder
unsigned char encoder_state6 = 0; // these hold the state machine status of the shaft encoder
unsigned char release6, switch6_counter;
unsigned char encoder_state6_hold_up = 13, encoder_state6_hold_down = 30;
extern unsigned char ch6_mute;
extern unsigned char mute6_rotations;


#define NO							0
#define YES							1

/*****************************************************************/
unsigned char READ_ENCODER6(void)
{
	 unsigned char i;
	 
	 /* Read Portc pins */

	 i = PINA;
	 
	 return i;
}	 
/**************************************************************/
void DEBOUNCE_ENCODER6(void)
{
 if (release6 == 1){
 	if (switch6_counter < SWITCH6_DEBOUNCE)
	   ++switch6_counter;
	else{
		switch6_counter = 0;
		release6 = 0;
		switch6 = 0;
		}
	}
}
/****************************************************************/
unsigned char READ_SHAFT_ENCODER6(void)
{
	 unsigned char i;
	 
	 /* Read Portf pins */

	 i = PINC;
	 
	 return i;
}	
/**************************************************************/
void TRANSLATE_SHAFT_ENCODER6(unsigned char encoder6)
{
	 switch (encoder6 & 0x03){
	 	case 0:
	 		 shaft_encoder6 = 0;	   // encoder6 switch is pressed
			 break;
	 	case 1:
	 		 shaft_encoder6 = 2;
			 break;
	 	case 2:
	 		 shaft_encoder6 = 1;
			 break;
	 	default:
	 		 shaft_encoder6 = 3;
		}	
}
/***************************************************************/
void PROCESS_SHAFT_ENCODER6(unsigned char shaft)
{
	// i is the state machine status 
	 
	 switch (encoder_state6+shaft){
	 case 0:
	 	  encoder_state6 = 0;
		  break;
	 case 1:
	 	  encoder_state6 = 20;
		  break;
	 case 2: 
	 	  //encoder_state6 = 8;
		  //encoder_action6 = 1;
		  
		  if (ch6_mute == YES){
		  	 if ((encoder_state6+shaft) == encoder_state6_hold_up){
			 	mute6_rotations--;
				if (mute6_rotations == 0)
				   encoder_action6 = 1;
				}
			 }
		  else{
		  	  encoder_state6_hold_up = 2;
			  encoder_action6 = 1;
			  }
		  
		  encoder_state6 = 8;
		  break;
	 case 3:
	 	  encoder_state6 = 0;
		  break;


	 case 4:
	 	  //encoder_action6 = 1;
		  //encoder_state6 = 0;
		  
		  if (ch6_mute == YES){
		  	 if ((encoder_state6+shaft) == encoder_state6_hold_up){
			 	mute6_rotations--;
				if (mute6_rotations == 0)
				   encoder_action6 = 1;
				}
			 }
		  else{
		  	  encoder_state6_hold_up = 4;
			  encoder_action6 = 1;
			  }
		  
		  encoder_state6 = 0;
		  break;
	 case 5:
	 	  encoder_state6 = 4;
		  break;
	 case 6:
	 	  encoder_state6 = 4;
		  break;
	 case 7:
	 	  encoder_state6 = 28;
		  break;


	 case 8:
	 	  encoder_state6 = 16;
		  break;
	 case 9:
	 	  encoder_state6 = 8;
		  break;
	 case 10:
	 	  encoder_state6 = 8;
		  break;
	 case 11:
	 	  //encoder_action6 = 1;
		  //encoder_state6 = 12;
		  
		  if (ch6_mute == YES){
		  	 if ((encoder_state6+shaft) == encoder_state6_hold_up){
			 	mute6_rotations--;
				if (mute6_rotations == 0)
				   encoder_action6 = 1;
				}
			 }
		  else{
		  	  encoder_state6_hold_up = 11;
			  encoder_action6 = 1;
			  }
		  
		  encoder_state6 = 12;
		  break;


	 case 12:
	 	  encoder_state6 = 12;
		  break;
	 case 13:
	 	  //encoder_action6 = 1;
		  //encoder_state6 = 4;
		  
		  if (ch6_mute == YES){
		  	 if ((encoder_state6+shaft) == encoder_state6_hold_up){
			 	mute6_rotations--;
				if (mute6_rotations == 0)
				   encoder_action6 = 1;
				}
			 }
		  else{
		  	  encoder_state6_hold_up = 13;
			  encoder_action6 = 1;
			  }
		  
		  encoder_state6 = 4;
		  break;
	 case 14:
	 	  encoder_state6 = 24;
		  break;
	 case 15:
	 	  encoder_state6 = 12;
		  break;


	 case 16:
	 	  encoder_state6 = 16;
		  break;
	 case 17:
	 	  //encoder_state6 = 20;
		  //encoder_action6 = 2;
		  
		  if (ch6_mute == YES){
		  	 if ((encoder_state6+shaft) == encoder_state6_hold_down){
			 	mute6_rotations--;
				if (mute6_rotations == 0)
				   encoder_action6 = 2;
				}
			 }
		  else{
		  	  encoder_state6_hold_down = 17;
			  encoder_action6 = 2;
			  }
		  
		  encoder_state6 = 20;
		  break;
	 case 18:
	 	  encoder_state6 = 8;
		  break;
	 case 19:
	 	  encoder_state6 = 16;
		  break;


	 case 20:
	 	  encoder_state6 = 0;
		  break;
	 case 21:
	 	  encoder_state6 = 20;
		  break;
	 case 22:
	 	  encoder_state6 = 20;
		  break;
	 case 23:
	 	  //encoder_action6 = 2;
		  //encoder_state6 = 28;
		  
		  if (ch6_mute == YES){
		  	 if ((encoder_state6+shaft) == encoder_state6_hold_down){
			 	mute6_rotations--;
				if (mute6_rotations == 0)
				   encoder_action6 = 2;
				}
			 }
		  else{
		  	  encoder_state6_hold_down = 23;
			  encoder_action6 = 2;
			  }
		  
		  encoder_state6 = 28;
		  break;


	 case 24:
	 	  //encoder_action6 = 2;
		  //encoder_state6 = 16;
		  
		  if (ch6_mute == YES){
		  	 if ((encoder_state6+shaft) == encoder_state6_hold_down){
			 	mute6_rotations--;
				if (mute6_rotations == 0)
				   encoder_action6 = 2;
				}
			 }
		  else{
		  	  encoder_state6_hold_down = 24;
			  encoder_action6 = 2;
			  }
		  
		  encoder_state6 = 16;
		  break;
	 case 25:
	 	  encoder_state6 = 24;
		  break;
	 case 26:
	 	  encoder_state6 = 24;
		  break;
	 case 27:
	 	  encoder_state6 = 12;
		  break;


	 case 28:
	 	  encoder_state6 = 28;
		  break;
	 case 29:
	 	  encoder_state6 = 4;
		  break;
	 case 30:
	 	  //encoder_action6 = 2;
		  //encoder_state6 = 24;
		  
		  if (ch6_mute == YES){
		  	 if ((encoder_state6+shaft) == encoder_state6_hold_down){
			 	mute6_rotations--;
				if (mute6_rotations == 0)
				   encoder_action6 = 2;
				}
			 }
		  else{
		  	  encoder_state6_hold_down = 30;
			  encoder_action6 = 2;
			  }
		  
		  encoder_state6 = 24;
		  break;
	 default:
	 	  encoder_state6 = 28;
	}
}
