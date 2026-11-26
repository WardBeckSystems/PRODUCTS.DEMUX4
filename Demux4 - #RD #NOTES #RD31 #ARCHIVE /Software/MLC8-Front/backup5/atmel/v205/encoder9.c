#include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
#include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.
#include <eeprom.h>		//The EEPROM read and write functions

#define SWITCH9_DEBOUNCE   	  	255
#define ENCODER_COUNTER	   	    20
#define FINE_THRESHOLD	   	    10
#define ENCODER_MAX		   	    254

#define UP				   	    1
#define DOWN			   	    2

unsigned int switch9;	  	  		// these hold the status of the encoder switches
unsigned char encoder9_data;	// these hold the status of all encoder I/O
unsigned char shaft_encoder9;  // these hold the status of the encoder shaft
signed char encoder_action9; // these hold the appropriate action as a result of the shaft encoder
unsigned char encoder_state9 = 0; // these hold the state machine status of the shaft encoder
unsigned char release9, switch9_counter;
unsigned char encoder_state9_hold_up = 13, encoder_state9_hold_down = 30;
extern unsigned char master_mute;
extern unsigned char mute_rotations;

#define NO							0
#define YES							1

/*****************************************************************/
unsigned char READ_ENCODER9(void)
{
	 unsigned char i;
	 
	 /* Read Portc pins */

	 i = PING;
	 
	 return i;
}	 
/**************************************************************/
void DEBOUNCE_ENCODER9(void)
{
 if (release9 == 1){
 	if (switch9_counter < SWITCH9_DEBOUNCE)
	   ++switch9_counter;
	else{
		switch9_counter = 0;
		release9 = 0;
		switch9 = 0;
		}
	}
}
/****************************************************************/
unsigned char READ_SHAFT_ENCODER9(void)
{
	 unsigned char i;
	 
	 /* Read Portf pins */

	 i = PINC;
	 
	 return i;
}	
/**************************************************************/
void TRANSLATE_SHAFT_ENCODER9(unsigned char encoder9)
{
	 switch ((encoder9 & 0xC0) >> 6){
	 	case 0:
	 		 shaft_encoder9 = 0;	   // encoder9 switch is pressed
			 break;
	 	case 1:
	 		 shaft_encoder9 = 1;
			 break;
	 	case 2:
	 		 shaft_encoder9 = 2;
			 break;
	 	default:
	 		 shaft_encoder9 = 3;
		}	
}
/***************************************************************/
void PROCESS_SHAFT_ENCODER9(unsigned char shaft)
{
	// i is the state machine status 
	 
	 switch (encoder_state9+shaft){
	 case 0:
	 	  encoder_state9 = 0;
		  break;
	 case 1:
	 	  encoder_state9 = 20;
		  break;
	 case 2: 
	 	  //encoder_state9 = 8;
		  //encoder_action9 = 1;
		  
		  if (master_mute == YES){
		  	 if ((encoder_state9+shaft) == encoder_state9_hold_up){
			 	mute_rotations--;
				if (mute_rotations == 0)
				   encoder_action9 = 1;
				}
			 }
		  else{
		  	  encoder_state9_hold_up = 2;
			  encoder_action9 = 1;
			  }
		  
		  encoder_state9 = 8;
		  break;
	 case 3:
	 	  encoder_state9 = 0;
		  break;


	 case 4:
	 	  //encoder_action9 = 1;
		  //encoder_state9 = 0;
		  
		  if (master_mute == YES){
		  	 if ((encoder_state9+shaft) == encoder_state9_hold_up){
			 	mute_rotations--;
				if (mute_rotations == 0)
				   encoder_action9 = 1;
				}
			 }
		  else{
		  	  encoder_state9_hold_up = 4;
			  encoder_action9 = 1;
			  }
		  
		  encoder_state9 = 0;
		  break;
	 case 5:
	 	  encoder_state9 = 4;
		  break;
	 case 6:
	 	  encoder_state9 = 4;
		  break;
	 case 7:
	 	  encoder_state9 = 28;
		  break;


	 case 8:
	 	  encoder_state9 = 16;
		  break;
	 case 9:
	 	  encoder_state9 = 8;
		  break;
	 case 10:
	 	  encoder_state9 = 8;
		  break;
	 case 11:
	 	  //encoder_action9 = 1;
		  //encoder_state9 = 12;
		  
		  if (master_mute == YES){
		  	 if ((encoder_state9+shaft) == encoder_state9_hold_up){
			 	mute_rotations--;
				if (mute_rotations == 0)
				   encoder_action9 = 1;
				}
			 }
		  else{
		  	  encoder_state9_hold_up = 11;
			  encoder_action9 = 1;
			  }
		  
		  encoder_state9 = 12;
		  break;


	 case 12:
	 	  encoder_state9 = 12;
		  break;
	 case 13:
	 	  //encoder_action9 = 1;
		  //encoder_state9 = 4;
		  
		  if (master_mute == YES){
		  	 if ((encoder_state9+shaft) == encoder_state9_hold_up){
			 	mute_rotations--;
				if (mute_rotations == 0)
				   encoder_action9 = 1;
				}
			 }
		  else{
		  	  encoder_state9_hold_up = 13;
			  encoder_action9 = 1;
			  }
		  
		  encoder_state9 = 4;
		  break;
	 case 14:
	 	  encoder_state9 = 24;
		  break;
	 case 15:
	 	  encoder_state9 = 12;
		  break;


	 case 16:
	 	  encoder_state9 = 16;
		  break;
	 case 17:
	 	  //encoder_state9 = 20;
		  //encoder_action9 = 2;
		  
		  if (master_mute == YES){
		  	 if ((encoder_state9+shaft) == encoder_state9_hold_down){
			 	mute_rotations--;
				if (mute_rotations == 0)
				   encoder_action9 = 2;
				}
			 }
		  else{
		  	  encoder_state9_hold_down = 17;
			  encoder_action9 = 2;
			  }
		  encoder_state9 = 20;
		  break;
	 case 18:
	 	  encoder_state9 = 8;
		  break;
	 case 19:
	 	  encoder_state9 = 16;
		  break;


	 case 20:
	 	  encoder_state9 = 0;
		  break;
	 case 21:
	 	  encoder_state9 = 20;
		  break;
	 case 22:
	 	  encoder_state9 = 20;
		  break;
	 case 23:
	 	  //encoder_action9 = 2;
		  //encoder_state9 = 28;
		  
		  if (master_mute == YES){
		  	 if ((encoder_state9+shaft) == encoder_state9_hold_down){
			 	mute_rotations--;
				if (mute_rotations == 0)
				   encoder_action9 = 2;
				}
			 }
		  else{
		  	  encoder_state9_hold_down = 23;
			  encoder_action9 = 2;
			  }
		  
		  encoder_state9 = 28;
		  break;


	 case 24:
	 	  //encoder_action9 = 2;
		  //encoder_state9 = 16;
		  
		  if (master_mute == YES){
		  	 if ((encoder_state9+shaft) == encoder_state9_hold_down){
			 	mute_rotations--;
				if (mute_rotations == 0)
				   encoder_action9 = 2;
				}
			 }
		  else{
		  	  encoder_state9_hold_down = 24;
			  encoder_action9 = 2;
			  }
		  
		  encoder_state9 = 16;
		  break;
	 case 25:
	 	  encoder_state9 = 24;
		  break;
	 case 26:
	 	  encoder_state9 = 24;
		  break;
	 case 27:
	 	  encoder_state9 = 12;
		  break;


	 case 28:
	 	  encoder_state9 = 28;
		  break;
	 case 29:
	 	  encoder_state9 = 4;
		  break;
	 case 30:
	 	  if (master_mute == YES){
		  	 if ((encoder_state9+shaft) == encoder_state9_hold_down){
			 	mute_rotations--;
				if (mute_rotations == 0)
				   encoder_action9 = 2;
				}
			 }
		  else{
		  	  encoder_state9_hold_down = 30;
			  encoder_action9 = 2;
			  }
		  
		  encoder_state9 = 24;
		  break;
	 default:
	 	  encoder_state9 = 28;
	}
}
