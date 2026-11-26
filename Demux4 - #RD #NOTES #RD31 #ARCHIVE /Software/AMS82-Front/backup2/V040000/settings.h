#ifndef __SETTINGS_h
#define __SETTINGS_h

extern unsigned char output4_settings;
extern unsigned char cal_level, cal_hundreds, cal_tens, cal_ones;
extern char output4_setup[];
extern char cal_setup[];
extern char dialnorm_setup[];
extern unsigned char dialnorm_settings;

extern void PROCESS_DIALNORM_SETTINGS_INFORMATION(void);
extern void PROCESS_OUTPUT4_INFORMATION(void);
extern void PROCESS_CALIBRATION_INFORMATION(void);

#endif
