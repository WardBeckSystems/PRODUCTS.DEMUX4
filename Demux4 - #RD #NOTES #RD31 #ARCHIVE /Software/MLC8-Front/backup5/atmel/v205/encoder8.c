#include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
#include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.
#include <eeprom.h>		//The EEPROM read and write functions

#define SWITCH8_DEBOUNCE   	  	255
#define ENCODER_COUNTER	   	    20
#define FINE_THRESHOLD	   	    10
#define ENCODER_MAX		   	    254

#define UP				   	    1
#define DOWN			   	    2

unsigned int switch8;	  	  		// these hold the status of the encoder switches
unsigned char encoder8_data;	// these hold the status of all encoder I/O
unsigned char shaft_encoder8;  // these hold the status of the encoder shaft
signed char encoder_action8; // these hold the appropriate action as a result of the shaft encoder
unsigned char encoder_state8 = 0; // these hold the state machine status of the shaft encoder
unsigned char release8, switch8_counter;
unsigned char encoder_state8_hold_up = 13, encoder_state8_hold_down = 30;
extern unsigned char ch8_mute;
extern unsigned char mute8_rotations;


#define NO							0
#define YES							1

/*****************************************************************/
unsigned char READ_ENCODER8(void)
{
	 unsigned char i;
	 
	 /* Read Portc pins */

	 i = PINA;
	 
	 return i;
}	 
/**************************************************************/
void DEBOUNCE_ENCODER8(void)
{
 if (release8 == 1){
 	if (switch8_counter < SWITCH8_DEBOUNCE)
	   ++switch8_counter;
	else{
		switch8_counter = 0;
		release8 = 0;
		switch8 = 0;
		}
	}
}
/****************************************************************/
unsigned char READ_SHAFT_ENCODER8(void)
{
	 unsigned char i;
	 
	 /* Read Portf pins */

	 i = PINC;
	 
	 return i;
}	
/**************************************************************/
void TRANSLATE_SHAFT_ENCODER8(unsigned char encoder8)
{
	 switch ((encoder8 & 0x30) >> 4){
	 	case 0:
	 		 shaft_encoder8 = 0;	   // encoder8 switch is pressed
			 break;
	 	case 1:
	 		 shaft_encoder8 = 2;
			 break;
	 	case 2:
	 		 shaft_encoder8 = 1;
			 break;
	 	default:
	 		 shaft_encoder8 = 3;
		}	
}
/***************************************************************/
void PROCESS_SHAFT_ENCODER8(unsigned char shaft)
{
	// i is the state machine status 
	 
	 switch (encoder_state8+shaft){
	 case 0:
	 	  encoder_state8 = 0;
		  break;
	 case 1:
	 	  encoder_state8 = 20;
		  break;
	 case 2: 
	 	  //encoder_state8 = 8;
		  //encoder_action8 = 1;
		  
		  if (ch8_mute == YES){
		  	 if ((encoder_state8+shaft) == encoder_state8_hold_up){
			 	mute8_rotations--;
				if (mute8_rotations == 0)
				   encoder_action8 = 1;
				}
			 }
		  else{
		  	  encoder_state8_hold_up = 2;
			  encoder_action8 = 1;
			  }
		  
		  encoder_state8 = 8;
		  break;
	 case 3:
	 	  encoder_state8 = 0;
		  break;


	 case 4:
	 	  //encoder_state8 = 0;
		  //encoder_action8 = 1;
		  
		  if (ch8_mute == YES){
		  	 if ((encoder_state8+shaft) == encoder_state8_hold_up){
			 	mute8_rotations--;
				if (mute8_rotations == 0)
				   encoder_action8 = 1;
				}
			 }
		  else{
		  	  encoder_state8_hold_up = 4;
			  encoder_action8 = 1;
			  }
		  
		  encoder_state8 = 0;
		  break;
	 case 5:
	 	  encoder_state8 = 4;
		  break;
	 case 6:
	 	  encoder_state8 = 4;
		  break;
	 case 7:
	 	  encoder_state8 = 28;
		  break;


	 case 8:
	 	  encoder_state8 = 16;
		  break;
	 case 9:
	 	  encoder_state8 = 8;
		  break;
	 case 10:
	 	  encoder_state8 = 8;
		  break;
	 case 11:
	 	  //encoder_state8 = 12;
		  //encoder_action8 = 1;
		  
		  if (ch8_mute == YES){
		  	 if ((encoder_state8+shaft) == encoder_state8_hold_up){
			 	mute8_rotations--;
				if (mute8_rotations == 0)
				   encoder_action8 = 1;
				}
			 }
		  else{
		  	  encoder_state8_hold_up = 11;
			  encoder_action8 = 1;
			  }
		  
		  encoder_state8 = 12;
		  break;


	 case 12:
	 	  encoder_state8 = 12;
		  break;
	 case 13:
	 	  //encoder_action8 = 1;
		  //encoder_state8 = 4;
		  
		  if (ch8_mute == YES){
		  	 if ((encoder_state8+shaft) == encoder_state8_hold_up){
			 	mute8_rotations--;
				if (mute8_rotations == 0)
				   encoder_action8 = 1;
				}
			 }
		  else{
		  	  encoder_state8_hold_up = 13;
			  encoder_action8 = 1;
			  }
		  
		  encoder_state8 = 4;
		  break;
	 case 14:
	 	  encoder_state8 = 24;
		  break;
	 case 15:
	 	  encoder_state8 = 12;
		  break;


	 case 16:
	 	  encoder_state8 = 16;
		  break;
	 case 17:
	 	  //encoder_state8 = 20;
		  //encoder_action8 = 2;
		  
		  if (ch8_mute == YES){
		  	 if ((encoder_state8+shaft) == encoder_state8_hold_down){
			 	mute8_rotations--;
				if (mute8_rotations == 0)
				   encoder_action8 = 2;
				}
			 }
		  else{
		  	  encoder_state8_hold_down = 17;
			  encoder_action8 = 2;
			  }
		  
		  encoder_state8 = 20;
		  break;
	 case 18:
	 	  encoder_state8 = 8;
		  break;
	 case 19:
	 	  encoder_state8 = 16;
		  break;


	 case 20:
	 	  encoder_state8 = 0;
		  break;
	 case 21:
	 	  encoder_state8 = 20;
		  break;
	 case 22:
	 	  encoder_state8 = 20;
		  break;
	 case 23:
	 	  //encoder_state8 = 28;
		  //encoder_action8 = 2;
		  
		  if (ch8_mute == YES){
		  	 if ((encoder_state8+shaft) == encoder_state8_hold_down){
			 	mute8_rotations--;
				if (mute8_rotations == 0)
				   encoder_action8 = 2;
				}
			 }
		  else{
		  	  encoder_state8_hold_down = 23;
			  encoder_action8 = 2;
			  }
		  
		  encoder_state8 = 28;
		  break;


	 case 24:
	 	  //encoder_state8 = 16;
		  //encoder_action8 = 2;
		  
		  if (ch8_mute == YES){
		  	 if ((encoder_state8+shaft) == encoder_state8_hold_down){
			 	mute8_rotations--;
				if (mute8_rotations == 0)
				   encoder_action8 = 2;
				}
			 }
		  else{
		  	  encoder_state8_hold_down = 24;
			  encoder_action8 = 2;
			  }
		  
		  encoder_state8 = 16;
		  break;
	 case 25:
	 	  encoder_state8 = 24;
		  break;
	 case 26:
	 	  encoder_state8 = 24;
		  break;
	 case 27:
	 	  encoder_state8 = 12;
		  break;


	 case 28:
	 	  encoder_state8 = 28;
		  break;
	 case 29:
	 	  encoder_state8 = 4;
		  break;
	 case 30:
	 	  //encoder_state8 = 24;
		  //encoder_action8 = 2;
		  
		  if (ch8_mute == YES){
		  	 if ((encoder_state8+shaft) == encoder_state8_hold_down){
			 	mute8_rotations--;
				if (mute8_rotations == 0)
				   encoder_action8 = 2;
				}
			 }
		  else{
		  	  encoder_state8_hold_down = 30;
			  encoder_action8 = 2;
			  }
		  
		  encoder_state8 = 24;
		  break;
	 default:
	 	  encoder_state8 = 28;
	}
}
