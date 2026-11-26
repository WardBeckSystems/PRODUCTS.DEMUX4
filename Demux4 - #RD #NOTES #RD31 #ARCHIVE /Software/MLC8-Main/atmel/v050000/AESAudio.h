#ifndef _AESAUDIO_H
#define _AESAUDIO_H


#include <iom128v.h>
#include "common.h"
#include "altspi.h"

// Addresses to be read from the fpga
#define AESLOCKADDRESS	0x00

unsigned char aesReadLockStatus(void);

#endif