#include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
#include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.
#include <eeprom.h>		//The EEPROM read and write functions
#include "AMS82.h"

#define CAL_MAX		   	     	 51
#define CAL_MIN 		   		 39
#define CAL_START_UP			 41
#define CAL_HUND_START			 0
#define CAL_TENS_START			 4
#define CAL_ONES_START			 1

#define Cal_Offset			 5
#define Cal_Number_Offset	 6
#define Dialnorm_Offset		 4
#define Off_Offset			 2

#define Volume_Max		   	     76

unsigned char output4_settings = IN4;
unsigned char cal_level = CAL_START_UP, cal_hundreds = CAL_HUND_START, cal_tens = CAL_TENS_START, cal_ones = CAL_ONES_START;
char output4_setup[] = {chO, chu, cht, NO4, SPACE, chI, chn, NO4, NULL};
char cal_setup[] = {chC, cha, chl, SPACE, SPACE, SPACE, chd, chB, NULL};
char dialnorm_setup[] = {chD, chn, SPACE, SPACE, chE, chn, chb, chd, NULL};
unsigned char dialnorm_settings = YES;

void PROCESS_DIALNORM_SETTINGS_INFORMATION(void);
void PROCESS_OUTPUT4_INFORMATION(void);
void PROCESS_CALIBRATION_INFORMATION(void);

/*************************************************************/
void PROCESS_DIALNORM_SETTINGS_INFORMATION(void)
{
 if (dialnorm_settings == YES){
 	*(dialnorm_setup + Dialnorm_Offset + 0) = chE;
	*(dialnorm_setup + Dialnorm_Offset + 1) = chn;
 	*(dialnorm_setup + Dialnorm_Offset + 2) = chb;
 	*(dialnorm_setup + Dialnorm_Offset + 3) = chd;
	}
 //else if (dialnorm_settings == NO){
 else{
    dialnorm_settings = NO;
	*(dialnorm_setup + Dialnorm_Offset + 0) = chD;
	*(dialnorm_setup + Dialnorm_Offset + 1) = chs;
 	*(dialnorm_setup + Dialnorm_Offset + 2) = chb;
 	*(dialnorm_setup + Dialnorm_Offset + 3) = chd;
	}
}
/*************************************************************/
void PROCESS_OUTPUT4_INFORMATION(void)
{
 if (output4_settings == MON){
 	*(output4_setup + Dialnorm_Offset + 0) = SPACE;
	*(output4_setup + Dialnorm_Offset + 1) = chM;
 	*(output4_setup + Dialnorm_Offset + 2) = cho;
 	*(output4_setup + Dialnorm_Offset + 3) = chn;
	}
 //else if (dialnorm_settings == NO){
 else{
 	output4_settings = IN4;
	*(output4_setup + Dialnorm_Offset + 0) = SPACE;
	*(output4_setup + Dialnorm_Offset + 1) = chI;
 	*(output4_setup + Dialnorm_Offset + 2) = chn;
 	*(output4_setup + Dialnorm_Offset + 3) = NO4;
	}
}
/*************************************************************/
void PROCESS_CALIBRATION_INFORMATION(void)
{
  
 cal_hundreds = cal_level/100;
 cal_tens = ((cal_level/10) - (cal_hundreds*10));
 cal_ones = cal_level - ((cal_level/10)*10);

 //*(cal_setup + dB_Offset) = chd;
 //*(cal_setup + dB_Offset + 1) = chB;
 *(cal_setup + Off_Offset + 1) = SPACE; 
 *(cal_setup + Off_Offset + 2) = SPACE;
 *(cal_setup + Off_Offset + 3) = SPACE;
				 
 if (cal_level == 0){
 	*(cal_setup + Off_Offset + 1) = chO;
	*(cal_setup + Off_Offset + 2) = chF;
	*(cal_setup + Off_Offset + 3) = chF;
	//*(cal_setup + dB_Offset) = SPACE;
 	//*(cal_setup + dB_Offset + 1) = SPACE;
 	}
 else if ((cal_level > 0) && (cal_level <= 60)){
 	*(cal_setup + Cal_Offset) = DASH;
	}
 else if (cal_level == 61){
 	*(cal_setup + Cal_Offset) = SPACE;
	}
 else if ((cal_level > 61) && (cal_level <= Volume_Max)){
 	*(cal_setup + Cal_Offset) = PLUS;
	}
 else{
 	  cal_level = 41;
	  *(cal_setup + Cal_Offset) = DASH;
	  }
	  
 switch(cal_level){
 	default:
		;
		break;
	case 1:	  		   		// -60.0
		*(cal_setup + Cal_Number_Offset) = NO6;
		*(cal_setup + Cal_Number_Offset + 1) = NO0;
		break;
	case 2:	  	  			// -59.0
		*(cal_setup + Cal_Number_Offset) = NO5;
		*(cal_setup + Cal_Number_Offset + 1) = NO9;
		break;
	case 3:	  	  			// -58.0
		*(cal_setup + Cal_Number_Offset) = NO5;
		*(cal_setup + Cal_Number_Offset + 1) = NO8;
		break;
	case 4:	  	  			// -57.0
		*(cal_setup + Cal_Number_Offset) = NO5;
		*(cal_setup + Cal_Number_Offset + 1) = NO7;
		break;
	case 5:	  	  			// -56.0
		*(cal_setup + Cal_Number_Offset) = NO5;
		*(cal_setup + Cal_Number_Offset + 1) = NO6;
		break;
	case 6:	  	  		// -55.0
		*(cal_setup + Cal_Number_Offset) = NO5;
		*(cal_setup + Cal_Number_Offset + 1) = NO5;
		break;
	case 7:	  	  		// -54.0
		*(cal_setup + Cal_Number_Offset) = NO5;
		*(cal_setup + Cal_Number_Offset + 1) = NO4;
		break;
	case 8:	  	  		// -53.0
		*(cal_setup + Cal_Number_Offset) = NO5;
		*(cal_setup + Cal_Number_Offset + 1) = NO3;
		break;
	case 9:	  	  		// -52.0
		*(cal_setup + Cal_Number_Offset) = NO5;
		*(cal_setup + Cal_Number_Offset + 1) = NO2;
		break;
	case 10:	  	  		// -51.0
		*(cal_setup + Cal_Number_Offset) = NO5;
		*(cal_setup + Cal_Number_Offset + 1) = NO1;
		break;
	case 11:	  	  		// -50.0
		*(cal_setup + Cal_Number_Offset) = NO5;
		*(cal_setup + Cal_Number_Offset + 1) = NO0;
		break;
	case 12:	  	  		// -49.0
		*(cal_setup + Cal_Number_Offset) = NO4;
		*(cal_setup + Cal_Number_Offset + 1) = NO9;
		break;
	case 13:	  	  		// -48.0
		*(cal_setup + Cal_Number_Offset) = NO4;
		*(cal_setup + Cal_Number_Offset + 1) = NO8;
		break;
	case 14:  	  			// -47.0
		*(cal_setup + Cal_Number_Offset) = NO4;
		*(cal_setup + Cal_Number_Offset + 1) = NO7;
		break;
	case 15:  	  			// -46.0
		*(cal_setup + Cal_Number_Offset) = NO4;
		*(cal_setup + Cal_Number_Offset + 1) = NO6;
		break;
	case 16:	  	  		// -45.0
		*(cal_setup + Cal_Number_Offset) = NO4;
		*(cal_setup + Cal_Number_Offset + 1) = NO5;
		break;
	case 17:	  	  		// -44.0
		*(cal_setup + Cal_Number_Offset) = NO4;
		*(cal_setup + Cal_Number_Offset + 1) = NO4;
		break;
	case 18:	  	  		// -43.0
		*(cal_setup + Cal_Number_Offset) = NO4;
		*(cal_setup + Cal_Number_Offset + 1) = NO3;
		break;
	case 19:	  	  		// -42.0
		*(cal_setup + Cal_Number_Offset) = NO4;
		*(cal_setup + Cal_Number_Offset + 1) = NO2;
		break;
	case 20:	  	  		// -41.0
		*(cal_setup + Cal_Number_Offset) = NO4;
		*(cal_setup + Cal_Number_Offset + 1) = NO1;
		break;
	case 21:	  	  		// -40.0
		*(cal_setup + Cal_Number_Offset) = NO4;
		*(cal_setup + Cal_Number_Offset + 1) = NO0;
		break;
	case 22:  	  			// -39.0
		*(cal_setup + Cal_Number_Offset) = NO3;
		*(cal_setup + Cal_Number_Offset + 1) = NO9;
		break;
	case 23:  	  			// -38.0
		*(cal_setup + Cal_Number_Offset) = NO3;
		*(cal_setup + Cal_Number_Offset + 1) = NO8;
		break;
	case 24:  	  			// -37.0
		*(cal_setup + Cal_Number_Offset) = NO3;
		*(cal_setup + Cal_Number_Offset + 1) = NO7;
		break;
	case 25:  	  			// -36.0
		*(cal_setup + Cal_Number_Offset) = NO3;
		*(cal_setup + Cal_Number_Offset + 1) = NO6;
		break;
	case 26:	  	  		// -35.0
		*(cal_setup + Cal_Number_Offset) = NO3;
		*(cal_setup + Cal_Number_Offset + 1) = NO5;
		break;
	case 27:	  	  		// -34.0
		*(cal_setup + Cal_Number_Offset) = NO3;
		*(cal_setup + Cal_Number_Offset + 1) = NO4;
		break;
	case 28:	  	  		// -33.0
		*(cal_setup + Cal_Number_Offset) = NO3;
		*(cal_setup + Cal_Number_Offset + 1) = NO3;
		break;
	case 29:	  	  		// -32.0
		*(cal_setup + Cal_Number_Offset) = NO3;
		*(cal_setup + Cal_Number_Offset + 1) = NO2;
		break;
	case 30:	  	  		// -31.0
		*(cal_setup + Cal_Number_Offset) = NO3;
		*(cal_setup + Cal_Number_Offset + 1) = NO1;
		break;
	case 31:	  	  		// -30.0
		*(cal_setup + Cal_Number_Offset) = NO3;
		*(cal_setup + Cal_Number_Offset + 1) = NO0;
		break;
	case 32:	  	  		// -29.0
		*(cal_setup + Cal_Number_Offset) = NO2;
		*(cal_setup + Cal_Number_Offset + 1) = NO9;
		break;
	case 33:	  	  		// -28.0
		*(cal_setup + Cal_Number_Offset) = NO2;
		*(cal_setup + Cal_Number_Offset + 1) = NO8;
		break;
	case 34:  	  			// -27.0
		*(cal_setup + Cal_Number_Offset) = NO2;
		*(cal_setup + Cal_Number_Offset + 1) = NO7;
		break;
	case 35:  	  			// -26.0
		*(cal_setup + Cal_Number_Offset) = NO2;
		*(cal_setup + Cal_Number_Offset + 1) = NO6;
		break;
	case 36:	  	  		// -25.0
		*(cal_setup + Cal_Number_Offset) = NO2;
		*(cal_setup + Cal_Number_Offset + 1) = NO5;
		break;
	case 37:	  	  		// -24.0
		*(cal_setup + Cal_Number_Offset) = NO2;
		*(cal_setup + Cal_Number_Offset + 1) = NO4;
		break;
	case 38:	  	  		// -23.0
		*(cal_setup + Cal_Number_Offset) = NO2;
		*(cal_setup + Cal_Number_Offset + 1) = NO3;
		break;
	case 39:	  	  		// -22.0
		*(cal_setup + Cal_Number_Offset) = NO2;
		*(cal_setup + Cal_Number_Offset + 1) = NO2;
		break;
	case 40:	  	  		// -21.0
		*(cal_setup + Cal_Number_Offset) = NO2;
		*(cal_setup + Cal_Number_Offset + 1) = NO1;
		break;
	case 41:	  	  		// -20.0
		*(cal_setup + Cal_Number_Offset) = NO2;
		*(cal_setup + Cal_Number_Offset + 1) = NO0;
		break;
	case 42:  	  			// -19.0
		*(cal_setup + Cal_Number_Offset) = NO1;
		*(cal_setup + Cal_Number_Offset + 1) = NO9;
		break;
	case 43:  	  			// -18.0
		*(cal_setup + Cal_Number_Offset) = NO1;
		*(cal_setup + Cal_Number_Offset + 1) = NO8;
		break;
	case 44:  	  			// -17.0
		*(cal_setup + Cal_Number_Offset) = NO1;
		*(cal_setup + Cal_Number_Offset + 1) = NO7;
		break;
	case 45:  	  			// -16.0
		*(cal_setup + Cal_Number_Offset) = NO1;
		*(cal_setup + Cal_Number_Offset + 1) = NO6;
		break;
	case 46:	  	  		// -15.0
		*(cal_setup + Cal_Number_Offset) = NO1;
		*(cal_setup + Cal_Number_Offset + 1) = NO5;
		break;
	case 47:	  	  		// -14.0
		*(cal_setup + Cal_Number_Offset) = NO1;
		*(cal_setup + Cal_Number_Offset + 1) = NO4;
		break;
	case 48:	  	  		// -13.0
		*(cal_setup + Cal_Number_Offset) = NO1;
		*(cal_setup + Cal_Number_Offset + 1) = NO3;
		break;
	case 49:	  	  		// -12.0
		*(cal_setup + Cal_Number_Offset) = NO1;
		*(cal_setup + Cal_Number_Offset + 1) = NO2;
		break;
	case 50:	  	  		// -11.0
		*(cal_setup + Cal_Number_Offset) = NO1;
		*(cal_setup + Cal_Number_Offset + 1) = NO1;
		break;
	case 51:	  	  		// -10.0
		*(cal_setup + Cal_Number_Offset) = NO1;
		*(cal_setup + Cal_Number_Offset + 1) = NO0;
		break;
	case 52:	  	  		// -9.0
		*(cal_setup + Cal_Number_Offset) = SPACE;
		*(cal_setup + Cal_Number_Offset + 1) = NO9;
		break;
	case 53:	  	  		// -8.0
		*(cal_setup + Cal_Number_Offset) = SPACE;
		*(cal_setup + Cal_Number_Offset + 1) = NO8;
		break;
	case 54:  	  			// -7.0
		*(cal_setup + Cal_Number_Offset) = SPACE;
		*(cal_setup + Cal_Number_Offset + 1) = NO7;
		break;
	case 55:  	  			// -6.0
		*(cal_setup + Cal_Number_Offset) = SPACE;
		*(cal_setup + Cal_Number_Offset + 1) = NO6;
		break;
	case 56:	  	  		// -5.0
		*(cal_setup + Cal_Number_Offset) = SPACE;
		*(cal_setup + Cal_Number_Offset + 1) = NO5;
		break;
	case 57:	  	  		// -4.0
		*(cal_setup + Cal_Number_Offset) = SPACE;
		*(cal_setup + Cal_Number_Offset + 1) = NO4;
		break;
	case 58:	  	  		// -3.0
		*(cal_setup + Cal_Number_Offset) = SPACE;
		*(cal_setup + Cal_Number_Offset + 1) = NO3;
		break;
	case 59:	  	  		// -2.0
		*(cal_setup + Cal_Number_Offset) = SPACE;
		*(cal_setup + Cal_Number_Offset + 1) = NO2;
		break;
	case 60:	  	  		// -1.0
		*(cal_setup + Cal_Number_Offset) = SPACE;
		*(cal_setup + Cal_Number_Offset + 1) = NO1;
		break;
	case 61:	  	  		// 0.0
		*(cal_setup + Cal_Number_Offset) = SPACE;
		*(cal_setup + Cal_Number_Offset + 1) = NO0;
		break;
	case 62:	  	  		// 1.0
		*(cal_setup + Cal_Number_Offset) = SPACE;
		*(cal_setup + Cal_Number_Offset + 1) = NO1;
		break;
	case 63:	  	  		// 2.0
		*(cal_setup + Cal_Number_Offset) = SPACE;
		*(cal_setup + Cal_Number_Offset + 1) = NO2;
		break;
	case 64:  	  			// 3.0
		*(cal_setup + Cal_Number_Offset) = SPACE;
		*(cal_setup + Cal_Number_Offset + 1) = NO3;
		break;
	case 65:  	  			// 4.0
		*(cal_setup + Cal_Number_Offset) = SPACE;
		*(cal_setup + Cal_Number_Offset + 1) = NO4;
		break;
	case 66:	  	  		// 5.0
		*(cal_setup + Cal_Number_Offset) = SPACE;
		*(cal_setup + Cal_Number_Offset + 1) = NO5;
		break;
	case 67:	  	  		// 6.0
		*(cal_setup + Cal_Number_Offset) = SPACE;
		*(cal_setup + Cal_Number_Offset + 1) = NO6;
		break;
	case 68:	  	  		// 7.0
		*(cal_setup + Cal_Number_Offset) = SPACE;
		*(cal_setup + Cal_Number_Offset + 1) = NO7;
		break;
	case 69:	  	  		// 8.0
		*(cal_setup + Cal_Number_Offset) = SPACE;
		*(cal_setup + Cal_Number_Offset + 1) = NO8;
		break;
	case 70:	  	  		// 9.0
		*(cal_setup + Cal_Number_Offset) = SPACE;
		*(cal_setup + Cal_Number_Offset + 1) = NO9;
		break;
	case 71:	  	  		// 10.0
		*(cal_setup + Cal_Number_Offset) = NO1;
		*(cal_setup + Cal_Number_Offset + 1) = NO0;
		break;
	case 72:	  	  		// 11.0
		*(cal_setup + Cal_Number_Offset) = NO1;
		*(cal_setup + Cal_Number_Offset + 1) = NO1;
		break;
	case 73:	  	  		// 12.0
		*(cal_setup + Cal_Number_Offset) = NO1;
		*(cal_setup + Cal_Number_Offset + 1) = NO2;
		break;
	case 74:	  	  		// 13.0
		*(cal_setup + Cal_Number_Offset) = NO1;
		*(cal_setup + Cal_Number_Offset + 1) = NO3;
		break;
	case 75:	  	  		// 14.0
		*(cal_setup + Cal_Number_Offset) = NO1;
		*(cal_setup + Cal_Number_Offset + 1) = NO4;
		break;
	case 76:	  	  		// 15.0
		*(cal_setup + Cal_Number_Offset) = NO1;
		*(cal_setup + Cal_Number_Offset + 1) = NO5;
		break;
	}
}
