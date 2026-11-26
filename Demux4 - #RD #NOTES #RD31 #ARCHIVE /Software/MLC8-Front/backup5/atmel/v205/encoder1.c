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

unsigned int switch1;	  	  		// these hold the status of the encoder switches
unsigned char encoder1_data;	// these hold the status of all encoder I/O
unsigned char shaft_encoder1;  // these hold the status of the encoder shaft
signed char encoder_action1; // these hold the appropriate action as a result of the shaft encoder
unsigned char encoder_state1 = 0; // these hold the state machine status of the shaft encoder
unsigned char release1, switch1_counter;
unsigned char encoder_state1_hold_up = 13, encoder_state1_hold_down = 30;
extern unsigned char ch1_mute;
extern unsigned char mute1_rotations;

#define NO							0
#define YES							1

/*****************************************************************/

unsigned char READ_ENCODER1(void)
{
	 unsigned char i;
	 
	 /* Read Portc pins */

	 i = PINA;
	 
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
	 		 shaft_encoder1 = 1;
			 break;
	 	case 1:
	 		 shaft_encoder1 = 2;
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
	 	  //encoder_state1 = 8;
		  //encoder_action1 = 1;
		  
		  if (ch1_mute == YES){
		  	 if ((encoder_state1+shaft) == encoder_state1_hold_up){
			 	mute1_rotations--;
				if (mute1_rotations == 0)
				   encoder_action1 = 1;
				}
			 }
		  else{
		  	  encoder_state1_hold_up = 2;
			  encoder_action1 = 1;
			  }
		  
		  encoder_state1 = 8;
		  break;
	 case 3:
	 	  encoder_state1 = 0;
		  break;


	 case 4:
	 	  //encoder_state1 = 0;
		  //encoder_action1 = 1;
		  if (ch1_mute == YES){
		  	 if ((encoder_state1+shaft) == encoder_state1_hold_up){
			 	mute1_rotations--;
				if (mute1_rotations == 0)
				   encoder_action1 = 1;
				}
			 }
		  else{
		  	  encoder_state1_hold_up = 4;
			  encoder_action1 = 1;
			  }
		  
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
	 	  //encoder_state1 = 12;
		  //encoder_action1 = 1;
		  
		  if (ch1_mute == YES){
		  	 if ((encoder_state1+shaft) == encoder_state1_hold_up){
			 	mute1_rotations--;
				if (mute1_rotations == 0)
				   encoder_action1 = 1;
				}
			 }
		  else{
		  	  encoder_state1_hold_up = 11;
			  encoder_action1 = 1;
			  }
		  
		  encoder_state1 = 12;
		  break;


	 case 12:
	 	  encoder_state1 = 12;
		  break;
	 case 13:
	 	  //encoder_state1 = 4;
		  //encoder_action1 = 1;
		 
		  if (ch1_mute == YES){
		  	 if ((encoder_state1+shaft) == encoder_state1_hold_up){
			 	mute1_rotations--;
				if (mute1_rotations == 0)
				   encoder_action1 = 1;
				}
			 }
		  else{
		  	  encoder_state1_hold_up = 13;
			  encoder_action1 = 1;
			  }
		  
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
	 	  //encoder_state1 = 20;
		  //encoder_action1 = 2;
		  
		  if (ch1_mute == YES){
		  	 if ((encoder_state1+shaft) == encoder_state1_hold_down){
			 	mute1_rotations--;
				if (mute1_rotations == 0)
				   encoder_action1 = 2;
				}
			 }
		  else{
		  	  encoder_state1_hold_down = 17;
			  encoder_action1 = 2;
			  }
		  
		  encoder_state1 = 20;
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
	 	  //encoder_state1 = 28;
		  //encoder_action1 = 2;
		  
		  if (ch1_mute == YES){
		  	 if ((encoder_state1+shaft) == encoder_state1_hold_down){
			 	mute1_rotations--;
				if (mute1_rotations == 0)
				   encoder_action1 = 2;
				}
			 }
		  else{
		  	  encoder_state1_hold_down = 23;
			  encoder_action1 = 2;
			  }
		  
		  encoder_state1 = 28;
		  break;


	 case 24:
	 	  //encoder_state1 = 16;
		  //encoder_action1 = 2;
		  
		  if (ch1_mute == YES){
		  	 if ((encoder_state1+shaft) == encoder_state1_hold_down){
			 	mute1_rotations--;
				if (mute1_rotations == 0)
				   encoder_action1 = 2;
				}
			 }
		  else{
		  	  encoder_state1_hold_down = 24;
			  encoder_action1 = 2;
			  }
		  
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
	 	  //encoder_state1 = 24;
		  //encoder_action1 = 2;
		  
		  if (ch1_mute == YES){
		  	 if ((encoder_state1+shaft) == encoder_state1_hold_down){
			 	mute1_rotations--;
				if (mute1_rotations == 0)
				   encoder_action1 = 2;
				}
			 }
		  else{
		  	  encoder_state1_hold_down = 30;
			  encoder_action1 = 2;
			  }
		  
		  encoder_state1 = 24;
		  break;
	 default:
	 	  encoder_state1 = 28;
	}
}
