#ifndef __SI5324_H
#define __SI5324_H

#include <iom128v.h>
#include <macros.h>

#include "common.h"
#include "xspi.h"
#include "sspi.h"

/** Read C1B Status of Si5324 */
uint8 readC1bStat1(uint8 device);

/** Initialize Si5324 */
void initSi5324(uint8 device);

#endif