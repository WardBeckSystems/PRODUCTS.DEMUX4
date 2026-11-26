#include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
#include "AMS82.h"

#define N 	 				 9	   
#define PUSHBUTTON_MASK 	 0xFF
#define PRESET_MASK			 0xA9
//#define UART_RECEIVE_BUFFER	 128
#define UART_RECEIVE_BUFFER	 64
#define UART_RECEIVE_BUFFER_SIZE	 UART_RECEIVE_BUFFER+1
#define UART_TRANSMIT_BUFFER 32
#define RX_BUFFER			 19
#define RX_BUFFER_SIZE		 RX_BUFFER+1
#define MODE1				 1
#define MODE2				 2
#define MODE3				 3
#define MODE4				 4
#define MODE5				 5
#define MODE_MAX			 MODE4

#define REVISION1			 NO2
#define REVISION2			 NO1
#define REVISION3			 NO2
#define REVISION4			 NO0

/* offsets used for displays */

#define Volume_Offset 		 2
#define Volume_Number_Offset 3
#define Dim_Offset 		 	 3
#define Dim_Number_Offset 	 4
#define Cal_Offset			 5
#define Cal_Number_Offset	 6
#define Dialnorm_Offset		 4
#define Audio_Offset 		 0
#define Com_Offset			 0
#define Type_Offset		 	 0
#define Video_Offset	 	 0
#define Error_Offset	 	 0
#define NoLock_Offset	 	 0
#define Preset_Offset		 7
#define Gain_Offset			 2
#define Speaker_Offset		 5
#define Mode_Offset			 6
#define Output_Offset		 5
#define dB_Offset			 6
#define Off_Offset			 2
#define VoiceOver_Offset	 7
#define PresetLR_Offset		 0
#define Monitor_Offset		 4
#define Assign_Offset		 1

/* parameters for encoders and backlight and uart */

#define Volume_Max		   	     76
#define Volume_Min 		   		 0
#define VOLUME_START_UP			 30
#define VOL_HUND_START			 0
#define VOL_TENS_START			 3
#define VOL_ONES_START			 0

#define DIM_MAX		   	     	 51
#define DIM_MIN 		   		 21
#define DIM_START_UP			 41
#define DIM_HUND_START			 0
#define DIM_TENS_START			 4
#define DIM_ONES_START			 1

#define CAL_MAX		   	     	 51
#define CAL_MIN 		   		 39
#define CAL_START_UP			 41
#define CAL_HUND_START			 0
#define CAL_TENS_START			 4
#define CAL_ONES_START			 1

#define AUDIO_SOURCE_MAX   		AES110
#define AUDIO_SOURCE_MIN   		AES75
#define REFERENCE_Max      		AES110
#define REFERENCE_Min      		INTERNAL
#define backlight_on	   		5
#define backlight_off	   		5
#define PRESET_DEBOUNCE   	  	9000
#define PUSHBUTTON_DEBOUNCE     255

#define Communication_Counter   6000
#define Communication_Counter1  16000

//#define Transmit_Counter	  	200
//#define Transmit_Counter	  	100
#define Transmit_Counter	  	25

#define Audio_Level_Offset 	 	0
#define Audio_Level_Step   	 	2.55
#define UP				   	    1
#define DOWN			   	    2
#define NO_ACTIVITY_THRESHOLD   10000
//#define NO_ACTIVITY_THRESHOLD   5000
#define CHANGE_COMMUNICATION_THRESHOLD   1000
#define LARGE_INCREMENT			3
#define CHANNELS				8
#define GAIN_MAX_TRIM			76
#define GAIN_MIN_TRIM			46
#define GAIN_OFFSET				61
#define KEY						0xAA
#define KEY_ADDRESS				255
#define KEY_ADDRESS_MODE		230
#define KEY_ASSIGN_ADDRESS		200

#define SETUP_SEQUENCE_COUNTER	0x42

#define MODE_ADDRESS			KEY_ADDRESS_MODE-1
#define OUTPUT_ADDRESS			KEY_ADDRESS_MODE-2
#define DIM_ADDRESS				KEY_ADDRESS_MODE-3
#define SPEAKER_ADDRESS			KEY_ADDRESS_MODE-4
#define OUTPUT4_ADDRESS			KEY_ADDRESS_MODE-5
#define REFERENCE_ADDRESS		KEY_ADDRESS_MODE-6
#define CALIBRATION_ADDRESS		KEY_ADDRESS_MODE-7
#define DIALNORM_ADDRESS		KEY_ADDRESS_MODE-8
#define SOURCE_ADDRESS			KEY_ADDRESS_MODE-9
#define ANALOG_ENABLED_ADDRESS	KEY_ADDRESS_MODE-10
#define AES75_ENABLED_ADDRESS	KEY_ADDRESS_MODE-11
#define AES110_ENABLED_ADDRESS	KEY_ADDRESS_MODE-12
#define SDI12_ENABLED_ADDRESS	KEY_ADDRESS_MODE-13
#define SDI34_ENABLED_ADDRESS	KEY_ADDRESS_MODE-14
//Ali-Add Start
#define SDI56_ENABLED_ADDRESS	KEY_ADDRESS_MODE-17
#define SDI78_ENABLED_ADDRESS	KEY_ADDRESS_MODE-18
//Ali-Add End
#define INPUTS_ENABLED_ADDRESS	KEY_ADDRESS_MODE-15
#define VOLUME_SETUP_ADDRESS	KEY_ADDRESS_MODE-16

#define ASSIGN1_ADDRESS			KEY_ASSIGN_ADDRESS-1
#define ASSIGN2_ADDRESS			KEY_ASSIGN_ADDRESS-2
#define ASSIGN3_ADDRESS			KEY_ASSIGN_ADDRESS-3
#define ASSIGN4_ADDRESS			KEY_ASSIGN_ADDRESS-4

extern unsigned char data_available0;
extern unsigned char uart_byte0_next;
extern unsigned char display;
extern unsigned char command3;
extern unsigned char dialnorm_pgm;
extern unsigned char mixlevel_pgm;
extern unsigned int transmit_counter0;
extern unsigned char uart_byte0;
extern unsigned char volume_hundreds;
extern unsigned char volume_tens;
extern unsigned char volume_ones;
extern unsigned char volume_hundreds1;
extern unsigned char volume_tens1;
extern unsigned char volume_ones1;
extern unsigned char mute;
extern unsigned char assign_source;
extern unsigned char assign_input;
extern unsigned char uart_tx_data0;
extern unsigned char ext_volume_ones;
extern unsigned char ext_volume_tens;
extern unsigned char ext_volume_hundreds;
extern unsigned char ext_volume_ones1;
extern unsigned char ext_volume_tens1;
extern unsigned char ext_volume_hundreds1;
extern unsigned char dim_ones;
extern unsigned char dim_tens;
extern unsigned char dim_hundreds;
extern unsigned char setup_screen_mode;
extern unsigned char output;
extern unsigned char reference;
extern unsigned char speaker;
extern unsigned char monitor_output;
extern unsigned char cal_ones;
extern unsigned char cal_tens;
extern unsigned char dialnorm_settings;
extern unsigned char output4_settings;
extern unsigned char commandL1, commandL2, commandL3;
extern unsigned char commandL4, commandL5, commandL6;
extern unsigned char commandL7, commandL8;
extern unsigned char commandR1, commandR2, commandR3;
extern unsigned char commandR4, commandR5, commandR6;
extern unsigned char commandR7, commandR8;
extern unsigned char mode5_setup;
extern unsigned char format;
extern unsigned char prologic;
extern unsigned char voiceover;
extern unsigned char extended_bitstream_request;
extern unsigned char uart_received0;
extern unsigned char uart_new_data_sorted0;
extern unsigned char uart_rx_index0;
extern unsigned char uart_rx_buffer0[UART_RECEIVE_BUFFER_SIZE];
extern unsigned int com_counter0;
extern unsigned char uart_sort_data0;
extern unsigned char uart_received_POUND0;
extern unsigned char translate_index0;
extern unsigned char rx_index_temp0;
extern unsigned char uart_received_DOLLAR0;
extern unsigned char format1;
extern unsigned char configuration1;
extern unsigned char dialnorm1;
extern unsigned char mixlevel1;
extern unsigned char frame_rate1;
extern unsigned char data_rate1;
extern unsigned char mode_select1;
extern unsigned char extended_bitstream_request_rec;
extern unsigned char dolbybitstream1;
extern unsigned char dolbysurround1;
extern unsigned char centermix1, surroundmix1;
extern unsigned char rfovermodulation1;
extern unsigned char roomtype1;
extern unsigned char samplerate1;
extern unsigned char bitdepth1;
extern unsigned char ltrtsurround1, ltrtcenter1;
extern unsigned char stereodownmix1;
extern unsigned char lorocenter1;
extern unsigned char lorosurround1;
extern unsigned char dolbysurroundex1;
extern unsigned char dolbyheadphone1;
extern unsigned char adconverter1;
extern unsigned char dynamicrange1;
extern unsigned char compression1;
extern unsigned char originalbitstream1;
extern unsigned char copyright1;
extern unsigned char dchighpass1;
extern unsigned char bandwidthlowpass1;
extern unsigned char lfelowpass1;
extern unsigned char surround3dbattn1;
extern unsigned char surround90phase1;
extern unsigned char dialnorm;
extern unsigned char configuration;
extern unsigned char mixlevel;
extern unsigned char frame_rate;
extern unsigned char data_rate;
extern unsigned char dolbybitstream;
extern unsigned char dolbysurround;
extern unsigned char centermix, surroundmix;
extern unsigned char rfovermodulation;
extern unsigned char begingain1;
extern unsigned char begingain;
extern unsigned char begingain1;
extern unsigned char begingain;
extern unsigned char roomtype;
extern unsigned char samplerate;
extern unsigned char bitdepth;
extern unsigned char copyright;
extern unsigned char originalbitstream;
extern unsigned char reference_lock;
extern unsigned char data_available1;
extern unsigned int com_counter1, transmit_counter1;
extern unsigned char uart_byte1;
extern unsigned char sdi_data_out1;
extern unsigned char sdi_check;
extern unsigned char sdi_check_counter;
extern unsigned char sdi_available;
extern unsigned char uart_received1;
extern unsigned char sdi_carrier_lock;
extern unsigned char sdi_audio_lock;
extern unsigned char sdi_data_out2;
extern unsigned char rx_buffer[RX_BUFFER_SIZE];
extern unsigned char endgain;
extern unsigned char endgain1;
extern char no_com0[];
extern unsigned char communication_refresh;
extern unsigned char communication_mode;
extern unsigned char mode;
extern unsigned char source;
extern unsigned char s_input_number;
extern unsigned char input_number;
extern unsigned char preset_index;
extern unsigned char command1, command2;
extern unsigned char preset;
extern unsigned char preset_selector;
extern unsigned char refresh;
extern unsigned char stereodownmix, ltrtsurround, lorosurround, ltrtcenter;
extern unsigned char lorocenter, dynamicrange, compression;
extern unsigned char surround90phase, adconverter, dolbyheadphone, dolbysurroundex;
extern unsigned char dchighpass, bandwidthlowpass, lfelowpass, surround3dbattn;
extern unsigned char information_refresh;
extern unsigned char analog_available;
extern unsigned char audio_source_max;
extern unsigned char HD_SD;

extern void wait_ms(int time);
extern void SIEMENS8_lcd_display1(char *data1);

void UART0_setup(void)
{
 if (communication_refresh == YES){
 	communication_refresh = NO;
	data_available0 = YES; 	 	 	// transmit data with UART when buffer is empty
	if (communication_mode == VOLUME_SCREEN){
	   uart_byte0_next = VOLUME_COM;	   
	   }	   
	else if (communication_mode == INFORMATION_SCREEN){
	   switch (display){
         case CONFIGURATION:
 		   uart_byte0_next = GENERAL_COM;	
		   break;
 		 case DIALNORM:
		   command3 = 0x30 + dialnorm_pgm;	
		   uart_byte0_next = GENERAL_COM;	
		   break; 		
 		 case MIXLEVEL:
 		   command3 = 0x30 + mixlevel_pgm;	
		   uart_byte0_next = GENERAL_COM;	
		   break; 
 		 default: 	   
 		   uart_byte0_next = GENERAL_COM;	
		   }
		 }
	else if (communication_mode == SOURCE_SCREEN){
		 uart_byte0_next = GENERAL_COM;
         }
/*	else if (communication_mode == FAVOURITE_SCREEN){
		 uart_byte0_next = FAVOURITE_COM;
		 }*/
	else if (communication_mode == LEFT_MIX_SCREEN){
		 uart_byte0_next = LEFT_MIX_COM;
		 }
	else if (communication_mode == RIGHT_MIX_SCREEN){
		 uart_byte0_next = RIGHT_MIX_COM;
		 }
	else if (communication_mode == SETUP_SCREEN){
		 uart_byte0_next = SETUP_COM;
		 }
	}
}
/***************************************************************/
void UART0_transmit_counter(void)
{
 if (data_available0 == YES){
 	if (transmit_counter0 != Transmit_Counter)
	   transmit_counter0++;
	else{
	   transmit_counter0 = 0;	   //start the transmit counter
	   //uart_received0 = 0;		   //reset uart received flag
	   switch(uart_byte0){
	   	  case VOLUME_COM:		  	// F command transmission
			 if (mode != MODE4){
			   if (uart_tx_data0 == 0){
			   	  volume_ones1 = volume_ones;
	   			  volume_tens1 = volume_tens;
	   			  volume_hundreds1 = volume_hundreds;
	   		  	  UART0_transmit(POUND);
				  }
			   else if (uart_tx_data0 == 1){
			   	  UART0_transmit(chF);
				  }
			   else if (uart_tx_data0 == 2){
			   	  if (mute == YES)
				  	 UART0_transmit(chF);
				  else
				  	  UART0_transmit(volume_hundreds1);
				  }
			   else if (uart_tx_data0 == 3){
			   	  if (mute == YES)
				  	 UART0_transmit(chF);
				  else
				  	  UART0_transmit(volume_tens1);
				  }
			   else if (uart_tx_data0 == 4){
			   	  if (mute == YES)
				  	 UART0_transmit(chF);
				  else
				  	  UART0_transmit(volume_ones1);
				  }
			   else if (uart_tx_data0 == 5){
			   	  UART0_transmit(chE);
				  }
			   else if (uart_tx_data0 == 6){
			   	  if (source == ASSIGNS)
				   { 		 			 	  	 		 //Ali-Add
				    if (assign_source > 5)				 //Ali-Add
				  	 UART0_transmit(assign_source-2); 	 //Ali-Add
				    else 								 //Ali-Add
				  	 UART0_transmit(assign_source);
				   } 							   		 //Ali-Add
				  else
				   { 		 			 	  	 		 //Ali-Add
				    if (source > 5)				 		 //Ali-Add
				  	 UART0_transmit(source-2); 	 		 //Ali-Add
				    else 								 //Ali-Add
					 UART0_transmit(source);
				   } 							   		 //Ali-Add
				  }
			   else if (uart_tx_data0 == 7){
			   	  if (source == ASSIGNS)
				  	 UART0_transmit(assign_input);
				  //else if ((mode == MODE2) && (source > AES110))
				  else if ((mode == MODE2) && (source > ANALOG))
				  	 UART0_transmit(s_input_number);
//Ali-Rem				  else if ((mode == MODE5) && ((source == SET1_SDI12) || (source == SET1_SDI34) || (source == SET2_SDI12) || (source == SET2_SDI34) || (source == SET3_SDI12) || (source == SET3_SDI34)))
				  else if ((mode == MODE5) && ((source == SET1_SDI12) || (source == SET1_SDI34) || (source == SET1_SDI56) || (source == SET1_SDI78) || (source == SET2_SDI12) || (source == SET2_SDI34) || (source == SET2_SDI56) || (source == SET2_SDI78) || (source == SET3_SDI12) || (source == SET3_SDI34) || (source == SET3_SDI56) || (source == SET3_SDI78))) //Ali-Add
				  	 UART0_transmit(s_input_number);
				  else 
				  	 UART0_transmit(input_number);
				  }
			   else if (uart_tx_data0 == 8){
			   	  UART0_transmit(DOLLAR);
				  }
			   else{
			   	  uart_tx_data0 = 0;
				  uart_byte0 = uart_byte0_next;
				  }
				}
			 else{
			    if (uart_tx_data0 == 0){
			   	  volume_ones1 = volume_ones;
	   			  volume_tens1 = volume_tens;
	   			  volume_hundreds1 = volume_hundreds;
	   		  	  
				  ext_volume_ones1 = ext_volume_ones;
	   			  ext_volume_tens1 = ext_volume_tens;
	   			  ext_volume_hundreds1 = ext_volume_hundreds;
	   		  	  UART0_transmit(POUND);
				  }
			   else if (uart_tx_data0 == 1){
			   	  UART0_transmit(chF);
				  }
			   else if (uart_tx_data0 == 2){
			   	  UART0_transmit(volume_hundreds1);
				  }
			   else if (uart_tx_data0 == 3){
			   	  UART0_transmit(volume_tens1);
				  }
			   else if (uart_tx_data0 == 4){
			   	  UART0_transmit(volume_ones1);
				  }
			   else if (uart_tx_data0 == 5){
			   	  UART0_transmit(ext_volume_hundreds1);
				  }
			   else if (uart_tx_data0 == 6){
			   	  UART0_transmit(ext_volume_tens1);
				  }
			   else if (uart_tx_data0 == 7){
			   	  UART0_transmit(ext_volume_ones1);
				  }
			   else if (uart_tx_data0 == 8){
			   	  UART0_transmit(chE);
				  }
			   else if (uart_tx_data0 == 9){
			   	  if (source == ASSIGNS)
				   { 		 			 	  	 		 //Ali-Add
				    if (assign_source > 5)				 //Ali-Add
				  	 UART0_transmit(assign_source-2); 	 //Ali-Add
				    else 								 //Ali-Add
				  	 UART0_transmit(assign_source);
				   } 							   		 //Ali-Add
				  else
				   { 		 			 	  	 		 //Ali-Add
				    if (source > 5)				 		 //Ali-Add
				  	 UART0_transmit(source-2); 	 		 //Ali-Add
				    else 								 //Ali-Add
					 UART0_transmit(source);
				   } 							   		 //Ali-Add
				  }
			   else if (uart_tx_data0 == 10){
			   	  if (source == ASSIGNS)
				  	 UART0_transmit(assign_input);
				  else 
				  	 UART0_transmit(input_number);
				  }
			   else if (uart_tx_data0 == 11){
			   	  UART0_transmit(DOLLAR);
				  }
			   else{
			   	  uart_tx_data0 = 0;
				  uart_byte0 = uart_byte0_next;
				  }
				}   
			   break;
/*		   case 2:	 		   // G command transmission
		  	   if (uart_tx_data0 == 0){
			   	  UART0_transmit(POUND);
				  }
			   else if (uart_tx_data0 == 1){
			   	  UART0_transmit(chG);
				  }
			   else if (uart_tx_data0 == 2){
			   	  UART0_transmit(preset);
				  }
			   else if (uart_tx_data0 == 3){
			   	  UART0_transmit(preset_selector);
				  }
			   else if (uart_tx_data0 == 4){
			   	  UART0_transmit(DOLLAR);
				  }
			   else{
			   	  uart_tx_data0 = 0;
				  uart_byte0 = uart_byte0_next;
				  }
			   break;*/
/*		   case FAVOURITE_COM:	 		   
		  	   if (uart_tx_data0 == 0){
			   	  UART0_transmit(POUND);
				  }
			   else if (uart_tx_data0 == 1){
			   	  UART0_transmit(chK);
				  }
			   else if (uart_tx_data0 == 2){
			   	  UART0_transmit(DialNormEnabled);
				  }
			   else if (uart_tx_data0 == 3){
			   	  UART0_transmit(MixLevelEnabled);
				  }
			   else if (uart_tx_data0 == 4){
			   	  UART0_transmit(DataRateEnabled);
				  }
			   else if (uart_tx_data0 == 5){
			   	  UART0_transmit(FrameRateEnabled);
				  }
			   else if (uart_tx_data0 == 6){
			   	  UART0_transmit(DOLLAR);
				  }
			   else{
			   	  uart_tx_data0 = 0;
				  uart_byte0 = uart_byte0_next;
				  }
			   break;*/
		  /* case 8:	 		   // G command transmission
		  	   if (uart_tx_data0 == 0){
			   	  UART0_transmit(POUND);
				  }
			   else if (uart_tx_data0 == 1){
			   	  UART0_transmit(chI);
				  }
			   else if (uart_tx_data0 == 2){
			   	  UART0_transmit(reference + 0x30);
				  }
			   else if (uart_tx_data0 == 3){
			   	  UART0_transmit(DOLLAR);
				  }
			   else{
			   	  uart_tx_data0 = 0;
				  uart_byte0 = uart_byte0_next;
				  }
			   break;*/
		   case SETUP_COM:	 		   // setup command transmission
		  	   if (uart_tx_data0 == 0){
			   	  UART0_transmit(POUND);
				  }
			   else if (uart_tx_data0 == 1){
			   	  UART0_transmit(chL);
				  }
			   else if (uart_tx_data0 == 2){
			   	  UART0_transmit(dim_hundreds);
				  }
			   else if (uart_tx_data0 == 3){
			   	  UART0_transmit(dim_tens);
				  }
			   else if (uart_tx_data0 == 4){
			   	  UART0_transmit(dim_ones);
				  }
			   else if (uart_tx_data0 == 5){
			   	  UART0_transmit(chM);
				  }
			   else if (uart_tx_data0 == 6){
			   	  UART0_transmit(setup_screen_mode);
				  }
			   else if (uart_tx_data0 == 7){
			   	  UART0_transmit(chO);
				  }
			   else if (uart_tx_data0 == 8){
			   	  UART0_transmit(output);
				  }
			   else if (uart_tx_data0 == 9){
			   	  UART0_transmit(chI);
				  }
			   else if (uart_tx_data0 == 10){
			   	  UART0_transmit(reference + 0x30);
				  }
			   else if (uart_tx_data0 == 11){
			   	  UART0_transmit(chS);
				  }
			   else if (uart_tx_data0 == 12){
			   	  UART0_transmit(speaker);
				  }
			   else if (uart_tx_data0 == 13){
			   	  UART0_transmit(chN);
				  }
			   else if (uart_tx_data0 == 14){
			   	  UART0_transmit(monitor_output);
				  }
			   else if (uart_tx_data0 == 15){
			   	  UART0_transmit(chY);
				  }
			   else if (uart_tx_data0 == 16){
			   	  UART0_transmit(cal_tens);
				  }
			   else if (uart_tx_data0 == 17){
			   	  UART0_transmit(cal_ones);
				  }
			   else if (uart_tx_data0 == 18){
			   	  UART0_transmit(chQ);
				  }
			   else if (uart_tx_data0 == 19){
			   	  UART0_transmit(dialnorm_settings);
				  }
			   else if (uart_tx_data0 == 20){
			      UART0_transmit(chZ);
				  }
			   else if (uart_tx_data0 == 21){
			      UART0_transmit(output4_settings);
				  }
			   else if (uart_tx_data0 == 22){
			   	  UART0_transmit(DOLLAR);
				  }
			   else{
			   	  uart_tx_data0 = 0;
				  uart_byte0 = uart_byte0_next;
				  }
			   break;
		   case LEFT_MIX_COM:   // J command transmissions
		  	   if (uart_tx_data0 == 0){
			   	  UART0_transmit(POUND);
				  }
			   else if (uart_tx_data0 == 1){
			   	  UART0_transmit(chJ);
				  }
			   else if (uart_tx_data0 == 2){
			   	  if (mode == MODE4)
				  	 UART0_transmit(PRESETA);
				  else
				     UART0_transmit(preset_index);
				  }
			   else if (uart_tx_data0 == 3){
			   	  UART0_transmit(command1);	  // channel L information
				  }
			   else if (uart_tx_data0 == 4){
			   	  UART0_transmit(commandL1);   // channel 1 gain information
				  }
			   else if (uart_tx_data0 == 5){
			   	  UART0_transmit(commandL2);	  // channel 2 gain information
				  }
			   else if (uart_tx_data0 == 6){
			   	  UART0_transmit(commandL3);	  // channel 3 gain information
				  }
			   else if (uart_tx_data0 == 7){
			   	  UART0_transmit(commandL4);	  // channel 4 gain information
				  }
			   else if (uart_tx_data0 == 8){
			   	  UART0_transmit(commandL5);	  // channel 5 gain information
				  }
			   else if (uart_tx_data0 == 9){
			   	  UART0_transmit(commandL6);	  // channel 6 gain information
				  }
			   else if (uart_tx_data0 == 10){
			   	  UART0_transmit(commandL7);      // channel 7 gain information
				  }
			   else if (uart_tx_data0 == 11){
			   	  UART0_transmit(commandL8);      // channel 8 gain information
				  }
			   else if (uart_tx_data0 == 12){
			   	  UART0_transmit(DOLLAR);
				  }
			   else{
			   	  uart_tx_data0 = 0;
				  uart_byte0 = uart_byte0_next;
				  }
			   break;	
		   
		   case RIGHT_MIX_COM:   // H command transmissions
		  	   if (uart_tx_data0 == 0){
			   	  UART0_transmit(POUND);
				  }
			   else if (uart_tx_data0 == 1){
			   	  UART0_transmit(chH);
				  }
			   else if (uart_tx_data0 == 2){
			   	  if (mode == MODE4)
				  	 UART0_transmit(PRESETA);
				  else
				     UART0_transmit(preset_index);
				  }
			   else if (uart_tx_data0 == 3){
			   	  UART0_transmit(command2);	  // channel R information
				  }
			   else if (uart_tx_data0 == 4){
			   	  UART0_transmit(commandR1);   // channel 1 gain information
				  }
			   else if (uart_tx_data0 == 5){
			   	  UART0_transmit(commandR2);	  // channel 2 gain information
				  }
			   else if (uart_tx_data0 == 6){
			   	  UART0_transmit(commandR3);	  // channel 3 gain information
				  }
			   else if (uart_tx_data0 == 7){
			   	  UART0_transmit(commandR4);	  // channel 4 gain information
				  }
			   else if (uart_tx_data0 == 8){
			   	  UART0_transmit(commandR5);	  // channel 5 gain information
				  }
			   else if (uart_tx_data0 == 9){
			   	  UART0_transmit(commandR6);	  // channel 6 gain information
				  }
			   else if (uart_tx_data0 == 10){
			   	  UART0_transmit(commandR7);  // channel 7 gain information
				  }
			   else if (uart_tx_data0 == 11){
			   	  UART0_transmit(commandR8);  // channel 8 gain information
				  }
			   else if (uart_tx_data0 == 12){
			   	  UART0_transmit(DOLLAR);
				  }
			   else{
			   	  uart_tx_data0 = 0;
				  uart_byte0 = uart_byte0_next;
				  }
			   break;	   
		   default:			 // GENERAL COM
		   	  if (mode != MODE4){ 
			   // A, B, E and then F command transmissions
		  	   if (uart_tx_data0 == 0){
			   	  volume_ones1 = volume_ones;
	   			  volume_tens1 = volume_tens;
	   			  volume_hundreds1 = volume_hundreds;
	   		  	  UART0_transmit(POUND);
				  }
			   else if (uart_tx_data0 == 1){
			   	  UART0_transmit(chA);
				  }
			   else if (uart_tx_data0 == 2){  // begin of May 23, 2013 added
			   	  UART0_transmit(sdi_carrier_lock);
				  }// end of May 23, 2013 added
			   else if (uart_tx_data0 == 3){ // begin May 23, 2013 all numbers (==n) incremented by 1 beyond here
			   	  UART0_transmit(chB);
				  }
			   else if (uart_tx_data0 == 4){
			   	  UART0_transmit(chC);
				  }
			   else if (uart_tx_data0 == 5){
			   	  UART0_transmit(command3);	  // program number
				  }
			   else if (uart_tx_data0 == 6){
			   	  UART0_transmit(chE);
				  }
			   else if (uart_tx_data0 == 7){
			   	  if (source == ASSIGNS)
				   { 		 			 	  	 		 //Ali-Add
				    if (assign_source > 5)				 //Ali-Add
				  	 UART0_transmit(assign_source-2); 	 //Ali-Add
				    else 								 //Ali-Add
				  	 UART0_transmit(assign_source);
				   } 							   		 //Ali-Add
				  else
				   { 		 			 	  	 		 //Ali-Add
				    if (source > 5)				 		 //Ali-Add
				  	 UART0_transmit(source-2); 	 		 //Ali-Add
				    else 								 //Ali-Add
					 UART0_transmit(source);
				   } 							   		 //Ali-Add
				  }
			   else if (uart_tx_data0 == 8){
			   	  if (source == ASSIGNS)
				  	 UART0_transmit(assign_input);
				  //else if ((mode == MODE2) && (source > AES110))
				  else if ((mode == MODE2) && (source > ANALOG))
				  	 UART0_transmit(s_input_number);
//Ali-Rem				  else if ((mode == MODE5) && ((source == SET1_SDI12) || (source == SET1_SDI34) || (source == SET2_SDI12) || (source == SET2_SDI34) || (source == SET3_SDI12) || (source == SET3_SDI34)))
				  else if ((mode == MODE5) && ((source == SET1_SDI12) || (source == SET1_SDI34) || (source == SET1_SDI56) || (source == SET1_SDI78) || (source == SET2_SDI12) || (source == SET2_SDI34) || (source == SET2_SDI56) || (source == SET2_SDI78) || (source == SET3_SDI12) || (source == SET3_SDI34) || (source == SET3_SDI56) || (source == SET3_SDI78))) //Ali-Add
				  	 UART0_transmit(s_input_number);
				  else 
				  	 UART0_transmit(input_number);
				  }
			   else if (uart_tx_data0 == 9){
			   	  UART0_transmit(chF);
				  }
			   else if (uart_tx_data0 == 10){
			   	  if (mute == YES)
				  	 UART0_transmit(chF);
				  else
				  	  UART0_transmit(volume_hundreds1);
				  }
			   else if (uart_tx_data0 == 11){
			   	  if (mute == YES)
				  	 UART0_transmit(chF);
				  else
				  	  UART0_transmit(volume_tens1);
				  }
			   else if (uart_tx_data0 == 12){
			   	  if (mute == YES)
				  	 UART0_transmit(chF);
				  else
				  	  UART0_transmit(volume_ones1);
				  }
			   else if (uart_tx_data0 == 13){
			   	  UART0_transmit(chG);
				  }
			   else if (uart_tx_data0 == 14){
			   	  UART0_transmit(preset);
				  }
				  
			   else if (uart_tx_data0 == 15){
			   	  UART0_transmit(preset_selector);
				  }
			   else if (uart_tx_data0 == 16){
			   	  UART0_transmit(chP);
				  }
			   else if (uart_tx_data0 == 17){
			   	  if ((mode == MODE5) && (mode5_setup == SET3))
				  	 UART0_transmit(NO);  	 // prologic disable is NO
  				  else if (format == PCM)
				  	 UART0_transmit(prologic);
				  else
				  	 UART0_transmit(YES);	  // prologic is only used in PCM audio inputs
				  }
			   else if (uart_tx_data0 == 18){
			   	  UART0_transmit(chV);
				  }
			   else if (uart_tx_data0 == 19){
			   	  UART0_transmit(voiceover);	
				  }
			   else if (uart_tx_data0 == 20){
			   	  UART0_transmit(chX);
				  }
			   else if (uart_tx_data0 == 21){
			   	  UART0_transmit(extended_bitstream_request);
				  }
			   else if (uart_tx_data0 == 22){ // end of May 23, 2013 increment (==1) by 1. 
			   	  UART0_transmit(DOLLAR);
				  }
			   else{
			   	  uart_tx_data0 = 0;
				  uart_byte0 = uart_byte0_next;
				  }
				}
			 else{
			   // A, B, E and then F command transmissions
		  	   if (uart_tx_data0 == 0){
			   	  volume_ones1 = volume_ones;
	   			  volume_tens1 = volume_tens;
	   			  volume_hundreds1 = volume_hundreds;
	   		  	  ext_volume_ones1 = ext_volume_ones;
	   			  ext_volume_tens1 = ext_volume_tens;
	   			  ext_volume_hundreds1 = ext_volume_hundreds;
	   		  	  
				  UART0_transmit(POUND);
				  }
			   else if (uart_tx_data0 == 1){
			   	  UART0_transmit(chA);
				  }
			   else if (uart_tx_data0 == 2){
			   	  UART0_transmit(chB);
				  }
			   else if (uart_tx_data0 == 3){
			   	  UART0_transmit(chC);
				  }
			   else if (uart_tx_data0 == 4){
			   	  UART0_transmit(command3);	  // program number
				  }
			   else if (uart_tx_data0 == 5){
			   	  UART0_transmit(chE);
				  }
			   else if (uart_tx_data0 == 6){
			   	  if (source == ASSIGNS)
				   { 		 			 	  	 		 //Ali-Add
				    if (assign_source > 5)				 //Ali-Add
				  	 UART0_transmit(assign_source-2); 	 //Ali-Add
				    else 								 //Ali-Add
				  	 UART0_transmit(assign_source);
				   } 							   		 //Ali-Add
				  else
				   { 		 			 	  	 		 //Ali-Add
				    if (source > 5)				 		 //Ali-Add
				  	 UART0_transmit(source-2); 	 		 //Ali-Add
				    else 								 //Ali-Add
					 UART0_transmit(source);
				   } 							   		 //Ali-Add
				  }
			   else if (uart_tx_data0 == 7){
			   	  if (source == ASSIGNS)
				  	 UART0_transmit(assign_input);
				  else 
				  	 UART0_transmit(input_number);
				  }
			   else if (uart_tx_data0 == 8){
			   	  UART0_transmit(chF);
				  }
			   else if (uart_tx_data0 == 9){
			   	  UART0_transmit(volume_hundreds1);
				  }
			   else if (uart_tx_data0 == 10){
			   	  UART0_transmit(volume_tens1);
				  }
			   else if (uart_tx_data0 == 11){
			   	  UART0_transmit(volume_ones1);
				  }
			   else if (uart_tx_data0 == 12){
			   	  UART0_transmit(ext_volume_hundreds1);
				  }
			   else if (uart_tx_data0 == 13){
			   	  UART0_transmit(ext_volume_tens1);
				  }
			   else if (uart_tx_data0 == 14){
			   	  UART0_transmit(ext_volume_ones1);
				  }
			   else if (uart_tx_data0 == 15){
			   	  UART0_transmit(chG);
				  }
			   else if (uart_tx_data0 == 16){
			   	  UART0_transmit(preset);
				  }
				  
			   else if (uart_tx_data0 == 17){
			   	  UART0_transmit(preset_selector);
				  }
			   else if (uart_tx_data0 == 18){
			   	  UART0_transmit(chP);
				  }
			   else if (uart_tx_data0 == 19){
			   	  if ((mode == MODE5) && (mode5_setup == SET3))
				  	 UART0_transmit(NO);  	 // prologic disable is NO
				  else if (format == PCM)
				  	 UART0_transmit(prologic);
				  else
				  	 UART0_transmit(YES);	  // prologic is only used in PCM audio inputs
				  }
			   else if (uart_tx_data0 == 20){
			   	  UART0_transmit(chX);
				  }
			   else if (uart_tx_data0 == 21){
			   	  UART0_transmit(extended_bitstream_request);
				  }
			   else if (uart_tx_data0 == 22){
			   	  UART0_transmit(DOLLAR);
				  }
			   else{
			   	  uart_tx_data0 = 0;
				  uart_byte0 = uart_byte0_next;
				  }
				}
			}
	   }
	}
}
//Ali-Rem End */
/***************************************************************/
unsigned char UART0_receive(void)
{
 unsigned char i;
 unsigned char dummy;
 
	/* wait for data to be recieved */
	if ((UCSR0A & 0x80) != 0){	//RXC0 is bit 7
		/* get and return received data from buffer */
		if ((UCSR0A & 0x1C) == 0){ //Checking for Parity, Framing and Buffer Errors
		   i = UDR0;
		   uart_received0++;
		   }
		else{
			dummy = UDR0;
			//SIEMENS8_lcd_display1(error);
			UART0_RX_RESET();			//restart UART0 receiver
			}
	}
 return i;
}
/****************************************************************/
void UART0_transmit(unsigned char data)
{
 if ((UCSR0A & 0x20) != 0){	  // UDRE0 is bit 5, buffer is empty?
	UDR0 = data;
	uart_tx_data0++;
	//com_counter0 = 0;
	}
}
/****************************************************************/
void UART0_RX_RESET(void)
{
 UCSR0B &= ~0x10;			//disable RXEN
 wait_ms(500);
 UCSR0B |= 0x10;			//enable RXEN
}		
/*************************************************************/
void UART0_receive_buffer(unsigned char data)
{
 if (uart_received0 != 0){
 	uart_received0--;
	uart_new_data_sorted0++;
 	if (uart_rx_index0 == UART_RECEIVE_BUFFER){
 	   uart_rx_index0 = 0;
	   uart_rx_buffer0[uart_rx_index0] = data;
	   }
 	else{
 	   uart_rx_index0++;
	   uart_rx_buffer0[uart_rx_index0] = data;
	   }
	}
}
/*************************************************************/
void UART0_translate(unsigned char *data_buffer)
{
 unsigned char index2=0;
 unsigned char i=0;
  
 
  if ((uart_new_data_sorted0 != 0) && (uart_sort_data0 == NO)){
 	com_counter0 = 0;
	uart_new_data_sorted0--;
	if ((uart_received_POUND0 == NO) && (*(data_buffer + translate_index0) == POUND)){
		 	//POUND_index = data_buffer + translate_index0;	   // hold index for sorting purposes
			uart_received_POUND0 = YES;
			rx_index_temp0 = 0;
			if (translate_index0 == UART_RECEIVE_BUFFER)
			   translate_index0 = 0;
			else
			   translate_index0++;
			}
	else if ((uart_received_DOLLAR0 == NO) && (uart_received_POUND0 == YES)){
	   if (*(data_buffer + translate_index0) == DOLLAR){
		 	//DOLLAR_index = data_buffer + translate_index0;	   // hold index for sorting purposes
			uart_received_DOLLAR0 = YES;
			uart_sort_data0 = YES;		 					   // dollar has been received sort data
			if (translate_index0 == UART_RECEIVE_BUFFER)
			   translate_index0 = 0;
			else
			   translate_index0++;
			}
		else{
			rx_buffer[rx_index_temp0] = *(data_buffer + translate_index0);
			rx_index_temp0++;
			if (translate_index0 == UART_RECEIVE_BUFFER)
			   translate_index0 = 0;
			else
			   translate_index0++;
			}
    	}
	
	else{
		 if (translate_index0 == UART_RECEIVE_BUFFER)
	   	 	translate_index0 = 0;
		else
	   		translate_index0++;
		}
	}
	
	else{
	  if ((uart_received_POUND0 == YES) && (uart_received_DOLLAR0 == YES)){
	   uart_received_POUND0 = NO;
	   uart_received_DOLLAR0 = NO;
	   uart_sort_data0 = NO;
	   if ((rx_buffer[0] == chA) && (rx_buffer[2] == chB) && (rx_buffer[4] == chC) && (rx_buffer[7] == chD) && (rx_buffer[9] == chR) && (rx_buffer[11] == chT)){  
		   	  format1 = rx_buffer[1];
			  configuration1 = rx_buffer[3];
			  dialnorm1 = rx_buffer[6];
			  mixlevel1 = rx_buffer[8];
			  frame_rate1 = rx_buffer[10];
			  data_rate1 = rx_buffer[12];
			  mode_select1 = rx_buffer[17];
			  if (rx_buffer[13] == chX){
			  	 extended_bitstream_request_rec = rx_buffer[14];
				 if (extended_bitstream_request_rec == chA)
				 	dolbybitstream1 = rx_buffer[15];
				 if (extended_bitstream_request_rec == chB)
				 	dolbysurround1 = rx_buffer[15];
                 if (extended_bitstream_request_rec == chC)
				 	centermix1 = rx_buffer[15];
				 if (extended_bitstream_request_rec == chD)
				 	surroundmix1 = rx_buffer[15];
				 if (extended_bitstream_request_rec == chE)
				 	rfovermodulation1 = rx_buffer[15];
				 //if (extended_bitstream_request_rec == chF)
				 //	begingain1 = rx_buffer[15];
				 //if (extended_bitstream_request_rec == chG)
				 //	endgain1 = rx_buffer[15];
				 if (extended_bitstream_request_rec == chH)
				 	roomtype1 = rx_buffer[15];
				 if (extended_bitstream_request_rec == chI)
				 	samplerate1 = rx_buffer[15];
				 if (extended_bitstream_request_rec == chJ)
				 	bitdepth1 = rx_buffer[15];
				 if (extended_bitstream_request_rec == chK)
				 	ltrtsurround1 = rx_buffer[15];
                 if (extended_bitstream_request_rec == chL)
				 	ltrtcenter1 = rx_buffer[15];
				 if (extended_bitstream_request_rec == chM)
				 	stereodownmix1 = rx_buffer[15];
				 if (extended_bitstream_request_rec == chN)
				 	lorocenter1 = rx_buffer[15];
				 if (extended_bitstream_request_rec == chO)
				 	lorosurround1 = rx_buffer[15];
				 if (extended_bitstream_request_rec == chP)
				 	dolbysurroundex1 = rx_buffer[15];
				 if (extended_bitstream_request_rec == chQ)
				 	dolbyheadphone1 = rx_buffer[15];
				 if (extended_bitstream_request_rec == chR)
				 	adconverter1 = rx_buffer[15];
				 if (extended_bitstream_request_rec == chS)
				 	dynamicrange1 = rx_buffer[15];
				 if (extended_bitstream_request_rec == chT)
				 	compression1 = rx_buffer[15];
				 if (extended_bitstream_request_rec == chU)
				 	originalbitstream1 = rx_buffer[15];
                 if (extended_bitstream_request_rec == chV)
				 	copyright1 = rx_buffer[15];
				 if (extended_bitstream_request_rec == chW)
				 	dchighpass1 = rx_buffer[15];
				 if (extended_bitstream_request_rec == chX)
				 	bandwidthlowpass1 = rx_buffer[15];
				 if (extended_bitstream_request_rec == chY)
				 	lfelowpass1 = rx_buffer[15];
				 if (extended_bitstream_request_rec == chZ)
				 	surround3dbattn1 = rx_buffer[15];
				 if (extended_bitstream_request_rec == chF)
				 	surround90phase1 = rx_buffer[15];
				 					
				 //refresh = YES;
				 }
				 
			  if (mode_select1 != mode){
			  	 uart_byte0 = SETUP_COM;
				 }
			  if (format1 != format){
			  	 format = format1;
				 refresh = YES;
				 }
			  if ((command3 == rx_buffer[5]) && (dialnorm1 != dialnorm)){ // command3 is the program number
			  	 dialnorm = dialnorm1;
				 refresh = YES;
			  	 }
			  if (configuration1 != configuration){
			  	 configuration = configuration1;
				 refresh = YES;
			  	 }
			  if (mixlevel1 != mixlevel){
			  	 mixlevel = mixlevel1;
				 refresh = YES;
			  	 }
			  if (frame_rate1 != frame_rate){
			  	 frame_rate = frame_rate1;
				 refresh = YES;
			  	 }
			  if (data_rate1 != data_rate){
			  	 data_rate = data_rate1;
				 refresh = YES;
			  	 }
			  if (dolbybitstream1 != dolbybitstream){
			  	 dolbybitstream = dolbybitstream1;
				 refresh = YES;
				 }
			  if (dolbysurround1 != dolbysurround){
			  	 dolbysurround = dolbysurround1;
				 refresh = YES;
				 }
			  if (centermix1 != centermix){
			  	 centermix = centermix1;
				 refresh = YES;
				 }
			  if (surroundmix1 != surroundmix){
			  	 surroundmix = surroundmix1;
				 refresh = YES;
				 }
			  if (rfovermodulation1 != rfovermodulation){
			  	 rfovermodulation = rfovermodulation1;
				 refresh = YES;
				 }
			  if (begingain1 != begingain){
			  	 begingain = begingain1;
				 refresh = YES;
				 }
			  if (endgain1 != endgain){
			  	 endgain = endgain1;
				 refresh = YES;
				 }
			  if (roomtype1 != roomtype){
			  	 roomtype = roomtype1;
				 refresh = YES;
				 }
              if (samplerate1 != samplerate){
			  	 samplerate = samplerate1;
				 refresh = YES;
				 }
			  
			  if (bitdepth1 != bitdepth){
			  	 bitdepth = bitdepth1;
				 refresh = YES;
				 }	 	
				
			  if (ltrtsurround1 != ltrtsurround){
			  	 ltrtsurround = ltrtsurround1;
				 refresh = YES;
				 }	 	
			  
			  if (ltrtcenter1 != ltrtcenter){
			  	 ltrtcenter = ltrtcenter1;
				 refresh = YES;
				 }
				
			  if (stereodownmix1 != stereodownmix){
			  	 stereodownmix = stereodownmix1;
				 refresh = YES;
				 }
			  
			  if (lorocenter1 != lorocenter){
			  	 lorocenter = lorocenter1;
				 refresh = YES;
				 }
			  
			  if (lorosurround1 != lorosurround){
			  	 lorosurround = lorosurround1;
				 refresh = YES;
				 }
			  
			  if (dolbysurroundex1 != dolbysurroundex){
			  	 dolbysurroundex = dolbysurroundex1;
				 refresh = YES;
				 }
			  
			  if (dolbyheadphone1 != dolbyheadphone){
			  	 dolbyheadphone = dolbyheadphone1;
				 refresh = YES;
				 }	 	
			  
			  if (adconverter1 != adconverter){
			  	 adconverter = adconverter1;
				 refresh = YES;
				 }
				
			  if (dynamicrange1 != dynamicrange){
			  	 dynamicrange = dynamicrange1;
				 refresh = YES;
				 }
			  
			  if (compression1 != compression){
			  	 compression = compression1;
				 refresh = YES;
				 }
			  
			  if (originalbitstream1 != originalbitstream){
			  	 originalbitstream = originalbitstream1;
				 refresh = YES;
				 }
			  
			  if (copyright1 != copyright){
			  	 copyright = copyright1;
				 refresh = YES;
				 }
			  
			  if (dchighpass1 != dchighpass){
			  	 dchighpass = dchighpass1;
				 refresh = YES;
				 }	 	
			  
			  if (bandwidthlowpass1 != bandwidthlowpass){
			  	 bandwidthlowpass = bandwidthlowpass1;
				 refresh = YES;
				 }
				
			  if (lfelowpass1 != lfelowpass){
			  	 lfelowpass = lfelowpass1;
				 refresh = YES;
				 }
			  
			  if (surround3dbattn1 != surround3dbattn){
			  	 surround3dbattn = surround3dbattn1;
				 refresh = YES;
				 }
			  
			  if (surround90phase1 != surround90phase){
			  	 surround90phase = surround90phase1;
				 refresh = YES;
				 }
			  
			  while (i < RX_BUFFER){
			 	   rx_buffer[i] = 0;
				   i++;
				   }
			  }
	   
	   else if ((rx_buffer[0] == chA) && (rx_buffer[2] == chB) && (rx_buffer[4] == chI)){  
		   	  format1 = rx_buffer[1];
			  configuration1 = rx_buffer[3];
			  reference_lock = rx_buffer[5] - 0x30;
			  if (format1 != format){
			  	 format = format1;
				 refresh = YES;
				 }
			  if (configuration1 != configuration){
			  	 configuration = configuration1;
				 refresh = YES;
			  	 }
			  
			  while (i < RX_BUFFER){
			 	   rx_buffer[i] = 0;
				   i++;
				   }
			  }
	   /*else if ((rx_buffer[0] == chA) && (rx_buffer[2] == chB) && (rx_buffer[4] == chC)){  
		   	  format1 = rx_buffer[1];
			  configuration1 = rx_buffer[3];
			  dialnorm1 = rx_buffer[6];
			  if (format1 != format){
			  	 format = format1;
				 refresh = YES;
				 }
			  if ((command3 == rx_buffer[5]) && (dialnorm1 != dialnorm)){ // command3 is the program number
			  	 dialnorm = dialnorm1;
				 refresh = YES;
			  	 }
			  if (configuration1 != configuration){
			  	 configuration = configuration1;
				 refresh = YES;
			  	 }
			  }*/
		else{
			 uart_received_POUND0 = NO;
	   		 uart_received_DOLLAR0 = NO;
	   		 uart_sort_data0 = NO;
			 rx_index_temp0 = 0;
	    	 
			 while (i < RX_BUFFER){
			 	   rx_buffer[i] = 0;
				   i++;
				   }
			 }
		
		}
		
	  else if (uart_received_POUND0 != YES){
	   uart_received_POUND0 = NO;
	   uart_received_DOLLAR0 = NO;
	   uart_sort_data0 = NO;
	   rx_index_temp0 = 0;
	   }
	}
}
/***************************************************************/
void UART0_com_check(void)
{
 	if (com_counter0 != Communication_Counter)
	   com_counter0++;
	else{
	   com_counter0 = 0;	   //start the com counter
	   information_refresh = YES;
	   //uart_tx_data0 = 0;
	   //uart_received_DOLLAR0 = YES;
	   SIEMENS8_lcd_display1(no_com0);
	   }
} 
/***************************************************************/
void UART1_transmit_counter(void)
{
 if (data_available1 == YES){
 	if (transmit_counter1 != Transmit_Counter)
	   transmit_counter1++;
	else{
	   transmit_counter1 = 0;	   //start the transmit counter
	   com_counter1 = 0;
	   if (uart_byte1 == 0){
	   	  //PORTD |= 0x10; 	   	   // turn on transmit mode
	   	  UART1_transmit(sdi_data_out1);
		  uart_byte1 = 1;
		  }
	   
	   else if (uart_byte1 == 1){
	   	  if (sdi_check == 0)
		  	 UART1_transmit(SDI_BOARD_AVAILABLE);
		  else
		  	 UART1_transmit(sdi_data_out2);
		  
		  //while ((UCSR1A & 0x20) == 0)	  // UDRE0 is bit 5, buffer is empty?
		  //		;
		  
		  //wait_ms(15);
		  //PORTD &= ~0x10; 	   	   // turn off transmit mode
	      uart_byte1 = 0;
		  data_available1 = NO;
		  
		  if (sdi_check == 0){
		  	 sdi_check_counter++;
		  	 if (sdi_check_counter == 10){
			 	sdi_check = 1;
				if (analog_available == YES)
				   audio_source_max = ANALOG;
				else
					audio_source_max = AES110;
				uart_byte1 = 3;
				sdi_available = NO;
				if (source > AES110)
				   source = AES75;
				}	
		  	 }
		  }

		}
	}
}
/****************************************************************/
unsigned char UART1_receive(void)
{
 unsigned char i;
 unsigned char dummy;
 
	/* wait for data to be recieved */
	if ((UCSR1A & 0x80) != 0){	//RXC0 is bit 7
		/* get and return received data from buffer */
		if ((UCSR1A & 0x1C) == 0){ //Checking for Parity, Framing and Buffer Errors
		   i = UDR1;
		   uart_received1++;
		   //SIEMENS8_lcd_display1(com_good);
		   com_counter1 = 0;
		   }
		else{
			dummy = UDR1;
			//SIEMENS8_lcd_display1(error);
			UART1_RX_RESET();			//restart UART0 receiver
			}
	}
 return i;
}
/****************************************************************/
void UART1_transmit(unsigned char data)
{
 if ((UCSR1A & 0x20) != 0){	  // UDRE0 is bit 5, buffer is empty?
	UDR1 = data;
	//uart_tx_data1++;
	}
}
/****************************************************************/
void UART1_RX_RESET(void)
{
 UCSR1B &= ~0x10;			//disable RXEN
 wait_ms(500);
 UCSR1B |= 0x10;			//enable RXEN
}		
/*************************************************************/
void UART1_translate(unsigned char data1)
{
 if ((data_available1 == NO) && (sdi_check == 0)){
  	if (uart_received1 != 0){
 	   data_available1 = YES;
	   uart_received1 = 0;

   	   if ((data1 & 0xE0) != 0){
		 sdi_check = 1;	 // sdi board is available
//Ali-Rem  		 audio_source_max = SDI34;
 		 audio_source_max = SDI78; //Ali-Add
		 sdi_available = YES;
		 }
	   }
    }
 
  else if (uart_received1 != 0){
      data_available1 = YES;
	  uart_received1 = 0;
	  
	  if ((data1 & BIT6) == 0){
	   	 if (HD_SD == SD)
		 	refresh = YES;
		 HD_SD = HD;
		 }
	  else{
	   	 if (HD_SD == HD)
		 	refresh = YES;
		 HD_SD = SD;
		 }
	   
	  if ((data1 & SDI_CARRIER_MASK) == 0){
	   	 if (sdi_carrier_lock == NO)
		 	refresh = YES;
		 sdi_carrier_lock = YES;
		 }
	  else{
	   	 if (sdi_carrier_lock == YES)
		 	refresh = YES;
		 sdi_carrier_lock = NO;
		 }
	   
	  if ((data1 & SDI_AUDIO_MASK) == 0){
	  	 if (sdi_audio_lock == NO)
		 	refresh = YES;
	   	 sdi_audio_lock = YES;
		 }
	  else{
	   	 if (sdi_audio_lock == YES)
		 	refresh = YES;
		 sdi_audio_lock = NO;
	   	 }
   	  }

 else{
 	sdi_data_out2 = 0x70; 
	if (sdi_check != 0){
       if (mode == MODE2){
	      if ((source == SDI12) && (input_number == NO1))
	   	  	 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	      else if ((source == SDI12) && (input_number == NO2))
	   	  	 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	   	  else if ((source == SDI12) && (input_number == NO3))
	   	  	 //sdi_data_out1 = 0xF0 | SDI_SOURCE3;
			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
			 
	   	  else if ((source == SDI12) && (input_number == NO4))
	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE3;
			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
			 
	   
	   	  else if ((source == SDI34) && (input_number == NO1))
	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	   	  else if ((source == SDI34) && (input_number == NO2))
	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	   	  else if ((source == SDI34) && (input_number == NO3))
	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE7;
			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
			 
	   	  else if ((source == SDI34) && (input_number == NO4))
	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE7;
			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
//Ali-Add Start			 
	   	  else if ((source == SDI56) && (input_number == NO1))
	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	   	  else if ((source == SDI56) && (input_number == NO2))
	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	   	  else if ((source == SDI56) && (input_number == NO3))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	   	  else if ((source == SDI56) && (input_number == NO4))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;

	   	  else if ((source == SDI78) && (input_number == NO1))
	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	   	  else if ((source == SDI78) && (input_number == NO2))
	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	   	  else if ((source == SDI78) && (input_number == NO3))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	   	  else if ((source == SDI78) && (input_number == NO4))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
//Ali-Add End */			 
			 
		  }
	   else if ((mode == MODE1) && (source == ASSIGNS)){
	   	  if ((assign_source == SDI12) && (assign_input == NO1))
	   	  	 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	      else if ((assign_source == SDI12) && (assign_input == NO2))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	   	  else if ((assign_source == SDI12) && (assign_input == NO3))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	   	  else if ((assign_source == SDI12) && (assign_input == NO4))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	   
	   	  else if ((assign_source == SDI34) && (assign_input == NO1))
	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	   	  else if ((assign_source == SDI34) && (assign_input == NO2))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	   	  else if ((assign_source == SDI34) && (assign_input == NO3))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	   	  else if ((assign_source == SDI34) && (assign_input == NO4))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
//Ali-Add Start
	   	  else if ((assign_source == SDI56) && (assign_input == NO1))
	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	   	  else if ((assign_source == SDI56) && (assign_input == NO2))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	   	  else if ((assign_source == SDI56) && (assign_input == NO3))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	   	  else if ((assign_source == SDI56) && (assign_input == NO4))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;

	   	  else if ((assign_source == SDI78) && (assign_input == NO1))
	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	   	  else if ((assign_source == SDI78) && (assign_input == NO2))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	   	  else if ((assign_source == SDI78) && (assign_input == NO3))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	   	  else if ((assign_source == SDI78) && (assign_input == NO4))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
//Ali-Add End */			 
		  }
		  
//Ali-Rem	   else if ((mode == MODE5) && ((source == SET1_SDI12) || (source == SET1_SDI34))){
	   else if ((mode == MODE5) && ((source == SET1_SDI12) || (source == SET1_SDI34) || (source == SET1_SDI56) || (source == SET1_SDI78))){ //Ali-Add
	      if ((source == SET1_SDI12) && (input_number == NO1))
	   	  	 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	      else if ((source == SET1_SDI12) && (input_number == NO2))
	   	  	 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	   	  else if ((source == SET1_SDI12) && (input_number == NO3))
	   	  	 //sdi_data_out1 = 0xF0 | SDI_SOURCE3;
			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
			 
	   	  else if ((source == SET1_SDI12) && (input_number == NO4))
	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE3;
	   		 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
			 
	   	  else if ((source == SET1_SDI34) && (input_number == NO1))
	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	   	  else if ((source == SET1_SDI34) && (input_number == NO2))
	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	   	  else if ((source == SET1_SDI34) && (input_number == NO3))
	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE7;
			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	   	  else if ((source == SET1_SDI34) && (input_number == NO4))
	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE7;
			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
//Ali-Add Start			 
	   	  else if ((source == SET1_SDI56) && (input_number == NO1))
	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	   	  else if ((source == SET1_SDI56) && (input_number == NO2))
	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	   	  else if ((source == SET1_SDI56) && (input_number == NO3))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	   	  else if ((source == SET1_SDI56) && (input_number == NO4))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;

	   	  else if ((source == SET1_SDI78) && (input_number == NO1))
	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	   	  else if ((source == SET1_SDI78) && (input_number == NO2))
	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	   	  else if ((source == SET1_SDI78) && (input_number == NO3))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	   	  else if ((source == SET1_SDI78) && (input_number == NO4))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
//Ali-Add End */
			 
		  }
	   else if (mode == MODE5){
	   	  if (((source == SET2_SDI12) || (source == SET3_SDI12)) && (input_number == NO1))
	   	  	 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	      else if (((source == SET2_SDI12) || (source == SET3_SDI12)) && (input_number == NO2))
	   	  	 //sdi_data_out1 = 0xF0 | SDI_SOURCE2;
			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	   	  else if (((source == SET2_SDI12) || (source == SET3_SDI12)) && (input_number == NO3))
	   	  	 //sdi_data_out1 = 0xF0 | SDI_SOURCE3;
			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	   	  else if (((source == SET2_SDI12) || (source == SET3_SDI12)) && (input_number == NO4))
	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE4;
			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	   
	   	  else if (((source == SET2_SDI34) || (source == SET3_SDI34)) && (input_number == NO1))
	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	   	  else if (((source == SET2_SDI34) || (source == SET3_SDI34)) && (input_number == NO2))
	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE6;
			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	   	  else if (((source == SET2_SDI34) || (source == SET3_SDI34)) && (input_number == NO3))
	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE7;
			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	   	  else if (((source == SET2_SDI34) || (source == SET3_SDI34)) && (input_number == NO4))
	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE8;
			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
//Ali-Add Start
	   	  else if (((source == SET2_SDI56) || (source == SET3_SDI56)) && (input_number == NO1))
	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	   	  else if (((source == SET2_SDI56) || (source == SET3_SDI56)) && (input_number == NO2))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	   	  else if (((source == SET2_SDI56) || (source == SET3_SDI56)) && (input_number == NO3))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	   	  else if (((source == SET2_SDI56) || (source == SET3_SDI56)) && (input_number == NO4))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;

	   	  else if (((source == SET2_SDI78) || (source == SET3_SDI78)) && (input_number == NO1))
	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	   	  else if (((source == SET2_SDI78) || (source == SET3_SDI78)) && (input_number == NO2))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	   	  else if (((source == SET2_SDI78) || (source == SET3_SDI78)) && (input_number == NO3))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	   	  else if (((source == SET2_SDI78) || (source == SET3_SDI78)) && (input_number == NO4))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
//Ali-Add End */
		  }
	   else{
	   	  if ((source == SDI12) && (input_number == NO1))
	   	  	 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	      else if ((source == SDI12) && (input_number == NO2))
	   	  	 //sdi_data_out1 = 0xF0 | SDI_SOURCE2;
			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	   	  else if ((source == SDI12) && (input_number == NO3))
	   	  	 //sdi_data_out1 = 0xF0 | SDI_SOURCE3;
			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	   	  else if ((source == SDI12) && (input_number == NO4))
	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE4;
			 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	   
	   	  else if ((source == SDI34) && (input_number == NO1))
	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	   	  else if ((source == SDI34) && (input_number == NO2))
	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE6;
			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	   	  else if ((source == SDI34) && (input_number == NO3))
	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE7;
			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	   	  else if ((source == SDI34) && (input_number == NO4))
	   	     //sdi_data_out1 = 0xF0 | SDI_SOURCE8;
			 sdi_data_out1 = 0xF0 | SDI_SOURCE5;
//Ali-Add Start
	   	  else if ((source == SDI56) && (input_number == NO1))
	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	   	  else if ((source == SDI56) && (input_number == NO2))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	   	  else if ((source == SDI56) && (input_number == NO3))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	   	  else if ((source == SDI56) && (input_number == NO4))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE2;

	   	  else if ((source == SDI78) && (input_number == NO1))
	   	     sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	   	  else if ((source == SDI78) && (input_number == NO2))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	   	  else if ((source == SDI78) && (input_number == NO3))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
	   	  else if ((source == SDI78) && (input_number == NO4))
			 sdi_data_out1 = 0xF0 | SDI_SOURCE6;
//Ali-Add End */
		  }
	}
	else
	   sdi_data_out1 = 0xE0 | SDI_BOARD_AVAILABLE;
	}
}
/***************************************************************/
void UART1_com_check(void)
{
 	if (com_counter1 != Communication_Counter1)
	   com_counter1++;
	else{
	   com_counter1 = 0;	   //start the com counter
	   data_available1 = YES;
	   //SIEMENS8_lcd_display1(no_com0);
	   }
} 
/*************************************************************/
