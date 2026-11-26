#include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
#include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.
#include <eeprom.h>		//The EEPROM read and write functions

#define UP				   	    1
#define DOWN			   	    2

#define AES75						1
#define AES110						2
#define ANALOG						3
#define SDI12						4
#define SDI34						5
//Ali-Add Start
#define SDI56						6
#define SDI78						7
//Ali-Add End
#define ASSIGNS						0
#define INTERNAL					0
#define NO							0
#define YES							1
#define SOURCE_SCREEN				1

extern unsigned char source;
extern unsigned char aes75_enabled, aes110_enabled, analog_enabled, sdi12_enabled, sdi34_enabled;
extern unsigned char inputs_enabled;
extern unsigned char screen_display;
extern unsigned char audio_source;
extern unsigned char refresh;
extern unsigned char screen;
extern unsigned char audio_source_max, audio_source_min;
extern unsigned char analog_available;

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
 WDR();
 
}
