/**
 * Read status pins of GS1560
 */
void readGs1560Status(void)
{
   rcByp = PINE & BIT7;		
   lock60 = PIND & BIT2;		
   smpte =  PING & BIT3;		
   sd_hd =  PIND & BIT7;
}
/*******************************/
