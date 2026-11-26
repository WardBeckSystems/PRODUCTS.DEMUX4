#ifndef __SI5324_H
#define __SI5324_H

#include "common.h"
#include "xspi.h"
#include "sspi.h"

#define N1_HS_MASK			 0xE0	   //1110 0000
#define N1_HS_3G			 0x2	   //010
//#define N1_HS_HD			 0x2	   //010
#define N1_HS_HD			 0x4	   //010
#define N1_HS_SD			 0x5	   //101

#define NC1_LS_MASK			 0x0F	   //0000 1111
#define NC1_LS3_3G		 	 0x0       //0000 
#define NC1_LS2_3G		 	 0x00      //0000 0000
#define NC1_LS1_3G		 	 0x0B      //0000 1011
#define NC1_LS3_HD		 	 0x0  	   //0000 
#define NC1_LS2_HD		 	 0x00      //0000 0000 
//Test-Rem #define NC1_LS1_HD		 	 0x0B      //0000 1011
//#define NC1_LS1_HD		 	 0x05      //0000 1011 //Test-Add
#define NC1_LS1_HD		 	 0x0D      //0000 1011 //Test-Add
#define NC1_LS3_SD		 	 0x0   	   //0000 
#define NC1_LS2_SD		 	 0x00      //0000 0000 
#define NC1_LS1_SD		 	 0x15      //0001 0101

#define NC2_LS_MASK			 0x0F	   //0000 1111
#define NC2_LS3_3G		 	 0x0  	   //0000 
#define NC2_LS2_3G		 	 0x00      //0000 0000
#define NC2_LS1_3G		 	 0x05  	   //0000 0101
#define NC2_LS3_HD		 	 0x0   	   //0000 
#define NC2_LS2_HD		 	 0x00      //0000 0000 
//#define NC2_LS1_HD		 	 0x05      //0000 0101
#define NC2_LS1_HD		 	 0x0D      //0000 0101
#define NC2_LS3_SD		 	 0x0   	   //0000 
#define NC2_LS2_SD		 	 0x00      //0000 0000 
#define NC2_LS1_SD		 	 0x03      //0000 0011

#define N2_HS_MASK			 0xE0	   //1110 0000
#define N2_HS_3G		 	 0x6	   //110
//#define N2_HS_HD		 	 0x0	   //000
#define N2_HS_HD		 	 0x6	   //000 //Test-Add
#define N2_HS_SD		 	 0x3	   //011

#define N2_LS_MASK			 0x0F	   //0000 1111
#define N2_LS3_3G		 	 0x0   	   //0000
#define N2_LS2_3G		 	 0x01      //0000 0001
#define N2_LS1_3G		 	 0x0D      //0000 1101
/*
#define N2_LS3_HD		 	 0x0   	   //0000 
#define N2_LS2_HD		 	 0x02      //0000 0010 
#define N2_LS1_HD		 	 0xAB      //1010 1011
*/
#define N2_LS3_HD		 	 0x0   	   //0000 
#define N2_LS2_HD		 	 0x01      //0000 0010 
#define N2_LS1_HD		 	 0x17      //1010 1011

//#define N2_LS3_HD		 	 0x0   	   //0000 //Test-Add
//#define N2_LS2_HD		 	 0x01      //0000 0010 //Test-Add
//#define N2_LS1_HD		 	 0x0D      //1010 1011 //Test-Add
#define N2_LS3_SD		 	 0x0   	   //0000 
#define N2_LS2_SD		 	 0x01      //0000 0001
#define N2_LS1_SD		 	 0x8B      //1000 1011

#define N31_MASK			 0x07	   //0000 0111
#define N31_3_3G			 0x0   	   //000 
#define N31_2_3G			 0x00      //0000 0000
#define N31_1_3G			 0x4A      //0100 1010
/*
#define N31_3_HD			 0x0   	   //000 
#define N31_2_HD			 0x00      //0000 0000
#define N31_1_HD			 0x25      //0010 0101
*/
#define N31_3_HD			 0x0   	   //000 
#define N31_2_HD			 0x00      //0000 0000
#define N31_1_HD			 0x4A      //0010 0101

//#define N31_1_HD			 0x4A      //0010 0101 //Test-Add
#define N31_3_SD			 0x0   	   //000
#define N31_2_SD			 0x00      //0000 0000
#define N31_1_SD			 0x0D      //0000 1101

/** Read C1B Status of Si5324 */
uint8 readC1bStat1(uint8 device);

/** Initialize Si5324 */
void initSi5324(uint8 device);

/** setup pll parameters */
void si5324SetupPll(uint8 device, uint8 standard);

/** return the lock status on si5324 */
uint8 si5324GetLockStatus(void);

/** return the FOS status on si5324 */
uint8 si5324GetFosStatus(void);

/** return the LOS1 status on si5324 */
uint8 si5324GetLos1Status(void);

/** return the LOSX status on si5324 */
uint8 si5324GetLosxStatus(void);

/** return the LOS1 flag on si5324 */
uint8 si5324GetLos1Flag(void);

/** return the LOSX flag on si5324 */
uint8 si5324GetLosxFlag(void);

/** clear the LOS1 flag on si5324 */
void si5324ClearLos1Flag(void);

/** clear the LOSX flag on si5324 */
void si5324ClearLosxFlag(void);

/** return the LOL flag on si5324 */
uint8 si5324GetLolFlag(void);

/** return the FOS1 flag on si5324 */
uint8 si5324GetFos1Flag(void);

/** clear the LOL flag on si5324 */
void si5324ClearLolFlag(void);

/** clear the FOS1 flag on si5324 */
void si5324ClearFos1Flag(void);

/** enable or disable bypass mode */
void si5324Bypass(uint8 en);

#endif