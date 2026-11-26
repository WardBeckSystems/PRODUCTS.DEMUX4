#include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
#include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.
#include <eeprom.h>		//The EEPROM read and write functions

#define SWITCH5_DEBOUNCE   	  	255
#define ENCODER_COUNTER	   	    20
#define FINE_THRESHOLD	   	    10
#define ENCODER_MAX		   	    254

#define UP				   	    1
#define DOWN			   	    2

unsigned int switch5;	  	  		// these hold the status of the encoder switches
unsigned char encoder5_data;	// these hold the status of all encoder I/O
unsigned char shaft_encoder5;  // these hold the status of the encoder shaft
signed char encoder_action5; // these hold the appropriate action as a result of the shaft encoder
unsigned char encoder_state5 = 0; // these hold the state machine status of the shaft encoder
unsigned char release5, switch5_counter;
unsigned char encoder_state5_hold_up = 13, encoder_state5_hold_down = 30;
extern unsigned char ch5_mute;
extern unsigned char mute5_rotations;


#define NO							0
#define YES							1

/*****************************************************************/
unsigned char READ_ENCODER5(void)
{
	 unsigned char i;
	 
	 /* Read Portc pins */

	 i = PINA;
	 
	 return i;
}	 
/**************************************************************/
void DEBOUNCE_ENCODER5(void)
{
 if (release5 == 1){
 	if (switch5_counter < SWITCH5_DEBOUNCE)
	   ++switch5_counter;
	else{
		switch5_counter = 0;
		release5 = 0;
		switch5 = 0;
		}
	}
}
/****************************************************************/
unsigned char READ_SHAFT_ENCODER5(void)
{
	 unsigned char i;
	 
	 /* Read Portf pins */

	 i = PING;
	 
	 return i;
}	
/**************************************************************/
void TRANSLATE_SHAFT_ENCODER5(unsigned char encoder5)
{
	 switch (encoder5 & 0x03){
	 	case 0:
	 		 shaft_encoder5 = 0;	   // encoder5 switch is pressed
			 break;
	 	case 1:
	 		 shaft_encoder5 = 2;
			 break;
	 	case 2:
	 		 shaft_encoder5 = 1;
			 break;
	 	default:
	 		 shaft_encoder5 = 3;
		}	
}
/***************************************************************/
void PROCESS_SHAFT_ENCODER5(unsigned char shaft)
{
	// i is the state machine status 
	 
	 switch (encoder_state5+shaft){
	 case 0:
	 	  encoder_state5 = 0;
		  break;
	 case 1:
	 	  encoder_state5 = 20;
		  break;
	 case 2: 
	 	  //encoder_state5 = 8;
		  //encoder_action5 = 1;
		  
		  if (ch5_mute == YES){
		  	 if ((encoder_state5+shaft) == encoder_state5_hold_up){
			 	mute5_rotations--;
				if (mute5_rotations == 0)
				   encoder_action5 = 1;
				}
			 }
		  else{
		  	  encoder_state5_hold_up = 2;
			  encoder_action5 = 1;
			  }
		  
		  encoder_state5 = 8;
		  break;
	 case 3:
	 	  encoder_state5 = 0;
		  break;


	 case 4:
	 	  //encoder_action5 = 1;
		  //encoder_state5 = 0;
		  
		  if (ch5_mute == YES){
		  	 if ((encoder_state5+shaft) == encoder_state5_hold_up){
			 	mute5_rotations--;
				if (mute5_rotations == 0)
				   encoder_action5 = 1;
				}
			 }
		  else{
		  	  encoder_state5_hold_up = 4;
			  encoder_action5 = 1;
			  }
		  
		  encoder_state5 = 0;
		  break;
	 case 5:
	 	  encoder_state5 = 4;
		  break;
	 case 6:
	 	  encoder_state5 = 4;
		  break;
	 case 7:
	 	  encoder_state5 = 28;
		  break;


	 case 8:
	 	  encoder_state5 = 16;
		  break;
	 case 9:
	 	  encoder_state5 = 8;
		  break;
	 case 10:
	 	  encoder_state5 = 8;
		  break;
	 case 11:
	 	  //encoder_action5 = 1;
		  //encoder_state5 = 12;
		  
		  if (ch5_mute == YES){
		  	 if ((encoder_state5+shaft) == encoder_state5_hold_up){
			 	mute5_rotations--;
				if (mute5_rotations == 0)
				   encoder_action5 = 1;
				}
			 }
		  else{
		  	  encoder_state5_hold_up = 11;
			  encoder_action5 = 1;
			  }
		  
		  encoder_state5 = 12;
		  break;


	 case 12:
	 	  encoder_state5 = 12;
		  break;
	 case 13:
	 	  //encoder_action5 = 1;
		  //encoder_state5 = 4;
		  
		  if (ch5_mute == YES){
		  	 if ((encoder_state5+shaft) == encoder_state5_hold_up){
			 	mute5_rotations--;
				if (mute5_rotations == 0)
				   encoder_action5 = 1;
				}
			 }
		  else{
		  	  encoder_state5_hold_up = 13;
			  encoder_action5 = 1;
			  }
		  
		  encoder_state5 = 4;
		  break;
	 case 14:
	 	  encoder_state5 = 24;
		  break;
	 case 15:
	 	  encoder_state5 = 12;
		  break;


	 case 16:
	 	  encoder_state5 = 16;
		  break;
	 case 17:
	 	  //encoder_state5 = 20;
		  //encoder_action5 = 2;
		  
		  if (ch5_mute == YES){
		  	 if ((encoder_state5+shaft) == encoder_state5_hold_down){
			 	mute5_rotations--;
				if (mute5_rotations == 0)
				   encoder_action5 = 2;
				}
			 }
		  else{
		  	  encoder_state5_hold_down = 17;
			  encoder_action5 = 2;
			  }
		  
		  encoder_state5 = 20;
		  break;
	 case 18:
	 	  encoder_state5 = 8;
		  break;
	 case 19:
	 	  encoder_state5 = 16;
		  break;


	 case 20:
	 	  encoder_state5 = 0;
		  break;
	 case 21:
	 	  encoder_state5 = 20;
		  break;
	 case 22:
	 	  encoder_state5 = 20;
		  break;
	 case 23:
	 	  //encoder_action5 = 2;
		  //encoder_state5 = 28;
		  
		  if (ch5_mute == YES){
		  	 if ((encoder_state5+shaft) == encoder_state5_hold_down){
			 	mute5_rotations--;
				if (mute5_rotations == 0)
				   encoder_action5 = 2;
				}
			 }
		  else{
		  	  encoder_state5_hold_down = 23;
			  encoder_action5 = 2;
			  }
		  
		  encoder_state5 = 28;
		  break;


	 case 24:
	 	  //encoder_action5 = 2;
		  //encoder_state5 = 16;
		  
		  if (ch5_mute == YES){
		  	 if ((encoder_state5+shaft) == encoder_state5_hold_down){
			 	mute5_rotations--;
				if (mute5_rotations == 0)
				   encoder_action5 = 2;
				}
			 }
		  else{
		  	  encoder_state5_hold_down = 17;
			  encoder_action5 = 2;
			  }
		  
		  encoder_state5 = 16;
		  break;
	 case 25:
	 	  encoder_state5 = 24;
		  break;
	 case 26:
	 	  encoder_state5 = 24;
		  break;
	 case 27:
	 	  encoder_state5 = 12;
		  break;


	 case 28:
	 	  encoder_state5 = 28;
		  break;
	 case 29:
	 	  encoder_state5 = 4;
		  break;
	 case 30:
	 	  //encoder_action5 = 2;
		  //encoder_state5 = 24;
		  
		  if (ch5_mute == YES){
		  	 if ((encoder_state5+shaft) == encoder_state5_hold_down){
			 	mute5_rotations--;
				if (mute5_rotations == 0)
				   encoder_action5 = 2;
				}
			 }
		  else{
		  	  encoder_state5_hold_down = 30;
			  encoder_action5 = 2;
			  }
		  
		  encoder_state5 = 25;
		  break;
	 default:
	 	  encoder_state5 = 28;
	}
}
