#include "common.h"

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

extern unsigned char source;
extern unsigned char aes75_enabled, aes110_enabled, analog_enabled, sdi12_enabled, sdi34_enabled;
extern unsigned char sdi56_enabled, sdi78_enabled; //Ali-Add
extern unsigned char inputs_enabled;
extern unsigned char screen_display;
extern unsigned char audio_source;
extern unsigned char refresh;
extern unsigned char screen;
extern unsigned char audio_source_max, audio_source_min;
extern unsigned char analog_available;
unsigned char volume_setup_level = VOLUME_START_UP, volume_setup_hundreds = VOL_HUND_START, volume_setup_tens = VOL_TENS_START, volume_setup_ones = VOL_ONES_START;
char volume_setup[] = {chV, cho, chl, SPACE, SPACE, DASH, NO3, NO0, NULL};

unsigned char READ_SHAFT_ENCODER2(void);
void TRANSLATE_SHAFT_ENCODER2(unsigned char encoder2);
void PROCESS_SHAFT_ENCODER2(unsigned char shaft);
unsigned char SOURCE_CHANGE(unsigned char input_source);
unsigned char SAVE_SOURCE(unsigned char data);
void PROCESS_VOLUME_SETUP_INFORMATION(void);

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
/*************************************************************
void RETURN_FROM_INPUT_SCREEN(void)
{  // ANALOG - AES75 - AES110 - SDI1/2 - SDI3/4 - ASSIGNS - ANALOG
 switch(source){
 	case ANALOG:
		 if (analog_enabled == NO){
		 	refresh = YES;
			screen_display = SOURCE_SCREEN;
			screen = SOURCE_SCREEN;
		 	if (aes75_enabled == YES){
		 	   source = AES75;
			   }
		    else if (aes110_enabled == YES){
		 		 source = AES110;
				 }
		    else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 	     source = SDI12;
			  	 }
		    else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 	  	 source = SDI34;
			  	 }
		    else if (audio_source_min == ASSIGNS){
		 	  	 source = ASSIGNS;
			  	 }
			}
		 break;

	case AES75:
		 if (aes75_enabled == NO){
		 	refresh = YES;
			screen_display = SOURCE_SCREEN;
			screen = SOURCE_SCREEN;
		 	if (aes110_enabled == YES){
		 	   source = AES110;
			   }
		    else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 	  	 source = SDI12;
			  	 }
		    else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 	  	 source = SDI34;
			  	 }
		    else if (audio_source_min == ASSIGNS){
		 	  	 source = ASSIGNS;
			  	 }
		    else if ((analog_enabled == YES) && (analog_available == YES)){
		 	  	 source = ANALOG;
			  	 }
		    }
		 break;
	
	case AES110:
		 if (aes110_enabled == NO){
		 	refresh = YES;
			screen_display = SOURCE_SCREEN;
			screen = SOURCE_SCREEN;
		 	if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 	   source = SDI12;
			   }
		    else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 	  	 source = SDI34;
			  	 }
		    else if (audio_source_min == ASSIGNS){
		 	  	 source = ASSIGNS;
			  	 }
		    else if ((analog_enabled == YES) && (analog_available == YES)){
		 	  	 source = ANALOG;
			  	 }
		    else if (aes75_enabled == YES){
		 	 	 source = AES75;
			 	 }
		 	}
		 break;

	case SDI12:
		 if (sdi12_enabled == NO){
		 	refresh = YES;
			screen_display = SOURCE_SCREEN;
			screen = SOURCE_SCREEN;
		 	if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 	   source = SDI34;
			   }
		    else if (audio_source_min == ASSIGNS){
		 	  	 source = ASSIGNS;
			  	 }
		    else if ((analog_enabled == YES) && (analog_available == YES)){
		 	  	 source = ANALOG;
			  	 }
		    else if (aes75_enabled == YES){
		 	 	 source = AES75;
			 	 }
		    else if (aes110_enabled == YES){
		 		 source = AES110;
				 }
		    }
		 break;

	case SDI34:
		 if (sdi34_enabled == NO){
		 	refresh = YES;
			screen_display = SOURCE_SCREEN;
			screen = SOURCE_SCREEN;
		 	if (audio_source_min == ASSIGNS){
		 	   source = ASSIGNS;
			   }
		 	else if ((analog_enabled == YES) && (analog_available == YES)){
		 	  	 source = ANALOG;
			  	 }
		    else if (aes75_enabled == YES){
		 	 	 source = AES75;
			 	 }
		    else if (aes110_enabled == YES){
		 		 source = AES110;
				 }
		    else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 	  	 source = SDI12;
			  	 }
		 	}
		 break;

	default:
			NOP();
			}
}
/************************************************************************/
unsigned char SAVE_SOURCE(unsigned char data)
{
 unsigned char input_source;
 
 if ((data & 0x40) != 0)
	input_source = 4;	 // turn on input 4
 else if ((data & 0x10) != 0)
	input_source = 3;	 // turn on input 3
 else if ((data & 0x04) != 0)
	input_source = 2;	 // turn on input 2
 else if ((data & 0x02) != 0)
	input_source = 1;	 // turn on input 1
	
return input_source;
}
/**************************************************************/
unsigned char SOURCE_CHANGE(unsigned char input_source)
{
 unsigned char data;
 
 	switch(input_source){
		case 1:
			 data = 0x02;
			 break;
		case 2:
			 data = 0x04;
			 break;
		case 3:
			 data = 0x10;
			 break;
		default:
			 data = 0x40;
			 }
 return data;
}
/*************************************************************/
void PROCESS_VOLUME_SETUP_INFORMATION(void)
{
  
 volume_setup_hundreds = volume_setup_level/100;
 volume_setup_tens = ((volume_setup_level/10) - (volume_setup_hundreds*10));
 volume_setup_ones = volume_setup_level - ((volume_setup_level/10)*10);

 //*(volume_setup_setup + dB_Offset) = chd;
 //*(volume_setup_setup + dB_Offset + 1) = chB;
 *(volume_setup + Cal_Number_Offset - 1) = SPACE; 
 *(volume_setup + Cal_Number_Offset + 0) = SPACE;
 *(volume_setup + Cal_Number_Offset + 1) = SPACE;
				 
 if (volume_setup_level == 0){
 	*(volume_setup + Cal_Number_Offset - 1) = chO;
	*(volume_setup + Cal_Number_Offset + 0) = chF;
	*(volume_setup + Cal_Number_Offset + 1) = chF;
	//*(volume_setup + dB_Offset) = SPACE;
 	//*(volume_setup + dB_Offset + 1) = SPACE;
 	}
 else if ((volume_setup_level > 0) && (volume_setup_level <= 60)){
 	*(volume_setup + Cal_Offset) = DASH;
	}
 else if (volume_setup_level == 61){
 	*(volume_setup + Cal_Offset) = SPACE;
	}
 else if ((volume_setup_level > 61) && (volume_setup_level <= Volume_Max)){
 	*(volume_setup + Cal_Offset) = PLUS;
	}
 else{
 	 volume_setup_level = 41;
	 *(volume_setup + Cal_Offset) = DASH;
	 }
	 
 switch(volume_setup_level){
 	default:
		;
		break;
	case 1:	  		   		// -60.0
		*(volume_setup + Cal_Number_Offset) = NO6;
		*(volume_setup + Cal_Number_Offset + 1) = NO0;
		break;
	case 2:	  	  			// -59.0
		*(volume_setup + Cal_Number_Offset) = NO5;
		*(volume_setup + Cal_Number_Offset + 1) = NO9;
		break;
	case 3:	  	  			// -58.0
		*(volume_setup + Cal_Number_Offset) = NO5;
		*(volume_setup + Cal_Number_Offset + 1) = NO8;
		break;
	case 4:	  	  			// -57.0
		*(volume_setup + Cal_Number_Offset) = NO5;
		*(volume_setup + Cal_Number_Offset + 1) = NO7;
		break;
	case 5:	  	  			// -56.0
		*(volume_setup + Cal_Number_Offset) = NO5;
		*(volume_setup + Cal_Number_Offset + 1) = NO6;
		break;
	case 6:	  	  		// -55.0
		*(volume_setup + Cal_Number_Offset) = NO5;
		*(volume_setup + Cal_Number_Offset + 1) = NO5;
		break;
	case 7:	  	  		// -54.0
		*(volume_setup + Cal_Number_Offset) = NO5;
		*(volume_setup + Cal_Number_Offset + 1) = NO4;
		break;
	case 8:	  	  		// -53.0
		*(volume_setup + Cal_Number_Offset) = NO5;
		*(volume_setup + Cal_Number_Offset + 1) = NO3;
		break;
	case 9:	  	  		// -52.0
		*(volume_setup + Cal_Number_Offset) = NO5;
		*(volume_setup + Cal_Number_Offset + 1) = NO2;
		break;
	case 10:	  	  		// -51.0
		*(volume_setup + Cal_Number_Offset) = NO5;
		*(volume_setup + Cal_Number_Offset + 1) = NO1;
		break;
	case 11:	  	  		// -50.0
		*(volume_setup + Cal_Number_Offset) = NO5;
		*(volume_setup + Cal_Number_Offset + 1) = NO0;
		break;
	case 12:	  	  		// -49.0
		*(volume_setup + Cal_Number_Offset) = NO4;
		*(volume_setup + Cal_Number_Offset + 1) = NO9;
		break;
	case 13:	  	  		// -48.0
		*(volume_setup + Cal_Number_Offset) = NO4;
		*(volume_setup + Cal_Number_Offset + 1) = NO8;
		break;
	case 14:  	  			// -47.0
		*(volume_setup + Cal_Number_Offset) = NO4;
		*(volume_setup + Cal_Number_Offset + 1) = NO7;
		break;
	case 15:  	  			// -46.0
		*(volume_setup + Cal_Number_Offset) = NO4;
		*(volume_setup + Cal_Number_Offset + 1) = NO6;
		break;
	case 16:	  	  		// -45.0
		*(volume_setup + Cal_Number_Offset) = NO4;
		*(volume_setup + Cal_Number_Offset + 1) = NO5;
		break;
	case 17:	  	  		// -44.0
		*(volume_setup + Cal_Number_Offset) = NO4;
		*(volume_setup + Cal_Number_Offset + 1) = NO4;
		break;
	case 18:	  	  		// -43.0
		*(volume_setup + Cal_Number_Offset) = NO4;
		*(volume_setup + Cal_Number_Offset + 1) = NO3;
		break;
	case 19:	  	  		// -42.0
		*(volume_setup + Cal_Number_Offset) = NO4;
		*(volume_setup + Cal_Number_Offset + 1) = NO2;
		break;
	case 20:	  	  		// -41.0
		*(volume_setup + Cal_Number_Offset) = NO4;
		*(volume_setup + Cal_Number_Offset + 1) = NO1;
		break;
	case 21:	  	  		// -40.0
		*(volume_setup + Cal_Number_Offset) = NO4;
		*(volume_setup + Cal_Number_Offset + 1) = NO0;
		break;
	case 22:  	  			// -39.0
		*(volume_setup + Cal_Number_Offset) = NO3;
		*(volume_setup + Cal_Number_Offset + 1) = NO9;
		break;
	case 23:  	  			// -38.0
		*(volume_setup + Cal_Number_Offset) = NO3;
		*(volume_setup + Cal_Number_Offset + 1) = NO8;
		break;
	case 24:  	  			// -37.0
		*(volume_setup + Cal_Number_Offset) = NO3;
		*(volume_setup + Cal_Number_Offset + 1) = NO7;
		break;
	case 25:  	  			// -36.0
		*(volume_setup + Cal_Number_Offset) = NO3;
		*(volume_setup + Cal_Number_Offset + 1) = NO6;
		break;
	case 26:	  	  		// -35.0
		*(volume_setup + Cal_Number_Offset) = NO3;
		*(volume_setup + Cal_Number_Offset + 1) = NO5;
		break;
	case 27:	  	  		// -34.0
		*(volume_setup + Cal_Number_Offset) = NO3;
		*(volume_setup + Cal_Number_Offset + 1) = NO4;
		break;
	case 28:	  	  		// -33.0
		*(volume_setup + Cal_Number_Offset) = NO3;
		*(volume_setup + Cal_Number_Offset + 1) = NO3;
		break;
	case 29:	  	  		// -32.0
		*(volume_setup + Cal_Number_Offset) = NO3;
		*(volume_setup + Cal_Number_Offset + 1) = NO2;
		break;
	case 30:	  	  		// -31.0
		*(volume_setup + Cal_Number_Offset) = NO3;
		*(volume_setup + Cal_Number_Offset + 1) = NO1;
		break;
	case 31:	  	  		// -30.0
		*(volume_setup + Cal_Number_Offset) = NO3;
		*(volume_setup + Cal_Number_Offset + 1) = NO0;
		break;
	case 32:	  	  		// -29.0
		*(volume_setup + Cal_Number_Offset) = NO2;
		*(volume_setup + Cal_Number_Offset + 1) = NO9;
		break;
	case 33:	  	  		// -28.0
		*(volume_setup + Cal_Number_Offset) = NO2;
		*(volume_setup + Cal_Number_Offset + 1) = NO8;
		break;
	case 34:  	  			// -27.0
		*(volume_setup + Cal_Number_Offset) = NO2;
		*(volume_setup + Cal_Number_Offset + 1) = NO7;
		break;
	case 35:  	  			// -26.0
		*(volume_setup + Cal_Number_Offset) = NO2;
		*(volume_setup + Cal_Number_Offset + 1) = NO6;
		break;
	case 36:	  	  		// -25.0
		*(volume_setup + Cal_Number_Offset) = NO2;
		*(volume_setup + Cal_Number_Offset + 1) = NO5;
		break;
	case 37:	  	  		// -24.0
		*(volume_setup + Cal_Number_Offset) = NO2;
		*(volume_setup + Cal_Number_Offset + 1) = NO4;
		break;
	case 38:	  	  		// -23.0
		*(volume_setup + Cal_Number_Offset) = NO2;
		*(volume_setup + Cal_Number_Offset + 1) = NO3;
		break;
	case 39:	  	  		// -22.0
		*(volume_setup + Cal_Number_Offset) = NO2;
		*(volume_setup + Cal_Number_Offset + 1) = NO2;
		break;
	case 40:	  	  		// -21.0
		*(volume_setup + Cal_Number_Offset) = NO2;
		*(volume_setup + Cal_Number_Offset + 1) = NO1;
		break;
	case 41:	  	  		// -20.0
		*(volume_setup + Cal_Number_Offset) = NO2;
		*(volume_setup + Cal_Number_Offset + 1) = NO0;
		break;
	case 42:  	  			// -19.0
		*(volume_setup + Cal_Number_Offset) = NO1;
		*(volume_setup + Cal_Number_Offset + 1) = NO9;
		break;
	case 43:  	  			// -18.0
		*(volume_setup + Cal_Number_Offset) = NO1;
		*(volume_setup + Cal_Number_Offset + 1) = NO8;
		break;
	case 44:  	  			// -17.0
		*(volume_setup + Cal_Number_Offset) = NO1;
		*(volume_setup + Cal_Number_Offset + 1) = NO7;
		break;
	case 45:  	  			// -16.0
		*(volume_setup + Cal_Number_Offset) = NO1;
		*(volume_setup + Cal_Number_Offset + 1) = NO6;
		break;
	case 46:	  	  		// -15.0
		*(volume_setup + Cal_Number_Offset) = NO1;
		*(volume_setup + Cal_Number_Offset + 1) = NO5;
		break;
	case 47:	  	  		// -14.0
		*(volume_setup + Cal_Number_Offset) = NO1;
		*(volume_setup + Cal_Number_Offset + 1) = NO4;
		break;
	case 48:	  	  		// -13.0
		*(volume_setup + Cal_Number_Offset) = NO1;
		*(volume_setup + Cal_Number_Offset + 1) = NO3;
		break;
	case 49:	  	  		// -12.0
		*(volume_setup + Cal_Number_Offset) = NO1;
		*(volume_setup + Cal_Number_Offset + 1) = NO2;
		break;
	case 50:	  	  		// -11.0
		*(volume_setup + Cal_Number_Offset) = NO1;
		*(volume_setup + Cal_Number_Offset + 1) = NO1;
		break;
	case 51:	  	  		// -10.0
		*(volume_setup + Cal_Number_Offset) = NO1;
		*(volume_setup + Cal_Number_Offset + 1) = NO0;
		break;
	case 52:	  	  		// -9.0
		*(volume_setup + Cal_Number_Offset) = SPACE;
		*(volume_setup + Cal_Number_Offset + 1) = NO9;
		break;
	case 53:	  	  		// -8.0
		*(volume_setup + Cal_Number_Offset) = SPACE;
		*(volume_setup + Cal_Number_Offset + 1) = NO8;
		break;
	case 54:  	  			// -7.0
		*(volume_setup + Cal_Number_Offset) = SPACE;
		*(volume_setup + Cal_Number_Offset + 1) = NO7;
		break;
	case 55:  	  			// -6.0
		*(volume_setup + Cal_Number_Offset) = SPACE;
		*(volume_setup + Cal_Number_Offset + 1) = NO6;
		break;
	case 56:	  	  		// -5.0
		*(volume_setup + Cal_Number_Offset) = SPACE;
		*(volume_setup + Cal_Number_Offset + 1) = NO5;
		break;
	case 57:	  	  		// -4.0
		*(volume_setup + Cal_Number_Offset) = SPACE;
		*(volume_setup + Cal_Number_Offset + 1) = NO4;
		break;
	case 58:	  	  		// -3.0
		*(volume_setup + Cal_Number_Offset) = SPACE;
		*(volume_setup + Cal_Number_Offset + 1) = NO3;
		break;
	case 59:	  	  		// -2.0
		*(volume_setup + Cal_Number_Offset) = SPACE;
		*(volume_setup + Cal_Number_Offset + 1) = NO2;
		break;
	case 60:	  	  		// -1.0
		*(volume_setup + Cal_Number_Offset) = SPACE;
		*(volume_setup + Cal_Number_Offset + 1) = NO1;
		break;
	case 61:	  	  		// 0.0
		*(volume_setup + Cal_Number_Offset) = SPACE;
		*(volume_setup + Cal_Number_Offset + 1) = NO0;
		break;
	case 62:	  	  		// 1.0
		*(volume_setup + Cal_Number_Offset) = SPACE;
		*(volume_setup + Cal_Number_Offset + 1) = NO1;
		break;
	case 63:	  	  		// 2.0
		*(volume_setup + Cal_Number_Offset) = SPACE;
		*(volume_setup + Cal_Number_Offset + 1) = NO2;
		break;
	case 64:  	  			// 3.0
		*(volume_setup + Cal_Number_Offset) = SPACE;
		*(volume_setup + Cal_Number_Offset + 1) = NO3;
		break;
	case 65:  	  			// 4.0
		*(volume_setup + Cal_Number_Offset) = SPACE;
		*(volume_setup + Cal_Number_Offset + 1) = NO4;
		break;
	case 66:	  	  		// 5.0
		*(volume_setup + Cal_Number_Offset) = SPACE;
		*(volume_setup + Cal_Number_Offset + 1) = NO5;
		break;
	case 67:	  	  		// 6.0
		*(volume_setup + Cal_Number_Offset) = SPACE;
		*(volume_setup + Cal_Number_Offset + 1) = NO6;
		break;
	case 68:	  	  		// 7.0
		*(volume_setup + Cal_Number_Offset) = SPACE;
		*(volume_setup + Cal_Number_Offset + 1) = NO7;
		break;
	case 69:	  	  		// 8.0
		*(volume_setup + Cal_Number_Offset) = SPACE;
		*(volume_setup + Cal_Number_Offset + 1) = NO8;
		break;
	case 70:	  	  		// 9.0
		*(volume_setup + Cal_Number_Offset) = SPACE;
		*(volume_setup + Cal_Number_Offset + 1) = NO9;
		break;
	case 71:	  	  		// 10.0
		*(volume_setup + Cal_Number_Offset) = NO1;
		*(volume_setup + Cal_Number_Offset + 1) = NO0;
		break;
	case 72:	  	  		// 11.0
		*(volume_setup + Cal_Number_Offset) = NO1;
		*(volume_setup + Cal_Number_Offset + 1) = NO1;
		break;
	case 73:	  	  		// 12.0
		*(volume_setup + Cal_Number_Offset) = NO1;
		*(volume_setup + Cal_Number_Offset + 1) = NO2;
		break;
	case 74:	  	  		// 13.0
		*(volume_setup + Cal_Number_Offset) = NO1;
		*(volume_setup + Cal_Number_Offset + 1) = NO3;
		break;
	case 75:	  	  		// 14.0
		*(volume_setup + Cal_Number_Offset) = NO1;
		*(volume_setup + Cal_Number_Offset + 1) = NO4;
		break;
	case 76:	  	  		// 15.0
		*(volume_setup + Cal_Number_Offset) = NO1;
		*(volume_setup + Cal_Number_Offset + 1) = NO5;
		break;
	}
}

