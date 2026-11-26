//MLC8AM V2.04 Front Board Revision
//February 13, 2007

//128K of Program Flash
//4k of EEPROM and SRAM

#include <iom128v.h>	//The ATMEGA128 header file supplied by ICC AVR
#include <macros.h>		//The Asm-to-C header file for common functions such as NOP, WDR etc.
#include <eeprom.h>		//The EEPROM read and write functions

#include "xspi.h" //Ali-Add

/*******************************************************************/
/*	These are declarations of Constants 			   			   */
/*******************************************************************/
/* number of characters per line in display 8 CHARACTERS PLUS NULL*/

#define N 	 				 9	   
#define UART_RECEIVE_BUFFER	 255
#define UART_RECEIVE_BUFFER_SIZE UART_RECEIVE_BUFFER+1
#define RX_BUFFER			 47
#define RX_BUFFER_SIZE		 RX_BUFFER+1
#define MODE1				 1
#define MODE2				 2
#define MODE3				 3
#define MODE4				 4
#define MODE5				 5
#define MODE_MAX			 MODE4

#define REVISION1			 NO2
#define REVISION2			 NO0
#define REVISION3			 NO1
#define REVISION4			 NO0

#define NUMBER_OF_DIALS		 9
#define BIT_COUNTER_LONG	 32
#define BIT_COUNTER_INT		 16
#define NumberOfLeds		 25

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

//#define Volume_Max		   	     76
#define Volume_Max				255
#define Volume_Min 		   		 0
#define VOLUME_START_UP			 30
#define VOL_HUND_START			 0
#define VOL_TENS_START			 3
#define VOL_ONES_START			 0
//#define DIVISOR					 (Volume_Max/NumberOfLeds)
#define DIVISOR					8

#define VOL_HUND_MAX			 1
#define VOL_TENS_MAX			 26
#define VOL_ONES_MAX			 10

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
//#define PRESET_DEBOUNCE   	  	9000
#define ENCODER_MAX		   	    254

#define Communication_Counter   6000
//#define Transmit_Counter	  	200
//#define Transmit_Counter	  	100
//#define Transmit_Counter	  	50
//#define Transmit_Counter	  	25
#define Transmit_Counter	  	2

#define Audio_Level_Offset 	 	0
#define Audio_Level_Step   	 	2.55
#define UP				   	    1
#define DOWN			   	    2
#define NO_ACTIVITY_THRESHOLD   5000
#define CHANGE_COMMUNICATION_THRESHOLD   1000
#define LARGE_INCREMENT			3
#define CHANNELS				8
//#define GAIN_MAX_TRIM			76
#define GAIN_MAX_TRIM			255
//#define GAIN_MIN_TRIM			46
#define GAIN_MIN_TRIM			0
#define GAIN_OFFSET				61
#define GAIN_HUND_START			0
#define GAIN_TENS_START			6
#define GAIN_ONES_START			1
#define KEY						0xAA
#define KEY_ADDRESS				255
#define KEY_ADDRESS_MODE		230
#define KEY_ASSIGN_ADDRESS		200

#define SETUP_SEQUENCE_COUNTER	0x42

#define MODE_ADDRESS			KEY_ADDRESS_MODE-1
#define OUTPUT_ADDRESS			KEY_ADDRESS_MODE-2
#define DIM_ADDRESS				KEY_ADDRESS_MODE-3
#define SPEAKER_ADDRESS			KEY_ADDRESS_MODE-4
#define MONITOR_ADDRESS			KEY_ADDRESS_MODE-5
#define REFERENCE_ADDRESS		KEY_ADDRESS_MODE-6
#define CALIBRATION_ADDRESS		KEY_ADDRESS_MODE-7
#define DIALNORM_ADDRESS		KEY_ADDRESS_MODE-8
#define SOURCE_ADDRESS			KEY_ADDRESS_MODE-9
#define ANALOG_ENABLED_ADDRESS	KEY_ADDRESS_MODE-10
#define AES75_ENABLED_ADDRESS	KEY_ADDRESS_MODE-11
#define AES110_ENABLED_ADDRESS	KEY_ADDRESS_MODE-12
#define SDI12_ENABLED_ADDRESS	KEY_ADDRESS_MODE-13
#define SDI34_ENABLED_ADDRESS	KEY_ADDRESS_MODE-14
#define INPUTS_ENABLED_ADDRESS	KEY_ADDRESS_MODE-15

#define ASSIGN1_ADDRESS			KEY_ASSIGN_ADDRESS-1
#define ASSIGN2_ADDRESS			KEY_ASSIGN_ADDRESS-2
#define ASSIGN3_ADDRESS			KEY_ASSIGN_ADDRESS-3
#define ASSIGN4_ADDRESS			KEY_ASSIGN_ADDRESS-4

/* parameters for optrex characters */

#define chA	  	  		 			0x41
#define chB	  	  		 			0x42
#define chC	  	  		 			0x43
#define chD	  	  		 			0x44
#define chE  	  		 			0x45
#define chF	  	  		 			0x46
#define chG	  	  		 			0x47
#define chH	  	  		 			0x48
#define chI	  	  		 			0x49
#define chJ	  	  		 			0x4A
#define chK	  	  		 			0x4B
#define chL	  	  		 			0x4C
#define chM	  	  		 			0x4D
#define chN	  	  		 			0x4E
#define chO	  	  		 			0x4F
#define chP  	  		 			0x50
#define chQ	  	  		 			0x51
#define chR	  	  		 			0x52
#define chS	  	  		 			0x53
#define chT	  	  		 			0x54
#define chU	  	  		 			0x55
#define chV	  	  		 			0x56
#define chW	  	  		 			0x57
#define chX	  	  		 			0x58
#define chY	  	  		 			0x59
#define chZ	  	  		 			0x5A

#define cha	  	  		 			0x61
#define chb	  	  		 			0x62
#define chc	  	  		 			0x63
#define chd	  	  		 			0x64
#define che	  	  		 			0x65
#define chf	  	  		 			0x66
#define chg	  	  		 			0x67
#define chh	  	  		 			0x68
#define chi	  	  		 			0x69
#define chj	  	  		 			0x6A
#define chk	  	  		 			0x6B
#define chl	  	  		 			0x6C
#define chm	  	  		 			0x6D
#define chn	  	  		 			0x6E
#define cho	  	  		 			0x6F
#define chp	  	  		 			0x70
#define chq	  	  		 			0x71
#define chr	  	  		 			0x72
#define chs	  	  		 			0x73
#define cht	  	  		 			0x74
#define chu	  	  		 			0x75
#define chv	  	  		 			0x76
#define chw	  	  		 			0x77
#define chx	  	  		 			0x78
#define chy	  	  		 			0x79
#define chz	  	  		 			0x7A

#define NO0							0x30
#define NO1							0x31
#define NO2							0x32
#define NO3							0x33
#define NO4							0x34
#define NO5							0x35
#define NO6							0x36
#define NO7							0x37
#define NO8							0x38
#define NO9							0x39

#define SPACE						0x20
#define COLON						0x58
#define PLUS						0x2B
#define DOT							0x2E
#define F_SLASH						0x2F
#define DASH						0x2D
#define NULL						0x00
#define OPEN_BRACKET				0x28
#define CLOSED_BRACKET				0x29
#define POUND						0x23
#define EQUAL						0x3D
#define DOLLAR						0x24
#define ACK							0x06
#define PERCENT						0x25
#define QUESTION					0x3F

#define VOLUME_BAR					0x7F
#define VOLUME_BAR1					0x81
#define VOLUME_BAR2					0x82
#define VOLUME_BAR3					0x83
#define VOLUME_BAR4					0x84
#define VOLUME_BAR5					0x85
#define OMEGA						0x12

#define NO							0
#define YES							1
#define LEFT						0
#define RIGHT						1
#define LEFT_AND_RIGHT				2
#define LEFT_PLUS_RIGHT				3
#define LEFT_AND_RIGHT_OFF			255
#define NOT_APPLICABLE				255
#define ADD							1
#define DELETE						0
#define ON							1
#define OFF							0
#define SPEAKER						1
#define LEFT_RIGHT_OUTPUT			0

#define FIXED						1
#define VARIABLE					0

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

#define SET1_ANALOG					10
#define SET1_AES75					11
#define SET1_AES110					12
#define SET1_SDI12					13
#define SET1_SDI34					14
#define SET2_ANALOG					15
#define SET2_AES75					16
#define SET2_AES110					17
#define SET2_SDI12					18
#define SET2_SDI34					19
#define SET3_ANALOG					20
#define SET3_AES75					21
#define SET3_AES110					22
#define SET3_SDI12					23
#define SET3_SDI34					24

#define SET1						1
#define SET2						2
#define SET3						3

#define	NO_LOCK						0
#define PCM							1
#define DOLBYDIGITAL				2
#define DOLBYE						3

#define CONFIGURATION				0
#define DIALNORM					1
#define FRAMERATE					2
#define DATARATE					3
#define BITDEPTH					4
#define SAMPLERATE					5
#define DOLBYBITSTREAM				6
#define DOLBYSURROUND				7
#define CENTERMIX					8
#define SURROUNDMIX					9
#define RFMODULATION				10
#define MIXLEVEL					11
#define ROOMTYPE					12
#define ORIGINALBITSTREAM			13
#define COPYRIGHT					14
#define STEREODOWNMIX				15
#define LTRTSURROUND				16
#define LTRTCENTER					17
#define LOROCENTER					18
#define LOROSURROUND				19
#define DOLBYSURROUNDEX				20
#define DOLBYHEADPHONE				21
#define ADCONVERTER					22
#define DYNAMICRANGE				23
#define COMPRESSION					24
#define DCHIGHPASS					25
#define BANDWIDTHLOWPASS			26
#define LFELOWPASS					27
#define SURROUND3DBATTN				28
#define SURROUND90PHASE				29
#define BEGINGAIN					30
#define ENDGAIN						31

#define PROGRAM1					1
#define PROGRAM2					2
#define PROGRAM3					3
#define PROGRAM4					4
#define PROGRAM5					5
#define PROGRAM6					6
#define PROGRAM7					7
#define PROGRAM8					8

#define GENERAL_COM					0
//#define VOLUME_COM					1
#define FAVOURITE_COM				2
#define LEFT_MIX_COM				3
#define RIGHT_MIX_COM				4
#define SETUP_COM					5

#define INFORMATION_SCREEN			0
#define SOURCE_SCREEN				1
#define PRESET_SCREEN				3
#define VOLUME_SCREEN				10
#define LEFT_MIX_SCREEN				11
#define RIGHT_MIX_SCREEN			12
#define VOICE_OVER_SCREEN			13

#define SYSTEM_SETUP_SCREEN			100
#define SETUP_SCREEN				101
#define INPUT_SCREEN				102
#define ASSIGN_SETUP_SCREEN			103
#define VERSION_SCREEN				104
#define EXIT_SCREEN					105

#define VERSION_DISPLAY_SCREEN		120
#define EXIT_VERSION_SCREEN			121

#define EXIT_METADATA_SCREEN		149
#define METADATA_ALL_SCREEN			150
//#define MIX_LEVEL_SCREEN			151
//#define DIAL_NORM_SCREEN			152
//#define DATA_RATE_SCREEN			153
//#define FRAME_RATE_SCREEN			154
#define INFORMATION1_SCREEN			151
#define INFORMATION2_SCREEN			152
#define INFORMATION3_SCREEN			153

#define EXIT_INPUT_SCREEN			170
#define AES75_DISPLAY_SCREEN		171
#define AES110_DISPLAY_SCREEN		172
#define ANALOG_DISPLAY_SCREEN		173
#define SDI12_DISPLAY_SCREEN		174
#define SDI34_DISPLAY_SCREEN		175

#define EXIT_SYSTEM_SCREEN			246
#define MODE_SCREEN					247
#define REFERENCE_SCREEN			248
#define DIALNORM_SCREEN				249
#define OUTPUT_SCREEN				250
#define CALIBRATION_SCREEN			251
#define SPEAKER_SCREEN				252
#define MONITOR_SCREEN				253
#define DIM_SCREEN					254
#define FAVOURITE_SCREEN			255

#define PRESETA						0
#define PRESETB						1
#define PRESETC						2
#define PRESETD						3
#define NO_PRESET					255

#define PRESETD_MASK				0x01
#define PRESETC_MASK				0x04
#define PRESETB_MASK				0x10
#define PRESETA_MASK				0x80
#define INPUT12_MASK				0x40

#define CHANNEL1					0
#define CHANNEL2					1
#define CHANNEL3					2
#define CHANNEL4					3
#define CHANNEL5					4
#define CHANNEL6					5
#define CHANNEL7					6
#define CHANNEL8					7

#define AES75_1						0
#define AES75_2						1
#define AES75_3						2
#define AES75_4						3
#define AES110_1					4
#define AES110_2					5
#define AES110_3					6
#define AES110_4					7
#define ANALOG_1					8
#define ANALOG_2					9
#define ANALOG_3					10
#define ANALOG_4					11
#define SDI_1						12
#define SDI_2						13
#define SDI_3						14
#define SDI_4						15
#define SDI_5						16
#define SDI_6						17	 
#define SDI_7						18
#define SDI_8						19

#define ASSIGN1_SCREEN				0
#define ASSIGN2_SCREEN				1
#define ASSIGN3_SCREEN				2
#define ASSIGN4_SCREEN				3
#define EXIT_ASSIGN_SCREEN			4

#define SDI_SOURCE1					0x00
#define SDI_SOURCE2					0x01
#define SDI_SOURCE3					0x02
#define SDI_SOURCE4					0x03
#define SDI_SOURCE5					0x04
#define SDI_SOURCE6					0x05
#define SDI_SOURCE7					0x06
#define SDI_SOURCE8					0x07
#define SDI_BOARD_AVAILABLE			0x08

#define SDI_CARRIER_MASK			0x02
#define SDI_AUDIO_MASK				0x01

#define HD							0
#define SD							1

#define BIT31				0x80000000
#define BIT30				0x40000000
#define BIT29				0x20000000
#define BIT28				0x10000000
#define BIT27				0x08000000
#define BIT26				0x04000000
#define BIT25				0x02000000
#define BIT24				0x01000000

#define BIT23				0x800000
#define BIT22				0x400000
#define BIT21				0x200000
#define BIT20				0x100000
#define BIT19				0x080000
#define BIT18				0x040000
#define BIT17				0x020000
#define BIT16				0x010000

#define BIT15				0x8000
#define BIT14				0x4000
#define BIT13				0x2000
#define BIT12				0x1000
#define BIT11				0x0800
#define BIT10				0x0400
#define BIT9				0x0200
#define BIT8				0x0100

#define BIT7				0x80
#define BIT6				0x40
#define BIT5				0x20
#define BIT4				0x10
#define BIT3				0x08
#define BIT2				0x04
#define BIT1				0x02
#define BIT0				0x01

#define GAIN1_COM			0
#define GAIN2_COM			1
#define GAIN3_COM			2
#define GAIN4_COM			3
#define GAIN5_COM			4
#define GAIN6_COM			5
#define GAIN7_COM			6
#define GAIN8_COM			7
#define VOLUME_COM			8

#define PB_LED1_OFF			PORTE &= ~BIT4
#define PB_LED1_ON			PORTE |= BIT4
#define PB_LED2_OFF			PORTE &= ~BIT5
#define PB_LED2_ON			PORTE |= BIT5
#define PB_LED3_OFF			PORTE &= ~BIT6
#define PB_LED3_ON			PORTE |= BIT6
#define PB_LED4_OFF			PORTE &= ~BIT7
#define PB_LED4_ON			PORTE |= BIT7
//Ali-Add Start
#define PB_LED5_OFF			PORTE &= ~BIT3
#define PB_LED5_ON			PORTE |= BIT3
#define PB_LED6_OFF			PORTE &= ~BIT2
#define PB_LED6_ON			PORTE |= BIT2
//Ali-Add End

#define PRESET_PB1			pb_temp & BIT4
#define PRESET_PB2			pb_temp & BIT5
//#define PRESET_PB3			pb_temp & BIT6
//#define PRESET_PB4			pb_temp & BIT7
#define MODE1_PB			mode_temp & BIT6  // 5.1 button
#define MODE4_PB			mode_temp & BIT7  // st button
//Ali-Add Start
#define SDI_PB1				pb_temp2 & BIT1
#define SDI_PB2				pb_temp2 & BIT2
//Ali-Add End

//Ali-Rem #define PUSHBUTTON_MASK		0xF0
#define PUSHBUTTON_MASK		0xF6 //Ali-Add
#define PRESET_MASK			0x30
#define PRESET_SEND_MASK	0x80
#define PRESET_READ_MASK	0xC0
#define MODE_MASK			0xC0
#define SDI_MASK			0x06 //Ali-Add

//with respect to the ATMEGA128
#define STROBE_READ_LOW     PORTB &= ~BIT6	 	  
#define STROBE_READ_HIGH    PORTB |= BIT6		 
#define DATA_READ			PINB & BIT2
#define DATA_READ1			PINB & BIT3
#define DATA_READ2			PINB & BIT4
#define	altera_reset 		BIT4	//PD4

//#define STROBE_WRITE_LOW    PORTB &= ~BIT0	 	  
//#define STROBE_WRITE_HIGH   PORTB |= BIT0		 
//#define ALTERA_CLOCK_LOW    PORTB &= ~BIT2	 	  
//#define ALTERA_CLOCK_HIGH   PORTB |= BIT2		 
#define ALTERA_DATA_WRITE_LOW	 PORTB &= ~BIT1
#define ALTERA_DATA_WRITE_HIGH   PORTB |= BIT1

#define STROBE_WRITE_LOW    PORTB &= ~BIT2	 	  
#define STROBE_WRITE_HIGH   PORTB |= BIT2		 
#define ALTERA_CLOCK_LOW    PORTB &= ~BIT0	 	  
#define ALTERA_CLOCK_HIGH   PORTB |= BIT0

//#define XCK_4M9512
#define XCK_8M000

#ifdef XCK_4M9512
#define COMMUNICATION_COUNTER	  1500
#define COMMUNICATION_COUNTER1	  7500
#define RX_CONSTANT				  100
#define PRESET_DEBOUNCE			  4500
#define PUSHBUTTON_DEBOUNCE       255
#endif

#ifdef XCK_8M000
#define COMMUNICATION_COUNTER	  3000
#define COMMUNICATION_COUNTER1	  15000
//#define RX_CONSTANT				  200
//#define RX_CONSTANT				  50
//#define RX_CONSTANT				  20
#define RX_CONSTANT_IDLE		  20
#define RX_CONSTANT_RX			  100
#define PRESET_DEBOUNCE			  6000
#define PUSHBUTTON_DEBOUNCE       255
#endif

//#define RX_CONSTANT				  20
#define FLASH_CONSTANT				  300
#define FLASH_SHIFT					  3

#define MUTE_HOLD_CONSTANT			  3
#define MUTE_GAIN_HOLD_CONSTANT		  2

#define DIM_SECTION1				  6
#define DIM_SECTION2				  5
#define DIM_SECTION3				  3
#define DIM_SECTION1_THRESHOLD		  7
#define DIM_SECTION2_THRESHOLD		  5
#define DIM_SECTION3_THRESHOLD		  3

//Ali-Add Start
#define GROUP12						  0
#define GROUP34						  1
//Ali-Add End
/*******************************************************************/
/*	These are declarations of the Subroutines 		 			   */
/*******************************************************************/

void initialization(void);
void port_init(void);
void DATA_initialization(void);

// these are the subroutines pertaining to the UART

void uart0_init(void);
void UART0_setup(void);
void UART0_transmit_counter(void);
void UART0_transmit(unsigned char data);
void UART0_translate(unsigned char *data_buffer);
void UART0_com_check(void);
unsigned char UART0_receive(void);
void UART0_receive_buffer(unsigned char data);
void UART0_RX_RESET(void);

void UART0_flush(void);
void UART0_disable(void);
void UART0_enable(void);

void uart1_init(void);
void UART1_transmit(unsigned char data);
void UART1_transmit_counter(void);
unsigned char UART1_receive(void);
void UART1_RX_RESET(void);
void UART1_translate(unsigned char data);
void UART1_com_check(void);

// these are the subroutines pertaining to the ENCODERS

void TRANSLATE_ENCODER1(unsigned char encoder1);
void TRANSLATE_ENCODER2(unsigned char encoder2);
void TRANSLATE_ENCODER3(unsigned char encoder1);
void TRANSLATE_ENCODER4(unsigned char encoder1);
void TRANSLATE_ENCODER5(unsigned char encoder1);
void TRANSLATE_ENCODER6(unsigned char encoder1);
void TRANSLATE_ENCODER7(unsigned char encoder1);
void TRANSLATE_ENCODER8(unsigned char encoder1);
void TRANSLATE_ENCODER9(unsigned char encoder1);

void ALTERA_RESET(unsigned int delay);			//proto power up reset
void ALTERA_write(void);   	   					//shift bits into altera
void ALTERA_read(void);							//shift 120 bits out store in altera1-18
//Ali-Rem unsigned char read_data(void);					//read byte from altera , used by altera read
//Ali-Rem unsigned char read_data1(void);					//read byte from altera , used by altera read
//Ali-Rem unsigned char read_data2(void);					//read byte from altera , used by altera read
void write_data(unsigned char data_out);
void write_data_long(unsigned long data_out);
void write_data_int(unsigned int data_out);

unsigned char MASTER_VOLUME(unsigned char encoder_data_action);
unsigned char GAIN_CONTROL_1(unsigned char encoder_data_action);
unsigned char GAIN_CONTROL_2(unsigned char encoder_data_action);
unsigned char GAIN_CONTROL_3(unsigned char encoder_data_action);
unsigned char GAIN_CONTROL_4(unsigned char encoder_data_action);
unsigned char GAIN_CONTROL_5(unsigned char encoder_data_action);
unsigned char GAIN_CONTROL_6(unsigned char encoder_data_action);
unsigned char GAIN_CONTROL_7(unsigned char encoder_data_action);
unsigned char GAIN_CONTROL_8(unsigned char encoder_data_action);

void LEDS_OFF(void);
void SAVE_PRESET1(void);
void SAVE_PRESET2(void);
void SAVE_PRESET3(void);
void SAVE_PRESET4(void);
void RECALL_PRESET1(void);
void RECALL_PRESET2(void);
void RECALL_PRESET3(void);
void RECALL_PRESET4(void);

unsigned char READ_SWITCHES(unsigned char data);
unsigned char INVERT_DATA(unsigned char data);
void TRANSLATE_PUSHBUTTONS(void);
void DEBOUNCE_PUSHBUTTONS(void);
void TRANSLATE_SWITCHES(unsigned char data);
void PROCESS_PUSHBUTTONS(void);

void FLASH_LEDS(void);
signed long MSB_LED(unsigned long data_out);
signed long DIM_LED_BAR_DOT(unsigned long data_out); // hold bar and master led
signed long DIM_LED_BAR(unsigned long data_out); // hold bar
void RESET_SOURCE(void);
void RESET_MODE(void);

void uart1_init(void);
void UART1_transmit(unsigned char data);
void UART1_transmit_counter(void);
unsigned char UART1_receive(void);
void UART1_RX_RESET(void);
void UART1_translate(unsigned char data);
void UART1_com_check(void);

/*******************************************************************/
/*	These are declarations of Variables		   	   				   */
/*******************************************************************/
//Ali-Add Start
unsigned char test1;
unsigned char test2;
//Ali-Add End

unsigned int com_counter0, transmit_counter0 = 0;
unsigned int com_counter1, transmit_counter1 = 0;
unsigned char start_timer = NO;
unsigned char start_com_timer = NO;

unsigned char data_available1 = YES, uart_tx_data1, uart_byte1 = 1;
unsigned char uart_received1, sdi_carrier_lock = YES, sdi_audio_lock = YES;
//unsigned char sdi_data_in, sdi_check = 0, sdi_check_counter = 0;
unsigned char sdi_data_in, sdi_check = 1, sdi_check_counter = 0;
unsigned char sdi_data_out1 = 0xF0, sdi_data_out2 = SDI_SOURCE1;
unsigned char HD_SD = 0;

unsigned char data_available0 = NO, uart_byte0 = GENERAL_COM, uart_byte0_next = GENERAL_COM, uart_received_dollar = YES;
unsigned char information_refresh = NO;
unsigned char uart_rx_buffer0[UART_RECEIVE_BUFFER_SIZE];
unsigned char uart_rx_index0 = UART_RECEIVE_BUFFER, uart_tx_index0 = 0, uart_received0 = 0;
unsigned char uart_tx_data0, uart_rx_data0, rx_index_temp0 = 0;
unsigned char tx_send_data0 = 0, rx_index0 = 0;
unsigned char uart_sort_data0 = 0, uart_new_data_sorted0 = 0;
unsigned char uart_received_POUND0 = NO, uart_received_DOLLAR0 = NO;
unsigned char translate_index0 = 0, POUND_index = 0, DOLLAR_index = 0;
unsigned char rx_buffer[RX_BUFFER_SIZE];

unsigned char ALTERA1, ALTERA2, ALTERA3, ALTERA4, ALTERA5, ALTERA6;
unsigned char ALTERA7, ALTERA8, ALTERA9, ALTERA10, ALTERA11, ALTERA12;
unsigned char ALTERA13, ALTERA14, ALTERA15, ALTERA16, ALTERA17, ALTERA18;

unsigned char gain1 = 61, gain2 = 61, gain3 = 61;
unsigned char gain4 = 61, gain5 = 61, gain6 = 61;
unsigned char gain7 = 61, gain8 = 61;

unsigned char pgain1 = 61, pgain2 = 61, pgain3 = 61;
unsigned char pgain4 = 61, pgain5 = 61, pgain6 = 61;
unsigned char pgain7 = 61, pgain8 = 61, pvolume = 30;

unsigned char new_gain1_data = NO;
unsigned char new_gain2_data = NO;
unsigned char new_gain3_data = NO;
unsigned char new_gain4_data = NO;
unsigned char new_gain5_data = NO;
unsigned char new_gain6_data = NO;
unsigned char new_gain7_data = NO;
unsigned char new_gain8_data = NO;
unsigned char new_volume_data = NO;
unsigned char new_preset_data = NO;
unsigned char new_mode_data = NO;
unsigned char new_source_data = NO;

unsigned char gain1_take = NO;
unsigned char gain2_take = NO;
unsigned char gain3_take = NO;
unsigned char gain4_take = NO;
unsigned char gain5_take = NO;
unsigned char gain6_take = NO;
unsigned char gain7_take = NO;
unsigned char gain8_take = NO;
unsigned char volume_take = NO;
unsigned char preset_take = NO;
unsigned char mode_take = NO;
unsigned char source_take = NO;
unsigned char group_take = NO; //Ali-Add

unsigned char response0 = NO;
unsigned char pb_temp, switch_preset, read_information = NO, send_information = NO;
unsigned char pb_temp2; //Ali-Add
unsigned char preset1, mode_select1;
unsigned char source_hold;
unsigned char group_hold; //Ali-Add

unsigned char gain1_hundreds = GAIN_HUND_START, gain1_tens = GAIN_TENS_START, gain1_ones = GAIN_ONES_START;
unsigned char gain2_hundreds = GAIN_HUND_START, gain2_tens = GAIN_TENS_START, gain2_ones = GAIN_ONES_START;
unsigned char gain3_hundreds = GAIN_HUND_START, gain3_tens = GAIN_TENS_START, gain3_ones = GAIN_ONES_START;
unsigned char gain4_hundreds = GAIN_HUND_START, gain4_tens = GAIN_TENS_START, gain4_ones = GAIN_ONES_START;
unsigned char gain5_hundreds = GAIN_HUND_START, gain5_tens = GAIN_TENS_START, gain5_ones = GAIN_ONES_START;
unsigned char gain6_hundreds = GAIN_HUND_START, gain6_tens = GAIN_TENS_START, gain6_ones = GAIN_ONES_START;
unsigned char gain7_hundreds = GAIN_HUND_START, gain7_tens = GAIN_TENS_START, gain7_ones = GAIN_ONES_START;
unsigned char gain8_hundreds = GAIN_HUND_START, gain8_tens = GAIN_TENS_START, gain8_ones = GAIN_ONES_START;

unsigned char gain1_hundreds1 = GAIN_HUND_START, gain1_tens1 = GAIN_TENS_START, gain1_ones1 = GAIN_ONES_START;
unsigned char gain2_hundreds1 = GAIN_HUND_START, gain2_tens1 = GAIN_TENS_START, gain2_ones1 = GAIN_ONES_START;
unsigned char gain3_hundreds1 = GAIN_HUND_START, gain3_tens1 = GAIN_TENS_START, gain3_ones1 = GAIN_ONES_START;
unsigned char gain4_hundreds1 = GAIN_HUND_START, gain4_tens1 = GAIN_TENS_START, gain4_ones1 = GAIN_ONES_START;
unsigned char gain5_hundreds1 = GAIN_HUND_START, gain5_tens1 = GAIN_TENS_START, gain5_ones1 = GAIN_ONES_START;
unsigned char gain6_hundreds1 = GAIN_HUND_START, gain6_tens1 = GAIN_TENS_START, gain6_ones1 = GAIN_ONES_START;
unsigned char gain7_hundreds1 = GAIN_HUND_START, gain7_tens1 = GAIN_TENS_START, gain7_ones1 = GAIN_ONES_START;
unsigned char gain8_hundreds1 = GAIN_HUND_START, gain8_tens1 = GAIN_TENS_START, gain8_ones1 = GAIN_ONES_START;

unsigned char communication_mode = INFORMATION_SCREEN, communication_refresh;
unsigned int communication_monitor_counter;

unsigned char preset = NO0, preset0 = NO0;
unsigned char new_data = NO, new_data1 = NO;
unsigned char preset_pb1 = 0;

unsigned char level=15, audio=0, volume=VOLUME_START_UP, refresh, mute_level = VOLUME_START_UP;
unsigned char volume_hundreds = VOL_HUND_START, volume_tens = VOL_TENS_START, volume_ones = VOL_ONES_START;
unsigned char volume_hundreds1 = VOL_HUND_START, volume_tens1 = VOL_TENS_START, volume_ones1 = VOL_ONES_START;

unsigned char master_mute = NO;
unsigned char ch1_mute = NO;
unsigned char ch2_mute = NO;
unsigned char ch3_mute = NO;
unsigned char ch4_mute = NO;
unsigned char ch5_mute = NO;
unsigned char ch6_mute = NO;
unsigned char ch7_mute = NO;
unsigned char ch8_mute = NO;

unsigned char pgain1_monitor = NO;
unsigned char pgain2_monitor = NO;
unsigned char pgain3_monitor = NO;
unsigned char pgain4_monitor = NO;
unsigned char pgain5_monitor = NO;
unsigned char pgain6_monitor = NO;
unsigned char pgain7_monitor = NO;
unsigned char pgain8_monitor = NO;
unsigned char pvolume_monitor = NO;

unsigned char update_gain1 = YES;
unsigned char update_gain2 = YES;
unsigned char update_gain3 = YES;
unsigned char update_gain4 = YES;
unsigned char update_gain5 = YES;
unsigned char update_gain6 = YES;
unsigned char update_gain7 = YES;
unsigned char update_gain8 = YES;
unsigned char update_volume = YES;
unsigned char update = 1;

unsigned char pmode_select = NO;
unsigned char mode_select = MODE1;
unsigned char group_select = GROUP12; //Ali-Add
unsigned char pgroup_select = NO; //Ali-Add
unsigned char mode_temp = 0;
unsigned char mode_hold;

unsigned char source_select = AES110;
unsigned char psource_select = NO;
unsigned char source_select1;
unsigned char source_mode = NO;
unsigned char source_press = NO;

unsigned int activity_counter = 0;

unsigned char receptions = 0;
unsigned char rx_constant = RX_CONSTANT_IDLE;
unsigned char pushbuttons;
unsigned char pb_release, pb_counter;
unsigned int preset_counter;
unsigned int preset_counter1;
unsigned char pushbuttons, pb=NO, input_refresh=YES;
unsigned char preset_press = NO;

unsigned char gain_lock = NO;

unsigned int flash_count = 0;
unsigned char led_flash_status = ON;
unsigned char loss_of_com =  YES;

unsigned char knob_activity = NO;
unsigned char sdi34_enabled = NO;

unsigned char mute_rotations = MUTE_HOLD_CONSTANT;
unsigned char mute1_rotations = MUTE_GAIN_HOLD_CONSTANT;
unsigned char mute2_rotations = MUTE_GAIN_HOLD_CONSTANT;
unsigned char mute3_rotations = MUTE_GAIN_HOLD_CONSTANT;
unsigned char mute4_rotations = MUTE_GAIN_HOLD_CONSTANT;
unsigned char mute5_rotations = MUTE_GAIN_HOLD_CONSTANT;
unsigned char mute6_rotations = MUTE_GAIN_HOLD_CONSTANT;
unsigned char mute7_rotations = MUTE_GAIN_HOLD_CONSTANT;
unsigned char mute8_rotations = MUTE_GAIN_HOLD_CONSTANT;

typedef struct {
		unsigned int dial_pwr;
		long dial_leds;
		} dial_data;
		
dial_data dial_information[NUMBER_OF_DIALS];
//long CONVERT_DIAL_INFORMATION(unsigned char data_in, unsigned char mute_data);
long CONVERT_DIAL_INFORMATION(unsigned char data_in);

unsigned char knob_count = 0;
unsigned char dim_enabled = NO;

// from common.c

extern void wait_ms(int time);
extern void wait_us(int time);
extern void watchdog_init(void);
extern void EEPROM_initialization(void);
extern void SAVE_DATA(unsigned char address1, unsigned char data1);

// from encoder1.c

extern unsigned int switch1;	  	  		// these hold the status of the encoder switches
extern unsigned char encoder1_data;	// these hold the status of all encoder I/O
extern unsigned char shaft_encoder1;  // these hold the status of the encoder shaft
extern signed char encoder_action1; // these hold the appropriate action as a result of the shaft encoder
extern unsigned char encoder_state1; // these hold the state machine status of the shaft encoder
extern unsigned char release1, switch1_counter;

extern unsigned char READ_ENCODER1(void);
extern unsigned char READ_SHAFT_ENCODER1(void);
extern void PROCESS_SHAFT_ENCODER1(unsigned char shaft);
extern void TRANSLATE_SHAFT_ENCODER1(unsigned char encoder1);
extern void SWITCH_ENCODER1(void);
extern void SHAFT_ENCODER1(void);
extern void DEBOUNCE_ENCODER1(void);

// from encoder2.c

extern unsigned int switch2;	  	  		// these hold the status of the encoder switches
extern unsigned char encoder2_data;	// these hold the status of all encoder I/O
extern unsigned char shaft_encoder2;  // these hold the status of the encoder shaft
extern signed char encoder_action2; // these hold the appropriate action as a result of the shaft encoder
extern unsigned char encoder_state2; // these hold the state machine status of the shaft encoder
extern unsigned char release2, switch2_counter;

extern unsigned char READ_ENCODER2(void);
extern unsigned char READ_SHAFT_ENCODER2(void);
extern void PROCESS_SHAFT_ENCODER2(unsigned char shaft);
extern void TRANSLATE_SHAFT_ENCODER2(unsigned char encoder2);
extern void SWITCH_ENCODER2(void);
extern void SHAFT_ENCODER2(void);
extern void DEBOUNCE_ENCODER2(void);

// from encoder3.c

extern unsigned int switch3;	  	  		// these hold the status of the encoder switches
extern unsigned char encoder3_data;	// these hold the status of all encoder I/O
extern unsigned char shaft_encoder3;  // these hold the status of the encoder shaft
extern signed char encoder_action3; // these hold the appropriate action as a result of the shaft encoder
extern unsigned char encoder_state3; // these hold the state machine status of the shaft encoder
extern unsigned char release3, switch3_counter;

extern unsigned char READ_ENCODER3(void);
extern unsigned char READ_SHAFT_ENCODER3(void);
extern void PROCESS_SHAFT_ENCODER3(unsigned char shaft);
extern void TRANSLATE_SHAFT_ENCODER3(unsigned char encoder3);
extern void SWITCH_ENCODER3(void);
extern void SHAFT_ENCODER3(void);
extern void DEBOUNCE_ENCODER3(void);

// from encoder4.c

extern unsigned int switch4;	  	  		// these hold the status of the encoder switches
extern unsigned char encoder4_data;	// these hold the status of all encoder I/O
extern unsigned char shaft_encoder4;  // these hold the status of the encoder shaft
extern signed char encoder_action4; // these hold the appropriate action as a result of the shaft encoder
extern unsigned char encoder_state4; // these hold the state machine status of the shaft encoder
extern unsigned char release4, switch4_counter;

extern unsigned char READ_ENCODER4(void);
extern unsigned char READ_SHAFT_ENCODER4(void);
extern void PROCESS_SHAFT_ENCODER4(unsigned char shaft);
extern void TRANSLATE_SHAFT_ENCODER4(unsigned char encoder4);
extern void SWITCH_ENCODER4(void);
extern void SHAFT_ENCODER4(void);
extern void DEBOUNCE_ENCODER4(void);

// from encoder5.c

extern unsigned int switch5;	  	  		// these hold the status of the encoder switches
extern unsigned char encoder5_data;	// these hold the status of all encoder I/O
extern unsigned char shaft_encoder5;  // these hold the status of the encoder shaft
extern signed char encoder_action5; // these hold the appropriate action as a result of the shaft encoder
extern unsigned char encoder_state5; // these hold the state machine status of the shaft encoder
extern unsigned char release5, switch5_counter;

extern unsigned char READ_ENCODER5(void);
extern unsigned char READ_SHAFT_ENCODER5(void);
extern void PROCESS_SHAFT_ENCODER5(unsigned char shaft);
extern void TRANSLATE_SHAFT_ENCODER5(unsigned char encoder5);
extern void SWITCH_ENCODER5(void);
extern void SHAFT_ENCODER5(void);
extern void DEBOUNCE_ENCODER5(void);

// from encoder6.c

extern unsigned int switch6;	  	  		// these hold the status of the encoder switches
extern unsigned char encoder6_data;	// these hold the status of all encoder I/O
extern unsigned char shaft_encoder6;  // these hold the status of the encoder shaft
extern signed char encoder_action6; // these hold the appropriate action as a result of the shaft encoder
extern unsigned char encoder_state6; // these hold the state machine status of the shaft encoder
extern unsigned char release6, switch6_counter;

extern unsigned char READ_ENCODER6(void);
extern unsigned char READ_SHAFT_ENCODER6(void);
extern void PROCESS_SHAFT_ENCODER6(unsigned char shaft);
extern void TRANSLATE_SHAFT_ENCODER6(unsigned char encoder6);
extern void SWITCH_ENCODER6(void);
extern void SHAFT_ENCODER6(void);
extern void DEBOUNCE_ENCODER6(void);

// from encoder7.c

extern unsigned int switch7;	  	  		// these hold the status of the encoder switches
extern unsigned char encoder7_data;	// these hold the status of all encoder I/O
extern unsigned char shaft_encoder7;  // these hold the status of the encoder shaft
extern signed char encoder_action7; // these hold the appropriate action as a result of the shaft encoder
extern unsigned char encoder_state7; // these hold the state machine status of the shaft encoder
extern unsigned char release7, switch7_counter;

extern unsigned char READ_ENCODER7(void);
extern unsigned char READ_SHAFT_ENCODER7(void);
extern void PROCESS_SHAFT_ENCODER7(unsigned char shaft);
extern void TRANSLATE_SHAFT_ENCODER7(unsigned char encoder7);
extern void SWITCH_ENCODER7(void);
extern void SHAFT_ENCODER7(void);
extern void DEBOUNCE_ENCODER7(void);

// from encoder8.c

extern unsigned int switch8;	  	  		// these hold the status of the encoder switches
extern unsigned char encoder8_data;	// these hold the status of all encoder I/O
extern unsigned char shaft_encoder8;  // these hold the status of the encoder shaft
extern signed char encoder_action8; // these hold the appropriate action as a result of the shaft encoder
extern unsigned char encoder_state8; // these hold the state machine status of the shaft encoder
extern unsigned char release8, switch8_counter;

extern unsigned char READ_ENCODER8(void);
extern unsigned char READ_SHAFT_ENCODER8(void);
extern void PROCESS_SHAFT_ENCODER8(unsigned char shaft);
extern void TRANSLATE_SHAFT_ENCODER8(unsigned char encoder8);
extern void SWITCH_ENCODER8(void);
extern void SHAFT_ENCODER8(void);
extern void DEBOUNCE_ENCODER8(void);

// from encoder9.c

extern unsigned int switch9;	  	  		// these hold the status of the encoder switches
extern unsigned char encoder9_data;	// these hold the status of all encoder I/O
extern unsigned char shaft_encoder9;  // these hold the status of the encoder shaft
extern signed char encoder_action9; // these hold the appropriate action as a result of the shaft encoder
extern unsigned char encoder_state9; // these hold the state machine status of the shaft encoder
extern unsigned char release9, switch9_counter;

extern unsigned char READ_ENCODER9(void);
extern unsigned char READ_SHAFT_ENCODER9(void);
extern void PROCESS_SHAFT_ENCODER9(unsigned char shaft);
extern void TRANSLATE_SHAFT_ENCODER9(unsigned char encoder9);
extern void SWITCH_ENCODER9(void);
extern void SHAFT_ENCODER9(void);
extern void DEBOUNCE_ENCODER9(void);

/****************************************************************
    INITIALIAZATION
/****************************************************************/
void initialization(void)
{
	 //call this routine to initialise all peripherals
	 //stop errant interrupts until set up
 	 
	 CLI(); 	   			  //disable all interrupts
 	 XDIV  = 0x00; 			  //xtal divider
 	 XMCRA = 0x00; 			  //external memory
 	 port_init();
 	 watchdog_init();
 	 uart0_init();
 	 uart1_init();

 	 MCUCR = 0x00;
	 MCUCSR = 0x00;	 		  //JTAG enabled
	 EICRA = 0x00; 	 		  //extended ext ints
 	 EICRB = 0x00; 	 		  //extended ext ints
 	 EIMSK = 0x00;
 	 TIMSK = 0x00; 			  //timer interrupt sources
 	 ETIMSK = 0x00; 		  //extended timer interrupt sources
 	 SEI();   				  //re-enable interrupts

 	 //all peripherals are now initialised
	 
	 EEPROM_initialization();

	 // now the SIEMENS is initialized
	 
}

/****************************************************************/
void port_init(void)
{
 PORTA = 0x00;
 DDRA  = 0x00;
 
 PORTB = 0xFF;
 DDRB  = 0x0F;
 //DDRB  = 0xE2;
 
 PORTC = 0x00; //m103 output only
 DDRC  = 0x00;
 
 PORTD = 0x00;
 DDRD  = 0x3C;
 
 PORTE = 0xFF;
 DDRE  = 0xFF;
  
 PORTF = 0xF3;
 DDRF  = 0x0C;
 
 PORTG = 0x00;
 DDRG  = 0x00;
}
/***************************************************************/
//UART0 initialisation
// desired baud rate: 38400
// actual: baud rate:38400 (0.0%)
// char size: 8 bit
// parity: Disabled

#ifdef XCK_4M9152
void uart0_init(void)
{
 UCSR0B = 0x00; //disable while setting baud rate
 UCSR0A = 0x00;
 UCSR0C = 0x06;
// UBRR0L = 0x1F; //set baud rate lo
 UBRR0L = 0x07; //set baud rate lo
 UBRR0H = 0x00; //set baud rate hi
 //UCSR0B = 0x18;
 UCSR0B = 0x98;

 PORTF |= 0x08; //set U15 to be TX
 PORTF &= ~0x04; //set U16 to be RX
}
#endif

#ifdef XCK_8M000
void uart0_init(void)
{
 UCSR0B = 0x00; //disable while setting baud rate
 UCSR0A = 0x02;
 UCSR0C = 0x06;
 UBRR0L = 0x19; //set baud rate lo
 UBRR0H = 0x00; //set baud rate hi
 UCSR0B = 0x98;
 
 PORTF |= 0x08; //set U15 to be TX
 PORTF &= ~0x04; //set U16 to be RX

}
#endif

#pragma interrupt_handler uart0_rx_isr:19
void uart0_rx_isr(void)
{
  uart_rx_data0 = UDR0;
 
  uart_new_data_sorted0++;
  if (uart_rx_index0 == UART_RECEIVE_BUFFER){
 	   uart_rx_index0 = 0;
	   uart_rx_buffer0[uart_rx_index0] = uart_rx_data0;
	   }
 	else{
 	   uart_rx_index0++;
	   uart_rx_buffer0[uart_rx_index0] = uart_rx_data0;
	   }

}

void UART0_disable(void)
{
 UCSR0B &= ~BIT4;
}

void UART0_enable(void)
{
 UCSR0B |= BIT4;
}
/**************************************************************/
//UART1 initialisation
// desired baud rate:9600
// actual baud rate:9600 (0.0%)
// char size: 8 bit
// parity: Disabled
#ifdef XCK_4M9152
void uart1_init(void)
{
 UCSR1B = 0x00; //disable while setting baud rate
 UCSR1A = 0x00;
 UCSR1C = 0x06;
 UBRR1L = 0x1F; //set baud rate lo
 UBRR1H = 0x00; //set baud rate hi
 UCSR1B = 0x18;
 
 //PORTF |= 0x20; //set U22 to be TX
 //PORTF &= ~0x10; //set U23 to be RX
}
#endif

#ifdef XCK_8M000
void uart1_init(void)
{
 UCSR1B = 0x00; //disable while setting baud rate
 UCSR1A = 0x00;
 UCSR1C = 0x06;
 UBRR1L = 0x33; //set baud rate lo
 UBRR1H = 0x00; //set baud rate hi
 UCSR1B = 0x18;
 
 PORTD |= BIT5; //set U22 to be TX

}
#endif

/**** THIS IS THE END OF THE INITIALIZATION SUBROUTINES *********/
/****************************************************************/
/*				This is the section for the SHAFT Encoder 1		*/
/****************************************************************/
void SWITCH_ENCODER1(void)
{
 if ((knob_activity == NO) || (knob_activity == 1)){
 	encoder1_data = READ_ENCODER1();		 //read the encoder pins
 	TRANSLATE_ENCODER1(encoder1_data);		 //this routine translates the encoder data
 	DEBOUNCE_ENCODER1();					 //this routine debounces the encoder button 1
	}
}
/**************************************************************/
void TRANSLATE_ENCODER1(unsigned char encoder1)
{
	 if ((encoder1 & BIT0) == 0){
	 	if (release1 == 0 && switch1 == 0){
		   switch1 = 1;	   // encoder1 switch is pressed
		   if (gain_lock == NO){
		   	  if (ch1_mute == YES){
		   	  	 ch1_mute = NO;
			  	 //gain1_take = YES;
			  	 gain1_take = YES;
			  	 new_data1 = YES;
				 knob_activity = 1;
				 }
		      else if (ch1_mute == NO){
		   	  	 ch1_mute = YES;
			  	 //gain1_take = YES;
			  	 gain1_take = YES;
			  	 new_data1 = YES;
				 knob_activity = 1;
			  	 mute1_rotations = MUTE_GAIN_HOLD_CONSTANT;
			  	 }
			   }
			}
		  }
		
		else{
		// encoder1 switch is not pressed
			if (switch1 == 1){
		   	   release1 = 1;
//			   preset_counter = 0;
			   }
		}
}
/****************************************************************/
void SHAFT_ENCODER1(void)
{
 if ((knob_activity == NO) || (knob_activity == 1)){
 	encoder1_data = READ_SHAFT_ENCODER1();		 //read the encoder pins
 	TRANSLATE_SHAFT_ENCODER1(encoder1_data); //this routine translates the encoder data
 	PROCESS_SHAFT_ENCODER1(shaft_encoder1); //this routine processes the shaft encoder data
	}
}
/***************************************************************/
/*	This is the section for the SHAFT Encoder 2	       		   */
/***************************************************************/
void SWITCH_ENCODER2(void)
{
 if ((knob_activity == NO) || (knob_activity == 2)){
 	encoder2_data = READ_ENCODER2();		 //read the encoder pins
 	TRANSLATE_ENCODER2(encoder2_data);		 //this routine translates the encoder data
 	DEBOUNCE_ENCODER2();					 //this routine debounces the encoder button 2
	}
}
/**************************************************************/
void TRANSLATE_ENCODER2(unsigned char encoder2)
{
	 if ((encoder2 & BIT1) == 0){
	  	if (release2 == 0 && switch2 == 0){
		   switch2 = 1;	   // encoder2 switch is pressed
		   if (gain_lock == NO){
		   	  if (ch2_mute == YES){
		   	  	 ch2_mute = NO;
			  	 //gain2_take = YES;
			  	 gain2_take = YES;
			  	 new_data1 = YES;
				 knob_activity = 2;
				 }
		   	  else if (ch2_mute == NO){
		   	     ch2_mute = YES;
			  	 //gain2_take = YES;
			  	 gain2_take = YES;
			  	 new_data1 = YES;
				 knob_activity = 2;
			  	 mute2_rotations = MUTE_GAIN_HOLD_CONSTANT;
			  	 }
			  }				 
		   }
	     }
	else{
		// encoder2 switch is not pressed
		if (switch2 == 1)
		   release2 = 1;
	}
}	
/*************************************************************/
/****************************************************************/
void SHAFT_ENCODER2(void)
{
 if ((knob_activity == NO) || (knob_activity == 2)){
 	encoder2_data = READ_SHAFT_ENCODER2();		 //read the encoder pins
 	TRANSLATE_SHAFT_ENCODER2(encoder2_data); //this routine translates the encoder data
 	PROCESS_SHAFT_ENCODER2(shaft_encoder2); //this routine processes the shaft encoder data
	}
}
/****************************************************************/
/*				This is the section for the SHAFT Encoder 3		*/
/****************************************************************/
void SWITCH_ENCODER3(void)
{
 if ((knob_activity == NO) || (knob_activity == 3)){
 	encoder3_data = READ_ENCODER3();		 //read the encoder pins
 	TRANSLATE_ENCODER3(encoder3_data);		 //this routine translates the encoder data
 	DEBOUNCE_ENCODER3();					 //this routine debounces the encoder button 1
	}
}
/**************************************************************/
void TRANSLATE_ENCODER3(unsigned char encoder3)
{
	 if ((encoder3 & BIT2) == 0){
	 	if (release3 == 0 && switch3 == 0){
		   switch3 = 1;	   // encoder1 switch is pressed
		   if (gain_lock == NO){
		   	  if (ch3_mute == YES){
		   	  	 ch3_mute = NO;
			  	 //gain3_take = YES;
			  	 gain3_take = YES;
			  	 new_data1 = YES;
				 knob_activity = 3;
				 }
		   	  else if (ch3_mute == NO){
		   	     ch3_mute = YES;
			  	 //gain3_take = YES;
			  	 gain3_take = YES;
			  	 new_data1 = YES;
				 knob_activity = 3;
				 mute3_rotations = MUTE_GAIN_HOLD_CONSTANT;
			  	 }
			  }
			}
		  }
		
		else{
		// encoder1 switch is not pressed
			if (switch3 == 1){
		   	   release3 = 1;
//			   preset_counter = 0;
			   }
		}
}
/****************************************************************/
void SHAFT_ENCODER3(void)
{
 if ((knob_activity == NO) || (knob_activity == 3)){
 	encoder3_data = READ_SHAFT_ENCODER3();		 //read the encoder pins
 	TRANSLATE_SHAFT_ENCODER3(encoder3_data); //this routine translates the encoder data
 	PROCESS_SHAFT_ENCODER3(shaft_encoder3); //this routine processes the shaft encoder data
	}
}
/****************************************************************/
/*				This is the section for the SHAFT Encoder 4		*/
/****************************************************************/
void SWITCH_ENCODER4(void)
{
 if ((knob_activity == NO) || (knob_activity == 4)){
 	encoder4_data = READ_ENCODER4();		 //read the encoder pins
 	TRANSLATE_ENCODER4(encoder4_data);		 //this routine translates the encoder data
 	DEBOUNCE_ENCODER4();					 //this routine debounces the encoder button 1
	}
}
/**************************************************************/
void TRANSLATE_ENCODER4(unsigned char encoder4)
{
	 if ((encoder4 & BIT3) == 0){
	 	if (release4 == 0 && switch4 == 0){
		   switch4 = 1;	   // encoder1 switch is pressed
		   if (gain_lock == NO){
		   	  if (ch4_mute == YES){
		   	  	 ch4_mute = NO;
			  	 //gain4_take = YES;
			  	 gain4_take = YES;
			  	 new_data1 = YES;
				 knob_activity = 4;
			  	 }
		   	  else if (ch4_mute == NO){
		   	     ch4_mute = YES;
			  	 //gain4_take = YES;
			  	 gain4_take = YES;
			  	 new_data1 = YES;
				 knob_activity = 4;
			  	 mute4_rotations = MUTE_GAIN_HOLD_CONSTANT;
			  	 }
			  }
			}
		  }
		
		else{
		// encoder1 switch is not pressed
			if (switch4 == 1){
		   	   release4 = 1;
//			   preset_counter = 0;
			   }
		}
}
/****************************************************************/
void SHAFT_ENCODER4(void)
{
 if ((knob_activity == NO) || (knob_activity == 4)){
 	encoder4_data = READ_SHAFT_ENCODER4();		 //read the encoder pins
 	TRANSLATE_SHAFT_ENCODER4(encoder4_data); //this routine translates the encoder data
 	PROCESS_SHAFT_ENCODER4(shaft_encoder4); //this routine processes the shaft encoder data
	}
}

/****************************************************************/
/*				This is the section for the SHAFT Encoder 5		*/
/****************************************************************/
void SWITCH_ENCODER5(void)
{
 if ((knob_activity == NO) || (knob_activity == 5)){
 	encoder5_data = READ_ENCODER5();		 //read the encoder pins
 	TRANSLATE_ENCODER5(encoder5_data);		 //this routine translates the encoder data
 	DEBOUNCE_ENCODER5();					 //this routine debounces the encoder button 1
	}
}
/**************************************************************/
void TRANSLATE_ENCODER5(unsigned char encoder5)
{
	 if ((encoder5 & BIT4) == 0){
	 	if (release5 == 0 && switch5 == 0){
		   switch5 = 1;	   // encoder1 switch is pressed
		   if (gain_lock == NO){
		   	  if (ch5_mute == YES){
		   	  	 ch5_mute = NO;
			  	 //gain5_take = YES;
			  	 gain5_take = YES;
			  	 new_data1 = YES;
				 knob_activity = 5;
				 }
		   	  else if (ch5_mute == NO){
		   	     ch5_mute = YES;
			  	 //gain5_take = YES;
			  	 gain5_take = YES;
			  	 new_data1 = YES;
				 knob_activity = 5;
			 	 mute5_rotations = MUTE_GAIN_HOLD_CONSTANT;
			  	 }
			  }
			}
		  }
		
		else{
		// encoder1 switch is not pressed
			if (switch5 == 1){
		   	   release5 = 1;
//			   preset_counter = 0;
			   }
		}
}
/****************************************************************/
void SHAFT_ENCODER5(void)
{
 if ((knob_activity == NO) || (knob_activity == 5)){
 	encoder5_data = READ_SHAFT_ENCODER5();		 //read the encoder pins
 	TRANSLATE_SHAFT_ENCODER5(encoder5_data); //this routine translates the encoder data
 	PROCESS_SHAFT_ENCODER5(shaft_encoder5); //this routine processes the shaft encoder data
	}
}

/****************************************************************/
/*				This is the section for the SHAFT Encoder 6		*/
/****************************************************************/
void SWITCH_ENCODER6(void)
{
 if ((knob_activity == NO) || (knob_activity == 6)){
 	encoder6_data = READ_ENCODER6();		 //read the encoder pins
 	TRANSLATE_ENCODER6(encoder6_data);		 //this routine translates the encoder data
 	DEBOUNCE_ENCODER6();					 //this routine debounces the encoder button 1
	}
}
/**************************************************************/
void TRANSLATE_ENCODER6(unsigned char encoder6)
{
	 if ((encoder6 & BIT5) == 0){
	 	if (release6 == 0 && switch6 == 0){
		   switch6 = 1;	   // encoder1 switch is pressed
		   if (gain_lock == NO){
		   	  if (ch6_mute == YES){
		   	  	 ch6_mute = NO;
			  	 //gain6_take = YES;
			  	 gain6_take = YES;
			  	 new_data1 = YES;
				 knob_activity = 6;
				 }
		   	  else if (ch6_mute == NO){
		   	     ch6_mute = YES;
			  	 //gain6_take = YES;
			  	 gain6_take = YES;
			  	 new_data1 = YES;
				 knob_activity = 6;
			  	 mute6_rotations = MUTE_GAIN_HOLD_CONSTANT;
			  	 }
			  }
			}
		  }
		
		else{
		// encoder1 switch is not pressed
			if (switch6 == 1){
		   	   release6 = 1;
//			   preset_counter = 0;
			   }
		}
}
/****************************************************************/
void SHAFT_ENCODER6(void)
{
 if ((knob_activity == NO) || (knob_activity == 6)){
 	encoder6_data = READ_SHAFT_ENCODER6();		 //read the encoder pins
 	TRANSLATE_SHAFT_ENCODER6(encoder6_data); //this routine translates the encoder data
 	PROCESS_SHAFT_ENCODER6(shaft_encoder6); //this routine processes the shaft encoder data
	}
}

/****************************************************************/
/*				This is the section for the SHAFT Encoder 7		*/
/****************************************************************/
void SWITCH_ENCODER7(void)
{
 if ((knob_activity == NO) || (knob_activity == 7)){
 	encoder7_data = READ_ENCODER7();		 //read the encoder pins
 	TRANSLATE_ENCODER7(encoder7_data);		 //this routine translates the encoder data
 	DEBOUNCE_ENCODER7();					 //this routine debounces the encoder button 1
	}
}
/**************************************************************/
void TRANSLATE_ENCODER7(unsigned char encoder7)
{
	 if ((encoder7 & BIT6) == 0){
	 	if (release7 == 0 && switch7 == 0){
		   switch7 = 1;	   // encoder1 switch is pressed
		   if (gain_lock == NO){
		   	  if (ch7_mute == YES){
		   	  	 ch7_mute = NO;
			  	 //gain7_take = YES;
			  	 gain7_take = YES;
			  	 new_data1 = YES;
				 knob_activity = 7;
			  	 }
		   	  else if (ch7_mute == NO){
		   	     ch7_mute = YES;
			  	 //gain7_take = YES;
			  	 gain7_take = YES;
			  	 new_data1 = YES;
				 knob_activity = 7;
			  	 mute7_rotations = MUTE_GAIN_HOLD_CONSTANT;
			  	 }
			   }
			}
		  }
		
		else{
		// encoder1 switch is not pressed
			if (switch7 == 1){
		   	   release7 = 1;
//			   preset_counter = 0;
			   }
		}
}
/****************************************************************/
void SHAFT_ENCODER7(void)
{
 if ((knob_activity == NO) || (knob_activity == 7)){
 	encoder7_data = READ_SHAFT_ENCODER7();		 //read the encoder pins
 	TRANSLATE_SHAFT_ENCODER7(encoder7_data); //this routine translates the encoder data
 	PROCESS_SHAFT_ENCODER7(shaft_encoder7); //this routine processes the shaft encoder data
	}
}
/****************************************************************/
/*				This is the section for the SHAFT Encoder 8		*/
/****************************************************************/
void SWITCH_ENCODER8(void)
{
 if ((knob_activity == NO) || (knob_activity == 8)){
 	encoder8_data = READ_ENCODER8();		 //read the encoder pins
 	TRANSLATE_ENCODER8(encoder8_data);		 //this routine translates the encoder data
 	DEBOUNCE_ENCODER8();					 //this routine debounces the encoder button 1
	}
}
/**************************************************************/
void TRANSLATE_ENCODER8(unsigned char encoder8)
{
	 if ((encoder8 & BIT7) == 0){
	 	if (release8 == 0 && switch8 == 0){
		   switch8 = 1;	   // encoder1 switch is pressed
		   if (gain_lock == NO){
		   	  if (ch8_mute == YES){
		   	  	 ch8_mute = NO;
			  	 //gain8_take = YES;
			  	 gain8_take = YES;
			  	 new_data1 = YES;
				 knob_activity = 8;
			  	 }
		   	  else if (ch8_mute == NO){
		   	     ch8_mute = YES;
			  	 //gain8_take = YES;
			  	 gain8_take = YES;
			  	 new_data1 = YES;
				 knob_activity = 8;
			  	 mute8_rotations = MUTE_GAIN_HOLD_CONSTANT;
			  	 }
			   }
			}
		  }
		
		else{
		// encoder1 switch is not pressed
			if (switch8 == 1){
		   	   release8 = 1;
//			   preset_counter = 0;
			   }
		}
}
/****************************************************************/
void SHAFT_ENCODER8(void)
{
 if ((knob_activity == NO) || (knob_activity == 8)){
 	encoder8_data = READ_SHAFT_ENCODER8();		 //read the encoder pins
 	TRANSLATE_SHAFT_ENCODER8(encoder8_data); //this routine translates the encoder data
 	PROCESS_SHAFT_ENCODER8(shaft_encoder8); //this routine processes the shaft encoder data
	}
}
/****************************************************************/
/*				This is the section for the SHAFT Encoder 9		*/
/****************************************************************/
void SWITCH_ENCODER9(void)
{
 if ((knob_activity == NO) || (knob_activity == 9)){
 	encoder9_data = READ_ENCODER9();		 //read the encoder pins
 	TRANSLATE_ENCODER9(encoder9_data);		 //this routine translates the encoder data
 	DEBOUNCE_ENCODER9();					 //this routine debounces the encoder button 1
	}
}
/**************************************************************/
void TRANSLATE_ENCODER9(unsigned char encoder9)
{
	 if ((encoder9 & BIT2) == 0){
	 	if (release9 == 0 && switch9 == 0){
		   switch9 = 1;	   // encoder1 switch is pressed
		   if (source_press == YES){
		   	  source_press = NO;
			  source_mode = YES;
			  activity_counter = 0;
			  }
		   else if (master_mute == YES){
		   	  master_mute = NO;
			  //volume_take = YES;
			  volume_take = YES;
			  new_data1 = YES;
			  knob_activity = 9;
			  }
		   else if (master_mute == NO){
		   	  master_mute = YES;
			  //volume_take = YES;
			  volume_take = YES;
			  new_data1 = YES;
			  knob_activity = 9;
			  mute_rotations = MUTE_HOLD_CONSTANT;
			  }
			}
		  }
		
		else{
		// encoder1 switch is not pressed
			if (switch9 == 1){
		   	   release9 = 1;
//			   preset_counter = 0;
			   }
		}
}
/****************************************************************/
void SHAFT_ENCODER9(void)
{
 if ((knob_activity == NO) || (knob_activity == 9)){
 	encoder9_data = READ_SHAFT_ENCODER9();		 //read the encoder pins
 	TRANSLATE_SHAFT_ENCODER9(encoder9_data); //this routine translates the encoder data
 	PROCESS_SHAFT_ENCODER9(shaft_encoder9); //this routine processes the shaft encoder data
	}
}
/****************************************************************/
unsigned char MASTER_VOLUME(unsigned char encoder_action_data)
{
 if (encoder_action_data == UP){
	master_mute = NO;
	knob_activity = 9;
	if (volume == Volume_Max)
	   volume = Volume_Max;
	else{
		volume++;
		//volume_take = YES;
		volume_take = YES;
		new_data1 = YES;
		}
	
	//volume_hundreds = volume/100;
	//volume_tens = ((volume/10) - (volume_hundreds*10));
	volume_tens = volume/10;
	//volume_ones = volume - ((volume/10)*10);
	volume_ones = volume - (volume_tens*10);
	
	}
 else if (encoder_action_data == DOWN){
 	master_mute = NO;
	knob_activity = 9;
	if (volume == Volume_Min)
	   volume = Volume_Min;
	else{
		volume--;
		//volume_take = YES;
		volume_take = YES;
		new_data1 = YES;
		}
    
	//volume_hundreds = volume/100;
	//volume_tens = ((volume/10) - (volume_hundreds*10));
	volume_tens = volume/10;
	//volume_ones = volume - ((volume/10)*10);
	volume_ones = volume - (volume_tens*10);
	
	}
 
// 	//volume_hundreds = volume/100;
//	//volume_tens = ((volume/10) - (volume_hundreds*10));
//	volume_tens = volume/10;
//	volume_ones = volume - ((volume/10)*10);
    
 return 0;
}
/*************************************************************/
unsigned char GAIN_CONTROL_1(unsigned char encoder_action_data)
{
 if (gain_lock == NO){
  if (encoder_action_data == UP){
  	ch1_mute = NO;
	knob_activity = 1;
	if (gain1 == GAIN_MAX_TRIM)
	   gain1 = GAIN_MAX_TRIM;
	else{
		gain1++;
		//gain1_take = YES;
		gain1_take = YES;
		new_data1 = YES;
		}

	//gain1_hundreds = gain1/100;
 	//gain1_tens = ((gain1/10) - (gain1_hundreds*10));
	gain1_tens = gain1/10;
	//gain1_ones = gain1 - ((gain1/10)*10);
	gain1_ones = gain1 - (gain1_tens*10);
	
	}
   else if (encoder_action_data == DOWN){
 	 ch1_mute = NO;
	 knob_activity = 1;
	 if (gain1 == GAIN_MIN_TRIM)
	   gain1 = GAIN_MIN_TRIM;
	 else{
		gain1--;
		//gain1_take = YES;
		gain1_take = YES;
		new_data1 = YES;
		}

    //gain1_hundreds = gain1/100;
 	//gain1_tens = ((gain1/10) - (gain1_hundreds*10));
	gain1_tens = gain1/10;
	//gain1_ones = gain1 - ((gain1/10)*10);
	gain1_ones = gain1 - (gain1_tens*10);
	
	}
  }
  
//	//gain1_hundreds = gain1/100;
// 	//gain1_tens = ((gain1/10) - (gain1_hundreds*10));
//	gain1_tens = gain1/10;
//	gain1_ones = gain1 - ((gain1/10)*10);

	return 0;
}
/*************************************************************/
unsigned char GAIN_CONTROL_2(unsigned char encoder_action_data)
{
 if (gain_lock == NO){
  if (encoder_action_data == UP){
  	knob_activity = 2;
	ch2_mute = NO;
	if (gain2 == GAIN_MAX_TRIM)
	   gain2 = GAIN_MAX_TRIM;
	else{
		gain2++;
		//gain2_take = YES;
		gain2_take = YES;
		new_data1 = YES;
		}

	//gain2_hundreds = gain2/100;
	//gain2_tens = ((gain2/10) - (gain2_hundreds*10));
	gain2_tens = gain2/10;
	//gain2_ones = gain2 - ((gain2/10)*10);
	gain2_ones = gain2 - (gain2_tens*10);
	
	}
   else if (encoder_action_data == DOWN){
 	 knob_activity = 2;
	 ch2_mute = NO;
	 if (gain2 == GAIN_MIN_TRIM)
	   gain2 = GAIN_MIN_TRIM;
	 else{
		gain2--;
		//gain2_take = YES;
		gain2_take = YES;
		new_data1 = YES;
		}
    
	//gain2_hundreds = gain2/100;
	//gain2_tens = ((gain2/10) - (gain2_hundreds*10));
	gain2_tens = gain2/10;
	//gain2_ones = gain2 - ((gain2/10)*10);
	gain2_ones = gain2 - (gain2_tens*10);
	
	}
  }
  
//	//gain2_hundreds = gain2/100;
//	//gain2_tens = ((gain2/10) - (gain2_hundreds*10));
//	gain2_tens = gain2/10;
//	gain2_ones = gain2 - ((gain2/10)*10);

	return 0;
}
/*************************************************************/
unsigned char GAIN_CONTROL_3(unsigned char encoder_action_data)
{
 if (gain_lock == NO){
  if (encoder_action_data == UP){
  	knob_activity = 3;
	ch3_mute = NO;	
	if (gain3 == GAIN_MAX_TRIM)
	   gain3 = GAIN_MAX_TRIM;
	else{
		gain3++;
		//gain3_take = YES;
		gain3_take = YES;
		new_data1 = YES;
		}
	//gain3_hundreds = gain3/100;
	//gain3_tens = ((gain3/10) - (gain3_hundreds*10));
	gain3_tens = gain3/10;
	//gain3_ones = gain3 - ((gain3/10)*10);
	gain3_ones = gain3 - (gain3_tens*10);
	
	}
   else if (encoder_action_data == DOWN){
 	 knob_activity = 3;
	 ch3_mute = NO;
	 if (gain3 == GAIN_MIN_TRIM)
	   gain3 = GAIN_MIN_TRIM;
	 else{
		gain3--;
		//gain3_take = YES;
		gain3_take = YES;
		new_data1 = YES;
		}
    //gain3_hundreds = gain3/100;
	//gain3_tens = ((gain3/10) - (gain3_hundreds*10));
	gain3_tens = gain3/10;
	//gain3_ones = gain3 - ((gain3/10)*10);
	gain3_ones = gain3 - (gain3_tens*10);
	
	}
  }
  
//	//gain3_hundreds = gain3/100;
//	//gain3_tens = ((gain3/10) - (gain3_hundreds*10));
//	gain3_tens = gain3/10;
//	gain3_ones = gain3 - ((gain3/10)*10);

	return 0;
}
/*************************************************************/
unsigned char GAIN_CONTROL_4(unsigned char encoder_action_data)
{
 if (gain_lock == NO){
  if (encoder_action_data == UP){
  	knob_activity = 4;
	ch4_mute = NO;
	if (gain4 == GAIN_MAX_TRIM)
	   gain4 = GAIN_MAX_TRIM;
	else{
		gain4++;
		//gain4_take = YES;
		gain4_take = YES;
		new_data1 = YES;
		}
	//gain4_hundreds = gain4/100;
	//gain4_tens = ((gain4/10) - (gain4_hundreds*10));
	gain4_tens = gain4/10;
	//gain4_ones = gain4 - ((gain4/10)*10);
	gain4_ones = gain4 - (gain4_tens*10);
	
	}
   else if (encoder_action_data == DOWN){
 	 knob_activity = 4;
	 ch4_mute = NO;
	 if (gain4 == GAIN_MIN_TRIM)
	   gain4 = GAIN_MIN_TRIM;
	 else{
		gain4--;
		//gain4_take = YES;
		gain4_take = YES;
		new_data1 = YES;
		}
    //gain4_hundreds = gain4/100;
	//gain4_tens = ((gain4/10) - (gain4_hundreds*10));
	gain4_tens = gain4/10;
	//gain4_ones = gain4 - ((gain4/10)*10);
	gain4_ones = gain4 - (gain4_tens*10);
	
	}
  }

//	//gain4_hundreds = gain4/100;
//	//gain4_tens = ((gain4/10) - (gain4_hundreds*10));
//	gain4_tens = gain4/10;
//	gain4_ones = gain4 - ((gain4/10)*10);

	return 0;
}
/*************************************************************/
unsigned char GAIN_CONTROL_5(unsigned char encoder_action_data)
{
 if (gain_lock == NO){
  if (encoder_action_data == UP){
  	knob_activity = 5;
	ch5_mute = NO;
	if (gain5 == GAIN_MAX_TRIM)
	   gain5 = GAIN_MAX_TRIM;
	else{
		gain5++;
		//gain5_take = YES;
		gain5_take = YES;
		new_data1 = YES;
		}
	
	//gain5_hundreds = gain5/100;
	//gain5_tens = ((gain5/10) - (gain5_hundreds*10));
	gain5_tens = gain5/10;
	//gain5_ones = gain5 - ((gain5/10)*10);
	gain5_ones = gain5 - (gain5_tens*10);
	
	}
   else if (encoder_action_data == DOWN){
 	 knob_activity = 5;
	 ch5_mute = NO;
	 if (gain5 == GAIN_MIN_TRIM)
	   gain5 = GAIN_MIN_TRIM;
	 else{
		gain5--;
		//gain5_take = YES;
		gain5_take = YES;
		new_data1 = YES;
		}
    
	//gain5_hundreds = gain5/100;
	//gain5_tens = ((gain5/10) - (gain5_hundreds*10));
	gain5_tens = gain5/10;
	//gain5_ones = gain5 - ((gain5/10)*10);
	gain5_ones = gain5 - (gain5_tens*10);
	
	}
   }
   
//	//gain5_hundreds = gain5/100;
//	//gain5_tens = ((gain5/10) - (gain5_hundreds*10));
//	gain5_tens = gain5/10;
//	gain5_ones = gain5 - ((gain5/10)*10);

	return 0;
}
/*************************************************************/
unsigned char GAIN_CONTROL_6(unsigned char encoder_action_data)
{
 if (gain_lock == NO){
  if (encoder_action_data == UP){
  	knob_activity = 6;
	ch6_mute = NO;
	if (gain6 == GAIN_MAX_TRIM)
	   gain6 = GAIN_MAX_TRIM;
	else{
		gain6++;
		//gain6_take = YES;
		gain6_take = YES;
		new_data1 = YES;
		}
	
	//gain6_hundreds = gain6/100;
	//gain6_tens = ((gain6/10) - (gain6_hundreds*10));
	gain6_tens = gain6/10;
	//gain6_ones = gain6 - ((gain6/10)*10);
	gain6_ones = gain6 - (gain6_tens*10);
	
	}
   else if (encoder_action_data == DOWN){
 	 knob_activity = 6;
	 ch6_mute = NO;	 
	 if (gain6 == GAIN_MIN_TRIM)
	   gain6 = GAIN_MIN_TRIM;
	 else{
		gain6--;
		//gain6_take = YES;
		gain6_take = YES;
		new_data1 = YES;
		}
    
	//gain6_hundreds = gain6/100;
	//gain6_tens = ((gain6/10) - (gain6_hundreds*10));
	gain6_tens = gain6/10;
	//gain6_ones = gain6 - ((gain6/10)*10);
	gain6_ones = gain6 - (gain6_tens*10);
	
	}
   }
   
//	//gain6_hundreds = gain6/100;
//	//gain6_tens = ((gain6/10) - (gain6_hundreds*10));
//	gain6_tens = gain6/10;
//	gain6_ones = gain6 - ((gain6/10)*10);

	return 0;
}
/*************************************************************/
unsigned char GAIN_CONTROL_7(unsigned char encoder_action_data)
{
 if (gain_lock == NO){
  if (encoder_action_data == UP){
  	knob_activity = 7;
	ch7_mute = NO;
	if (gain7 == GAIN_MAX_TRIM)
	   gain7 = GAIN_MAX_TRIM;
	else{
		gain7++;
		//gain7_take = YES;
		gain7_take = YES;
		new_data1 = YES;
		}
	
	//gain7_hundreds = gain7/100;
	//gain7_tens = ((gain7/10) - (gain7_hundreds*10));
	gain7_tens = gain7/10;
	//gain7_ones = gain7 - ((gain7/10)*10);
	gain7_ones = gain7 - (gain7_tens*10);
	
	}
   else if (encoder_action_data == DOWN){
 	 knob_activity = 7;
	 ch7_mute = NO;
	 if (gain7 == GAIN_MIN_TRIM)
	   gain7 = GAIN_MIN_TRIM;
	 else{
		gain7--;
		//gain7_take = YES;
		gain7_take = YES;
		new_data1 = YES;
		}
    
	//gain7_hundreds = gain7/100;
	//gain7_tens = ((gain7/10) - (gain7_hundreds*10));
	gain7_tens = gain7/10;
	//gain7_ones = gain7 - ((gain7/10)*10);
	gain7_ones = gain7 - (gain7_tens*10);
	
	}
  }
  
//	//gain7_hundreds = gain7/100;
//	//gain7_tens = ((gain7/10) - (gain7_hundreds*10));
//	gain7_tens = gain7/10;
//	gain7_ones = gain7 - ((gain7/10)*10);

	return 0;
}
/*************************************************************/
unsigned char GAIN_CONTROL_8(unsigned char encoder_action_data)
{
 if (gain_lock == NO){
  if (encoder_action_data == UP){
  	knob_activity = 8;
	ch8_mute = NO;
	if (gain8 == GAIN_MAX_TRIM)
	   gain8 = GAIN_MAX_TRIM;
	else{
		gain8++;
		//gain8_take = YES;
		gain8_take = YES;
		new_data1 = YES;
		}
	
	//gain8_hundreds = gain8/100;
	//gain8_tens = ((gain8/10) - (gain8_hundreds*10));
	gain8_tens = gain8/10;
	//gain8_ones = gain8 - ((gain8/10)*10);
	gain8_ones = gain8 - (gain8_tens*10);
	
	}
   else if (encoder_action_data == DOWN){
 	 knob_activity = 8;
	 ch8_mute = NO;
	 if (gain8 == GAIN_MIN_TRIM)
	   gain8 = GAIN_MIN_TRIM;
	 else{
		gain8--;
		//gain8_take = YES;
		gain8_take = YES;
		new_data1 = YES;
		}
    
	//gain8_hundreds = gain8/100;
	//gain8_tens = ((gain8/10) - (gain8_hundreds*10));
	gain8_tens = gain8/10;
	//gain8_ones = gain8 - ((gain8/10)*10);
	gain8_ones = gain8 - (gain8_tens*10);
	
	}
   }
   
//	//gain8_hundreds = gain8/100;
//	//gain8_tens = ((gain8/10) - (gain8_hundreds*10));
//	gain8_tens = gain8/10;
//	gain8_ones = gain8 - ((gain8/10)*10);

	return 0;
}

/*************************************************************/
/*  END OF ENCODER FUNCTIONS
/*************************************************************/
void DATA_initialization(void)
{
// UART0_disable();
 
// SAVE_PRESET1();
// SAVE_PRESET2();
// SAVE_PRESET3();
// SAVE_PRESET4();
 LEDS_OFF();
 if (mode_select == MODE1){
	   PB_LED4_OFF;
//Ali-Rem	   PB_LED3_ON;
	   }
 else{
	   PB_LED4_ON;
//Ali-Rem	   PB_LED3_OFF;
	   mode_select = MODE4;
	   }
 
 if (source_select == ANALOG){
	   PB_LED2_ON;
	   PB_LED1_OFF;
	   PB_LED3_OFF;
	   PB_LED5_OFF; //Ali-Add
	   PB_LED6_OFF; //Ali-Add
	   }
 else if (source_select == SDI12){
//Ali-Rem	   PB_LED3_ON;
	   PB_LED5_ON; //Ali-Add
	   PB_LED6_OFF; //Ali-Add
	   PB_LED3_OFF; //Ali-Add
	   PB_LED2_OFF;
	   PB_LED1_OFF;
	   }
//Ali-Add Start
 else if (source_select == SDI34){
	   PB_LED5_ON; 
	   PB_LED6_OFF; 
	   PB_LED3_ON; 
	   PB_LED2_OFF;
	   PB_LED1_OFF;
	   }
 else if (source_select == SDI56){
	   PB_LED5_OFF;
	   PB_LED6_ON;
	   PB_LED3_OFF; 
	   PB_LED2_OFF;
	   PB_LED1_OFF;
	   }
 else if (source_select == SDI78){
	   PB_LED5_OFF;
	   PB_LED6_ON;
	   PB_LED3_ON; 
	   PB_LED2_OFF;
	   PB_LED1_OFF;
	   }
//Ali-Add End */
 else{ 
	   source_select = AES110;
	   PB_LED1_ON;
	   PB_LED2_OFF;
	   PB_LED3_OFF;
	   PB_LED5_OFF; //Ali-Add
	   PB_LED6_OFF; //Ali-Add
	   }
	   
// UART0_enable();
 
 dial_information[0].dial_pwr = BIT0;
 dial_information[1].dial_pwr = BIT1;
 dial_information[2].dial_pwr = BIT2;
 dial_information[3].dial_pwr = BIT3;
 dial_information[4].dial_pwr = BIT4;
 dial_information[5].dial_pwr = BIT5;
 dial_information[6].dial_pwr = BIT6;
 dial_information[7].dial_pwr = BIT7;
 dial_information[8].dial_pwr = BIT8;
 
 //dial_information[0].dial_leds = CONVERT_DIAL_INFORMATION(gain1, ch1_mute);
 //dial_information[1].dial_leds = CONVERT_DIAL_INFORMATION(gain2, ch2_mute);
 //dial_information[2].dial_leds = CONVERT_DIAL_INFORMATION(gain3, ch3_mute);
 //dial_information[3].dial_leds = CONVERT_DIAL_INFORMATION(gain4, ch4_mute);
 //dial_information[4].dial_leds = CONVERT_DIAL_INFORMATION(gain5, ch5_mute);
 //dial_information[5].dial_leds = CONVERT_DIAL_INFORMATION(gain6, ch6_mute);
 //dial_information[6].dial_leds = CONVERT_DIAL_INFORMATION(gain7, ch7_mute);
 //dial_information[7].dial_leds = CONVERT_DIAL_INFORMATION(gain8, ch8_mute);
 //dial_information[8].dial_leds = CONVERT_DIAL_INFORMATION(volume, master_mute);
 
 dial_information[0].dial_leds = CONVERT_DIAL_INFORMATION(gain1);
 dial_information[1].dial_leds = CONVERT_DIAL_INFORMATION(gain2);
 dial_information[2].dial_leds = CONVERT_DIAL_INFORMATION(gain3);
 dial_information[3].dial_leds = CONVERT_DIAL_INFORMATION(gain4);
 dial_information[4].dial_leds = CONVERT_DIAL_INFORMATION(gain5);
 dial_information[5].dial_leds = CONVERT_DIAL_INFORMATION(gain6);
 dial_information[6].dial_leds = CONVERT_DIAL_INFORMATION(gain7);
 dial_information[7].dial_leds = CONVERT_DIAL_INFORMATION(gain8);
 dial_information[8].dial_leds = CONVERT_DIAL_INFORMATION(volume);
 
}
/*************************************************************/
void LEDS_OFF(void)
{
// PB_LED1_OFF;
// PB_LED2_OFF;
// PB_LED3_OFF;
// PB_LED4_OFF;
}
/*************************************************************************/
//signed long CONVERT_DIAL_INFORMATION(unsigned char data_in, unsigned char mute_data)
signed long CONVERT_DIAL_INFORMATION(unsigned char data_in)
{
 signed long data_out = 0;
 unsigned char index = 0, i = 0;
  
 
 //if ((data_in == 0) || (mute_data == YES))  // mute data
 if (data_in == 0)  // mute data
 	data_out = 0;
	
 else{
  	index = data_in/DIVISOR;
 	
	if (index > NumberOfLeds)
	   index = NumberOfLeds;
	
 	if (data_in < 6)				  	 		// bit0 of the dial meter
	   data_out = 1;
 
 	else{
	   data_out = 0xFFFFFFFF;
	   while (i < (index)){
 	   		 WDR();
	   		 data_out = data_out << 1;
	   		 i++;
	   		 }
       data_out = data_out ^ 0xFFFFFFFF;  // invert the data to get the proper information

	   }
	}
	
 return data_out;
}
/*****************************************************************/
signed long MSB_LED(unsigned long data_out)
{
 unsigned char i;
 signed long data_modified = 1;
 
 i = 32;
 while (((data_out & BIT31) == 0) && (i != 0)){  //BIT COUNTER = 32
    i--;
  	data_out = data_out << 1;	 	  // left shift 1 place
  	WDR();
  	}
 
 if (i != 0)
 	data_modified = data_modified << (i-1);
 else
 	data_modified = 0;

 return data_modified;
}
/*****************************************************************/
// this is hold the bar and the master led when dim is activated
signed long DIM_LED_BAR_DOT(unsigned long data_out)
{
 unsigned char i;
 signed long data_modified = 1;
 unsigned long temp;
 unsigned char dim_shift;
 
 temp = data_out;
 
 i = 32;
 while (((data_out & BIT31) == 0) && (i != 0)){  //BIT COUNTER = 32
    i--;
  	data_out = data_out << 1;	 	  // left shift 1 place
  	WDR();
  	}
 
 if (i >= DIM_SECTION1_THRESHOLD){
 	dim_shift = (i-DIM_SECTION1);
 	temp = temp >> (i-dim_shift);
	data_modified = (data_modified << (i-1)) | temp;
	}
 else if (i < DIM_SECTION3_THRESHOLD){
 	dim_shift = (i-DIM_SECTION3);
 	temp = temp >> (i-dim_shift);
	data_modified = (data_modified << (i-1)) | temp;
	}
 else if (i < DIM_SECTION1_THRESHOLD){
 	dim_shift = (i-DIM_SECTION2);
 	temp = temp >> (i-dim_shift);
	data_modified = (data_modified << (i-1)) | temp;
	}
 else
 	data_modified = 0;

 return data_modified;
}
/*****************************************************************/
// this is hold the bar when dim is activated
signed long DIM_LED_BAR(unsigned long data_out)
{
 unsigned char i;
 signed long data_modified = 1;
 unsigned long temp;
 unsigned char dim_shift;
 
 temp = data_out;
 
 i = 32;
 while (((data_out & BIT31) == 0) && (i != 0)){  //BIT COUNTER = 32
    i--;
  	data_out = data_out << 1;	 	  // left shift 1 place
  	WDR();
  	}
 
 if (i >= DIM_SECTION1_THRESHOLD){
 	dim_shift = (i-DIM_SECTION1);
 	temp = temp >> (i-dim_shift);
	data_modified = temp;
	}
 else if (i < DIM_SECTION3_THRESHOLD){
 	dim_shift = (i-DIM_SECTION3);
 	temp = temp >> (i-dim_shift);
	data_modified = temp;
	}
 else if (i < DIM_SECTION1_THRESHOLD){
 	dim_shift = (i-DIM_SECTION2);
 	temp = temp >> (i-dim_shift);
	data_modified = temp;
	}
 else
 	data_modified = 0;

 return data_modified;
}

/*************************************************************************/
void ALTERA_RESET(unsigned int delay)
{
 PORTD |= altera_reset;	   	 // altera in reset
 
 while (delay != 0){
  WDR();
  delay--;
  }
 
  PORTD &= ~altera_reset;	// altera out of reset
  //PORTC |= 0x1F; 			//SET SD RESETS
}
/*****************************************************************/
// call this routine to write to the audio reciever
void ALTERA_write(void)
{
 //if (update_gain1 == YES){
 if (update == 1){
 	update_gain1 = NO;
	//dial_information[0].dial_leds = CONVERT_DIAL_INFORMATION(gain1, ch1_mute);
	dial_information[0].dial_leds = CONVERT_DIAL_INFORMATION(gain1);
	write_data_int(dial_information[0].dial_pwr);
	if (loss_of_com == YES)
	   write_data_long(0);
 	   
	else if (ch1_mute == YES){
	   if (led_flash_status == ON)
	   //	  write_data_long(dial_information[0].dial_leds);
	   		  write_data_long(MSB_LED(dial_information[0].dial_leds));
 	   else
	   //	  write_data_long(dial_information[0].dial_leds >> FLASH_SHIFT);
	   		  write_data_long(0);
 	   }
	else
   	  write_data_long(dial_information[0].dial_leds);

 	STROBE_WRITE_LOW;
 	STROBE_WRITE_HIGH;
 	STROBE_WRITE_LOW;
	}

 //else if (update_gain2 == YES){
 else if (update == 2){
 //if (1){
 	update_gain2 = NO;
	//dial_information[1].dial_leds = CONVERT_DIAL_INFORMATION(gain2, ch2_mute);
	dial_information[1].dial_leds = CONVERT_DIAL_INFORMATION(gain2);
	write_data_int(dial_information[1].dial_pwr);
 	//write_data_long(dial_information[1].dial_leds);
	if (loss_of_com == YES)
	   write_data_long(0);
 	
	else if (ch2_mute == YES){
	   if (led_flash_status == ON)
	   //	  write_data_long(dial_information[1].dial_leds);
	   		  write_data_long(MSB_LED(dial_information[1].dial_leds));
 	   else
	   //	  write_data_long(dial_information[1].dial_leds >> FLASH_SHIFT);
	   		  write_data_long(0);
 	   }
	else
   	  write_data_long(dial_information[1].dial_leds);

 	
 	STROBE_WRITE_LOW;
 	STROBE_WRITE_HIGH;
 	STROBE_WRITE_LOW;
	}
	
 //else if (update_gain3 == YES){
 else if (update == 3){
 	update_gain3 = NO;
	//dial_information[2].dial_leds = CONVERT_DIAL_INFORMATION(gain3, ch3_mute);
	dial_information[2].dial_leds = CONVERT_DIAL_INFORMATION(gain3);
	write_data_int(dial_information[2].dial_pwr);
    //write_data_long(dial_information[2].dial_leds);
	if (loss_of_com == YES)
	   write_data_long(0);
 	
	else if (ch3_mute == YES){
	   if (led_flash_status == ON)
	   //	  write_data_long(dial_information[2].dial_leds);
	   		  write_data_long(MSB_LED(dial_information[2].dial_leds));
 	   else
	   //	  write_data_long(dial_information[2].dial_leds >> FLASH_SHIFT);
	   		  write_data_long(0);
 	   }
	else
	   	  write_data_long(dial_information[2].dial_leds);
	
 	
 	STROBE_WRITE_LOW;
 	STROBE_WRITE_HIGH;
 	STROBE_WRITE_LOW;
 	}
	
 //else if (update_gain4 == YES){
 else if (update == 4){
 	update_gain4 = NO;
	//dial_information[3].dial_leds = CONVERT_DIAL_INFORMATION(gain4, ch4_mute);
	dial_information[3].dial_leds = CONVERT_DIAL_INFORMATION(gain4);
	write_data_int(dial_information[3].dial_pwr);
 	//write_data_long(dial_information[3].dial_leds);
	if (loss_of_com == YES)
	   write_data_long(0);
 	
	else if (ch4_mute == YES){
	   if (led_flash_status == ON)
	   //	  write_data_long(dial_information[3].dial_leds);
	   		  write_data_long(MSB_LED(dial_information[3].dial_leds));
 	   else
	   //	  write_data_long(dial_information[3].dial_leds >> FLASH_SHIFT);
	   		  write_data_long(0);
 	   }
	else
      write_data_long(dial_information[3].dial_leds);
	   		
 	
	
 	STROBE_WRITE_LOW;
 	STROBE_WRITE_HIGH;
 	STROBE_WRITE_LOW;
	}
	
 //else if (update_gain5 == YES){
 else if (update == 5){
 	update_gain5 = NO;
	//dial_information[4].dial_leds = CONVERT_DIAL_INFORMATION(gain5, ch5_mute);
	dial_information[4].dial_leds = CONVERT_DIAL_INFORMATION(gain5);
	write_data_int(dial_information[4].dial_pwr);
    //write_data_long(dial_information[4].dial_leds);
	if (loss_of_com == YES)
	   write_data_long(0);
 	
	else if (ch5_mute == YES){
	   if (led_flash_status == ON)
	   //	  write_data_long(dial_information[4].dial_leds);
	   		  write_data_long(MSB_LED(dial_information[4].dial_leds));
 	   else
	   //	  write_data_long(dial_information[4].dial_leds >> FLASH_SHIFT);
	   		  write_data_long(0);
 	   }
	else
	  write_data_long(dial_information[4].dial_leds);
	   
 	
  	STROBE_WRITE_LOW;
 	STROBE_WRITE_HIGH;
 	STROBE_WRITE_LOW;
 	}
	
 //else if (update_gain6 == YES){
 else if (update == 6){
 //if (1){
 	update_gain6 = NO;
	//dial_information[5].dial_leds = CONVERT_DIAL_INFORMATION(gain6, ch6_mute);
	dial_information[5].dial_leds = CONVERT_DIAL_INFORMATION(gain6);
	write_data_int(dial_information[5].dial_pwr);
    //write_data_long(dial_information[5].dial_leds);
	if (loss_of_com == YES)
	   write_data_long(0);
 	
	else if (ch6_mute == YES){
	   if (led_flash_status == ON)
	   //	  write_data_long(dial_information[5].dial_leds);
	   		  write_data_long(MSB_LED(dial_information[5].dial_leds));
 	   else
	   //	  write_data_long(dial_information[5].dial_leds >> FLASH_SHIFT);
	   		  write_data_long(0);
 	   }
	else
	  write_data_long(dial_information[5].dial_leds);
	   
    
    STROBE_WRITE_LOW;
 	STROBE_WRITE_HIGH;
 	STROBE_WRITE_LOW;
 	}
	
 //else if (update_gain7 == YES){
 else if (update == 7){
 	update_gain7 = NO;
	//dial_information[6].dial_leds = CONVERT_DIAL_INFORMATION(gain7, ch7_mute);
	dial_information[6].dial_leds = CONVERT_DIAL_INFORMATION(gain7);
	write_data_int(dial_information[6].dial_pwr);
    //write_data_long(dial_information[6].dial_leds);
	if (loss_of_com == YES)
	   write_data_long(0);
 	
	else if (ch7_mute == YES){
	   if (led_flash_status == ON)
	   //	  write_data_long(dial_information[6].dial_leds);
	   		  write_data_long(MSB_LED(dial_information[6].dial_leds));
 	   else
	   //	  write_data_long(dial_information[6].dial_leds >> FLASH_SHIFT);
	   		  write_data_long(0);
 	   }
	else
	  write_data_long(dial_information[6].dial_leds);
	   
    
    STROBE_WRITE_LOW;
 	STROBE_WRITE_HIGH;
 	STROBE_WRITE_LOW;
 	}
	
 //else if (update_gain8 == YES){
 else if (update == 8){
 	update_gain8 = NO;
 	//dial_information[7].dial_leds = CONVERT_DIAL_INFORMATION(gain8, ch8_mute);
	dial_information[7].dial_leds = CONVERT_DIAL_INFORMATION(gain8);
	write_data_int(dial_information[7].dial_pwr);
    //write_data_long(dial_information[7].dial_leds);
	if (loss_of_com == YES)
	   write_data_long(0);
 	
	else if (ch8_mute == YES){
	   if (led_flash_status == ON)
	   //	  write_data_long(dial_information[7].dial_leds);
	   		  write_data_long(MSB_LED(dial_information[7].dial_leds));
 	   else
	   //	  write_data_long(dial_information[7].dial_leds >> FLASH_SHIFT);
	   		  write_data_long(0);
 	   }
	else
	  write_data_long(dial_information[7].dial_leds);
	   
    
    STROBE_WRITE_LOW;
 	STROBE_WRITE_HIGH;
 	STROBE_WRITE_LOW;
	}
	
 else if (update == 9){
 	update_volume = NO;
	dial_information[8].dial_leds = CONVERT_DIAL_INFORMATION(volume);
	write_data_int(dial_information[8].dial_pwr);
	if (loss_of_com == YES)
	   write_data_long(0);
	else if (master_mute == YES){
   	  	 if (led_flash_status == ON)
   		  	write_data_long(MSB_LED(dial_information[8].dial_leds));
         else
   		  	write_data_long(0);
 	     }
	else if (dim_enabled == YES){
	 	 if (led_flash_status == ON)
	   	 	write_data_long(DIM_LED_BAR_DOT(dial_information[8].dial_leds));
 	 	 else
	   	 	write_data_long(DIM_LED_BAR(dial_information[8].dial_leds));
	  	 }
	else
	  write_data_long(dial_information[8].dial_leds);
   

 
 	STROBE_WRITE_LOW;
 	STROBE_WRITE_HIGH;
 	STROBE_WRITE_LOW;
	}
 
 if (update == 9)
 	update = 1;
 else 
 	update++;
	
}
/*****************************************************************/
// call this routine to write data  
void write_data(unsigned char data_out)
{
 unsigned char i;
 
 ALTERA_CLOCK_LOW;		  	  	  // have clock low
 
 for (i=0;i<8;i++) 	  			  //BIT COUNTER = 8
 {
  if ((data_out & 0x80) == 0)
  	 ALTERA_DATA_WRITE_LOW;		   	      // send 0 for data
  else
  	 ALTERA_DATA_WRITE_HIGH;			  // send 1 for data
  
  data_out = data_out << 1;	 	  // left shift 1 place

  ALTERA_CLOCK_HIGH;
  ALTERA_CLOCK_LOW;
 }
}
/*****************************************************************/
// call this routine to write data  
void write_data_long(unsigned long data_out)
{
 unsigned char i;
 
 ALTERA_CLOCK_LOW;		  	  	  // have clock low
 
 for (i=0;i<BIT_COUNTER_LONG;i++) 	  		 //BIT COUNTER = 32
 {
  if ((data_out & BIT31) == 0)
  	 ALTERA_DATA_WRITE_LOW;		   	      // send 0 for data
  else
  	 ALTERA_DATA_WRITE_HIGH;			  // send 1 for data
  
  data_out = data_out << 1;	 	  // left shift 1 place

  ALTERA_CLOCK_HIGH;
  ALTERA_CLOCK_LOW;
  WDR();
  
 }
}
/*****************************************************************/
// call this routine to write data  
void write_data_int(unsigned int data_out)
{
 unsigned char i;
 
 ALTERA_CLOCK_LOW;		  	  	  // have clock low
 
 for (i=0;i<BIT_COUNTER_INT;i++) 		  //BIT COUNTER = 16
 {
  if ((data_out & BIT15) == 0)
  	 ALTERA_DATA_WRITE_LOW;		   	      // send 0 for data
  else
  	 ALTERA_DATA_WRITE_HIGH;			  // send 1 for data
  
  data_out = data_out << 1;	 	  // left shift 1 place

  ALTERA_CLOCK_HIGH;
  ALTERA_CLOCK_LOW;
  WDR();
  
 }
}

/******************************************************************/
 // call this routine to reads the ALTERA data
 // 18 BYTES of data
 // ALTERA 1-6 are for the first group of audio
 
 // ALTERA 1-4 are audio sample counts
 // ALTERA 5 
 // ALTERA 6 is alignment check
 
 // ALTERA 7-12 are for the second group of audio
 
 // ALTERA 7-10 are audio sample counts
 // ALTERA 11 
 // ALTERA 12 is alignment check
 
 // ALTERA 13-18 aux
 
 // ALTERA 13 is the DIP SWITCH settings
 // ALTERA 14-16 
 // ALTERA 17 
 // ALTERA 18 is alignment check
 
/* Ali-Rem Start 
void ALTERA_read(void)
{
 STROBE_READ_LOW;
 STROBE_READ_HIGH;
 STROBE_READ_LOW;
 
 ALTERA1 = read_data();
 ALTERA2 = read_data();
 ALTERA3 = read_data();
 ALTERA4 = read_data();
 ALTERA5 = read_data();
 ALTERA6 = read_data();
 
 STROBE_READ_LOW;
 STROBE_READ_HIGH;
 STROBE_READ_LOW;
 
 ALTERA7 = read_data1();
 ALTERA8 = read_data1();
 ALTERA9 = read_data1();
 ALTERA10 = read_data1();
 ALTERA11 = read_data1();
 ALTERA12 = read_data1();
 
 STROBE_READ_LOW;
 STROBE_READ_HIGH;
 STROBE_READ_LOW;
 
 ALTERA13 = read_data2();
 ALTERA14 = read_data2();
 ALTERA15 = read_data2();
 ALTERA16 = read_data2();
 ALTERA17 = read_data2();
 ALTERA18 = read_data2();
 
}
//Ali-Rem End */
/*****************************************************************/
// call this routine to read data  
/* Ali-Rem Start
unsigned char read_data(void)
{
 unsigned char i,data_in;

 ALTERA_CLOCK_LOW;		  	 // have clock low
 data_in = 0;			  	 // reset the data register
 
 for (i=0;i<8;i++) 			 // BIT_COUNTER = 8 
 {
  ALTERA_CLOCK_HIGH; 		// CLOCK HIGH
  ALTERA_CLOCK_LOW;	 		// CLOCK LOW
  
  data_in = data_in << 1;	 // left shift 1 place
  
  if ((DATA_READ) == 0) 
  	 data_in &= ~0x01;	  	 // read 0 for data
  else
  	 data_in |= 0x01;	  	 // read 1 for data
 }
 return data_in;
}
//Ali-Rem End */
/*****************************************************************/
// call this routine to read data  
/*Ali-Rem Start
unsigned char read_data1(void)
{
 unsigned char i,data_in;

 ALTERA_CLOCK_LOW;		  	 // have clock low
 data_in = 0;			  	 // reset the data register
 
 for (i=0;i<8;i++) 			 // BIT_COUNTER = 8 
 {
  ALTERA_CLOCK_HIGH; 		// CLOCK HIGH
  ALTERA_CLOCK_LOW;	 		// CLOCK LOW
  
  data_in = data_in << 1;	 // left shift 1 place
  
  if ((DATA_READ1) == 0) 
  	 data_in &= ~0x01;	  	 // read 0 for data
  else
  	 data_in |= 0x01;	  	 // read 1 for data
 }
 return data_in;
}
//Ali-Rem End */
/*****************************************************************/
// call this routine to read data  
/* Ali-Rem Start
unsigned char read_data2(void)
{
 unsigned char i,data_in;

 ALTERA_CLOCK_LOW;		  	 // have clock low
 data_in = 0;			  	 // reset the data register
 
 for (i=0;i<8;i++) 			 // BIT_COUNTER = 8 
 {
  ALTERA_CLOCK_HIGH; 		// CLOCK HIGH
  ALTERA_CLOCK_LOW;	 		// CLOCK LOW
  
  data_in = data_in << 1;	 // left shift 1 place
  
  if ((DATA_READ2) == 0) 
  	 data_in &= ~0x01;	  	 // read 0 for data
  else
  	 data_in |= 0x01;	  	 // read 1 for data
 }
 return data_in;
}
//Ali-Rem End */
/******** THIS IS THE END OF THE ALTERA SUBROUTINES ***************/
/*************************************************************/
/* 			This section is for the UART					 */
/*************************************************************/
void UART0_setup(void)
{
if ((data_available0 == YES) && (uart_tx_data0 == 0)){
 if ((new_gain1_data == YES) && (new_gain2_data == YES) && (new_gain3_data == YES) && (new_gain4_data == YES) && (new_gain5_data == YES) && (new_gain6_data == YES) && (new_gain7_data == YES) && (new_gain8_data == YES) && (new_volume_data == YES) && (new_preset_data == YES) && (new_mode_data == YES) && (new_source_data == YES))
 	receptions++;
 else if (knob_activity != 0)
    receptions++;
 else{
    receptions = 0;
	rx_constant = RX_CONSTANT_RX;
	}
	
 if (preset_press == YES){
     preset_press = NO;
	 receptions = 0;
	 rx_constant = RX_CONSTANT_IDLE;
	 
	 new_data = YES;
	 new_data1 = YES;
	 
	 new_gain1_data = YES;
	 new_gain2_data = YES;
	 new_gain3_data = YES;
	 new_gain4_data = YES;
	 new_gain5_data = YES;
	 new_gain6_data = YES;
	 new_gain7_data = YES;
	 new_gain8_data = YES;
	 new_volume_data = YES;
	 new_preset_data = YES;
	 new_mode_data = YES;
	 new_source_data = YES;
	 
	 gain1_take = YES;
	 gain2_take = YES;
	 gain3_take = YES;
	 gain4_take = YES;
	 gain5_take = YES;
	 gain6_take = YES;
	 gain7_take = YES;
	 gain8_take = YES;
	 volume_take = YES;
	 //preset_take = YES;
	 //mode_take = YES;
	 //source_take = YES;
	 preset_take = YES;
	 mode_take = YES;
	 source_take = YES;
	 
	 //preset = preset_temp;
	 knob_activity = NO;
	 	 
	 }
	 
 //else if (receptions == RX_CONSTANT){	// if receptions with a new informations is CONSTANT refresh main board
 else if (receptions == rx_constant){	// if receptions with a new informations is CONSTANT refresh main board
 	 receptions = 0;
	 rx_constant = RX_CONSTANT_IDLE;
	 new_data = YES;
	 //new_data1 = YES;
	 
	 new_gain1_data = YES;
	 new_gain2_data = YES;
	 new_gain3_data = YES;
	 new_gain4_data = YES;
	 new_gain5_data = YES;
	 new_gain6_data = YES;
	 new_gain7_data = YES;
	 new_gain8_data = YES;
	 new_volume_data = YES;
	 new_mode_data = YES;
	 new_preset_data = YES;
	 new_source_data = YES;
	 	 
	 gain1_take = YES;
	 gain2_take = YES;
	 gain3_take = YES;
	 gain4_take = YES;
	 gain5_take = YES;
	 gain6_take = YES;
	 gain7_take = YES;
	 gain8_take = YES;
	 volume_take = YES;
	 //mode_take = YES;
	 //preset_take = YES;
	 //source_take = YES;
	 mode_take = YES;
	 preset_take = YES;
	 source_take = YES;
	 
	 }
	 
  else if (new_data1 == YES)
  	   new_data = YES;
  else 
  	   new_data = NO;
  
  if ((gain1_take == NO) && (gain2_take == NO) && (gain3_take == NO) && (gain4_take == NO) && (gain5_take == NO) && (gain6_take == NO) && (gain7_take == NO) && (gain8_take == NO) && (volume_take == NO) && (source_take == NO) && (preset_take == NO) && (mode_take == NO)){
  	 new_data1 = NO;
	 knob_activity = NO;
	 }
  }
}
/***************************************************************/
void UART0_transmit_counter(void)
{
 if (data_available0 == YES){
 		 // if the user has changed a parameter
		 if (new_data == YES){
		   		if (uart_tx_data0 == 0){
				   gain1_hundreds1 = gain1_hundreds;
				   gain1_tens1 = gain1_tens;
				   gain1_ones1 = gain1_ones;
				   gain2_hundreds1 = gain2_hundreds;
				   gain2_tens1 = gain2_tens;
				   gain2_ones1 = gain2_ones;
				   gain3_hundreds1 = gain3_hundreds;
				   gain3_tens1 = gain3_tens;
				   gain3_ones1 = gain3_ones;
			   	   gain4_hundreds1 = gain4_hundreds;
				   gain4_tens1 = gain4_tens;
				   gain4_ones1 = gain4_ones;
				   gain5_hundreds1 = gain5_hundreds;
				   gain5_tens1 = gain5_tens;
				   gain5_ones1 = gain5_ones;
				   gain6_hundreds1 = gain6_hundreds;
				   gain6_tens1 = gain6_tens;
				   gain6_ones1 = gain6_ones;
 				   gain7_hundreds1 = gain7_hundreds;
				   gain7_tens1 = gain7_tens;
				   gain7_ones1 = gain7_ones;
				   gain8_hundreds1 = gain8_hundreds;
				   gain8_tens1 = gain8_tens;
				   gain8_ones1 = gain8_ones;
				   volume_hundreds1 = volume_hundreds;
				   volume_tens1 = volume_tens;
				   volume_ones1 = volume_ones;
				   preset1 = preset;
				   mode_select1 = mode_select;
				   source_select1 = source_select;
				   
				   UART0_transmit(POUND);
				   }
				else if (uart_tx_data0 == 1){
			   	   UART0_transmit(chA);
				  }
			   else if (uart_tx_data0 == 2){
			      if (new_gain1_data == NO){
				  	 UART0_transmit(NO);
					 gain1_take = NO;
					 }
				  else{
				  	  if (gain1_take != NO){
					  	 UART0_transmit(YES);
					  	 gain1_take--;
						 }
					  else{
					  	  UART0_transmit(NO);
						  new_gain1_data = NO;
						  }
					  }
				   }
			   else if (uart_tx_data0 == 3){
			   	  if (ch1_mute == YES)
				  	 UART0_transmit(chF);
				  else
				  	  UART0_transmit(gain1_tens1);
				  }
			   else if (uart_tx_data0 == 4){
			   	  if (ch1_mute == YES)
				  	 UART0_transmit(chF);
				  else
				  	  UART0_transmit(gain1_ones1);
				  }
    			else if (uart_tx_data0 == 5){
			   	  UART0_transmit(chB);
				  }
			  else if (uart_tx_data0 == 6){
			      if (new_gain2_data == NO){
				  	 UART0_transmit(NO);
					 gain2_take = NO;
					 }
				  else{
				  	  if (gain2_take != NO){
					  	 UART0_transmit(YES);
					  	 gain2_take--;
						 }
					  else{
					  	  UART0_transmit(NO);
						  new_gain2_data = NO;
						  }
					  }
				   }
				   
			   else if (uart_tx_data0 == 7){
			   	  if (ch2_mute == YES)
				  	 UART0_transmit(chF);
				  else
				  	  UART0_transmit(gain2_tens1);
				  }
			   else if (uart_tx_data0 == 8){
			   	  if (ch2_mute == YES)
				  	 UART0_transmit(chF);
				  else
				  	  UART0_transmit(gain2_ones1);
				  }
				else if (uart_tx_data0 == 9){
			   	  UART0_transmit(chC);
				  }
			   else if (uart_tx_data0 == 10){
			      if (new_gain3_data == NO){
				  	 UART0_transmit(NO);
					 gain3_take = NO;
					 }
				  else{
				  	  if (gain3_take != NO){
					  	 UART0_transmit(YES);
					  	 gain3_take--;
						 }
					  else{
					  	  UART0_transmit(NO);
						  new_gain3_data = NO;
						  }
					  }
				   }
			   else if (uart_tx_data0 == 11){
			   	  if (ch3_mute == YES)
				  	 UART0_transmit(chF);
				  else
				  	  UART0_transmit(gain3_tens1);
				  }
			   else if (uart_tx_data0 == 12){
			   	  if (ch3_mute == YES)
				  	 UART0_transmit(chF);
				  else
				  	  UART0_transmit(gain3_ones1);
				  }
				else if (uart_tx_data0 == 13){
				  UART0_transmit(chD);
				  }
			   else if (uart_tx_data0 == 14){
			      if (new_gain4_data == NO){
				  	 UART0_transmit(NO);
					 gain4_take = NO;
					 }
				  else{
				  	  if (gain4_take != NO){
					  	 UART0_transmit(YES);
					  	 gain4_take--;
						 }
					  else{
					  	  UART0_transmit(NO);
						  new_gain4_data = NO;
						  }
					  }
				   }
			   else if (uart_tx_data0 == 15){
			   	  if (ch4_mute == YES)
				  	 UART0_transmit(chF);
				  else
				  	  UART0_transmit(gain4_tens1);
				  }
			   else if (uart_tx_data0 == 16){
			   	  if (ch4_mute == YES)
				  	 UART0_transmit(chF);
				  else
				  	  UART0_transmit(gain4_ones1);
				  }
				else if (uart_tx_data0 == 17){
			   	  UART0_transmit(chE);
				  }
			   else if (uart_tx_data0 == 18){
			      if (new_gain5_data == NO){
				  	 UART0_transmit(NO);
					 gain5_take = NO;
					 }
				  else{
				  	  if (gain5_take != 0){
					  	 UART0_transmit(YES);
					  	 gain5_take--;
						 }
					  else{
					  	  UART0_transmit(NO);
						  new_gain5_data = NO;
						  }
					  }
				   }
			   else if (uart_tx_data0 == 19){
			   	  if (ch5_mute == YES)
				  	 UART0_transmit(chF);
				  else
				  	  UART0_transmit(gain5_tens1);
				  }
			   else if (uart_tx_data0 == 20){
			   	  if (ch5_mute == YES)
				  	 UART0_transmit(chF);
				  else
				  	  UART0_transmit(gain5_ones1);
				  }
				else if (uart_tx_data0 == 21){
				  UART0_transmit(chG);
				  }
			   else if (uart_tx_data0 == 22){
			      if (new_gain6_data == NO){
				  	 UART0_transmit(NO);
					 gain6_take = NO;
					 }
				  else{
				  	  if (gain6_take != NO){
					  	 UART0_transmit(YES);
					  	 gain6_take--;
						 }
					  else{
					  	  UART0_transmit(NO);
						  new_gain6_data = NO;
						  }
					  }
				   }
			   else if (uart_tx_data0 == 23){
			   	  if (ch6_mute == YES)
				  	 UART0_transmit(chF);
				  else
				  	  UART0_transmit(gain6_tens1);
				  }
			   else if (uart_tx_data0 == 24){
			   	  if (ch6_mute == YES)
				  	 UART0_transmit(chF);
				  else
				  	  UART0_transmit(gain6_ones1);
				  }
				else if (uart_tx_data0 == 25){
			   	  UART0_transmit(chH);
				  }
			   else if (uart_tx_data0 == 26){
			      if (new_gain7_data == NO){
				  	 UART0_transmit(NO);
					 gain7_take = NO;
					 }
				  else{
				  	  if (gain7_take != NO){
					  	 UART0_transmit(YES);
					  	 gain7_take--;
						 }
					  else{
					  	  UART0_transmit(NO);
						  new_gain7_data = NO;
						  }
					  }
				   }
			   else if (uart_tx_data0 == 27){
			   	  if (ch7_mute == YES)
				  	 UART0_transmit(chF);
				  else
				  	  UART0_transmit(gain7_tens1);
				  }
			   else if (uart_tx_data0 == 28){
			   	  if (ch7_mute == YES)
				  	 UART0_transmit(chF);
				  else
				  	  UART0_transmit(gain7_ones1);
				  }
				else if (uart_tx_data0 == 29){
			   	  UART0_transmit(chI);
				  }
			  else if (uart_tx_data0 == 30){
			      if (new_gain8_data == NO){
				  	 UART0_transmit(NO);
					 gain8_take = NO;
					 }
				  else{
				  	  if (gain8_take != NO){
					  	 UART0_transmit(YES);
					  	 gain8_take--;
						 }
					  else{
					  	  UART0_transmit(NO);
						  new_gain8_data = NO;
						  }
					  }
				   }
			   else if (uart_tx_data0 == 31){
			   	  if (ch8_mute == YES)
				  	 UART0_transmit(chF);
				  else
				  	  UART0_transmit(gain8_tens1);
				  }
			   else if (uart_tx_data0 == 32){
			   	  if (ch8_mute == YES)
				  	 UART0_transmit(chF);
				  else
				  	  UART0_transmit(gain8_ones1);
				  }
				else if (uart_tx_data0 == 33){
			   	  UART0_transmit(chV);
				  }
			   else if (uart_tx_data0 == 34){
			      if (new_volume_data == NO){
				  	 UART0_transmit(NO);
					 volume_take = NO;
					 }
				  else{
				  	  if (volume_take != NO){
					  	 UART0_transmit(YES);
					  	 volume_take--;
						 }
					  else{
					  	  UART0_transmit(NO);
						  new_volume_data = NO;
						  } 
					  }
				   }
			   else if (uart_tx_data0 == 35){
			   	  if (master_mute == YES)
				  	 UART0_transmit(chF);
				  else
				  	  UART0_transmit(volume_tens1);
				  }
			   else if (uart_tx_data0 == 36){
			   	  if (master_mute == YES)
				  	 UART0_transmit(chF);
				  else
				  	  UART0_transmit(volume_ones1);
				  }
			   else if (uart_tx_data0 == 37){
			   	  UART0_transmit(chP);
				  }
			   else if (uart_tx_data0 == 38){
			   	  if (new_preset_data == NO){
				  	 UART0_transmit(NO);
					 preset_take = NO;
					 }
				  else{
				  	  if (preset_take != NO){
					  	 UART0_transmit(YES);
					  	 preset_take--;
						 }
					  else{
					  	  UART0_transmit(NO);
						  new_preset_data = NO;
						  } 
					  }
				   }
			   else if (uart_tx_data0 == 39){
			   	  UART0_transmit(preset1);
				  }
			   else if (uart_tx_data0 == 40){
			   	  UART0_transmit(chM);
				  }
			   else if (uart_tx_data0 == 41){
			   	  if (new_mode_data == NO){
				  	 UART0_transmit(NO);
					 mode_take = NO;
					 }
				  else{
				  	  if (mode_take != NO){
					  	 UART0_transmit(YES);
					  	 mode_take--;
						 }
					  else{
					  	  UART0_transmit(NO);
						  new_mode_data = NO;
						  } 
					  }
				   }
			   else if (uart_tx_data0 == 42){
			   	  UART0_transmit(mode_select1);
				  }
			   else if (uart_tx_data0 == 43){
			   	  UART0_transmit(chS);
				  }
			   else if (uart_tx_data0 == 44){
			   	  if (new_source_data == NO){
				  	 UART0_transmit(NO);
					 source_take = NO;
					 }
				  else{
				  	  if (source_take != NO){
					  	 UART0_transmit(YES);
					  	 source_take--;
						 }
					  else{
					  	  UART0_transmit(NO);
						  new_source_data = NO;
						  } 
					  }
				   }
			   else if (uart_tx_data0 == 45){
			   	  UART0_transmit(source_select1);
				  }
			   else if (uart_tx_data0 == 46){
				   UART0_transmit(DOLLAR);
				   }
				
			   else{
			   		uart_tx_data0 = 0;
					data_available0 = NO;
					start_com_timer = YES;
					}
			   }
		
		// if the user has not changed any variables
		else if (new_data == NO){
	     	   if (uart_tx_data0 == 0){
	   	  	   	  gain1_take = NO;
	 			  gain2_take = NO;
				  gain3_take = NO;
	 			  gain4_take = NO;
	 			  gain5_take = NO;
	 			  gain6_take = NO;
	 			  gain7_take = NO;
	 			  gain8_take = NO;
	 			  volume_take = NO;
	 			  mode_take = NO;
	 			  preset_take = NO;
				  source_take = NO;
				  
				  UART0_transmit(POUND);
		  		  }
	   		  else if (uart_tx_data0 == 1){
		  	  	  UART0_transmit(chX);
		  		  }
	   		  else if (uart_tx_data0 == 2){
  			  	  UART0_transmit(sdi_carrier_lock);
				  }
			  else if (uart_tx_data0 == 3){
	   	  	  	  UART0_transmit(DOLLAR);
		  		  }
	          else{
	   	  	  	  uart_tx_data0 = 0;
				  data_available0 = NO;
				  start_com_timer = YES;
				  }
			   }
			}
}
/****************************************************************/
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
			//SIEMENS8_lcd_display(error);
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
  unsigned char i = 0;
  unsigned char data_temp;
    
 //if (data_available0 != YES){
  if ((uart_new_data_sorted0 != 0) && (uart_sort_data0 == NO)){
 	uart_new_data_sorted0--;
	if ((uart_received_POUND0 == NO) && (*(data_buffer + translate_index0) == POUND)){
		uart_received_POUND0 = YES;
		rx_index_temp0 = 0;

		start_timer = YES;
		
		if (translate_index0 == UART_RECEIVE_BUFFER)
		   translate_index0 = 0;
		else
		   translate_index0++;
	   }

	else if ((uart_received_DOLLAR0 == NO) && (uart_received_POUND0 == YES)){
	   if (*(data_buffer + translate_index0) == DOLLAR){
			uart_received_DOLLAR0 = YES;
			uart_sort_data0 = YES;		 					   // dollar has been received sort data
			if (translate_index0 == UART_RECEIVE_BUFFER)
			   translate_index0 = 0;
			else
			   translate_index0++;
			}
		else{
			rx_buffer[rx_index_temp0] = *(data_buffer + translate_index0);
			
			if (rx_index_temp0 < RX_BUFFER)
			   rx_index_temp0++;
			else
			   rx_index_temp0 = 0;
			   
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
    if (data_available0 != YES){
  	 // if dollar and pound has been received then begin to process data
  	 if ((uart_received_POUND0 == YES) && (uart_received_DOLLAR0 == YES)){
	 
	 	data_available0 = YES;
		com_counter0 = 0;
		
		loss_of_com = NO;
		start_com_timer = NO;
		start_timer = NO;
		
	/************************************************************/
		  if ((rx_buffer[0] == chX) && (index2 == 0) && (rx_index_temp0 == 6)){
			 if (rx_buffer[1] == YES)
			 	sdi34_enabled = YES;
			 else if (rx_buffer[1] == NO)
			 	sdi34_enabled = NO;
			
			 if (rx_buffer[4] == chN)
			 	dim_enabled = rx_buffer[5];
				
			 
			 	new_gain1_data = YES;
				new_gain2_data = YES;
				new_gain3_data = YES;
				new_gain4_data = YES;
				new_gain5_data = YES;
				new_gain6_data = YES;
				new_gain7_data = YES;
				new_gain8_data = YES;
				new_volume_data = YES;
				new_mode_data = YES;
				new_preset_data = YES;
				new_source_data = YES;
				
				//}
			 
			 uart_received_POUND0 = NO;
		 	 uart_received_DOLLAR0 = NO;
		 	 uart_sort_data0 = NO;
			 index2 = 4;
			 while (i < RX_BUFFER){
			    rx_buffer[i] = 0;
				i++;
				}
			}
				
	  // audio channel 1 data 
        else if ((rx_buffer[0] == chA) && (index2 == 0) && (rx_index_temp0 == 45)){
			 new_data1 = NO;
			 if (rx_buffer[1] == QUESTION){
			 	new_gain1_data = YES;
				index2 = 4;
				}
				
			 else if (rx_buffer[1] == YES){
			 	  index2 = 4;
				  if (knob_activity != 1){
				  	 new_gain1_data = NO;
				  	 if ((rx_buffer[2] < VOL_TENS_MAX) && (rx_buffer[3] < VOL_ONES_MAX)){
			 	  	 	gain1 = rx_buffer[2]*10 + rx_buffer[3];
					 	gain1_tens = rx_buffer[2];
					 	gain1_ones = rx_buffer[3];
					 	ch1_mute = NO;
					 	}
			      	 else if ((rx_buffer[2] == chF) && (rx_buffer[3] == chF)){
				  	    ch1_mute = YES;
					 	}
					 }
				  else
				  	  knob_count++;
	              }
				  	   
				}
        else{
			 UART0_disable();
			 NOP();
			 NOP();
			 UART0_enable();
			 }
			 				
		// audio channel 2 data 
        if ((rx_buffer[4] == chB) && (index2 == 4)){
			 if (rx_buffer[5] == QUESTION){
			 	new_gain2_data = YES;
				index2 = 8;
				}
				
			 else if (rx_buffer[5] == YES){
			 	  index2 = 8;
				  if (knob_activity != 2){
				  	 new_gain2_data = NO;
			 	  	 if ((rx_buffer[6] < VOL_TENS_MAX) && (rx_buffer[7] < VOL_ONES_MAX)){
			 	  	 	gain2 = rx_buffer[6]*10 + rx_buffer[7];
					 	gain2_tens = rx_buffer[6];
					 	gain2_ones = rx_buffer[7];
					 	ch2_mute = NO;
					 	}
			      	 else if ((rx_buffer[6] == chF) && (rx_buffer[7] == chF)){
				  	    ch2_mute = YES;
					 	}
					 }
				  else
				  	  knob_count++;
	              }
				  
				}
		
		// audio channel 3 data 
        if ((rx_buffer[8] == chC) && (index2 == 8)){
			 if (rx_buffer[9] == QUESTION){
			 	new_gain3_data = YES;
				index2 = 12;
				}
				
			 else if (rx_buffer[9] == YES){
			 	  index2 = 12;
				  if (knob_activity != 3){
				  	 new_gain3_data = NO;
				  	 if ((rx_buffer[10] < VOL_TENS_MAX) && (rx_buffer[11] < VOL_ONES_MAX)){
			 	  	 	gain3 = rx_buffer[10]*10 + rx_buffer[11];
					 	gain3_tens = rx_buffer[10];
					 	gain3_ones = rx_buffer[11];
					 	ch3_mute = NO;
					 	}
			      	 else if ((rx_buffer[10] == chF) && (rx_buffer[11] == chF)){
				  	    ch3_mute = YES;
					 	}
					 }
				  else
				  	  knob_count++;
	              }
				}
					
		// audio channel 4 data 
        if ((rx_buffer[12] == chD) && (index2 == 12)){
			 if (rx_buffer[13] == QUESTION){
			 	new_gain4_data = YES;
				index2 = 16;
				}
				
			 else if (rx_buffer[13] == YES){
			 	  index2 = 16;
				  if (knob_activity != 4){
				  	 new_gain4_data = NO;
				  	 if ((rx_buffer[14] < VOL_TENS_MAX) && (rx_buffer[15] < VOL_ONES_MAX)){
			 	  	 	gain4 = rx_buffer[14]*10 + rx_buffer[15];
					 	gain4_tens = rx_buffer[14];
					 	gain4_ones = rx_buffer[15];
					 	ch4_mute = NO;
					 	}
			         else if ((rx_buffer[14] == chF) && (rx_buffer[15] == chF)){
				  	    ch4_mute = YES;
					 	}
					 }
				   else
				   	   knob_count++;
	               }
				   
				}
		
		// audio channel 5 data 
        if ((rx_buffer[16] == chE) && (index2 == 16)){
			 if (rx_buffer[17] == QUESTION){
			 	new_gain5_data = YES;
				index2 = 20;
				}
				
			 else if (rx_buffer[17] == YES){
			 	  index2 = 20;
				  if (knob_activity != 5){
				  	 new_gain5_data = NO;
				  	 if ((rx_buffer[18] < VOL_TENS_MAX) && (rx_buffer[19] < VOL_ONES_MAX)){
			 	  	 	gain5 = rx_buffer[18]*10 + rx_buffer[19];
					 	gain5_tens = rx_buffer[18];
					 	gain5_ones = rx_buffer[19];
					 	ch5_mute = NO;
						}
			      	 else if ((rx_buffer[18] == chF) && (rx_buffer[19] == chF)){
				  	    ch5_mute = YES;
					 	}
					 }
				  else
				  	  knob_count++;
	              }
				  
				}
			
		// audio channel 6 data 
        if ((rx_buffer[20] == chG) && (index2 == 20)){
			 if (rx_buffer[21] == QUESTION){
			 	new_gain6_data = YES;
				index2 = 24;
				}
				
			 else if (rx_buffer[21] == YES){
			 	  index2 = 24;
				  if (knob_activity != 6){
				  	 new_gain6_data = NO;
				  	 if ((rx_buffer[22] < VOL_TENS_MAX) && (rx_buffer[23] < VOL_ONES_MAX)){
			 	  	 	gain6 = rx_buffer[22]*10 + rx_buffer[23];
					 	gain6_tens = rx_buffer[22];
					 	gain6_ones = rx_buffer[23];
					 	ch6_mute = NO;
					 	}
			      	 else if ((rx_buffer[22] == chF) && (rx_buffer[23] == chF)){
				  	 	ch6_mute = YES;
					 	}
					 }
				  else
				  	  knob_count++;
	              }
				  
				}
			
		// audio channel 7 data 
        if ((rx_buffer[24] == chH) && (index2 == 24)){
			 if (rx_buffer[25] == QUESTION){
			 	new_gain7_data = YES;
				index2 = 28;
				}
				
			 else if (rx_buffer[25] == YES){
			 	  index2 = 28;
				  if (knob_activity != 7){
				  	 new_gain7_data = NO;
				  	 if ((rx_buffer[26] < VOL_TENS_MAX) && (rx_buffer[27] < VOL_ONES_MAX)){
			 	  	 	gain7 = rx_buffer[26]*10 + rx_buffer[27];
					 	gain7_tens = rx_buffer[26];
					 	gain7_ones = rx_buffer[27];
					 	ch7_mute = NO;
					 	}
			      	 else if ((rx_buffer[26] == chF) && (rx_buffer[27] == chF)){
				  	    ch7_mute = YES;
					 	}
					 }
				  else
				  	  knob_count++;
	              }
				  
				}
			
		// audio channel 8 data 
        if ((rx_buffer[28] == chI) && (index2 == 28)){
			 if (rx_buffer[29] == QUESTION){
			 	new_gain8_data = YES;
				index2 = 32;
				}
				
			 else if (rx_buffer[29] == YES){
			 	  index2 = 32;
				  if (knob_activity != 8){
				  	 new_gain8_data = NO;
				  	 if ((rx_buffer[30] < VOL_TENS_MAX) && (rx_buffer[31] < VOL_ONES_MAX)){
			 	  	 	gain8 = rx_buffer[30]*10 + rx_buffer[31];
					 	gain8_tens = rx_buffer[30];
					 	gain8_ones = rx_buffer[31];
					 	ch8_mute = NO;
					 	}
			      	 else if ((rx_buffer[30] == chF) && (rx_buffer[31] == chF)){
				  	    ch8_mute = YES;
			 		 	}
					 }
				  else
				  	  knob_count++;
	              }
				  
				}
			
		// master volume data 
        if ((rx_buffer[32] == chV) && (index2 == 32)){
			 if (rx_buffer[33] == QUESTION){
			 	new_volume_data = YES;
				index2 = 36;
				}
			 
			 else if (rx_buffer[33] == YES){
			 	  index2 = 36;
			 	  if (knob_activity != 9){
				  	 new_volume_data = NO;
				  	 if ((rx_buffer[34] < VOL_TENS_MAX) && (rx_buffer[35] < VOL_ONES_MAX)){
			 	  	 	volume = rx_buffer[34]*10 + rx_buffer[35];
					 	//volume_hundreds = rx_buffer[42];
					 	volume_tens = rx_buffer[34];
					 	volume_ones = rx_buffer[35];
					 	master_mute = NO;
					 	}
			      	 else if ((rx_buffer[34] == chF) && (rx_buffer[35] == chF)){
				  	    master_mute = YES;
			 		 	}
					 }
				   else
				   	   knob_count++;
				}
				  
			 }
		
		if ((rx_buffer[36] == chP) && (index2 == 36)){
			 index2 = 39;
			 if (rx_buffer[37] == YES){
			   	//preset0 = rx_buffer[38];
				//new_preset_data = NO;
				//if ((preset0 != preset) && (preset0 != NO0))
				//   read_information = YES;
				new_preset_data = NO;
				if ((rx_buffer[38] != preset) && (rx_buffer[38] != NO0)){
				   read_information = YES;
				   preset0 = rx_buffer[38];
				   }
				else if (rx_buffer[38] == NO0){
				   preset0 = rx_buffer[38];
				   }
				}
		     else
			 	 new_preset_data = YES;
			 }
		
		if ((rx_buffer[39] == chM) && (index2 == 39)){
		     index2 = 42;
			 if (rx_buffer[40] == YES){
			   	mode_select = rx_buffer[41];
				new_mode_data = NO;
				}
		     else
			 	 new_mode_data = YES;
			 }
		
		if ((rx_buffer[42] == chS) && (index2 == 42)){
			 if (rx_buffer[43] == YES){
			   	source_select = rx_buffer[44];
				new_source_data = NO;
				}
		     else
			 	 new_source_data = YES;
			 
		   	 uart_received_POUND0 = NO;
		 	 uart_received_DOLLAR0 = NO;
		 	 uart_sort_data0 = NO;
			 index2 = 0;
			 while (i < RX_BUFFER){
			    rx_buffer[i] = 0;
				i++;
				}
			 }
		   		
	    else{
		 uart_received_POUND0 = NO;
		 uart_received_DOLLAR0 = NO;
		 uart_sort_data0 = NO;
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
 	   while (i < RX_BUFFER){
 	   		 rx_buffer[i] = 0;
	   		 i++;
	   		 }
	   }
     }
  }
}
/*************************************************************/
void SAVE_PRESET1(void)
{
 SAVE_DATA(1, gain1);  // gain1
 gain1_take = YES;
 SAVE_DATA(2, gain2);  // gain2
 gain2_take = YES;
 SAVE_DATA(3, gain3);  // gain3
 gain3_take = YES;
 SAVE_DATA(4, gain4);  // gain4
 gain4_take = YES;
 SAVE_DATA(5, gain5);  // gain5
 gain5_take = YES;
 SAVE_DATA(6, gain6);  // gain6
 gain6_take = YES;
 SAVE_DATA(7, gain7);  // gain7
 gain7_take = YES;
 SAVE_DATA(8, gain8);  // gain8
 gain8_take = YES;
 SAVE_DATA(9, volume);  // volume
 volume_take = YES;
 SAVE_DATA(10, ch1_mute);  // gain1
 SAVE_DATA(11, ch2_mute);  // gain2
 SAVE_DATA(12, ch3_mute);  // gain3
 SAVE_DATA(13, ch4_mute);  // gain4
 SAVE_DATA(14, ch5_mute);  // gain5
 SAVE_DATA(15, ch6_mute);  // gain6
 SAVE_DATA(16, ch7_mute);  // gain7
 SAVE_DATA(17, ch8_mute);  // gain8
 SAVE_DATA(18, master_mute);  // volume
 
 SAVE_DATA(19, mode_select); // mode
 //mode_take = YES;
 mode_take = YES;
 
// SAVE_DATA(20, source_select); // source
// source_take = YES;
 
 SAVE_DATA(30, 0xAA);
 LEDS_OFF();
 PB_LED1_ON;
 
}
/*************************************************************/
void SAVE_PRESET2(void)
{
 SAVE_DATA(31, gain1);  // gain1
 gain1_take = YES;
 SAVE_DATA(32, gain2);  // gain2
 gain2_take = YES;
 SAVE_DATA(33, gain3);  // gain3
 gain3_take = YES;
 SAVE_DATA(34, gain4);  // gain4
 gain4_take = YES;
 SAVE_DATA(35, gain5);  // gain5
 gain5_take = YES;
 SAVE_DATA(36, gain6);  // gain6
 gain6_take = YES;
 SAVE_DATA(37, gain7);  // gain7
 gain7_take = YES;
 SAVE_DATA(38, gain8);  // gain8
 gain8_take = YES;
 SAVE_DATA(39, volume);  // volume
 volume_take = YES;
 
 SAVE_DATA(40, ch1_mute);  // gain1
 SAVE_DATA(41, ch2_mute);  // gain2
 SAVE_DATA(42, ch3_mute);  // gain3
 SAVE_DATA(43, ch4_mute);  // gain4
 SAVE_DATA(44, ch5_mute);  // gain5
 SAVE_DATA(45, ch6_mute);  // gain6
 SAVE_DATA(46, ch7_mute);  // gain7
 SAVE_DATA(47, ch8_mute);  // gain8
 SAVE_DATA(48, master_mute);  // volume

 SAVE_DATA(49, mode_select); // mode
 //mode_take = YES;
 mode_take = YES;
 
// SAVE_DATA(50, source_select); // source
// mode_take = YES;
 
 SAVE_DATA(60, 0xAA);
 LEDS_OFF();
 PB_LED2_ON;
 
}
/*************************************************************/
void SAVE_PRESET3(void)
{
 SAVE_DATA(41, gain1);  // gain1
 gain1_take = YES;
 SAVE_DATA(42, gain2);  // gain2
 gain2_take = YES;
 SAVE_DATA(43, gain3);  // gain3
 gain3_take = YES;
 SAVE_DATA(44, gain4);  // gain4
 gain4_take = YES;
 SAVE_DATA(45, gain5);  // gain5
 gain5_take = YES;
 SAVE_DATA(46, gain6);  // gain6
 gain6_take = YES;
 SAVE_DATA(47, gain7);  // gain7
 gain7_take = YES;
 SAVE_DATA(48, gain8);  // gain8
 gain8_take = YES;
 SAVE_DATA(49, volume);  // volume
 volume_take = YES;
 
 SAVE_DATA(50, ch1_mute);  // gain1
 SAVE_DATA(51, ch2_mute);  // gain2
 SAVE_DATA(52, ch3_mute);  // gain3
 SAVE_DATA(53, ch4_mute);  // gain4
 SAVE_DATA(54, ch5_mute);  // gain5
 SAVE_DATA(55, ch6_mute);  // gain6
 SAVE_DATA(56, ch7_mute);  // gain7
 SAVE_DATA(57, ch8_mute);  // gain8
 SAVE_DATA(58, master_mute);  // volume

 SAVE_DATA(59, 0xAA);
 LEDS_OFF();
 PB_LED3_ON;
 
}
/*************************************************************/
void SAVE_PRESET4(void)
{
 SAVE_DATA(61, gain1);  // gain1
 gain1_take = YES;
 SAVE_DATA(62, gain2);  // gain2
 gain2_take = YES;
 SAVE_DATA(63, gain3);  // gain3
 gain3_take = YES;
 SAVE_DATA(64, gain4);  // gain4
 gain4_take = YES;
 SAVE_DATA(65, gain5);  // gain5
 gain5_take = YES;
 SAVE_DATA(66, gain6);  // gain6
 gain6_take = YES;
 SAVE_DATA(67, gain7);  // gain7
 gain7_take = YES;
 SAVE_DATA(68, gain8);  // gain8
 gain8_take = YES;
 SAVE_DATA(69, volume);  // volume
 volume_take = YES;
 
 SAVE_DATA(70, ch1_mute);  // gain1
 SAVE_DATA(71, ch2_mute);  // gain2
 SAVE_DATA(72, ch3_mute);  // gain3
 SAVE_DATA(73, ch4_mute);  // gain4
 SAVE_DATA(74, ch5_mute);  // gain5
 SAVE_DATA(75, ch6_mute);  // gain6
 SAVE_DATA(76, ch7_mute);  // gain7
 SAVE_DATA(77, ch8_mute);  // gain8
 SAVE_DATA(78, master_mute);  // volume

 SAVE_DATA(79, 0xAA);
 LEDS_OFF();
 PB_LED4_ON;
}
/***************************************************************/
void RECALL_PRESET1(void)
{
unsigned char data = 0;

data = EEPROMread(30);		// check if valid data has been stored in EEPROM
 
 if (data == KEY){
 	gain1 = EEPROMread(1);
	WDR();
	gain2 = EEPROMread(2);
	WDR();
	gain3 = EEPROMread(3);
	WDR();
	gain4 = EEPROMread(4);
	WDR();
	gain5 = EEPROMread(5);
	WDR();
	gain6 = EEPROMread(6);
	WDR();
	gain7 = EEPROMread(7);
	WDR();
	gain8 = EEPROMread(8);
	WDR();
	volume = EEPROMread(9);
	WDR();
	
	ch1_mute = EEPROMread(10);
	WDR();
	ch2_mute = EEPROMread(11);
	WDR();
	ch3_mute = EEPROMread(12);
	WDR();
	ch4_mute = EEPROMread(13);
	WDR();
	ch5_mute = EEPROMread(14);
	WDR();
	ch6_mute = EEPROMread(15);
	WDR();
	ch7_mute = EEPROMread(16);
	WDR();
	ch8_mute = EEPROMread(17);
	WDR();
	master_mute = EEPROMread(18);
	WDR();
	
	mode_select = EEPROMread(19);
	WDR();
//	source_select = EEPROMread(20);
//	WDR();
	
	LEDS_OFF();
	PB_LED1_ON;
	}
}
/***************************************************************/
void RECALL_PRESET2(void)
{
unsigned char data = 0;

data = EEPROMread(60);		// check if valid data has been stored in EEPROM
 
 if (data == KEY){
 	gain1 = EEPROMread(31);
	WDR();
	gain2 = EEPROMread(32);
	WDR();
	gain3 = EEPROMread(33);
	WDR();
	gain4 = EEPROMread(34);
	WDR();
	gain5 = EEPROMread(35);
	WDR();
	gain6 = EEPROMread(36);
	WDR();
	gain7 = EEPROMread(37);
	WDR();
	gain8 = EEPROMread(38);
	WDR();
	volume = EEPROMread(39);
	WDR();
	
	ch1_mute = EEPROMread(40);
	WDR();
	ch2_mute = EEPROMread(41);
	WDR();
	ch3_mute = EEPROMread(42);
	WDR();
	ch4_mute = EEPROMread(43);
	WDR();
	ch5_mute = EEPROMread(44);
	WDR();
	ch6_mute = EEPROMread(45);
	WDR();
	ch7_mute = EEPROMread(46);
	WDR();
	ch8_mute = EEPROMread(47);
	WDR();
	master_mute = EEPROMread(48);
	WDR();
	
	mode_select = EEPROMread(49);
	WDR();
//	source_select = EEPROMread(50);
//	WDR();
	
	LEDS_OFF();
	PB_LED2_ON;
	}
}
/***************************************************************/
void RECALL_PRESET3(void)
{
unsigned char data = 0;

data = EEPROMread(59);		// check if valid data has been stored in EEPROM
 
 if (data == KEY){
 	WDR();
	gain1 = EEPROMread(41);
	WDR();
	gain2 = EEPROMread(42);
	WDR();
	gain3 = EEPROMread(43);
	WDR();
	gain4 = EEPROMread(44);
	WDR();
	gain5 = EEPROMread(45);
	WDR();
	gain6 = EEPROMread(46);
	WDR();
	gain7 = EEPROMread(47);
	WDR();
	gain8 = EEPROMread(48);
	WDR();
	volume = EEPROMread(49);
	WDR();
	
	ch1_mute = EEPROMread(50);
	WDR();
	ch2_mute = EEPROMread(51);
	WDR();
	ch3_mute = EEPROMread(52);
	WDR();
	ch4_mute = EEPROMread(53);
	WDR();
	ch5_mute = EEPROMread(54);
	WDR();
	ch6_mute = EEPROMread(55);
	WDR();
	ch7_mute = EEPROMread(56);
	WDR();
	ch8_mute = EEPROMread(57);
	WDR();
	master_mute = EEPROMread(58);
	WDR();
	
	LEDS_OFF();
	PB_LED3_ON;
	}
}
/***************************************************************/
void RECALL_PRESET4(void)
{
unsigned char data = 0;

data = EEPROMread(79);		// check if valid data has been stored in EEPROM
 
 if (data == KEY){
 	WDR();
	gain1 = EEPROMread(61);
	WDR();
	gain2 = EEPROMread(62);
	WDR();
	gain3 = EEPROMread(63);
	WDR();
	gain4 = EEPROMread(64);
	WDR();
	gain5 = EEPROMread(65);
	WDR();
	gain6 = EEPROMread(66);
	WDR();
	gain7 = EEPROMread(67);
	WDR();
	gain8 = EEPROMread(68);
	WDR();
	volume = EEPROMread(69);
	WDR();
	
	ch1_mute = EEPROMread(70);
	WDR();
	ch2_mute = EEPROMread(71);
	WDR();
	ch3_mute = EEPROMread(72);
	WDR();
	ch4_mute = EEPROMread(73);
	WDR();
	ch5_mute = EEPROMread(74);
	WDR();
	ch6_mute = EEPROMread(75);
	WDR();
	ch7_mute = EEPROMread(76);
	WDR();
	ch8_mute = EEPROMread(77);
	WDR();
	master_mute = EEPROMread(78);
	WDR();
	
	LEDS_OFF();
	PB_LED4_ON;
	}
}
/*************************************************************/
void LED_CHECK(void)
{
 if (loss_of_com == YES){
 	if (led_flash_status == ON){
   	  PB_LED1_ON;
//Ali-Rem  	  PB_LED2_OFF;
  	  PB_LED2_ON; //Ali-Add
//Ali-Rem   	  PB_LED3_ON;
   	  PB_LED3_OFF; //Ali-Add
      PB_LED4_OFF;
	  PB_LED5_ON; //Ali-Add
	  PB_LED6_OFF; //Ali-Add
   	  }
    else{
   	  PB_LED1_OFF;
//Ali-Rem   	  PB_LED2_ON;
   	  PB_LED2_OFF; //Ali-Add
//Ali-Rem  	  PB_LED3_OFF;
  	  PB_LED3_ON; //Ali-Add
   	  PB_LED4_ON;
	  PB_LED5_OFF; //Ali-Add
	  PB_LED6_ON; //Ali-Add
      }
	}
 else{
  if (source_mode == YES){
 	if (activity_counter == NO_ACTIVITY_THRESHOLD){
	  	 source_mode = NO;
		 }
	else
	 	 activity_counter++;
	}
	
  else{
 	source_mode = NO;
	if ((gain1 != pgain1) || (gain2 != pgain2) || (gain3 != pgain3) || (gain4 != pgain4) || (gain5 != pgain5) || (gain6 != pgain6) || (gain7 != pgain7) || (gain8 != pgain8) || (volume != pvolume) || (ch1_mute != pgain1_monitor) || (ch2_mute != pgain2_monitor) || (ch3_mute != pgain3_monitor) || (ch4_mute != pgain4_monitor) || (ch5_mute != pgain5_monitor) || (ch6_mute != pgain6_monitor) || (ch7_mute != pgain7_monitor) || (ch8_mute != pgain8_monitor) || (master_mute != pvolume_monitor) || (mode_select != pmode_select) || (source_select != psource_select)){
 	   LEDS_OFF();
/*	    //if ((gain1 != pgain1) || (ch1_mute != pgain1_monitor))
	   	  update_gain1 = YES;
	    //if ((gain2 != pgain2) || (ch2_mute != pgain2_monitor))
	   	  update_gain2 = YES;
		//if ((gain3 != pgain3) || (ch3_mute != pgain3_monitor)) 
	   	  update_gain3 = YES;
		//if ((gain4 != pgain4) || (ch4_mute != pgain4_monitor))
	   	  update_gain4 = YES;
		//if ((gain5 != pgain5) || (ch5_mute != pgain5_monitor))
	   	  update_gain5 = YES;
		//if ((gain6 != pgain6) || (ch6_mute != pgain6_monitor))
	   	  update_gain6 = YES;
		//if ((gain7 != pgain7) || (ch7_mute != pgain7_monitor))
	   	  update_gain7 = YES;
		//if ((gain8 != pgain8) || (ch8_mute != pgain8_monitor))
	   	  update_gain8 = YES;
		//if ((volume != pvolume) || (master_mute != pvolume_monitor))
	   	  update_volume = YES;
			  
	   pgain1 = gain1;
	   pgain2 = gain2;
	   pgain3 = gain3;
	   pgain4 = gain4;
	   pgain5 = gain5;
	   pgain6 = gain6;
	   pgain7 = gain7;
	   pgain8 = gain8;
	   pvolume = volume;
	
	   pgain1_monitor = ch1_mute;
	   pgain2_monitor = ch2_mute;
	   pgain3_monitor = ch3_mute;
	   pgain4_monitor = ch4_mute;
	   pgain5_monitor = ch5_mute;
	   pgain6_monitor = ch6_mute;
	   pgain7_monitor = ch7_mute;
	   pgain8_monitor = ch8_mute;
	   pvolume_monitor = master_mute; */
		
	   if (preset != NO0){
	   	  preset = NO0;
	   	  preset_take = YES;
		  new_data1 = YES;
	   	  }
	   }
    
/*	if (preset == NO1){
	   PB_LED2_OFF;
	   PB_LED1_ON;
	   }
	else if (preset == NO2){
	   PB_LED1_OFF;
	   PB_LED2_ON;
	   }
    else{
	   PB_LED1_OFF;
	   PB_LED2_OFF;
	   }
*/	  
	  
    if (mode_select == MODE1){
	   PB_LED4_OFF;
	   //PB_LED3_ON;
	   }
    else{
	   PB_LED4_ON;
	   //PB_LED3_OFF;
	   }
	if (source_select == AES110){
	   PB_LED1_ON;
	   PB_LED2_OFF;
	   PB_LED3_OFF;
	   PB_LED5_OFF; //Ali-Add
	   PB_LED6_OFF; //Ali-Add
	   }
	else if (source_select == ANALOG){
	   PB_LED2_ON;
	   PB_LED1_OFF;
	   PB_LED3_OFF;
	   PB_LED5_OFF; //Ali-Add
	   PB_LED6_OFF; //Ali-Add
	   }
	else if (source_select == SDI12){
	   if (sdi_carrier_lock == NO){
	   	  if (led_flash_status == ON)
//Ali-Rem		  	 PB_LED3_ON;
		  	 PB_LED5_ON; //Ali-Add
		  else
//Ali-Rem		  	 PB_LED3_OFF;
		  	 PB_LED5_OFF; //Ali-Add
		  }
	   else
//Ali-Rem	   	   PB_LED3_ON;
	   	   PB_LED5_ON;
		   
	   PB_LED2_OFF;
	   PB_LED1_OFF;
	   PB_LED6_OFF; //Ali-Add
	   PB_LED3_OFF; //Ali-Add
	   }
//Ali-Add Start
	else if (source_select == SDI34)
	{
	   if (sdi_carrier_lock == NO)
	   {
	      if (led_flash_status == ON)
		  	 PB_LED5_ON;
		  else
		     PB_LED5_OFF; 
	   } 
	   else
	      PB_LED5_ON;
		   
	   PB_LED2_OFF;
	   PB_LED1_OFF;
	   PB_LED6_OFF; 
       PB_LED3_ON;
	}
	else if (source_select == SDI56)
	{
	   if (sdi_carrier_lock == NO)
	   {
	      if (led_flash_status == ON)
		  	 PB_LED6_ON;
		  else
		     PB_LED6_OFF; 
	   } 
	   else
	      PB_LED6_ON;
		   
	   PB_LED2_OFF;
	   PB_LED1_OFF;
	   PB_LED5_OFF; 
       PB_LED3_OFF;
	}
	else if (source_select == SDI78)
	{
	   if (sdi_carrier_lock == NO)
	   {
	      if (led_flash_status == ON)
		  	 PB_LED6_ON;
		  else
		     PB_LED6_OFF; 
	   } 
	   else
	      PB_LED6_ON;
		   
	   PB_LED2_OFF;
	   PB_LED1_OFF;
	   PB_LED5_OFF; 
       PB_LED3_ON;
	}
//Ali-Add End
	}
   }
}
/***************************************************************/
void FLASH_LEDS(void)
{
 if (flash_count == 0){
 	flash_count = FLASH_CONSTANT;
	if (led_flash_status == OFF)
	   led_flash_status = ON;
	else
		led_flash_status = OFF;
	}
 else
 	 flash_count--;
}

/***************************************************************/
void UART0_com_check(void)
{
 if (start_timer){ 
 	if (com_counter0 != COMMUNICATION_COUNTER)
	   com_counter0++;
	else{
	   com_counter0 = 0;	   //start the com counter
	   start_timer = NO;
	   
	   loss_of_com = YES;
	   
	   uart_rx_data0 = DOLLAR;
	   uart_new_data_sorted0++;
  	   if (uart_rx_index0 == UART_RECEIVE_BUFFER){
 	   	  uart_rx_index0 = 0;
	   	  uart_rx_buffer0[uart_rx_index0] = uart_rx_data0;
	   	  }
 	   else{
 	   		uart_rx_index0++;
	   		uart_rx_buffer0[uart_rx_index0] = uart_rx_data0;
	   		}
	   }
	}
 else if (start_com_timer){
 	 if (com_counter0 != COMMUNICATION_COUNTER1)
	   	com_counter0++;
	 else{
	    com_counter0 = 0;	   //start the com counter
	   	start_com_timer = NO;
	   	loss_of_com = YES;
	   	}
	  }
 else
 	 com_counter0 = 0;
	 
} 
/*************************************************************
   PRESET PUSHBUTTONS ROUTINES
*************************************************************/
void PROCESS_PUSHBUTTONS(void)
{
//Ali-Rem pushbuttons = READ_SWITCHES(PINB);
 pushbuttons = xRead(X_REG_PUSHBUTTON); //Ali-Add
 TRANSLATE_SWITCHES(pushbuttons);
 DEBOUNCE_PUSHBUTTONS();
}
/*************************************************************/
unsigned char READ_SWITCHES(unsigned char data)
{
 unsigned char i;
 
 i = INVERT_DATA(data);				   //invert data
 
 return i;
} 
/**************************************************************/
void TRANSLATE_SWITCHES(unsigned char data)
{
	//if (pb_release == NO && pb == NO){	   // if pb has been released and pb acknowledged than allow for new push
  if ((data & PUSHBUTTON_MASK) != 0){
	if ((pb_release == NO) && (pb == NO)){
		   pb = YES;	   	  // pb is pressed
		   pb_temp = (data & PRESET_MASK);
		   mode_temp = (data & MODE_MASK);
		   pb_temp2 = (data & SDI_MASK); //Ali-Add
		   input_refresh = YES;
		   
		   if (switch_preset == NO){
		   	  source_hold = source_select;
			  mode_hold = mode_select;
			  }
			  
		   switch_preset = YES;	 			  // RECALL switch is pressed
		   }
	
	// press and hold the select button to change preset settings
	//else if ((data & PRESET_READ_MASK) == PRESET_READ_MASK){
	else if ((data & PRESET_MASK) == PRESET_MASK){
	 	 if (preset_counter1 < PRESET_DEBOUNCE)
	   	 	preset_counter1++;
		 else{
			if (switch_preset == YES){
		 	   switch_preset = NO;
			   read_information = YES;
			   send_information = NO;
			   preset_pb1 = YES;
			   
			   RESET_SOURCE();
			   RESET_MODE();
			   
			   }
			}
		 }
	else if ((data & PRESET_SEND_MASK) == PRESET_SEND_MASK){
		 if (preset_counter < PRESET_DEBOUNCE)
	   	 	preset_counter++;
		 else{
			if (switch_preset == YES){
			   switch_preset = NO;
			   read_information = NO;
			   send_information = YES;
			   
			   RESET_SOURCE();
			   RESET_MODE();
			   
			   }
	        }
	     }
	  }
	 
		
   else{
	 if (pb == YES){
		pb_release = YES;
		preset_counter = 0;
		preset_counter1 = 0;
//		if ((switch_preset == YES) && (read_information == NO)){
		   switch_preset = NO;
//		   send_information = YES;
//		   }
		}
	}
}	
/**************************************************************/
void DEBOUNCE_PUSHBUTTONS(void)
{
 if (pb_release == YES){
 	if (pb_counter < PUSHBUTTON_DEBOUNCE)
	   ++pb_counter;
	else{
		pb_counter = 0;
		pb_release = NO;
		pb = NO;
		}
	}
}
/**************************************************************/
void RESET_SOURCE(void)
{
 if (source_hold == AES110){
 	source_select = AES110;
	PB_LED1_ON;
	PB_LED2_OFF;
	PB_LED3_OFF;
    PB_LED5_OFF; //Ali-Add
    PB_LED6_OFF; //Ali-Add
	new_data1 = YES;
	//source_take = YES;
	source_take = YES;
	}
 else if (source_hold == ANALOG){
 	source_select = ANALOG;
	PB_LED2_ON;
	PB_LED1_OFF;
	PB_LED3_OFF;
    PB_LED5_OFF; //Ali-Add
    PB_LED6_OFF; //Ali-Add
	new_data1 = YES;
	//source_take = YES;
	source_take = YES;
	}
 else if (source_hold == SDI12){
   source_select = SDI12;
//Ali-Rem   PB_LED3_ON;
   PB_LED2_OFF;
   PB_LED1_OFF;
   PB_LED5_ON; //Ali-Add
   PB_LED6_OFF; //Ali-Add
   PB_LED3_OFF; //Ali-Add
   new_data1 = YES;
   //source_take = YES;
   source_take = YES;
   }
//Ali-Add Start
 else if (source_hold == SDI34)
 {
    source_select = SDI34;
    PB_LED2_OFF;
    PB_LED1_OFF;
    PB_LED5_ON; 
    PB_LED6_OFF;
    PB_LED3_ON;
    new_data1 = YES;
    source_take = YES;
 }
 else if (source_hold == SDI56)
 {
    source_select = SDI56;
    PB_LED2_OFF;
    PB_LED1_OFF;
    PB_LED5_OFF;
    PB_LED6_ON; 
    PB_LED3_OFF;
    new_data1 = YES;
    source_take = YES;
 }
 else if (source_hold == SDI78)
 {
    source_select = SDI78;
    PB_LED2_OFF;
    PB_LED1_OFF;
    PB_LED5_OFF;
    PB_LED6_ON; 
    PB_LED3_ON;
    new_data1 = YES;
    source_take = YES;
 }
//Ali-Add End
}
/**************************************************************/
void RESET_MODE(void)
{
 if (mode_hold == MODE1){
 	mode_select = MODE1;
	PB_LED4_OFF;
	//mode_take = YES;
	mode_take = YES;
	new_data1 = YES;
	}
 else if (mode_hold == MODE4){
 	mode_select = MODE4;
	PB_LED4_ON;
	//PB_LED3_OFF;
	//mode_take = YES;
	mode_take = YES;
	new_data1 = YES;
	}
}
/**************************************************************/
// PRESS BOTH PRESET BUTTONS TO GET INTO SOURCE SELECT MODE
// ONCE IN THE MODE LEFT BUTTON IS 75 RIGHT BUTTON IS 110
// IF ILLUMINATED BUTTON IS PRESS RESULT IS LEAVING SOURCE SELECT MODE
// OR IF THE MODE HAS NOT RECEIVED A SELECTION THE MODE TIMES OUT AND
// LEAVES.
// PRESS AND HOLD A PRESET BUTTON TO SAVE THE CURRENT SETTINGS

void TRANSLATE_PUSHBUTTONS(void)
{
 if (input_refresh == YES){
 	input_refresh = NO;
	//mode_temp = (INVERT_DATA(mode_temp)) & MODE_MASK;
	if ((MODE4_PB) != 0){
	   if (mode_select == MODE4){
	   	  mode_select = MODE1;
		  PB_LED4_OFF;
		  //mode_take = YES;
		  mode_take = YES;
		  new_data1 = YES;
		  }
	    else{
	   	  mode_select = MODE4;
	   	  PB_LED4_ON;
	   	  //PB_LED3_OFF;
	   	  //mode_take = YES;
		  mode_take = YES;
		  new_data1 = YES;
		  }
	   }
	else if ((MODE1_PB) != 0){
/* Ali-Rem Start
	      source_select = SDI12;
		  PB_LED3_ON;
		  PB_LED2_OFF;
		  PB_LED1_OFF;
		  new_data1 = YES;
		  //source_take = YES;
		  source_take = YES;
//Ali-Rem End */		  
//Ali-Add Start
	   if (source_select == SDI12)
	   {
	   	  source_select = SDI34;
		  PB_LED3_ON;
		  source_take = YES;
		  new_data1 = YES;
	   }
	   else if (source_select == SDI34)
	   {
	   	  source_select = SDI12;
	   	  PB_LED3_OFF;
		  source_take = YES;
		  new_data1 = YES;
	   }
	   else if (source_select == SDI56)
	   {
	   	  source_select = SDI78;
		  PB_LED3_ON;
		  source_take = YES;
		  new_data1 = YES;
	   }
	   else if (source_select == SDI78)
	   {
	   	  source_select = SDI56;
	   	  PB_LED3_OFF;
		  source_take = YES;
		  new_data1 = YES;
	   }
//Ali-Add End
	   }
	else if ((PRESET_PB1) != 0){
	   source_select = AES110;
	   PB_LED1_ON;
	   PB_LED2_OFF;
	   PB_LED3_OFF;
	   PB_LED5_OFF; //Ali-Add
	   PB_LED6_OFF; //Ali-Add
	   new_data1 = YES;
	   //source_take = YES;
	   source_take = YES;
	   }
	
	else if ((PRESET_PB2) != 0){
	   source_select = ANALOG;
	   PB_LED2_ON;
	   PB_LED1_OFF;
	   PB_LED3_OFF;
	   PB_LED5_OFF; //Ali-Add
	   PB_LED6_OFF; //Ali-Add		   
	   new_data1 = YES;
	   //source_take = YES;
	   source_take = YES;
	   }
//Ali-Add Start
	else if ((SDI_PB1) != 0)
	{
	   if ((source_hold == SDI34) || (source_hold == SDI78))
	   {
	      source_select = SDI34;
	   	  PB_LED3_ON;
		  PB_LED5_ON;
	   	  PB_LED6_OFF;
	   	  PB_LED1_OFF; 
	   	  PB_LED2_OFF; 
	      new_data1 = YES;
	      source_take = YES;
	   } 
	   else
	   {
	      source_select = SDI12;
	   	  PB_LED3_OFF;
	   	  PB_LED5_ON;
	   	  PB_LED6_OFF;
	   	  PB_LED1_OFF; 
	   	  PB_LED2_OFF; 
	   	  new_data1 = YES;
	   	  source_take = YES;
	   }
	}
	else if ((SDI_PB2) != 0)
	{
	   if ((source_hold == SDI34) || (source_hold == SDI78))
	   {
	      source_select = SDI78;
	   	  PB_LED3_ON;
	   	  PB_LED6_ON;
	   	  PB_LED5_OFF;
	   	  PB_LED1_OFF; 
	   	  PB_LED2_OFF;
	   	  new_data1 = YES;
	   	  source_take = YES;
	   }
	   else
	   {
	      source_select = SDI56;
	   	  PB_LED3_OFF;
	   	  PB_LED6_ON;
	  	  PB_LED5_OFF;
	   	  PB_LED1_OFF; 
	   	  PB_LED2_OFF;
	   	  new_data1 = YES;
	   	  source_take = YES;
	   }
	}
//Ali-Add End	   
	mode_temp = 0;
	}
 
  else if (send_information == YES){
 	send_information = NO;
	//receptions = RX_CONSTANT;
	receptions = 0;
	
	UART0_disable();
	
//	if ((PRESET_PB1) != 0){
	   RECALL_PRESET1();
	   preset = NO1;
	   rx_constant = RX_CONSTANT_IDLE;
	   //preset_temp = NO1;
//	   }
//	else if ((PRESET_PB2) != 0){
//	   RECALL_PRESET2();
//	   preset = NO2;
//	   //preset_temp = NO2;
//	   }

	encoder_action1 = GAIN_CONTROL_1(encoder_action1);
	encoder_action2 = GAIN_CONTROL_2(encoder_action2);
	encoder_action3 = GAIN_CONTROL_3(encoder_action3);
	encoder_action4 = GAIN_CONTROL_4(encoder_action4);
	encoder_action5 = GAIN_CONTROL_5(encoder_action5);
	encoder_action6 = GAIN_CONTROL_6(encoder_action6);
	encoder_action7 = GAIN_CONTROL_7(encoder_action7);
	encoder_action8 = GAIN_CONTROL_8(encoder_action8);
	encoder_action9 = MASTER_VOLUME(encoder_action9);
	
	preset_press = YES;
	//preset_take = YES;
	
	gain1_tens = gain1/10;
	gain1_ones = gain1 - (gain1_tens*10);
	
	gain2_tens = gain2/10;
	gain2_ones = gain2 - (gain2_tens*10);
	
	gain3_tens = gain3/10;
	gain3_ones = gain3 - (gain3_tens*10);
	
	gain4_tens = gain4/10;
	gain4_ones = gain4 - (gain4_tens*10);
	
	gain5_tens = gain5/10;
	gain5_ones = gain5 - (gain5_tens*10);
	
	gain6_tens = gain6/10;
	gain6_ones = gain6 - (gain6_tens*10);
	
	gain7_tens = gain7/10;
	gain7_ones = gain7 - (gain7_tens*10);
	
	gain8_tens = gain8/10;
	gain8_ones = gain8 - (gain8_tens*10);
	
	volume_tens = volume/10;
	volume_ones = volume - (volume_tens*10);
	
	//UART0_enable();
	
	pgain1 = gain1;
	pgain2 = gain2;
	pgain3 = gain3;
	pgain4 = gain4;
	pgain5 = gain5;
	pgain6 = gain6;
	pgain7 = gain7;
	pgain8 = gain8;
	pvolume = volume;
	
	pgain1_monitor = ch1_mute;
	pgain2_monitor = ch2_mute;
	pgain3_monitor = ch3_mute;
	pgain4_monitor = ch4_mute;
	pgain5_monitor = ch5_mute;
	pgain6_monitor = ch6_mute;
	pgain7_monitor = ch7_mute;
	pgain8_monitor = ch8_mute;
	pvolume_monitor = master_mute;
	
	pmode_select = mode_select;
	psource_select = source_select;
	pgroup_select = group_select; //Ali-Add
	
	pb_temp = 0;
	pb_temp2 = 0; //Ali-Add
	
	UART0_enable();
	
	}
	
  else if (read_information == YES){
  	read_information = NO;
	receptions = 0;
	
    UART0_disable();
				
	//if ((PRESET_PB1) != 0){
	if ((preset_pb1) != 0){
	   preset_pb1 = 0;
	   SAVE_PRESET1();
	   preset = NO1;
	   preset_press = YES;
	   rx_constant = RX_CONSTANT_IDLE;
	   }
//	else if ((PRESET_PB2) != 0){
//	   SAVE_PRESET2();
//	   preset = NO2;
//	   preset_press = YES;
//	   }

	else if (preset0 == NO1){
	   SAVE_PRESET1();
	   preset = NO1;
	   rx_constant = RX_CONSTANT_RX;
	   }
//	else if (preset0 == NO2){
//	   SAVE_PRESET2();
//	   preset = NO2;
//	   }
    
	//UART0_enable();
			
	pgain1 = gain1;
	pgain2 = gain2;
	pgain3 = gain3;
	pgain4 = gain4;
	pgain5 = gain5;
	pgain6 = gain6;
	pgain7 = gain7;
	pgain8 = gain8;
	pvolume = volume;
	
	pgain1_monitor = ch1_mute;
	pgain2_monitor = ch2_mute;
	pgain3_monitor = ch3_mute;
	pgain4_monitor = ch4_mute;
	pgain5_monitor = ch5_mute;
	pgain6_monitor = ch6_mute;
	pgain7_monitor = ch7_mute;
	pgain8_monitor = ch8_mute;
	pvolume_monitor = master_mute;
	
	pmode_select = mode_select;
	psource_select = source_select;
	pgroup_select = group_select; //Ali-Add
	
	pb_temp = 0;
	pb_temp2 = 0; //Ali-Add
	
	UART0_enable();
	
	}
}
/**************************************************************/
unsigned char INVERT_DATA(unsigned char data)
{
 unsigned char i;
 
 i = data ^ 0xFF;				   //invert data

 return i;
}  
/////////////////////////////////////////////////////////////////
//             UART1 COMMUNICATIONS                         /////
/////////////////////////////////////////////////////////////////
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
				//if (analog_available == YES)
				//   audio_source_max = ANALOG;
				//else
				//	audio_source_max = AES110;
				uart_byte1 = 3;
//				sdi_available = NO;
//				if (source > AES110)
//				   source = AES75;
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
		   //SIEMENS8_lcd_display(com_good);
		   com_counter1 = 0;
		   }
		else{
			dummy = UDR1;
			//SIEMENS8_lcd_display(error);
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
// 		 audio_source_max = SDI34;
//		 sdi_available = YES;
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
	   //if (source_select == SDI12)
/* Ali-Rem Start
	   if (sdi34_enabled == NO)
	   	 sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	   else if (sdi34_enabled == YES)
	     sdi_data_out1 = 0xF0 | SDI_SOURCE5;
//Ali-Rem End */
//Ali-Add Start
	   if (source_select == SDI12)
          sdi_data_out1 = 0xF0 | SDI_SOURCE1;
	   else if (source_select == SDI34)
          sdi_data_out1 = 0xF0 | SDI_SOURCE5;
	   else if (source_select == SDI56)
          sdi_data_out1 = 0xF0 | SDI_SOURCE2;
	   else if (source_select == SDI78)
          sdi_data_out1 = 0xF0 | SDI_SOURCE6;
//Ali-Add End
	   }
	else
	   sdi_data_out1 = 0xE0 | SDI_BOARD_AVAILABLE;
	}
}
/***************************************************************/
void UART1_com_check(void)
{
 	if (com_counter1 != Communication_Counter)
	   com_counter1++;
	else{
	   com_counter1 = 0;	   //start the com counter
	   data_available1 = YES;
	   //SIEMENS8_lcd_display(no_com0);
	   }
} 

/*************************************************************/
/********************* THE MAIN PROGRAM **********************/
/*************************************************************/
void main()
{
	 initialization();
	 ALTERA_RESET(1000);

//Ali-Add Start
	 wait_ms(100);
	 wait_ms(100);
	 wait_ms(100);
	 wait_ms(100);
	 wait_ms(100);
	 wait_ms(100);
	 wait_ms(100);
	 wait_ms(100);
	 wait_ms(100);
	 wait_ms(100);
//Ali-Add End	  	 
	 DATA_initialization();
	 
	 ALTERA_write();
			
	 initXSpi(); //Ali-Add

//Ali-Add Start
   for (test1 = 0; test1 < 0x05; test1++)
   {
      test2 = xRead(test1);
	  WDR();
   }
//Ali-Add End	

	 while(1)
	 		{		  //this is the program

		  	WDR();				   			 		//this prevents a timeout
			
			// FRONT PANEL SHAFT ENCODERS PUSHBUTTONS
				
			SWITCH_ENCODER1();	  			 		// translates the shaft encoder switch #1
			SWITCH_ENCODER2();				 		// translates the shaft encoder switch #2
			SWITCH_ENCODER3();	  			 		// translates the shaft encoder switch #3
			SWITCH_ENCODER4();				 		// translates the shaft encoder switch #4
			SWITCH_ENCODER5();	  			 		// translates the shaft encoder switch #5
			SWITCH_ENCODER6();				 		// translates the shaft encoder switch #6
			SWITCH_ENCODER7();	  			 		// translates the shaft encoder switch #7
			SWITCH_ENCODER8();				 		// translates the shaft encoder switch #8
			SWITCH_ENCODER9();				 		// translates the shaft encoder switch #9
			
			WDR();
			
			
			// FRONT PANEL SHAFT ENCODERS
			
			SHAFT_ENCODER1();				 		// translates the shaft encoder #1
			SHAFT_ENCODER2();				 		// translates the shaft encoder #2
			SHAFT_ENCODER3();				 		// translates the shaft encoder #3
			SHAFT_ENCODER4();				 		// translates the shaft encoder #4
			SHAFT_ENCODER5();				 		// translates the shaft encoder #5
			SHAFT_ENCODER6();				 		// translates the shaft encoder #6
			SHAFT_ENCODER7();				 		// translates the shaft encoder #7
			
			//PB_LED1_ON;
			SHAFT_ENCODER8();				 		// translates the shaft encoder #8
			//PB_LED1_OFF;
			
			SHAFT_ENCODER9();				 		// translates the shaft encoder #9
			
			WDR();				   			 		//this prevents a timeout
			
			encoder_action1 = GAIN_CONTROL_1(encoder_action1);
			encoder_action2 = GAIN_CONTROL_2(encoder_action2);
			encoder_action3 = GAIN_CONTROL_3(encoder_action3);
			encoder_action4 = GAIN_CONTROL_4(encoder_action4);
			encoder_action5 = GAIN_CONTROL_5(encoder_action5);
			encoder_action6 = GAIN_CONTROL_6(encoder_action6);
			encoder_action7 = GAIN_CONTROL_7(encoder_action7);
			encoder_action8 = GAIN_CONTROL_8(encoder_action8);
			encoder_action9 = MASTER_VOLUME(encoder_action9);
			
			WDR();
			
			// FRONT PANEL PUSH BUTTONS
			
			PROCESS_PUSHBUTTONS();			 		// translates the front panel pushbuttons
			TRANSLATE_PUSHBUTTONS();				//this routine translates the pushbutton information
			
			WDR();
			
			// UART0 COMMUNICATIONS
			
			UART0_setup();		   				//this routine updates what is to be transmitted to MOTHERBOARD
			UART0_transmit_counter();				//this routine co-ordinates transmitting data
			UART0_translate(uart_rx_buffer0);		// translate data from main board and return that data is valid and allow for tranmission to occur
			UART0_com_check();
						
			WDR();
			
			// UART1 COMMUNICATIONS
			
			UART1_transmit_counter();				//this routine co-ordinates transmitting data
			sdi_data_in = UART1_receive();		    //this routine recieves data from the UART
			UART1_translate(sdi_data_in);			// translate data from main board and return that data is valid and allow for tranmission to occur
			UART1_com_check();
			
			WDR();
						
			LED_CHECK();
			
			// ALTERA FUNCTIONS
			
			ALTERA_write();
			
			// FLASH LEDS
			
			FLASH_LEDS();
								
			}
}	
