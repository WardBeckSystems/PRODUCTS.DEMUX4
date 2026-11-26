//ICC-AVR application builder : October 12, 2006
// Target : M128
// Crystal: 4.9152Mhz

//////////////////////////////////////////////////////////////////
// 		The error flags are as follows			   	 			//
//				  			   					   	 			//
//  ERROR1 - N/A								   	 			//
//  ERROR2 - 0 - indicates that 0xA0 was not received therefore //
//		         invalid data. 		 	 	 		  			//
//  ERROR3 - 0 - indicates that the sample count difference		//
//		   	   	 between audio1 and audio2 > DIFFERENCE_MAX.	//
//	ERROR4 - 0 - indicates that the sample count difference  	//
//		   	   	 between audio3 and audio4 > DIFFERENCE_MAX.	//
//  ERROR5 - 0 - indicates a group change  	 					//
//	ERROR6 - 0 - indicates a standard change				  	//
//				 		 				   	 					//
//  If CD = 0, ERROR3 and ERROR4 will be 0 as CD overrides 		//
//	these errors whom must be reset upon CD = 1.		   		//
//		  		 	 	  	 	   		   	 					//
//  All error flags are debounced to avoid constant resetting.	//
//////////////////////////////////////////////////////////////////

#include <iom128v.h>
#include <macros.h>

//with respect to the ATMEGA128
#define STROBE_READ_LOW     PORTC &= ~BIT6	 	  
#define STROBE_READ_HIGH    PORTC |= BIT6		 
#define STROBE_WRITE_LOW    PORTC &= ~BIT7	 	  
#define STROBE_WRITE_HIGH   PORTC |= BIT7		 
#define ALTERA_CLOCK_LOW    PORTC &= ~BIT5	 	  
#define ALTERA_CLOCK_HIGH   PORTC |= BIT5		 
//#define DATA_READ			PINB & BIT2
#define DATA_READ			PINC & BIT1
#define DATA_READ1			PINB & BIT3
#define DATA_READ2			PINB & BIT4
#define ALTERA_DATA_WRITE_LOW	 PORTB &= ~BIT1
#define ALTERA_DATA_WRITE_HIGH   PORTB |= BIT1
//#define ALTERA_DATA_WRITE_LOW  PORTC &= ~BIT0
//#define ALTERA_DATA_WRITE_HIGH PORTC |= BIT0

#define YES					1
#define NO					0

#define SD					0x80
#define HD					0

#define NO_LOCK				0
#define LOCK				1

#define MODE1				 1
#define MODE2				 2
#define MODE3				 3
#define MODE4				 4

#define GROUP1				 0
#define GROUP2				 1
#define GROUP3				 2
#define GROUP4				 3

#define AES1				 0
#define AES2				 1
#define AES3				 2
#define AES4				 3

#define PCM					 0
#define COMPRESSED			 1
#define DOLBY_AC3			 2
#define DOLBY_E				 3

#define PC_DOLBY_AC3		 1
#define PC_DOLBY_E			 28

/* the mask for the the metadata */

#define BITSTREAM_FORMAT_MASK 	   		 0x70
#define DOLBY_FRAME_RATE_MASK			 0x07
#define PROGRAM_CONFIGURATION_MASK		 0x3F 
#define DOLBY_DATA_RATE_MASK			 0x1F
#define PROGRAM_DD_CONFIGURATION_MASK	 0xE0
#define PROGRAM_LFE_MASK			 	 0x80
#define DIALOGUE_NORMALIZATION_MASK		 0x1F
#define MIX_LEVEL_MASK					 0x3E
#define BITSTREAM_MODE_MASK				 0x70
#define ROOM_TYPE_MASK					 0xC0
#define DC_FILTER_MASK					 0x10
#define LOWPASS_FILTER_MASK				 0x08
#define LFE_LOWPASS_FILTER_MASK			 0x04
#define SURROUND_3db_ATTENUATION_MASK	 0x02
#define SURROUND_90_PHASE_MASK			 0x01
#define ORIGINAL_BITSTREAM_MASK			 0x40
#define COPYRIGHT_MASK					 0x20
#define DESCRIPTION_MASK				 0x7F
#define EXTRA_BITSTREAM1_MASK			 0x80
#define CENTER_MIXLEVEL_MASK			 0x0C
#define SURROUND_MIXLEVEL_MASK			 0x03
#define AUDIO_PRODUCTION_MASK			 0x01
#define RF_OVERMODULATION_MASK			 0x80
#define LT_RT_SURROUND_MIX_MASK			 0x38
#define LT_RT_CENTER_MIX_MASK			 0x07
#define STEREO_DOWNMIX_MASK				 0xC0
#define LO_RO_CENTER_MIX_MASK			 0x07
#define LO_RO_SURROUND_MIX_MASK			 0x38
#define EXTRA_BITSTREAM2_MASK			 0x80
#define DOLBY_SURROUND_EX_MASK			 0x60
#define DOLBY_HEADPHONE_MASK			 0x18
#define AD_CONVERTER_MASK				 0x04
#define DYNAMIC_RANGE_GAIN_EXIST_MASK	 0x02
#define COMPRESSION_GAIN_EXIST_MASK		 0x01
#define DYNAMIC_RANGE_GAIN_MASK			 0xFF
#define COMPRESSION_GAIN_MASK			 0xFF
#define DC_HIGHPASS_FILTER_MASK			 0x10
#define BANDWIDTH_LOWPASS_FILTER_MASK	 0x08
#define SURROUND_3DB_ATTN_MASK			 0x02
#define SURROUND_90_PHASE_SHIFT_MASK	 0x01
#define BEGIN_GAIN_MASK1				 0xFF
#define BEGIN_GAIN_MASK2				 0x03
#define END_GAIN_MASK1					 0xFF
#define END_GAIN_MASK2					 0x03
#define SURROUND_MODE_MASK				 0x40
#define SAMPLERATE_MASK					 0xC0

#define SPI_BUFFER_CONSTANT	 3
#define RECEIVE_BUFFER		 136
#define LOOP_CONSTANT		 400
#define NOT_AVAILABLE	     255
#define NO_LOCK_CHIRP_CONSTANT_ON	100
#define NO_LOCK_CHIRP_CONSTANT_OFF	600
#define METADATA_CHIRP_CONSTANT		300

// DEFINITIONS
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

#define NO0					0x30
#define NO1					0x31
#define NO2					0x32
#define NO3					0x33
#define NO4					0x34
#define NO5					0x35
#define NO6					0x36
#define NO7					0x37
#define NO8					0x38
#define NO9					0x39

//Signal bit mask definitions
#define	LED_R_mask 		BIT2	//PA2
#define	LED_Y_mask		BIT3 	//PA3
#define	lock60_mask		BIT2	//PD2
#define	CS_60_mask		BIT6	//PD6
#define	SD_HD_mask		BIT7	//PD7
#define	CD_MUTE			BIT4	//PE4
#define	RC_BYP_mask		BIT7	//PE7
#define	altera_reset 	BIT2	//PG2
#define	SMPTE_mask		BIT3	//PG3
#define	BIT20_10_mask	BIT4	//PG4
#define HD_AUDIO_LOCK_PIN1	ALTERA14 & BIT7
#define HD_AUDIO_LOCK_PIN2	ALTERA14 & BIT6
//#define HD_AUDIO_LOCK_PIN1	PINB & BIT7
//#define HD_AUDIO_LOCK_PIN2	PINB & BIT6

//
#define ALIGNED_DATA			   0xA0
#define ALIGNMENT_MASK			   0xF0
#define RESET_MASK				   0xF0
#define COUNT_MASK				   0x7F
#define COUNT_DIFFERENCE_MAX	   2
#define MIN_SAMPLE_COUNT		   30
#define ERROR2_DEBOUNCE			   255
#define ERROR2_MASK				   0x01
#define ERROR3_DEBOUNCE			   500
#define ERROR3_MASK				   0x01
#define ERROR4_DEBOUNCE			   500
#define ERROR4_MASK				   0x01

//
#define Audio1_MASK	  			   0x80
#define Audio2_MASK	  			   0x80
#define Audio3_MASK	  			   0x80
#define Audio4_MASK	  			   0x80
#define SWITCH1_DEBOUNCE 		   255

//LEDS
#define ERR_LED_ON				   PORTA |= BIT5
#define ERR_LED_OFF				   PORTA &= ~BIT5
#define HD_LED_ON				   PORTA |= BIT6
#define HD_LED_OFF				   PORTA &= ~BIT6
#define SD_LED_ON				   PORTA |= BIT7
#define SD_LED_OFF				   PORTA &= ~BIT7
/*#define AES1_LED_ON	   	   		   PORTA |= BIT2
#define AES1_LED_OFF	   		   PORTA &= ~BIT2
#define AES2_LED_ON	   	  		   PORTA |= BIT1
#define AES2_LED_OFF	   		   PORTA &= ~BIT1
#define AES3_LED_ON	   	  		   PORTA |= BIT0
#define AES3_LED_OFF	   		   PORTA &= ~BIT0
#define AES4_LED_ON	   	  		   PORTE |= BIT6
#define AES4_LED_OFF	   		   PORTE &= ~BIT6
#define GR1_LED_ON		 		   PORTA |= BIT4
#define GR1_LED_OFF				   PORTA &= ~BIT4
#define GR2_LED_ON		   		   PORTA |= BIT3
#define GR2_LED_OFF		   	   	   PORTA &= ~BIT3
#define GR3_LED_ON		   		   PORTG |= BIT0
#define GR3_LED_OFF		   	   	   PORTG &= ~BIT0
#define GR4_LED_ON		   		   PORTG |= BIT1
#define GR4_LED_OFF		   	   	   PORTG &= ~BIT1
#define E_LED_ON				   PORTE |= BIT5
#define E_LED_OFF				   PORTE &= ~BIT5
#define DD_LED_ON				   PORTE |= BIT2
#define DD_LED_OFF				   PORTE &= ~BIT2
*/
//#define Transmit_Counter_HD		   10
//Ali-Rem #define Transmit_Counter_HD		   7
//Ali-Rem #define Transmit_Counter_SD		   7
#define Transmit_Counter_HD		   0 //Ali-Add
#define Transmit_Counter_SD		   0 //Ali-Add
#define GROUP_CONSTANT			   3

//declarations
unsigned char ALTERA1, ALTERA2, ALTERA3, ALTERA4, ALTERA5, ALTERA6;
unsigned char ALTERA7, ALTERA8, ALTERA9, ALTERA10, ALTERA11, ALTERA12;
unsigned char ALTERA13, ALTERA14, ALTERA15, ALTERA16, ALTERA17, ALTERA18;

unsigned char rc_byp=0, smpte=0, sd_hd=0, lock60=0;
unsigned char group_sel1 = GROUP1, group_sel2 = GROUP1, group_sel = GROUP1;
unsigned char uart0_rx[10];
unsigned char *uart0_pntr = &uart0_rx[0];
unsigned char audio_select1, audio_select2;

unsigned char DIP_SWITCH=0, AUDIO_INFORMATION=0;
unsigned char RESET_VECTOR, RESET_VECTOR1;
unsigned char ERROR_CHECK3=1, ERROR_CHECK4=1, ERROR_CHECK5=1, ERROR_CHECK6=1;
unsigned char ERROR1=1, ERROR2=1, ERROR3=1, ERROR4=1, ERROR5=1, ERROR6=1;
unsigned char ERROR_CHECK2_3=1, ERROR_CHECK2_4=1, ERROR_CHECK2_5=1, ERROR_CHECK2_6=1;
unsigned char ERROR2_1=1, ERROR2_2=1, ERROR2_3=1, ERROR2_4=1, ERROR2_5=1, ERROR2_6=1;

unsigned char RESET1=0, RESET2=0, RESET3=0, RESET4=0;
unsigned char RESET2_1=0, RESET2_2=0, RESET2_3=0, RESET2_4=0;

unsigned char release1, release2, release3, release4;
unsigned char switch1, switch2, switch3, switch4;
unsigned char release2_1, release2_2, release2_3, release2_4;
unsigned char switch2_1, switch2_2, switch2_3, switch2_4;
unsigned int switch1_counter, switch2_counter, switch3_counter, switch4_counter;
unsigned int switch2_1_counter, switch2_2_counter, switch2_3_counter, switch2_4_counter;
unsigned int error2_counter, error3_counter, error4_counter;
unsigned int error2_2_counter, error2_3_counter, error2_4_counter;
unsigned char CD=0, AUDIO1=0, AUDIO2=0, AUDIO3=0, AUDIO4=0;

unsigned char previous_group_sel1 = 0xFF, previous_sd_hd;
unsigned char reset_enable = NO, reset_counter;
unsigned char previous_group_sel2 = 0xFF;
unsigned char reset_enable1 = NO, reset_counter1;

unsigned char audio1, audio2;

unsigned char uart_tx_data0, uart_rx_data1, uart_rx_data0, uart0_tx_data;
unsigned char uart_received0 = 0, data_available0 = NO, transmit_counter0;
unsigned char chact1, chact2, chact3, chact4;
unsigned char pgroup_sel, group_sel_counter;
unsigned char uart_byte1 = NO;

unsigned char init = NO;

// SPI and Metadata Declarations

unsigned char SPI_data_buffer[RECEIVE_BUFFER];

unsigned char RAW_bitstream_format1 = 1, RAW_bitstream_format = 1; // start in PCM mode originally, if there is no metadata
unsigned char RAW_dolby_frame_rate1, RAW_dolby_frame_rate;
unsigned char RAW_dolby_digital_data_rate1, RAW_dolby_digital_data_rate;
unsigned char RAW_program_configuration1, RAW_program_configuration;
unsigned char RAW_DD_program_configuration, RAW_DD_program_configuration1;
unsigned char RAW_LFE_configuration, RAW_LFE_configuration1;
unsigned char RAW_dolby_samplerate, dolby_samplerate;

unsigned char RAW_DD_dialogue_normalization, RAW_DD_dialogue_normalization1;
unsigned char RAW_DD_dialogue_normalization2;
unsigned char RAW_DD_dialogue_normalization3;
unsigned char RAW_DD_dialogue_normalization4;
unsigned char RAW_DD_dialogue_normalization5;
unsigned char RAW_DD_dialogue_normalization6;
unsigned char RAW_DD_dialogue_normalization7;
unsigned char RAW_DD_dialogue_normalization8;

unsigned char RAW_DD_mix_level, RAW_DD_mix_level1;
unsigned char RAW_DD_mix_level2, RAW_DD_mix_level3;
unsigned char RAW_DD_mix_level4, RAW_DD_mix_level5;
unsigned char RAW_DD_mix_level6, RAW_DD_mix_level7;
unsigned char RAW_DD_mix_level8;

unsigned char RAW_DD_room_type, RAW_DD_room_type1;
unsigned char RAW_DD_room_type2, RAW_DD_room_type3;
unsigned char RAW_DD_room_type4, RAW_DD_room_type5;
unsigned char RAW_DD_room_type6, RAW_DD_room_type7;
unsigned char RAW_DD_room_type8;

unsigned char RAW_dolby_bitstream_mode8, RAW_dolby_bitstream_mode1;
unsigned char RAW_dolby_bitstream_mode2, RAW_dolby_bitstream_mode3;
unsigned char RAW_dolby_bitstream_mode4, RAW_dolby_bitstream_mode5;
unsigned char RAW_dolby_bitstream_mode6, RAW_dolby_bitstream_mode7;
unsigned char dolby_bitstream_mode;

unsigned char RAW_extra_bitstream_mode2_8, RAW_extra_bitstream_mode2_1;
unsigned char RAW_extra_bitstream_mode2_2, RAW_extra_bitstream_mode2_3;
unsigned char RAW_extra_bitstream_mode2_4, RAW_extra_bitstream_mode2_5;
unsigned char RAW_extra_bitstream_mode2_6, RAW_extra_bitstream_mode2_7;

unsigned char RAW_extra_bitstream_mode1_8, RAW_extra_bitstream_mode1_1;
unsigned char RAW_extra_bitstream_mode1_2, RAW_extra_bitstream_mode1_3;
unsigned char RAW_extra_bitstream_mode1_4, RAW_extra_bitstream_mode1_5;
unsigned char RAW_extra_bitstream_mode1_6, RAW_extra_bitstream_mode1_7;

unsigned char center_mixlevel, RAW_center_mixlevel1;
unsigned char RAW_center_mixlevel2, RAW_center_mixlevel3;
unsigned char RAW_center_mixlevel4, RAW_center_mixlevel5;
unsigned char RAW_center_mixlevel6, RAW_center_mixlevel7;
unsigned char RAW_center_mixlevel8;

unsigned char surround_mixlevel, RAW_surround_mixlevel1;
unsigned char RAW_surround_mixlevel2, RAW_surround_mixlevel3;
unsigned char RAW_surround_mixlevel4, RAW_surround_mixlevel5;
unsigned char RAW_surround_mixlevel6, RAW_surround_mixlevel7;
unsigned char RAW_surround_mixlevel8;

unsigned char dolby_surround_ex, RAW_dolby_surround_ex1;
unsigned char RAW_dolby_surround_ex2, RAW_dolby_surround_ex3;
unsigned char RAW_dolby_surround_ex4, RAW_dolby_surround_ex5;
unsigned char RAW_dolby_surround_ex6, RAW_dolby_surround_ex7;
unsigned char RAW_dolby_surround_ex8;

unsigned char dolby_headphone, RAW_dolby_headphone1;
unsigned char RAW_dolby_headphone2, RAW_dolby_headphone3;
unsigned char RAW_dolby_headphone4, RAW_dolby_headphone5;
unsigned char RAW_dolby_headphone6, RAW_dolby_headphone7;
unsigned char RAW_dolby_headphone8;

unsigned char ad_converter, RAW_ad_converter1;
unsigned char RAW_ad_converter2, RAW_ad_converter3;
unsigned char RAW_ad_converter4, RAW_ad_converter5;
unsigned char RAW_ad_converter6, RAW_ad_converter7;
unsigned char RAW_ad_converter8;

unsigned char RAW_DD_description1, RAW_DD_description2;
unsigned char RAW_DD_description3, RAW_DD_description4;
unsigned char RAW_DD_description5, RAW_DD_description6;
unsigned char RAW_DD_description7, RAW_DD_description8;

unsigned char RAW_audio_production_info1, RAW_audio_production_info2;
unsigned char RAW_audio_production_info3, RAW_audio_production_info4;
unsigned char RAW_audio_production_info5, RAW_audio_production_info6;
unsigned char RAW_audio_production_info7, RAW_audio_production_info8;

unsigned char rf_overmodulation, RAW_rf_overmodulation1;
unsigned char RAW_rf_overmodulation2, RAW_rf_overmodulation3;
unsigned char RAW_rf_overmodulation4, RAW_rf_overmodulation5;
unsigned char RAW_rf_overmodulation6, RAW_rf_overmodulation7;
unsigned char RAW_rf_overmodulation8;

unsigned char DD_lt_rt_surround_mix, RAW_DD_lt_rt_surround_mix1;
unsigned char RAW_DD_lt_rt_surround_mix2, RAW_DD_lt_rt_surround_mix3;
unsigned char RAW_DD_lt_rt_surround_mix4, RAW_DD_lt_rt_surround_mix5;
unsigned char RAW_DD_lt_rt_surround_mix6, RAW_DD_lt_rt_surround_mix7;
unsigned char RAW_DD_lt_rt_surround_mix8;

unsigned char DD_lt_rt_center_mix, RAW_DD_lt_rt_center_mix1;
unsigned char RAW_DD_lt_rt_center_mix2, RAW_DD_lt_rt_center_mix3;
unsigned char RAW_DD_lt_rt_center_mix4, RAW_DD_lt_rt_center_mix5;
unsigned char RAW_DD_lt_rt_center_mix6, RAW_DD_lt_rt_center_mix7;
unsigned char RAW_DD_lt_rt_center_mix8;

unsigned char DD_stereo_downmix, RAW_DD_stereo_downmix1;
unsigned char RAW_DD_stereo_downmix2, RAW_DD_stereo_downmix3;
unsigned char RAW_DD_stereo_downmix4, RAW_DD_stereo_downmix5;
unsigned char RAW_DD_stereo_downmix6, RAW_DD_stereo_downmix7;
unsigned char RAW_DD_stereo_downmix8;

unsigned char DD_lo_ro_center_mix, RAW_DD_lo_ro_center_mix1;
unsigned char RAW_DD_lo_ro_center_mix2, RAW_DD_lo_ro_center_mix3;
unsigned char RAW_DD_lo_ro_center_mix4, RAW_DD_lo_ro_center_mix5;
unsigned char RAW_DD_lo_ro_center_mix6, RAW_DD_lo_ro_center_mix7;
unsigned char RAW_DD_lo_ro_center_mix8;

unsigned char DD_lo_ro_surround_mix, RAW_DD_lo_ro_surround_mix1;
unsigned char RAW_DD_lo_ro_surround_mix2, RAW_DD_lo_ro_surround_mix3;
unsigned char RAW_DD_lo_ro_surround_mix4, RAW_DD_lo_ro_surround_mix5;
unsigned char RAW_DD_lo_ro_surround_mix6, RAW_DD_lo_ro_surround_mix7;
unsigned char RAW_DD_lo_ro_surround_mix8;

unsigned char dynamic_range_gain, RAW_dynamic_range_gain1;
unsigned char RAW_dynamic_range_gain2, RAW_dynamic_range_gain3;
unsigned char RAW_dynamic_range_gain4, RAW_dynamic_range_gain5;
unsigned char RAW_dynamic_range_gain6, RAW_dynamic_range_gain7;
unsigned char RAW_dynamic_range_gain8;

unsigned char RAW_dynamic_range_gain_exist, RAW_dynamic_range_gain_exist1;
unsigned char RAW_dynamic_range_gain_exist2, RAW_dynamic_range_gain_exist3;
unsigned char RAW_dynamic_range_gain_exist4, RAW_dynamic_range_gain_exist5;
unsigned char RAW_dynamic_range_gain_exist6, RAW_dynamic_range_gain_exist7;
unsigned char RAW_dynamic_range_gain_exist8;

unsigned char compression_gain, RAW_compression_gain1;
unsigned char RAW_compression_gain2, RAW_compression_gain3;
unsigned char RAW_compression_gain4, RAW_compression_gain5;
unsigned char RAW_compression_gain6, RAW_compression_gain7;
unsigned char RAW_compression_gain8;

unsigned char RAW_compression_gain_exist8, RAW_compression_gain_exist1;
unsigned char RAW_compression_gain_exist2, RAW_compression_gain_exist3;
unsigned char RAW_compression_gain_exist4, RAW_compression_gain_exist5;
unsigned char RAW_compression_gain_exist6, RAW_compression_gain_exist7;

unsigned char original_bitstream, RAW_original_bitstream1;
unsigned char RAW_original_bitstream2, RAW_original_bitstream3;
unsigned char RAW_original_bitstream4, RAW_original_bitstream5;
unsigned char RAW_original_bitstream6, RAW_original_bitstream7;
unsigned char RAW_original_bitstream8;

unsigned char copyright, RAW_copyright1;
unsigned char RAW_copyright2, RAW_copyright3;
unsigned char RAW_copyright4, RAW_copyright5;
unsigned char RAW_copyright6, RAW_copyright7;
unsigned char RAW_copyright8;

unsigned char DC_highpass_filter, RAW_DC_highpass_filter1;
unsigned char RAW_DC_highpass_filter2, RAW_DC_highpass_filter3;
unsigned char RAW_DC_highpass_filter4, RAW_DC_highpass_filter5;
unsigned char RAW_DC_highpass_filter6, RAW_DC_highpass_filter7;
unsigned char RAW_DC_highpass_filter8;

unsigned char bandwidth_lowpass_filter, RAW_bandwidth_lowpass_filter1;
unsigned char RAW_bandwidth_lowpass_filter2, RAW_bandwidth_lowpass_filter3;
unsigned char RAW_bandwidth_lowpass_filter4, RAW_bandwidth_lowpass_filter5;
unsigned char RAW_bandwidth_lowpass_filter6, RAW_bandwidth_lowpass_filter7;
unsigned char RAW_bandwidth_lowpass_filter8;

unsigned char LFE_lowpass_filter, RAW_LFE_lowpass_filter1;
unsigned char RAW_LFE_lowpass_filter2, RAW_LFE_lowpass_filter3;
unsigned char RAW_LFE_lowpass_filter4, RAW_LFE_lowpass_filter5;
unsigned char RAW_LFE_lowpass_filter6, RAW_LFE_lowpass_filter7;
unsigned char RAW_LFE_lowpass_filter8;

unsigned char surround_3db_attn, RAW_surround_3db_attn1;
unsigned char RAW_surround_3db_attn2, RAW_surround_3db_attn3;
unsigned char RAW_surround_3db_attn4, RAW_surround_3db_attn5;
unsigned char RAW_surround_3db_attn6, RAW_surround_3db_attn7;
unsigned char RAW_surround_3db_attn8;

unsigned char surround_90_phase_shift, RAW_surround_90_phase_shift1;
unsigned char RAW_surround_90_phase_shift2, RAW_surround_90_phase_shift3;
unsigned char RAW_surround_90_phase_shift4, RAW_surround_90_phase_shift5;
unsigned char RAW_surround_90_phase_shift6, RAW_surround_90_phase_shift7;
unsigned char RAW_surround_90_phase_shift8;

unsigned char RAW_begin_gain8_1, RAW_begin_gain1_1;
unsigned char RAW_begin_gain2_1, RAW_begin_gain3_1;
unsigned char RAW_begin_gain4_1, RAW_begin_gain5_1;
unsigned char RAW_begin_gain6_1, RAW_begin_gain7_1;
unsigned int begin_gain;

unsigned char RAW_begin_gain8_2, RAW_begin_gain1_2;
unsigned char RAW_begin_gain2_2, RAW_begin_gain3_2;
unsigned char RAW_begin_gain4_2, RAW_begin_gain5_2;
unsigned char RAW_begin_gain6_2, RAW_begin_gain7_2;

unsigned char RAW_end_gain8_1, RAW_end_gain1_1;
unsigned char RAW_end_gain2_1, RAW_end_gain3_1;
unsigned char RAW_end_gain4_1, RAW_end_gain5_1;
unsigned char RAW_end_gain6_1, RAW_end_gain7_1;
unsigned int end_gain;

unsigned char RAW_end_gain8_2, RAW_end_gain1_2;
unsigned char RAW_end_gain2_2, RAW_end_gain3_2;
unsigned char RAW_end_gain4_2, RAW_end_gain5_2;
unsigned char RAW_end_gain6_2, RAW_end_gain7_2;

unsigned char dolby_surround_mode, RAW_dolby_surround_mode1;
unsigned char RAW_dolby_surround_mode2, RAW_dolby_surround_mode3;
unsigned char RAW_dolby_surround_mode4, RAW_dolby_surround_mode5;
unsigned char RAW_dolby_surround_mode6, RAW_dolby_surround_mode7;
unsigned char RAW_dolby_surround_mode8;

unsigned char mixlevel;
unsigned char frame_sync, frame_sync1, frame_sync2, buffer_full, receive_in;
unsigned char buffer_count = 0;
unsigned int loop_counter = 0;
unsigned char extended_bitstream_request;

unsigned char dialnorm, dialnorm1, dialnorm2, dialnorm3, dialnorm4, dialnorm5, dialnorm6, dialnorm7, dialnorm8;
unsigned char configuration, Dflags, Dformat, Dstatus, Dvideo;
unsigned char frame_rate, data_rate;
unsigned char room_type;
unsigned char Dformat_altera = 0;
unsigned char Dformat_leds = 0;
unsigned char Astatus_altera = 0;
unsigned char mode = MODE2, ProgramNumber = NO1;
unsigned char bit_depth = NOT_AVAILABLE;
unsigned char Aformat, Astatus, Adata, lock_status=0;
unsigned char Dolby_card_installed;

unsigned int no_lock_counter = NO_LOCK_CHIRP_CONSTANT_OFF;
unsigned int metadata_counter = METADATA_CHIRP_CONSTANT;
unsigned char audio_leds_on = YES;
unsigned char aes1_led, aes2_led, aes3_led, aes4_led;
unsigned char format_alternate = DOLBY_AC3;
unsigned char dolby_upper = 0, dolby_lower = 0;
unsigned char os;
unsigned char cat_input1;
unsigned char cat_input2;
unsigned char DD_located = NO;
unsigned char E_located = NO;
unsigned char pod31_mode = 0;
unsigned char auto_swap = NO;
unsigned char dolby_off_110 = NO;
unsigned char compressed_set2 = NO;
unsigned char power_up_test_complete = NO;

//Ali-Add Start
unsigned char firstTimeLoop = YES;
unsigned char aliInit = YES;
unsigned int aliCounter1 = 0;
unsigned int aliCounter2 = 0;
unsigned char aliBuffer[10];
unsigned char *aliPtr = aliBuffer;
unsigned char aliFirstByte = NO;
unsigned char aliData0 = 0;
unsigned char aliData1 = 1;
unsigned char aliFirstData;
unsigned char aliTx1 = NO;
unsigned char aliTx2 = NO;
unsigned char aliDemuxReady = NO;
//Ali-Add End

//proto's
void ALTERA_RESET(unsigned int delay);//proto power up reset
void ALTERA_write(void);//shift bits into altera
void ALTERA_read(void);//shift 120 bits out store in altera1-18
unsigned char read_data(void);//read byte from altera , used by altera read
unsigned char read_data1(void);//read byte from altera , used by altera read
unsigned char read_data2(void);//read byte from altera , used by altera read
void write_data(unsigned char data_out);
void process_uart(void);
void process_uart_ALI(void); //Ali-Add

// these are the subroutines pertaining to SDI processing

unsigned char SDI_Carrier_Detect(unsigned char data);
void TRANSLATE_INPUT(unsigned char data);
void DEBOUNCE_INPUT(void);
void TRANSLATE_ERROR2(unsigned char data);
void DEBOUNCE_ERROR2(void);
void TRANSLATE_ERROR3(unsigned char data);
void DEBOUNCE_ERROR3(void);
void TRANSLATE_ERROR4(unsigned char data);
void DEBOUNCE_ERROR4(void);
void PROCESS_CARRIER_DETECT(void);
unsigned char Audio1_Detect(unsigned char data1, unsigned char data2, unsigned char format);
unsigned char Audio2_Detect(unsigned char data3, unsigned char data4, unsigned char format);
void PROCESS_AUDIO1_DETECT(void);
void PROCESS_AUDIO2_DETECT(void);
void PROCESS_AUDIO_INFORMATION(void);

// these are the subroutines pertaining to data manipulation

unsigned char INVERT_DATA(unsigned char data);
unsigned char READ_SWITCHES(unsigned char data);
unsigned char OUTPUT_LEDS(unsigned char data, unsigned char mask);
void wait_ms(int time);
unsigned char COMPARE_AUDIO1_AUDIO2(void);
unsigned char COMPARE_AUDIO3_AUDIO4(void);
unsigned char SAMPLE_COUNT(unsigned char data1, unsigned char data2);
unsigned char SAMPLE_COMPARE(unsigned char condition, unsigned char data1, unsigned char data2);
unsigned char ISOLATE_VECTOR(unsigned char mask, unsigned char data);
unsigned char ISOLATE_DATA(unsigned char input, unsigned char mask, unsigned char yes_or_no);

// these are the subroutines pertaining to Metadata translation

void SPI_translation(void);
void Metadata_translation(void);
void Dolby_Frame_Rate_Conversion(void);
void Dolby_Bitstream_Format_Conversion(void);
void BLANK_DISPLAY(void);
void Dolby_Program_Configuration_Conversion(void);
void Dolby_Digital_Data_Rate_Conversion(void);
void Dolby_Digital_Program_Configuration_Conversion(void);

void Dolby_Dialogue_Normalization_Conversion1(void);
void Dolby_Dialogue_Normalization_Conversion2(void);
void Dolby_Dialogue_Normalization_Conversion3(void);
void Dolby_Dialogue_Normalization_Conversion4(void);
void Dolby_Dialogue_Normalization_Conversion5(void);
void Dolby_Dialogue_Normalization_Conversion6(void);
void Dolby_Dialogue_Normalization_Conversion7(void);
void Dolby_Dialogue_Normalization_Conversion8(void);

unsigned char Dolby_MixLevel_Conversion(unsigned char data);
unsigned char Dolby_RoomType_Conversion(unsigned char data);
unsigned char Dolby_SampleRate_Conversion(unsigned char data);

unsigned char Dolby_Lt_Rt_Surround_Conversion(unsigned char data);
unsigned char Dolby_Lt_Rt_Center_Conversion(unsigned char data);
unsigned char Dolby_Stereo_Downmix_Conversion(unsigned char data);
unsigned char Dolby_Lo_Ro_Center_Conversion(unsigned char data);
unsigned char Dolby_Lo_Ro_Surround_Conversion(unsigned char data);

unsigned char Dolby_Surround_Ex_Conversion(unsigned char data);
unsigned char Dolby_Headphone_Conversion(unsigned char data);
unsigned char AD_Converter_Conversion(unsigned char data);
unsigned char Original_Bitstream_Conversion(unsigned char data);
unsigned char Copyright_Conversion(unsigned char data);
unsigned char DC_Highpass_Filter_Conversion(unsigned char data);
unsigned char Bandwidth_Lowpass_Filter_Conversion(unsigned char data);
unsigned char LFE_Lowpass_Filter_Conversion(unsigned char data);
unsigned char Surround_3db_Attn_Conversion(unsigned char data);
unsigned char Surround_Phase_Shift_Conversion(unsigned char data);
unsigned char Dynamic_Range_Gain_Conversion(unsigned char data);
unsigned char Compression_Gain_Conversion(unsigned char data);
unsigned char Center_Mixlevel_Conversion(unsigned char data);
unsigned char Surround_Mixlevel_Conversion(unsigned char data);
unsigned char Dolby_Bitstream_Conversion(unsigned char data);
unsigned char Dolby_Surround_Conversion(unsigned char data);
unsigned char RF_Overmodulation_Conversion(unsigned char data);
unsigned int Begin_Gain_Conversion(unsigned char data1, unsigned char data2);
unsigned int End_Gain_Conversion(unsigned char data1, unsigned char data2);

unsigned char Dolby_error(unsigned char data);		// this routine translates the Dolby error
void SPI_control(void);
void SPI_disable(void);
void SPI_enable(void);
void SPI_disable1(void);
void SPI_enable1(void);
void spi_init(void);

void READ_DIP_SWITCHES(void);
void NO_LOCK_CHIRP(void);
void METADATA_CHIRP(void);
void REFRESH_LEDS(void);
unsigned char MIRROR(unsigned char data);
unsigned char TRANSLATE_RESET_VECTOR(unsigned char error1, unsigned char error2, unsigned char error3, unsigned char error4, unsigned char error5, unsigned char error6);
unsigned char TRANSLATE_RESET_VECTOR1(unsigned char error1, unsigned char error2, unsigned char error3, unsigned char error4, unsigned char error5, unsigned char error6);

void DOLBY_INITIALIZATION(void);

void UART0_RX_RESET(void);

//functions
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
/*********************************************************************/
void port_init(void)
{
 PORTA = 0x00;
 DDRA  = 0xFF;

 PORTB = 0x40;		//Altera 8 through 15
 DDRB = 0x83;
 //DDRB = 0x80;
 
 
 PORTC = 0xff; 		//Altera 0 through 7
 //DDRC  = 0xff;		// all outputs
 DDRC  = 0xFD;
 
 PORTD = 0x40;
 DDRD  = 0x40;

 PORTE = 0x02;
 DDRE  = 0x66;		//bit 1 tx output

 PORTF = 0x08;
 DDRF  = 0x0C;

 PORTG = 0x10;
 DDRG  = 0x17;
}
/**********************************************************************/
//With respect to the ALTERA
//Altera 0 = SD data in (atmel output) (C,0)
//Altera 1 = SD data out (atmel input) (C,1)
//Altera 2 through 3 = SD res 3 through 4 (C,2 - C,3)
//Altera 4 = SD reset global (C,4)
//Altera 5 = SD sclk (C,5)
//Altera 6 = SD strobe for shift in (C,6)
//Altera 7 = SD strobe for shift out (C,7)
//Altera 8 = SD reserved (B,0)
//Altera 9 = previously SD data in (atmel output) now metadata from CAT552 (B,1)
//Altera 10 = previously SD data out (atmel input) now metadata from CAT552 (B,2)
//Altera 11 = HD/SD bit 0 - previously HD group sel0 (B,3)
//Altera 12 = HD/SD bit 1 - previously HD group sel1 (B,4)
//Altera 13 = HD/SD bit 2 - previously HD group swap (B,5)
//Altera 14 = HD (B,6)
//Altera 15 is sd/hd demux select (B,7)

/**********************************************************************/
//Watchdog initialize
// prescale: 32K 
void watchdog_init(void)
{
 WDR(); //this prevents a timout on enabling
 WDTCR = 0x09; //WATCHDOG ENABLED - dont forget to issue WDRs
}
/**********************************************************************/
//TIMER0 initialize - prescale:1024
// WGM: Normal
// desired value: 5mSec
// actual value:  4.792mSec (4.2%)
void timer0_init(void)
{
 TCCR0 = 0x00; //stop
 ASSR  = 0x00; //set async mode
 TCNT0 = 0xE9; //set count
 OCR0  = 0x17;
 TCCR0 = 0x07; //start timer
}

#pragma interrupt_handler timer0_ovf_isr:17
void timer0_ovf_isr(void)
{
 TCNT0 = 0xE9; //reload counter value
}
/***********************************************************************
//UART0 initialize
// desired baud rate: 9600
// actual: baud rate:9600 (0.0%)
// char size: 8 bit
// parity: Disabled
void uart0_init(void)
{
 UCSR0B = 0x00; //disable while setting baud rate
 UCSR0A = 0x00;
 UCSR0C = 0x06;
 UBRR0L = 0x1F; //set baud rate lo
 UBRR0H = 0x00; //set baud rate hi
 UCSR0B = 0x98;
}

#pragma interrupt_handler uart0_rx_isr:19
void uart0_rx_isr(void)
{
 unsigned char temp = 0;
 
 *uart0_pntr++=UDR0;
 if (uart0_pntr==&uart0_rx[sizeof(uart0_rx)+1]){
 	uart0_pntr = &uart0_rx[0];
	process_uart();
	}
				
 if ((UCSR0A & 0x20) != 0){
 	if (sd_hd != 0){ //SD
	   temp |= 0x70;
//	   if ((audio_select1 & BIT0) == 0){ // EVEN use AUDIO1
//	   	  if (AUDIO1 == 0)
//	   	  	 temp |= BIT0;
//	   	  else
//	   	     temp &= ~BIT0;
//		  }
//	   else{ 	  // ODD use AUDIO2
//	   	  if (AUDIO2 == 0)
//		     temp |= BIT0;
//		  else
//		     temp &= ~BIT0;
//		  }
	   
	   if ((AUDIO1 == NO) && (AUDIO2 == NO) && (AUDIO3 == NO) && (AUDIO4 == NO))
	  	  temp |= BIT0;
	   else
	  	  temp &= ~BIT0;

	   if (CD == 0)
	   	  temp |= BIT1;
	   else
	   	  temp &= ~BIT1;
		  	  
	   UDR0 = temp;
	   }
	else{ //HD
	   temp |= 0x30;
	   //if ((PINB & BIT6) == 0)
	   //	  temp |= BIT0;
	   //else
	   	  temp &= ~BIT0;
	   
	   if (CD == 0)
	   	  temp |= BIT1;
	   else
	      temp &= ~BIT1;
		  	
	   UDR0 = temp;//respond all lock for now...
	   }
	}					
 //uart has received a character in UDR
}
/**********************************************************************
//process uart buffer
void process_uart(void)
{
unsigned char *proc_pntr = &uart0_rx[0];

while (proc_pntr != &uart0_rx[sizeof(uart0_rx)+1]){
	  if (*proc_pntr == 0x88)
   	  	 UDR0 = 0xe0;  		   //demux is present, power up test 
				
	  else if ((*proc_pntr & 0x80) != 0){
      	 group_sel = (PINB & ~0x38);
		 group_sel = (group_sel |((*proc_pntr & 0x07)<<3));    //command byte
		 //PORTB = group_sel;

		 group_sel = (*proc_pntr & (BIT2 | BIT1 | BIT0));
		 //group_sel = group_sel >> 1;
		 audio_select1 = group_sel & (BIT2 | BIT1);  // raw audio selector
		 audio_select1 = audio_select1;
		 audio_select2 = audio_select1 + 2;
		 		 		
		// if (sd_hd != 0)
	   	// 	UDR0 = 0x70;
	    // else
		// 	UDR0 = 0x30;		   //respond all lock for now...			
		 }
				 
	  *proc_pntr++ = 0;
	  }
}
/***********************************************************************/
//UART0 initialize
// desired baud rate: 9600
// actual: baud rate:9600 (0.0%)
// char size: 8 bit
// parity: Disabled
void uart0_init(void)
{
 UCSR0B = 0x00; //disable while setting baud rate
 UCSR0A = 0x00;
 UCSR0C = 0x06;
 UBRR0L = 0x1F; //set baud rate lo
 UBRR0H = 0x00; //set baud rate hi
 UCSR0B = 0x18;
 
 PORTF |= BIT3; 	 //set U10 to be TX
 PORTF &= ~BIT2; 	 //set U8 to be RX
 
}

//Ali-Add Start
#pragma interrupt_handler uart0_rx_isr:19
void uart0_rx_isr(void)
{
   unsigned char temp = 0;
   
   *aliPtr = UDR0;
   
   temp = *aliPtr++;
   
   if ((temp & 0xE0) == 0xE0)
   {
      aliFirstByte = YES;
	  aliFirstData = temp;
   }	  
   else if (aliFirstByte)
   {
      aliFirstByte = NO;
	  if (!(temp & 0x80))
	  {
	     if (aliFirstData == 0xE8)
		 {
		    PORTF |= BIT2;
			aliDemuxReady = YES;
		    UDR0 = 0xE0;
//		    UDR0 = 0x00;
		 }
		 else
		 {
	        pgroup_sel = (aliFirstData & (BIT2 | BIT1));
		    audio_select1 = pgroup_sel;
		    audio_select2 = audio_select1 + 2;
		 
		    PORTF |= BIT2;
		    temp = 0;
		    if (!CD)
		       temp |= BIT1;
			aliTx1 = YES;
			aliTx2 = temp;
		    UDR0 = 0;
         }			

	  }	 	  
   } 
   if (aliPtr == &aliBuffer[sizeof(aliBuffer)])
      aliPtr = aliBuffer;
}

#pragma interrupt_handler uart0_tx_isr:21
void uart0_tx_isr(void)
{
   if (aliTx1)
   {
      aliTx1 = NO;
	  UDR0 = aliTx2;
   }
   else
   {	  
      PORTF &= ~BIT2;
   }	  
}

void uart0_init_ALI(void)
{
   UCSR0B = 0x00; //disable while setting baud rate
   UCSR0A = 0x00;
   UCSR0C = 0x06;
   UBRR0L = 0x1F; //set baud rate lo
   UBRR0H = 0x00; //set baud rate hi
   UCSR0B = 0xD8;
 
   PORTF |= BIT3; 	 //set U10 to be TX
   PORTF &= ~BIT2; 	 //set U8 to be RX
 
}
//Ali-Add End
/**********************************************************************/
//process uart buffer
void process_uart(void)
{
 if (uart_received0 != 0){						// must have data received
  	uart_received0--;
	if (uart_byte1 == NO){						// has the first byte been received yet
	   if ((uart_rx_data0 & BIT7) != 0){		// the first byte should be MSB = 1
	      uart_rx_data1 = uart_rx_data0;
		  uart_byte1 = YES;
		  //uart_received0--;
		  }
	   }
	
    else if ((uart_rx_data0 & BIT7) == 0){
   	   //uart_received0--;
   	   uart_byte1 = NO;
   
   	   uart_rx_data0 = uart_rx_data1;
   
   	   if (uart_rx_data0 == 0xFF)
   	   	  NOP();
	  
       else if (uart_rx_data0 == 0xE8){
   	  	  uart0_tx_data = 0xE0;  		   //demux is present, power up test 
		  data_available0 = YES;
		  init = YES;
		  aliInit = YES; //Ali-Add
		  power_up_test_complete = YES;
		  }		
  
       else if ((uart_rx_data0 & 0xE0) == 0xE0){
      	  data_available0 = YES;
		  
		  pgroup_sel = (uart_rx_data0 & (BIT2 | BIT1));
		  
		  
		  //group_sel = (*proc_pntr & (BIT2 | BIT1 | BIT0));
		  //audio_select1 = group_sel & (BIT2 | BIT1);  // raw audio selector
		  audio_select1 = pgroup_sel;
		  audio_select1 = audio_select1;
		  audio_select2 = audio_select1 + 2;
		 	
		  
		  
		  // it should always be 1?
		  if ((uart_tx_data0 & BIT0) == 0)	  
		 	 pgroup_sel |= BIT0;

//  		  pgroup_sel = (uart_rx_data0 & (BIT2 | BIT1 | BIT0));
		  
		  uart0_tx_data = 0;		 		  // reset tx data register
		  
//		  if (sd_hd == SD){ 	 			  // use for SD only
//		 	 if (chact1 == NO_LOCK)
//		 	   uart0_tx_data |= BIT2;
//		     if (chact2 == NO_LOCK)
//		 	   uart0_tx_data |= BIT3;
//		     if (chact3 == NO_LOCK)
//		 	   uart0_tx_data |= BIT4;
//		 	 if (chact4 == NO_LOCK)
//		 	   uart0_tx_data |= BIT5;
//			 }
         
//		  else if (sd_hd == HD){
//		 	 if ((PINB & BIT6) == 0){ 	   	  // 0 = NO LOCK
//		 	   	//uart0_tx_data |= BIT2;
//		 	   	//uart0_tx_data |= BIT3;
//		 	   	//uart0_tx_data |= BIT4;
//		 	   	//uart0_tx_data |= BIT5;
//				uart0_tx_data |= BIT0;
//			   	}
//		     }
			 
		  if (CD == NO)	  	 	  		   	  //CD IS NO LOCK
		 	 uart0_tx_data |= BIT1;
		  else
		  	  uart0_tx_data &= ~BIT1;
			  	
		  if (group_sel != pgroup_sel){
		 	 if (group_sel_counter != GROUP_CONSTANT)
		 	    group_sel_counter++;
		 	 else{
		 	    group_sel_counter = 0;
			    group_sel = pgroup_sel;
			    }
			 }
		  else
		     group_sel_counter = 0;
		  }
	   }
	 
	 else{
	 	  uart_rx_data0 = 0;
		  uart_rx_data1 = 0;
		  uart_byte1 = NO;
		  }
	}
}

//Ali-Add Start
void process_uart_ALI(void)
{
   if (uart_received0 != 0)						// must have data received
   {
      uart_received0--;
	  if (uart_byte1 == NO)					    // has the first byte been received yet
	  {
	     if ((uart_rx_data0 & BIT7) != 0)		// the first byte should be MSB = 1
		 {
	        uart_rx_data1 = uart_rx_data0;
		    uart_byte1 = YES;
	     }
	  }
      else if ((uart_rx_data0 & BIT7) == 0)
	  {
   	     uart_byte1 = NO;
   	     uart_rx_data0 = uart_rx_data1;
	  
         if (uart_rx_data0 == 0xE8)
		 {
   	  	    uart0_tx_data = 0xE0;  		   //demux is present, power up test 
		    data_available0 = YES;
		    init = YES;
		    aliInit = YES; //Ali-Add
		    power_up_test_complete = YES;
		 }		
       	 else if ((uart_rx_data0 & 0xE0) == 0xE0)
		 {
      	    data_available0 = YES;
		  	pgroup_sel = (uart_rx_data0 & (BIT2 | BIT1));
		  
		    audio_select1 = pgroup_sel;
		    audio_select2 = audio_select1 + 2;
		  
		    uart0_tx_data = 0;		 		  // reset tx data register
		  	if (CD == NO)	  	 	  		   	  //CD IS NO LOCK
		 	   uart0_tx_data |= BIT1;
		    else
		  	   uart0_tx_data &= ~BIT1;
		 }
	  }
	 
	  else
	  {
	     uart_rx_data0 = 0;
		 uart_rx_data1 = 0;
		 uart_byte1 = NO;
	  }
   }
}
//Ali-Add End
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
			UART0_RX_RESET();			//restart UART0 receiver
			i = 0xFF;
			}
	}
 return i;
}
//Ali-Add Start
unsigned char UART0_receive_ALI(void)
{
   unsigned char i;
 
   /* wait for data to be recieved */
   if ((UCSR0A & 0x80) != 0)	//RXC0 is bit 7
   {
      /* get and return received data from buffer */
	  if ((UCSR0A & 0x1C) == 0) //Checking for Parity, Framing and Buffer Errors
	  {
	     i = UDR0;
		 uart_received0++;
	  }
	  else
	  {
	     i = UDR0;
		 UART0_RX_RESET();			//restart UART0 receiver
		 i = 0xFF;
	  }
   }
 
   return i;
}
//Ali-Add End
/****************************************************************/
void UART0_RX_RESET(void)
{
 UCSR0B &= ~0x10;						   //disable RXEN
 //wait_ms(5);
 UCSR0B |= 0x10;					  	   //enable RXEN
}		
/****************************************************************/
void UART0_transmit(unsigned char data)
{
 if ((UCSR0A & 0x20) != 0){	  	  	   		// UDRE0 is bit 5, buffer is empty?
	UDR0 = data;
	uart_tx_data0++;
	}
}
/***************************************************************/
void UART0_transmit_counter(void)
{
 if (data_available0 == YES){
 	if ((sd_hd == HD) || (CD == NO)){
	 if (transmit_counter0 < Transmit_Counter_HD)
	   transmit_counter0++;
	 else{
	   if (uart_tx_data0 == 0){
	   	  PORTF |= BIT2; 		 	   		  // TX MODE
	   	  UART0_transmit(uart0_tx_data);
	   	  transmit_counter0 = 0;	   		  //start the transmit counter
	   	  }
	   else if (uart_tx_data0 == 1){
	   	  if ((UCSR0A & 0x20) != 0){	  	  // UDRE0 is bit 5, buffer is empty?
	   	     PORTF &= ~BIT2; 		 		  // RX MODE
	   	     data_available0 = NO;
	   	     uart_tx_data0 = 0;
			 transmit_counter0 = 0;	   		  //start the transmit counter
	   	  	 init = NO;		   	 			  //if initializing communication with main board
			 aliInit = NO; //Ali-Add
			 }
		   }
	   }
	  }
    else{
	 if (transmit_counter0 < Transmit_Counter_SD)
	   transmit_counter0++;
	 else{
	   if (uart_tx_data0 == 0){
	   	  PORTF |= BIT2; 		 	   		  // TX MODE
	   	  UART0_transmit(uart0_tx_data);
	   	  transmit_counter0 = 0;	   		  //start the transmit counter
	   	  }
	   else if (uart_tx_data0 == 1){
	   	  if ((UCSR0A & 0x20) != 0){	  	  // UDRE0 is bit 5, buffer is empty?
	   	     PORTF &= ~BIT2; 		 		  // RX MODE
	   	     data_available0 = NO;
	   	     uart_tx_data0 = 0;
			 transmit_counter0 = 0;	   		  //start the transmit counter
	   	  	 init = NO;		   	 			  //if initializing communication with main board
			 aliInit = NO; //Ali-Add
			 }
		   }
	   }
	  }

	  
	}
}

//Ali-Add Start
void UART0_transmit_counter_ALI(void)
{
   if (data_available0 == YES)
   {
      if (uart_tx_data0 == 0)
	  {
	     PORTF |= BIT2; 		 	   		  // TX MODE
	   	 UART0_transmit(uart0_tx_data);
	   	 transmit_counter0 = 0;	   		  //start the transmit counter
	  }
	  else if (uart_tx_data0 == 1)
	  {
	     if ((UCSR0A & 0x20) != 0)	  	  // UDRE0 is bit 5, buffer is empty?
		 {
	   	    PORTF &= ~BIT2; 		 		  // RX MODE
	   	    data_available0 = NO;
	   	    uart_tx_data0 = 0;
			transmit_counter0 = 0;	   		  //start the transmit counter
	   	  	init = NO;		   	 			  //if initializing communication with main board
			aliInit = NO; //Ali-Add
		 }
	  }
   }
}
//Ali-Add End
/*************************************************************************/
//call this routine to initialize all peripherals
void init_devices(void)
{
 //stop errant interrupts until set up
 CLI(); //disable all interrupts
 XDIV  = 0x00; //xtal divider
 XMCRA = 0x00; //external memory
 port_init();
 watchdog_init();
 timer0_init();
//Ali-Rem uart0_init();
 uart0_init_ALI(); //Ali-Add
 
 MCUCR = 0x00;
 EICRA = 0x00; //extended ext ints
 EICRB = 0x00; //extended ext ints
 EIMSK = 0x00;
 TIMSK = 0x01; //timer interrupt sources
 ETIMSK = 0x00; //extended timer interrupt sources
 SEI(); //re-enable interrupts
 //all peripherals are now initialized
}
/*****************************************************************/
// dolby_upper = (RESET_552, OS1, OS0, CAT1   CAT0, MAP1, MAP0, PRG2)
// dolby_lower = (PRG1, PRG0, DLM2, DLM1  DLM0, PLE, PLS, PGP)
// CAT1/0 - indicates which input is routed to the CAT552
// OS1/0 - indicates the output select mode
void DOLBY_INITIALIZATION(void)
{
  dolby_upper = 0xFF;		   //
  dolby_upper &= ~BIT6;		   //OS1
  dolby_upper &= ~BIT5;		   //OS0
  dolby_upper &= ~BIT4;		   //CAT1
  dolby_upper &= ~BIT3;		   //CAT0
    
  dolby_lower = 0xFF;		   //
  
}

/************* END OF THE DOLBY METADATA ROUTINES ****************/

/***********************END OF DOLBY FUNCTIONS*************************
/*************************************************************************/
void ALTERA_RESET(unsigned int delay)
{
 
 PORTG |= altera_reset;	   	 // altera in reset
 
 while (delay != 0){
  WDR();
  delay--;
  }
 
  PORTG &= ~altera_reset;	// altera out of reset
  PORTC |= 0x1F; 			//SET SD RESETS
}
/*****************************************************************/
// call this routine to write to the audio reciever
void ALTERA_write(void)
{
 //STROBE_WRITE_LOW;
 //STROBE_WRITE_HIGH;
 //STROBE_WRITE_LOW;
 unsigned char group_data, reset_data_upper, reset_data_lower;
 unsigned int reset_data;

 //group_data = audio1 | (audio2 <<3) | (dolby_off_110 << 6);
 group_data = audio_select1 | (audio_select2 <<3) | (CD << 6);
 //group_data = audio_select1 | (audio_select1 <<3);

 
 //RESET_VECTOR1 = 0x1F;
 
 reset_data = RESET_VECTOR1;
 reset_data = reset_data << 5;
 reset_data = reset_data | RESET_VECTOR;
 
 reset_data_lower = reset_data & 0x00FF;
 reset_data_upper = (reset_data >> 8) & 0x00FF;

/* 
 if (!os)
 	dolby_upper &= ~BIT5;
 else
    dolby_upper |= BIT5;
	
 if (!cat_input)
 	dolby_upper &= ~BIT6;
 else
    dolby_upper |= BIT6;
	

 dolby_upper &= ~(BIT6 | BIT5 | BIT4 | BIT3);
 dolby_upper = dolby_upper | (pod31_mode << 5);
 
 if (auto_swap){  // if auto swap is selected use 2nd compressed signal else use 1st
 	if (compressed_set2)
	   dolby_upper = dolby_upper | ((cat_input2-0x31) << 3);
	else
	   dolby_upper = dolby_upper | ((cat_input1-0x31) << 3);
	}	
 else
 	dolby_upper = dolby_upper | ((cat_input1-0x31) << 3);
 */
  
 write_data(dolby_upper);
 write_data(dolby_lower);
 write_data(reset_data_upper);
 write_data(reset_data_lower);
 write_data(AUDIO_INFORMATION);
 write_data(group_data);
 
 STROBE_WRITE_LOW;
 STROBE_WRITE_HIGH;
 STROBE_WRITE_LOW;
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
/*****************************************************************/
// call this routine to read data  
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
/*****************************************************************/
// call this routine to read data  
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
/*****************************************************************/
// call this routine to read data  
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

/******** THIS IS THE END OF THE ALTERA SUBROUTINES ***************/
/******************************************************************/
void READ_GS1560_STATUS(void)
{
 rc_byp = RC_BYP_mask & PINE;		
 lock60 = lock60_mask & PIND;		
 smpte =  SMPTE_mask & PING;		
 sd_hd =  SD_HD_mask & PIND;
}
/******************************************************************/
void PROCESS_SDI_LOCK_STATUS(void)
{
 if ((rc_byp != 0) && (lock60 != 0) && (smpte != 0)){
	PORTA |= LED_Y_mask;	 //the signal is valid yellow is on
	PORTA &= ~LED_R_mask;	 //red is off
	//ERR_LED_OFF;
	CD = 1;
	//SD_LED_ON;
//	if (sd_hd != 0){
//	 	HD_LED_OFF;
//		}
///	else{
//	 	HD_LED_ON;
//		}
	}	 	  	 	   	  	  
 else{
	PORTA |= LED_R_mask;	 //the signal is not valid red is on
	PORTA &= ~LED_Y_mask;	 //yellow is off
	//ERR_LED_ON;
	//SD_LED_OFF;
	//HD_LED_OFF;
	CD = 0;
	}	 
}
/******************************************************************/
void PROCESS_HD_SD_CONTROL(void)
{
 //Is it SD(1) or HD(0) from GS1560    
 if (sd_hd != HD){
	PORTB |= BIT7; 	   			//set ALTERA15 to select SD
	PORTG &= ~BIT20_10_mask;	//10 bit mode
	}
 else{
	PORTB &= ~BIT7;	 		    //clear ALTERA15 to select HD
	PORTG |= BIT20_10_mask;	    //20 bit mode
	}	
}
/*************************************************************************/
// 		ERROR CHECKING FUNCTIONS
/*************************************************************************/
void ALTERA_IN_NORMAL_OPERATION(void)
{
 PORTG &= ~altera_reset;		  //ALTERA NOT IN CONFIG MODE (ALTERA_RESET = 0)
 }
void ALTERA_IN_RESET(void)
{
 PORTG |= altera_reset;		  	  //ALTERA IN CONFIG MODE (ALTERA_RESET = 1)
}
void CD_DETECTED_ALTERA_IN_NORMAL_OPERATION(void)
{
 PORTB |= 0x40;			  //ALTERA10 SWITCH CONTROLLED (ALTERA10 = 1)
}
void CD_NOT_DETECTED_ALTERA_IN_RESET(void)
{
 PORTB &= ~0x40;		  //ALTERA10 SWITCH CONTROLLED (ALTERA10 = 0)
}
void RESET_VECTOR_init(void)
{
 PORTC = PORTC & RESET_MASK;		// SET RESET VECTORS TO 0
}
/***************************************************************************/
unsigned char TRANSLATE_RESET_VECTOR(unsigned char error1, unsigned char error2, unsigned char error3, unsigned char error4, unsigned char error5, unsigned char error6)
{
 unsigned char data;
 
 //RESET_VECTOR = 0x0F;			   //assume no errors
 data = 0x0F;
 
 if (error1 == 0)				   //error has occurred if error1=0
 	//RESET_VECTOR &= ~0x01;		   //altera0
	data &= ~BIT0;
 if (error2 == 0)				   //error has occurred if error2=0
 	//RESET_VECTOR &= ~0x02;		   //altera1
	data &= ~BIT1;
 if (error3 == 0)				   //error has occurred if error3=0
 	//RESET_VECTOR &= ~0x04;		   //altera2
	data &= ~BIT2;
 if (error4 == 0)				   //error has occurred if error4=0
 	//RESET_VECTOR &= ~0x08;		   //altera3
	data &= ~BIT3;

 //if ((data & 0x0F) != 0x0F){
 if ((error5 == 0) || (error6 == 0)){
	data &= ~BIT4;
	reset_enable = YES;
	reset_counter = 255;
	}
 else if ((reset_enable == YES) && (reset_counter != 0)){
 	reset_counter--;
	}
 else{
    data |= BIT4;
	reset_enable = NO;
	}
	
 return data;
}
/***************************************************************************/
unsigned char TRANSLATE_RESET_VECTOR1(unsigned char error1, unsigned char error2, unsigned char error3, unsigned char error4, unsigned char error5, unsigned char error6)
{
 unsigned char data;
 
 //RESET_VECTOR = 0x0F;			   //assume no errors
 data = 0x0F;
 
 if (error1 == 0)				   //error has occurred if error1=0
 	//RESET_VECTOR &= ~0x01;		   //altera0
	data &= ~BIT0;
 if (error2 == 0)				   //error has occurred if error2=0
 	//RESET_VECTOR &= ~0x02;		   //altera1
	data &= ~BIT1;
 if (error3 == 0)				   //error has occurred if error3=0
 	//RESET_VECTOR &= ~0x04;		   //altera2
	data &= ~BIT2;
 if (error4 == 0)				   //error has occurred if error4=0
 	//RESET_VECTOR &= ~0x08;		   //altera3
	data &= ~BIT3;

 if ((error5 == 0) || (error6 == 0)){
	data &= ~BIT4;
	reset_enable1 = YES;
	reset_counter1 = 255;
	}
 else if ((reset_enable1 == YES) && (reset_counter1 != 0)){
 	reset_counter1--;
	}
 else{
    data |= BIT4;
	reset_enable1 = NO;
	}
	
 return data;
}
/*********************************************************************/
void CONFIGURE_ALTERA(void)
{
 ALTERA_IN_RESET();
 //CD_NOT_DETECTED_ALTERA_IN_RESET();
 //RESET_VECTOR_init();
 wait_ms(10);
 ALTERA_IN_NORMAL_OPERATION();
}
/********************************************************************/
//	data1 = the current status of the REGISTER to be modified
//  mask = the bits within the register not to be modified
//  returns the modified value of the REGISTER with RESET_VECTOR
//  e.g. PORTD=PROCESS_RESET_VECTOR(PORTD, MASK1);

unsigned char PROCESS_RESET_VECTOR(unsigned char data1, unsigned char mask)
{
 data1 = (data1 & mask) | RESET_VECTOR; 	 		// isolate bits with mask
 
 return data1;
}
/*********************************************************************/
// data = the current status of the REGISTER that contains the ALIGNMENT DATA
// ALIGNMENT_MASK = allows to isolate the data to be compared with ALIGNMENT DATA
// returns the 1 if data is correct, 0 if incorrect
// e.g. ERROR=ALIGNMENT_CHECK(ALTERA1);

unsigned char ALIGNMENT_CHECK(unsigned char data)
{
 unsigned char i = 1;
 
 if ((data & ALIGNMENT_MASK) != ALIGNED_DATA)
 	i = 0; 	 				 // an error has occurred
	
 return i;
}
/*********************************************************************/
// This routine debounces the ALIGNMENT CHECK reception 0xA0. If it
// do not receive the correct data on numerous occasions 
// thus becoming unstable than the altera is considered 
// not to be functioning and must be re_configured.

void PROCESS_ALIGNMENT_CHECK(void)
{
  	 
	if ((RESET2 == 0) && (switch2 == 0))
 		{
		 // Hold altera in RESET with altera10
		 // switch2 = 0, then 0xA0 has not been received in ALTERA6 byte
		 //CONFIGURE_ALTERA();
		 RESET2 = 1;			  	   	 //ALTERA HAS BEEN RESET
		 error2_counter = 0;			 //reset counter
		 }
	else if ((RESET2 == 1) && (switch2 == 0))
		 {
		 // if the altera never aligns re-configure
		 if (error2_counter == ERROR2_DEBOUNCE)
		 	RESET2 = 0;
		 else 
		 	error2_counter++;  //increment counter
		 }
	else if ((RESET2 == 1) && (switch2 == 1))
		 {
	 	 // Do not hold altera in RESET with altera10
		 // if switch2 = 1, then 0xA0 has been received in ALTERA6 byte
		 RESET2 = 0;			 //ALTERA HAS BEEN (RE-)ALIGNED
		 }
}	
/*********************************************************************/
// This routine debounces the ALIGNMENT CHECK reception 0xA0. If it
// do not receive the correct data on numerous occasions 
// thus becoming unstable than the altera is considered 
// not to be functioning and must be re_configured.

void PROCESS_ALIGNMENT_CHECK2(void)
{
  	 
	if ((RESET2_2 == 0) && (switch2_2 == 0))
 		{
		 // Hold altera in RESET with altera10
		 // switch2 = 0, then 0xA0 has not been received in ALTERA6 byte
		 //CONFIGURE_ALTERA();
		 RESET2_2 = 1;			  	   	 //ALTERA HAS BEEN RESET
		 error2_2_counter = 0;			 //reset counter
		 }
	else if ((RESET2_2 == 1) && (switch2_2 == 0))
		 {
		 // if the altera never aligns re-configure
		 if (error2_2_counter == ERROR2_DEBOUNCE)
		 	RESET2_2 = 0;
		 else 
		 	error2_2_counter++;  //increment counter
		 }
	else if ((RESET2_2 == 1) && (switch2_2 == 1))
		 {
	 	 // Do not hold altera in RESET with altera10
		 // if switch2 = 1, then 0xA0 has been received in ALTERA6 byte
		 RESET2_2 = 0;			 //ALTERA HAS BEEN (RE-)ALIGNED
		 }
}	
/*********************************************************************/
// This routine debounces the SAMPLE COUNT COMPARE. If the difference
// remains too great for many reads than send the data to the RESET_VECTOR

void PROCESS_SAMPLE12_COMPARE(void)
{
  	 
	if ((RESET3 == 0) && (switch3 == 0))
 		{
		 // Hold altera in RESET with altera10
		 // switch3 = 0, then sample compare is difference is
		 // too large
		 //CONFIGURE_ALTERA();
		 RESET3 = 1;			  	   	 //ALTERA HAS BEEN RESET
		 error3_counter = 0;			 //reset counter
		 ERROR3 = 0;		  				 //ERROR HAS OCCURRED
		 }
	else if ((RESET3 == 1) && (switch3 == 0))
		 {
		 // if the difference is still too large reset again
		 if (error3_counter == ERROR3_DEBOUNCE)
		 	RESET3 = 0;
		 else 
		 	error3_counter++;  //increment counter
		 }
	else if ((RESET3 == 1) && (switch3 == 1))
		 {
	 	 // Do not hold altera in RESET with altera10
		 // if switch3 = 1, and the difference is within tolerance
		 RESET3 = 0;			//ALTERA is within tolerance
		 ERROR3 = 1;			//ERROR HAS NOT OCCURRED
		 }
}
/*********************************************************************/
// This routine debounces the SAMPLE COUNT COMPARE. If the difference
// remains too great for many reads than send the data to the RESET_VECTOR

void PROCESS_SAMPLE34_COMPARE(void)
{
  	 
	if ((RESET4 == 0) && (switch4 == 0))
 		{
		 // Hold altera in RESET with altera10
		 // switch3 = 0, then sample compare is difference is
		 // too large
		 //CONFIGURE_ALTERA();
		 RESET4 = 1;			  	   	 //ALTERA HAS BEEN RESET
		 error4_counter = 0;			 //reset counter
		 ERROR4 = 0;		  				 // ERROR HAS OCCURRED
		 }
	else if ((RESET4 == 1) && (switch4 == 0))
		 {
		 // if the difference is still too large reset again
		 if (error4_counter == ERROR4_DEBOUNCE)
		 	RESET4 = 0;
		 else 
		 	error4_counter++;  //increment counter
		 }
	else if ((RESET4 == 1) && (switch4 == 1))
		 {
	 	 // Do not hold altera in RESET with altera10
		 // if switch4 = 1, and the difference is within tolerance
		 RESET4 = 0;			 //ALTERA is within tolerance
		 ERROR4 = 1;			 // ERROR HAS NOT OCCURRED
		 }
}		
/*********************************************************************/
// This routine debounces the SAMPLE COUNT COMPARE. If the difference
// remains too great for many reads than send the data to the RESET_VECTOR

void PROCESS_SAMPLE56_COMPARE(void)
{
  	 
	if ((RESET3 == 0) && (switch2_3 == 0))
 		{
		 // Hold altera in RESET with altera10
		 // switch3 = 0, then sample compare is difference is
		 // too large
		 //CONFIGURE_ALTERA();
		 RESET2_3 = 1;			  	   	 //ALTERA HAS BEEN RESET
		 error2_3_counter = 0;			 //reset counter
		 ERROR2_3 = 0;		  				 //ERROR HAS OCCURRED
		 }
	else if ((RESET2_3 == 1) && (switch2_3 == 0))
		 {
		 // if the difference is still too large reset again
		 if (error2_3_counter == ERROR3_DEBOUNCE)
		 	RESET2_3 = 0;
		 else 
		 	error2_3_counter++;  //increment counter
		 }
	else if ((RESET2_3 == 1) && (switch2_3 == 1))
		 {
	 	 // Do not hold altera in RESET with altera10
		 // if switch3 = 1, and the difference is within tolerance
		 RESET2_3 = 0;			//ALTERA is within tolerance
		 ERROR2_3 = 1;			//ERROR HAS NOT OCCURRED
		 }
}
/*********************************************************************/
// This routine debounces the SAMPLE COUNT COMPARE. If the difference
// remains too great for many reads than send the data to the RESET_VECTOR

void PROCESS_SAMPLE78_COMPARE(void)
{
  	 
	if ((RESET2_4 == 0) && (switch2_4 == 0))
 		{
		 // Hold altera in RESET with altera10
		 // switch3 = 0, then sample compare is difference is
		 // too large
		 //CONFIGURE_ALTERA();
		 RESET2_4 = 1;			  	   	 //ALTERA HAS BEEN RESET
		 error2_4_counter = 0;			 //reset counter
		 ERROR2_4 = 0;		  				 // ERROR HAS OCCURRED
		 }
	else if ((RESET2_4 == 1) && (switch2_4 == 0))
		 {
		 // if the difference is still too large reset again
		 if (error2_4_counter == ERROR4_DEBOUNCE)
		 	RESET2_4 = 0;
		 else 
		 	error2_4_counter++;  //increment counter
		 }
	else if ((RESET2_4 == 1) && (switch2_4 == 1))
		 {
	 	 // Do not hold altera in RESET with altera10
		 // if switch4 = 1, and the difference is within tolerance
		 RESET2_4 = 0;			 //ALTERA is within tolerance
		 ERROR2_4 = 1;			 // ERROR HAS NOT OCCURRED
		 }
}		

/*********************************************************************/
// This routine debounces the ALIGNMENT CHECK reception 0xA0. If it
// do not receive the correct data on numerous occasions 
// thus becoming unstable than the altera is considered 
// not to be functioning and must be re_configured.

void PROCESS_GROUP_COMPARE1(void)
{
  	unsigned char temp, temp1;
	
	//temp = ((group_sel1 & (BIT2 | BIT1)) >> 1);
	temp = ((audio_select1 & (BIT2 | BIT1)) >> 1);
	
	if (temp != previous_group_sel1)
	    ERROR5 = 0;			  	   	 //ALTERA HAS BEEN RESET
	else
		ERROR5 = 1;			 		 //ALTERA HAS BEEN (RE-)ALIGNED

	previous_group_sel1 = temp;
			 
}

void PROCESS_GROUP_COMPARE2(void)
{
  	unsigned char temp1;
	
	//temp1 = ((group_sel2 & (BIT2 | BIT1)) >> 1);
	temp1 = ((audio_select1 & (BIT2 | BIT1)) >> 1);

	if (temp1 != previous_group_sel2)
	    ERROR2_5 = 0;			  	   	 //ALTERA HAS BEEN RESET
		//ERROR5 = 0;
	else
		ERROR2_5 = 1;			 		 //ALTERA HAS BEEN (RE-)ALIGNED
		//ERROR5 = 1;
	
	previous_group_sel2 = temp1;
}	

/*********************************************************************/
// This routine debounces the ALIGNMENT CHECK reception 0xA0. If it
// do not receive the correct data on numerous occasions 
// thus becoming unstable than the altera is considered 
// not to be functioning and must be re_configured.

void PROCESS_HD_SD_COMPARE(void)
{
  	unsigned char temp;
	
	if (sd_hd != previous_sd_hd){
	    ERROR6 = 0;			  	   	 //ALTERA HAS BEEN RESET
		ERROR2_6 = 0;
		}
	else{
		ERROR6 = 1;			 		 //ALTERA HAS BEEN (RE-)ALIGNED
		ERROR2_6 = 1;
		}
		
		 
	previous_sd_hd = sd_hd;
}	

/*********************************************************************/
// This information is to turn on the Audio1 led.
// In one group demux mode - data1 = AES1 CHA, data2 = AES1 CHB.
// In two group demux mode - data1 = AES1, data2 = AES2.
// Audio1_MASK and Audio2_MASK are used to isolate the bits containing
// the audio lock information.
// if format is SD compare ALTERA1, ALTERA1.
// if format is HD check PORTB,6 ALTERA14
// e.g. AUDIO1 = Audio1_Detect(ALTERA1, ALTERA2, hd_sd);

unsigned char Audio1_Detect(unsigned char data1, unsigned char data2, unsigned char format)
{
 unsigned char i;
 	 
 if (format == SD){
 	if ((((data1 & Audio1_MASK) != 0) || ((data2 & Audio2_MASK) != 0)) && (CD != 0))
 	   i = 1;		   	  // a valid AES signal is available
 	else
       i = 0; 	 	   	  // audio1 is not present or invalid
	}
 
 else if (format == HD){
 	if (((HD_AUDIO_LOCK_PIN1) != NO) && (CD != 0))
	   i = 1;		   // a valid AES signal is available
	else
	   i = 0;		   // audio is not present or invalid
	}
	

 return i;
}  
/*********************************************************************/
// This routine is used to turn on the Audio1 led.  If the AUDIO1 is a
// non-zero byte than the audio is locked, otherwise the audio is not
// locked.

void PROCESS_AUDIO1_DETECT(void)
{
  	 // Turn on AUDIO1 led 
	if (AUDIO1 !=0){
 		 //AES1_LED_ON;	   		   //turn on AUDIO1 led
		 //RESET_VECTOR |= 0x01; 	   // no reset necessary
		 ;
		 }		 
	else {
		 //AES1_LED_OFF;    		   //turn on AUDIO1 led
		 //RESET_VECTOR &= ~0x01;	   // reset is necessary
		 ;
		 }
}
/*********************************************************************/
// This information is to turn on the Audio2 led.
// In one group demux mode - data1 = AES2 CHA, data2 = AES2 CHB.
// In two group demux mode - data1 = AES3, data2 = AES4.
// Audio3_MASK and Audio4_MASK are used to isolate the bits containing
// the audio lock information.
// if format is SD compare ALTERA1, ALTERA1.
// if format is HD check PORTB,6 ALTERA14
// e.g. AUDIO2 = Audio2_Detect(ALTERA3, ALTERA4, hd_sd);

unsigned char Audio2_Detect(unsigned char data3, unsigned char data4, unsigned char format)
{
 unsigned char i;
 	 
 if (format == SD){
 	if ((((data3 & Audio3_MASK) != 0) || ((data4 & Audio4_MASK) != 0)) && (CD != 0))
 	   i = 1;		   	  // a valid AES signal is available
    else
       i = 0; 	 	   	  // audio1 is not present or invalid
	}
 
 else if (format == HD){
 	if (((HD_AUDIO_LOCK_PIN1) != NO) && (CD != 0))
	   i = 1;		   // a valid AES signal is available
	else
	   i = 0;		   // audio is not present or invalid
	}

 return i;
}  	
/*********************************************************************/
// This routine is used to turn on the Audio2 led.  If the AUDIO2 is a
// non-zero byte than the audio is locked, otherwise the audio is not
// locked.

void PROCESS_AUDIO2_DETECT(void)
{
  	 // Turn on AUDIO2 led 
	if (AUDIO2 !=0){ 
 		 //AES2_LED_ON;	   		   //turn on AUDIO2 led
		 //RESET_VECTOR |= 0x02; 	   // reset is not necessary
		 ;
		 }
	else {
		 //AES2_LED_OFF;    		   //turn on AUDIO2 led
		 //RESET_VECTOR &= ~0x02;	   // reset is necessary
		 ;
		 }
}	
/*********************************************************************/
// This information is to turn on the Audio3 led.
// In one group demux mode - data1 = AES1 CHA, data2 = AES1 CHB.
// In two group demux mode - data1 = AES1, data2 = AES2.
// Audio1_MASK and Audio2_MASK are used to isolate the bits containing
// the audio lock information.
// if format is SD compare ALTERA1, ALTERA1.
// if format is HD check PORTB,6 ALTERA14
// e.g. AUDIO1 = Audio1_Detect(ALTERA1, ALTERA2, hd_sd);

unsigned char Audio3_Detect(unsigned char data1, unsigned char data2, unsigned char format)
{
 unsigned char i;
 	 
 if (format == SD){
 	if ((((data1 & Audio1_MASK) != 0) || ((data2 & Audio2_MASK) != 0)) && (CD != 0))
 	   i = 1;		   	  // a valid AES signal is available
 	else
       i = 0; 	 	   	  // audio1 is not present or invalid
	}
 
 else if (format == HD){
 	if (((HD_AUDIO_LOCK_PIN2) != NO) && (CD != 0))
	   i = 1;		   // a valid AES signal is available
	else
	   i = 0;		   // audio is not present or invalid
	}
	

 return i;
}  
/*********************************************************************/
// This routine is used to turn on the Audio3 led.  If the AUDIO3 is a
// non-zero byte than the audio is locked, otherwise the audio is not
// locked.

void PROCESS_AUDIO3_DETECT(void)
{
  	 // Turn on AUDIO1 led 
	if (AUDIO3 !=0){
 		 //AES1_LED_ON;	   		   //turn on AUDIO1 led
		 //RESET_VECTOR |= 0x01; 	   // no reset necessary
		 ;
		 }		 
	else {
		 //AES1_LED_OFF;    		   //turn on AUDIO1 led
		 //RESET_VECTOR &= ~0x01;	   // reset is necessary
		 ;
		 }
}
/*********************************************************************/
// This information is to turn on the Audio4 led.
// In one group demux mode - data1 = AES2 CHA, data2 = AES2 CHB.
// In two group demux mode - data1 = AES3, data2 = AES4.
// Audio3_MASK and Audio4_MASK are used to isolate the bits containing
// the audio lock information.
// if format is SD compare ALTERA1, ALTERA1.
// if format is HD check PORTB,6 ALTERA14
// e.g. AUDIO2 = Audio2_Detect(ALTERA3, ALTERA4, hd_sd);

unsigned char Audio4_Detect(unsigned char data3, unsigned char data4, unsigned char format)
{
 unsigned char i;
 	 
 if (format == SD){
 	if ((((data3 & Audio3_MASK) != 0) || ((data4 & Audio4_MASK) != 0)) && (CD != 0))
 	   i = 1;		   	  // a valid AES signal is available
    else
       i = 0; 	 	   	  // audio1 is not present or invalid
	}
 
 else if (format == HD){
 	if (((HD_AUDIO_LOCK_PIN2) != NO) && (CD != 0))
	   i = 1;		   // a valid AES signal is available
	else
	   i = 0;		   // audio is not present or invalid
	}

 return i;
}  	
/*********************************************************************/
// This routine is used to turn on the Audio2 led.  If the AUDIO2 is a
// non-zero byte than the audio is locked, otherwise the audio is not
// locked.

void PROCESS_AUDIO4_DETECT(void)
{
  	 // Turn on AUDIO2 led 
	if (AUDIO4 !=0){ 
 		 //AES2_LED_ON;	   		   //turn on AUDIO2 led
		 //RESET_VECTOR |= 0x02; 	   // reset is not necessary
		 ;
		 }
	else {
		 //AES2_LED_OFF;    		   //turn on AUDIO2 led
		 //RESET_VECTOR &= ~0x02;	   // reset is necessary
		 ;
		 }
}	

/*********************************************************************/
// This routine is used to compare the sample count of CHA and CHB from
// AES1.  If the difference between CHA and CHB are greater than the
// COUNT_DIFFERENCE_MAX than send the information to the RESET_VECTOR.

unsigned char COMPARE_AUDIO1_AUDIO2(void)
{
 unsigned char i, result;
 unsigned char sample_count1, sample_count2;
 
 sample_count1 = SAMPLE_COUNT(AUDIO1, ALTERA1);	//get the sample count for audio1
 sample_count2 = SAMPLE_COUNT(AUDIO1, ALTERA2); //get the sample count for audio2
 
 // if the result is 0xFF than no audio detected, else the result is the difference
 result = SAMPLE_COMPARE(CD, sample_count1, sample_count2);
 if (result > COUNT_DIFFERENCE_MAX)
 	i = 0;	  // if the result is greater than DIFFERENCE_MAX than error
 else
 	i = 1;	  // NO ERROR
	
 return i;
}
/*********************************************************************/
// This routine is used to compare the sample count of CHA and CHB from
// AES2.  If the difference between CHA and CHB are greater than the
// COUNT_DIFFERENCE_MAX than send the information to the RESET_VECTOR.

unsigned char COMPARE_AUDIO3_AUDIO4(void)
{
 unsigned char i, result;
 unsigned char sample_count3, sample_count4;
 
 sample_count3 = SAMPLE_COUNT(AUDIO2, ALTERA3);	//get the sample count for audio3
 sample_count4 = SAMPLE_COUNT(AUDIO2, ALTERA4); //get the sample count for audio4
 
 // if the result is 0xFF than no audio detected, else the result is the difference
 result = SAMPLE_COMPARE(CD, sample_count3, sample_count4);
 if (result > COUNT_DIFFERENCE_MAX)
 	i = 0;	  // if the result is greater than DIFFERENCE_MAX than error
 else
 	i = 1;	  // NO ERROR
	
 return i;
}
/*********************************************************************/
// This routine is used to compare the sample count of CHA and CHB from
// AES1.  If the difference between CHA and CHB are greater than the
// COUNT_DIFFERENCE_MAX than send the information to the RESET_VECTOR.

unsigned char COMPARE_AUDIO5_AUDIO6(void)
{
 unsigned char i, result;
 unsigned char sample_count1, sample_count2;
 
 sample_count1 = SAMPLE_COUNT(AUDIO3, ALTERA7);	//get the sample count for audio1
 sample_count2 = SAMPLE_COUNT(AUDIO3, ALTERA8); //get the sample count for audio2
 
 // if the result is 0xFF than no audio detected, else the result is the difference
 result = SAMPLE_COMPARE(CD, sample_count1, sample_count2);
 if (result > COUNT_DIFFERENCE_MAX)
 	i = 0;	  // if the result is greater than DIFFERENCE_MAX than error
 else
 	i = 1;	  // NO ERROR
	
 return i;
}
/*********************************************************************/
// This routine is used to compare the sample count of CHA and CHB from
// AES2.  If the difference between CHA and CHB are greater than the
// COUNT_DIFFERENCE_MAX than send the information to the RESET_VECTOR.

unsigned char COMPARE_AUDIO7_AUDIO8(void)
{
 unsigned char i, result;
 unsigned char sample_count3, sample_count4;
 
 sample_count3 = SAMPLE_COUNT(AUDIO4, ALTERA9);	//get the sample count for audio3
 sample_count4 = SAMPLE_COUNT(AUDIO4, ALTERA10); //get the sample count for audio4
 
 // if the result is 0xFF than no audio detected, else the result is the difference
 result = SAMPLE_COMPARE(CD, sample_count3, sample_count4);
 if (result > COUNT_DIFFERENCE_MAX)
 	i = 0;	  // if the result is greater than DIFFERENCE_MAX than error
 else
 	i = 1;	  // NO ERROR
	
 return i;
}
/**************************************************************/
// This information prepares the information about the audio for
// the altera via the RESET_VECTOR. If the bit is a 1 that permits a reset.
 
void PROCESS_AUDIO_INFORMATION(void)
{
 //AUDIO_INFORMATION = 0;				//assume audio is available
 AUDIO_INFORMATION = 255;				//assume audio is available
 
 //BNC
 // if in dolby mode and DD or E is located open all outputs
 //if ((pod31_mode > 0) && ((DD_located) || (E_located))){	 				// if in dolby modes do not shut off AES TX
 //	AUDIO_INFORMATION = 0xFF;
 //	}
 //else{
 	if (AUDIO2 == NO_LOCK) 
 	   AUDIO_INFORMATION &= ~BIT7;		//no audio available in AES2, turn audio off
    if (AUDIO1 == NO_LOCK)
 	   AUDIO_INFORMATION &= ~BIT6;		//no audio available in AES1, turn audio off
 	if (AUDIO4 == NO_LOCK) 
 	   AUDIO_INFORMATION &= ~BIT5;		//no audio available in AES4, turn audio off
 	if (AUDIO3 == NO_LOCK)
 	   AUDIO_INFORMATION &= ~BIT4;		//no audio available in AES3, turn audio off
 //	}
/*	
 //PHOENIX
 // if in dolby mode and 110 is in dolby mode and DD or E is located open all outputs
 if ((dolby_off_110 == NO) && ((DD_located) || (E_located)) && (pod31_mode > 0))  
    AUDIO_INFORMATION |= (BIT3 | BIT2 | BIT1 | BIT0);
	   
 else{*/
 	if (AUDIO2 == NO_LOCK) 
 	   AUDIO_INFORMATION &= ~BIT3;		//no audio available in AES2, turn audio off
 	if (AUDIO1 == NO_LOCK)
 	   AUDIO_INFORMATION &= ~BIT2;		//no audio available in AES1, turn audio off
 	if (AUDIO4 == NO_LOCK) 
 	   AUDIO_INFORMATION &= ~BIT1;		//no audio available in AES4, turn audio off
 	if (AUDIO3 == NO_LOCK)
 	   AUDIO_INFORMATION &= ~BIT0;		//no audio available in AES3, turn audio off
//	}
}	
/*********************************************************************/
// This routine isolates the data thats has the number of samples counted
// data1 = audio lock information.
// data2 = register that contains the audio samples information
// COUNT_MASK = isolates the information with the audio samples
// Only count the samples if audio is locked otherwise it is 0.
// e.g. sample_count1 = SAMPLE_COUNT(AUDIO1, ALTERA1);

unsigned char SAMPLE_COUNT(unsigned char data1, unsigned char data2)
{
 unsigned char i = 0;
 
 if (data1 != 0){ 				// ONLY CHECK IF AUDIO IS DETECTED
 	i = data2 & COUNT_MASK;		// FIND THE SAMPLE COUNT - BIT 7 IS THE AUDIO DETECT
	}
	
 return i;
} 
/*********************************************************************/
// This routine compares the sample counts of audio1(CHA) and audio2(CHB).
// If the condition register is not 0, than calculate the difference between
// audio1 and audio2.  If condition = 1, than do calculation, otherwise the
// result is 0.
// e.g. result = SAMPLE_COMPARE(CD, sample_count1, sample_count2);
 
unsigned char SAMPLE_COMPARE(unsigned char condition, unsigned char data1, unsigned char data2)
{
 signed char i;
 
 i = data1 - data2;			// compare the two numbers

 if (condition != 0){
 	if (i < 0)	
	 i = data2 - data1;
	 }
 else if (condition == 0)
 	 i = 0;			//data in not applicable
 else
 	 i = 0xFF;
	 				
 return i;
}  
/**************************************************************/
void TRANSLATE_INPUT(unsigned char data)
{
	 if ((data) == 0){
	 	if (release1 == 0 && switch1 == 0)
		   switch1 = 1;	   // CD is not present
		}
	 	else{
		if (switch1 == 1)	// CD is present
		   release1 = 1;
		}
}
/**************************************************************/
void DEBOUNCE_INPUT(void)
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
/**************************************************************/
void TRANSLATE_ERROR2(unsigned char data)
{
	 data = INVERT_DATA(data);  // invert data to debounce it errors
	 data = ERROR2_MASK & data; // isolate error2,1
	 
	 if ((data) == 0){
	 	//if (release2 == 0 && switch2 == 0)
		   switch2 = 1;	   // ERROR is not present
		   switch2_counter = 0; // reset counter
		   release2 = 0;   // reset error status
		}
	 	else{
		if (switch2 == 1)	// ERROR is present
		   release2 = 1;
		}
}
/**************************************************************/
void DEBOUNCE_ERROR2(void)
{
 if (release2 == 1){
 	if (switch2_counter < SWITCH1_DEBOUNCE)
	   ++switch2_counter;
	else{
		switch2_counter = 0;
		release2 = 0;
		switch2 = 0;
		}
	}
}
/**************************************************************/
void TRANSLATE_ERROR3(unsigned char data)
{
     data = INVERT_DATA(data);  // invert data to debounce it errors
	 data = ERROR3_MASK & data; // isolate error3,1
	 
	 if ((data) == 0){
	 	//if (release3 == 0 && switch3 == 0)
		   switch3 = 1;	   // ERROR is not present
		   switch3_counter = 0; // reset counter
		   release3 = 0;   // reset error status
		}
	 	else{
		if (switch3 == 1)	// ERROR is present
		   release3 = 1;
		}
}
/**************************************************************/
void DEBOUNCE_ERROR3(void)
{
 if (release3 == 1){
 	if (switch3_counter < SWITCH1_DEBOUNCE)
	   ++switch3_counter;
	else{
		switch3_counter = 0;
		release3 = 0;
		switch3 = 0;
		}
	}
}
/**************************************************************/
void TRANSLATE_ERROR4(unsigned char data)
{
     data = INVERT_DATA(data);  // invert data to debounce it errors
	 data = ERROR4_MASK & data; // isolate error3,1
	 
	 if ((data) == 0){
	 	//if (release3 == 0 && switch3 == 0)
		   switch4 = 1;	   // ERROR is not present
		   switch4_counter = 0; // reset counter
		   release4 = 0;   // reset error status
		}
	 	else{
		if (switch4 == 1)	// ERROR is present
		   release4 = 1;
		}
}
/**************************************************************/
void DEBOUNCE_ERROR4(void)
{
 if (release4 == 1){
 	if (switch4_counter < SWITCH1_DEBOUNCE)
	   ++switch4_counter;
	else{
		switch4_counter = 0;
		release4 = 0;
		switch4 = 0;
		}
	}
}
/**************************************************************/
void TRANSLATE_ERROR2_2(unsigned char data)
{
	 data = INVERT_DATA(data);  // invert data to debounce it errors
	 data = ERROR2_MASK & data; // isolate error2,1
	 
	 if ((data) == 0){
	 	//if (release2 == 0 && switch2 == 0)
		   switch2_2 = 1;	   // ERROR is not present
		   switch2_2_counter = 0; // reset counter
		   release2_2 = 0;   // reset error status
		}
	 	else{
		if (switch2_2 == 1)	// ERROR is present
		   release2_2 = 1;
		}
}
/**************************************************************/
void DEBOUNCE_ERROR2_2(void)
{
 if (release2_2 == 1){
 	if (switch2_2_counter < SWITCH1_DEBOUNCE)
	   ++switch2_2_counter;
	else{
		switch2_2_counter = 0;
		release2_2 = 0;
		switch2_2 = 0;
		}
	}
}
/**************************************************************/
void TRANSLATE_ERROR2_3(unsigned char data)
{
     data = INVERT_DATA(data);  // invert data to debounce it errors
	 data = ERROR3_MASK & data; // isolate error3,1
	 
	 if ((data) == 0){
	 	//if (release3 == 0 && switch3 == 0)
		   switch2_3 = 1;	   // ERROR is not present
		   switch2_3_counter = 0; // reset counter
		   release2_3 = 0;   // reset error status
		}
	 	else{
		if (switch2_3 == 1)	// ERROR is present
		   release2_3 = 1;
		}
}
/**************************************************************/
void DEBOUNCE_ERROR2_3(void)
{
 if (release2_3 == 1){
 	if (switch2_3_counter < SWITCH1_DEBOUNCE)
	   ++switch2_3_counter;
	else{
		switch2_3_counter = 0;
		release2_3 = 0;
		switch2_3 = 0;
		}
	}
}
/**************************************************************/
void TRANSLATE_ERROR2_4(unsigned char data)
{
     data = INVERT_DATA(data);  // invert data to debounce it errors
	 data = ERROR4_MASK & data; // isolate error3,1
	 
	 if ((data) == 0){
	 	//if (release3 == 0 && switch3 == 0)
		   switch2_4 = 1;	   // ERROR is not present
		   switch2_4_counter = 0; // reset counter
		   release2_4 = 0;   // reset error status
		}
	 	else{
		if (switch2_4 == 1)	// ERROR is present
		   release2_4 = 1;
		}
}
/**************************************************************/
void DEBOUNCE_ERROR2_4(void)
{
 if (release2_4 == 1){
 	if (switch2_4_counter < SWITCH1_DEBOUNCE)
	   ++switch2_4_counter;
	else{
		switch2_4_counter = 0;
		release2_4 = 0;
		switch2_4 = 0;
		}
	}
}

/*****************************************************************/
unsigned char INVERT_DATA(unsigned char data)
{
 unsigned char i;
 
 i = data ^ 0xFF;				   //invert data

 return i;
}  
/*****************************************************************/
/* 			EEPROM FUNCTIONS									 */
/*****************************************************************/
void DATA_initialization(void)
{
// Dolby_card_installed = DOLBY_error(PINE);		  // read the Dolby error flag
 
// mode = MODE3;
// if (Dolby_card_installed == NO)
 //	mode = MODE2;
	
}
/*****************************************************************/
unsigned char MIRROR(unsigned char data)
{
 unsigned char data1;
 
 if ((data & BIT0) == 0)	  // moving bit 0
 	data1 &= ~BIT7;
 else
 	data1 |= BIT7;

 if ((data & BIT1) == 0)	  // moving bit 1
 	data1 &= ~BIT6;
 else
 	data1 |= BIT6;
	
 if ((data & BIT2) == 0)	  // moving bit 2
 	data1 &= ~BIT5;
 else
 	data1 |= BIT5;
	
 if ((data & BIT3) == 0)	  // moving bit 3
 	data1 &= ~BIT4;
 else
 	data1 |= BIT4;

 if ((data & BIT4) == 0)	  // moving bit 4
 	data1 &= ~BIT3;
 else
 	data1 |= BIT3;
	
 if ((data & BIT5) == 0)	  // moving bit 5
 	data1 &= ~BIT2;
 else
 	data1 |= BIT2;

if ((data & BIT6) == 0)	  	  // moving bit 6
 	data1 &= ~BIT1;
 else
 	data1 |= BIT1;

 if ((data & BIT7) == 0)	  // moving bit 7
 	data1 &= ~BIT0;
 else
 	data1 |= BIT0;
	
 return data1;
}
/*************************************************************************/
//			MAIN PROGRAM
/*************************************************************************/
void main(void)
{
 init_devices();
 
 /*Ali-Rem Start init_loop:
  	WDR();
   	uart_rx_data0 = UART0_receive();					   // check if the main board has asked for any data
	process_uart();
	UART0_transmit_counter();
	if (power_up_test_complete == NO)
	   goto init_loop; //Ali-Rem End */
	 
 ALTERA_RESET(1000);
 DOLBY_INITIALIZATION();
 				
 while(1){
     
/* Ali-Rem Start
   aliCounter1++; //Ali-Add
//Ali-Rem  loop:
   	  aliCounter2++; //Ali-Add
  	WDR();
   	uart_rx_data0 = UART0_receive();					   // check if the main board has asked for any data
	process_uart();
	UART0_transmit_counter();
//Ali-Rem	if (init == YES)
//Ali-Rem	   goto loop;
//Ali-Rem End */
	 
/*Ali-Add Start
   firstTimeLoop = YES;
   aliInit = YES;
   aliCounter1++;
   while (aliInit)
   {
   	  aliCounter2++;
      if (firstTimeLoop)
	  {
	     aliInit = NO;
		 firstTimeLoop = NO;
      }		 
	  WDR();
   	  uart_rx_data0 = UART0_receive_ALI();					   // check if the main board has asked for any data
	  process_uart_ALI();
	  UART0_transmit_counter_ALI();
   }*/
   if (aliCounter2 > aliCounter1)
      NOP(); 
//Ali-Add End */	
	WDR();
	
 	//read GS1560 status bits  
 	READ_GS1560_STATUS();
	//LOCK STATUS 
 	PROCESS_SDI_LOCK_STATUS();
	//Is it SD(1) or HD(0) from GS1560    
 	PROCESS_HD_SD_CONTROL();
	
	// add CD debounce here
	TRANSLATE_INPUT(CD);				   	   // read CD
	DEBOUNCE_INPUT();					   	   // if the CD is locked for 255 good SDI
		 
	// Read group from PortA and relay information to ALTERA
	PROCESS_AUDIO_INFORMATION();				// translate the audio information for the REST_VECTOR
	 		 
	// Write data to ALTERA
	ALTERA_write();  // write data to altera
	// Read data from ALTERA
	ALTERA_read();	   		 			   		 // read data from altera (6 bytes)
	
//	// Process Dip Switches from ALTERA
//	PROCESS_DIP_SWITCHES();  				    // read the rear panel dip switches
//	// Process Audio format form ALTERA
//	PROCESS_AUDIO_FORMAT();		 	   			// read the SMPTE337M data
		 	
	WDR();
			 
	/**********************************************************/
	//FOR PROCESSING THE FIRST GROUP OF AUDIO
	//OR altera1,7 and altera2,7 for audio1 led
	AUDIO1 = Audio1_Detect(ALTERA1, ALTERA2, sd_hd);   // READ ALTERA1,7 OR ALTERA2,7 pin
	PROCESS_AUDIO1_DETECT();		   	   		 // process the audio1 information
	 
	//OR altera3,7 and altera4,7 for audio2 led
	AUDIO2 = Audio2_Detect(ALTERA3, ALTERA4, sd_hd);	 // READ ALTERA3,7 OR ALTERA4,7 pin
	PROCESS_AUDIO2_DETECT();		   	   		 // process the audio2 information
	
	WDR();
	 		
	// ALTERA Error Checking
	ERROR2 = ALIGNMENT_CHECK(ALTERA6);			   // check if data from altera is aligned
	TRANSLATE_ERROR2(ERROR2);				   	   // read ERROR2
	DEBOUNCE_ERROR2();					   	   	   // if the ERROR2 is ALIGNED for 255 good DATA
	PROCESS_ALIGNMENT_CHECK();					   // if ERROR2 occurs than re-configure
	 
	ERROR_CHECK3 = COMPARE_AUDIO1_AUDIO2();	   // check if audio1 and audio2 count are similar
	TRANSLATE_ERROR3(ERROR_CHECK3);			   // read ERROR3
	DEBOUNCE_ERROR3();					   	   	   // if the ERROR3 is DIFFERENCE IS GOOD for 255 good DATA
	PROCESS_SAMPLE12_COMPARE();				   // if ERROR3 occurs than adjust RESET_VECTOR
		 
	ERROR_CHECK4 = COMPARE_AUDIO3_AUDIO4();	   // check if audio3 and audio4 count are similar
	TRANSLATE_ERROR4(ERROR_CHECK4);			   // read ERROR4
	DEBOUNCE_ERROR4();					   	   	   // if the ERROR4 is DIFFERENCE IS GOOD for 255 good DATA
	PROCESS_SAMPLE34_COMPARE();				   // if ERROR4 occurs than adjust RESET_VECTOR
	
	WDR();
	
	/**********************************************************/
	//FOR PROCESSING THE SECOND GROUP OF AUDIO
	//OR altera1,7 and altera2,7 for audio3 led
	AUDIO3 = Audio3_Detect(ALTERA7, ALTERA8, sd_hd);   // READ ALTERA1,7 OR ALTERA2,7 pin
	PROCESS_AUDIO3_DETECT();		   	   		   // process the audio1 information
	 
	//OR altera3,7 and altera4,7 for audio4 led
	AUDIO4 = Audio4_Detect(ALTERA9, ALTERA10, sd_hd);	 // READ ALTERA3,7 OR ALTERA4,7 pin
	PROCESS_AUDIO4_DETECT();		   	   		   // process the audio2 information
	
	WDR();
	
	ERROR_CHECK2_3 = COMPARE_AUDIO5_AUDIO6();	   // check if audio1 and audio2 count are similar
	TRANSLATE_ERROR2_3(ERROR_CHECK2_3);			   // read ERROR3
	DEBOUNCE_ERROR2_3();					   	   	   // if the ERROR3 is DIFFERENCE IS GOOD for 255 good DATA
	PROCESS_SAMPLE56_COMPARE();				   // if ERROR3 occurs than adjust RESET_VECTOR
		 
	ERROR_CHECK2_4 = COMPARE_AUDIO7_AUDIO8();	   // check if audio3 and audio4 count are similar
	TRANSLATE_ERROR2_4(ERROR_CHECK2_4);			   // read ERROR4
	DEBOUNCE_ERROR2_4();					   	   	   // if the ERROR4 is DIFFERENCE IS GOOD for 255 good DATA
	PROCESS_SAMPLE78_COMPARE();				   // if ERROR4 occurs than adjust RESET_VECTOR
	
	/**********************************************************/
	//FOR PROCESSING THE FIRST GROUP OF AUDIO
	
	PROCESS_GROUP_COMPARE1();					   // check if group select has changed
	
	PROCESS_HD_SD_COMPARE();					   // check if HD or SD has changed
	
	RESET_VECTOR = TRANSLATE_RESET_VECTOR(ERROR3, ERROR4, ERROR2_3, ERROR2_4, ERROR5, ERROR6); // bring error information to the RESET_VECTOR
	
	/**********************************************************/
	//FOR PROCESSING THE SECOND GROUP OF AUDIO
	
	PROCESS_GROUP_COMPARE2();					   // check if group select has changed
	
	PROCESS_HD_SD_COMPARE();					   // check if HD or SD has changed

	RESET_VECTOR1 = TRANSLATE_RESET_VECTOR1(ERROR2_3, ERROR2_3, ERROR2_3, ERROR2_3, ERROR2_5, ERROR2_6); // bring error information to the RESET_VECTOR
	
	/*************************************************************/
	
	// UPDATE THE LEDS ON THE FRONT DISPLAY
//	NO_LOCK_CHIRP();						       // for chirping audio leds for no lock
//	METADATA_CHIRP();							   // for chirping metadata leds for E and DD
//	REFRESH_LEDS();							       // refresh the front panel leds
	
//	SPI_translation();									   //this routine translates the data for the SPI
//	Metadata_translation();								   //this routine translates the metadata
			
	}//main while//
}//main

