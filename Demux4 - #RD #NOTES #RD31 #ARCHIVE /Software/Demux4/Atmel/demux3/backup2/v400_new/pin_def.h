#ifndef __PIN_DEF_H
#define __PIN_DEF_H

#include <iom128v.h>
#include "common.h"

#define STROBE_WRITE_PORT		 PORTC
#define STROBE_WRITE_PIN		 BIT7
#define STROBE_WRITE_LOW     	 PORTC &= ~BIT7	 	  
#define STROBE_WRITE_HIGH   	 PORTC |= BIT7		 

#define ALTERA_WRITE_PORT		 PORTC
#define ALTERA_WRITE_PIN		 BIT5		 
#define ALTERA_CLOCK_LOW    	 PORTC &= ~BIT5	 	  
#define ALTERA_CLOCK_HIGH   	 PORTC |= BIT5		 

#define ALTERA_DATA_PORT		 PORTB
#define ALTERA_DATA_PIN			 BIT1
#define ALTERA_DATA_WRITE_LOW	 PORTB &= ~BIT1
#define ALTERA_DATA_WRITE_HIGH   PORTB |= BIT1

#define STROBE_READ_PORT		 PORTC
#define STROBE_READ_PIN			 BIT6
#define STROBE_READ_LOW     	 PORTC &= ~BIT6	 	  
#define STROBE_READ_HIGH    	 PORTC |= BIT6		 

#define DATA_READ_PORT			 PINC
#define DATA_READ_PIN			 BIT1
#define DATA_READ				 PINC & BIT1

#define DATA_READ1_PORT			 PINB
#define DATA_READ1_PIN			 BIT3
#define DATA_READ1				 PINB & BIT3

#define DATA_READ2_PORT			 PINB
#define DATA_READ2_PIN			 BIT4
#define DATA_READ2				 PINB & BIT4

#define LOCK_LED_PORT			 PORTA
#define LOCK_LED_PIN			 BIT3
#define ERROR_LED_PORT			 PORTA
#define ERROR_LED_PIN			 BIT2

#define SD_HD_READ_PORT			 PIND
#define SD_HD_READ_PIN			 BIT7
#define LOCK_60_READ_PORT		 PIND
#define LOCk_60_READ_PIN		 BIT2
#define RC_BYP_READ_PORT		 PINE
#define RC_BYP_READ_PIN			 BIT7
#define SMPTE_READ_PORT			 PING
#define SMPTE_READ_PIN			 BIT3

#define U10_TX_EN_PORT			 PORTF
#define U10_TX_EN_PIN			 BIT3
#define U8_TX_EN_PORT			 PORTF
#define U8_TX_EN_PIN			 BIT2

#define 20_10_BIT_PORT			 PORTG
#define 10_10_BIT_PIN			 BIT4
#define ALTERA_RESET_PORT		 PORTG
#define ALTERA_RESET_PIN		 BIT2

#define ALTERA_SD_HD_PORT		 PORTB
#define ALTERA_SD_HD_PIN		 BIT7

#endif
