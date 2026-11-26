#ifndef __EXAUDIO_H
#define __EXAUDIO_H

#include <iom128v.h>
#include <macros.h>

#include "common.h"
#include "xspi.h"

/** set group 1 (ex AES1 and ex AES2) as output */
void setGrpOneOutput(void);

/** set group 1 (ex AES1 and ex AES2) as input */
void setGrpOneInput(void);

/** set group 2 (ex AES1 and ex AES2) as output */
void setGrpTwoOutput(void);

/** set group 2 (ex AES1 and ex AES2) as input */
void setGrpTwoInput(void);

#endif
