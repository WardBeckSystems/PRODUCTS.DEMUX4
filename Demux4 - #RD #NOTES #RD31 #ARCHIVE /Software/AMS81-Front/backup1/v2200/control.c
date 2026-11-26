#include "common.h"

extern unsigned char source;
extern unsigned char aes75_enabled, aes110_enabled, analog_enabled;
extern unsigned char sdi12_enabled, sdi34_enabled;
extern unsigned char sdi56_enabled, sdi78_enabled; //Ali-Add
extern unsigned char inputs_enabled;
extern unsigned char refresh;
extern unsigned char screen, screen_display;
extern unsigned char audio_source_max, audio_source_min;
extern unsigned char analog_available;
extern unsigned char mode;
extern unsigned char mode5_setup;
extern unsigned char prologic;

void RETURN_FROM_INPUT_SCREEN(void);
void PROCESS_SOURCE_INCREMENT(void);
void PROCESS_SOURCE_DECREMENT(void);
extern void MODE5_SOURCE_INCREMENT(void);
extern void MODE5_SOURCE_DECREMENT(void);

/*************************************************************/
void RETURN_FROM_INPUT_SCREEN(void)
//Ali-Rem {  // ANALOG - AES75 - AES110 - SDI1/2 - SDI3/4 - ASSIGNS - ANALOG
{  // ANALOG - AES75 - AES110 - SDI1/2 - SDI3/4 - SDI5/6 - SDI7/8 - ASSIGNS - ANALOG //Ali-Add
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
//Ali-Rem		    else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		    else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
		 	     source = SDI12;
			  	 }
//Ali-Rem		    else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		    else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
		 	  	 source = SDI34;
			  	 }
//Ali-Add Start
		    else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
		 	  	 source = SDI56;
			  	 }
		    else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
		 	  	 source = SDI78;
			  	 }
//Ali-Add End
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
//Ali-Rem		    else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		    else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
		 	  	 source = SDI12;
			  	 }
//Ali-Rem		    else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		    else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
		 	  	 source = SDI34;
			  	 }
//Ali-Add Start
		    else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
		 	  	 source = SDI56;
			  	 }
		    else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
		 	  	 source = SDI78;
			  	 }
//Ali-Add End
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
//Ali-Rem		 	if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 	if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
		 	   source = SDI12;
			   }
//Ali-Rem		    else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		    else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
		 	  	 source = SDI34;
			  	 }
//Ali-Add Start
		    else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
		 	  	 source = SDI56;
			  	 }
		    else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
		 	  	 source = SDI78;
			  	 }
//Ali-Add End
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
//Ali-Rem		 	if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 	if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
		 	   source = SDI34;
			   }
//Ali-Add Start
		    else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
		 	  	 source = SDI56;
			  	 }
		    else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
		 	  	 source = SDI78;
			  	 }
//Ali-Add End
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
//Ali-Add Start
		    if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
		 	  	 source = SDI56;
			  	 }
		    else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
		 	  	 source = SDI78;
			  	 }
//Ali-Add End
//Ali-Rem		 	if (audio_source_min == ASSIGNS){
		 	else if (audio_source_min == ASSIGNS){ //Ali-Add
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
//Ali-Rem		    else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		    else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
		 	  	 source = SDI12;
			  	 }
		 	}
		 break;

//Ali-Add Start
	case SDI56:
		 if (sdi56_enabled == NO){
		 	refresh = YES;
			screen_display = SOURCE_SCREEN;
			screen = SOURCE_SCREEN;
		    if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
		 	  	 source = SDI78;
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
		    else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){
		 	  	 source = SDI12;
			  	 }
		    else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){
		 	  	 source = SDI34;
			  	 }
		 	}
		 break;

	case SDI78:
		 if (sdi78_enabled == NO){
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
		    else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){
		 	  	 source = SDI12;
			  	 }
		    else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){
		 	  	 source = SDI34;
			  	 }
		    else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
		 	  	 source = SDI56;
			  	 }
		 	}
		 break;
//Ali-Add End
	default:
			NOP();
			}
}

/***************************************************************/
void PROCESS_SOURCE_INCREMENT(void)
//Ali-Rem {  // ANALOG - AES75 - AES110 - SDI1/2 - SDI3/4 - ASSIGNS - ANALOG
{  // ANALOG - AES75 - AES110 - SDI1/2 - SDI3/4 - SDI5/6 - SDI7/8 - ASSIGNS - ANALOG //Ali-Add
 if (mode != MODE5){
 	switch(source){
 	 case ANALOG:
		 if (aes75_enabled == YES){
		 	source = AES75;
			}
		 else if (aes110_enabled == YES){
		 	source = AES110;
			}
//Ali-Rem		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
		 	  source = SDI12;
			  }
//Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
		 	  source = SDI34;
			  }
//Ali-Add Start
		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
		 	  source = SDI56;
			  }
		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
		 	  source = SDI78;
			  }
//Ali-Add End			  
		 else if (audio_source_min == ASSIGNS){
		 	  source = ASSIGNS;
			  }
		 else
		 	 source = ANALOG;
		 break;

	 case AES75:
		 if (aes110_enabled == YES){
		 	source = AES110;
			}
//Ali-Rem		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
		 	  source = SDI12;
			  }
//Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
		 	  source = SDI34;
			  }
//Ali-Add Start
		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
		 	  source = SDI56;
			  }
		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
		 	  source = SDI78;
			  }
//Ali-Add End			  
		 else if (audio_source_min == ASSIGNS){
		 	  source = ASSIGNS;
			  }
		 else if ((analog_enabled == YES) && (analog_available == YES)){
		 	  source = ANALOG;
			  }
		 else
		 	 source = AES75;
		 break;
	
	 case AES110:
//Ali-Rem		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
		 	  source = SDI12;
			  }
//Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
		 	  source = SDI34;
			  }
//Ali-Add Start
		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
		 	  source = SDI56;
			  }
		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
		 	  source = SDI78;
			  }
//Ali-Add End			  
		 else if (audio_source_min == ASSIGNS){
		 	  source = ASSIGNS;
			  }
		 else if ((analog_enabled == YES) && (analog_available == YES)){
		 	  source = ANALOG;
			  }
		 else if (aes75_enabled == YES){
		 	 source = AES75;
			 }
		 else
		 	source = AES110;
		 break;

	 case SDI12:
//Ali-Rem		 if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
		 	  source = SDI34;
			  }
//Ali-Add Start
		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
		 	  source = SDI56;
			  }
		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
		 	  source = SDI78;
			  }
//Ali-Add End			  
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
		 else
		 	source = SDI12;
		 break;

	 case SDI34:
//Ali-Add Start
		 if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
		 	  source = SDI56;
			  }
		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
		 	  source = SDI78;
			  }
//Ali-Add End			  
//Ali-Rem		 if (audio_source_min == ASSIGNS){
		 else if (audio_source_min == ASSIGNS){ //Ali-Add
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
//Ali-Rem		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
		 	  source = SDI12;
			  }
		 else
		 	source = SDI34;
		 break;

//Ali-Add Start
	 case SDI56:
		 if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
		 	  source = SDI78;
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
		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){
		 	  source = SDI12;
			  }
		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){
		 	  source = SDI34;
			  }
		 else
		 	source = SDI56;
		 break;

	 case SDI78:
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
		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){
		 	  source = SDI12;
			  }
		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){
		 	  source = SDI34;
			  }
		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
		 	  source = SDI56;
			  }
		 else
		 	source = SDI78;
		 break;
//Ali-Add End

	 case ASSIGNS:
		 if ((analog_enabled == YES) && (analog_available == YES)){
		 	  source = ANALOG;
			  }
		 else if (aes75_enabled == YES){
		 	 source = AES75;
			 }
		 else if (aes110_enabled == YES){
		 	source = AES110;
			}
//Ali-Rem		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
		 	  source = SDI12;
			  }
//Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){ //Ali-Add
		 	  source = SDI34;
			  }
		 else 
		 	source = ASSIGNS;
		 break;
		 
	 default:
			NOP();
			}
	 }
  else if (mode == MODE5){
  	 MODE5_SOURCE_INCREMENT();
	 if (mode5_setup == SET3)
	 	prologic = NO;		 // IN SETUP 3 PROLOGIC DISABLE IS NO
	 else 
	 	prologic = YES;		 
	 }
}
/*************************************************************/
void PROCESS_SOURCE_DECREMENT(void)
//Ali-Rem{  // ANALOG - ASSIGNS - SDI3/4 - SDI1/2 - AES110 - AES75 - ANALOG
{  // ANALOG - ASSIGNS - SDI7/8 - SDI5/6 - SDI3/4 - SDI1/2 - AES110 - AES75 - ANALOG //Ali-Add
 if (mode != MODE5){
  switch(source){
 	case ANALOG:
		 if (audio_source_min == ASSIGNS){
		 	  source = ASSIGNS;
			  }
//Ali-Add Start
		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
		 	  source = SDI78;
			  }
		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
		 	  source = SDI56;
			  }
//Ali-Add End
//Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
		 	  source = SDI34;
			  }
//Ali-Rem		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
		 	  source = SDI12;
			  }
		 else if (aes110_enabled == YES){
		 	source = AES110;
			}
		 else if (aes75_enabled == YES){
		 	source = AES75;
			}
		 else
		 	 source = ANALOG;
		 break;

	case AES75:
		 if ((analog_enabled == YES) && (analog_available == YES)){
		 	  source = ANALOG;
			  }
		 else if (audio_source_min == ASSIGNS){
		 	  source = ASSIGNS;
			  }
//Ali-Add Start
		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
		 	  source = SDI78;
			  }
		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
		 	  source = SDI56;
			  }
//Ali-Add End
//Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
		 	  source = SDI34;
			  }
//Ali-Rem		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
		 	  source = SDI12;
			  }
		 else if (aes110_enabled == YES){
		 	source = AES110;
			}
		 else
		 	 source = AES75;
		 break;
	
	case AES110:
		 if (aes75_enabled == YES){
		 	 source = AES75;
			 }
		 else if ((analog_enabled == YES) && (analog_available == YES)){
		 	  source = ANALOG;
			  }
		 else if (audio_source_min == ASSIGNS){
		 	  source = ASSIGNS;
			  }
//Ali-Add Start
		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
		 	  source = SDI78;
			  }
		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
		 	  source = SDI56;
			  }
//Ali-Add End
//Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
		 	  source = SDI34;
			  }
//Ali-Rem		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
		 	  source = SDI12;
			  }
		 else
		 	source = AES110;
		 break;

	case SDI12:
		 if (aes110_enabled == YES){
		 	source = AES110;
			}
		 else if (aes75_enabled == YES){
		 	 source = AES75;
			 }
		 else if ((analog_enabled == YES) && (analog_available == YES)){
		 	  source = ANALOG;
			  }
		 else if (audio_source_min == ASSIGNS){
		 	  source = ASSIGNS;
			  }
//Ali-Add Start
		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
		 	  source = SDI78;
			  }
		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
		 	  source = SDI56;
			  }
//Ali-Add End
//Ali-Rem		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
		 	  source = SDI34;
			  }
		 else
		 	source = SDI12;
		 break;

	case SDI34:
//Ali-Rem		 if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){
		 	  source = SDI12;
			  }
		 else if (aes110_enabled == YES){
		 	source = AES110;
			}
		 else if (aes75_enabled == YES){
		 	 source = AES75;
			 }
		 else if ((analog_enabled == YES) && (analog_available == YES)){
		 	  source = ANALOG;
			  }
		 else if (audio_source_min == ASSIGNS){
		 	  source = ASSIGNS;
			  }
//Ali-Add Start
		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
		 	  source = SDI78;
			  }
		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
		 	  source = SDI56;
			  }
//Ali-Add End
		 else
		 	source = SDI34;
		 break;

//Ali-Add Start
	case SDI56:
		 if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){
		 	  source = SDI34;
			  }
		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){
		 	  source = SDI12;
			  }
		 else if (aes110_enabled == YES){
		 	source = AES110;
			}
		 else if (aes75_enabled == YES){
		 	 source = AES75;
			 }
		 else if ((analog_enabled == YES) && (analog_available == YES)){
		 	  source = ANALOG;
			  }
		 else if (audio_source_min == ASSIGNS){
		 	  source = ASSIGNS;
			  }
		 else if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
		 	  source = SDI78;
			  }
		 else
		 	source = SDI56;
		 break;

	case SDI78:
		 if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
		 	  source = SDI56;
			  }
		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){
		 	  source = SDI34;
			  }
		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){
		 	  source = SDI12;
			  }
		 else if (aes110_enabled == YES){
		 	source = AES110;
			}
		 else if (aes75_enabled == YES){
		 	 source = AES75;
			 }
		 else if ((analog_enabled == YES) && (analog_available == YES)){
		 	  source = ANALOG;
			  }
		 else if (audio_source_min == ASSIGNS){
		 	  source = ASSIGNS;
			  }
		 else
		 	source = SDI78;
		 break;
//Ali-Add End

	case ASSIGNS:
//Ali-Add Start
		 if ((sdi78_enabled == YES) && (audio_source_max == SDI78)){
		 	  source = SDI78;
			  }
		 else if ((sdi56_enabled == YES) && (audio_source_max == SDI78)){
		 	  source = SDI56;
			  }
//Ali-Add End
//Ali-Rem		 if ((sdi34_enabled == YES) && (audio_source_max == SDI34)){
		 else if ((sdi34_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
		 	  source = SDI34;
			  }
//Ali-Rem		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI34)){
		 else if ((sdi12_enabled == YES) && (audio_source_max == SDI78)){ //Ali-Add
		 	  source = SDI12;
			  }
		 else if (aes110_enabled == YES){
		 	source = AES110;
			}
		 else if (aes75_enabled == YES){
		 	 source = AES75;
			 }
		 else if ((analog_enabled == YES) && (analog_available == YES)){
		 	  source = ANALOG;
			  }
		 else 
		 	source = ASSIGNS;
		 break;
		 
	default:
			NOP();
			}
	}

  else if (mode == MODE5){
  	 MODE5_SOURCE_DECREMENT();
	 if (mode5_setup == SET3)
	 	prologic = NO;		 // IN SETUP 3 PROLOGIC DISABLE IS NO
	 else 
	 	prologic = YES;		 
	 }
}
